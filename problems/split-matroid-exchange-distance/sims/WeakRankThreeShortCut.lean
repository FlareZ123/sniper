import Lean
namespace WeakRankThreeShortCut

theorem doubled_small (s d : Nat) (hs : 4 ≤ s) (hS : s ≤ 13)
    (hd : 2*d ≤ 3*(s-2)) : 3*d ≤ 4*(s-1)+1 := by omega

theorem pair_cut (s u d : Nat) (hu : 2 ≤ u) (hs : s = u+1)
    (hd : 3*d ≤ 4*(u-1)+1) : 3*(d+1) ≤ 4*(s-1)+1 := by omega

theorem quadruple_cut (s u d : Nat) (hu : 2 ≤ u) (hs : s = u+3)
    (hd : 3*d ≤ 4*(u-1)+1) : 3*(d+4) ≤ 4*(s-1)+1 := by omega

theorem bound_no_excess (s d : Nat) (hs : 2 ≤ s) (hd : 3*d ≤ 4*(s-1)+1)
    (hm : s % 3 ≠ 0) : 3*d ≤ 4*(s-1) := by omega

theorem cross_cut (s t u c d : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hs : t+u=s) (hc : 3*c ≤ 4*(t-1)+1) (hd : 3*d ≤ 4*(u-1)+1) :
    3*(c+d) ≤ 4*(s-1)+1 := by omega

theorem chord_cut (s t u c d : Nat) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (hs : t+u=s+1) (hc : 3*c ≤ 4*(t-1)+1) (hd : 3*d ≤ 4*(u-1)+1)
    (hm : t % 3 ≠ 0 ∨ u % 3 ≠ 0) : 3*(c+d) ≤ 4*(s-1)+1 := by
  rcases hm with hm | hm
  · have h := bound_no_excess t c ht hc hm
    omega
  · have h := bound_no_excess u d hu hd hm
    omega

theorem bad_distances (s m : Nat) (hs : s=3*m+2) (hb : 14 ≤ s) :
    2*m+4+1 < s := by omega

theorem bad_distance_child (s dist : Nat) (hs : s % 3 = 2) (hd : dist+2 ≤ s)
    (hbad : dist % 3 ≠ 2) : (dist+1) % 3 ≠ 0 ∨ (s-dist) % 3 ≠ 0 := by omega

theorem nonexceptional_parent (s t u : Nat) (hs : t+u=s+1) (hm : s % 3 ≠ 2) :
    t % 3 ≠ 0 ∨ u % 3 ≠ 0 := by omega

theorem global_bound (w c t d : Nat) (hc : c ≤ w) (ht : t ≤ c)
    (hd : 3*d ≤ 4*(w-c)+t) : 3*d+3*c ≤ 4*w := by omega

theorem sharp_window (k w c t d : Nat) (hk : 2 ≤ k) (hc : 2 ≤ c) (hW : c ≤ w)
    (ht : t ≤ c) (hd : 3*d ≤ 4*(w-c)+t) (hw : 4*w+1 ≤ 9*k) :
    d ≤ 3*(k-1) := by omega

#print axioms doubled_small
#print axioms pair_cut
#print axioms quadruple_cut
#print axioms bound_no_excess
#print axioms cross_cut
#print axioms chord_cut
#print axioms bad_distances
#print axioms bad_distance_child
#print axioms nonexceptional_parent
#print axioms global_bound
#print axioms sharp_window
end WeakRankThreeShortCut
