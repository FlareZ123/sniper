import Std

namespace CheegerSparsity27

/- Integer-scaled algebraic cores for the analytic equality-quotient and
   sparsity proofs. These declarations do not formalize graph semantics. -/

theorem three_cut_zero_slack
    (a d mass ca cb cc : Int)
    (hd : 0 ≤ d) (hm : 0 ≤ mass)
    (ha : a + d ≤ ca) (hb : a + d ≤ cb) (hc : a ≤ cc)
    (hid : ca + cb + cc + 2 * mass = 3 * a) :
    d = 0 ∧ mass = 0 := by
  omega

theorem triple_cell_endpoints
    (a t u mass ca cb cc : Int)
    (ht : 0 ≤ t) (htu : t ≤ u) (hm : 0 ≤ mass)
    (ha : a + min t (u - t) ≤ ca)
    (hb : a + min t (u - t) ≤ cb)
    (hc : a ≤ cc)
    (hid : ca + cb + cc + 2 * mass = 3 * a) :
    (t = 0 ∨ t = u) ∧ mass = 0 := by
  omega

theorem triple_cell_empty
    (a t u mass total ca cb cc : Int)
    (ht : 0 ≤ t) (htu : t ≤ u) (hm : 0 ≤ mass)
    (hpos : 0 < total) (hfull : t = u → mass = total)
    (ha : a + min t (u - t) ≤ ca)
    (hb : a + min t (u - t) ≤ cb)
    (hc : a ≤ cc)
    (hid : ca + cb + cc + 2 * mass = 3 * a) :
    t = 0 := by
  have h := triple_cell_endpoints a t u mass ca cb cc ht htu hm ha hb hc hid
  rcases h with ⟨hcases, hmass⟩
  rcases hcases with hzero | hlast
  · exact hzero
  · have := hfull hlast
    omega

theorem two_cut_pairs_force_weight
    (n weight low high : Int)
    (hlow : 3 * low = 2 * n + 12 * weight)
    (hhigh : 5 * high = 6 * n - 20 * weight)
    (hexpLow : 14 * n ≤ 15 * low)
    (hexpHigh : 14 * n ≤ 15 * high) :
    15 * weight = n := by
  omega

theorem averaged_hub_expansion
    (cut bound degree selectedSum : Int)
    (hsel : selectedSum = 18 * degree)
    (hsum : 36 * bound ≤ 36 * cut + 2 * selectedSum - 36 * degree) :
    bound ≤ cut := by
  omega

theorem no_all_small_p_components
    (m external : Nat) (hm : 0 < m)
    (htotal : external = 3 * m) (hexp : 6 * m ≤ external) :
    False := by
  omega

theorem giant_p_component_count
    (m giantExternal smallExternal smallComponents : Nat)
    (hgiant : 3 * m < 2 * giantExternal)
    (hrest : smallExternal + giantExternal = 3 * m)
    (hcount : 3 * smallComponents ≤ smallExternal) :
    2 * smallComponents < m := by
  omega

theorem p_component_ceiling
    (m components : Nat) (hcount : 2 * (components - 1) < m)
    (hm : 0 < m) :
    components ≤ (m + 1) / 2 := by
  omega

theorem q_component_slack_zero
    (delta restDelta sizeMass restMass : Nat)
    (h1 : sizeMass ≤ delta) (h2 : restMass ≤ restDelta)
    (htotal : delta + restDelta = sizeMass + restMass) :
    delta = sizeMass := by
  omega

theorem quotient_component_edge_bound
    (n edges internalEdges m p g components : Nat)
    (hedges : edges = internalEdges + 18 * m)
    (hforest : n ≤ internalEdges + components)
    (hcomp : components ≤ 4 * p + 6 * g + 1) :
    n + 18 * m ≤ edges + 4 * p + 6 * g + 1 := by
  omega

theorem unit_incidence_minimum
    (n edges internalEdges components : Nat)
    (hedges : edges = internalEdges + 18)
    (hforest : n ≤ internalEdges + components)
    (hcomp : components ≤ 11) :
    n + 7 ≤ edges := by
  omega

theorem double_incidence_minimum
    (n edges internalEdges components : Nat)
    (hedges : edges = internalEdges + 36)
    (hforest : n ≤ internalEdges + components)
    (hcomp : components ≤ 17) :
    n + 19 ≤ edges := by
  omega

theorem fixed_m_even_bound
    (n edges m p g : Nat)
    (hbound : n + 18 * m ≤ edges + 4 * p + 6 * g + 1)
    (hp : 2 * p ≤ m) (hg : g ≤ m) :
    n + 10 * m ≤ edges + 1 := by
  omega

theorem fixed_m_odd_bound
    (n edges m p g : Nat)
    (hbound : n + 18 * m ≤ edges + 4 * p + 6 * g + 1)
    (hp : 2 * p ≤ m + 1) (hg : g ≤ m) :
    n + 10 * m ≤ edges + 3 := by
  omega

/- A Bezout witness turns the exact Q-component balance into the required
   size divisibility. The analytic application takes a=m/g and b=2s/g. -/
theorem bezout_component_divisibility
    (a b size delta u v : Int)
    (hbez : u * a + v * b = 1)
    (hbalance : a * size = b * delta) :
    ∃ k : Int, size = b * k := by
  refine ⟨u * delta + v * size, ?_⟩
  calc
    size = (u * a + v * b) * size := by rw [hbez]; simp
    _ = u * (a * size) + v * (b * size) := by
      simp only [Int.add_mul, Int.mul_assoc]
    _ = u * (b * delta) + v * (b * size) := by rw [hbalance]
    _ = b * (u * delta + v * size) := by
      simp only [Int.mul_add]
      congr 1 <;> ac_rfl

#print axioms three_cut_zero_slack
#print axioms triple_cell_empty
#print axioms two_cut_pairs_force_weight
#print axioms averaged_hub_expansion
#print axioms giant_p_component_count
#print axioms p_component_ceiling
#print axioms q_component_slack_zero
#print axioms quotient_component_edge_bound
#print axioms unit_incidence_minimum
#print axioms double_incidence_minimum
#print axioms fixed_m_even_bound
#print axioms fixed_m_odd_bound
#print axioms bezout_component_divisibility

end CheegerSparsity27
