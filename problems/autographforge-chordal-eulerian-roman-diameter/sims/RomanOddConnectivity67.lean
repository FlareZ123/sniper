import Std

namespace RomanOddConnectivity67

/-- Layer sizes for the even-Roman, odd-k extremal family. -/
def layerSize (k t i : Nat) : Nat :=
  if i = 0 ∨ i = 3*t-1 then 2 else if i % 3 = 1 then k else k+1

def order (k t : Nat) : Nat := 2 + (t-1)*(3*k+2) + (k+2)

theorem exact_order (k t : Nat) (ht : 0 < t) :
    order k t = 3*k*t+2*t-2*k+2 := by
  unfold order
  have hmul : (t-1)*(3*k+2) = t*(3*k+2) - (3*k+2) := by
    have ht1 : 1 ≤ t := by omega
    rw [Nat.sub_mul, Nat.one_mul]
  have hcomm : t*(3*k) = 3*k*t := by ac_rfl
  have htwo : t*2 = 2*t := by ac_rfl
  have hexpand : t*(3*k+2) = 3*k*t+2*t := by
    calc
      t*(3*k+2) = t*(3*k)+t*2 := by rw [Nat.mul_add]
      _ = 3*k*t+2*t := by rw [hcomm, htwo]
  rw [hmul, hexpand]
  have hkt : 3*k ≤ 3*k*t := by
    calc
      3*k = (3*k)*1 := by omega
      _ ≤ (3*k)*t := Nat.mul_le_mul_left (3*k) (by omega)
      _ = 3*k*t := by ac_rfl
  have hle : 3*k+2 ≤ 3*k*t+2*t := by omega
  have hleft : (3*k*t+2*t-(3*k+2))+(k+2) =
      3*k*t+2*t+(k+2)-(3*k+2) := by
    calc
      _ = (k+2)+(3*k*t+2*t-(3*k+2)) := by omega
      _ = (k+2)+(3*k*t+2*t)-(3*k+2) := by
        rw [← Nat.add_sub_assoc hle]
      _ = 3*k*t+2*t+(k+2)-(3*k+2) := by omega
  have h2kbound : 2*k ≤ 3*k*t+2*t := by omega
  have hright : 3*k*t+2*t+2-2*k = 3*k*t+2*t-2*k+2 :=
    Nat.sub_add_comm (m := 2) h2kbound
  calc
    2 + (3*k*t+2*t-(3*k+2)) + (k+2) =
        2 + ((3*k*t+2*t-(3*k+2))+(k+2)) := by omega
    _ = 2 + (3*k*t+2*t+(k+2)-(3*k+2)) := by rw [hleft]
    _ = 3*k*t+2*t+2-2*k := by omega
    _ = 3*k*t+2*t-2*k+2 := hright

theorem endpoint_degree_even (k : Nat) (hk : k % 2 = 1) :
    (k+1) % 2 = 0 := by omega

theorem first_window_odd (k : Nat) (hk : k % 2 = 1) :
    (2+k+(k+1)) % 2 = 1 := by omega

theorem middle_window_odd (k : Nat) (hk : k % 2 = 1) :
    (k+(k+1)+(k+1)) % 2 = 1 := by omega

theorem middle_window_odd_rotated (k : Nat) (hk : k % 2 = 1) :
    ((k+1)+(k+1)+k) % 2 = 1 := by omega

theorem last_window_odd (k : Nat) (hk : k % 2 = 1) :
    ((k+1)+k+2) % 2 = 1 := by omega

/-- Every length-three window in the layer sequence has odd total size. -/
theorem every_window_odd (k t i : Nat) (hk : k % 2 = 1)
    (ht : 0 < t) (hi : i < 3*t-2) :
    (layerSize k t i + layerSize k t (i+1) + layerSize k t (i+2)) % 2 = 1 := by
  by_cases ht1 : t = 1
  · have hi0 : i = 0 := by omega
    subst i
    subst t
    simp [layerSize, hk]
  · by_cases h0 : i = 0
    · subst i
      have h1last : 1 ≠ 3*t-1 := by omega
      have h2last : 2 ≠ 3*t-1 := by omega
      have h1mod : 1 % 3 = 1 := by decide
      have h2mod : 2 % 3 ≠ 1 := by decide
      have hkplus : (k+1) % 2 = 0 := by simp [Nat.add_mod, hk]
      simp [layerSize, h1last, h2last, h1mod, h2mod, Nat.add_mod, hk, hkplus]
    · by_cases hlast : i+2 = 3*t-1
      · have h0last : i ≠ 3*t-1 := by omega
        have h1last : i+1 ≠ 3*t-1 := by omega
        have hmod0 : i % 3 = 0 := by
          have h := congrArg (fun n : Nat => n % 3) (by omega : i+3 = 3*t)
          simp at h
          omega
        have hmod1 : (i+1) % 3 = 1 := by omega
        have hkplus : (k+1) % 2 = 0 := by simp [Nat.add_mod, hk]
        simp [layerSize, h0, hlast, h0last, h1last, hmod0, hmod1, Nat.add_mod, hk, hkplus]
      · have h0last : i ≠ 3*t-1 := by omega
        have h1last : i+1 ≠ 3*t-1 := by omega
        have h2last : i+2 ≠ 3*t-1 := hlast
        have hbound : i % 3 < 3 := Nat.mod_lt i (by decide)
        have hmod : i % 3 = 0 ∨ i % 3 = 1 ∨ i % 3 = 2 := by omega
        rcases hmod with hmod | hmod | hmod
        · have hmod1 : (i+1) % 3 = 1 := by omega
          have hmod2 : (i+2) % 3 = 2 := by omega
          have hkplus : (k+1) % 2 = 0 := by simp [Nat.add_mod, hk]
          simp [layerSize, h0, hlast, h0last, h1last, hmod, hmod1, hmod2, Nat.add_mod, hk, hkplus]
        · have hmod1 : (i+1) % 3 = 2 := by omega
          have hmod2 : (i+2) % 3 = 0 := by omega
          have hkplus : (k+1) % 2 = 0 := by simp [Nat.add_mod, hk]
          simp [layerSize, h0, hlast, h0last, h1last, hmod, hmod1, hmod2, Nat.add_mod, hk, hkplus]
        · have hmod1 : (i+1) % 3 = 0 := by omega
          have hmod2 : (i+2) % 3 = 1 := by omega
          have hkplus : (k+1) % 2 = 0 := by simp [Nat.add_mod, hk]
          simp [layerSize, h0, hlast, h0last, h1last, hmod, hmod1, hmod2, Nat.add_mod, hk, hkplus]

/-- Internal degrees in the full-join layer graph are even. -/
theorem interior_degree_even (k t i : Nat) (hk : k % 2 = 1)
    (ht : 0 < t) (hi : i < 3*t-2) :
    (layerSize k t i + layerSize k t (i+1) + layerSize k t (i+2) - 1) % 2 = 0 := by
  have h := every_window_odd k t i hk ht hi
  omega

/-- The diameter bound rules out every Roman weight below 2t at diameter 3t-1. -/
theorem diameter_forces_roman_lower_bound (t r : Nat) (ht : 0 < t)
    (hdiam : 3*t ≤ r + r/2)
    (hr : r ≤ 2*t-1) : False := by
  omega

#print axioms exact_order
#print axioms endpoint_degree_even
#print axioms every_window_odd
#print axioms interior_degree_even
#print axioms diameter_forces_roman_lower_bound

end RomanOddConnectivity67
