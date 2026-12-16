import Std

namespace MixedParity88

def Primitive (a b c : Int) : Prop := Int.gcd (Int.gcd a b) c = 1

theorem odd_divisor_power_two (d k : Nat) (hd : d ∣ 2^k) (ho : d % 2 = 1) : d = 1 := by
  have hc : Nat.Coprime d 2 := by
    change Nat.gcd d 2 = 1
    apply Nat.gcd_eq_one_iff.mpr
    intro q hq hq2
    have hb := Nat.le_of_dvd (by decide : 0 < 2) hq2
    have hpos : q ≠ 0 := by intro h; simp [h] at hq2
    have hcases : q = 1 ∨ q = 2 := by omega
    rcases hcases with h | h
    · exact h
    · rw [h] at hq
      have hm := Nat.dvd_iff_mod_eq_zero.mp hq
      omega
  have hp := hc.pow_right k
  change Nat.gcd d (2^k) = 1 at hp
  rw [Nat.gcd_eq_left_iff_dvd.mpr hd] at hp
  exact hp

theorem primitive_of_divisors (a b c : Int)
    (h : ∀ d : Nat, (d:Int) ∣ a → (d:Int) ∣ b → (d:Int) ∣ c → d = 1) :
    Primitive a b c := by
  unfold Primitive
  apply h
  · exact Int.dvd_trans (Int.gcd_dvd_left _ _) (Int.gcd_dvd_left _ _)
  · exact Int.dvd_trans (Int.gcd_dvd_left _ _) (Int.gcd_dvd_right _ _)
  · exact Int.gcd_dvd_right _ _

theorem odd_common_divisor (d : Nat) (a : Int) (h : (d:Int) ∣ a)
    (ha : a % 2 = 1) : d % 2 = 1 := by
  by_cases hn : d % 2 = 1
  · exact hn
  · have hd : 2 ∣ d := Nat.dvd_iff_mod_eq_zero.mpr (by omega)
    have he : (2:Int) ∣ a := Int.dvd_trans (Int.natCast_dvd_natCast.mpr hd) h
    have hm := Int.dvd_iff_emod_eq_zero.mp he
    omega

theorem power_and_odd (d k : Nat) (a : Int) (hd : (d:Int) ∣ (2^k:Nat))
    (ha : (d:Int) ∣ a) (ho : a % 2 = 1) : d = 1 :=
  odd_divisor_power_two d k (Int.natCast_dvd_natCast.mp hd) (odd_common_divisor d a ha ho)

theorem primitive_power_first (a b c : Int) (k : Nat)
    (ha : a = (2^k:Nat) ∨ a = -(2^k:Nat))
    (ho : a % 2 = 1 ∨ b % 2 = 1 ∨ c % 2 = 1) : Primitive a b c := by
  apply primitive_of_divisors
  intro d h1 h2 h3
  have hp : (d:Int) ∣ (2^k:Nat) := by
    rcases ha with h | h
    · simpa [h] using h1
    · rw [h] at h1
      exact Int.dvd_neg.mp h1
  rcases ho with h | h | h
  · exact power_and_odd d k a hp h1 h
  · exact power_and_odd d k b hp h2 h
  · exact power_and_odd d k c hp h3 h

theorem primitive_power_middle (a b c : Int) (k : Nat)
    (hb : b = (2^k:Nat) ∨ b = -(2^k:Nat))
    (ho : a % 2 = 1 ∨ b % 2 = 1 ∨ c % 2 = 1) : Primitive a b c := by
  apply primitive_of_divisors
  intro d h1 h2 h3
  have hp : (d:Int) ∣ (2^k:Nat) := by
    rcases hb with h | h
    · simpa [h] using h2
    · rw [h] at h2
      exact Int.dvd_neg.mp h2
  rcases ho with h | h | h
  · exact power_and_odd d k a hp h1 h
  · exact power_and_odd d k b hp h2 h
  · exact power_and_odd d k c hp h3 h

theorem primitive_power_last (a b c : Int) (k : Nat)
    (hc : c = (2^k:Nat) ∨ c = -(2^k:Nat))
    (ho : a % 2 = 1 ∨ b % 2 = 1 ∨ c % 2 = 1) : Primitive a b c := by
  apply primitive_of_divisors
  intro d h1 h2 h3
  have hp : (d:Int) ∣ (2^k:Nat) := by
    rcases hc with h | h
    · simpa [h] using h3
    · rw [h] at h3
      exact Int.dvd_neg.mp h3
  rcases ho with h | h | h
  · exact power_and_odd d k a hp h1 h
  · exact power_and_odd d k b hp h2 h
  · exact power_and_odd d k c hp h3 h

