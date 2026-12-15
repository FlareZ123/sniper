import Std
set_option warningAsError true
set_option linter.unusedSectionVars false
open Lean.Grind Std
namespace LiMorgan81

variable {K : Type} [Field K] [LE K] [LT K] [IsLinearOrder K] [LawfulOrderLT K] [OrderedRing K]

-- Index 0 is the coefficient of z¹; constant coefficient is treated separately.
def psum (a : Nat → K) : Nat → K
  | 0 => 0
  | n+1 => psum a n + a n

def Converges (a : Nat → K) (l : K) : Prop :=
  ∀ ε : K, 0 < ε → ∃ N : Nat, ∀ n : Nat, N ≤ n → l-ε < a n ∧ a n < l+ε

theorem psum_gap (a b : Nat → K)
    (hle : ∀ k, a k ≤ b k) (n : Nat) (hn : 0 < n) :
    psum a n + (b 0-a 0) ≤ psum b n := by
  induction n with
  | zero => omega
  | succ n ih =>
    cases n with
    | zero =>
      simp only [psum, AddCommMonoid.zero_add]
      grind
    | succ n =>
      have h := ih (by omega)
      have h' := hle (n+1)
      simp only [psum] at h ⊢
      grind

theorem strict_series_comparison (a b : Nat → K) (A B : K)
    (hle : ∀ k, a k ≤ b k) (hstrict : a 0 < b 0)
    (ha : Converges (psum a) A) (hb : Converges (psum b) B) : A < B := by
  let d := b 0-a 0
  have hd : 0 < d := by dsimp [d]; grind
  let e := d/4
  have he : 0 < e := by dsimp [e]; grind
  obtain ⟨N, hN⟩ := ha e he
  obtain ⟨M, hM⟩ := hb e he
  let n := N+M+1
  have hn : 0 < n := by dsimp [n]; omega
  have hh := psum_gap a b hle n hn
  have h1 := (hN n (by dsimp [n]; omega)).1
  have h2 := (hM n (by dsimp [n]; omega)).2
  change psum a n+d ≤ psum b n at hh
  have hfour : e+e+e+e = d := by dsimp [e]; grind
  grind

-- A real-part certificate: c(k) > 0 and Re(z^(k+1)) ≤ r^(k+1).
-- Strictness of the first power is enough even if all later inequalities tie.
theorem no_equal_sum_with_strict_first (c x y : Nat → K) (L : K)
    (hc : ∀ k, 0 ≤ c k) (hc0 : 0 < c 0)
    (hxy : ∀ k, x k ≤ y k) (hxy0 : x 0 < y 0)
    (hx : Converges (psum (fun k => c k*x k)) L)
    (hy : Converges (psum (fun k => c k*y k)) L) : False := by
  have hle : ∀ k, c k*x k ≤ c k*y k := by
    intro k
    have h := hc k
    have h' := hxy k
    exact OrderedRing.mul_le_mul_of_nonneg_left h' h
  have hlt : c 0*x 0 < c 0*y 0 := OrderedRing.mul_lt_mul_of_pos_left hxy0 hc0
  have hh := strict_series_comparison _ _ L L hle hlt hx hy
  grind

-- On the closed disk |z|≤r, Re z<r unless z=(r,0).
-- x²+y²≤r² is the squared disk condition, with r>0.
theorem strict_real_part_in_disk (x y r : K) (hr : 0 < r)
    (hdisk : x*x+y*y ≤ r*r) (hne : x ≠ r ∨ y ≠ 0) : x < r := by
  by_cases h : x < r
  · exact h
  exfalso
  have hxr : r ≤ x := by grind
  have hx : 0 < x := by grind
  have hy2 : 0 ≤ y*y := by
    by_cases h : 0 ≤ y
    · exact OrderedRing.mul_nonneg h h
    · have hle : y ≤ 0 := by grind
      exact OrderedRing.mul_nonneg_of_nonpos_of_nonpos hle hle
  have hxx : x*x ≤ r*r := by grind
  have heq : x = r := by
    by_cases hne' : x = r
    · exact hne'
    exfalso
    have hlt : r < x := by grind
    have h1 : r*r < x*r := OrderedRing.mul_lt_mul_of_pos_right hlt hr
    have h2 : x*r < x*x := OrderedRing.mul_lt_mul_of_pos_left hlt hx
    grind
  subst x
  have hz : y*y = 0 := by grind
  have hy : y = 0 := by grind
  grind

-- The exact nearest-root contradiction under the analytic series premises.
-- x(0)=Re z, y(0)=r; x(k), y(k) are real parts and r-powers.
theorem nearest_root_certificate (c x y : Nat → K) (r zi L : K)
    (hr : 0 < r) (hdisk : x 0*x 0+zi*zi ≤ r*r)
    (hne : x 0 ≠ r ∨ zi ≠ 0) (hy0 : y 0 = r)
    (hc : ∀ k, 0 ≤ c k) (hc0 : 0 < c 0) (hxy : ∀ k, x k ≤ y k)
    (hx : Converges (psum (fun k => c k*x k)) L)
    (hy : Converges (psum (fun k => c k*y k)) L) : False := by
  have h := strict_real_part_in_disk (x 0) zi r hr hdisk hne
  have hxy0 : x 0 < y 0 := by rw [hy0]; exact h
  exact no_equal_sum_with_strict_first c x y L hc hc0 hxy hxy0 hx hy

-- A strict-lobe lemma: positivity of endpoints in the common lobe
-- gives strict positivity at every strictly intermediate point.
-- Any two nonnegative points, including a positive point after all zeros,
-- lie in that same lobe, so this premise is a direct consequence of
-- the interval-length bound and strict concavity in the analytic proof.
theorem unique_curvature_zero (f : K → K) (T : K)
    (hbetween : ∀ x y z : K, 0 < x → x < y → y < z → z < T →
      0 ≤ f x → 0 < f z → 0 < f y)
    (hafter : ∀ y : K, 0 < y → y < T → ∃ z, y < z ∧ z < T ∧ 0 < f z)
    (x y : K) (hx0 : 0 < x) (hxT : x < T) (hy0 : 0 < y) (hyT : y < T)
    (hx : f x = 0) (hy : f y = 0) : x = y := by
  by_cases hne : x = y
  · exact hne
  exfalso
  have hxy : x < y ∨ y < x := by grind
  rcases hxy with hlt | hlt
  · obtain ⟨z, hyz, hzT, hpos⟩ := hafter y hy0 hyT
    have h0 : 0 ≤ f x := by grind
    have h := hbetween x y z hx0 hlt hyz hzT h0 hpos
    grind
  · obtain ⟨z, hxz, hzT, hpos⟩ := hafter x hx0 hxT
    have h0 : 0 ≤ f y := by grind
    have h := hbetween y x z hy0 hlt hxz hzT h0 hpos
    grind

#print axioms psum_gap
#print axioms strict_series_comparison
#print axioms nearest_root_certificate
#print axioms unique_curvature_zero
end LiMorgan81
