import Lean

namespace ForestLocalityAgent20

def pos (x : Int) : Int := max x 0

def pairTerm (d s t : Int) : Int := pos (d+s) + pos (d+t) - pos d

theorem pair_ge (d s t : Int) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    pairTerm d s t ≥ pos (d+s) ∧ pairTerm d s t ≥ pos (d+t) := by
  unfold pairTerm pos
  omega

theorem positive_pair (d s t : Int) (hd : 0 < d) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    pairTerm d s t = d+s+t := by
  unfold pairTerm pos
  omega

theorem outside_charge (d e s t : Int) (hd : 0 < d) (he : d ≤ e)
    (hs : 0 ≤ s) (ht : 0 ≤ t) : pairTerm e s t ≥ s ∧ pairTerm e s t ≥ t := by
  unfold pairTerm pos
  omega

theorem inside_charge (d d1 d2 s t u : Int) (hd : 0 < d)
    (hs : 0 ≤ s) (ht : 0 ≤ t) (hu : 0 ≤ u) (h : d1+d2=d-1-s) :
    pairTerm d1 t s + pairTerm d2 s u ≥ s := by
  have h1 := (pair_ge d1 t s ht hs).2
  have h2 := (pair_ge d2 s u hs hu).1
  unfold pos at h1 h2
  omega

theorem incompatible_before (xj xi yj yi : Int) (hxy : xi ≤ yi) (hy : yi ≤ yj) :
    xj-yj-1 ≤ pos (xj-xi-1) := by
  unfold pos
  omega

theorem incompatible_after (xj xi yj yi : Int) (hxy : xi ≤ yi) (hx : xj ≤ xi) :
    xj-yj-1 ≤ pos (yi-yj-1) := by
  unfold pos
  omega

theorem flag_boundary_charge (n s t ax ay m hx hy : Int)
    (hhx : hx ≥ ax - n*m - s) (hhy : hy ≥ n*m - ay - (n-t)) :
    hx+hy+(s-t+1) ≥ ax-ay-n+1 := by omega

theorem width_charge (d z : Int) (hd : 2 ≤ d) (hz : 0 ≤ z) (hz' : z ≤ d) :
    pos (z-1)+pos (d-z-1) ≥ d-2 := by
  unfold pos
  omega

theorem width_bound (n d K : Nat) (hn : 2 ≤ n) (hd : 2 ≤ d) (hK : 1 ≤ K)
    (h : (n-1)*(d-2)+1 ≤ K) : d ≤ 2+(K-1)/(n-1) := by
  have hp : 0 < n-1 := by omega
  have hm : (d-2)*(n-1) ≤ K-1 := by
    rw [Nat.mul_comm]
    omega
  have hb : d-2 ≤ (K-1)/(n-1) := (Nat.le_div_iff_mul_le hp).2 hm
  omega

#print axioms pair_ge
#print axioms positive_pair
#print axioms outside_charge
#print axioms inside_charge
#print axioms incompatible_before
#print axioms incompatible_after
#print axioms flag_boundary_charge
#print axioms width_charge
#print axioms width_bound
end ForestLocalityAgent20
