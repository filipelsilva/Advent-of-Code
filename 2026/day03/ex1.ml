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

  let print_trees map =
    let map_filter = parse_map map in
    List.iter (fun row -> row |> List.iter print_char; print_newline ()) map_filter;
  in

  let is_tree map coord =
    let row = List.nth map (fst coord) in
    List.nth row (snd coord)
  in

  let is_square upper_left map length =
    let upper_right = (fst upper_left, snd upper_left + length) in
    let lower_left = (fst upper_left + length, snd upper_left) in
    let lower_right = (fst upper_left + length, snd upper_left + length) in

    let result = is_tree map upper_left && is_tree map upper_right && is_tree map lower_left && is_tree map lower_right in

    result
  in

  let get_squares map =
    let map_filter = parse_map map in

    let find_possible_upper_right_corners y x map =
      List.nth map y
      |> List.mapi (fun idx v -> if idx > x && v == '#' then idx else -1)
      |> List.filter (fun v -> v != -1)
    in

    let find_possible_lower_left_corners y x map =
      map
      |> List.map (fun row -> List.nth row x)
      |> List.mapi (fun idx v -> if idx > y && v == '#' then idx else -1)
      |> List.filter (fun v -> v != -1)
    in

    let upper_rights = find_possible_upper_right_corners 0 0 map_filter in
    let lower_lefts = find_possible_lower_left_corners 0 0 map_filter in

    let total_squares = upper_rights
      |> List.fold_left (fun acc x ->
          lower_lefts
          |> List.fold_left (fun acc y ->
              let row = List.nth map_filter y in
              let value = List.nth row x in
              if value = '#' then
                acc + 1
              else
                acc
          ) acc
      ) 0
    in

    upper_rights |> List.iter print_int;
    lower_lefts |> List.iter print_int;
    print_newline();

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

  (* print_trees (read_text_from_file file); *)
