import Std
namespace P4MultiRigidity54

theorem common_product (s : Nat) : 4*s*(3*s) = (6*s)*(2*s) := by
  calc
    4*s*(3*s) = (4*3)*(s*s) := by ac_rfl
    _ = (6*2)*(s*s) := rfl
    _ = (6*s)*(2*s) := by ac_rfl

theorem safe_cap (s t : Nat) (hs : 0 < s)
    (h : 4*s*t <= (6*s+1)*(2*s)) : t <= 3*s := by
  by_cases ht : t <= 3*s
  · exact ht
  · have ht' : 3*s+1 <= t := by omega
    have hm := Nat.mul_le_mul_left (4*s) ht'
    rw [Nat.mul_add, Nat.mul_one, common_product] at hm
    rw [Nat.add_mul, Nat.one_mul] at h
    omega

theorem miss_cap (s t : Nat) (hs : 0 < s)
    (h : 3*s*t <= (6*s+1)*(2*s)) : t <= 4*s := by
  by_cases ht : t <= 4*s
  · exact ht
  · have ht' : 4*s+1 <= t := by omega
    have hm := Nat.mul_le_mul_left (3*s) ht'
    have he : 3*s*(4*s) = (6*s)*(2*s) := by rw [← common_product]; ac_rfl
    rw [Nat.mul_add, Nat.mul_one, he] at hm
    rw [Nat.add_mul, Nat.one_mul] at h
    omega

theorem tight_slots (s : Nat) : (6*s+1)*(2*s) - (3*s)*(4*s) = 2*s := by
  rw [Nat.add_mul, Nat.one_mul, ← common_product]
  have he : 3*s*(4*s) = 4*s*(3*s) := by ac_rfl
  rw [he]
  omega

theorem degree_bound (s d : Nat) (hs : 0<s) (hd : d <= 6*s+2)
    (h : s*(6*s+2) <= (2*s)*(6*s+2-d)) : d <= 3*s+1 := by
  by_cases hh : d <= 3*s+1
  · exact hh
  · have hd2 : 6*s+2-d <= 3*s := by omega
    have hm := Nat.mul_le_mul_left (2*s) hd2
    have he : 2*s*(3*s) = s*(6*s) := by
      calc
        2*s*(3*s) = (2*3)*(s*s) := by ac_rfl
        _ = 6*(s*s) := rfl
        _ = s*(6*s) := by ac_rfl
    rw [he] at hm
    rw [Nat.mul_add] at h
    omega

theorem odd_slots (s l q : Nat) (hl : 1 <= l) (hq : l <= q) :
    l*s*(l-1)+(q-l)*s*l = s*l*(q-1) := by
  have he : l-1+(q-l)=q-1 := by omega
  calc
    l*s*(l-1)+(q-l)*s*l = (s*l)*(l-1)+(s*l)*(q-l) := by
      rw [show l*s*(l-1)=(s*l)*(l-1) by ac_rfl,
        show (q-l)*s*l=(s*l)*(q-l) by ac_rfl]
    _ = (s*l)*(l-1+(q-l)) := by rw [Nat.mul_add]
    _ = s*l*(q-1) := by rw [he]

theorem shared_slack (s : Nat) (hs : 2 <= s) : 2*s < s*(2*s) := by
  have h : 1 < s := by omega
  have hpos : 0 < 2*s := by omega
  simpa using Nat.mul_lt_mul_of_pos_right h hpos

theorem repeated_pair (s : Nat) (hs : 0 < s) :
    2*s < 3*s ∧ 2*s < 4*s ∧ 2*s < 6*s+1-4*s := by omega

#print axioms common_product
#print axioms safe_cap
#print axioms miss_cap
#print axioms tight_slots
#print axioms degree_bound
#print axioms odd_slots
#print axioms shared_slack
#print axioms repeated_pair
end P4MultiRigidity54
