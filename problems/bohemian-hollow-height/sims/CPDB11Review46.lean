import Std

set_option maxRecDepth 10000
set_option maxHeartbeats 0

namespace CPDB11Review46

abbrev Poly := List Int

def add : Poly → Poly → Poly
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a+b) :: add p q

def scale (a : Int) (p : Poly) : Poly := p.map (a * ·)

def mul : Poly → Poly → Poly
  | [], _ => []
  | a :: p, q => add (scale a q) (0 :: mul p q)

def removeAt {α : Type} (j : Nat) (xs : List α) : List α :=
  xs.take j ++ xs.drop (j+1)

/-- Laplace expansion of the first column of an arbitrary square polynomial matrix.
    Fuel equals matrix order; the zero-sized determinant is 1. -/
def det : Nat → List (List Poly) → Poly
  | 0, _ => [1]
  | n+1, rows =>
    (rows.zipIdx).foldl (fun acc (row,j) =>
      let a := row.headD []
      if a.all (· == 0) then acc else
      let minor := (removeAt j rows).map List.tail
      let term := mul a (det n minor)
      add acc (if j % 2 = 0 then term else scale (-1) term)) []

def h (i j : Nat) : Int :=
  if i = j+1 then 1
  else if j = i+1 ∨ j = i+2 ∨ j = i+6 then 2
  else 0

def charMatrix (n : Nat) : List (List Poly) :=
  (List.range n).map fun i => (List.range n).map fun j =>
    if i = j then [0,1] else [-h i j]

def coeffs (n : Nat) : List Int := det n (charMatrix n)

def height (p : Poly) : Nat := p.foldl (fun a c => max a c.natAbs) 0

/-- The witness has the required diagonal, subdiagonal and entry population. -/
theorem witness_population (i j : Nat) : h i j = 0 ∨ h i j = 1 ∨ h i j = 2 := by
  unfold h
  split
  next => exact Or.inr (Or.inl rfl)
  next =>
    split
    next => exact Or.inr (Or.inr rfl)
    next => exact Or.inl rfl

theorem witness_diagonal (i : Nat) : h i i = 0 := by simp [h]
theorem witness_subdiagonal (i : Nat) : h (i+1) i = 1 := by simp [h]
theorem witness_below (i j : Nat) (a : j+1 < i) : h i j = 0 := by
  unfold h
  split
  next he => omega
  next =>
    split
    next he => omega
    next => rfl

/-- Literal polynomial determinant, not the Hessenberg recurrence in the manuscript. -/
theorem witness_charpoly : coeffs 8 = [-8,-100,-56,80,60,-12,-14,0,1] := by decide

theorem witness_height : height (coeffs 8) = 100 := by decide

theorem witness_refutes_96 : 96 < height (coeffs 8) := by decide

/-- Check the exact rational inequality for the manuscript's growth bound. -/
theorem growth_81_40 : 81^6 < 40*81^5 + 2*40^2*81^4 + 2*40^6 := by decide

/-- Gaussian integer arithmetic for a pole of a Toeplitz generating function. -/
abbrev GInt := Int × Int

def gadd (x y : GInt) : GInt := (x.1+y.1, x.2+y.2)
def gmul (x y : GInt) : GInt := (x.1*y.1-x.2*y.2, x.1*y.2+x.2*y.1)
def gscale (c : Int) (x : GInt) : GInt := (c*x.1,c*x.2)
def gpow (x : GInt) : Nat → GInt
  | 0 => (1,0)
  | n+1 => gmul x (gpow x n)
def normsq (x : GInt) : Int := x.1^2+x.2^2

def A : GInt := (428,2098)
def d : Int := 1000
def numerator : GInt :=
  gadd (gadd (gadd (gadd (gpow A 7) (gscale (2*d^2) (gpow A 5)))
    (gscale (2*d^3) (gpow A 4))) (gscale (2*d^6) A)) (2*d^7,0)

theorem pole_abs_gt_2141 : (2141 : Int)^2 < normsq A := by decide

theorem argument_abs_lt_one : normsq numerator < d^2 * (normsq A)^6 := by decide

/-- At t=50/117, t+2t^3/(1-t^2)+2t^2/(1-t^4) < 1. -/
theorem upper_117_50 :
  (50 : Int)*(117^4-50^4)+2*50^3*(117^2+50^2)+2*50^2*117^3
    < 117*(117^4-50^4) := by decide

#print axioms pole_abs_gt_2141
#print axioms argument_abs_lt_one
#print axioms upper_117_50
#print axioms witness_population
#print axioms witness_diagonal
#print axioms witness_subdiagonal
#print axioms witness_below
#print axioms witness_charpoly
#print axioms witness_height
#print axioms witness_refutes_96
#print axioms growth_81_40
end CPDB11Review46
