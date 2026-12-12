import Std

namespace DDIReview21

-- Independent finite witness: direct path-existence tests of lengths <=3,
-- not iteration of reachability balls.
abbrev V := Fin 11

def edges : List (Nat × Nat) := [
 (0,3),(0,5),(0,6),(0,8),(0,10),
 (1,5),(1,6),(1,7),(1,8),(1,10),
 (2,6),(2,10),(3,5),(3,8),(3,10),
 (4,7),(4,8),(4,10),(5,6),(5,8),(5,10),
 (6,8),(6,9),(6,10),(7,9),(8,9),(8,10),(9,10)]

def edge (v w : V) : Bool := edges.contains (v.val,w.val) || edges.contains (w.val,v.val)
def coedge (v w : V) : Bool := v != w && !edge v w

def vs : List V := List.ofFn id

def within2 (e : V → V → Bool) (v w : V) : Bool :=
  v == w || e v w || vs.any (fun z => e v z && e z w)
def within3 (e : V → V → Bool) (v w : V) : Bool :=
  within2 e v w || vs.any (fun z => within2 e v z && e z w)

def distance (e : V → V → Bool) (v w : V) : Nat :=
  if v == w then 0 else if e v w then 1 else if within2 e v w then 2 else
  if within3 e v w then 3 else 4

def profile (e : V → V → Bool) (v : V) : Nat × Nat × Nat :=
  ((vs.filter (fun w => distance e v w == 1)).length,
   (vs.filter (fun w => distance e v w == 2)).length,
   (vs.filter (fun w => distance e v w == 3)).length)

theorem witness_both_simple_symmetric :
  (∀ v : V, edge v v = false ∧ coedge v v = false) ∧
  (∀ v w : V, edge v w = edge w v ∧ coedge v w = coedge w v) := by decide

theorem witness_both_diameter3 :
  (∀ v w : V, within3 edge v w = true ∧ within3 coedge v w = true) ∧
  (∃ v w : V, distance edge v w = 3) ∧
  (∃ v w : V, distance coedge v w = 3) := by decide

theorem witness_profiles :
    vs.map (profile edge) = [(5,4,1),(5,5,0),(2,7,1),(4,5,1),(3,7,0),(6,4,0),(7,3,0),(3,4,3),(8,2,0),(4,6,0),(9,1,0)] ∧
    vs.map (profile coedge) = [(5,5,0),(5,4,1),(8,2,0),(6,4,0),(7,2,1),(4,6,0),(3,7,0),(7,3,0),(2,8,0),(6,3,1),(1,6,3)] := by decide

theorem witness_both_ddi :
  (∀ v w : V, profile edge v = profile edge w → v = w) ∧
  (∀ v w : V, profile coedge v = profile coedge w → v = w) := by decide

-- Structural definitions on an arbitrary simple symmetric graph.
def Low {A : Type} (e : A → A → Prop) (a b : A) : Prop :=
  a ≠ b ∧ ¬ e a b ∧ ∀ z, ¬ (e a z ∧ e b z)
def High {A : Type} (e : A → A → Prop) (a b : A) : Prop :=
  a ≠ b ∧ e a b ∧ ∀ z, e a z ∨ e b z

theorem low_high_disjoint_at {A : Type} (e : A → A → Prop)
    (symm : ∀ a b, e a b → e b a) (a b c : A)
    (lo : Low e a b) (hi : High e a c) : False := by
  have hcb : e c b := (hi.2.2 b).resolve_left lo.2.1
  exact lo.2.2 c ⟨hi.2.1, symm c b hcb⟩

theorem low_symm {A : Type} (e : A → A → Prop)
    (symm : ∀ a b, e a b → e b a) {a b : A} (h : Low e a b) : Low e b a := by
  refine ⟨Ne.symm h.1, ?_, ?_⟩
  · intro hb; exact h.2.1 (symm b a hb)
  · intro z hz; exact h.2.2 z ⟨hz.2,hz.1⟩

