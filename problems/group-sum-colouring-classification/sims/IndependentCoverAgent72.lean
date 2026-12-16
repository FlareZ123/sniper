import Lean

/- Arithmetic only. The graph-theoretic proof and cover construction are in the manuscript. -/

theorem oddColumnCut (s a z e m : Int)
    (hs : 3 <= s) (hz : z <= s-1)
    (hm : 2*m <= (s-1)*(s-2))
    (he : e <= a+z-1+m) (hd : s*a <= 2*e-1) : a <= s := by
  apply Classical.byContradiction
  intro h
  have ha : s+1 <= a := by omega
  have hp := Int.mul_le_mul_of_nonneg_left ha (show 0 <= s-2 by omega)
  simp only [Int.sub_mul, Int.mul_add, Int.mul_one, Int.mul_sub, Int.one_mul] at hm hp
  omega

theorem evenColumnBudget (s z t m : Int)
    (hs : 3 <= s) (hz : z <= s-1) (ht : 1 <= t)
    (htz : t <= z) (hm : 4*m <= t*t) :
    2*(z-t)+4*m <= (s-1)*(s-1) := by
  have hp := Int.mul_nonneg (show 0 <= s-1-t by omega)
    (show 0 <= s+t-3 by omega)
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add, Int.one_mul,
    Int.mul_one] at hp ⊢
  rw [Int.mul_comm t s] at hp
  omega

theorem evenColumnCut (s a z t e m : Int)
    (hs : 3 <= s) (hz : z <= s-1) (ht : 1 <= t)
    (htz : t <= z) (hm : 4*m <= t*t)
    (he : e <= a+z-t+2*m) (hd : s*a <= 2*e-1) : a <= s := by
  have hb := evenColumnBudget s z t m hs hz ht htz hm
  apply Classical.byContradiction
  intro h
  have ha : s+1 <= a := by omega
  have hp := Int.mul_le_mul_of_nonneg_left ha (show 0 <= s-2 by omega)
  simp only [Int.sub_mul, Int.mul_add, Int.mul_one, Int.mul_sub, Int.one_mul] at hp hb
  omega

theorem degreeTwoCut (a z e : Int) (hz : z <= 1)
    (he : e <= a+z-1) (hd : 2*a <= 2*e-1) : False := by omega

theorem triangleFreeConflict (s a z : Int) (ha : a <= s)
    (hz : z <= s-1) (hn : 2*s <= a+z) : False := by omega

theorem roundedOverhead (R b x y q : Int) (hR : 0 < R) (hq : 0 < q)
    (hx : R*(x-1) < b) (hx' : b <= R*x)
    (hy : R*(y-1) < q*b) (hy' : q*b <= R*y) :
    0 <= q*x-y ∧ q*x-y < q := by
  have h1 := Int.mul_le_mul_of_nonneg_left hx' (show 0 <= q by omega)
  have h2 := Int.mul_lt_mul_of_pos_left hx hq
  rw [← Int.mul_assoc, Int.mul_comm q R, Int.mul_assoc] at h1 h2
  rw [Int.mul_sub] at h2 hy
  simp only [Int.mul_sub, Int.mul_one] at h2 hy
  constructor
  · apply Classical.byContradiction
    intro h
    have hl : q*x <= y-1 := by omega
    have hl' := Int.mul_le_mul_of_nonneg_left hl (show 0 <= R by omega)
    simp only [Int.mul_sub, Int.mul_one] at hl'
    omega
  · apply Classical.byContradiction
    intro h
    have hl : y <= q*x-q := by omega
    have hl' := Int.mul_le_mul_of_nonneg_left hl (show 0 <= R by omega)
    simp only [Int.mul_sub] at hl'
    omega

theorem coverBudget (k a r c g : Int) (hk : 12 <= k)
    (ha : 4*a <= k) (hr : 4*r <= k) (hg : 12*(c*g) <= k) :
    r+3*(c*g+1) <= k-a := by omega

#print axioms oddColumnCut
#print axioms evenColumnBudget
#print axioms evenColumnCut
#print axioms degreeTwoCut
#print axioms triangleFreeConflict
#print axioms roundedOverhead
#print axioms coverBudget
