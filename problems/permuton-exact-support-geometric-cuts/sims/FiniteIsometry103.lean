import Std

namespace FiniteIsometry103

-- All arithmetic in the phase interval lemma is scaled by a common denominator.
theorem firstCase (D t l r : Int) (_hD : 0 < D)
    (ht : 0 ≤ t) (ht' : 2*t ≤ D) (hl : 2*l = 0)
    (hr : 2*r = D-t) :
    l ≤ r ∧ 2*(r-l) = D-t ∧ 2*r ≤ D ∧
      D-t-r = r ∧ D-t-l ≥ r := by omega

theorem secondCase (D t l r : Int) (_hD : 0 < D)
    (ht : D < 2*t) (_ht' : t ≤ D)
    (hl : 2*l = D-t) (hr : 2*r = D) :
    l ≤ r ∧ 2*(r-l) = t ∧ 2*r ≤ D ∧
      D-t-l = l ∧ D-t-r ≤ l := by omega

theorem budget (q T n extra : Nat) (hg : n ≤ q*T)
    (hr : extra ≤ 2*n+1) : n+extra ≤ 3*(q*T)+1 := by omega

theorem totalBins (B p T : Nat) (h : T ≤ B+2*p) :
    2*B+T ≤ 3*B+2*p := by omega

theorem intervalTrim (a b e l r : Int)
    (hab : a ≤ b) (hl : l = max a (a-e))
    (hr : r = min b (b-e)) (h : l ≤ r) :
    (b-a)-(r-l) = (Int.natAbs e : Int) := by
  omega

theorem coefficientBudget (n u v : Nat) (h : u+2*v = 4*n) :
    u+2*v+2 ≤ 4*n+2 := by omega

end FiniteIsometry103
