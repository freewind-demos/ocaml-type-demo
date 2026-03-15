(* OCaml 类型系统演示 *)

(* 元组 *)
let tuple = (1, "hello", true)
let a, b, c_val = tuple

(* 列表 *)
let numbers = [1; 2; 3; 4; 5]
let first = List.hd numbers

(* 自定义类型 *)
type color =
  | Red
  | Green
  | Blue
  | Custom of int * int * int

let my_color = Red

(* 记录类型 *)
type person = {
  name : string;
  age : int;
}

let alice = { name = "Alice"; age = 25 }

(* 选项类型 *)
let find_first_negative lst =
  List.find_opt (fun x -> x < 0) lst

(* 主程序 *)
let () =
  (* 元组 *)
  print_endline ("Tuple: " ^ string_of_int a ^ ", " ^ b ^ ", " ^ string_of_bool c_val);

  (* 列表 *)
  print_endline ("First: " ^ string_of_int first);

  (* 自定义类型 *)
  (match my_color with
   | Red -> print_endline "Color: Red"
   | Green -> print_endline "Color: Green"
   | Blue -> print_endline "Color: Blue"
   | Custom (r, g, b) -> print_endline ("RGB: " ^ string_of_int r ^ "," ^ string_of_int g ^ "," ^ string_of_int b));

  (* 记录 *)
  print_endline ("Person: " ^ alice.name ^ ", " ^ string_of_int alice.age);

  (* 选项类型 *)
  let result = find_first_negative [1; 2; 3; 4] in
  match result with
  | Some n -> print_endline ("Found: " ^ string_of_int n)
  | None -> print_endline "Not found"
