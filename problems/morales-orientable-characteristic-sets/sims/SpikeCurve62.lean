import Std

set_option autoImplicit false
namespace SpikeCurve62

/-- The two tower equations are the exact degree identities for the
    correspondence field E, after removing leg i or a fixed outside leg j.
    b_i = [E : E_{-i}] is at most m_i^2; b_j >= 1. -/
theorem bounded_correspondence_degree
    (e mi mj bi bj ai P : Nat)
    (hmi : 0 < mi) (hbj : 0 < bj) (hP : 0 < P)
    (hi : e * mi = bi * P)
    (hj : e * mj = bj * ai * P)
    (hb : bi <= mi * mi) : ai <= mi * mj := by
  have h := calc
    (bj * ai * P) * mi = (e * mj) * mi := by rw [hj]
    _ = (e * mi) * mj := by ac_rfl
    _ = (bi * P) * mj := by rw [hi]
  have h' : (bj * ai * mi) * P = (bi * mj) * P := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
  have hcross : bj * ai * mi = bi * mj := Nat.eq_of_mul_eq_mul_right hP h'
  have hle : ai * mi <= (mi * mi) * mj := calc
    ai * mi = 1 * ai * mi := by simp
    _ <= bj * ai * mi := Nat.mul_le_mul_right mi (Nat.mul_le_mul_right ai (by omega))
    _ = bi * mj := hcross
    _ <= (mi * mi) * mj := Nat.mul_le_mul_right mj hb
  have hle' : ai * mi <= (mi * mj) * mi := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using hle
  exact Nat.le_of_mul_le_mul_right hle' hmi

/-- Symmetric towers also force the correspondence's two projection degrees
    to agree whenever one coordinate is unchanged. -/
theorem balanced_correspondence_degree
    (e e' mi mj bi bj ai ai' P P' : Nat)
    (hmi : 0 < mi) (hbj : 0 < bj)
    (hP : 0 < P) (hP' : 0 < P')
    (hi : e * mi = bi * P) (hj : e * mj = bj * ai * P)
    (hi' : e' * mi = bi * P') (hj' : e' * mj = bj * ai' * P') : ai = ai' := by
  have cross (x a Q : Nat) (hQ : 0 < Q)
      (hx : x * mi = bi * Q) (hy : x * mj = bj * a * Q) :
      bj * a * mi = bi * mj := by
    have h := calc
      (bj * a * Q) * mi = (x * mj) * mi := by rw [hy]
      _ = (x * mi) * mj := by ac_rfl
      _ = (bi * Q) * mj := by rw [hx]
    have h' : (bj * a * mi) * Q = (bi * mj) * Q := by
      simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using h
    exact Nat.eq_of_mul_eq_mul_right hQ h'
  have h : bj * ai * mi = bj * ai' * mi := (cross e ai P hP hi hj).trans (cross e' ai' P' hP' hi' hj').symm
  exact Nat.eq_of_mul_eq_mul_left hbj (Nat.eq_of_mul_eq_mul_right hmi h)

/-- Degree one in either projection implies degree one in both. -/
theorem balanced_degree_one (a b : Nat) (h : a = b) (ha : a = 1 ∨ b = 1) : a = 1 ∧ b = 1 := by
  rcases ha with ha | hb
  · exact ⟨ha, h.symm.trans ha⟩
  · exact ⟨h.trans hb, hb⟩

#print axioms bounded_correspondence_degree
#print axioms balanced_correspondence_degree
#print axioms balanced_degree_one
end SpikeCurve62
