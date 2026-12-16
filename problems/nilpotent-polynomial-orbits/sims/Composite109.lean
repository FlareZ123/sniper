import Std

namespace Composite109

/-- A fixed-degree Sylvester determinant has a Bezout identity.  Once
that identity is provided, content normalization needs only this lemma. -/
theorem content_resultant (a cf cg f g l s t r : Int)
    (hf : a ∣ cf*f) (hg : a ∣ cg*g)
    (hcf : cf ∣ l) (hcg : cg ∣ l) (hr : r = s*f+t*g) : a ∣ l*r := by
  obtain ⟨x,hx⟩ := hcf
  obtain ⟨y,hy⟩ := hcg
  have hlf : a ∣ l*f := by
    rw [hx, Int.mul_right_comm]
    exact Int.dvd_trans hf (Int.dvd_mul_right _ _)
  have hlg : a ∣ l*g := by
    rw [hy, Int.mul_right_comm]
    exact Int.dvd_trans hg (Int.dvd_mul_right _ _)
  rw [hr, Int.mul_add, Int.mul_left_comm l s f, Int.mul_left_comm l t g]
  exact Int.dvd_add (Int.dvd_trans hlf (Int.dvd_mul_left _ _))
    (Int.dvd_trans hlg (Int.dvd_mul_left _ _))

def listLCM : List Nat → Nat
  | [] => 1
  | x :: xs => Nat.lcm x (listLCM xs)

theorem dvd_listLCM_of_mem (a x : Nat) (xs : List Nat)
    (hx : x ∈ xs) (hd : a ∣ x) : a ∣ listLCM xs := by
  induction xs with
  | nil => simp at hx
  | cons y ys ih =>
    rw [List.mem_cons] at hx
    simp only [listLCM]
    cases hx with
    | inl he => exact Nat.dvd_trans (he ▸ hd) (Nat.dvd_lcm_left _ _)
    | inr hm => exact Nat.dvd_trans (ih hm) (Nat.dvd_lcm_right _ _)

theorem gcd_lcm_filter (a g : Nat) (xs : List Nat)
    (hg : a ∣ g) (h : ∃ x ∈ xs, a ∣ x) :
    a ∣ listLCM (xs.map (Nat.gcd g)) := by
  obtain ⟨x,hx,hd⟩ := h
  exact dvd_listLCM_of_mem a (Nat.gcd g x) _ (List.mem_map.mpr ⟨x,hx,rfl⟩)
    (Nat.dvd_gcd hg hd)

theorem one_divisor_not_product (a g x : Nat) (hg : a ∣ g) (hx : a ∣ x) :
    a ∣ Nat.gcd g x := Nat.dvd_gcd hg hx

theorem prime_power_projection (a p e j : Nat) (hle : j ≤ e) (h : p^e ∣ a) :
    p^j ∣ a := by
  exact Nat.dvd_trans (Nat.pow_dvd_pow p hle) h

theorem bounded_signed_residue (m z n : Int) (hm : 0 < m)
    (hn : 0 ≤ n) (hz₁ : -n ≤ z) (hz₂ : z ≤ n) :
    z % m ≤ n ∨ m - z % m ≤ n := by
  have h := Int.emod_nonneg z (by omega : m ≠ 0)
  have h' := Int.emod_lt_of_pos z hm
  by_cases h0 : n ≥ m
  · omega
  by_cases hz : 0 ≤ z
  · left
    have hl : z < m := by omega
    simpa [Int.emod_eq_of_lt hz hl] using hz₂
  · right
    have hl : 0 ≤ z + m := by omega
    have hu : z + m < m := by omega
    have he : z % m = z + m := by
      calc
        z % m = (z+m) % m := by rw [Int.add_emod, Int.emod_self, Int.add_zero, Int.emod_emod]
        _ = z+m := Int.emod_eq_of_lt hl hu
    omega

/-- Necessary c-elimination used by the full modular sieve. -/
theorem full_repunit_sieve (p R d q k B c : Int)
    (hR : R = d*(1+q*(k-1+c*B))) (hd : p ∣ d*q*B) :
    p ∣ R - d*(1+q*(k-1)) := by
  have he : R - d*(1+q*(k-1)) = (d*q*B)*c := by
    rw [hR]
    grind
  rw [he]
  exact Int.dvd_trans hd (Int.dvd_mul_right _ _)

/-- The factor 1 in the power vector rules out determinant degeneracy loopholes. -/
theorem determinant_coordinate (a D x : Int) (h : a ∣ D*x) (hx : x = 1) : a ∣ D := by
  simpa [hx] using h

/-- The representative quotient sign is the parity of the two -1 factors. -/
theorem signed_quotient (L H w D sign : Int)
    (hs : sign*sign = 1) (he : L*H = w*D) :
    L*H = (sign*w)*(sign*D) := by
  rw [he]
  calc
    w*D = (sign*sign)*(w*D) := by rw [hs, Int.one_mul]
    _ = (sign*w)*(sign*D) := by grind

end Composite109

#print axioms Composite109.content_resultant
#print axioms Composite109.dvd_listLCM_of_mem
#print axioms Composite109.gcd_lcm_filter
#print axioms Composite109.one_divisor_not_product
#print axioms Composite109.prime_power_projection
#print axioms Composite109.bounded_signed_residue
#print axioms Composite109.full_repunit_sieve
#print axioms Composite109.determinant_coordinate
#print axioms Composite109.signed_quotient
