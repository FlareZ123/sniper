import Std

namespace ThreePrimaryFull100

/-- The M2-axis full-power bridge: the two trace gaps sum to A1+A2. -/
theorem m2_axis_bridge (m a b c d : Int)
    (h1 : m ∣ a-c) (ht : m ∣ (a+b)-(c+d)) : m ∣ b-d := by
  have h := Int.dvd_sub ht h1
  have eq : (a+b)-(c+d)-(a-c) = b-d := by omega
  rwa [eq] at h

/-- A scalar C2 axis, using the full A1 and mixed minima one and two. -/
theorem c2_axis_bridge (m a b c d : Int)
    (cancel : ∀ x : Int, m ∣ 2*x → m ∣ x)
    (h1 : m ∣ a-c) (ht1 : m ∣ a+b-2*c) (ht2 : m ∣ b+c-2*d) : m ∣ b-d := by
  have h := Int.dvd_sub ht1 h1
  have eq : a+b-2*c-(a-c) = b-c := by omega
  rw [eq] at h
  have k := Int.dvd_add ht2 h
  have eq2 : b+c-2*d+(b-c)=2*(b-d) := by omega
  rw [eq2] at k
  exact cancel (b-d) k

/-- A scalar minimum j+1 supplies the other gap in a shifted mixed trace. -/
theorem scalar_bridge (m a b c d : Int)
    (h : m ∣ b-d) (ht : m ∣ (a+b)-(c+d)) : m ∣ a-c := by
  have hh := Int.dvd_sub ht h
  have eq : (a+b)-(c+d)-(b-d)=a-c := by omega
  rwa [eq] at hh

/-- Adjacent oriented diagonal comparisons give the two-step gap. -/
theorem adjacent_bridge (m a b c : Int)
    (h : m ∣ a-b) (k : m ∣ b-c) : m ∣ a-c := by
  have hh := Int.dvd_add h k
  have eq : a-b+(b-c)=a-c := by omega
  rwa [eq] at hh

/-- Odd moduli permit cancellation of the scalar trace factor two. -/
theorem odd_cancel (m k x : Int) (hm : m = 2*k+1) (h : m ∣ 2*x) : m ∣ x := by
  rcases h with ⟨t,ht⟩
  refine ⟨x-k*t, ?_⟩
  calc
    x = m*x-k*(2*x) := by rw [hm, Int.add_mul, Int.one_mul, Int.mul_assoc, ← Int.mul_assoc k 2 x, Int.mul_comm k 2, Int.mul_assoc]; omega
    _ = m*x-k*(m*t) := by rw [ht]
    _ = m*(x-k*t) := by rw [Int.mul_sub, ← Int.mul_assoc k m t, Int.mul_comm k m, Int.mul_assoc]

/-- Omit the smallest of three half-orders. -/
theorem short_factor (a b c r : Nat) (ha : 0 < a) (hab : a <= b)
    (hc : 4 < c) (hr : r <= a*a) : 4*r < a*b*c := by
  have h : r <= a*b := Nat.le_trans hr (Nat.mul_le_mul_left a hab)
  have hp : 0 < a*b := Nat.mul_pos ha (by omega)
  have h1 : 4*r <= 4*(a*b) := Nat.mul_le_mul_left 4 h
  have h2 : 4*(a*b) < c*(a*b) := Nat.mul_lt_mul_of_pos_right hc hp
  rw [Nat.mul_comm (a*b) c]
  exact Nat.lt_of_le_of_lt h1 h2

/-- The short gap cannot contain a nonzero multiple of the outside divisor. -/
theorem short_gap (u r q x k : Nat) (hq : 0 < q) (h : k*r < u)
    (hx : 0 < x) (hb : x <= k*r*q) (hd : u*q ∣ x) : False := by
  have h1 := Nat.le_of_dvd hx hd
  have h2 := Nat.mul_lt_mul_of_pos_right h hq
  omega

/-- Three successive shifted matches determine the first three two-step gaps. -/
def PEq {R : Type} (a b c d : R) : Prop := (a = c ∧ b = d) ∨ (a = d ∧ b = c)

theorem overlap {R : Type} {a b c d e : R} (h : PEq a b c d)
    (k : PEq b c d e) : a = c ∧ b = d ∧ c = e := by
  rcases h with ⟨h1,h2⟩ | ⟨h1,h2⟩ <;> rcases k with ⟨k1,k2⟩ | ⟨k1,k2⟩ <;> grind

#print axioms m2_axis_bridge
#print axioms c2_axis_bridge
#print axioms scalar_bridge
#print axioms adjacent_bridge
#print axioms odd_cancel
#print axioms short_factor
#print axioms short_gap
#print axioms overlap

end ThreePrimaryFull100
