import Std
def coeff (p : List Int) (n : Nat) : Int := (p[n]?).getD 0
def convCoeff (a b : List Int) (k : Nat) : Int :=
  (List.range (k + 1)).foldl (fun acc i => acc + coeff a i * coeff b (k - i)) 0
def conv (a b : List Int) : List Int :=
  (List.range (a.length + b.length - 1)).map (convCoeff a b)
def addPoly (a b : List Int) : List Int :=
  (List.range (max a.length b.length)).map (fun i => coeff a i + coeff b i)
def superPowerSum2 (a : List Int) : List Int :=
  (List.range (2 * a.length - 1)).map fun k =>
    if k % 2 = 1 then 0 else if (k / 2) % 2 = 0 then coeff a (k / 2) else -coeff a (k / 2)
def superSquare (a : List Int) : List Int :=
  (addPoly (conv a a) (superPowerSum2 a)).map (fun x => x / 2)
def divStep (state : List Int × Int) (x : Int) : List Int × Int :=
  let q := x - state.2
  (state.1 ++ [q], q)
def divOnePlus (p : List Int) : List Int :=
  ((p.foldl divStep ([], 0)).1).dropLast
def isUnimodalFrom (xs : List Int) (descending : Bool) : Bool :=
  match xs with
  | [] => true
  | [_] => true
  | a :: b :: rest =>
      if b < a then isUnimodalFrom (b :: rest) true
      else if b > a && descending then false
      else isUnimodalFrom (b :: rest) descending
def isUnimodal (xs : List Int) : Bool := isUnimodalFrom xs false
def counterInput : List Int := [1, 1, 1, 1, 3]
def counterAlphabet : List Int := [1, 2, 2, 2, 4, 3]
def counterH2 : List Int := [1, 2, 3, 6, 11, 15, 15, 14, 16, 12, 3]
def counterOutput : List Int := [1, 1, 2, 4, 7, 8, 7, 7, 9, 3]
example : superSquare counterAlphabet = counterH2 := by decide
example : divOnePlus counterH2 = counterOutput := by decide
example : isUnimodal counterInput = true := by decide
example : isUnimodal counterOutput = false := by decide
example : (1 : Int) ^ 2 < 1 * 3 := by decide
