import Std

/-! Exact finite degree-surplus bound for the one-bicyclic-component theorem.
    The graph-to-degree reduction and completeness of the partition generator
    are mathematical arguments in the accompanying manuscript. -/
set_option maxRecDepth 100000
set_option maxHeartbeats 0

def parts : Nat → Nat → Nat → List (List Nat)
  | 0, s, _ => if s == 0 then [[]] else []
  | f+1, s, m =>
    if s == 0 then [[]] else
      (List.range (min s m)).flatMap (fun j =>
        let a := j+1
        (parts f (s-a) a).map (fun xs => a::xs))

def isum (xs : List Nat) : Int := xs.foldl (fun (s : Int) (a : Nat) => s + (a : Int)) 0

def scalarOK (nn mm : Nat) (a : List Nat) : Bool := Id.run do
  let n : Int := nn
  let m : Int := mm
  let s := isum a
  let S2 := a.foldl (fun (z : Int) (x : Nat) => z + (x : Int)^2) (0 : Int)
  let S3 := a.foldl (fun (z : Int) (x : Nat) => z + (x : Int)^3) (0 : Int)
  let adj := (List.range a.length).foldl (fun z i =>
    let x := a[i]!
    let b := a.take i ++ a.drop (i+1)
    z + (x : Int)*isum (b.take (x+1))) (0 : Int)
  let p2 := min (S2+S3) (min (s*s-S2) (min (s*s/2) adj))
  let c := 3*m-n-3
  let d0 := (n-m-1)*m*(m-1)+c*(S2+s)-2*(S3-s)-3*p2
  let q2 := s+isum (a.take 2)
  let q3 := s+2*isum (a.take 2)+isum ((a.drop 2).take 3)
  let A4 := isum (a.take 4)
  return (List.range ((nn-5)/4+1)).all (fun j =>
    let r2 : Int := (j : Int)+2
    let r3 : Int := (j : Int)+3
    let corr := min ((c+6)*r2-3*min (r2*A4) q2-3) ((c+6)*r3-3*min (r3*A4) q3-9)
    decide (d0+2*corr ≥ (m-n+1)*(n-2)*(n-3)))

def check (n m i : Nat) : Bool :=
  let s := 2*m-n+i
  let M := if m == n+1 then n-3 else n-5+i
  (parts s s M).all (fun a =>
    if 4 ≤ a.length ∧ a.length ≤ n-i then scalarOK n m a else true)

def checkN (n : Nat) : Bool := check n n 0 && check n n 1 && check n (n+1) 0

-- All finite residual cases, evaluated by kernel reduction.
def checkRemaining (n : Nat) : Bool :=
  if n < 18 then checkN n else check n (n+1) 0

theorem residual_7 : checkRemaining 7 = true := by decide
theorem residual_8 : checkRemaining 8 = true := by decide
theorem residual_9 : checkRemaining 9 = true := by decide
theorem residual_10 : checkRemaining 10 = true := by decide
theorem residual_11 : checkRemaining 11 = true := by decide
theorem residual_12 : checkRemaining 12 = true := by decide
theorem residual_13 : checkRemaining 13 = true := by decide
theorem residual_14 : checkRemaining 14 = true := by decide
theorem residual_15 : checkRemaining 15 = true := by decide
theorem residual_16 : checkRemaining 16 = true := by decide
theorem residual_17 : checkRemaining 17 = true := by decide
theorem residual_18 : checkRemaining 18 = true := by decide
theorem residual_19 : checkRemaining 19 = true := by decide
theorem residual_20 : checkRemaining 20 = true := by decide
theorem residual_21 : checkRemaining 21 = true := by decide
#print axioms residual_7
#print axioms residual_8
#print axioms residual_9
#print axioms residual_10
#print axioms residual_11
#print axioms residual_12
#print axioms residual_13
#print axioms residual_14
#print axioms residual_15
#print axioms residual_16
#print axioms residual_17
#print axioms residual_18
#print axioms residual_19
#print axioms residual_20
#print axioms residual_21