theorem parity_sum_odd (a b c : Int) (h : (a+b+c) % 2 = 1) :
    a % 2 = 1 ∨ b % 2 = 1 ∨ c % 2 = 1 := by omega

theorem even_even (u v : Int) (k : Nat) (_hu : (u + 3*(2^k:Nat) + 2) % 2 = 0)
    (hv : (v + 3*(2^k:Nat) + 2) % 2 = 0) :
    Primitive (u - (2*(2^k:Nat)+1)) ((2^k:Nat)+1-v) (2^k:Nat) := by
  apply primitive_power_last _ _ _ k (Or.inl rfl)
  have ht : (2^k:Nat) % 2 = 0 ∨ (2^k:Nat) % 2 = 1 := by omega
  rcases ht with h | h <;> omega

theorem odd_even_forward (x y v : Int) (k : Nat)
    (ho : (1+x+y) % 2 = 1) (he : (v+3*(2^k:Nat)+2) % 2 = 0) :
    Primitive (1-(2*(2^k:Nat)+1)) (x-v) (y-((2^k:Nat)+1)) := by
  apply primitive_power_first _ _ _ (k+1)
  · right
    rw [Nat.pow_succ]
    push_cast
    omega
  · apply parity_sum_odd
    omega

theorem odd_even_backward (x y v : Int) (k : Nat)
    (ho : (1+x+y) % 2 = 1) (he : (v+3*(2^k:Nat)+2) % 2 = 0) :
    Primitive (1-((2^k:Nat)+1)) (x-(2*(2^k:Nat)+1)) (y-v) := by
  apply primitive_power_first _ _ _ k
  · right; omega
  · apply parity_sum_odd
    omega

-- All three direct leaf colors at an even hub.
theorem even_leaf_bulk (v : Int) (k : Nat) :
    Primitive (v-1) ((2^k:Nat)+1) (2*(2^k:Nat)+1) := by
  apply primitive_of_divisors
  intro d _ ha hb
  have h := Int.dvd_sub (Int.dvd_add ha ha) hb
  have heq : ((2^k:Nat):Int)+1+(((2^k:Nat):Int)+1)-(2*((2^k:Nat):Int)+1) = 1 := by omega
  rw [heq] at h
  have h1 : (d:Int) ∣ 1 := h
  exact Nat.dvd_one.mp (Int.natCast_dvd_natCast.mp (show (d:Int) ∣ (1:Nat) from h1))

theorem even_leaf_small_a (v : Int) (k : Nat) :
    Primitive v (2^k:Nat) (2*(2^k:Nat)+1) := by
  apply primitive_power_middle _ _ _ k (Or.inl rfl)
  omega

theorem even_leaf_small_b (v : Int) (k : Nat)
    (he : (v+3*(2^k:Nat)+2) % 2 = 0) :
    Primitive v ((2^k:Nat)+1) (2*(2^k:Nat)) := by
  apply primitive_power_last _ _ _ (k+1)
  · left
    rw [Nat.pow_succ]
    push_cast
    omega
  · omega

-- An odd-odd direct edge in cyclic coordinates; the parity inequality
-- is supplied by the distinct markers or the single tree root.
theorem odd_odd (x y X Y : Int)
    (hu : x-y = -2 ∨ x-y = 4) (hv : X-Y = -2 ∨ X-Y = 4)
    (ho : (1-Y) % 2 = 1 ∨ (x-1) % 2 = 1 ∨ (y-X) % 2 = 1) :
    Primitive (1-Y) (x-1) (y-X) := by
  apply primitive_of_divisors
  intro d h1 h2 h3
  have h := Int.dvd_sub (Int.dvd_add h1 h2) h3
  have heq : 1-Y+(x-1)-(y-X) = (x-y)+(X-Y) := by omega
  rw [heq] at h
  have hp : ∃ k : Nat, (d:Int) ∣ (2^k:Nat) := by
    rcases hu with hu | hu <;> rcases hv with hv | hv
    · refine ⟨2, ?_⟩
      have hn : (x-y)+(X-Y) = -4 := by omega
      rw [hn] at h
      exact Int.dvd_neg.mp h
    · refine ⟨1, ?_⟩
      have hn : (x-y)+(X-Y) = 2 := by omega
      simpa [hn] using h
    · refine ⟨1, ?_⟩
      have hn : (x-y)+(X-Y) = 2 := by omega
      simpa [hn] using h
    · refine ⟨3, ?_⟩
      have hn : (x-y)+(X-Y) = 8 := by omega
      simpa [hn] using h
  obtain ⟨k,hp⟩ := hp
  rcases ho with h | h | h
  · exact power_and_odd d k _ hp h1 h
  · exact power_and_odd d k _ hp h2 h
  · exact power_and_odd d k _ hp h3 h

