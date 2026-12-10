let file = "input"

module StringMap = Map.Make(String)

let squares = [ (* {{{ *)
("#...#
.....
.....
.....
#...#", 1);

(".#..#
.....
.....
.#..#
.....", 1);

(".....
.....
.##..
.##..
.....", 1);

("#.###
.##.#
##.##
.#.#.
.##.#", 1);

("#..#
.##.
.##.
#..#", 2);

("#...#
.....
..#.#
.....
#.#.#", 2);

("#...#..
.......
..#...#
.......
#...#..
.......
..#...#", 2);

(".##..
.##.#
.....
#.##.
..##.", 2);

("#.#.#
.....
#.#.#
.....
#.#.#", 5);

("#####
#####
#####
#####
#####", 30);
] (* }}} *)

let read_text_from_file filename =
  try
    let content = In_channel.with_open_text
      filename
      In_channel.input_all in
    content
  with Sys_error msg ->
    failwith ("Failed to read from file: " ^ msg)

let () =
  let parse_map map =
    map
      |> String.split_on_char '\n'
      |> List.filter (fun s -> s <> "")
      |> List.map (fun s -> List.of_seq (String.to_seq s))
  in

  let is_tree map coord =
    (* print_string "testing is tree "; *)
    (* print_int (fst coord); *)
    (* print_int (snd coord); *)
    (* print_int (List.length map); *)
    (* print_int (List.length (List.nth map (fst coord))); *)
    (* print_newline (); *)
    let row = List.nth map (fst coord) in
    List.nth row (snd coord) = '#'
  in

  let is_square upper_left map length =
    let max_y = fst upper_left + length in
    let max_x = snd upper_left + length in
    if max_y >= List.length map || max_x >= List.length (List.hd map) then
      false
    else
      let upper_right = (fst upper_left, snd upper_left + length) in
      let lower_left = (fst upper_left + length, snd upper_left) in
      let lower_right = (fst upper_left + length, snd upper_left + length) in

      let result = is_tree map upper_left && is_tree map upper_right && is_tree map lower_left && is_tree map lower_right in

      (* print_string "is_square "; *)
      (* print_int (fst upper_left); *)
      (* print_int (snd upper_left); *)
      (* print_int length; *)
      (* if result then *)
      (*   print_endline " found" *)
      (* else *)
      (*   print_endline " nope"; *)

      result
  in

  let get_squares map =
    let map_filter = parse_map map in

    let find_possible_upper_right_corners y x map =
      List.nth map y
      |> List.mapi (fun idx v -> if idx >= x && v == '#' then idx else -1)
      |> List.filter (fun v -> v != -1)
    in

    let total_squares = map_filter
      |> List.fold_left (fun (y, acc) row ->
          let upper_rights = find_possible_upper_right_corners y 0 map_filter in
          let total_squares2 = upper_rights
            |> List.fold_left (fun acc1 x1 ->
                let total_squares3 = upper_rights
                  |> List.fold_left (fun acc2 x2 ->
                    (* print_string "total_squares "; *)
                    (* print_int x1; *)
                    (* print_int x2; *)
                    (* print_newline (); *)
                    if x2 <= x1 then
                      acc2
                    else
                      let result = is_square (y, x1) map_filter (x2 - x1) in
                      if result then
                        acc2 + 1
                      else
                        acc2
                  ) acc1
                in
                total_squares3
            ) acc
          in
          (y+1, total_squares2)
        ) (0, 0)
      |> snd in

      total_squares
  in

  squares
    |> List.iter (fun (map, expected) ->
        let result = get_squares map in
        let cond = result = expected in
        assert(if not cond then (
          print_endline map;
          print_int result;
          print_char ' ';
          print_int expected;
          print_newline ();
        ); cond);
    );

  print_int (get_squares (read_text_from_file file));
  print_newline ();
