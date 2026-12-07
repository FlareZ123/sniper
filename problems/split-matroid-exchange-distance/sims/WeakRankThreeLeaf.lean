import Lean

/-! Arithmetic of the rank-three leaf-pairing improvement. The matroid and
   scheduling arguments are in the accompanying manuscript, not formalized here. -/
namespace WeakRankThreeLeaf

theorem leaf_pairing (p t q m cost : Nat)
    (hm : t ≤ 6*m + 7*q + 3*p + 1)
    (hc : cost + m ≤ p + 3*t + 4*q) :
    17*cost ≤ 25*(p + 2*t + 3*q) + 1 := by omega

theorem uniform_ratio (n cost : Nat) (hn : 3 ≤ n)
    (hc : 17*cost ≤ 25*n + 1) : 19*cost ≤ 28*n := by omega

theorem double_cross (s t u c d : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hs : t+u=s) (hc : 2*c ≤ 3*(t-1)) (hd : 2*d ≤ 3*(u-1)) :
    2*(c+d) ≤ 3*(s-2) := by omega

theorem double_chord (s t u c d : Nat) (ht : 4 ≤ t) (hu : 2 ≤ u)
    (hs : t+u=s+1) (hc : 2*c ≤ 3*(t-2)) (hd : 2*d ≤ 3*(u-1)) :
    2*(c+d) ≤ 3*(s-2) := by omega

theorem double_small (s cost : Nat) (hs : 4 ≤ s) (hb : s ≤ 13)
    (hc : 2*cost ≤ 3*(s-2)) : 19*cost ≤ 28*(s-1) := by omega

theorem ratio_cross (s t u c d : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hs : t+u=s) (hc : 19*c ≤ 28*(t-1)+1)
    (hd : 19*d ≤ 28*(u-1)+1) : 19*(c+d) ≤ 28*(s-1) := by omega

theorem ratio_chord (s t u c d : Nat) (ht : 4 ≤ t) (hu : 4 ≤ u)
    (hs : t+u=s+1) (hc : 19*c ≤ 28*(t-1))
    (hd : 19*d ≤ 28*(u-1)) : 19*(c+d) ≤ 28*(s-1) := by omega

theorem global_bound (w c t dist : Nat) (hw : c ≤ w) (ht : t ≤ c)
    (hd : 19*dist ≤ 28*(w-c)+t) : 19*dist + 27*c ≤ 28*w := by omega

theorem sharp_window (k w c t dist : Nat) (hk : 2 ≤ k) (hc : 2 ≤ c)
    (hw : c ≤ w) (ht : t ≤ c) (hd : 19*dist ≤ 28*(w-c)+t)
    (hwin : 28*w ≤ 57*k+15) : dist ≤ 3*(k-1) := by omega

#print axioms leaf_pairing
#print axioms uniform_ratio
#print axioms double_cross
#print axioms double_chord
#print axioms double_small
#print axioms ratio_cross
#print axioms ratio_chord
#print axioms global_bound
#print axioms sharp_window
end WeakRankThreeLeaf
