import Std

theorem self_term_masked (h Z d M : Nat) (hh : h ≤ Z) (hd : 0 < d) :
    max (max M h) (Z+d) = max M (Z+d) := by omega

theorem branch_exterior (e h L : Nat) (he : L ≤ h) :
    max e (max h L) = max e h := by omega

theorem branch_height_adds (x y e : Nat) :
    x + max y e = max (x+y) (x+e) := by omega

theorem exact_max_mask (x y D : Nat) (hx : x ≤ D) (hy : y ≤ D) :
    max x y = D ↔ x = D ∨ y = D := by omega

theorem cycle_size_bound (g K S A : Nat) (hg : 3 ≤ g) (_hk : 1 ≤ K)
    (ha : A = K-1) (hs : g-1 + 2*A ≤ S) : g ≤ S+1-2*(K-1) := by omega

theorem proper_cycle_subproblem (s g si : Nat) (hg : 3 ≤ g)
    (hs : si + (g-2) ≤ s) : si < s := by omega

#print axioms self_term_masked
#print axioms branch_exterior
#print axioms branch_height_adds
#print axioms exact_max_mask
#print axioms cycle_size_bound
#print axioms proper_cycle_subproblem
