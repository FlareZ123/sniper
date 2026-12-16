import Std

namespace LayerPair104
set_option maxHeartbeats 8000000
set_option maxRecDepth 10000
abbrev V := Fin 7 × Bool

def vertices : List V :=
  [(0,false),(0,true),(1,false),(1,true),(2,false),(2,true),
   (3,false),(3,true),(4,false),(4,true),(5,false),(5,true),(6,false),(6,true)]

def baseEdges : List (Nat × Nat) :=
  [(0,1),(0,3),(0,4),(0,5),(1,2),(1,5),(2,3),(2,5),(3,4),(3,5),(5,6)]

def negEdges (bad : Bool) : List (Nat × Nat) :=
  if bad then [(1,5),(2,3),(2,5),(3,4),(3,5)] else [(1,5),(2,3),(2,5)]

def onEdge (es : List (Nat × Nat)) (a b : Fin 7) : Bool :=
  es.contains (a.val,b.val) || es.contains (b.val,a.val)

def adj (bad : Bool) (v w : V) : Bool :=
  onEdge baseEdges v.1 w.1 && ((v.2 != w.2) == onEdge (negEdges bad) v.1 w.1)

def closed (bad : Bool) (v w : V) : Bool := decide (v = w) || adj bad v w

def nbrSum (bad : Bool) (f : V → Int) (v : V) : Int :=
  ((vertices.filter (closed bad v)).map f).sum

def weight (f : V → Int) : Int := (vertices.map f).sum

def BDF (bad : Bool) (f : V → Int) : Prop :=
  (∀ v, -1 ≤ f v ∧ f v ≤ 1) ∧ (∀ v, nbrSum bad f v = 0)

def flip (v : V) : V := (v.1, !v.2)

def blockCount (bad : Bool) (v : V) (w : Fin 7) : Nat :=
  ([ (w,false), (w,true) ].filter (closed bad v)).length

theorem vertex_list : ∀ v : V, v ∈ vertices := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem vertex_nodup : vertices.Nodup := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem simple : ∀ (bad : Bool) (v : V), adj bad v v = false := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem symmetric : ∀ (bad : Bool) (v w : V), adj bad v w = adj bad w v := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem flip_involution : ∀ v : V, flip (flip v) = v := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem orbit_pair : ∀ v w : V, v.1 = w.1 ↔ w = v ∨ w = flip v := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem flip_automorphism : ∀ (bad : Bool) (v w : V),
    adj bad (flip v) (flip w) = adj bad v w := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem identical_quotient : ∀ (v : V) (w : Fin 7),
    blockCount false v w = blockCount true v w := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem equitable : ∀ (bad : Bool) (v w : V) (i : Fin 7), v.1 = w.1 →
    blockCount bad v i = blockCount bad w i := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem independent_layers : ∀ (bad : Bool) (v w : V), v.1 = w.1 →
    adj bad v w = false := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

inductive Walk (bad : Bool) : V → V → Prop where
  | nil (v : V) : Walk bad v v
  | cons {v w z : V} : adj bad v w = true → Walk bad w z → Walk bad v z

def reach (bad : Bool) (v w : V) : Nat → Bool
  | 0 => decide (v = w)
  | n+1 => decide (v = w) || vertices.any (fun z => adj bad v z && reach bad z w n)

theorem reach_sound (bad : Bool) (n : Nat) (v w : V) (h : reach bad v w n = true) :
    Walk bad v w := by
  induction n generalizing v with
  | zero =>
    simp [reach] at h
    subst w
    exact Walk.nil _
  | succ n ih =>
    simp only [reach, Bool.or_eq_true, decide_eq_true_eq, List.any_eq_true,
      Bool.and_eq_true] at h
    rcases h with h | ⟨z, _, he, hz⟩
    · subst w; exact Walk.nil _
    · exact Walk.cons he (ih z hz)

-- The root reaches every vertex in at most six edges; symmetry gives ordinary connectivity.
theorem root_reach : ∀ (bad : Bool) (v : V), reach bad (0,false) v 6 = true := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem connected_from_root (bad : Bool) (v : V) : Walk bad (0,false) v :=
  reach_sound bad 6 _ _ (root_reach bad v)

theorem Walk.trans {bad : Bool} {v w z : V} (h : Walk bad v w)
    (g : Walk bad w z) : Walk bad v z := by
  induction h with
  | nil => exact g
  | cons he _ ih => exact Walk.cons he (ih g)

