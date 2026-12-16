import Std

namespace SquareShell5

-- A run is nonempty precisely when the least index j of its residue
-- class has a second point j+T among the P consecutive solution indices.
theorem nonempty_class (P T j : Nat) :
    (j < T ∧ j + T < P) ↔ j < min T (P - T) := by
  omega

theorem clamp_difference (P T : Nat) :
    min T (P - T) = (P - T) - (P - 2 * T) := by
  omega

-- P is q or q+1, where q=floor(Q/(2xy)). The integer threshold
-- regime is unambiguous whenever the rational ratio is not integral.
theorem shell_clamp (P q T : Nat) (hP : P = q ∨ P = q+1) :
    (q < T → min T (P - T) = 0) ∧
    (T ≤ q → q < 2*T → min T (P-T) = P-T) ∧
    (2*T ≤ q → min T (P-T) = T) := by
  omega

-- The two complementary positive odd lifts add to the remainder or
-- that remainder plus the modulus. Here M=2m and q0 is the remainder.
theorem complementary_sum (M q0 r s : Nat)
    (hr : 0 < r ∧ r < M) (hs : 0 < s ∧ s < M) (hq : q0 < M)
    (hmod : (r+s)%M = q0) :
    (r < q0 ∧ r+s=q0) ∨ (q0 < r ∧ r+s=q0+M) := by
  have hM : 0 < M := by omega
  by_cases h : r+s < M
  · rw [Nat.mod_eq_of_lt h] at hmod
    omega
  · have h' : (r+s)%M = (r+s-M)%M := by
      exact Nat.mod_eq_sub_mod (by omega)
    have hb : r+s-M < M := by omega
    rw [h', Nat.mod_eq_of_lt hb] at hmod
    omega

-- Rewriting Q by its quotient/remainder yields the exact number of
-- positive odd solutions P. This uses the above two possible sums.
theorem root_pair_count (M Q q q0 r s P : Nat)
    (hM : 0 < M) (hQ : Q = M*q+q0)
    (hP : M*P+r+s = Q+M)
    (h : (r<q0 ∧ r+s=q0) ∨ (q0<r ∧ r+s=q0+M)) :
    P = q + if r<q0 then 1 else 0 := by
  rcases h with ⟨hl, he⟩ | ⟨hg, he⟩
  · simp only [hl, ite_true]
    have hm : M*P = M*(q+1) := by
      rw [Nat.mul_add, Nat.mul_one]
      omega
    exact Nat.eq_of_mul_eq_mul_left hM hm
  · simp only [show ¬r<q0 by omega, ite_false]
    have hm : M*P = M*q := by omega
    exact Nat.eq_of_mul_eq_mul_left hM hm

-- Exact square-ray diagonal correction: for h>=2 the diagonal is
-- 2^h-1, and its residue 3 mod4 changes I=(E-1)/2 by one.
theorem orbit_parity (E D O : Nat) (hD : D%4=3) (hE : E=D+2*O) :
    ((E-1)/2)%2 = (O+1)%2 := by
  omega

-- Multiplicity 2^omega(m) vanishes mod4 when omega(m)>=2.
theorem multiplicity_cancellation (w a : Nat) (h : 2 ≤ w) :
    (2^w * a)%4 = 0 := by
  obtain ⟨b,hb⟩ : ∃ b, w=2+b := ⟨w-2, by omega⟩
  rw [hb, Nat.pow_add]
  change (4 * 2^b * a)%4 = 0
  rw [Nat.mul_assoc, Nat.mul_mod_right]

#print axioms nonempty_class
#print axioms clamp_difference
#print axioms shell_clamp
#print axioms complementary_sum
#print axioms root_pair_count
#print axioms orbit_parity
#print axioms multiplicity_cancellation

end SquareShell5
