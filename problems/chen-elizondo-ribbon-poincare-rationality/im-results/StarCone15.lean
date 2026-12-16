import Std
namespace StarCone15
set_option maxRecDepth 100000
set_option maxHeartbeats 0

-- Unreduced positive-denominator fractions. No GCDs or proof fields.
structure F where
  num : Nat
  den : Nat
  deriving Repr

def one : F := ⟨1,1⟩
def plus (a b : F) : F := ⟨a.num*b.den+b.num*a.den,a.den*b.den⟩
def sub (a b : F) : F := ⟨a.num*b.den-b.num*a.den,a.den*b.den⟩
def le (a b : F) : Bool := a.num*b.den <= b.num*a.den

def labels (n l : Nat) : List Nat :=
  (List.range (n+1)).filter (fun k => n == l || k != l)

def vx (l k : Nat) : F := if k = 0 then ⟨0,1⟩ else ⟨1,min k l⟩
def vq (l k : Nat) : F := if k = 0 then ⟨0,1⟩ else ⟨k,(min k l)^2⟩

def sums60 (ns : List Nat) : List Nat :=
  ns.foldl (fun s n =>
    ((s.flatMap fun a => (List.range (n+1)).map fun k =>
        a + (if k = 0 then 0 else 60/k)).filter (· <= 60)).eraseDups) [0]

def uval (u : Nat) : F := ⟨u,60⟩

-- Compare the special-edge norm x+t^2/l^2-(x-1/l)t to p.
-- For x=a/b>1/l, t=l(b-ja)/(b(l-j)); move the negative term to RHS.
-- Explicit guards certify exactness of all truncated subtractions.
def specialLE (l : Nat) (x p : F) (j : Nat) : Bool :=
  let a := x.num; let b := x.den
  let d := l-j; let e := b-j*a; let g := l*a-b
  decide (0 < b ∧ 0 < p.den ∧ 0 < j ∧ j < l ∧ j*a <= b ∧ b < l*a ∧
    (a*b*d*d+e*e)*p.den <= p.num*b*b*d*d+g*e*d*p.den)

-- Every arm-bound summand must be <= p. This is equivalent to fmax<=p.
def fmaxLE (n l : Nat) (x p : F) : Bool :=
  let a := x.num; let b := x.den
  if le x ⟨1,l⟩ then
    decide (0 < b ∧ 0 < p.den ∧ n*a*a*p.den <= p.num*b*b)
  else
    let k := min (l-1) (b/a)
    let r := b-k*a
    decide (0 < a ∧ 0 < b ∧ 0 < p.den ∧ k*a <= b ∧
      (k*a*a+r*r)*p.den <= p.num*b*b) &&
      (if n = l then true else specialLE l x p 1 && specialLE l x p k)

def pairs : List (Nat × Nat) :=
  (labels 125 124).map (fun j => (63,j)) ++
  ((labels 63 62).filter (· != 63)).map (fun k => (k,125))

def checkA (u : Nat) : Bool := pairs.all fun (k,j) =>
  let s := plus (plus (uval u) (vx 62 k)) (vx 124 j)
  if le s one then le (plus (plus (uval u) (vq 62 k)) (vq 124 j)) one else true

def checkB (n u : Nat) : Bool := pairs.all fun (k,j) =>
  let s := plus (plus (uval u) (vx 62 k)) (vx 124 j)
  let q := plus (plus (uval u) (vq 62 k)) (vq 124 j)
  if le s one then le q one && fmaxLE n n (sub one s) (sub one q) else true

def checkC (n l otherN otherL u : Nat) : Bool := (labels otherN otherL).all fun k =>
  let s := plus (uval u) (vx otherL k)
  let q := plus (uval u) (vq otherL k)
  if le s one then le q one && fmaxLE n l (sub one s) (sub one q) else true

def aAll : Bool := (sums60 [3,6,6,6,6]).all checkA
def b3All : Bool := (sums60 [6,6,6,6]).all (checkB 3)
def b6All : Bool := (sums60 [3,6,6,6]).all (checkB 6)
def c6All : Bool := (sums60 [3,6,6,6,6]).all (checkC 63 62 125 124)
def c7All : Bool := (sums60 [3,6,6,6,6]).all (checkC 125 124 63 62)

