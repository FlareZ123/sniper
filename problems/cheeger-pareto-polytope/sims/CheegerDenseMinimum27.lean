import Std

namespace CheegerDenseMinimum27

/- Scalar and finite cores for e_min(60,2)=226. The universal graph quotient,
   graph-to-cut identities, and all-cut upper construction are analytic. -/

theorem capped_cover_budget :
    ∀ a b : Fin 9, 2 * a.val + b.val ≤ 6 →
      15 ≤ 8 * a.val - a.val * (a.val + 1) / 2 + b.val * (b.val - 1) / 2 →
      (a.val = 0 ∧ b.val = 6) ∨ (a.val = 3 ∧ b.val = 0) := by
  decide

theorem distinct_cover_bound :
    ∀ k : Fin 3,
      k.val * (8 - k.val) + k.val * (k.val - 1) / 2 +
        (3 - k.val) * (3 - k.val) ≤ 14 := by
  decide

theorem tight_star_extension
    (cut internal ports first second : Int)
    (hcut : cut = 56 + internal + ports - 2 * (first + second))
    (hexpansion : 60 ≤ cut) :
    2 * (first + second) ≤ internal + ports - 4 := by
  omega

theorem active_pair_collision
    (first second : Nat)
    (hfirst : 2 ≤ first) (hsecond : 1 ≤ second)
    (hcut : first + second ≤ 2) : False := by
  omega

theorem active_count_forces_triangle
    (added active : Nat) (hadded : added ≤ 3)
    (hcount : active = 5 - added) (hatmost : active ≤ 2) :
    added = 3 ∧ active = 2 := by
  omega

theorem maximizing_components_force_odd_port
    (r first second : Nat)
    (hfirst : r + 1 ≤ 2 * first)
    (hsecond : r + 1 ≤ 2 * second)
    (hcut : first + second ≤ r + 1) :
    r % 2 = 1 := by
  omega

theorem three_odd_ports_not_six
    (a b c : Nat) (ha : a % 2 = 1) (hb : b % 2 = 1)
    (hc : c % 2 = 1) (hsum : a + b + c = 6) : False := by
  omega

theorem heavy_q_incidence
    (minimumP heavyQ incidences : Nat)
    (hlower : 2 * minimumP ≤ incidences)
    (hupper : incidences ≤ 2 * heavyQ) :
    minimumP ≤ heavyQ := by
  omega

theorem dense_226_lower
    (edges pEdges qEdges minimumP heavyQ : Int)
    (htotal : edges = 150 + pEdges + qEdges)
    (hp : 64 - minimumP ≤ pEdges)
    (hq : 12 + heavyQ ≤ qEdges)
    (hincidence : minimumP ≤ heavyQ) :
    226 ≤ edges := by
  omega

theorem construction_counts :
    4 * 49 + 30 = 226 ∧ 2 * 30 = 60 ∧ 2 * 24 = 48 ∧
      5 * 48 = 4 * (30 * 2) := by
  decide

#print axioms capped_cover_budget
#print axioms distinct_cover_bound
#print axioms tight_star_extension
#print axioms active_pair_collision
#print axioms active_count_forces_triangle
#print axioms maximizing_components_force_odd_port
#print axioms three_odd_ports_not_six
#print axioms heavy_q_incidence
#print axioms dense_226_lower
#print axioms construction_counts

end CheegerDenseMinimum27
