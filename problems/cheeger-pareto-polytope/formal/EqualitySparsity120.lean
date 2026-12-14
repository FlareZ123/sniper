import Std

/-!
# Component and port lemmas for the equality-template sparsity theorem

This file formalizes the finite combinatorics and integer arithmetic used in
Agent 120's all-order equality-template argument.  The component bounds below
start with actual lists of external degrees, rather than assuming a scalar
bound on the number of components.

The graph-to-list bridge is deliberately explicit: `TemplateBookkeeping`
assumes the four P blocks, six Q blocks, one connected H block, the partition
of edges, and the elementary internal-forest inequality.  This file does not
formalize graph connectivity, the Cheeger constant, the all-order quotient
classification, or the analytic argument establishing its degree hypotheses.

All finite checks use ordinary `decide`, not `native_decide`.  The intended
toolchain is Lean 4.36.0-rc2 with its bundled Std library.
-/

set_option maxRecDepth 100000
set_option maxHeartbeats 0

namespace EqualitySparsity120

/-- Number of entries strictly below three, with multiplicity. -/
def smallDegreeCount : List Nat → Nat
  | [] => 0
  | d :: ds => (if d < 3 then 1 else 0) + smallDegreeCount ds

/-- A positive degree can fall short of three by at most two. -/
theorem degree_deficit_budget (degrees : List Nat) :
    (∀ d ∈ degrees, 1 ≤ d) →
      3 * degrees.length ≤ degrees.sum + 2 * smallDegreeCount degrees := by
  induction degrees with
  | nil =>
      intro _
      simp [smallDegreeCount]
  | cons d ds ih =>
      intro hpositive
      have hd : 1 ≤ d := hpositive d (by simp)
      have htail : ∀ x ∈ ds, 1 ≤ x := by
        intro x hx
        exact hpositive x (by simp [hx])
      have hbudget := ih htail
      simp only [List.length_cons, List.sum_cons, smallDegreeCount]
      split <;> omega

/-- Integer divisibility recovers the full component bound despite one
    possible degree-one or degree-two component. -/
theorem component_count_with_one_low_degree (degrees : List Nat) (k : Nat)
    (hpositive : ∀ d ∈ degrees, 1 ≤ d)
    (hsmall : smallDegreeCount degrees ≤ 1)
    (htotal : degrees.sum = 3 * k) : degrees.length ≤ k := by
  have hbudget := degree_deficit_budget degrees hpositive
  omega

/-- Direct list induction for the Q-block degree condition. -/
theorem large_degree_budget (degrees : List Nat) :
    (∀ d ∈ degrees, 3 ≤ d) → 3 * degrees.length ≤ degrees.sum := by
  induction degrees with
  | nil =>
      intro _
      simp
  | cons d ds ih =>
      intro hlarge
      have hd : 3 ≤ d := hlarge d (by simp)
      have htail : ∀ x ∈ ds, 3 ≤ x := by
        intro x hx
        exact hlarge x (by simp [hx])
      have hbudget := ih htail
      simp only [List.length_cons, List.sum_cons]
      omega

theorem component_count_with_large_degrees (degrees : List Nat) (k : Nat)
    (hlarge : ∀ d ∈ degrees, 3 ≤ d)
    (htotal : degrees.sum = 3 * k) : degrees.length ≤ k := by
  have hbudget := large_degree_budget degrees hlarge
  omega

theorem positive_total_has_component (degrees : List Nat) (k : Nat)
    (hk : 1 ≤ k) (htotal : degrees.sum = 3 * k) :
    1 ≤ degrees.length := by
  cases degrees with
  | nil =>
      simp only [List.sum_nil] at htotal
      omega
  | cons d ds =>
      simp

/-- Component data established analytically for one P block. -/
def PBlockData (k : Nat) (degrees : List Nat) : Prop :=
  (∀ d ∈ degrees, 1 ≤ d) ∧
  smallDegreeCount degrees ≤ 1 ∧ degrees.sum = 3 * k