def countA : Nat := ((sums60 [3,6,6,6,6]).flatMap fun u => pairs.filter fun (k,j) =>
  le (plus (plus (uval u) (vx 62 k)) (vx 124 j)) one).length

def countB (ns : List Nat) : Nat := ((sums60 ns).flatMap fun u => pairs.filter fun (k,j) =>
  le (plus (plus (uval u) (vx 62 k)) (vx 124 j)) one).length

def countC (n l : Nat) : Nat := ((sums60 [3,6,6,6,6]).flatMap fun u =>
  (labels n l).filter fun k => le (plus (uval u) (vx l k)) one).length


-- Kernel-check exact sum enumerations, then check one finite row at a time.
private theorem sumA : sums60 [3,6,6,6,6] = [0, 60, 30, 20, 15, 12, 10, 50, 45, 42, 40, 35, 32, 27, 25, 24, 22, 57, 55, 54, 52, 47, 44, 39, 37, 36, 34, 59, 56, 51, 49, 48, 46] := by decide +kernel
private theorem sumB3 : sums60 [6,6,6,6] = [0, 60, 30, 20, 15, 12, 10, 50, 45, 42, 40, 35, 32, 27, 25, 24, 22, 57, 55, 54, 52, 47, 44, 39, 37, 36, 34, 59, 56, 51, 49, 48, 46] := by decide +kernel
private theorem sumB6 : sums60 [3,6,6,6] = [0, 60, 30, 20, 15, 12, 10, 50, 45, 42, 40, 35, 32, 27, 25, 24, 22, 57, 55, 54, 52, 47, 44, 39, 37, 36, 34, 59, 56] := by decide +kernel

private theorem a_0 : checkA 0 = true := by decide +kernel
private theorem a_60 : checkA 60 = true := by decide +kernel
private theorem a_30 : checkA 30 = true := by decide +kernel
private theorem a_20 : checkA 20 = true := by decide +kernel
private theorem a_15 : checkA 15 = true := by decide +kernel
private theorem a_12 : checkA 12 = true := by decide +kernel
private theorem a_10 : checkA 10 = true := by decide +kernel
private theorem a_50 : checkA 50 = true := by decide +kernel
private theorem a_45 : checkA 45 = true := by decide +kernel
private theorem a_42 : checkA 42 = true := by decide +kernel
private theorem a_40 : checkA 40 = true := by decide +kernel
private theorem a_35 : checkA 35 = true := by decide +kernel
private theorem a_32 : checkA 32 = true := by decide +kernel
private theorem a_27 : checkA 27 = true := by decide +kernel
private theorem a_25 : checkA 25 = true := by decide +kernel
private theorem a_24 : checkA 24 = true := by decide +kernel
private theorem a_22 : checkA 22 = true := by decide +kernel
private theorem a_57 : checkA 57 = true := by decide +kernel
private theorem a_55 : checkA 55 = true := by decide +kernel
private theorem a_54 : checkA 54 = true := by decide +kernel
private theorem a_52 : checkA 52 = true := by decide +kernel
private theorem a_47 : checkA 47 = true := by decide +kernel
private theorem a_44 : checkA 44 = true := by decide +kernel
private theorem a_39 : checkA 39 = true := by decide +kernel
private theorem a_37 : checkA 37 = true := by decide +kernel
private theorem a_36 : checkA 36 = true := by decide +kernel
private theorem a_34 : checkA 34 = true := by decide +kernel
private theorem a_59 : checkA 59 = true := by decide +kernel
private theorem a_56 : checkA 56 = true := by decide +kernel
private theorem a_51 : checkA 51 = true := by decide +kernel
private theorem a_49 : checkA 49 = true := by decide +kernel
private theorem a_48 : checkA 48 = true := by decide +kernel
private theorem a_46 : checkA 46 = true := by decide +kernel
theorem cone_a : aAll = true := by
  simp only [aAll, sumA, List.all_cons, List.all_nil, Bool.true_and,
    a_0, a_60, a_30, a_20, a_15, a_12, a_10, a_50, a_45, a_42, a_40, a_35, a_32, a_27, a_25, a_24, a_22, a_57, a_55, a_54, a_52, a_47, a_44, a_39, a_37, a_36, a_34, a_59, a_56, a_51, a_49, a_48, a_46]
