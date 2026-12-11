import Std

namespace OccupiedFlag55

theorem incidence_bound
    (s h a b t c v : Nat)
    (ha : a + 1 <= s) (hb : b + 1 <= s)
    (hs : s - 1 + h <= a + b)
    (hc : c <= s - 1 - a) (hv : v <= s - 1 - b)
    (ht : t = 1 + c + v) : t <= s - h := by
  omega

theorem incidence_saturation
    (s h a b t c v : Nat)
    (ha : a + 1 <= s) (hb : b + 1 <= s)
    (hs : s - 1 + h <= a + b)
    (hc : c <= s - 1 - a) (hv : v <= s - 1 - b)
    (ht : t = 1 + c + v) (heq : t = s - h) (hh : h < s) :
    a + b = s - 1 + h ∧ c = s - 1 - a ∧ v = s - 1 - b := by
  omega

theorem balanced_cut (internal incoming outgoing : Nat)
    (h : internal + incoming = internal + outgoing)
    (hc : outgoing = 0) : incoming = 0 := by omega

theorem component_coprime (s h q t : Nat)
    (hh : h <= s) (ht : t = s - h)
    (hq : 2 <= q) (hs : q ∣ s) (hb : q ∣ t)
    (hc : s.gcd h = 1) : False := by
  have hsum : t + h = s := by omega
  have hd : q ∣ h := by
    have H : q ∣ s - t := Nat.dvd_sub hs hb
    have H' : s - t = h := by omega
    simpa [H'] using H
  have H := Nat.dvd_gcd hs hd
  rw [hc] at H
  have H' := Nat.le_of_dvd (by decide : 0 < 1) H
  omega

theorem sum_cap (xs : List Nat) (cap : Nat)
    (h : ∀ x ∈ xs, x <= cap) : xs.sum <= xs.length * cap := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    have hx : x <= cap := h x (by simp)
    have ht : ∀ y ∈ xs, y <= cap := fun y hy => h y (by simp [hy])
    have H := ih ht
    simp only [List.sum_cons, List.length_cons, Nat.add_mul, Nat.one_mul]
    omega

theorem universal_cap (s h t : Nat) (hs : 3 <= s) (hh : 1 <= h)
    (hb : t <= s - h) (hone : h = 1 → t <= s - 2) : t <= s - 2 := by
  by_cases H : h = 1
  · exact hone H
  · omega

theorem hall_threshold (s R f : Nat) (hs : 2 <= s) (hR : 1 <= R)
    (h : s * (R - 1) <= (R + f - 1) * (s - 2)) :
    2 * (R - 1) <= f * (s - 2) := by
  have h1 : R + f - 1 = (R - 1) + f := by omega
  have h2 : s = (s - 2) + 2 := by omega
  have h3 : s * (R - 1) = (s - 2) * (R - 1) + 2 * (R - 1) := by
    calc
      s * (R - 1) = ((s - 2) + 2) * (R - 1) := congrArg (fun z : Nat => z * (R - 1)) h2
      _ = _ := Nat.add_mul _ _ _
  rw [h1, Nat.add_mul, h3, Nat.mul_comm (R - 1) (s - 2)] at h
  omega

end OccupiedFlag55

#print axioms OccupiedFlag55.incidence_bound
#print axioms OccupiedFlag55.incidence_saturation
#print axioms OccupiedFlag55.balanced_cut
#print axioms OccupiedFlag55.component_coprime
#print axioms OccupiedFlag55.sum_cap
#print axioms OccupiedFlag55.universal_cap
#print axioms OccupiedFlag55.hall_threshold