/-- Component data established analytically for one Q block. -/
def QBlockData (k : Nat) (degrees : List Nat) : Prop :=
  (∀ d ∈ degrees, 3 ≤ d) ∧ degrees.sum = 3 * k

/-- Sum of the component counts of a list of blocks. -/
def componentCount : List (List Nat) → Nat
  | [] => 0
  | degrees :: blocks => degrees.length + componentCount blocks

theorem component_count_budget (blocks : List (List Nat)) (k : Nat) :
    (∀ degrees ∈ blocks, degrees.length ≤ k) →
      componentCount blocks ≤ blocks.length * k := by
  induction blocks with
  | nil =>
      intro _
      simp [componentCount]
  | cons degrees blocks ih =>
      intro hbound
      have hfirst : degrees.length ≤ k := hbound degrees (by simp)
      have htail : ∀ ds ∈ blocks, ds.length ≤ k := by
        intro ds hds
        exact hbound ds (by simp [hds])
      have hbudget := ih htail
      simp only [componentCount, List.length_cons, Nat.add_mul, Nat.one_mul]
      omega

/--
The precise graph-to-arithmetic interface.  `forestBudget` assumes the
elementary inequality |V| ≤ internal edges + internal components, summed
over all eleven blocks.  The final `+1` is the connected H block.
-/
structure TemplateBookkeeping where
  k : Nat
  vertices : Nat
  internalEdges : Nat
  crossingEdges : Nat
  edges : Nat
  pBlocks : List (List Nat)
  qBlocks : List (List Nat)
  pCount : pBlocks.length = 4
  qCount : qBlocks.length = 6
  pData : ∀ degrees ∈ pBlocks, PBlockData k degrees
  qData : ∀ degrees ∈ qBlocks, QBlockData k degrees
  forestBudget : vertices ≤
    internalEdges + componentCount pBlocks + componentCount qBlocks + 1
  crossingBudget : crossingEdges = 18 * k
  edgePartition : edges = internalEdges + crossingEdges

def totalComponents (B : TemplateBookkeeping) : Nat :=
  componentCount B.pBlocks + componentCount B.qBlocks + 1

theorem p_component_budget (B : TemplateBookkeeping) :
    componentCount B.pBlocks ≤ 4 * B.k := by
  have hb : ∀ degrees ∈ B.pBlocks, degrees.length ≤ B.k := by
    intro degrees hdegrees
    have hd := B.pData degrees hdegrees
    exact component_count_with_one_low_degree degrees B.k hd.1 hd.2.1 hd.2.2
  have h := component_count_budget B.pBlocks B.k hb
  simpa only [B.pCount] using h

theorem q_component_budget (B : TemplateBookkeeping) :
    componentCount B.qBlocks ≤ 6 * B.k := by
  have hb : ∀ degrees ∈ B.qBlocks, degrees.length ≤ B.k := by
    intro degrees hdegrees
    have hd := B.qData degrees hdegrees
    exact component_count_with_large_degrees degrees B.k hd.1 hd.2
  have h := component_count_budget B.qBlocks B.k hb
  simpa only [B.qCount] using h

theorem total_component_budget (B : TemplateBookkeeping) :
    totalComponents B ≤ 10 * B.k + 1 := by
  have hp := p_component_budget B
  have hq := q_component_budget B
  unfold totalComponents
  omega

/-- The subtraction-free form avoids any hidden natural-number truncation. -/
theorem edge_budget (B : TemplateBookkeeping) :
    B.vertices + 8 * B.k ≤ B.edges + 1 := by
  have hp := p_component_budget B
  have hq := q_component_budget B
  have hf := B.forestBudget
  have hc := B.crossingBudget
  have he := B.edgePartition
  omega

