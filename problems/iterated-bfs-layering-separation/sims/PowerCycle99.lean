import Std

namespace PowerCycle99

-- A nonroot window has b vertices in its first layer. Of the original
-- spanning-tree edges, exactly n-b lie inside its component; the same number
-- of distinct non-tree ancestor pairs cross the lower boundary.
theorem power_cycle_charge (eH nH eJ nJ b : Nat)
    (_hH : nH-1 ≤ eH) (_hJ : nJ-1 ≤ eJ)
    (hb : b ≤ nJ) (_hbpos : 0 < b)
    (hcount : eJ - (nJ-b) + (nJ-b) ≤ eH-(nH-1)) :
    eJ ≤ eH-(nH-1) := by omega

theorem cycle_growth (eH nH eJ nJ : Nat)
    (_hJ : 0 < nJ) (hE : nJ-1 ≤ eJ)
    (hcharge : eJ ≤ eH-(nH-1)) :
    (eJ-(nJ-1))+(nJ-1) ≤ eH-(nH-1) := by omega

-- Use a rational upper bound a=u/v>1 on the fractional arboricity of
-- the ambient power. The cycle-rank recurrence multiplies by u/(u-v).
theorem scaled_growth (u v c d m : Nat) (hv : v ≤ u)
    (hd : v*d ≤ (u-v)*m) (hc : d+m ≤ c) : u*d ≤ (u-v)*c := by
  have h1 := Nat.mul_le_mul_left (u-v) hc
  rw [Nat.mul_add] at h1
  have h2 : u*d = (u-v)*d+v*d := by
    rw [← Nat.add_mul, Nat.sub_add_cancel hv]
  omega

theorem scaled_chain (u v : Nat) (c : Nat → Nat) (_hv : v ≤ u)
    (h : ∀ i, u*c i ≤ (u-v)*c (i+1)) (t : Nat) :
    u^t*c 0 ≤ (u-v)^t*c t := by
  induction t with
  | zero => simp
  | succ t ih =>
    calc
      u^(t+1)*c 0 = u*(u^t*c 0) := by rw [Nat.pow_succ]; ac_rfl
      _ ≤ u*((u-v)^t*c t) := Nat.mul_le_mul_left u ih
      _ = (u-v)^t*(u*c t) := by ac_rfl
      _ ≤ (u-v)^t*((u-v)*c (t+1)) := Nat.mul_le_mul_left _ (h t)
      _ = (u-v)^(t+1)*c (t+1) := by rw [Nat.pow_succ]; ac_rfl

-- Exact charge using an excluded ancestor in a proper nonroot window.
theorem ancestor_distance (l s w : Nat) (hs : 0 < s)
    (hl : s ≤ l) (hu : l < s+w) : 1 ≤ l-(s-1) ∧ l-(s-1) ≤ w := by omega

theorem ancestor_nontree (l s : Nat) (hs : 0 < s) (hl : s < l) :
    2 ≤ l-(s-1) := by omega

-- Minimum ball and rank thresholds; q=ceil(2a) is an integer upper bound
-- for the minimum radius-w ball. A root window excludes a distance-w vertex.
theorem root_window_threshold (q n ball rootWindow : Nat)
    (hn : q < n) (hb : ball ≤ q) (hr : rootWindow+1 ≤ ball) :
    rootWindow < q ∧ ball < n := by omega

theorem starred_threshold (q k n rootWindow childRank : Nat)
    (hk : q-1 ≤ k) (hq : 3 ≤ q) (hn : k+2 ≤ n)
    (hr : rootWindow < q) (hc : childRank ≤ rootWindow-2) :
    q < n ∧ childRank < k-1 := by omega

-- Bounding fractional arboricity from a norm bound alpha represented u/v.
-- For s ≤ alpha, use the complete-graph edge cap; for s ≥ alpha use
-- the all-ones Rayleigh quotient. Avoid all division in the formal statement.
theorem spectral_arboricity (u v s twiceE : Nat) (hv : v ≤ u)
    (hs : 1 ≤ s)
    (hcomplete : twiceE ≤ s*(s-1))
    (hRayleigh : v*twiceE ≤ (u-v)*s) :
    v*twiceE ≤ u*(s-1) := by
  by_cases h : v*s ≤ u
  · calc
      v*twiceE ≤ v*(s*(s-1)) := Nat.mul_le_mul_left _ hcomplete
      _ = (v*s)*(s-1) := by ac_rfl
      _ ≤ u*(s-1) := Nat.mul_le_mul_right _ h
  · have h' : u ≤ v*s := by omega
    have he : (u-v)*s+v*s = u*s := by rw [← Nat.add_mul, Nat.sub_add_cancel hv]
    have he' : u*(s-1)+u = u*s := by
      calc
        u*(s-1)+u = u*(s-1)+u*1 := by simp
        _ = u*(s-1+1) := by rw [Nat.mul_add]
        _ = u*s := by congr 1; omega
    omega

#print axioms power_cycle_charge
#print axioms cycle_growth
#print axioms scaled_growth
#print axioms scaled_chain
#print axioms ancestor_distance
#print axioms ancestor_nontree
#print axioms root_window_threshold
#print axioms starred_threshold
#print axioms spectral_arboricity
end PowerCycle99

namespace PowerCycle99

theorem filter_split {A : Type} (xs : List A) (p : A → Bool) :
    (xs.filter p).length+(xs.filter (fun x => !p x)).length=xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    cases hx : p x <;> simp [hx] <;> omega

-- Child tree edges are replaced one-for-one by distinct excluded-ancestor
-- non-tree edges. The lists are finite edge sets (unordered edges encoded
-- by any canonical representative).
theorem disjoint_edge_charge {E : Type} [DecidableEq E] (inside tree outside budget : List E)
    (hi : inside.Nodup) (_ht : tree ⊆ inside) (ho : outside.Nodup)
    (hcount : (inside.filter (fun x => tree.contains x)).length ≤ outside.length)
    (hd : ∀ x, x ∈ inside → x ∉ outside)
    (hinside : inside.filter (fun x => !tree.contains x) ⊆ budget)
    (houtside : outside ⊆ budget) : inside.length ≤ budget.length := by
  let rest := inside.filter (fun x => !tree.contains x)
  have hrest : rest.Nodup := List.Nodup.sublist List.filter_sublist hi
  have hboth : (rest ++ outside).Nodup := by
    rw [List.nodup_append]
    refine ⟨hrest,ho,?_⟩
    intro a ha b hb he
    subst b
    exact hd a (List.mem_filter.mp ha).1 hb
  have hsub : rest ++ outside ⊆ budget := by
    intro x hx
    rcases List.mem_append.mp hx with h|h
    · exact hinside h
    · exact houtside h
  have hlen := hboth.length_le_of_subset hsub
  rw [List.length_append] at hlen
  have hsplit := filter_split inside (fun x => tree.contains x)
  change (inside.filter (fun x => tree.contains x)).length + rest.length = inside.length at hsplit
  omega

#print axioms disjoint_edge_charge
end PowerCycle99
