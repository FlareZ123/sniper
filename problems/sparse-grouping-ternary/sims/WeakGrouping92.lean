import Std

namespace WeakGrouping92

/-- A largest exact m-grid prefix retains more than half of the length. -/
theorem topPrefix (n m : Nat) (hm : 0 < m) (hn : m ≤ n) :
    m ≤ m*(n/m) ∧ m*(n/m) ≤ n ∧ n < 2*(m*(n/m)) := by
  have ht := Nat.div_pos hn hm
  have htail := Nat.mod_lt n hm
  have hsum := Nat.div_add_mod n m
  have hbase := Nat.mul_le_mul_left m (show 1 ≤ n/m by omega)
  rw [Nat.mul_one] at hbase
  omega

/-- A block of width k≤L intersects at most two consecutive aligned L-cells.
    Endpoints are half-open, and a+k-1 is the last included integer. -/
theorem blockSpan (a k L : Nat) (hk : 0 < k) (hL : k ≤ L) :
    a/L ≤ (a+k-1)/L ∧ (a+k-1)/L ≤ a/L+1 := by
  have hLp : 0 < L := by omega
  have ha := Nat.div_add_mod a L
  have hr := Nat.mod_lt a hLp
  have hmul : L*(a/L+2) = L*(a/L)+2*L := by grind
  have hupper : a+k-1 < (a/L+2)*L := by
    rw [Nat.mul_comm (a/L+2) L, hmul]
    omega
  have hu := (Nat.div_lt_iff_lt_mul hLp).2 hupper
  have hl : a/L ≤ (a+k-1)/L := Nat.div_le_div_right (show a ≤ a+k-1 by omega)
  omega

/-- Two extreme k-blocks indexed j≤v that intersect an L-window starting at x
    bound the whole consecutive index span. In particular at most 3L/k blocks
    can be assigned to that window when k≤L. -/
theorem incidenceCapacity (j v k L x : Nat) (hjv : j ≤ v)
    (_hk : 0 < k) (hkl : k ≤ L) (hleft : x < (j+1)*k)
    (hright : v*k < x+L) :
    (v-j+1)*k ≤ L+2*k ∧ (v-j+1)*k ≤ 3*L := by
  have e : v-j+1+j = v+1 := by omega
  have hh : (v-j+1)*k+j*k = v*k+k := calc
    _ = (v-j+1+j)*k := (Nat.add_mul _ _ _).symm
    _ = (v+1)*k := congrArg (fun z : Nat => z*k) e
    _ = v*k+k := by simp [Nat.add_mul]
  have hleft' : x < j*k+k := by simpa [Nat.add_mul] using hleft
  omega

/-- Choosing one of two pieces preserves at least half the block mass. -/
theorem halfAllocation (a b : Nat) : a+b ≤ 2*max a b := by omega

/-- If h=u^2≤v^2, then h≤u*v, the scalar inequality used when bounding
    sum sqrt(h_j) below by (sum h_j)/sqrt(capacity). -/
theorem sqrtCapacity (u v : Rat) (hu : 0 ≤ u) (hv : u ≤ v) : u*u ≤ u*v :=
  Rat.mul_le_mul_of_nonneg_left hv hu

/-- The factor 384 in the final estimate comes from the two half-losses,
    the 2-piece allocation, the 3L/k incidence capacity, and 2sqrt(delta).
    This cross-multiplied statement does not approximate square roots. -/
theorem constant384 (c d x : Rat) (hc : 0 ≤ c) (_hd : 0 ≤ d)
    (_hx : 0 ≤ x) (h1 : c ≤ 8*x) (h2 : x*x ≤ 6*d) : c*c ≤ 384*d := by
  have h0 : 0 ≤ 8*x := by grind
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 hc
  have h4 := Rat.mul_le_mul_of_nonneg_right h1 h0
  have h5 := Rat.mul_le_mul_of_nonneg_left h2 (show (0:Rat) ≤ 64 by decide)
  grind

#print axioms topPrefix
#print axioms blockSpan
#print axioms incidenceCapacity
#print axioms halfAllocation
#print axioms sqrtCapacity
#print axioms constant384
end WeakGrouping92