theorem edge_lower_bound (B : TemplateBookkeeping) :
    B.vertices + 8 * B.k - 1 ≤ B.edges := by
  have h := edge_budget B
  omega

theorem positive_edge_lower_bound (B : TemplateBookkeeping) (hk : 1 ≤ B.k) :
    B.vertices + 7 ≤ B.edges := by
  have h := edge_budget B
  omega

/-- Equality in the n+7 bound forces multiplicity one, eleven components,
    and equality in the aggregate internal-forest edge bound. -/
theorem equality_rigidity (B : TemplateBookkeeping) (hk : 1 ≤ B.k)
    (heq : B.edges = B.vertices + 7) :
    B.k = 1 ∧
    componentCount B.pBlocks = 4 ∧
    componentCount B.qBlocks = 6 ∧
    totalComponents B = 11 ∧
    B.internalEdges + 11 = B.vertices ∧
    B.internalEdges = B.vertices - 11 := by
  have hb := edge_budget B
  have hp := p_component_budget B
  have hq := q_component_budget B
  have hf := B.forestBudget
  have hc := B.crossingBudget
  have he := B.edgePartition
  have hkone : B.k = 1 := by omega
  have hpone : componentCount B.pBlocks = 4 := by omega
  have hqone : componentCount B.qBlocks = 6 := by omega
  have hcomponents : totalComponents B = 11 := by
    unfold totalComponents
    omega
  exact ⟨hkone, hpone, hqone, hcomponents, by omega, by omega⟩

/-- In the equality case, each of the ten actual degree lists has length one.
    Interpreting this as internal connectivity requires the graph-to-list
    correspondence supplied by the manuscript. -/
theorem equality_blocks_have_one_component (B : TemplateBookkeeping)
    (hk : 1 ≤ B.k) (heq : B.edges = B.vertices + 7) :
    (∀ degrees ∈ B.pBlocks, degrees.length = 1) ∧
    (∀ degrees ∈ B.qBlocks, degrees.length = 1) := by
  have hkone := (equality_rigidity B hk heq).1
  constructor
  · intro degrees hdegrees
    have hd := B.pData degrees hdegrees
    have hupper :=
      component_count_with_one_low_degree degrees B.k hd.1 hd.2.1 hd.2.2
    have hlower := positive_total_has_component degrees B.k hk hd.2.2
    omega
  · intro degrees hdegrees
    have hd := B.qData degrees hdegrees
    have hupper := component_count_with_large_degrees degrees B.k hd.1 hd.2
    have hlower := positive_total_has_component degrees B.k hk hd.2
    omega

/-- The strict triangle inequalities for a proper Q component force an
    incidence to each of its three neighboring blocks. -/
theorem strict_triangle_positive (a b c r : Nat)
    (htotal : r = a + b + c)
    (ha : 2 * a < r) (hb : 2 * b < r) (hc : 2 * c < r) :
    1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c ∧ 3 ≤ r := by
  exact ⟨by omega, by omega, by omega, by omega⟩

theorem low_degree_misses_neighbor (a b c : Nat) (h : a + b + c ≤ 2) :
    a = 0 ∨ b = 0 ∨ c = 0 := by
  omega

theorem two_large_components_impossible (s a b : Nat)
    (ha : 2 * s < a) (hb : 2 * s < b) (hdisjoint : a + b ≤ 4 * s) :
    False := by
  omega

/-- Apply strict cut bounds to both sides of one internal H tree edge. -/
theorem strict_port_balance (r t : Nat)
    (hleft : r < 1 + 2 * t) (hright : 2 * t < 1 + r) : 2 * t = r := by
  omega

/-- Six U_B balance equations already suffice, even for arbitrary natural
    incidence counts.  Edge-label order is 12,13,14,23,24,34. -/
