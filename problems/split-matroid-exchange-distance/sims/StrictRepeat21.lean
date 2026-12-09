import Std

namespace StrictRepeat21

-- Two distinct constraints cannot both be tight.
theorem unique_tight (r u v overlap : Nat)
    (hstrict : r + overlap + 1 ≤ u+v) (hunion : u+v ≤ r+overlap) : False := by omega

-- At a feasible row tight in J, H contains strictly more H\J
-- elements of the pivot than there are available outside-J slots in the row.
theorem absent_buffer (r u v inter hOutside : Nat)
    (hstrict : r+inter+1 ≤ u+v) (hcount : u ≤ inter+hOutside)
    (hcap : v ≤ r) : r-v < hOutside := by omega

-- The strict inequality gives slack at every other hyperedge sufficient
-- to admit every outside-pivot element of H and one extra element.
theorem safe_band (r u v overlap bInter bOutside ext slack : Nat)
    (hstrict : r+overlap+1 ≤ u+v)
    (hparts : r+bInter = u+(v-slack)+bOutside)
    (hcap : slack ≤ v) (hext : overlap = bInter+ext) : ext+1 ≤ slack := by omega

-- Dual strict inequality: use signed arithmetic to make the cardinality
-- identity explicit and avoid truncated subtraction.
theorem complement_strict (n r h j inter u v : Int)
    (hs : r+inter+1 ≤ u+v) :
    (n-r)+(n-h-j+inter)+1 ≤ (n-h-r+u)+(n-j-r+v) := by omega

theorem split_cost (s t u : Nat) (hs : 2 ≤ s) (ht : 2 ≤ t) (hu : 2 ≤ u)
    (h : t+u=s+1) : 3*(t-1)/2+3*(u-1)/2 ≤ 3*(s-1)/2 := by omega

theorem buffer_cost (s : Nat) (h : 3 ≤ s) : s ≤ 3*(s-1)/2 := by omega

-- If W ≤ 2rk/3 and D ≥ W/k, then 3(W-D)/2 ≤ r(k-1).
-- Here the two multiplied hypotheses are supplied by elementary counting.
theorem low_discrepancy (k r W D : Nat) (hk : 1 ≤ k)
    (hW : 3*W ≤ 2*r*k) (hD : W ≤ k*D) :
    3*(W-D)/2 ≤ r*(k-1) := by
  by_cases h : D ≤ W
  · have hh : k*(3*(W-D)) ≤ 2*r*k*(k-1) := by
      -- multiply the bound on W by (k-1) and use W ≤ kD.
      have h1 := Nat.mul_le_mul_right (k-1) hW
      have h2 := Nat.mul_le_mul_left 3 hD
      have h3 : k*(W-D) ≤ (k-1)*W := by
        have he : k*W = (k-1)*W+W := by
          have hk1 : k-1+1=k := by omega
          calc
            k*W = (k-1+1)*W := by rw [hk1]
            _ = (k-1)*W+W := by simp [Nat.add_mul]
        rw [Nat.mul_sub_left_distrib]
        omega
      calc
        k*(3*(W-D)) = 3*(k*(W-D)) := by ac_rfl
        _ ≤ 3*((k-1)*W) := Nat.mul_le_mul_left _ h3
        _ = (3*W)*(k-1) := by ac_rfl
        _ ≤ 2*r*k*(k-1) := h1
    have hh2 : 3*(W-D)*k ≤ (2*(r*(k-1)))*k := by
      simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hh
    have hpos : 0 < k := by omega
    have hbound := Nat.le_of_mul_le_mul_right hh2 hpos
    omega
  · have hz : W-D=0 := by omega
    simp [hz]

#print axioms unique_tight
#print axioms absent_buffer
#print axioms safe_band
#print axioms complement_strict
#print axioms split_cost
#print axioms buffer_cost
#print axioms low_discrepancy
end StrictRepeat21
