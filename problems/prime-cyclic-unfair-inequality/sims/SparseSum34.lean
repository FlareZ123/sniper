import Std

namespace SparseSum34

theorem sum_partition {sx sy kr kn r : Nat}
    (hr : 0 < kr) (hn : 0 < kn)
    (hx : kr ∣ sx) (hy : kn ∣ sy)
    (heq : sx * sy = (kr * kn) * r) :
    ∃ d e : Nat, sx = kr*d ∧ sy = kn*e ∧ d*e=r := by
  obtain ⟨d,hd⟩ := hx
  obtain ⟨e,he⟩ := hy
  refine ⟨d,e,hd,he,?_⟩
  have h : (kr*kn)*(d*e) = (kr*kn)*r := by
    calc
      (kr*kn)*(d*e) = (kr*d)*(kn*e) := by ac_rfl
      _ = sx*sy := by rw [← hd, ← he]
      _ = (kr*kn)*r := heq
  exact Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hr hn) h

theorem sum_lift_dichotomy {kr kn d s my : Nat}
    (hd : 0 < d) (hmy : d*my ≤ s*kn) :
    my < kr ∨ kr*d ≤ s*kn := by
  by_cases h : my < kr
  · exact Or.inl h
  · right
    calc
      kr*d ≤ my*d := Nat.mul_le_mul_right d (Nat.le_of_not_gt h)
      _ = d*my := Nat.mul_comm _ _
      _ ≤ s*kn := hmy

theorem max_from_sum {s mx my kr kn d : Nat}
    (hkr : 0 < kr)
    (hs : kr*d ≤ s*mx) (hm : mx*my ≤ kr*kn) :
    d*my ≤ s*kn := by
  have h1 := Nat.mul_le_mul_right my hs
  have h2 := Nat.mul_le_mul_left s hm
  have h : kr*(d*my) ≤ kr*(s*kn) := by
    calc
      kr*(d*my) = (kr*d)*my := by ac_rfl
      _ ≤ (s*mx)*my := h1
      _ = s*(mx*my) := by ac_rfl
      _ ≤ s*(kr*kn) := h2
      _ = kr*(s*kn) := by ac_rfl
  exact Nat.le_of_mul_le_mul_left h hkr

theorem four_lifts {m a b c d ra rb rc rd ta tb tc td s : Nat}
    (hm : 0 < m)
    (ha : a = ra + m*ta) (hb : b = rb + m*tb)
    (hc : c = rc + m*tc) (hd : d = rd + m*td)
    (hs : a+b+c+d ≤ m*s) : ta+tb+tc+td ≤ s := by
  have h : m*(ta+tb+tc+td) ≤ m*s := by
    rw [Nat.mul_add, Nat.mul_add, Nat.mul_add]
    omega
  exact Nat.le_of_mul_le_mul_left h hm

theorem primitive_projection {b d u v K : Nat}
    (hdK : Nat.Coprime d K) (huK : Nat.Coprime u K)
    (h : b*u+d*v=K) : Nat.Coprime b d ∧ Nat.Coprime u v := by
  constructor
  · apply Nat.gcd_eq_one_iff.mpr
    intro x hxb hxd
    have hxK : x ∣ K := by
      rw [← h]
      exact Nat.dvd_add (Nat.dvd_trans hxb (Nat.dvd_mul_right b u))
        (Nat.dvd_trans hxd (Nat.dvd_mul_right d v))
    exact Nat.gcd_eq_one_iff.mp hdK x hxd hxK
  · apply Nat.gcd_eq_one_iff.mpr
    intro x hxu hxv
    have hxK : x ∣ K := by
      rw [← h]
      exact Nat.dvd_add (Nat.dvd_trans hxu (Nat.dvd_mul_left u b))
        (Nat.dvd_trans hxv (Nat.dvd_mul_left v d))
    exact Nat.gcd_eq_one_iff.mp huK x hxu hxK

#print axioms sum_partition
#print axioms sum_lift_dichotomy
#print axioms max_from_sum
#print axioms four_lifts
#print axioms primitive_projection

end SparseSum34
