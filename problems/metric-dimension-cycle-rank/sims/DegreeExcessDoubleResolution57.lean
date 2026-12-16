import CubicDoubleResolution57

/-! Agent 57, relative matching-transversal extension and cubic expansion.
    Integer metric and exact count certificates.  The cubic expansion,
    Petersen/Tutte, tree-component count, and graph instantiation are proved
    in the manuscript.  No custom axioms, no native_decide, no sorry. -/
namespace DegreeExcess57
open Cubic57

/-- The selected good-good pairs meet the exact c-1 budget.  All variables
    are mathematical integers, with graph counts nonnegative.  N=2(m-n) is
    the cubic expansion order; M=K+I is its perfect matching size. -/
theorem expansion_budget (n m c N K I trees bad chosen : Int)
    (hc : c = m-n+1) (hN : N = 2*(m-n)) (hM : 2*(K+I)=N)
    (ht : n-K ≤ trees) (hb : bad ≤ I) (hp : trees-bad ≤ chosen) :
    n-c+1 ≤ chosen ∧ n-chosen ≤ c-1 := by omega

/-- For a good original vertex, exactly one K-neighbor is free, all other
    K-neighbors fixed.  There are exactly two non-K edges. -/
theorem free_degree_budget (d k nonKFree freeDeg fixedNonK : Int)
    (hk : k=d-2) (hn0 : 0 ≤ nonKFree) (hn2 : nonKFree ≤ 2)
    (hf : freeDeg = 1+nonKFree) (hpart : nonKFree+fixedNonK=2) :
    freeDeg ≤ 3 ∧ (freeDeg=3 → fixedNonK=0) ∧ k+2=d := by omega

/-- A fixed neighbor common to two fully free-degree-three vertices in
    different original pairs would contradict the K-component partition.
    Thus full open twins in distinct pairs have no fixed neighbors. -/
theorem twin_fixed_empty {V : Type} {P Q : V → Prop}
    (hdisj : ∀ a, ¬ (P a ∧ Q a)) (heq : ∀ a, P a ↔ Q a) :
    (∀ a, ¬ P a) ∧ (∀ a, ¬ Q a) := by
  constructor
  · intro a ha
    exact hdisj a ⟨ha,(heq a).mp ha⟩
  · intro a ha
    exact hdisj a ⟨(heq a).mpr ha,ha⟩

/-- Mark w is replaced by y, whose open neighborhood is precisely the free
    part of w's neighborhood.  Every extra neighbor of w is fixed selected.
    A uniform offset between vertices other than w,y is unchanged at w.
    This is the exact fixed-port metric transfer, not an assumption that
    deleting a landmark preserves resolution. -/
theorem common_neighborhood_offset_transfer {V : Type} {d : Dist V}
    {T A : V → Prop} (m : IntMetric d) {w y u v : V} {k : Int}
    (huw : u≠w) (hvw : v≠w) (huy : u≠y) (hvy : v≠y)
    (hy : T y) (fixed : ∀ a, A a → T a)
    (neighbor : ∀ a, d w a=1 ↔ d y a=1 ∨ A a)
    (geod : ∀ z t, t≠z → ∃ a, d z a=1 ∧ d z t=1+d a t)
    (h : Offset d T u v k) : d w u=d w v+k := by
  obtain ⟨a,ha,hau⟩ := geod w u huw
  obtain ⟨b,hb,hbv⟩ := geod w v hvw
  obtain ⟨c,hc,hcv⟩ := geod y v hvy
  obtain ⟨e,he,heu⟩ := geod y u huy
  have hwc := (neighbor c).2 (Or.inl hc)
  have hwe := (neighbor e).2 (Or.inl he)
  have wvy : d w v ≤ d y v := by
    have := m.triangle w c v
    omega
  have wuy : d w u ≤ d y u := by
    have := m.triangle w e u
    omega
  have hyuv := h y hy
  have hvle : d w v+k ≤ d w u := by
    rcases (neighbor a).1 ha with hya | hAa
    · have h1 := m.triangle y a u
      omega
    · have h1 := h a (fixed a hAa)
      have h2 := m.triangle w a v
      omega
  have hule : d w u ≤ d w v+k := by
    rcases (neighbor b).1 hb with hyb | hAb
    · have h1 := m.triangle y b v
      omega
    · have h1 := h b (fixed b hAb)
      have h2 := m.triangle w b u
      omega
  omega