theorem six_balance_equations_force_equality (a b c d e f r : Nat)
    (h012 : 2 * (a + b + c) = r)
    (h013 : 2 * (a + b + d) = r)
    (h014 : 2 * (a + b + e) = r)
    (h023 : 2 * (a + c + d) = r)
    (h123 : 2 * (b + c + d) = r)
    (h015 : 2 * (a + b + f) = r) :
    a = b ∧ b = c ∧ c = d ∧ d = e ∧ e = f := by
  exact ⟨by omega, by omega, by omega, by omega, by omega⟩

def bit (b : Bool) : Nat := if b then 1 else 0

theorem three_ports_nontrivial_split : ∀ a b c : Bool,
    ¬ (a = b ∧ b = c) →
      bit a + bit b + bit c = 1 ∨ bit a + bit b + bit c = 2 := by
  decide

/-- Orient a nontrivial three-port split toward the side carrying two ports. -/
theorem three_ports_two_on_one_side : ∀ a b c : Bool,
    ¬ (a = b ∧ b = c) →
      bit a + bit b + bit c = 2 ∨ bit (!a) + bit (!b) + bit (!c) = 2 := by
  decide

abbrev Port := Fin 6
abbrev PortTriple := Port × Port × Port

/-- All twenty three-element subsets, represented uniquely in increasing order. -/
def triples6 : List PortTriple :=
  [(0,1,2), (0,1,3), (0,1,4), (0,1,5),
   (0,2,3), (0,2,4), (0,2,5), (0,3,4), (0,3,5), (0,4,5),
   (1,2,3), (1,2,4), (1,2,5), (1,3,4), (1,3,5), (1,4,5),
   (2,3,4), (2,3,5), (2,4,5), (3,4,5)]

theorem triples6_complete : ∀ i j k : Port,
    ((i,j,k) ∈ triples6 ↔ i.val < j.val ∧ j.val < k.val) := by
  decide

theorem triples6_cardinality : triples6.length = 20 := by decide

/-- For the base pair 12,13,14,23,24,34 respectively, list the four
    pairs crossing from that pair to its complementary pair in K4. -/
def crossingPorts (base : Port) : List Port :=
  match base.val with
  | 0 => [1,2,3,4]
  | 1 => [0,2,3,5]
  | 2 => [0,1,4,5]
  | 3 => [0,1,4,5]
  | 4 => [0,2,3,5]
  | _ => [1,2,3,4]

def admissibleBase (base other₁ other₂ : Port) : Bool :=
  (crossingPorts base).contains other₁ && (crossingPorts base).contains other₂

/-- A U_B triple consists of one base pair and two crossing pairs. -/
def admissibleTriple (t : PortTriple) : Bool :=
  admissibleBase t.1 t.2.1 t.2.2 ||
  admissibleBase t.2.1 t.1 t.2.2 ||
  admissibleBase t.2.2 t.1 t.2.1

theorem triples6_all_admissible : triples6.all admissibleTriple = true := by
  decide

theorem every_three_subset_admissible (i j k : Port)
    (hij : i.val < j.val) (hjk : j.val < k.val) :
    admissibleTriple (i,j,k) = true := by
  exact List.all_eq_true.mp triples6_all_admissible (i,j,k)
    ((triples6_complete i j k).mpr ⟨hij,hjk⟩)

def sixPort (a b c d e f : Bool) (i : Port) : Nat :=
  match i.val with
  | 0 => bit a
  | 1 => bit b
  | 2 => bit c
  | 3 => bit d
  | 4 => bit e
  | _ => bit f

def sixPortTotal (a b c d e f : Bool) : Nat :=
  bit a + bit b + bit c + bit d + bit e + bit f

def tripleSum (a b c d e f : Bool) (t : PortTriple) : Nat :=
  sixPort a b c d e f t.1 +
  sixPort a b c d e f t.2.1 +
  sixPort a b c d e f t.2.2

/-- Twice the subset sum equals the total: no truncated division by two. -/
def allTriplesBalanced (a b c d e f : Bool) : Bool :=
  triples6.all fun t => decide (2 * tripleSum a b c d e f t = sixPortTotal a b c d e f)

