import Lean

namespace MarkedHypergraph116

theorem triple_budget_impossible (v b : Int) (hv0 : 0 ≤ v) (hv : v ≤ 12)
    (hb : v + 11 ≤ b) (hpair : 6 * b ≤ v * (v - 1)) : False := by
  have cases : v = 0 ∨ v = 1 ∨ v = 2 ∨ v = 3 ∨ v = 4 ∨ v = 5 ∨ v = 6 ∨
      v = 7 ∨ v = 8 ∨ v = 9 ∨ v = 10 ∨ v = 11 ∨ v = 12 := by omega
  rcases cases with h|h|h|h|h|h|h|h|h|h|h|h|h <;> subst v <;> omega

theorem degree_budget_impossible (v b delta R : Int)
    (hv : v ≤ 12) (hb : v + 11 ≤ b) (h2 : b ≤ 2*v+1)
    (hd : delta ≤ v-1) (hmax : b-3 ≤ 2*delta)
    (hup : 4*R ≤ 6*b + v*(v-1))
    (hlo : delta + (2*delta-v+1)*(b-3-delta) ≤ R) : False := by
  have hc : v = 10 ∨ v = 11 ∨ v = 12 := by omega
  rcases hc with h|h|h
  · subst v
    have hd' : delta = 9 := by omega
    subst delta
    omega
  · subst v
    have hd' : delta = 10 := by omega
    subst delta
    omega
  · subst v
    have hd' : delta = 10 ∨ delta = 11 := by omega
    rcases hd' with h|h <;> subst delta <;> omega

theorem local_pair_cost (r : Int) (hlo : 2 ≤ r) (hhi : r ≤ 4) :
    4*(r-2) ≤ r*(r-1)-2 := by
  have hr : r = 2 ∨ r = 3 ∨ r = 4 := by omega
  rcases hr with h|h|h <;> subst r <;> omega

#print axioms triple_budget_impossible
#print axioms degree_budget_impossible
#print axioms local_pair_cost
end MarkedHypergraph116
