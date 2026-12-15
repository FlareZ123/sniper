import Std

namespace ChordalRoman7

/-- The ten vertices are consecutive cliques of sizes 2,1,2,2,1,2. -/
def level (v : Fin 10) : Nat :=
  if v.val < 2 then 0 else if v.val < 3 then 1 else
  if v.val < 5 then 2 else if v.val < 7 then 3 else
  if v.val < 8 then 4 else 5

def Adj (u v : Fin 10) : Prop :=
  u ≠ v ∧ level u ≤ level v + 1 ∧ level v ≤ level u + 1

instance (u v : Fin 10) : Decidable (Adj u v) := by unfold Adj; infer_instance

theorem adj_symm {u v : Fin 10} : Adj u v → Adj v u := by
  intro h; exact ⟨Ne.symm h.1, h.2.2, h.2.1⟩

theorem adj_irrefl (v : Fin 10) : ¬ Adj v v := by
  intro h; exact h.1 rfl

/-- A path predicate for walks with at most k edges, allowing an idle step. -/
def Walk : Nat → Fin 10 → Fin 10 → Prop
  | 0, u, v => u = v
  | k+1, u, v => u = v ∨ ∃ w, Adj u w ∧ Walk k w v

theorem walk_level_bound {k : Nat} {u v : Fin 10} (h : Walk k u v) :
    level v ≤ level u + k := by
  induction k generalizing u with
  | zero =>
    change u = v at h
    subst u
    omega
  | succ k ih =>
    change u = v ∨ ∃ w, Adj u w ∧ Walk k w v at h
    rcases h with heq | ⟨w, huw, hwv⟩
    · subst u; omega
    · have h1 := huw.2.2
      have h2 := ih hwv
      omega

theorem no_short_walk : ¬ Walk 4 0 9 := by
  intro h
  have hn := walk_level_bound h
  change 5 ≤ 0 + 4 at hn
  omega

def vertices : List (Fin 10) := List.ofFn fun v => v

def degree (v : Fin 10) : Nat :=
  (vertices.filter fun w => decide (Adj v w)).length

theorem even_degrees : ∀ v : Fin 10, degree v % 2 = 0 := by decide

/-- Later neighbors of any vertex form a clique, the usual PEO criterion. -/
theorem peo : ∀ a b c : Fin 10,
    a.val < b.val → a.val < c.val → b ≠ c → Adj a b → Adj a c → Adj b c := by decide

/-- Exact-length paths or shorter. A finite, executable reachability oracle. -/
def reach : Nat → Fin 10 → Fin 10 → Bool
  | 0, u, v => decide (u = v)
  | k+1, u, v => decide (u = v) || vertices.any (fun w => decide (Adj u w) && reach k w v)

theorem reach_sound : ∀ k u v, reach k u v = true → Walk k u v := by
  intro k
  induction k with
  | zero =>
    intro u v h
    simpa [reach, Walk] using h
  | succ k ih =>
    intro u v h
    simp only [reach, Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true, Bool.and_eq_true] at h
    rcases h with h | ⟨w, _, ha, hr⟩
    · exact Or.inl h
    · exact Or.inr ⟨w, ha, ih w v hr⟩

theorem reach_five : ∀ u v : Fin 10, reach 5 u v = true := by decide

theorem diameter_five : (∀ u v : Fin 10, Walk 5 u v) ∧ ¬ Walk 4 0 9 := by
  exact ⟨fun u v => reach_sound 5 u v (reach_five u v), no_short_walk⟩

/-- Roman label, using Fin 3 to require values 0, 1, 2. -/
def romanLabels (v : Fin 10) : Fin 3 := if v.val = 2 ∨ v.val = 7 then 2 else 0

def RDF (f : Fin 10 → Fin 3) : Prop := ∀ v, f v = 0 → ∃ w, Adj v w ∧ f w = 2

def weight (f : Fin 10 → Fin 3) : Nat := (vertices.map fun v => (f v).val).sum

theorem roman_weight_four : weight romanLabels = 4 := by decide

theorem roman_valid : RDF romanLabels := by unfold RDF; decide