#print axioms cone_a

private theorem b3_0 : checkB 3 0 = true := by decide +kernel
private theorem b3_60 : checkB 3 60 = true := by decide +kernel
private theorem b3_30 : checkB 3 30 = true := by decide +kernel
private theorem b3_20 : checkB 3 20 = true := by decide +kernel
private theorem b3_15 : checkB 3 15 = true := by decide +kernel
private theorem b3_12 : checkB 3 12 = true := by decide +kernel
private theorem b3_10 : checkB 3 10 = true := by decide +kernel
private theorem b3_50 : checkB 3 50 = true := by decide +kernel
private theorem b3_45 : checkB 3 45 = true := by decide +kernel
private theorem b3_42 : checkB 3 42 = true := by decide +kernel
private theorem b3_40 : checkB 3 40 = true := by decide +kernel
private theorem b3_35 : checkB 3 35 = true := by decide +kernel
private theorem b3_32 : checkB 3 32 = true := by decide +kernel
private theorem b3_27 : checkB 3 27 = true := by decide +kernel
private theorem b3_25 : checkB 3 25 = true := by decide +kernel
private theorem b3_24 : checkB 3 24 = true := by decide +kernel
private theorem b3_22 : checkB 3 22 = true := by decide +kernel
private theorem b3_57 : checkB 3 57 = true := by decide +kernel
private theorem b3_55 : checkB 3 55 = true := by decide +kernel
private theorem b3_54 : checkB 3 54 = true := by decide +kernel
private theorem b3_52 : checkB 3 52 = true := by decide +kernel
private theorem b3_47 : checkB 3 47 = true := by decide +kernel
private theorem b3_44 : checkB 3 44 = true := by decide +kernel
private theorem b3_39 : checkB 3 39 = true := by decide +kernel
private theorem b3_37 : checkB 3 37 = true := by decide +kernel
private theorem b3_36 : checkB 3 36 = true := by decide +kernel
private theorem b3_34 : checkB 3 34 = true := by decide +kernel
private theorem b3_59 : checkB 3 59 = true := by decide +kernel
private theorem b3_56 : checkB 3 56 = true := by decide +kernel
private theorem b3_51 : checkB 3 51 = true := by decide +kernel
private theorem b3_49 : checkB 3 49 = true := by decide +kernel
private theorem b3_48 : checkB 3 48 = true := by decide +kernel
private theorem b3_46 : checkB 3 46 = true := by decide +kernel
theorem cone_b3 : b3All = true := by
  simp only [b3All, sumB3, List.all_cons, List.all_nil, Bool.true_and,
    b3_0, b3_60, b3_30, b3_20, b3_15, b3_12, b3_10, b3_50, b3_45, b3_42, b3_40, b3_35, b3_32, b3_27, b3_25, b3_24, b3_22, b3_57, b3_55, b3_54, b3_52, b3_47, b3_44, b3_39, b3_37, b3_36, b3_34, b3_59, b3_56, b3_51, b3_49, b3_48, b3_46]
#print axioms cone_b3