/-- Full old-marker recovery: all old marks except w are retained. -/
theorem fixed_port_pair_transfer {V : Type} {d : Dist V}
    {S T A : V → Prop} (m : IntMetric d) {w y u v : V} {k : Int}
    (huw : u≠w) (hvw : v≠w) (huy : u≠y) (hvy : v≠y)
    (hy : T y) (fixed : ∀ a, A a → T a)
    (neighbor : ∀ a, d w a=1 ↔ d y a=1 ∨ A a)
    (geod : ∀ z t, t≠z → ∃ a, d z a=1 ∧ d z t=1+d a t)
    (keep : ∀ r, S r → r≠w → T r)
    (h : Offset d T u v k) : Offset d S u v k := by
  intro r hr
  classical
  by_cases er : r=w
  · subst r
    exact common_neighborhood_offset_transfer m huw hvw huy hvy hy fixed neighbor geod h
  · exact h r (keep r hr er)

/-- The fixed neighbor of w excludes q shadowing y in the replacement
    gadget.  Dist(a,q)<=2 via w while d(a,y)>=2. -/
theorem fixed_port_excludes_q_shadow {V : Type} {d : Dist V}
    {T : V → Prop} (m : IntMetric d) {a w q y : V}
    (ha : T a) (haw : d a w=1) (hwq : d w q=1)
    (hay : 2 ≤ d a y) : ¬ Offset d T q y 1 := by
  intro h
  have ht := m.triangle a w q
  have hs := h a ha
  omega

/-- The three local unselected vertices after the fixed-port swap, with
    columns x,p,y.  Exterior unmarked vertices have both first and third
    coordinates at least two. -/
theorem fixed_port_internal_distinct (k A B C : Int) (hk : 2≤k)
    (ha : 2≤A) (hc : 2≤C) :
    ((2,1,1) : Int×Int×Int) ≠ (1,2,2) ∧
    ((2,1,1) : Int×Int×Int) ≠ (2,k,1) ∧
    ((1,2,2) : Int×Int×Int) ≠ (2,k,1) ∧
    ((2,1,1) : Int×Int×Int) ≠ (A,B,C) ∧
    ((1,2,2) : Int×Int×Int) ≠ (A,B,C) ∧
    ((2,k,1) : Int×Int×Int) ≠ (A,B,C) := by
  repeat' apply And.intro
  all_goals
    intro h
    have h1 := congrArg Prod.fst h
    have h2 := congrArg (fun t => t.2.1) h
    have h3 := congrArg (fun t => t.2.2) h
    dsimp at h1 h2 h3
    omega

/-- Equal ordinary codes cannot appear when every new offset has exactly
    the same old offset, and the old set was ordinarily resolving.  This
    is why the minimization is over resolving, not locating, transversals. -/
theorem offset_transfer_preserves_ordinary {V : Type} {d : Dist V}
    {S T : V → Prop} (hs : OrdinaryResolving d S)
    (transfer : ∀ u v k, u≠v → Offset d T u v k → Offset d S u v k) :
    OrdinaryResolving d T := by
  intro u v h
  classical
  by_cases he : u=v
  · exact he
  · exact hs u v (transfer u v 0 he h)

/-- The prescribed two-gate budget, allowing the two explicit exceptions. -/
theorem prescribed_gate_budget (c base extra total : Int)
    (hb : base ≤ c) (he : extra≤2) (ht : total≤base+extra) : total≤c+2 := by omega

end DegreeExcess57

#print axioms DegreeExcess57.expansion_budget
#print axioms DegreeExcess57.free_degree_budget
#print axioms DegreeExcess57.twin_fixed_empty
#print axioms DegreeExcess57.common_neighborhood_offset_transfer
#print axioms DegreeExcess57.fixed_port_pair_transfer
#print axioms DegreeExcess57.fixed_port_excludes_q_shadow
#print axioms DegreeExcess57.fixed_port_internal_distinct
#print axioms DegreeExcess57.offset_transfer_preserves_ordinary
#print axioms DegreeExcess57.prescribed_gate_budget
