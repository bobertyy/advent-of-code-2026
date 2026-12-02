module StringMap = Map.Make(String)

let frequency container_ids = 
  List.fold_left (fun map word ->

StringMap.update word (fun count -> match count with
        |None -> Some 1
        |Some n -> Some (n + 1)
    )
map
  )
    StringMap.empty
    container_ids
    
let rec take n = function 
  | [] -> []
  | _ when n <= 0 -> []
  | head :: rest -> head :: take (n - 1) rest


let top_n_frequency n map =
  StringMap.bindings map
  |> List.sort( fun (_, a) (_, b) -> compare b a)
  |> take n

  let bottom_n_frequency n map =
  StringMap.bindings map
  |> List.sort( fun (_, a) (_, b) -> compare a b)
  |> take n

let product_of_ids list = 
      List.fold_left(fun total (id, _) -> total * int_of_string id) 1 list
      |> Int.to_string