private theorem b6_0 : checkB 6 0 = true := by decide +kernel
private theorem b6_60 : checkB 6 60 = true := by decide +kernel
private theorem b6_30 : checkB 6 30 = true := by decide +kernel
private theorem b6_20 : checkB 6 20 = true := by decide +kernel
private theorem b6_15 : checkB 6 15 = true := by decide +kernel
private theorem b6_12 : checkB 6 12 = true := by decide +kernel
private theorem b6_10 : checkB 6 10 = true := by decide +kernel
private theorem b6_50 : checkB 6 50 = true := by decide +kernel
private theorem b6_45 : checkB 6 45 = true := by decide +kernel
private theorem b6_42 : checkB 6 42 = true := by decide +kernel
private theorem b6_40 : checkB 6 40 = true := by decide +kernel
private theorem b6_35 : checkB 6 35 = true := by decide +kernel
private theorem b6_32 : checkB 6 32 = true := by decide +kernel
private theorem b6_27 : checkB 6 27 = true := by decide +kernel
private theorem b6_25 : checkB 6 25 = true := by decide +kernel
private theorem b6_24 : checkB 6 24 = true := by decide +kernel
private theorem b6_22 : checkB 6 22 = true := by decide +kernel
private theorem b6_57 : checkB 6 57 = true := by decide +kernel
private theorem b6_55 : checkB 6 55 = true := by decide +kernel
private theorem b6_54 : checkB 6 54 = true := by decide +kernel
private theorem b6_52 : checkB 6 52 = true := by decide +kernel
private theorem b6_47 : checkB 6 47 = true := by decide +kernel
private theorem b6_44 : checkB 6 44 = true := by decide +kernel
private theorem b6_39 : checkB 6 39 = true := by decide +kernel
private theorem b6_37 : checkB 6 37 = true := by decide +kernel
private theorem b6_36 : checkB 6 36 = true := by decide +kernel
private theorem b6_34 : checkB 6 34 = true := by decide +kernel
private theorem b6_59 : checkB 6 59 = true := by decide +kernel
private theorem b6_56 : checkB 6 56 = true := by decide +kernel
theorem cone_b6 : b6All = true := by
  simp only [b6All, sumB6, List.all_cons, List.all_nil, Bool.true_and,
    b6_0, b6_60, b6_30, b6_20, b6_15, b6_12, b6_10, b6_50, b6_45, b6_42, b6_40, b6_35, b6_32, b6_27, b6_25, b6_24, b6_22, b6_57, b6_55, b6_54, b6_52, b6_47, b6_44, b6_39, b6_37, b6_36, b6_34, b6_59, b6_56]
#print axioms cone_b6

private theorem c6_0 : checkC 63 62 125 124 0 = true := by decide +kernel
private theorem c6_60 : checkC 63 62 125 124 60 = true := by decide +kernel
private theorem c6_30 : checkC 63 62 125 124 30 = true := by decide +kernel
private theorem c6_20 : checkC 63 62 125 124 20 = true := by decide +kernel
private theorem c6_15 : checkC 63 62 125 124 15 = true := by decide +kernel
private theorem c6_12 : checkC 63 62 125 124 12 = true := by decide +kernel
private theorem c6_10 : checkC 63 62 125 124 10 = true := by decide +kernel
private theorem c6_50 : checkC 63 62 125 124 50 = true := by decide +kernel
private theorem c6_45 : checkC 63 62 125 124 45 = true := by decide +kernel
private theorem c6_42 : checkC 63 62 125 124 42 = true := by decide +kernel
private theorem c6_40 : checkC 63 62 125 124 40 = true := by decide +kernel
private theorem c6_35 : checkC 63 62 125 124 35 = true := by decide +kernel
private theorem c6_32 : checkC 63 62 125 124 32 = true := by decide +kernel
private theorem c6_27 : checkC 63 62 125 124 27 = true := by decide +kernel
private theorem c6_25 : checkC 63 62 125 124 25 = true := by decide +kernel
private theorem c6_24 : checkC 63 62 125 124 24 = true := by decide +kernel
private theorem c6_22 : checkC 63 62 125 124 22 = true := by decide +kernel
private theorem c6_57 : checkC 63 62 125 124 57 = true := by decide +kernel
private theorem c6_55 : checkC 63 62 125 124 55 = true := by decide +kernel
private theorem c6_54 : checkC 63 62 125 124 54 = true := by decide +kernel
private theorem c6_52 : checkC 63 62 125 124 52 = true := by decide +kernel
private theorem c6_47 : checkC 63 62 125 124 47 = true := by decide +kernel
private theorem c6_44 : checkC 63 62 125 124 44 = true := by decide +kernel
private theorem c6_39 : checkC 63 62 125 124 39 = true := by decide +kernel
private theorem c6_37 : checkC 63 62 125 124 37 = true := by decide +kernel
private theorem c6_36 : checkC 63 62 125 124 36 = true := by decide +kernel
private theorem c6_34 : checkC 63 62 125 124 34 = true := by decide +kernel
private theorem c6_59 : checkC 63 62 125 124 59 = true := by decide +kernel
private theorem c6_56 : checkC 63 62 125 124 56 = true := by decide +kernel
private theorem c6_51 : checkC 63 62 125 124 51 = true := by decide +kernel
private theorem c6_49 : checkC 63 62 125 124 49 = true := by decide +kernel
private theorem c6_48 : checkC 63 62 125 124 48 = true := by decide +kernel
private theorem c6_46 : checkC 63 62 125 124 46 = true := by decide +kernel
theorem cone_c6 : c6All = true := by
  simp only [c6All, sumA, List.all_cons, List.all_nil, Bool.true_and,
    c6_0, c6_60, c6_30, c6_20, c6_15, c6_12, c6_10, c6_50, c6_45, c6_42, c6_40, c6_35, c6_32, c6_27, c6_25, c6_24, c6_22, c6_57, c6_55, c6_54, c6_52, c6_47, c6_44, c6_39, c6_37, c6_36, c6_34, c6_59, c6_56, c6_51, c6_49, c6_48, c6_46]
