import Std

/-! Discrete support for the local high-pass plateau/moment-tree argument.
The analytic extension and Fourier estimates are proved in the manuscript. -/
namespace LocalGapTests12

/-- Intersection of an increasing and a decreasing property is an interval.
The first property is the diameter bound; the second is the external separation
bound against the monotonically growing active set. -/
theorem good_interval (P Q : Int → Prop)
    (hP : ∀ a b, a ≤ b → P a → P b)
    (hQ : ∀ a b, a ≤ b → Q b → Q a)
    (a b c : Int) (hab : a ≤ b) (hbc : b ≤ c)
    (ha : P a ∧ Q a) (hc : P c ∧ Q c) : P b ∧ Q b :=
  ⟨hP a b hab ha.1, hQ b c hbc hc.2⟩

/-- A distinct list of dyadic levels in a fixed integer window has at most
its window length, even when the scale indices are negative. -/
theorem scale_window (js : List Int) (lo hi : Int) (hn : js.Nodup)
    (h : ∀ j ∈ js, lo ≤ j ∧ j ≤ hi) :
    js.length ≤ (hi-lo+1).toNat := by
  let w := (List.range (hi-lo+1).toNat).map (fun k : Nat => lo+(k : Int))
  have sub : js ⊆ w := by
    intro j hj
    have hb := h j hj
    let k := (j-lo).toNat
    have hk : (k : Int) = j-lo := Int.toNat_of_nonneg (by omega)
    have hlt : k < (hi-lo+1).toNat := by omega
    apply List.mem_map.mpr
    exact ⟨k, List.mem_range.mpr hlt, by omega⟩
  have hlen := hn.length_le_of_subset sub
  simpa [w] using hlen

/-- For a branching cube of log-side k, a charge may occur only in a window
[k-H,k+C]. The number of eligible distinct levels is H+C+1. -/
theorem branching_level_budget (js : List Int) (k : Int) (H C : Nat)
    (hn : js.Nodup) (h : ∀ j ∈ js, k-(H : Int) ≤ j ∧ j ≤ k+(C : Int)) :
    js.length ≤ H+C+1 := by
  have hw := scale_window js (k-(H : Int)) (k+(C : Int)) hn h
  omega

/-- A half-scale shift alternates sign: with shift theta=m/3, the coarse
origin minus the fine origin is an integral multiple of the fine cell length.
The scaled identity is independent of the level, including negative levels. -/
theorem adjacent_grid_nested (m s : Int) : 2*(-s*m)-s*m = 3*(-s*m) := by
  simp only [Int.neg_mul]
  omega

/-- Two types of exceptional records (intermediate windows and branching
windows) obey a combined atom-count budget with no width-count multiplier. -/
theorem combined_exception_budget (n L K d I J : Nat)
    (hI : I ≤ n*L^d*K) (hJ : J ≤ n*L^d*K) :
    I+J ≤ 2*n*L^d*K := by
  have h := Nat.add_le_add hI hJ
  simpa [Nat.mul_assoc, Nat.two_mul, Nat.add_mul] using h

/-- Algebra behind the broad sampled-error exponent: the critical-line
relation says d/tau-d-gamma=s, whereas at q=p the exponent is -K. -/
theorem broad_exponent (dp d gamma K : Int) (h : gamma=dp-d) :
    dp-d-K-gamma = -K := by omega

#print axioms good_interval
#print axioms scale_window
#print axioms branching_level_budget
#print axioms adjacent_grid_nested
#print axioms combined_exception_budget
#print axioms broad_exponent
end LocalGapTests12
