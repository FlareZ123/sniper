import Std

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace CongruentRun135

/-- A positive integer is congruent when it is the area of a right triangle
with three strictly positive rational sides. The area equation avoids division. -/
def Congruent (n : Nat) : Prop :=
  ∃ a b c : Rat, 0 < a ∧ 0 < b ∧ 0 < c ∧
    a*a+b*b=c*c ∧ a*b=2*(n : Rat)

/-- Literal descent data are converted to rational sides; each theorem below
checks the right-triangle and area equations themselves. -/
def sides (s d1 d2 u1 u2 u3 u4 : Nat) : Rat × Rat × Rat :=
  let a := d1*u1^2
  let b := d2*u2^2
  let p := u1*u2*u3*u4
  (mkRat (s*(a*a-b*b) : Nat) p,
   mkRat (s*(2*a*b) : Nat) p,
   mkRat (s*(a*a+b*b) : Nat) p)

def sides8783194 : Rat × Rat × Rat := sides 1 1 54554 621441 2540 67711 185009
theorem congruent8783194 : Congruent 8783194 := by
  refine ⟨sides8783194.1, sides8783194.2.1, sides8783194.2.2, ?_⟩
  decide +kernel

def sides8783195 : Rat × Rat × Rat := sides 1 5 1 224577960892768 215339028900041 546394729075401 342284417351
theorem congruent8783195 : Congruent 8783195 := by
  refine ⟨sides8783195.1, sides8783195.2.1, sides8783195.2.2, ?_⟩
  decide +kernel

def sides8783200 : Rat × Rat × Rat := sides 20 2 1 326300781886295885 207719870250449273 4829660094998001 412064140665446161
theorem congruent8783200 : Congruent 8783200 := by
  refine ⟨sides8783200.1, sides8783200.2.1, sides8783200.2.2, ?_⟩
  decide +kernel

def sides8783201 : Rat × Rat × Rat := sides 7 29 6181 1385 46 8289 6523
theorem congruent8783201 : Congruent 8783201 := by
  refine ⟨sides8783201.1, sides8783201.2.1, sides8783201.2.2, ?_⟩
  decide +kernel

def sides8783202 : Rat × Rat × Rat := sides 1 1 642 159453226670807 257654907100 159586814432057 1362103430273
theorem congruent8783202 : Congruent 8783202 := by
  refine ⟨sides8783202.1, sides8783202.2.1, sides8783202.2.2, ?_⟩
  decide +kernel

def sides8783203 : Rat × Rat × Rat := sides 1 1 3613 1420 3 397 103
theorem congruent8783203 : Congruent 8783203 := by
  refine ⟨sides8783203.1, sides8783203.2.1, sides8783203.2.2, ?_⟩
  decide +kernel

/-- For a natural integer, absence of every nontrivial square divisor is
exactly squarefreeness. This formulation does not require a prime library. -/
def NoSquareDivisor (n : Nat) : Prop :=
  ∀ d : Nat, 2 ≤ d → ¬ d*d ∣ n

def squarefreeCheck (n : Nat) : Bool :=
  (List.range (Nat.sqrt n+1)).all fun d => decide (d < 2 ∨ n%(d*d) ≠ 0)

theorem noSquareDivisor_of_check (n : Nat) (positive : 0 < n)
    (checked : squarefreeCheck n = true) : NoSquareDivisor n := by
  intro d hd hdiv
  have hsquare : d*d ≤ n := Nat.le_of_dvd positive hdiv
  have hbound : d < Nat.sqrt n+1 := by
    by_cases h : d < Nat.sqrt n+1
    · exact h
    · have hge : Nat.sqrt n+1 ≤ d := by omega
      have hmul := Nat.mul_le_mul hge hge
      have hsqrt : n < (Nat.sqrt n+1)*(Nat.sqrt n+1) := by
        simpa only [Nat.succ_eq_add_one] using Nat.lt_succ_sqrt n
      omega
  have hmem : d ∈ List.range (Nat.sqrt n+1) := List.mem_range.mpr hbound
  have hcheck : d < 2 ∨ n%(d*d) ≠ 0 :=
    of_decide_eq_true (List.all_eq_true.mp checked d hmem)
  cases hcheck with
  | inl hsmall => omega
  | inr hmod => exact hmod (Nat.mod_eq_zero_of_dvd hdiv)

theorem squarefree8783193 : NoSquareDivisor 8783193 :=
  noSquareDivisor_of_check 8783193 (by decide) (by decide +kernel)

theorem squarefree2195801 : NoSquareDivisor 2195801 :=
  noSquareDivisor_of_check 2195801 (by decide) (by decide +kernel)

theorem boundary_reduction :
    8783204 = 2195801*2^2 ∧ 8783193%2=1 ∧ 2195801%2=1 := by decide

#print axioms congruent8783194
#print axioms congruent8783195
#print axioms congruent8783200
#print axioms congruent8783201
#print axioms congruent8783202
#print axioms congruent8783203
#print axioms noSquareDivisor_of_check
#print axioms squarefree8783193
#print axioms squarefree2195801
#print axioms boundary_reduction

end CongruentRun135