/-- The executable check is exactly the all-three-element-subsets statement. -/
theorem all_triples_balanced_iff (a b c d e f : Bool) :
    allTriplesBalanced a b c d e f = true ↔
      ∀ i j k : Port, i.val < j.val → j.val < k.val →
        2 * tripleSum a b c d e f (i,j,k) = sixPortTotal a b c d e f := by
  constructor
  · intro h i j k hij hjk
    have ht := List.all_eq_true.mp h (i,j,k)
      ((triples6_complete i j k).mpr ⟨hij,hjk⟩)
    exact of_decide_eq_true ht
  · intro h
    apply List.all_eq_true.mpr
    intro t ht
    have horder := (triples6_complete t.1 t.2.1 t.2.2).mp ht
    have heq := h t.1 t.2.1 t.2.2 horder.1 horder.2
    simpa only [decide_eq_true_eq] using heq

theorem six_ports_coincide : ∀ a b c d e f : Bool,
    allTriplesBalanced a b c d e f = true →
      a = b ∧ b = c ∧ c = d ∧ d = e ∧ e = f := by
  decide

/-- A source-shaped formulation independent of the executable list syntax. -/
theorem six_ports_coincide_from_all_subsets (a b c d e f : Bool)
    (h : ∀ i j k : Port, i.val < j.val → j.val < k.val →
      2 * tripleSum a b c d e f (i,j,k) = sixPortTotal a b c d e f) :
    a = b ∧ b = c ∧ c = d ∧ d = e ∧ e = f := by
  exact six_ports_coincide a b c d e f
    ((all_triples_balanced_iff a b c d e f).mpr h)

theorem template_order (s : Nat) : 4 * (4 * s) + 6 * (2 * s) + 2 * s = 30 * s := by
  omega

theorem template_crossing_count (k : Nat) : 6 * (k + k + k) = 18 * k := by
  omega

theorem template_extremal_edge_count (s : Nat) (hs : 1 ≤ s) :
    (30 * s - 11) + 18 = 30 * s + 7 := by
  omega

/-!
## Stronger bound when the P blocks are connected for every k

For a P component of size at most 2s, each of the three U_A cuts gives
`r ≤ 2*rᵢ`, where `r=r₁+r₂+r₃` is its external degree.  The first lemma
forces r=0, contradicting positive expansion.  In a disconnected block of
size 4s at least one component has size at most 2s.  Those graph and size
statements are analytic; the new bookkeeping interface records their precise
consequence as four actual component lists, each of length one.
-/

theorem three_halves_force_zero (r r₁ r₂ r₃ : Nat)
    (htotal : r = r₁ + r₂ + r₃)
    (h₁ : r ≤ 2 * r₁) (h₂ : r ≤ 2 * r₂) (h₃ : r ≤ 2 * r₃) : r = 0 := by
  omega

theorem positive_three_halves_impossible (r r₁ r₂ r₃ : Nat)
    (hpositive : 1 ≤ r) (htotal : r = r₁ + r₂ + r₃)
    (h₁ : r ≤ 2 * r₁) (h₂ : r ≤ 2 * r₂) (h₃ : r ≤ 2 * r₃) : False := by
  have hzero := three_halves_force_zero r r₁ r₂ r₃ htotal h₁ h₂ h₃
  omega

theorem component_count_of_connected_blocks (blocks : List (List Nat)) :
    (∀ degrees ∈ blocks, degrees.length = 1) →
      componentCount blocks = blocks.length := by
  induction blocks with
  | nil =>
      intro _
      simp [componentCount]
  | cons degrees blocks ih =>
      intro hconnected
      have hfirst : degrees.length = 1 := hconnected degrees (by simp)
      have htail : ∀ ds ∈ blocks, ds.length = 1 := by
        intro ds hds
        exact hconnected ds (by simp [hds])
      have hcount := ih htail
      simp only [componentCount, List.length_cons]
      omega