theorem high_symm {A : Type} (e : A → A → Prop)
    (symm : ∀ a b, e a b → e b a) {a b : A} (h : High e a b) : High e b a :=
  ⟨Ne.symm h.1, symm a b h.2.1, fun z => (h.2.2 z).symm⟩

theorem low_high_endpoints_disjoint {A : Type} (e : A → A → Prop)
    (symm : ∀ a b, e a b → e b a) {a b c d : A}
    (lo : Low e a b) (hi : High e c d) :
    a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h; subst c; exact low_high_disjoint_at e symm a b d lo hi
  · intro h; subst d; exact low_high_disjoint_at e symm a b c lo (high_symm e symm hi)
  · intro h; subst c; exact low_high_disjoint_at e symm b a d (low_symm e symm lo) hi
  · intro h; subst d; exact low_high_disjoint_at e symm b a c (low_symm e symm lo) (high_symm e symm hi)

theorem cross_perfect_matching {A : Type} (e : A → A → Prop)
    (symm : ∀ a b, e a b → e b a) {a b c d : A}
    (lo : Low e a b) (hi : High e c d) :
    (e a c ∧ e b d ∧ ¬ e a d ∧ ¬ e b c) ∨
    (e a d ∧ e b c ∧ ¬ e a c ∧ ¬ e b d) := by
  have ha := hi.2.2 a
  have hb := hi.2.2 b
  have hnc := lo.2.2 c
  have hnd := lo.2.2 d
  rcases ha with hac | had
  · have hac' := symm c a hac
    have hbc : ¬ e b c := fun x => hnc ⟨hac',x⟩
    have hdb := hb.resolve_left (fun x => hbc (symm c b x))
    have hbd := symm d b hdb
    exact Or.inl ⟨hac',hbd,fun x => hnd ⟨x,hbd⟩,hbc⟩
  · have had' := symm d a had
    have hbd : ¬ e b d := fun x => hnd ⟨had',x⟩
    have hcb := hb.resolve_right (fun x => hbd (symm d b x))
    have hbc := symm c b hcb
    exact Or.inr ⟨had',hbc,fun x => hnc ⟨x,hbc⟩,hbd⟩

-- Abstract exact degree-multiplicity argument: on a fixed degree class,
-- low-counts and high-counts are both injective, and their supports disjoint.
theorem no_three_same_degree (l1 l2 l3 h1 h2 h3 : Nat)
    (l12 : l1 ≠ l2) (l13 : l1 ≠ l3) (l23 : l2 ≠ l3)
    (h12 : h1 ≠ h2) (h13 : h1 ≠ h3) (h23 : h2 ≠ h3)
    (d1 : l1=0 ∨ h1=0) (d2 : l2=0 ∨ h2=0) (d3 : l3=0 ∨ h3=0) : False := by
  rcases d1 with q1 | q1 <;> rcases d2 with q2 | q2 <;> rcases d3 with q3 | q3 <;> omega

theorem two_same_degree (l1 l2 h1 h2 : Nat)
    (hl : l1 ≠ l2) (hh : h1 ≠ h2)
    (d1 : l1=0 ∨ h1=0) (d2 : l2=0 ∨ h2=0) :
    (0<l1 ∧ h1=0 ∧ l2=0 ∧ 0<h2) ∨ (l1=0 ∧ 0<h1 ∧ 0<l2 ∧ h2=0) := by
  rcases d1 with q1 | q1 <;> rcases d2 with q2 | q2 <;> omega

#print axioms witness_both_simple_symmetric
#print axioms witness_both_diameter3
#print axioms witness_profiles
#print axioms witness_both_ddi
#print axioms low_high_endpoints_disjoint
#print axioms cross_perfect_matching
#print axioms no_three_same_degree
#print axioms two_same_degree

end DDIReview21
