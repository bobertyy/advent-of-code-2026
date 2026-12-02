  let () =
    match Array.to_list Sys.argv with
      | _ :: "day1part1" :: _ -> Day1.Input.lines
      |> Day1.Analyse.frequency
      |> Day1.Analyse.top_n_frequency 3
      |> Day1.Analyse.product_of_ids
      |> print_endline

      | _ :: "day1part2" :: _ -> Day1.Input.lines
      |> Day1.Analyse.frequency
      |> Day1.Analyse.bottom_n_frequency 3
      |> Day1.Analyse.product_of_ids
      |> print_endline


    | _ -> prerr_endline "unrecognised day! ho ho ho!"
