import Std

/-!
# Scalar core for fixed-incidence Cheeger equality graphs

This file is deliberately a statement-faithful arithmetic companion. It proves
the cancellation in the two P-cell cuts, the finite quotient inequalities, the
edge count, the rounding implications, and the balanced-path error transfer.

It does NOT formalize finite graphs, the universal equality quotient, the
graph-to-cut identities, connectivity/component counting, the construction,
the floor-prefix telescoping identity, or the real-valued Cheeger theorem.
Those hypotheses must come from the mathematical manuscript. In particular,
the Int-valued profile and discrepancy statements are common-denominator
scaled scalar implications; they must not be reported as a formal graph proof.

No additional axioms, placeholders, or external dependencies are used.
-/

namespace CheegerIncidenceDirector

/- The two cuts cancel all external incidence terms. The variables s and c
   here are the correspondingly scaled h*s and h*c in the manuscript. -/
theorem p_two_cut_profile (s c d r rj : Int)
    (hs : 0 ≤ s) (hc : 0 ≤ c) (hcap : c ≤ 2 * s)
    (hadd : c ≤ d + r - 2 * rj)
    (hremove : min c (2 * s - c) ≤ d + 2 * rj - r) :
    min c s ≤ d := by
  omega

theorem p_profile_complement (s c d : Int)
    (hs : 0 ≤ s) (hc : 0 ≤ c) (hcap : c ≤ 4 * s)
    (hsmall : c ≤ 2 * s → min c s ≤ d)
    (hlarge : 2 * s ≤ c → min (4 * s - c) s ≤ d) :
    min (min c (4 * s - c)) s ≤ d := by
  by_cases h : c ≤ 2 * s
  · have hx := hsmall h
    omega
  · have hx := hlarge (by omega)
    omega

theorem p_positive_component_boundary (s c d : Int)
    (hs : 0 < s) (hc : 0 < c) (hprofile : min c s ≤ d) :
    0 < d := by
  omega

theorem p_half_cheeger (s c d : Int)
    (hs : 0 ≤ s) (hc : 0 ≤ c) (hcap : c ≤ 2 * s)
    (hprofile : min c s ≤ d) :
    c ≤ 2 * d := by
  omega

/- The quotient lemmas take incidence facts as explicit assumptions. Their
   conclusions are additive, so natural subtraction never changes a cut. -/
theorem quotient_without_hub (a b e m : Nat)
    (hm : 0 < m) (ha : a ≤ 4)
    (hsize : 2 * (2 * (m * a) + b) ≤ 15 * m)
    (hend : e ≤ 2 * b) (hdegrees : e ≤ 3 * (m * a))
    (hone : a = 1 → e ≤ b) (htwo : a = 2 → e ≤ b + m) :
    2 * e ≤ m * a + 2 * b := by
  have hcases : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by
    omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl <;> simp_all <;> omega

theorem quotient_with_hub (a b e m : Nat)
    (hm : 0 < m) (ha : a ≤ 4)
    (hsize : 2 * (2 * (m * a) + b + m) ≤ 15 * m)
    (hend : e ≤ 2 * b) (hdegrees : e ≤ 3 * (m * a))
    (htwo : a = 2 → e ≤ b + m) :
    2 * e ≤ m * a + 5 * m := by
  have hcases : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by
    omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl <;> simp_all <;> omega

theorem quotient_hub_mass (a b e m : Nat)
    (hm : 0 < m) (ha : a ≤ 4)
    (hsize : 2 * (2 * (m * a) + b + m) ≤ 15 * m)
    (hend : e ≤ 2 * b) (hdegrees : e ≤ 3 * (m * a))
    (hone : a = 1 → e ≤ b) (htwo : a = 2 → e ≤ b + m) :
    2 * e ≤ 3 * (m * a) + b := by
  have hcases : a = 0 ∨ a = 1 ∨ a = 2 ∨ a = 3 ∨ a = 4 := by
    omega
  rcases hcases with rfl | rfl | rfl | rfl | rfl <;> simp_all <;> omega

theorem quotient_without_hub_cut (cut ma b e : Nat)
    (hcut : cut + 2 * e = 3 * ma + 3 * b)
    (hinc : 2 * e ≤ ma + 2 * b) :
    2 * ma + b ≤ cut := by
  omega

theorem quotient_with_hub_cut (cut ma b e m : Nat)
    (hcut : cut + 2 * e = 3 * ma + b + 6 * m)
    (hinc : 2 * e ≤ ma + 5 * m) :
    2 * ma + b + m ≤ cut := by
  omega

theorem quotient_hub_mass_cut (cut ma b e m : Nat)
    (hcut : cut + 2 * e = 3 * ma + b + 6 * m)
    (hinc : 2 * e ≤ 3 * ma + b) :
    6 * m ≤ cut := by
  omega

/- This also checks the complementary-cut argument without requiring a
   particular (possibly odd) value of the half-size threshold. -/
theorem quotient_complement (n w cut : Int)
    (hsmall : 2 * w ≤ n → w ≤ cut)
    (hlarge : n ≤ 2 * w → n - w ≤ cut) :
    min w (n - w) ≤ cut := by
  by_cases h : 2 * w ≤ n
  · have hx := hsmall h
    omega
  · have hx := hlarge (by omega)
    omega