theorem odd_root_marker_leaf (x y : Int) (hx : x % 2 = 1)
    (hz : x-y = -2 ∨ x-y = 4) : Primitive 0 x y := by
  apply primitive_of_divisors
  intro d _ h1 h2
  have h := Int.dvd_sub h1 h2
  rcases hz with hneg | hpos
  · rw [hneg] at h
    exact power_and_odd d 1 x (Int.dvd_neg.mp h) h1 hx
  · rw [hpos] at h
    exact power_and_odd d 2 x h h1 hx

theorem odd_port_repeat_marker (x y : Int) : Primitive (-1) x y := by
  exact primitive_power_first _ _ _ 0 (Or.inr rfl) (Or.inl (by decide))

theorem odd_port_no_marker (x y : Int) : Primitive 1 x y := by
  exact primitive_power_first _ _ _ 0 (Or.inl rfl) (Or.inl (by decide))

-- t >= 2: both small counts of an even hub are odd.  Bulk ports
-- accept all three choices of the second edge.  Small ports accept bulk.
theorem even_path_bulk_repeat (v : Int) (k : Nat) :
    Primitive (v-2) ((2^k:Nat)+1) (2*(2^k:Nat)+1) := by
  have h : v-1-1 = v-2 := by omega
  simpa only [h] using even_leaf_bulk (v-1) k

theorem even_path_bulk_small_a (v : Int) (k : Nat) :
    Primitive (v-1) (2^k:Nat) (2*(2^k:Nat)+1) :=
  even_leaf_small_a (v-1) k

theorem even_path_bulk_small_b (v : Int) (k : Nat)
    (ht : (2^k:Nat) % 2 = 0) :
    Primitive (v-1) ((2^k:Nat)+1) (2*(2^k:Nat)) := by
  apply primitive_power_last _ _ _ (k+1)
  · left
    rw [Nat.pow_succ]
    push_cast
    omega
  · omega

-- t = 1: the only two second-color choices needed for a bulk port
-- are bulk and small a; small b can be repeated.
theorem t_one_small_b_repeat (v : Int) : Primitive v 2 1 := by
  exact primitive_power_last _ _ _ 0 (Or.inl rfl) (Or.inr (Or.inr (by decide)))

theorem t_one_small_a_with_b (v : Int) : Primitive v 1 2 := by
  exact primitive_power_middle _ _ _ 0 (Or.inl rfl) (Or.inr (Or.inl (by decide)))

-- Exact local residue and capacity assertions for the odd profile.
theorem odd_capacity (d r z x y : Int)
    (hd : d >= 2*r+5) (hz : z=-2 ∨ z=4)
    (hxy : x+y=d-1) (hzy : x-y=z) : x >= r ∧ y >= r := by omega

theorem even_capacity (d r o t w : Int)
    (hd : d >= r-o+3*t+2) (hw : w=d-3*t-2) : w >= r-o := by omega

end MixedParity88

#print axioms MixedParity88.even_even
#print axioms MixedParity88.odd_even_forward
#print axioms MixedParity88.odd_even_backward
#print axioms MixedParity88.even_leaf_bulk
#print axioms MixedParity88.even_leaf_small_a
#print axioms MixedParity88.even_leaf_small_b
#print axioms MixedParity88.odd_odd
#print axioms MixedParity88.odd_root_marker_leaf
#print axioms MixedParity88.odd_port_repeat_marker
#print axioms MixedParity88.odd_port_no_marker
#print axioms MixedParity88.even_path_bulk_repeat
#print axioms MixedParity88.even_path_bulk_small_a
#print axioms MixedParity88.even_path_bulk_small_b
#print axioms MixedParity88.t_one_small_b_repeat
#print axioms MixedParity88.t_one_small_a_with_b
#print axioms MixedParity88.odd_capacity
#print axioms MixedParity88.even_capacity
