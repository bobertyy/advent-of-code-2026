  let () =
    match Array.to_list Sys.argv with
      | _ :: "day1" :: _ -> Day1.Input.lines
      |> Day1.Analyse.frequency
      |> Day1.Analyse.top_n_frequency 3
      |> List.fold_left(fun total (id, _) -> total * int_of_string id) 1
      |> Int.to_string
      |> print_endline
    | _ -> prerr_endline "unrecognised day! ho ho ho!"