/- In these lemmas sizes and cut lower bounds are on a common scale. -/
theorem rooted_rounding_small (cut q W R A size : Int)
    (hR : 0 ≤ R)
    (hsize : size + R = W + A)
    (hquotient : W ≤ q)
    (hinternal : q + R + A ≤ cut) :
    size ≤ cut := by
  omega

theorem rooted_rounding_large (cut q W R A size n : Int)
    (hA : 0 ≤ A)
    (hsize : size + R = W + A)
    (hadmissible : 2 * size ≤ n)
    (hquotient : n - W ≤ q)
    (hinternal : q + R + A ≤ cut) :
    size ≤ cut := by
  omega

theorem rooted_rounding_large_mass (cut q W R A size n : Int)
    (hA : 0 ≤ A)
    (hsize : size + R = W + A)
    (hadmissible : 2 * size ≤ n)
    (hquotient : n - W ≤ q)
    (hinternal : q + R + A ≤ cut) :
    n ≤ 2 * cut := by
  omega

/- The balanced-path proof supplies both signed error bounds. This lemma
   checks the 1-Lipschitz transfer of the smaller-side size exactly. -/
theorem balanced_error_transfer (n W W0 C I : Int)
    (hbase : min W0 (n - W0) ≤ C)
    (hforward : W - W0 ≤ I)
    (hbackward : W0 - W ≤ I) :
    min W (n - W) ≤ C + I := by
  omega

theorem balanced_hub_crossover (n W W0 C I : Int)
    (hadmissible : 2 * W ≤ n)
    (hbase : n - W0 ≤ C)
    (hbackward : W0 - W ≤ I) :
    n ≤ 2 * (C + I) := by
  omega

theorem half_total_implies_hub_mass (cut m : Nat)
    (hhalf : 15 * m ≤ 2 * cut) :
    6 * m ≤ cut := by
  omega

/- The forest and component counts are hypotheses, not a graph encoding. -/
theorem fixed_incidence_edge_bound (n edges internalEdges m g components : Nat)
    (hedges : edges = internalEdges + 18 * m)
    (hforest : n ≤ internalEdges + components)
    (hcomponents : components ≤ 6 * g + 5) :
    n + 18 * m ≤ edges + 6 * g + 5 := by
  omega

theorem fixed_incidence_subtracted_bound (n edges m g : Nat)
    (hbound : n + 18 * m ≤ edges + 6 * g + 5) :
    n + 18 * m - 6 * g - 5 ≤ edges := by
  omega

theorem divisor_incidence_bound (n edges m : Nat)
    (hbound : n + 18 * m ≤ edges + 6 * m + 5) :
    n + 12 * m - 5 ≤ edges := by
  omega

theorem constructed_edge_count (n m g : Nat)
    (hcomponents : 6 * g + 5 ≤ n) :
    (n - (6 * g + 5)) + 18 * m = n + 18 * m - 6 * g - 5 := by
  omega

theorem atom_path_edge_count (n m g : Nat)
    (hatoms : 6 * m + 5 ≤ n) (hg : g ≤ m) :
    (n - (6 * m + 5)) + (6 * m - 6 * g) + 18 * m =
      n + 18 * m - 6 * g - 5 := by
  omega

theorem incidence_three_divisible (n edges : Nat)
    (hbound : n + 18 * 3 ≤ edges + 6 * 3 + 5) :
    n + 31 ≤ edges := by
  omega

theorem incidence_three_coprime (n edges : Nat)
    (hbound : n + 18 * 3 ≤ edges + 6 * 1 + 5) :
    n + 43 ≤ edges := by
  omega

theorem mass_ratio_scaled (m : Nat) : 5 * (12 * m) = 4 * (15 * m) := by
  omega

end CheegerIncidenceDirector

#print axioms CheegerIncidenceDirector.p_two_cut_profile
#print axioms CheegerIncidenceDirector.p_profile_complement
#print axioms CheegerIncidenceDirector.p_positive_component_boundary
#print axioms CheegerIncidenceDirector.p_half_cheeger
#print axioms CheegerIncidenceDirector.quotient_without_hub
#print axioms CheegerIncidenceDirector.quotient_with_hub
#print axioms CheegerIncidenceDirector.quotient_hub_mass
#print axioms CheegerIncidenceDirector.quotient_without_hub_cut
#print axioms CheegerIncidenceDirector.quotient_with_hub_cut
#print axioms CheegerIncidenceDirector.quotient_hub_mass_cut
#print axioms CheegerIncidenceDirector.quotient_complement
#print axioms CheegerIncidenceDirector.rooted_rounding_small
#print axioms CheegerIncidenceDirector.rooted_rounding_large
#print axioms CheegerIncidenceDirector.rooted_rounding_large_mass
#print axioms CheegerIncidenceDirector.balanced_error_transfer
#print axioms CheegerIncidenceDirector.balanced_hub_crossover
#print axioms CheegerIncidenceDirector.half_total_implies_hub_mass
#print axioms CheegerIncidenceDirector.fixed_incidence_edge_bound
#print axioms CheegerIncidenceDirector.fixed_incidence_subtracted_bound
#print axioms CheegerIncidenceDirector.divisor_incidence_bound
#print axioms CheegerIncidenceDirector.constructed_edge_count
#print axioms CheegerIncidenceDirector.atom_path_edge_count
#print axioms CheegerIncidenceDirector.incidence_three_divisible
#print axioms CheegerIncidenceDirector.incidence_three_coprime
#print axioms CheegerIncidenceDirector.mass_ratio_scaled
