# OCaml 类型系统演示

## 启动和使用

```bash
ocaml type.ml
```

## 教程

### 代数数据类型

```ocaml
type color =
  | Red
  | Green
  | Blue
  | Custom of int * int * int
```

### 记录类型

```ocaml
type person = {
  name : string;
  age : int;
}
```
