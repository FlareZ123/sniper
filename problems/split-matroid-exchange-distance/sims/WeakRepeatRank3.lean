import Std

namespace WeakRepeatRank3

-- The two adjacent blockers contain s-3 shared moving labels.
theorem chordless_cutoff (r s u v inter : Nat)
    (hu : u < r) (hv : v < r) (hWeak : r + inter ≤ u + v)
    (hShared : s ≤ inter + 3) : s ≤ r + 1 := by omega

-- Complementation transports the weak inequality, when expressed without
-- truncated subtraction.
theorem complement_weak (n r r' h k inter hc kc interc u v uc vc : Nat)
    (hr : r + r' = n) (hh : h + hc = n) (hk : k + kc = n)
    (hi : interc + h + k = n + inter)
    (hu : uc + r = hc + u) (hv : vc + r = kc + v)
    (hw : r + inter ≤ u + v) : r' + interc ≤ uc + vc := by omega

theorem chord_cost (s t u : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t + u = s + 1) : 3*(t-1)/2 + 3*(u-1)/2 ≤ 3*(s-1)/2 := by omega

theorem cross_cost (s t u : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t + u = s) : 3*(t-1)/2 + 3*(u-1)/2 + 1 ≤ 3*(s-1)/2 := by omega

theorem sharp_regime (w q k : Nat) (hk : 1 ≤ k)
    (hq : q ≤ w) (h : w - q ≤ 2*(k-1)) : 3*(w-q)/2 ≤ 3*(k-1) := by omega

theorem one_parallel_cap (u v : Nat) (hu : u = 1) (hv : v = 1)
    (inter : Nat) : ¬ (3 + inter ≤ u+v) := by omega

theorem parallel_line_disjoint (inter : Nat) (h : 3 + inter ≤ 1 + 2) : inter = 0 := by omega

end WeakRepeatRank3
#print axioms WeakRepeatRank3.chordless_cutoff
#print axioms WeakRepeatRank3.complement_weak
#print axioms WeakRepeatRank3.chord_cost
#print axioms WeakRepeatRank3.cross_cost
#print axioms WeakRepeatRank3.sharp_regime
#print axioms WeakRepeatRank3.one_parallel_cap
#print axioms WeakRepeatRank3.parallel_line_disjoint