theorem Walk.reverse {bad : Bool} {v w : V} (h : Walk bad v w) : Walk bad w v := by
  induction h with
  | nil => exact Walk.nil _
  | @cons v w z he _ ih =>
    apply Walk.trans ih
    exact Walk.cons ((symmetric bad w v).trans he) (Walk.nil v)

theorem connected (bad : Bool) (v w : V) : Walk bad v w :=
  (connected_from_root bad v).reverse.trans (connected_from_root bad w)

def columnCount (bad : Bool) (v : V) (w : Fin 7) : Nat :=
  ([ (w,false), (w,true) ].filter (fun z => closed bad z v)).length

theorem col_eq_row : ∀ (bad : Bool) (v : V) (w : Fin 7),
    columnCount bad v w = blockCount bad v w := by
  simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

theorem identical_columns (v : V) (w : Fin 7) :
    columnCount false v w = columnCount true v w := by
  rw [col_eq_row, col_eq_row, identical_quotient]

theorem zero_bdf (bad : Bool) : BDF bad (fun _ => 0) := by
  cases bad <;> constructor <;> simp only [Prod.forall, Bool.forall_bool,
    Fin.forall_fin_succ, Fin.forall_fin_zero] <;> repeat' apply And.intro <;> decide

theorem zero_weight : weight (fun _ => 0) = 0 := by decide

def goodWitness (v : V) : Int :=
  if v.2 then ([0,0,1,-1,1,0,0] : List Int)[v.1.val]! 
  else ([-1,1,0,0,1,-1,1] : List Int)[v.1.val]!

theorem witness_bdf : BDF false goodWitness := by
  constructor <;> simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero] <;> repeat' apply And.intro <;> decide

theorem witness_weight : weight goodWitness = 2 := by
  try simp only [Prod.forall, Bool.forall_bool, Fin.forall_fin_succ, Fin.forall_fin_zero]
  repeat' apply And.intro
  all_goals decide

-- Use literal row identities, checked by definitional reduction, rather than a matrix
-- not linked to the graph definition.
set_option maxHeartbeats 4000000 in
theorem good_upper (f : V → Int) (h : BDF false f) : weight f ≤ 2 := by
  have h0 := h.2 (0,false)
  have h1 := h.2 (0,true)
  have h2 := h.2 (1,false)
  have h3 := h.2 (1,true)
  have h4 := h.2 (2,false)
  have h5 := h.2 (2,true)
  have h6 := h.2 (3,false)
  have h7 := h.2 (3,true)
  have h8 := h.2 (4,false)
  have h9 := h.2 (4,true)
  have h10 := h.2 (5,false)
  have h11 := h.2 (5,true)
  have h12 := h.2 (6,false)
  have h13 := h.2 (6,true)
  have b8 := h.1 (4,false)
  have b9 := h.1 (4,true)
  change -1 ≤ f (4,false) ∧ f (4,false) ≤ 1 at b8
  change -1 ≤ f (4,true) ∧ f (4,true) ≤ 1 at b9
  change f (0,false) + (f (1,false) + (f (3,false) + (f (4,false) + (f (5,false) + 0)))) = 0 at h0
  change f (0,true) + (f (1,true) + (f (3,true) + (f (4,true) + (f (5,true) + 0)))) = 0 at h1
  change f (0,false) + (f (1,false) + (f (2,false) + (f (5,true) + 0))) = 0 at h2
  change f (0,true) + (f (1,true) + (f (2,true) + (f (5,false) + 0))) = 0 at h3
  change f (1,false) + (f (2,false) + (f (3,true) + (f (5,true) + 0))) = 0 at h4
  change f (1,true) + (f (2,true) + (f (3,false) + (f (5,false) + 0))) = 0 at h5
  change f (0,false) + (f (2,true) + (f (3,false) + (f (4,false) + (f (5,false) + 0)))) = 0 at h6
  change f (0,true) + (f (2,false) + (f (3,true) + (f (4,true) + (f (5,true) + 0)))) = 0 at h7
  change f (0,false) + (f (3,false) + (f (4,false) + 0)) = 0 at h8
  change f (0,true) + (f (3,true) + (f (4,true) + 0)) = 0 at h9
  change f (0,false) + (f (1,true) + (f (2,true) + (f (3,false) + (f (5,false) + (f (6,false) + 0))))) = 0 at h10
  change f (0,true) + (f (1,false) + (f (2,false) + (f (3,true) + (f (5,true) + (f (6,true) + 0))))) = 0 at h11
  change f (5,false) + (f (6,false) + 0) = 0 at h12
  change f (5,true) + (f (6,true) + 0) = 0 at h13
  simp [weight, vertices]
  omega

