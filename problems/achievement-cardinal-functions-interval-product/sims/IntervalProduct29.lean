import Std

def subsetSums : List Nat → List Nat
| [] => [0]
| a :: as => let s := subsetSums as; s ++ s.map (a + ·)

def coeff (as : List Nat) (k : Nat) : Nat := ((subsetSums as).filter (· == k)).length

def pfx : List Nat := [2,2,2,2,2,5,5]

def coeffs : List Nat := (List.range (pfx.sum+1)).map (coeff pfx)

def possible : List Nat :=
  coeffs ++ coeffs.map (2 * ·) ++ (List.zipWith (· + ·) (0 :: coeffs) (coeffs ++ [0]))

def spectrum : List Nat := (List.range (2^(pfx.length+1)+1)).filter (fun k => k != 0 && possible.contains k)

def candidate : List Nat := [1,2,4,5,10,12,15,20,22,25,40]

theorem exact_prefix_coeffs : coeffs = [1,0,5,0,10,2,10,10,5,20,2,20,5,10,10,2,10,0,5,0,1] := by decide

theorem exact_spectrum : spectrum = candidate := by decide

theorem triple_check : candidate.all (fun u => !(u >= 2 && candidate.contains (u+1) && (candidate.contains (2*u) || candidate.contains (2*u-1)))) = true := by decide

theorem twelve_obstruction : candidate.contains 12 = true ∧ candidate.contains 6 = false ∧ candidate.contains 24 = false := by decide

-- A factorization by the two-element spectrum {1,2} is impossible.
theorem no_double_factor (A : Nat → Prop)
    (h : ∀ x, candidate.contains x = true ↔ A x ∨ ∃ a, A a ∧ x = 2*a) : False := by
  have ht := (h 12).mp twelve_obstruction.1
  rcases ht with ha | ⟨a, ha, heq⟩
  · have hc := (h 24).mpr (Or.inr ⟨12, ha, by decide⟩)
    have hn := twelve_obstruction.2.2
    simp_all
  · have ha6 : a = 6 := by omega
    subst a
    have hc := (h 6).mpr (Or.inl ha)
    have hn := twelve_obstruction.2.1
    simp_all

#print axioms exact_prefix_coeffs
#print axioms exact_spectrum
#print axioms triple_check
#print axioms twelve_obstruction
#print axioms no_double_factor
