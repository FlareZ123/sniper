import Std

namespace MaxSpectrum144

def negOneCount (xs : List Int) : Nat := xs.count (-1)

theorem negOneCount_append (xs ys : List Int) :
    negOneCount (xs ++ ys) = negOneCount xs + negOneCount ys := by
  simp [negOneCount]

theorem universal_count_extraction (xs : List Int) (t : Nat)
    (ht : 0 < t) (h : (-1 : Int) ∉ xs) :
    negOneCount (xs ++ (([(t : Int) - 1]) ++ List.replicate (t - 1) (-1))) = t - 1 := by
  have hne : (t : Int) - 1 ≠ -1 := by
    cases t with
    | zero => omega
    | succ n =>
      rw [Int.natCast_succ]
      have hn : 0 ≤ (n : Int) := Int.natCast_nonneg n
      omega
  simp [negOneCount, List.count_append, List.count_eq_zero_of_not_mem h, hne]

#print axioms MaxSpectrum144.negOneCount_append
#print axioms MaxSpectrum144.universal_count_extraction

end MaxSpectrum144
