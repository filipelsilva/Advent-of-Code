let file = "input"

module IntMap = Map.Make(Int)

let read_text_from_file filename =
  try
    let content = In_channel.with_open_text
      filename
      In_channel.input_all in
    String.split_on_char '\n' content |> List.filter (fun s -> s <> "")
  with Sys_error msg ->
    failwith ("Failed to read from file: " ^ msg)

let () =
  (* List.iter print_endline (read_text_from_file file) *)
  let values = List.map int_of_string (read_text_from_file file) in

  let pp_map m =
    IntMap.iter (fun k v -> Format.fprintf Format.std_formatter  "%d -> %d@\n" k v) m in

  let createOrIncr = function
    | None -> Some 1
    | Some v -> Some (v + 1) in

  let map = List.fold_left
    (fun map elem -> IntMap.update elem createOrIncr map)
    IntMap.empty
    values in

  IntMap.bindings map
    |> List.sort (fun (_, v1) (_, v2) -> compare v2 v1)
    |> List.filteri (fun i _ -> i < 3)
    |> List.fold_left (fun acc (k, _) -> acc * k) 1
    |> print_int;

  print_newline ();

  IntMap.bindings map
    |> List.sort (fun (_, v1) (_, v2) -> compare v1 v2)
    |> List.filteri (fun i _ -> i < 3)
    |> List.fold_left (fun acc (k, _) -> acc * k) 1
    |> print_int;

  print_newline ();

  (* List.iter *)
  (*   (fun (k, v) -> Format.printf "%d -> %d@\n" k v) *)
  (*   top3 in *)

  (* List.iter *)
  (*   (fun (k, v) -> Format.printf "%d -> %d@\n" k v) *)
  (*   last3;; *)

  (* pp_map map *)