/-- This is already a literal disproof of diameter <= Roman domination number:
    the graph is nontrivial, simple undirected, connected, Eulerian and chordal
    (the last via the PEO criterion); its diameter is 5, and an RDF has weight 4.
    No optimum enumeration is required for the inequality to fail. -/
theorem touch138_counterexample :
    (∀ v, ¬ Adj v v) ∧ (∀ u v, Adj u v → Adj v u) ∧
    (∀ u v, Walk 5 u v) ∧ (∀ v, degree v % 2 = 0) ∧
    (∀ a b c : Fin 10, a.val < b.val → a.val < c.val → b ≠ c → Adj a b → Adj a c → Adj b c) ∧
    ¬ Walk 4 0 9 ∧ ∃ f, RDF f ∧ weight f ≤ 4 := by
  exact ⟨adj_irrefl, fun _ _ => adj_symm, diameter_five.1, even_degrees, peo,
    no_short_walk, romanLabels, roman_valid, by decide⟩

/-- Consecutive positive BFS layer sizes in a chordal Eulerian graph cannot
    have adjacent singleton layers or a 1,2,1 triple.  See analytic proof for
    graph-to-layer implication. This datatype records exactly these conditions. -/
def valid : List Nat → Prop
  | [] => True
  | a :: xs => 0 < a ∧
      (match xs with
       | [] => True
       | b :: ys => ¬ (a = 1 ∧ b = 1) ∧
           (match ys with | [] => True | c :: _ => ¬ (a = 1 ∧ b = 2 ∧ c = 1))) ∧ valid xs

theorem pair_bound (a b : Nat) (ha : 0 < a) (hb : 0 < b)
    (hab : ¬ (a = 1 ∧ b = 1)) : 3 ≤ a + b := by omega

theorem triple_bound (a b c : Nat) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hab : ¬ (a = 1 ∧ b = 1)) (hbc : ¬ (b = 1 ∧ c = 1))
    (h : ¬ (a = 1 ∧ b = 2 ∧ c = 1)) : 5 ≤ a+b+c := by omega

theorem layer_bound : ∀ xs : List Nat, valid xs → 5 * xs.length ≤ 3 * xs.sum + 2
  | [], _ => by simp
  | [a], h => by
    simp only [valid] at h
    simp only [List.length_cons, List.length_nil, List.sum_cons, List.sum_nil]
    omega
  | [a,b], h => by
    simp only [valid] at h
    have hp := pair_bound a b h.1 h.2.2.1 h.2.1.1
    simp only [List.length_cons, List.length_nil, List.sum_cons, List.sum_nil]
    omega
  | a::b::c::xs, h => by
    have ha : 0 < a := h.1
    have hab : ¬ (a=1 ∧ b=1) := h.2.1.1
    have habc : ¬ (a=1 ∧ b=2 ∧ c=1) := h.2.1.2
    have hb : 0 < b := h.2.2.1
    have hbc : ¬ (b=1 ∧ c=1) := h.2.2.2.1.1
    have hc : 0 < c := h.2.2.2.2.1
    have ih := layer_bound xs h.2.2.2.2.2.2
    have ht := triple_bound a b c ha hb hc hab hbc habc
    simp only [List.length_cons, List.sum_cons]
    omega

theorem minimum_order_bound (xs : List Nat) (h : valid xs) :
    (5 * xs.length) / 3 ≤ xs.sum := by
  have h' := layer_bound xs h
  omega

/-- Combining the exact chordal-Eulerian order bound and the universal Roman
    geodesic bound. The graph-to-arithmetic implications are proved separately. -/
theorem gap_bound (d r n : Nat)
    (hOrder : 5 * (d+1) ≤ 3*n+2) (hRoman : 2*(d+1) ≤ 3*r) :
    d+1 ≤ r+n/5 := by omega

theorem smallest_counterexample (d r n : Nat)
    (hOrder : 5 * (d+1) ≤ 3*n+2) (hRoman : 2*(d+1) ≤ 3*r)
    (hFalse : r < d) : 10 ≤ n := by
  have hg := gap_bound d r n hOrder hRoman
  omega

#print axioms touch138_counterexample
#print axioms minimum_order_bound
#print axioms gap_bound
#print axioms smallest_counterexample

end ChordalRoman7
