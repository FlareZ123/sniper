import Std
abbrev F5 := Fin 5
def f5 (n : Nat) : F5 := ⟨n % 5, Nat.mod_lt _ (by decide)⟩
def add5 (a b : F5) : F5 := f5 (a.val + b.val)
def mul5 (a b : F5) : F5 := f5 (a.val * b.val)
def allowed (x : F5) : Bool :=
  x == f5 1 || x == f5 2 || x == f5 3
def rowOK (c : F5) : Bool :=
  allowed (mul5 (f5 4) c) &&
  allowed (add5 (f5 1) (mul5 (f5 2) c))
def noScalarSolution : Bool :=
  (List.range 5).all (fun a =>
    (List.range 5).all (fun b =>
      (List.range 5).all (fun c =>
        !(add5 (add5 (f5 a) (f5 b)) (f5 c) == f5 1 &&
          rowOK (f5 a) && rowOK (f5 b) && rowOK (f5 c)))))
theorem no_scalar_solution : noScalarSolution = true := by decide
