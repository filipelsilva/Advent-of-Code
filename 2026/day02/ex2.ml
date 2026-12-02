let file = "input"

let () =
  let ordering = "roygbv" in

  let comp p1 p2 =
    let order = "rvbgyo" in
    let ord_index char = String.index order char in

    let idx1 = ord_index p1 in
    let idx2 = ord_index p2 in

    idx1 - idx2
  in

  let calc p1 p2 char =
    let ord_index char = String.index ordering char in

    let idx1 = ord_index p1 in
    let idx2 = ord_index p2 in

    if idx1 < idx2 then
      idx2 - idx1
    else
      String.length char - (idx1 - idx2)
  in

  let get_result string = string
  |> String.to_seq |> List.of_seq
  |> List.sort comp
  |> List.to_seq |> String.of_seq
  |> String.fold_left
    (fun (value, position) char ->
      (* print_int (calc position char ordering); print_string " "; *)
      (value + calc position char ordering, char)
    )
    (0, 'r')
  |> fst
  |> print_int
  |> print_newline in

  get_result "rybryb";
  get_result "vrvbvg";
  get_result "groovyyoyo";
  get_result "roygbvroygbvroygbv";
  get_result (Option.get (In_channel.with_open_text file In_channel.input_line));

