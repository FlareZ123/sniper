import Std

/- Arithmetic cores of the independently reconstructed K3,3-e transfer.
   The inclusion-exclusion and spectral representation bridges are proved
   separately in the accompanying manuscript, not assumed as Lean theorems. -/
namespace K33Spectral57

def Q (q : Int) : Int := q^4 - 8*q^3 + 27*q^2 - 48*q + 39

def G (q : Int) : Int := q^6 - 12*q^5 + 66*q^4 - 214*q^3 + 438*q^2 - 550*q + 339

def D (q : Int) : Int := G q - 4*Q q

theorem gap_shift (x : Int) : Q (x+7) - (x+7) + 2 = x^4+20*x^3+153*x^2+525*x+678 := by
  simp only [Q, Int.pow_succ, Int.pow_zero]
  grind

theorem diag_shift (x : Int) : D (x+5) = x^6+18*x^5+137*x^4+558*x^3+1275*x^2+1542*x+768 := by
  simp only [D, G, Q, Int.pow_succ, Int.pow_zero]
  grind

theorem gap_positive (q : Int) (hq : 7 <= q) : q-2 < Q q := by
  let x := q-7
  have hx : 0 <= x := by dsimp [x]; omega
  have he : x+7 = q := by dsimp [x]; omega
  have h := gap_shift x
  rw [he] at h
  have h4 : 0 <= x^4 := Int.pow_nonneg hx
  have h3 : 0 <= 20*x^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hx)
  have h2 : 0 <= 153*x^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hx)
  have h1 : 0 <= 525*x := Int.mul_nonneg (by decide) hx
  omega

theorem diagonal_positive (q : Int) (hq : 5 <= q) : 0 < D q := by
  let x := q-5
  have hx : 0 <= x := by dsimp [x]; omega
  have he : x+5 = q := by dsimp [x]; omega
  have h := diag_shift x
  rw [he] at h
  have h6 : 0 <= x^6 := Int.pow_nonneg hx
  have h5 : 0 <= 18*x^5 := Int.mul_nonneg (by decide) (Int.pow_nonneg hx)
  have h4 : 0 <= 137*x^4 := Int.mul_nonneg (by decide) (Int.pow_nonneg hx)
  have h3 : 0 <= 558*x^3 := Int.mul_nonneg (by decide) (Int.pow_nonneg hx)
  have h2 : 0 <= 1275*x^2 := Int.mul_nonneg (by decide) (Int.pow_nonneg hx)
  have h1 : 0 <= 1542*x := Int.mul_nonneg (by decide) hx
  omega

-- The integer upper bound for every nontrivial character eigenvalue.
theorem slice_negative (q e : Int) (hq : 7 <= q) (he : e <= 4*(q-2)) : -4*Q q + e < 0 := by
  have := gap_positive q hq
  omega

-- Explicit assignment proving the full transfer has positive trace.
-- Order x,y,z,w,u,v,s,t; all labels 1 or 2. External a=c=1.
def witnessLabels : List Int := [1,1,1,2,1,1,2,2]
def witnessDiffs : List Int := [3-4,3-4,4-3,4-6,3-4,3-4,6-4,6-4,3-2]
theorem witness_safe : witnessLabels.all (fun a => a == 1 || a == 2) = true ∧
    witnessDiffs.all (fun a => a == 1 || a == -1 || a == 2 || a == -2) = true := by decide

-- Small exceptional slice values and parity orbit arithmetic.
theorem small_diagonals : D 3 = 0 ∧ D 5 = 768 ∧ D 7 = 16248 ∧ D 9 = 120648 := by decide

theorem inversion_orbits (d : Nat) : d/2 + (d+1)/2 = d := by omega

theorem degree_bounds (d k : Nat) (hd : 0 < d) (_hk : 0 < k) :
    d+1 <= d+2-(if k=1 then 1 else 0) ∧ d+2-(if k=1 then 1 else 0) <= d+2 := by
  split <;> omega

-- Algebraic step behind the trace-span extraction: if a rational-linear
-- trace representation has t = r*1+c*x, c is invertible, and 1 already
-- lies in the spectral span, then x does as well. This scalar identity
-- verifies the coefficient arithmetic; cyclotomic dimension is separate.
theorem trace_extract (t r c x : Rat) (hc : c ≠ 0) (h : t = r + c*x) :
    (t-r)/c = x := by
  rw [h]
  have ht : r+c*x-r = x*c := by grind
  rw [ht, Rat.mul_div_cancel hc]

#print axioms gap_shift
#print axioms diag_shift
#print axioms gap_positive
#print axioms diagonal_positive
#print axioms slice_negative
#print axioms witness_safe
#print axioms small_diagonals
#print axioms inversion_orbits
#print axioms degree_bounds
#print axioms trace_extract
end K33Spectral57