#print axioms cone_c6

private theorem c7_0 : checkC 125 124 63 62 0 = true := by decide +kernel
private theorem c7_60 : checkC 125 124 63 62 60 = true := by decide +kernel
private theorem c7_30 : checkC 125 124 63 62 30 = true := by decide +kernel
private theorem c7_20 : checkC 125 124 63 62 20 = true := by decide +kernel
private theorem c7_15 : checkC 125 124 63 62 15 = true := by decide +kernel
private theorem c7_12 : checkC 125 124 63 62 12 = true := by decide +kernel
private theorem c7_10 : checkC 125 124 63 62 10 = true := by decide +kernel
private theorem c7_50 : checkC 125 124 63 62 50 = true := by decide +kernel
private theorem c7_45 : checkC 125 124 63 62 45 = true := by decide +kernel
private theorem c7_42 : checkC 125 124 63 62 42 = true := by decide +kernel
private theorem c7_40 : checkC 125 124 63 62 40 = true := by decide +kernel
private theorem c7_35 : checkC 125 124 63 62 35 = true := by decide +kernel
private theorem c7_32 : checkC 125 124 63 62 32 = true := by decide +kernel
private theorem c7_27 : checkC 125 124 63 62 27 = true := by decide +kernel
private theorem c7_25 : checkC 125 124 63 62 25 = true := by decide +kernel
private theorem c7_24 : checkC 125 124 63 62 24 = true := by decide +kernel
private theorem c7_22 : checkC 125 124 63 62 22 = true := by decide +kernel
private theorem c7_57 : checkC 125 124 63 62 57 = true := by decide +kernel
private theorem c7_55 : checkC 125 124 63 62 55 = true := by decide +kernel
private theorem c7_54 : checkC 125 124 63 62 54 = true := by decide +kernel
private theorem c7_52 : checkC 125 124 63 62 52 = true := by decide +kernel
private theorem c7_47 : checkC 125 124 63 62 47 = true := by decide +kernel
private theorem c7_44 : checkC 125 124 63 62 44 = true := by decide +kernel
private theorem c7_39 : checkC 125 124 63 62 39 = true := by decide +kernel
private theorem c7_37 : checkC 125 124 63 62 37 = true := by decide +kernel
private theorem c7_36 : checkC 125 124 63 62 36 = true := by decide +kernel
private theorem c7_34 : checkC 125 124 63 62 34 = true := by decide +kernel
private theorem c7_59 : checkC 125 124 63 62 59 = true := by decide +kernel
private theorem c7_56 : checkC 125 124 63 62 56 = true := by decide +kernel
private theorem c7_51 : checkC 125 124 63 62 51 = true := by decide +kernel
private theorem c7_49 : checkC 125 124 63 62 49 = true := by decide +kernel
private theorem c7_48 : checkC 125 124 63 62 48 = true := by decide +kernel
private theorem c7_46 : checkC 125 124 63 62 46 = true := by decide +kernel
theorem cone_c7 : c7All = true := by
  simp only [c7All, sumA, List.all_cons, List.all_nil, Bool.true_and,
    c7_0, c7_60, c7_30, c7_20, c7_15, c7_12, c7_10, c7_50, c7_45, c7_42, c7_40, c7_35, c7_32, c7_27, c7_25, c7_24, c7_22, c7_57, c7_55, c7_54, c7_52, c7_47, c7_44, c7_39, c7_37, c7_36, c7_34, c7_59, c7_56, c7_51, c7_49, c7_48, c7_46]
#print axioms cone_c7

#eval (countA,countB [6,6,6,6]+countB [3,6,6,6],countC 63 62+countC 125 124)
end StarCone15