set_option maxHeartbeats 4000000 in
theorem bad_zero (f : V → Int) (h : BDF true f) : ∀ v, f v = 0 := by
  have h0 := h.2 (0,false)
  have h1 := h.2 (0,true)
  have h2 := h.2 (1,false)
  have h3 := h.2 (1,true)
  have h4 := h.2 (2,false)
  have h5 := h.2 (2,true)
  have h6 := h.2 (3,false)
  have h7 := h.2 (3,true)
  have h8 := h.2 (4,false)
  have h9 := h.2 (4,true)
  have h10 := h.2 (5,false)
  have h11 := h.2 (5,true)
  have h12 := h.2 (6,false)
  have h13 := h.2 (6,true)
  have b8 := h.1 (4,false)
  have b9 := h.1 (4,true)
  change f (0,false) + (f (1,false) + (f (3,false) + (f (4,false) + (f (5,false) + 0)))) = 0 at h0
  change f (0,true) + (f (1,true) + (f (3,true) + (f (4,true) + (f (5,true) + 0)))) = 0 at h1
  change f (0,false) + (f (1,false) + (f (2,false) + (f (5,true) + 0))) = 0 at h2
  change f (0,true) + (f (1,true) + (f (2,true) + (f (5,false) + 0))) = 0 at h3
  change f (1,false) + (f (2,false) + (f (3,true) + (f (5,true) + 0))) = 0 at h4
  change f (1,true) + (f (2,true) + (f (3,false) + (f (5,false) + 0))) = 0 at h5
  change f (0,false) + (f (2,true) + (f (3,false) + (f (4,true) + (f (5,true) + 0)))) = 0 at h6
  change f (0,true) + (f (2,false) + (f (3,true) + (f (4,false) + (f (5,false) + 0)))) = 0 at h7
  change f (0,false) + (f (3,true) + (f (4,false) + 0)) = 0 at h8
  change f (0,true) + (f (3,false) + (f (4,true) + 0)) = 0 at h9
  change f (0,false) + (f (1,true) + (f (2,true) + (f (3,true) + (f (5,false) + (f (6,false) + 0))))) = 0 at h10
  change f (0,true) + (f (1,false) + (f (2,false) + (f (3,false) + (f (5,true) + (f (6,true) + 0))))) = 0 at h11
  change f (5,false) + (f (6,false) + 0) = 0 at h12
  change f (5,true) + (f (6,true) + 0) = 0 at h13
  intro v
  have hv := vertex_list v
  simp [vertices] at hv
  rcases hv with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> omega

theorem bad_weight (f : V → Int) (h : BDF true f) : weight f = 0 := by
  simp [weight, vertices, bad_zero f h]

-- The exact source statement: two connected simple graphs, same independent orbit
-- layers and all closed-neighborhood block counts, but different BDF optima.
theorem counterexample :
    (∀ bad v, adj bad v v = false) ∧
    (∀ bad v w, adj bad v w = adj bad w v) ∧
    (∀ bad v w, Walk bad v w) ∧
    (∀ bad v w, adj bad (flip v) (flip w) = adj bad v w) ∧
    (∀ v w, v.1 = w.1 ↔ w = v ∨ w = flip v) ∧
    (∀ bad v w i, v.1 = w.1 → blockCount bad v i = blockCount bad w i) ∧
    (∀ v i, blockCount false v i = blockCount true v i) ∧
    (∀ v i, columnCount false v i = columnCount true v i) ∧
    (∀ bad v w, v.1 = w.1 → adj bad v w = false) ∧
    (∃ f, BDF false f ∧ weight f = 2) ∧
    (∀ f, BDF false f → weight f ≤ 2) ∧
    (∃ f, BDF true f ∧ weight f = 0) ∧
    (∀ f, BDF true f → weight f = 0) :=
  ⟨simple, symmetric, connected, flip_automorphism, orbit_pair, equitable,
    identical_quotient, identical_columns, independent_layers, ⟨goodWitness,witness_bdf,witness_weight⟩,
    good_upper, ⟨_, zero_bdf true, zero_weight⟩, bad_weight⟩

#print axioms counterexample
#print axioms bad_zero
#print axioms good_upper
#print axioms connected_from_root
end LayerPair104