/-- Saturation of the sum of actual component counts forces saturation in
    every block; no equality case is inferred merely from an upper bound. -/
theorem component_count_budget_rigidity (blocks : List (List Nat)) (k : Nat) :
    (∀ degrees ∈ blocks, degrees.length ≤ k) →
    componentCount blocks = blocks.length * k →
    ∀ degrees ∈ blocks, degrees.length = k := by
  induction blocks with
  | nil =>
      intro _ _ degrees hdegrees
      simp at hdegrees
  | cons first blocks ih =>
      intro hbound heq
      have hfirst : first.length ≤ k := hbound first (by simp)
      have htail : ∀ ds ∈ blocks, ds.length ≤ k := by
        intro ds hds
        exact hbound ds (by simp [hds])
      have htailBound := component_count_budget blocks k htail
      simp only [componentCount, List.length_cons, Nat.add_mul, Nat.one_mul] at heq
      have hfirstEq : first.length = k := by omega
      have htailEq : componentCount blocks = blocks.length * k := by omega
      have htailAll := ih htail htailEq
      intro degrees hdegrees
      rcases List.mem_cons.mp hdegrees with hhead | hrest
      · cases hhead
        exact hfirstEq
      · exact htailAll degrees hrest

/-- Stronger graph-to-arithmetic interface: the four P degree lists each
    have one component; six Q degree lists retain their genuine entrywise
    lower bounds and total degree 3k.  H supplies one further component. -/
structure ConnectedTemplateBookkeeping where
  k : Nat
  vertices : Nat
  internalEdges : Nat
  crossingEdges : Nat
  edges : Nat
  pBlocks : List (List Nat)
  qBlocks : List (List Nat)
  pCount : pBlocks.length = 4
  qCount : qBlocks.length = 6
  pConnected : ∀ degrees ∈ pBlocks, degrees.length = 1
  qData : ∀ degrees ∈ qBlocks, QBlockData k degrees
  forestBudget : vertices ≤
    internalEdges + componentCount pBlocks + componentCount qBlocks + 1
  crossingBudget : crossingEdges = 18 * k
  edgePartition : edges = internalEdges + crossingEdges

def connectedTotalComponents (B : ConnectedTemplateBookkeeping) : Nat :=
  componentCount B.pBlocks + componentCount B.qBlocks + 1

theorem connected_p_component_count (B : ConnectedTemplateBookkeeping) :
    componentCount B.pBlocks = 4 := by
  have h := component_count_of_connected_blocks B.pBlocks B.pConnected
  simpa only [B.pCount] using h

theorem connected_q_component_budget (B : ConnectedTemplateBookkeeping) :
    componentCount B.qBlocks ≤ 6 * B.k := by
  have hb : ∀ degrees ∈ B.qBlocks, degrees.length ≤ B.k := by
    intro degrees hdegrees
    have hd := B.qData degrees hdegrees
    exact component_count_with_large_degrees degrees B.k hd.1 hd.2
  have h := component_count_budget B.qBlocks B.k hb
  simpa only [B.qCount] using h

theorem connected_total_component_budget (B : ConnectedTemplateBookkeeping) :
    connectedTotalComponents B ≤ 6 * B.k + 5 := by
  have hp := connected_p_component_count B
  have hq := connected_q_component_budget B
  unfold connectedTotalComponents
  omega

/-- Stronger subtraction-free edge bound: E+5 ≥ n+12k. -/
theorem connected_edge_budget (B : ConnectedTemplateBookkeeping) :
    B.vertices + 12 * B.k ≤ B.edges + 5 := by
  have hp := connected_p_component_count B
  have hq := connected_q_component_budget B
  have hf := B.forestBudget
  have hc := B.crossingBudget
  have he := B.edgePartition
  omega

