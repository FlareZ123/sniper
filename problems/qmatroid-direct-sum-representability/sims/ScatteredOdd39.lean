import Std

namespace ScatteredOdd39

def mul (d p a b : Nat) : Nat := Id.run do
  let mut u := a
  let mut v := b
  let mut z := 0
  for _ in [:d] do
    if v % 2 == 1 then z := z ^^^ u
    v := v >>> 1
    u := u <<< 1
    if u.testBit d then u := u ^^^ p
  return z

def remAux (b : Nat) : Nat → Nat → Nat
  | 0, r => r
  | k+1, r => if r != 0 && r.log2 >= b.log2 then
      remAux b k (r ^^^ (b <<< (r.log2 - b.log2))) else r

def remP (a b : Nat) : Nat := remAux b (a.log2+1) a

def irreducibleCheck (d p : Nat) : Bool :=
  p.log2 == d && (List.range (2^(d/2+1)-2)).all (fun i => remP p (i+2) != 0)

def scalar (d p l v : Nat) : Nat :=
  let mask := 2^d-1
  let a := v &&& mask
  let b := (v >>> d) &&& mask
  let c := v >>> (2*d)
  mul d p l a ||| ((mul d p l b) <<< d) ||| ((mul d p l c) <<< (2*d))

def insertRow (x : Nat) : List Nat → List Nat
  | [] => if x == 0 then [] else [x]
  | y :: ys => if x == 0 then y :: ys else
      if x.log2 > y.log2 then x :: y :: ys else
      if x.log2 == y.log2 then y :: insertRow (x ^^^ y) ys else
      y :: insertRow x ys

def rank (rows : List Nat) : Nat := (rows.foldl (fun bs x => insertRow x bs) []).length

def scatterCheck (d p : Nat) (B : List Nat) : Bool :=
  B.length == 3*d/2 && B.all (fun v => v < 2^(3*d)) &&
  rank B == B.length &&
  (List.range (2^d-2)).all (fun j =>
    let l := j+2
    rank (B ++ B.map (scalar d p l)) == 2*B.length)

def B5 : List Nat := [1,32,1024,16882,28885,535,28339]
def B7 : List Nat := [1,128,16384,24131,452074,227998,765968,1637610,384272,1591236]

theorem modulus5 : irreducibleCheck 5 37 = true := by decide
theorem modulus7 : irreducibleCheck 7 131 = true := by decide
theorem scatter5 : scatterCheck 5 37 B5 = true := by native_decide
theorem scatter7 : scatterCheck 7 131 B7 = true := by native_decide

#print axioms modulus5
#print axioms modulus7
#print axioms scatter5
#print axioms scatter7
end ScatteredOdd39
