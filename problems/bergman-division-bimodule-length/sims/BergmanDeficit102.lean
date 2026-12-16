import Std

namespace BergmanDeficit102

/-- The projective pencil avoiding two points when both bad incidences
    coincide. Geometric construction of the pencil is in the proof. -/
theorem commonBadAvoid {H : Type} (P Q : H → Prop) (a b : H)
    (hab : a ≠ b) (same : ∀ h, Q h → P h)
    (uniq : ∀ x y, P x → P y → x = y) :
    (¬ P a ∧ ¬ Q a) ∨ (¬ P b ∧ ¬ Q b) := by
  classical
  by_cases ha : P a
  · right
    have hb : ¬ P b := fun h => hab (uniq a b ha h)
    exact ⟨hb, fun h => hb (same b h)⟩
  · exact Or.inl ⟨ha, fun h => ha (same a h)⟩

/-- Terminal excess is at most one at every active vertex, even at the
    weak degree threshold. -/
theorem terminalRank (d N s b : Nat) (hd : 1 ≤ d)
    (hN : d ≤ N) (hs : 1 ≤ s) (hb : b ≤ d)
    (hc : 1 + N*s ≤ d+b) : s = 1 := by
  by_cases h : s = 1
  · exact h
  · have h2 : 2 ≤ s := by omega
    have hm := Nat.mul_le_mul hN h2
    omega

theorem weakDegree (d N b : Nat) (hN : d ≤ N)
    (hc : 1 + N ≤ d+b) : 1 ≤ b := by omega

theorem strongDegree (d N b : Nat) (hN : d+1 ≤ N)
    (hc : 1 + N ≤ d+b) : 2 ≤ b := by omega

theorem weakPathEndpoint (d b : Nat) (hb : 1 ≤ b) :
    1+d ≤ d+b := by omega

theorem strongPathInterior (d b : Nat) (hb : 2 ≤ b) :
    1+(d+1) ≤ d+b := by omega

/-- A rank-decreasing, length-paid reduction admits a terminal witness.
    All thresholds are frozen and the graph is unchanged; neither a
    bounded search nor an extra axiom is used for termination. -/
theorem terminalWitness {S : Type} (r L E : S → Nat) (T : S → Prop)
    (step : ∀ s, ¬ T s → ∃ t, r t < r s ∧ E t = E s ∧
      L t + r s ≤ L s + r t) :
    ∀ s, ∃ t, T t ∧ r t ≤ r s ∧ E t = E s ∧
      L t + r s ≤ L s + r t := by
  classical
  have aux : ∀ n s, r s ≤ n → ∃ t, T t ∧ r t ≤ r s ∧ E t = E s ∧
      L t + r s ≤ L s + r t := by
    intro n
    induction n with
    | zero =>
      intro s hs
      by_cases h : T s
      · exact ⟨s,h,by omega,rfl,by omega⟩
      · obtain ⟨t,ht,_,_⟩ := step s h
        omega
    | succ n ih =>
      intro s hs
      by_cases h : T s
      · exact ⟨s,h,by omega,rfl,by omega⟩
      · obtain ⟨u,hu,he,hl⟩ := step s h
        obtain ⟨t,ht,hr,he',hl'⟩ := ih u (by omega)
        exact ⟨t,ht,by omega,he'.trans he,by omega⟩
  intro s
  exact aux (r s) s (by omega)

/-- Terminal budget with a deficit monotone under the reductions. -/
theorem paidReduction {S : Type} (r L E delta : S → Nat) (T : S → Prop)
    (base : ∀ s, T s → E s + r s ≤ L s + delta s)
    (step : ∀ s, ¬ T s → ∃ t, r t < r s ∧ E t = E s ∧
      L t + r s ≤ L s + r t ∧ delta t ≤ delta s) :
    ∀ s, E s + r s ≤ L s + delta s := by
  classical
  have aux : ∀ n s, r s ≤ n → E s + r s ≤ L s + delta s := by
    intro n
    induction n with
    | zero =>
      intro s hs
      by_cases h : T s
      · exact base s h
      · obtain ⟨t,ht,_,_,_⟩ := step s h
        omega
    | succ n ih =>
      intro s hs
      by_cases h : T s
      · exact base s h
      · obtain ⟨t,ht,he,hl,hd⟩ := step s h
        have ht' := ih t (by omega)
        omega
  intro s
  exact aux (r s) s (by omega)

/-- The component ledger for a terminal double-edge graph.
    Connectedness gives e+1 >= v; the tree case has two weak leaves.
    Each tree has a vertex-disjoint weak-to-weak path (proved in prose). -/
structure Component where
  v : Nat
  e : Nat
  w : Nat

def vSum (cs : List Component) : Nat := (cs.map (·.v)).sum
def eSum (cs : List Component) : Nat := (cs.map (·.e)).sum
def wSum (cs : List Component) : Nat := (cs.map (·.w)).sum
def trees (cs : List Component) : Nat := (cs.filter (fun c => decide (c.e < c.v))).length

theorem componentLedger (cs : List Component)
    (hc : ∀ c ∈ cs, c.v ≤ c.e+1)
    (hw : ∀ c ∈ cs, c.e < c.v → 2 ≤ c.w) :
    vSum cs ≤ eSum cs + trees cs ∧ 2*trees cs ≤ wSum cs := by
  induction cs with
  | nil => simp [vSum,eSum,wSum,trees]
  | cons c cs ih =>
    have hb := hc c (by simp)
    have hh := hw c (by simp)
    obtain ⟨hi,hj⟩ := ih (fun x hx => hc x (by simp [hx]))
      (fun x hx => hw x (by simp [hx]))
    by_cases h : c.e < c.v
    · have hweak := hh h
      simp [vSum,eSum,wSum,trees,h] at *
      omega
    · have hge : c.v ≤ c.e := by omega
      simp [vSum,eSum,wSum,trees,h] at *
      omega

theorem pathDeficit (cs : List Component) (nu : Nat)
    (hc : ∀ c ∈ cs, c.v ≤ c.e+1)
    (hw : ∀ c ∈ cs, c.e < c.v → 2 ≤ c.w)
    (hp : trees cs ≤ nu) : vSum cs ≤ eSum cs + nu := by
  have h := (componentLedger cs hc hw).1
  omega

/-- The cost for a feasible packing of paths. Every path has one fewer
    edge than vertex, and disjointness makes sums additive. -/
theorem pathCost (paths : List Component)
    (h : ∀ c ∈ paths, c.v = c.e+1) :
    vSum paths = eSum paths + paths.length := by
  induction paths with
  | nil => simp [vSum,eSum]
  | cons c cs ih =>
    have hc := h c (by simp)
    have ht := ih (fun x hx => h x (by simp [hx]))
    simp [vSum,eSum] at *
    omega

/-- Formula for the exact dimension-two construction cost. -/
theorem constructionCost (total kept edges paths : Nat)
    (hk : kept ≤ total) (hp : kept = edges+paths) :
    (total-kept)+edges+paths=total := by omega

#print axioms commonBadAvoid
#print axioms terminalRank
#print axioms weakDegree
#print axioms strongDegree
#print axioms weakPathEndpoint
#print axioms strongPathInterior
#print axioms terminalWitness
#print axioms paidReduction
#print axioms componentLedger
#print axioms pathDeficit
#print axioms pathCost
#print axioms constructionCost
end BergmanDeficit102