theorem connected_edge_lower_bound (B : ConnectedTemplateBookkeeping) :
    B.vertices + 12 * B.k - 5 ≤ B.edges := by
  have h := connected_edge_budget B
  omega

theorem connected_positive_edge_lower_bound (B : ConnectedTemplateBookkeeping)
    (hk : 1 ≤ B.k) : B.vertices + 7 ≤ B.edges := by
  have h := connected_edge_budget B
  omega

/-- Equality forces k components in every Q block and saturation of the
    aggregate internal-forest bound.  Additive equality avoids any hidden
    assumption about truncated natural subtraction. -/
theorem connected_equality_rigidity (B : ConnectedTemplateBookkeeping)
    (heq : B.edges + 5 = B.vertices + 12 * B.k) :
    componentCount B.qBlocks = 6 * B.k ∧
    (∀ degrees ∈ B.qBlocks, degrees.length = B.k) ∧
    connectedTotalComponents B = 6 * B.k + 5 ∧
    B.internalEdges + connectedTotalComponents B = B.vertices ∧
    B.internalEdges = B.vertices - (6 * B.k + 5) := by
  have hp := connected_p_component_count B
  have hq := connected_q_component_budget B
  have hf := B.forestBudget
  have hc := B.crossingBudget
  have he := B.edgePartition
  have hqeq : componentCount B.qBlocks = 6 * B.k := by omega
  have hbounds : ∀ degrees ∈ B.qBlocks, degrees.length ≤ B.k := by
    intro degrees hdegrees
    have hd := B.qData degrees hdegrees
    exact component_count_with_large_degrees degrees B.k hd.1 hd.2
  have hqsaturated : componentCount B.qBlocks = B.qBlocks.length * B.k := by
    simpa only [B.qCount] using hqeq
  have hqeach := component_count_budget_rigidity B.qBlocks B.k hbounds hqsaturated
  have htotal : connectedTotalComponents B = 6 * B.k + 5 := by
    unfold connectedTotalComponents
    omega
  have hinternal : B.internalEdges + connectedTotalComponents B = B.vertices := by
    omega
  exact ⟨hqeq, hqeach, htotal, hinternal, by omega⟩

/-- Source-style equality form, with the positive-k premise making the
    subtraction in n+12k-5 exact. -/
theorem connected_edge_equality_rigidity (B : ConnectedTemplateBookkeeping)
    (hk : 1 ≤ B.k) (heq : B.edges = B.vertices + 12 * B.k - 5) :
    componentCount B.qBlocks = 6 * B.k ∧
    (∀ degrees ∈ B.qBlocks, degrees.length = B.k) ∧
    connectedTotalComponents B = 6 * B.k + 5 ∧
    B.internalEdges + connectedTotalComponents B = B.vertices ∧
    B.internalEdges = B.vertices - (6 * B.k + 5) := by
  have hadditive : B.edges + 5 = B.vertices + 12 * B.k := by omega
  exact connected_equality_rigidity B hadditive

#print axioms degree_deficit_budget
#print axioms component_count_with_one_low_degree
#print axioms component_count_with_large_degrees
#print axioms component_count_budget
#print axioms edge_budget
#print axioms positive_edge_lower_bound
#print axioms equality_rigidity
#print axioms equality_blocks_have_one_component
#print axioms strict_triangle_positive
#print axioms strict_port_balance
#print axioms six_balance_equations_force_equality
#print axioms three_ports_nontrivial_split
#print axioms triples6_complete
#print axioms triples6_all_admissible
#print axioms all_triples_balanced_iff
#print axioms six_ports_coincide
#print axioms six_ports_coincide_from_all_subsets
#print axioms three_halves_force_zero
#print axioms component_count_budget_rigidity
#print axioms connected_edge_budget
#print axioms connected_edge_lower_bound
#print axioms connected_equality_rigidity
#print axioms connected_edge_equality_rigidity

end EqualitySparsity120
