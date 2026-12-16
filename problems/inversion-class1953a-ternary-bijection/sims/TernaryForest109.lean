import Std

/-! Independent all-size verification of the class-1953A forest correspondence.
    Raw words and forests are stored in reverse order. No imported combinatorial
    axioms or finite enumeration is used. -/
namespace TernaryForest109

inductive Tree where
  | leaf
  | node (a b c : Tree)
  deriving DecidableEq, Repr

def Tree.mass : Tree → Nat
  | .leaf => 0
  | .node a b c => 1 + a.mass + b.mass + c.mass

@[simp] theorem mass_leaf : Tree.leaf.mass = 0 := rfl
@[simp] theorem mass_node (a b c : Tree) : (Tree.node a b c).mass = 1+a.mass+b.mass+c.mass := rfl

def forestMass : List Tree → Nat
  | [] => 0
  | t::ts => t.mass + forestMass ts

@[simp] theorem forestMass_nil : forestMass [] = 0 := rfl
@[simp] theorem forestMass_cons (a : Tree) (as : List Tree) : forestMass (a::as) = a.mass + forestMass as := rfl
@[simp] theorem forestMass_append (a b : List Tree) : forestMass (a++b) = forestMass a + forestMass b := by
  induction a with
  | nil => simp
  | cons a as ih => simp [ih, Nat.add_assoc]
@[simp] theorem forestMass_replicate (n : Nat) : forestMass (List.replicate n Tree.leaf) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [List.replicate_succ, ih]

/-- The extension parameters are zero-based: I i means author's i+1;
    II j means author's j+1. -/
inductive Word where
  | empty
  | I (parent : Word) (i : Nat)
  | II (parent : Word) (j : Nat)
  deriving DecidableEq, Repr

def Word.len : Word → Nat
  | .empty => 0
  | .I w _ => w.len+1
  | .II w _ => w.len+1

def Word.h : Word → Nat
  | .empty => 0
  | .I _ i => i+1
  | .II w _ => w.h+1

def Word.d : Word → Nat
  | .empty => 0
  | .I w i => w.h-i
  | .II _ j => j+1

def Word.legal : Word → Prop
  | .empty => True
  | .I w i => w.legal ∧ i ≤ w.h
  | .II w j => w.legal ∧ j < w.d

@[simp] theorem len_empty : Word.empty.len = 0 := rfl
@[simp] theorem len_I (w : Word) (i : Nat) : (Word.I w i).len = w.len+1 := rfl
@[simp] theorem len_II (w : Word) (i : Nat) : (Word.II w i).len = w.len+1 := rfl
@[simp] theorem h_empty : Word.empty.h = 0 := rfl
@[simp] theorem h_I (w : Word) (i : Nat) : (Word.I w i).h = i+1 := rfl
@[simp] theorem h_II (w : Word) (i : Nat) : (Word.II w i).h = w.h+1 := rfl
@[simp] theorem d_empty : Word.empty.d = 0 := rfl
@[simp] theorem d_I (w : Word) (i : Nat) : (Word.I w i).d = w.h-i := rfl
@[simp] theorem d_II (w : Word) (i : Nat) : (Word.II w i).d = i+1 := rfl
@[simp] theorem legal_empty : Word.empty.legal := trivial
@[simp] theorem legal_I (w : Word) (i : Nat) : (Word.I w i).legal ↔ w.legal ∧ i ≤ w.h := Iff.rfl
@[simp] theorem legal_II (w : Word) (i : Nat) : (Word.II w i).legal ↔ w.legal ∧ i < w.d := Iff.rfl

theorem Word.len_eq_zero {w : Word} : w.len = 0 ↔ w = .empty := by cases w <;> simp

theorem Word.h_pos {w : Word} (hl : 0 < w.len) : 0 < w.h := by cases w <;> simp_all

theorem Word.bounds {w : Word} (hw : w.legal) : w.h + w.d ≤ w.len := by
  induction w with
  | empty => simp
  | I w i ih => simp at hw ⊢; have := ih hw.1; omega
  | II w j ih => simp at hw ⊢; have := ih hw.1; omega

/-- Largest and second largest, counting repeated values. Missing entries are zero. -/
def top : List Nat → Nat
  | [] => 0
  | v::w => max v (top w)

def second : List Nat → Nat
  | [] => 0
  | v::w => max (second w) (min v (top w))

@[simp] theorem top_nil : top [] = 0 := rfl
@[simp] theorem top_cons (v : Nat) (w : List Nat) : top (v::w) = max v (top w) := rfl
@[simp] theorem second_nil : second [] = 0 := rfl
@[simp] theorem second_cons (v : Nat) (w : List Nat) : second (v::w) = max (second w) (min v (top w)) := rfl

theorem second_le_top (w : List Nat) : second w ≤ top w := by
  induction w with
  | nil => simp
  | cons a w ih => simp; omega

theorem top_le_iff_count (w : List Nat) (v : Nat) : top w ≤ v ↔ w.countP (fun u => decide (v < u)) = 0 := by
  induction w with
  | nil => simp
  | cons a w ih =>
    rw [top_cons, Nat.max_le, List.countP_cons]
    by_cases h : v < a
    · simp [h]; omega
    · simp [h, ih]; omega

theorem second_le_iff_count (w : List Nat) (v : Nat) : second w ≤ v ↔ w.countP (fun u => decide (v < u)) ≤ 1 := by
  induction w with
  | nil => simp
  | cons a w ih =>
    rw [second_cons, Nat.max_le, List.countP_cons]
    have ht := top_le_iff_count w v
    by_cases h : v < a
    · simp only [h, decide_true, ite_true]
      have hs := second_le_top w
      omega
    · simp only [h, decide_false, Bool.false_eq_true, ite_false, Nat.add_zero]
      omega

/-- Literal inversion bound and absence of two strictly larger earlier entries.
    Since the three relative orders of two larger entries are 110,120,210,
    this is the literal avoidance predicate, with multiplicities retained. -/
def good : List Nat → Prop
  | [] => True
  | v::w => good w ∧ v ≤ w.length ∧ w.countP (fun u => decide (v < u)) ≤ 1

@[simp] theorem good_nil : good [] := trivial
@[simp] theorem good_cons (v : Nat) (w : List Nat) : good (v::w) ↔ good w ∧ v ≤ w.length ∧ second w ≤ v := by
  simp only [good, second_le_iff_count]

theorem good_top_bound {w : List Nat} (hw : good w) : top w ≤ w.length ∧ (w ≠ [] → top w < w.length) := by
  induction w with
  | nil => simp
  | cons a w ih =>
    rw [good_cons] at hw
    have hb := (ih hw.1).1
    simp; omega

/-- Read the labels back as actual inversion sequences (reverse order). -/
def Word.raw : Word → List Nat
  | .empty => []
  | .I w i => (w.len-i)::w.raw
  | .II w j => (w.len-w.h-(j+1))::w.raw

@[simp] theorem raw_empty : Word.empty.raw = [] := rfl
@[simp] theorem raw_I (w : Word) (i : Nat) : (Word.I w i).raw = (w.len-i)::w.raw := rfl
@[simp] theorem raw_II (w : Word) (i : Nat) : (Word.II w i).raw = (w.len-w.h-(i+1))::w.raw := rfl
@[simp] theorem raw_length (w : Word) : w.raw.length = w.len := by
  induction w <;> simp_all

theorem raw_labels {w : Word} (hw : w.legal) :
    good w.raw ∧ top w.raw = w.len-w.h ∧ second w.raw = w.len-w.h-w.d := by
  induction w with
  | empty => simp
  | I w i ih =>
    simp only [legal_I] at hw
    obtain ⟨hg,ht,hs⟩ := ih hw.1
    have hb := Word.bounds hw.1
    rw [raw_I, good_cons, raw_length, top_cons, second_cons, ht, hs, len_I, h_I, d_I]
    constructor
    · exact ⟨hg, by omega, by omega⟩
    · omega
  | II w j ih =>
    simp only [legal_II] at hw
    obtain ⟨hg,ht,hs⟩ := ih hw.1
    have hb := Word.bounds hw.1
    rw [raw_II, good_cons, raw_length, top_cons, second_cons, ht, hs, len_II, h_II, d_II]
    constructor
    · exact ⟨hg, by omega, by omega⟩
    · omega

theorem raw_surj {r : List Nat} (hr : good r) : ∃ w : Word, w.legal ∧ w.raw=r := by
  induction r with
  | nil => exact ⟨.empty, trivial, rfl⟩
  | cons v r ih =>
    rw [good_cons] at hr
    obtain ⟨w, hw, he⟩ := ih hr.1
    obtain ⟨_,ht,hs⟩ := raw_labels hw
    rw [he] at ht hs
    have hl := raw_length w
    rw [he] at hl
    have hb := Word.bounds hw
    by_cases hi : w.len-w.h ≤ v
    · refine ⟨.I w (w.len-v), ?_, ?_⟩
      · rw [legal_I]; exact ⟨hw, by omega⟩
      · simp [he]; omega
    · refine ⟨.II w (w.len-w.h-v-1), ?_, ?_⟩
      · rw [legal_II]; exact ⟨hw, by omega⟩
      · simp [he]; omega

theorem raw_inj {w z : Word} (hw : w.legal) (hz : z.legal) (h : w.raw=z.raw) : w=z := by
  induction w generalizing z with
  | empty => cases z <;> simp_all
  | I w i ih =>
    cases z with
    | empty => simp at h
    | I z j =>
      simp only [legal_I] at hw hz
      simp only [raw_I, List.cons.injEq] at h
      have he := ih hw.1 hz.1 h.2
      subst z
      have hb := Word.bounds hw.1
      have : i=j := by omega
      subst j; rfl
    | II z j =>
      simp only [legal_I] at hw
      simp only [legal_II] at hz
      simp only [raw_I, raw_II, List.cons.injEq] at h
      have he := ih hw.1 hz.1 h.2
      subst z
      have hb := Word.bounds hw.1
      omega
  | II w i ih =>
    cases z with
    | empty => simp at h
    | I z j =>
      simp only [legal_II] at hw
      simp only [legal_I] at hz
      simp only [raw_II, raw_I, List.cons.injEq] at h
      have he := ih hw.1 hz.1 h.2
      subst z
      have hb := Word.bounds hw.1
      omega
    | II z j =>
      simp only [legal_II] at hw hz
      simp only [raw_II, List.cons.injEq] at h
      have he := ih hw.1 hz.1 h.2
      subst z
      have hb := Word.bounds hw.1
      have : i=j := by omega
      subst j; rfl

/-- The state comprises a legal word and a reversed forest. -/
structure State where
  word : Word
  forest : List Tree
  deriving DecidableEq, Repr

def State.valid (s : Nat) (x : State) : Prop :=
  s ≤ 1 ∧ x.word.legal ∧ s ≤ x.word.len ∧ x.forest.length = 2*x.word.h+x.word.d-s

def State.weight (x : State) : Nat := x.word.len + forestMass x.forest

def State.rank (x : State) : Nat := x.word.len

theorem State.s_le_h {s : Nat} {x : State} (hx : x.valid s) : s ≤ x.word.h := by
  have h : s ≤ 1 := hx.1
  have hl := hx.2.2.1
  by_cases hs : s=0
  · omega
  · have := Word.h_pos (w:=x.word) (by omega); omega

def embed (w : Word) (f : List Tree) : State := ⟨w, List.replicate (w.h+w.d) .leaf ++ f⟩

def Source (s : Nat) (x : State) : Prop := x.valid s ∧ ∃ f, x=embed x.word f

def Terminal (x : State) : Prop := x.word = .empty ∨ ∃ w, x.word = .I w 0

@[simp] theorem embed_word (w : Word) (f : List Tree) : (embed w f).word=w := rfl
@[simp] theorem embed_forest (w : Word) (f : List Tree) : (embed w f).forest=List.replicate (w.h+w.d) .leaf ++ f := rfl
@[simp] theorem embed_weight (w : Word) (f : List Tree) : (embed w f).weight=w.len+forestMass f := by simp [embed, State.weight]

theorem embed_source {s : Nat} {w : Word} {f : List Tree} (hs : s≤1) (hw : w.legal) (hl : s≤w.len) (hf : f.length=w.h-s) : Source s (embed w f) := by
  have hh : s ≤ w.h := by
    by_cases h : s=0
    · omega
    · have := Word.h_pos (w:=w) (by omega); omega
  constructor
  · simp [State.valid, hs, hw, hl, hf]; omega
  · exact ⟨f,rfl⟩

theorem source_extract {s : Nat} {x : State} (hx : Source s x) :
    ∃ f : List Tree, x = embed x.word f ∧ f.length=x.word.h-s := by
  obtain ⟨f,hf⟩ := hx.2
  have hh := State.s_le_h hx.1
  have hl := hx.1.2.2.2
  rw [hf] at hl
  simp at hl
  exact ⟨f,hf,by omega⟩

/-- The combined cancellation: take the last three child trees in the
    original (chronological) forest order, make one node, and restore the trailing leaves. Type II images have a nonleaf in the
    tail; Type I images have leaf tail and a nonleaf in the auxiliary block. -/
inductive Step (s : Nat) : State → State → Prop where
  | ii (w : Word) (j : Nat) (a b c : Tree) (r : List Tree)
      (h : (State.mk (.II w j) (a::b::c::r)).valid s) :
      Step s ⟨.II w j, a::b::c::r⟩ ⟨w, List.replicate (w.d-(j+1)) .leaf ++ Tree.node c b a :: r⟩
  | i (w : Word) (j : Nat) (a b c : Tree) (r : List Tree)
      (hj : 0<j) (h : (State.mk (.I w j) (a::b::c::r)).valid s) :
      Step s ⟨.I w j, a::b::c::r⟩ ⟨w, List.replicate (w.h-j+w.d) .leaf ++ Tree.node c b a :: r⟩

theorem step_valid_left {s : Nat} {x y : State} (h : Step s x y) : x.valid s := by cases h <;> assumption

theorem step_valid_right {s : Nat} {x y : State} (h : Step s x y) : y.valid s := by
  cases h with
  | ii w j a b c r hx =>
    simp only [State.valid, legal_II, len_II, h_II, d_II, List.length_cons] at hx
    obtain ⟨hs,⟨hw,hj⟩,hl,hf⟩ := hx
    have hb := Word.bounds hw
    simp only [State.valid, List.length_append, List.length_replicate, List.length_cons]
    exact ⟨hs,hw,by omega,by omega⟩
  | i w j a b c r hj hx =>
    simp only [State.valid, legal_I, len_I, h_I, d_I, List.length_cons] at hx
    obtain ⟨hs,⟨hw,hi⟩,hl,hf⟩ := hx
    have hb := Word.bounds hw
    simp only [State.valid, List.length_append, List.length_replicate, List.length_cons]
    exact ⟨hs,hw,by omega,by omega⟩

theorem step_rank {s : Nat} {x y : State} (h : Step s x y) : y.rank+1=x.rank := by cases h <;> rfl

theorem step_weight {s : Nat} {x y : State} (h : Step s x y) : y.weight=x.weight := by
  cases h <;> simp [State.weight] <;> omega

theorem step_functional {s : Nat} {x y z : State} (h₁ : Step s x y) (h₂ : Step s x z) : y=z := by
  cases h₁ <;> cases h₂ <;> rfl

/-- A leading string of leaves followed by a node has unique decomposition. -/
theorem node_prefix_unique {p q : Nat} {a b c d e f : Tree} {r t : List Tree}
    (h : List.replicate p Tree.leaf ++ Tree.node a b c :: r = List.replicate q Tree.leaf ++ Tree.node d e f :: t) :
    p=q ∧ a=d ∧ b=e ∧ c=f ∧ r=t := by
  induction p generalizing q with
  | zero =>
    cases q with
    | zero =>
      simp at h
      exact ⟨rfl,h.1.1,h.1.2.1,h.1.2.2,h.2⟩
    | succ q => simp [List.replicate_succ] at h
  | succ p ih =>
    cases q with
    | zero => simp [List.replicate_succ] at h
    | succ q =>
      simp only [List.replicate_succ, List.cons_append, List.cons.injEq, true_and] at h
      obtain ⟨he,h1,h2,h3,h4⟩ := ih h
      exact ⟨by omega,h1,h2,h3,h4⟩

theorem step_shape {s : Nat} {x y : State} (h : Step s x y) :
  (∃ w j a b c r, x = State.mk (.II w j) (a::b::c::r) ∧
    y = State.mk w (List.replicate (w.d-(j+1)) .leaf ++ Tree.node c b a :: r) ∧ j < w.d) ∨
  (∃ w j a b c r, x = State.mk (.I w j) (a::b::c::r) ∧
    y = State.mk w (List.replicate (w.h-j+w.d) .leaf ++ Tree.node c b a :: r) ∧ 0 < j ∧ j ≤ w.h) := by
  cases h with
  | ii w j a b c r hx => exact .inl ⟨w,j,a,b,c,r,rfl,rfl,hx.2.1.2⟩
  | i w j a b c r hj hx => exact .inr ⟨w,j,a,b,c,r,rfl,rfl,hj,hx.2.1.2⟩

theorem step_cofunctional {s : Nat} {x y z : State} (h₁ : Step s x z) (h₂ : Step s y z) : x=y := by
  rcases step_shape h₁ with ⟨w,j,a,b,c,r,rfl,hz,hj⟩ | ⟨w,j,a,b,c,r,rfl,hz,hj,hj'⟩ <;>
    rcases step_shape h₂ with ⟨w',k,a',b',c',r',rfl,hz',hk⟩ | ⟨w',k,a',b',c',r',rfl,hz',hk,hk'⟩ <;>
    rw [hz] at hz' <;> simp only [State.mk.injEq] at hz' <;> obtain ⟨hw,hf⟩ := hz' <;> subst w' <;>
    obtain ⟨hp,ha,hb,hc,hr⟩ := node_prefix_unique hf
  · have : j=k := by omega
    subst_vars; rfl
  · omega
  · omega
  · have : j=k := by omega
    subst_vars; rfl

theorem node_not_padded {p n : Nat} {a b c : Tree} {r f : List Tree} (hp : p<n)
    (he : List.replicate p Tree.leaf ++ Tree.node a b c :: r = List.replicate n Tree.leaf ++ f) : False := by
  induction p generalizing n with
  | zero =>
    cases n with
    | zero => omega
    | succ n => simp [List.replicate_succ] at he
  | succ p ih =>
    cases n with
    | zero => omega
    | succ n =>
      simp only [List.replicate_succ, List.cons_append, List.cons.injEq, true_and] at he
      exact ih (by omega) he

theorem forest_prefix (n : Nat) (f : List Tree) (hf : n≤f.length) :
    (∃ r, f=List.replicate n .leaf ++ r) ∨
    (∃ p a b c r, p<n ∧ f=List.replicate p .leaf ++ Tree.node a b c :: r) := by
  induction n generalizing f with
  | zero => exact .inl ⟨f,rfl⟩
  | succ n ih =>
    cases f with
    | nil => simp at hf
    | cons t ts =>
      cases t with
      | leaf =>
        simp only [List.length_cons] at hf
        rcases ih ts (by omega) with ⟨r,hr⟩ | ⟨p,a,b,c,r,hp,hr⟩
        · exact .inl ⟨r, by simp [List.replicate_succ,hr]⟩
        · exact .inr ⟨p+1,a,b,c,r,by omega,by simp [List.replicate_succ,hr]⟩
      | node a b c => exact .inr ⟨0,a,b,c,ts,by omega,rfl⟩

theorem source_iff_no_predecessor {s : Nat} {x : State} (hx : x.valid s) :
    Source s x ↔ ∀ y, ¬Step s y x := by
  constructor
  · intro hc y hy
    obtain ⟨f,hf⟩ := hc.2
    rcases step_shape hy with ⟨w,j,a,b,c,r,_,hz,hj⟩ | ⟨w,j,a,b,c,r,_,hz,hj,hj'⟩
    · rw [hz] at hf
      simp only [embed, State.mk.injEq, true_and] at hf
      exact node_not_padded (by omega) hf
    · rw [hz] at hf
      simp only [embed, State.mk.injEq, true_and] at hf
      exact node_not_padded (by omega) hf
  · intro hn
    have hh := State.s_le_h hx
    obtain ⟨hs,hw,hl,hf⟩ := hx
    rcases forest_prefix (x.word.h+x.word.d) x.forest (by omega) with ⟨r,hr⟩ | ⟨p,a,b,c,r,hp,hr⟩
    · exact ⟨⟨hs,hw,hl,hf⟩,r,by cases x; simpa [embed] using hr⟩
    · have hlen : p+1+r.length=2*x.word.h+x.word.d-s := by
        rw [hr] at hf; simp at hf; omega
      by_cases hpd : p<x.word.d
      · let j := x.word.d-p-1
        have hj : j<x.word.d := by dsimp [j]; omega
        have he : x.word.d-(j+1)=p := by dsimp [j]; omega
        have hy : (State.mk (.II x.word j) (c::b::a::r)).valid s := by
          simp only [State.valid, legal_II, len_II, h_II, d_II, List.length_cons]
          exact ⟨hs,⟨hw,hj⟩,by omega,by omega⟩
        have st := Step.ii x.word j c b a r hy
        rw [he,←hr] at st
        exact False.elim (hn _ st)
      · let j := x.word.h+x.word.d-p
        have hj : 0<j := by dsimp [j]; omega
        have hj' : j≤x.word.h := by dsimp [j]; omega
        have he : x.word.h-j+x.word.d=p := by dsimp [j]; omega
        have hy : (State.mk (.I x.word j) (c::b::a::r)).valid s := by
          simp only [State.valid, legal_I, len_I, h_I, d_I, List.length_cons]
          exact ⟨hs,⟨hw,hj'⟩,by omega,by omega⟩
        have st := Step.i x.word j c b a r hj hy
        rw [he,←hr] at st
        exact False.elim (hn _ st)

theorem length_at_least_three {α : Type} (f : List α) (h : 3≤f.length) : ∃ a b c r, f=a::b::c::r := by
  cases f with
  | nil => simp at h
  | cons a f =>
    cases f with
    | nil => simp at h
    | cons b f =>
      cases f with
      | nil => simp at h
      | cons c r => exact ⟨a,b,c,r,rfl⟩

theorem terminal_iff_no_successor {s : Nat} {x : State} (hx : x.valid s) :
    Terminal x ↔ ∀ y, ¬Step s x y := by
  constructor
  · intro ht y hy
    cases hy <;> simp [Terminal] at ht <;> omega
  · intro hn
    obtain ⟨w,f⟩ := x
    cases w with
    | empty => exact .inl rfl
    | I w j =>
      by_cases hj : j=0
      · subst j; exact .inr ⟨w,rfl⟩
      · have hv := hx
        simp only [State.valid, legal_I, len_I, h_I, d_I] at hv
        obtain ⟨hs,⟨hw,hj'⟩,hl,hf⟩ := hv
        obtain ⟨a,b,c,r,rfl⟩ := length_at_least_three f (by omega)
        exact False.elim (hn _ (Step.i w j a b c r (by omega) hx))
    | II w j =>
      have hv := hx
      simp only [State.valid, legal_II, len_II, h_II, d_II] at hv
      obtain ⟨hs,⟨hw,hj⟩,hl,hf⟩ := hv
      have hp : 0 < w.h := by cases w <;> simp_all
      obtain ⟨a,b,c,r,rfl⟩ := length_at_least_three f (by omega)
      exact False.elim (hn _ (Step.ii w j a b c r hx))

/-- A finite directed path. The endpoint arguments are generic and require only
    partial-bijection and decreasing natural-number rank properties. -/
inductive Path {A : Type} (R : A → A → Prop) : A → A → Prop where
  | refl (a : A) : Path R a a
  | cons {a b c : A} (h : R a b) (p : Path R b c) : Path R a c

theorem Path.snoc {A : Type} {R : A→A→Prop} {a b c : A} (p : Path R a b) (h : R b c) : Path R a c := by
  induction p with
  | refl => exact .cons h (.refl _)
  | cons h' p ih => exact .cons h' (ih h)

theorem Path.reverse {A : Type} {R : A→A→Prop} {a b : A} (p : Path R a b) : Path (fun x y => R y x) b a := by
  induction p with
  | refl => exact .refl _
  | cons h p ih => exact ih.snoc h

theorem path_endpoint_unique {A : Type} {R : A→A→Prop}
    (functional : ∀ {a b c}, R a b → R a c → b=c)
    {a b c : A} (p : Path R a b) (q : Path R a c)
    (hb : ∀ y, ¬R b y) (hc : ∀ y, ¬R c y) : b=c := by
  induction p generalizing c with
  | refl a =>
    cases q with
    | refl => rfl
    | cons h q => exact False.elim (hb _ h)
  | cons h p ih =>
    cases q with
    | refl => exact False.elim (hc _ h)
    | cons h' q =>
      have he := functional h h'
      subst_vars
      exact ih q hb hc

theorem path_exists_endpoint {A : Type} (R : A→A→Prop) (rank : A→Nat)
    (decr : ∀ {a b}, R a b → rank b<rank a) (a : A) : ∃ b, Path R a b ∧ ∀ y, ¬R b y := by
  induction n : rank a using Nat.strongRecOn generalizing a with
  | ind n ih =>
    classical
    by_cases h : ∃ b, R a b
    · obtain ⟨b,hb⟩ := h
      have hd := decr hb
      rw [n] at hd
      obtain ⟨c,p,hc⟩ := ih (rank b) hd b rfl
      exact ⟨c,.cons hb p,hc⟩
    · exact ⟨a,.refl a,fun y hy => h ⟨y,hy⟩⟩

abbrev Reach (s : Nat) := Path (Step s)

theorem reach_valid {s : Nat} {a b : State} (p : Reach s a b) (ha : a.valid s) : b.valid s := by
  induction p with
  | refl => exact ha
  | cons h p ih => exact ih (step_valid_right h)

theorem reach_valid_reverse {s : Nat} {a b : State} (p : Reach s a b) (hb : b.valid s) : a.valid s := by
  cases p with
  | refl => exact hb
  | cons h _ => exact step_valid_left h

theorem reach_weight {s : Nat} {a b : State} (p : Reach s a b) : a.weight=b.weight := by
  induction p with
  | refl => rfl
  | cons h p ih => exact (step_weight h).symm.trans ih

theorem forward_endpoint {s : Nat} {a : State} (ha : a.valid s) :
    ∃ b, Reach s a b ∧ b.valid s ∧ Terminal b := by
  obtain ⟨b,p,hb⟩ := path_exists_endpoint (Step s) State.rank (fun h => by have := step_rank h; omega) a
  exact ⟨b,p,reach_valid p ha,(terminal_iff_no_successor (reach_valid p ha)).mpr hb⟩

theorem reverse_endpoint {s : Nat} {b : State} (hb : b.valid s) :
    ∃ a, Reach s a b ∧ Source s a := by
  have hd : ∀ {a b : State}, Step s b a → b.weight-b.rank < a.weight-a.rank := by
    intro a b h
    have hr := step_rank h
    have hw := step_weight h
    have hbr : b.rank≤b.weight := by simp [State.rank, State.weight]
    omega
  obtain ⟨a,p,ha⟩ := path_exists_endpoint (fun a b => Step s b a) (fun x => x.weight-x.rank) hd b
  have pr : Reach s a b := p.reverse
  exact ⟨a,pr,(source_iff_no_predecessor (reach_valid_reverse pr hb)).mpr ha⟩

theorem forward_unique {s : Nat} {a b c : State} (p : Reach s a b) (q : Reach s a c)
    (hb : b.valid s) (hc : c.valid s) (tb : Terminal b) (tc : Terminal c) : b=c :=
  path_endpoint_unique (R:=Step s) (fun h₁ h₂ => step_functional h₁ h₂) p q
    ((terminal_iff_no_successor hb).mp tb) ((terminal_iff_no_successor hc).mp tc)

theorem reverse_unique {s : Nat} {a b c : State} (p : Reach s a c) (q : Reach s b c)
    (ha : Source s a) (hb : Source s b) : a=b :=
  path_endpoint_unique (R:=fun x y => Step s y x) (fun h₁ h₂ => step_cofunctional h₁ h₂) p.reverse q.reverse
    ((source_iff_no_predecessor ha.1).mp ha) ((source_iff_no_predecessor hb.1).mp hb)

/-- The non-base terminal decomposes into two trees and the padded parent. -/
def Grow (w : Word) (a b : Tree) (r : List Tree) : State := ⟨.I w 0,b::a::r⟩

theorem grow_valid {s : Nat} {w : Word} {a b : Tree} {r : List Tree} (h : Source s (embed w r)) :
    (Grow w a b r).valid s := by
  have hv := h.1
  have hh := State.s_le_h hv
  simp [State.valid, embed] at hv hh
  obtain ⟨hs,hw,hl,hf⟩ := hv
  simp [State.valid,Grow,hs,hw]
  omega

theorem grow_terminal (w : Word) (a b : Tree) (r : List Tree) : Terminal (Grow w a b r) := .inr ⟨w,rfl⟩

theorem grow_weight (w : Word) (a b : Tree) (r : List Tree) :
    (Grow w a b r).weight=(embed w r).weight+1+a.mass+b.mass := by
  simp [Grow,State.weight]; omega

theorem terminal_cases {s : Nat} {x : State} (hx : x.valid s) (ht : Terminal x) :
    (s=0 ∧ x=State.mk .empty []) ∨
    (s=1 ∧ ∃ a, x=State.mk (.I .empty 0) [a]) ∨
    (∃ w a b r, x=Grow w a b r ∧ Source s (embed w r)) := by
  obtain ⟨w,f⟩ := x
  rcases ht with he | ⟨p,he⟩
  · change w = .empty at he
    subst w
    simp [State.valid] at hx
    exact .inl ⟨hx.2.1,hx.2.2 ▸ rfl⟩
  · change w = .I p 0 at he
    subst w
    simp only [State.valid,legal_I,len_I,h_I,d_I,Nat.sub_zero,Nat.zero_le,and_true] at hx
    obtain ⟨hs,hw,hl,hf⟩ := hx
    by_cases hbase : s ≤ p.len
    · have hhh : s ≤ p.h := by
        by_cases h0 : s=0
        · omega
        · have := Word.h_pos (w:=p) (by omega); omega
      have hlen : 2≤f.length := by omega
      cases f with
      | nil => simp at hlen
      | cons a f =>
        cases f with
        | nil => simp at hlen
        | cons b r =>
          refine .inr (.inr ⟨p,b,a,r,rfl,? _⟩)
          exact embed_source hs hw hbase (by simp at hf; omega)
    · have h1 : s=1 := by omega
      have hp : p=.empty := Word.len_eq_zero.mp (by omega)
      subst p
      subst s
      have hlen : f.length=1 := by simpa using hf
      obtain ⟨a,ha⟩ := List.length_eq_one_iff.mp hlen
      exact .inr (.inl ⟨rfl,a,by rw [ha]⟩)

/-- The bijective relation: normalize, decompose the terminal, then recurse.
    s=0 uses first component leaf; s=1 retains the arbitrary first tree.
    The second component is built by grafting two trees at each recursive step. -/
inductive Code : Nat → State → Tree → Tree → Prop where
  | base0 (x : State) (hx : Source 0 x) (p : Reach 0 x ⟨.empty,[]⟩) : Code 0 x .leaf .leaf
  | base1 (x : State) (a : Tree) (hx : Source 1 x) (p : Reach 1 x ⟨.I .empty 0,[a]⟩) : Code 1 x a .leaf
  | grow {s : Nat} (x : State) (w : Word) (u v a b : Tree) (r : List Tree)
      (hx : Source s x) (p : Reach s x (Grow w u v r))
      (c : Code s (embed w r) a b) : Code s x a (.node u v b)

theorem code_source {s : Nat} {x : State} {a b : Tree} (h : Code s x a b) : Source s x := by
  cases h <;> assumption

theorem code_output {s : Nat} {x : State} {a b : Tree} (h : Code s x a b) : s≤1 ∧ (s=0 → a=.leaf) := by
  induction h with
  | base0 => simp
  | base1 => simp
  | grow x w u v a b r hx p c ih => exact ih

theorem code_weight {s : Nat} {x : State} {a b : Tree} (h : Code s x a b) :
    x.weight=s+a.mass+b.mass := by
  induction h with
  | base0 x hx p => have hp := reach_weight p; simpa [State.weight] using hp
  | base1 x a hx p => have hp := reach_weight p; simpa [State.weight] using hp
  | grow x w u v a b r hx p c ih =>
    have hp := reach_weight p
    rw [grow_weight,ih] at hp
    simp; omega

theorem code_exists {s : Nat} {x : State} (hx : Source s x) : ∃ a b, Code s x a b := by
  induction n : x.weight using Nat.strongRecOn generalizing x with
  | ind n ih =>
    obtain ⟨z,p,hz,ht⟩ := forward_endpoint hx.1
    rcases terminal_cases hz ht with ⟨hs,hz'⟩ | ⟨hs,a,hz'⟩ | ⟨w,u,v,r,hz',hc⟩
    · subst s; subst z; exact ⟨.leaf,.leaf,.base0 x hx p⟩
    · subst s; subst z; exact ⟨a,.leaf,.base1 x a hx p⟩
    · subst z
      have hp := reach_weight p
      rw [grow_weight,n] at hp
      obtain ⟨a,b,c⟩ := ih (embed w r).weight (by omega) hc rfl
      exact ⟨a,.node u v b,.grow x w u v a b r hx p c⟩

theorem empty_terminal : Terminal (State.mk .empty []) := .inl rfl

theorem single_terminal (a : Tree) : Terminal (State.mk (.I .empty 0) [a]) := .inr ⟨.empty,rfl⟩

theorem empty_valid : (State.mk .empty []).valid 0 := by simp [State.valid]

theorem single_valid (a : Tree) : (State.mk (.I .empty 0) [a]).valid 1 := by simp [State.valid]

theorem grow_ne_empty (w : Word) (u v : Tree) (r : List Tree) : Grow w u v r ≠ ⟨.empty,[]⟩ := by
  simp [Grow]

theorem grow_ne_single (w : Word) (u v a : Tree) (r : List Tree) : Grow w u v r ≠ ⟨.I .empty 0,[a]⟩ := by
  simp [Grow]

theorem grow_inj {w z : Word} {u v u' v' : Tree} {r r' : List Tree} (h : Grow w u v r=Grow z u' v' r') :
    w=z ∧ u=u' ∧ v=v' ∧ r=r' := by
  simp only [Grow,State.mk.injEq,Word.I.injEq,and_true,List.cons.injEq] at h
  exact ⟨h.1,h.2.2.1,h.2.1,h.2.2.2⟩

theorem embed_inj {w z : Word} {r f : List Tree} (h : embed w r=embed z f) : w=z ∧ r=f := by
  simp only [embed,State.mk.injEq] at h
  obtain ⟨h,hf⟩ := h
  subst z
  exact ⟨rfl,(List.append_inj hf rfl).2⟩

theorem code_unique {s : Nat} {x : State} {a b c d : Tree} (h : Code s x a b) (h' : Code s x c d) : a=c ∧ b=d := by
  induction h generalizing c d with
  | base0 x hx p =>
    cases h' with
    | base0 => exact ⟨rfl,rfl⟩
    | grow x w u v c d r hx' q hrec =>
      have he := forward_unique q p (grow_valid (code_source hrec)) empty_valid (grow_terminal w u v r) empty_terminal
      exact False.elim (grow_ne_empty w u v r he)
  | base1 x a hx p =>
    cases h' with
    | base1 x c hx' q =>
      have he := forward_unique p q (single_valid a) (single_valid c) (single_terminal a) (single_terminal c)
      have : a=c := by simpa using he
      exact ⟨this,rfl⟩
    | grow x w u v c d r hx' q hrec =>
      have he := forward_unique q p (grow_valid (code_source hrec)) (single_valid a) (grow_terminal w u v r) (single_terminal a)
      exact False.elim (grow_ne_single w u v a r he)
  | grow x w u v a b r hx p hrec ih =>
    cases h' with
    | base0 x hx' q =>
      have he := forward_unique p q (grow_valid (code_source hrec)) empty_valid (grow_terminal w u v r) empty_terminal
      exact False.elim (grow_ne_empty w u v r he)
    | base1 x c hx' q =>
      have he := forward_unique p q (grow_valid (code_source hrec)) (single_valid c) (grow_terminal w u v r) (single_terminal c)
      exact False.elim (grow_ne_single w u v c r he)
    | grow x z u' v' c d r' hx' q hrec' =>
      have he := forward_unique p q (grow_valid (code_source hrec)) (grow_valid (code_source hrec')) (grow_terminal w u v r) (grow_terminal z u' v' r')
      obtain ⟨he,h1,h2,h3⟩ := grow_inj he
      subst_vars
      obtain ⟨ha,hb⟩ := ih hrec'
      subst_vars; exact ⟨rfl,rfl⟩

theorem code_injective {s : Nat} {x y : State} {a b : Tree} (h : Code s x a b) (h' : Code s y a b) : x=y := by
  induction h generalizing y with
  | base0 x hx p =>
    cases h' with
    | base0 y hy q => exact reverse_unique p q hx hy
  | base1 x a hx p =>
    cases h' with
    | base1 y _ hy q => exact reverse_unique p q hx hy
  | grow x w u v a b r hx p hrec ih =>
    cases h' with
    | grow y z _ _ _ _ r' hy q hrec' =>
      obtain ⟨h1,h2⟩ := embed_inj (ih hrec')
      subst_vars
      exact reverse_unique p q hx hy

theorem code_surjective {s : Nat} (hs : s≤1) (a b : Tree) (ha : s=0 → a=.leaf) : ∃ x, Code s x a b := by
  induction b with
  | leaf =>
    by_cases h0 : s=0
    · subst s
      have he := ha rfl
      subst a
      obtain ⟨x,p,hx⟩ := reverse_endpoint empty_valid
      exact ⟨x,.base0 x hx p⟩
    · have h1 : s=1 := by omega
      subst s
      obtain ⟨x,p,hx⟩ := reverse_endpoint (single_valid a)
      exact ⟨x,.base1 x a hx p⟩
  | node u v b ihu ihv ihb =>
    obtain ⟨p,hp⟩ := ihb
    obtain ⟨r,he,hr⟩ := source_extract (code_source hp)
    rw [he] at hp
    obtain ⟨x,q,hx⟩ := reverse_endpoint (grow_valid (code_source hp))
    exact ⟨x,.grow x p.word u v a b r hx q hp⟩

/-- The count of greater entries retains multiplicity, even when the two values
    are equal (the 110 case). -/
theorem two_greater_iff (r : List Nat) (v : Nat) :
  2 ≤ r.countP (fun u => decide (v<u)) ↔
  ∃ (i j a b : Nat), i<j ∧ r[i]?=some a ∧ r[j]?=some b ∧ v<a ∧ v<b := by
  induction r with
  | nil => simp
  | cons x r ih =>
    rw [List.countP_cons]
    constructor
    · intro h
      by_cases hx : v<x
      · simp only [hx,decide_true,ite_true] at h
        have hp : 0 < r.countP (fun u => decide (v<u)) := by omega
        obtain ⟨b,hb,hv⟩ := List.countP_pos_iff.mp hp
        obtain ⟨j,hj⟩ := List.mem_iff_getElem?.mp hb
        exact ⟨0,j+1,x,b,by omega,rfl,by simpa using hj,hx,by simpa using hv⟩
      · simp only [hx,decide_false,Bool.false_eq_true,ite_false,Nat.add_zero] at h
        obtain ⟨i,j,a,b,hij,hi,hj,ha,hb⟩ := ih.mp h
        exact ⟨i+1,j+1,a,b,by omega,by simpa using hi,by simpa using hj,ha,hb⟩
    · rintro ⟨i,j,a,b,hij,hi,hj,ha,hb⟩
      cases i with
      | zero =>
        simp at hi
        subst a
        cases j with
        | zero => omega
        | succ j =>
          simp only [List.getElem?_cons_succ] at hj
          have hp : 0 < r.countP (fun u => decide (v<u)) := List.countP_pos_iff.mpr ⟨b,List.mem_of_getElem? hj,by simpa using hb⟩
          simp only [ha,decide_true,ite_true]; omega
      | succ i =>
        cases j with
        | zero => omega
        | succ j =>
          simp only [List.getElem?_cons_succ] at hi hj
          have hp := ih.mpr ⟨i,j,a,b,by omega,hi,hj,ha,hb⟩
          omega

def ReverseAvoid (r : List Nat) : Prop :=
  (∀ (i v : Nat), r[i]?=some v → v+i<r.length) ∧
  (∀ (i j k z y x : Nat), i<j → j<k → r[i]?=some z → r[j]?=some y → r[k]?=some x → z<y → z<x → False)

theorem good_iff_reverse_avoid (r : List Nat) : good r ↔ ReverseAvoid r := by
  induction r with
  | nil => simp [ReverseAvoid]
  | cons v r ih =>
    constructor
    · intro h
      simp only [good] at h
      obtain ⟨hg,hv,hcount⟩ := h
      obtain ⟨hb,ha⟩ := ih.mp hg
      constructor
      · intro i x hi
        cases i with
        | zero => simp at hi; subst x; simp; omega
        | succ i => simp only [List.getElem?_cons_succ] at hi; have := hb i x hi; simp; omega
      · intro i j k z y x hij hjk hi hj hk hz hy
        cases i with
        | zero =>
          simp at hi; subst z
          cases j with
          | zero => omega
          | succ j =>
            cases k with
            | zero => omega
            | succ k =>
              simp only [List.getElem?_cons_succ] at hj hk
              have htwo := (two_greater_iff r v).mpr ⟨j,k,y,x,by omega,hj,hk,hz,hy⟩
              omega
        | succ i =>
          cases j with
          | zero => omega
          | succ j =>
            cases k with
            | zero => omega
            | succ k =>
              simp only [List.getElem?_cons_succ] at hi hj hk
              exact ha i j k z y x (by omega) (by omega) hi hj hk hz hy
    · rintro ⟨hb,ha⟩
      simp only [good]
      constructor
      · apply ih.mpr
        constructor
        · intro i x hi
          have := hb (i+1) x (by simpa using hi)
          simp at this; omega
        · intro i j k z y x hij hjk hi hj hk hz hy
          exact ha (i+1) (j+1) (k+1) z y x (by omega) (by omega) (by simpa using hi) (by simpa using hj) (by simpa using hk) hz hy
      · constructor
        · have := hb 0 v rfl; simp at this; omega
        · by_cases hcount : r.countP (fun u => decide (v<u)) ≤ 1
          · exact hcount
          · exfalso
            have htwo : 2 ≤ r.countP (fun u => decide (v<u)) := by omega
            obtain ⟨i,j,a,b,hij,hi,hj,hva,hvb⟩ := (two_greater_iff r v).mp htwo
            exact ha 0 (i+1) (j+1) v a b (by omega) (by omega) rfl (by simpa using hi) (by simpa using hj) hva hvb

/-- The actual, chronological inversion-sequence condition. The last conjunct
    is exactly avoidance of all three triples 110,120,210, with 0-based indexing. -/
def Avoid1953A (r : List Nat) : Prop :=
  (∀ (i v : Nat), r[i]?=some v → v≤i) ∧
  (∀ (i j k a b c : Nat), i<j → j<k → r[i]?=some a → r[j]?=some b → r[k]?=some c → c<a → c<b → False)

theorem get_bound {α : Type} {r : List α} {i : Nat} {v : α} (h : r[i]?=some v) : i<r.length := by
  obtain ⟨hi,_⟩ := List.getElem?_eq_some_iff.mp h
  exact hi

theorem reverse_at {α : Type} {r : List α} {i : Nat} {v : α} (h : r[i]?=some v) : r.reverse[r.length-1-i]?=some v := by
  have hi := get_bound h
  rw [List.getElem?_reverse (by omega)]
  have he : r.length-1-(r.length-1-i)=i := by omega
  rwa [he]

theorem good_reverse_iff_avoid (r : List Nat) : good r.reverse ↔ Avoid1953A r := by
  rw [good_iff_reverse_avoid]
  constructor
  · rintro ⟨hb,ha⟩
    constructor
    · intro i v h
      have hi := get_bound h
      have hh := hb (r.length-1-i) v (reverse_at h)
      simp at hh; omega
    · intro i j k a b c hij hjk hi hj hk hc1 hc2
      have hlen := get_bound hk
      exact ha (r.length-1-k) (r.length-1-j) (r.length-1-i) c b a
        (by omega) (by omega) (reverse_at hk) (reverse_at hj) (reverse_at hi) hc2 hc1
  · rintro ⟨hb,ha⟩
    constructor
    · intro i v hi
      have hlen := get_bound hi
      simp only [List.length_reverse] at hlen
      simp only [List.length_reverse]
      have hh := reverse_at hi
      simp only [List.reverse_reverse,List.length_reverse] at hh
      have := hb _ _ hh
      omega
    · intro i j k c b a hij hjk hi hj hk hc1 hc2
      have hlen := get_bound hk
      simp only [List.length_reverse] at hlen
      have h'i := reverse_at hi
      have h'j := reverse_at hj
      have h'k := reverse_at hk
      simp only [List.reverse_reverse,List.length_reverse] at h'i h'j h'k
      exact ha (r.length-1-k) (r.length-1-j) (r.length-1-i) a b c
        (by omega) (by omega) h'k h'j h'i hc2 hc1

theorem top_le_iff_all (r : List Nat) (v : Nat) : top r≤v ↔ ∀ a, a∈r → a≤v := by
  induction r with
  | nil => simp
  | cons a r ih =>
    simp only [top_cons,Nat.max_le,List.mem_cons,ih]
    constructor
    · rintro ⟨h1,h2⟩ b (he|hm)
      · simpa [he] using h1
      · exact h2 b hm
    · intro h
      exact ⟨h a (.inl rfl),fun b hb => h b (.inr hb)⟩

theorem top_reverse (r : List Nat) : top r.reverse=top r := by
  apply Nat.le_antisymm
  · apply (top_le_iff_all _ _).mpr
    intro a ha
    exact (top_le_iff_all _ _).mp (Nat.le_refl _) a (by simpa using ha)
  · apply (top_le_iff_all _ _).mpr
    intro a ha
    exact (top_le_iff_all _ _).mp (Nat.le_refl _) a (by simpa using ha)

theorem forestMass_reverse (f : List Tree) : forestMass f.reverse=forestMass f := by
  induction f with
  | nil => simp
  | cons a f ih => simp [List.reverse_cons,ih,Nat.add_comm]

/-- Exact literal input: headroom is length minus max, with s=1 the forest
    has one fewer tree and the inversion sequence must be nonempty. -/
def LiteralInput (s : Nat) (r : List Nat) (f : List Tree) : Prop :=
  s≤1 ∧ s≤r.length ∧ Avoid1953A r ∧ f.length=r.length-top r-s

def LiteralCode (s : Nat) (r : List Nat) (f : List Tree) (a b : Tree) : Prop :=
  ∃ w : Word, w.legal ∧ w.raw=r.reverse ∧ Code s (embed w f.reverse) a b

theorem literal_input {s : Nat} {r : List Nat} {f : List Tree} {a b : Tree} (h : LiteralCode s r f a b) : LiteralInput s r f := by
  obtain ⟨w,hw,he,hc⟩ := h
  obtain ⟨hg,ht,hsec⟩ := raw_labels hw
  rw [he] at hg ht
  rw [top_reverse] at ht
  have hl := raw_length w
  rw [he,List.length_reverse] at hl
  have hv := (code_source hc).1
  have hh := State.s_le_h hv
  simp [State.valid,embed] at hv hh
  obtain ⟨hs,_,hsl,hf⟩ := hv
  have hb := Word.bounds hw
  exact ⟨hs,by omega,(good_reverse_iff_avoid r).mp hg,by omega⟩

theorem literal_weight {s : Nat} {r : List Nat} {f : List Tree} {a b : Tree} (h : LiteralCode s r f a b) :
    r.length+forestMass f=s+a.mass+b.mass := by
  obtain ⟨w,hw,he,hc⟩ := h
  have hl := raw_length w
  rw [he,List.length_reverse] at hl
  have hh := code_weight hc
  simpa [embed_weight,forestMass_reverse,←hl] using hh

theorem literal_total {s : Nat} {r : List Nat} {f : List Tree} (h : LiteralInput s r f) :
    ∃ a b, LiteralCode s r f a b := by
  obtain ⟨hs,hl,hgood,hf⟩ := h
  obtain ⟨w,hw,he⟩ := raw_surj ((good_reverse_iff_avoid r).mpr hgood)
  have hlen := raw_length w
  rw [he,List.length_reverse] at hlen
  obtain ⟨_,ht,_⟩ := raw_labels hw
  rw [he,top_reverse] at ht
  have hb := Word.bounds hw
  have hsrc : Source s (embed w f.reverse) := embed_source hs hw (by omega) (by simp; omega)
  obtain ⟨a,b,hc⟩ := code_exists hsrc
  exact ⟨a,b,w,hw,he,hc⟩

theorem literal_unique {s : Nat} {r : List Nat} {f : List Tree} {a b c d : Tree}
    (h : LiteralCode s r f a b) (h' : LiteralCode s r f c d) : a=c ∧ b=d := by
  obtain ⟨w,hw,he,hc⟩ := h
  obtain ⟨z,hz,he',hc'⟩ := h'
  have hz' := raw_inj hw hz (he.trans he'.symm)
  subst z
  exact code_unique hc hc'

theorem literal_surjective {s : Nat} (hs : s≤1) (a b : Tree) (ha : s=0 → a=.leaf) : ∃ r f, LiteralCode s r f a b := by
  obtain ⟨x,hx⟩ := code_surjective hs a b ha
  have hw := (code_source hx).1.2.1
  obtain ⟨f,he,_⟩ := source_extract (code_source hx)
  rw [he] at hx
  exact ⟨x.word.raw.reverse,f.reverse,x.word,hw,by simp,by simpa using hx⟩

theorem literal_injective {s : Nat} {r t : List Nat} {f g : List Tree} {a b : Tree}
    (h : LiteralCode s r f a b) (h' : LiteralCode s t g a b) : r=t ∧ f=g := by
  obtain ⟨w,hw,he,hc⟩ := h
  obtain ⟨z,hz,he',hc'⟩ := h'
  obtain ⟨h1,h2⟩ := embed_inj (code_injective hc hc')
  subst z
  exact ⟨List.reverse_inj.mp (he.symm.trans he'),List.reverse_inj.mp h2⟩

theorem literal_output {s : Nat} {r : List Nat} {f : List Tree} {a b : Tree} (h : LiteralCode s r f a b) : s≤1 ∧ (s=0 → a=.leaf) := by
  obtain ⟨w,hw,he,hc⟩ := h
  exact code_output hc

/-- MAIN THEOREM (shifted original request): a weight-preserving bijective
    relation between actual nonempty avoiding inversion sequences decorated
    by n-1-max(e) ordered ternary trees, and all ordered pairs of full ternary
    trees. The target's total mass is the input's total weight minus one. -/
theorem shifted_bijection :
    (∀ r f, (0<r.length ∧ Avoid1953A r ∧ f.length=r.length-top r-1) →
      ∃ a b, LiteralCode 1 r f a b ∧ r.length+forestMass f=1+a.mass+b.mass ∧
        ∀ c d, LiteralCode 1 r f c d → a=c ∧ b=d) ∧
    (∀ a b, ∃ r f, LiteralCode 1 r f a b ∧
      (0<r.length ∧ Avoid1953A r ∧ f.length=r.length-top r-1) ∧
      r.length+forestMass f=1+a.mass+b.mass ∧
      ∀ t g, LiteralCode 1 t g a b → r=t ∧ f=g) := by
  constructor
  · intro r f h
    have hi : LiteralInput 1 r f := ⟨by omega,by omega,h.2.1,h.2.2⟩
    obtain ⟨a,b,hc⟩ := literal_total hi
    exact ⟨a,b,hc,literal_weight hc,fun c d h' => literal_unique hc h'⟩
  · intro a b
    obtain ⟨r,f,hc⟩ := literal_surjective (s:=1) (by omega) a b (by omega)
    obtain ⟨hs,hl,hg,hf⟩ := literal_input hc
    exact ⟨r,f,hc,⟨by omega,hg,hf⟩,literal_weight hc,fun t g h' => literal_injective hc h'⟩

/-- MAIN THEOREM (unshifted companion): arbitrary avoiding inversion sequences
    (including the empty sequence) decorated by n-max(e) trees correspond to
    single full ternary trees of the same total mass. -/
theorem unshifted_bijection :
    (∀ r f, (Avoid1953A r ∧ f.length=r.length-top r) →
      ∃ b, LiteralCode 0 r f .leaf b ∧ r.length+forestMass f=b.mass ∧
        ∀ d, LiteralCode 0 r f .leaf d → b=d) ∧
    (∀ b, ∃ r f, LiteralCode 0 r f .leaf b ∧
      (Avoid1953A r ∧ f.length=r.length-top r) ∧ r.length+forestMass f=b.mass ∧
      ∀ t g, LiteralCode 0 t g .leaf b → r=t ∧ f=g) := by
  constructor
  · intro r f h
    have hi : LiteralInput 0 r f := ⟨by omega,by omega,h.1,by simpa using h.2⟩
    obtain ⟨a,b,hc⟩ := literal_total hi
    have ha := (literal_output hc).2 rfl
    subst a
    exact ⟨b,hc,by simpa using literal_weight hc,fun d h' => (literal_unique hc h').2⟩
  · intro b
    obtain ⟨r,f,hc⟩ := literal_surjective (s:=0) (by omega) .leaf b (by simp)
    obtain ⟨hs,hl,hg,hf⟩ := literal_input hc
    exact ⟨r,f,hc,⟨hg,by simpa using hf⟩,by simpa using literal_weight hc,fun t g h' => literal_injective hc h'⟩

/-- Executable forward and backward cancellation steps (s is unnecessary once
    validity is known). -/
def nextStep (x : State) : Option State :=
  match x.word,x.forest with
  | .II w j,a::b::c::r => some ⟨w,List.replicate (w.d-(j+1)) .leaf ++ Tree.node c b a :: r⟩
  | .I w (j+1),a::b::c::r => some ⟨w,List.replicate (w.h-(j+1)+w.d) .leaf ++ Tree.node c b a :: r⟩
  | _,_ => none

def firstNode : List Tree → Option (Nat × Tree × Tree × Tree × List Tree)
  | [] => none
  | .node a b c :: r => some (0,a,b,c,r)
  | .leaf :: r => (firstNode r).map (fun (n,a,b,c,r) => (n+1,a,b,c,r))

theorem firstNode_spec {l : List Tree} {p : Nat} {a b c : Tree} {r : List Tree} :
  firstNode l=some (p,a,b,c,r) ↔ l=List.replicate p .leaf ++ Tree.node a b c :: r := by
  induction l generalizing p with
  | nil => cases p <;> simp [firstNode,List.replicate_succ]
  | cons t ts ih =>
    cases t with
    | leaf =>
      cases p with
      | zero => simp [firstNode]
      | succ p =>
        simp only [List.replicate_succ,List.cons_append,List.cons.injEq,true_and]
        rw [← ih]
        cases hnode : firstNode ts with
        | none => simp [firstNode,hnode]
        | some q =>
          obtain ⟨n,u,v,w,f⟩ := q
          simp [firstNode,hnode]
    | node u v w =>
      cases p with
      | zero => simp [firstNode,and_assoc]
      | succ p => simp [firstNode,List.replicate_succ]

def prevStep (x : State) : Option State :=
  match firstNode x.forest with
  | none => none
  | some (p,a,b,c,r) =>
    if p < x.word.d then some ⟨.II x.word (x.word.d-p-1),c::b::a::r⟩
    else if p < x.word.h+x.word.d then some ⟨.I x.word (x.word.h+x.word.d-p),c::b::a::r⟩
    else none

theorem next_sound {s : Nat} {x y : State} (hx : x.valid s) (h : nextStep x=some y) : Step s x y := by
  obtain ⟨w,f⟩ := x
  cases w with
  | empty => simp [nextStep] at h
  | I w j =>
    cases j with
    | zero => simp [nextStep] at h
    | succ j =>
      cases f with
      | nil => simp [nextStep] at h
      | cons a f => cases f with
        | nil => simp [nextStep] at h
        | cons b f => cases f with
          | nil => simp [nextStep] at h
          | cons c r =>
            simp [nextStep] at h
            subst y
            exact Step.i w (j+1) a b c r (by omega) hx
  | II w j =>
    cases f with
    | nil => simp [nextStep] at h
    | cons a f => cases f with
      | nil => simp [nextStep] at h
      | cons b f => cases f with
        | nil => simp [nextStep] at h
        | cons c r =>
          simp [nextStep] at h
          subst y
          exact Step.ii w j a b c r hx

theorem next_complete {s : Nat} {x y : State} (h : Step s x y) : nextStep x=some y := by
  cases h with
  | ii => rfl
  | i w j a b c r hj hx => cases j <;> simp_all [nextStep]

theorem prev_complete {s : Nat} {x y : State} (h : Step s x y) : prevStep y=some x := by
  cases h with
  | ii w j a b c r hx =>
    have hj := hx.2.1.2
    have hp : w.d-(j+1)<w.d := by omega
    have he : w.d-(w.d-(j+1))-1=j := by omega
    unfold prevStep
    rw [show firstNode (List.replicate (w.d-(j+1)) .leaf ++ Tree.node c b a :: r)=some (w.d-(j+1),c,b,a,r) from firstNode_spec.mpr rfl]
    simp [hp,he]
  | i w j a b c r hj hx =>
    have hj' := hx.2.1.2
    have hp : ¬w.h-j+w.d<w.d := by omega
    have hp' : w.h-j+w.d<w.h+w.d := by omega
    have he : w.h+w.d-(w.h-j+w.d)=j := by omega
    unfold prevStep
    rw [show firstNode (List.replicate (w.h-j+w.d) .leaf ++ Tree.node c b a :: r)=some (w.h-j+w.d,c,b,a,r) from firstNode_spec.mpr rfl]
    simp [hp,hp',he]

theorem prev_sound {s : Nat} {x y : State} (hx : x.valid s) (h : prevStep x=some y) : Step s y x := by
  classical
  by_cases hp : ∃ z, Step s z x
  · obtain ⟨z,hz⟩ := hp
    have he := prev_complete hz
    rw [h] at he
    cases he
    exact hz
  · have hs : Source s x := (source_iff_no_predecessor hx).mpr (fun z hz => hp ⟨z,hz⟩)
    obtain ⟨f,hf⟩ := hs.2
    unfold prevStep at h
    cases hnode : firstNode x.forest with
    | none => simp [hnode] at h
    | some q =>
      obtain ⟨p,a,b,c,r⟩ := q
      rw [hnode] at h
      have he := firstNode_spec.mp hnode
      have hh : x.forest=List.replicate (x.word.h+x.word.d) .leaf ++ f := by
        have e := congrArg State.forest hf; exact e
      by_cases hp' : p<x.word.h+x.word.d
      · exact False.elim (node_not_padded hp' (he.symm.trans hh))
      · have hd : ¬p<x.word.d := by omega
        simp [hd,hp'] at h

def normalize : Nat → State → State
  | 0,x => x
  | n+1,x => match nextStep x with
    | none => x
    | some y => normalize n y

def denormalize : Nat → State → State
  | 0,x => x
  | n+1,x => match prevStep x with
    | none => x
    | some y => denormalize n y

theorem normalize_spec {s : Nat} {x : State} (hx : x.valid s) (n : Nat) (hn : x.rank≤n) :
  Reach s x (normalize n x) ∧ (normalize n x).valid s ∧ Terminal (normalize n x) := by
  induction n generalizing x with
  | zero =>
    have hword : x.word=.empty := Word.len_eq_zero.mp (by simpa [State.rank] using hn)
    exact ⟨.refl x,hx,.inl hword⟩
  | succ n ih =>
    cases h : nextStep x with
    | none =>
      have ht := (terminal_iff_no_successor hx).mpr (fun y hy => by
        have he := next_complete hy
        rw [h] at he
        contradiction)
      simpa [normalize,h] using (show Reach s x x ∧ x.valid s ∧ Terminal x from ⟨.refl x,hx,ht⟩)
    | some y =>
      have hy := next_sound hx h
      have hr := step_rank hy
      obtain ⟨p,hv,ht⟩ := ih (step_valid_right hy) (by omega)
      simpa [normalize,h] using (show Reach s x (normalize n y) ∧ (normalize n y).valid s ∧ Terminal (normalize n y) from ⟨.cons hy p,hv,ht⟩)

theorem denormalize_spec {s : Nat} {x : State} (hx : x.valid s) (n : Nat) (hn : x.weight-x.rank≤n) :
  Reach s (denormalize n x) x ∧ Source s (denormalize n x) := by
  induction n generalizing x with
  | zero =>
    have hs : Source s x := (source_iff_no_predecessor hx).mpr (fun y h => by
      have hr := step_rank h
      have hw := step_weight h
      have hle : y.rank≤y.weight := by simp [State.rank,State.weight]
      omega)
    exact ⟨.refl x,hs⟩
  | succ n ih =>
    cases h : prevStep x with
    | none =>
      have hs := (source_iff_no_predecessor hx).mpr (fun y hy => by
        have he := prev_complete hy
        rw [h] at he
        contradiction)
      simpa [denormalize,h] using (show Reach s x x ∧ Source s x from ⟨.refl x,hs⟩)
    | some y =>
      have hy := prev_sound hx h
      have hr := step_rank hy
      have hw := step_weight hy
      obtain ⟨p,hs⟩ := ih (step_valid_left hy) (by omega)
      simpa [denormalize,h] using (show Reach s (denormalize n y) x ∧ Source s (denormalize n y) from ⟨p.snoc hy,hs⟩)

inductive TerminalView where
  | base0
  | base1 (a : Tree)
  | grow (w : Word) (u v : Tree) (r : List Tree)
  deriving Repr

def terminalView (x : State) : Option TerminalView :=
  match x.word,x.forest with
  | .empty,[] => some .base0
  | .I .empty 0,[a] => some (.base1 a)
  | .I w 0,v::u::r => some (.grow w u v r)
  | _,_ => none

@[simp] theorem view_grow (w : Word) (u v : Tree) (r : List Tree) : terminalView (Grow w u v r)=some (.grow w u v r) := by cases w <;> rfl

def encodeAux : Nat → Nat → State → Option (Tree × Tree)
  | n,s,x =>
    match terminalView (normalize x.rank x) with
    | some .base0 => if s=0 then some (.leaf,.leaf) else none
    | some (.base1 a) => if s=1 then some (a,.leaf) else none
    | some (.grow w u v r) =>
      match n with
      | 0 => none
      | n+1 => (encodeAux n s (embed w r)).map (fun (a,b) => (a,.node u v b))
    | none => none
termination_by n _ _ => n

theorem encodeAux_spec {s : Nat} {x : State} {a b : Tree} (h : Code s x a b) (n : Nat) (hn : x.weight≤n) :
  encodeAux n s x=some (a,b) := by
  induction h generalizing n with
  | base0 x hx p =>
    obtain ⟨q,hv,ht⟩ := normalize_spec hx.1 x.rank (by omega)
    have he := forward_unique q p hv empty_valid ht empty_terminal
    rw [encodeAux,he]
    rfl
  | base1 x a hx p =>
    obtain ⟨q,hv,ht⟩ := normalize_spec hx.1 x.rank (by omega)
    have he := forward_unique q p hv (single_valid a) ht (single_terminal a)
    rw [encodeAux,he]
    rfl
  | grow x w u v a b r hx p hrec ih =>
    obtain ⟨q,hv,ht⟩ := normalize_spec hx.1 x.rank (by omega)
    have he := forward_unique q p hv (grow_valid (code_source hrec)) ht (grow_terminal w u v r)
    have hp := reach_weight p
    rw [grow_weight] at hp
    cases n with
    | zero => omega
    | succ n =>
      rw [encodeAux,he,view_grow]
      simp [ih n (by omega)]

def decodeState (s : Nat) (a : Tree) : Tree → State
  | .leaf =>
    let x := if s=0 then (State.mk .empty []) else (State.mk (.I .empty 0) [a])
    denormalize (x.weight-x.rank) x
  | .node u v b =>
    let p := decodeState s a b
    let r := p.forest.drop (p.word.h+p.word.d)
    let x := Grow p.word u v r
    denormalize (x.weight-x.rank) x

@[simp] theorem embed_drop (w : Word) (r : List Tree) : (embed w r).forest.drop (w.h+w.d)=r := by
  simp [embed]

theorem decodeState_spec {s : Nat} {x : State} {a b : Tree} (h : Code s x a b) : decodeState s a b=x := by
  induction h with
  | base0 x hx p =>
    let z := State.mk .empty []
    obtain ⟨q,hq⟩ := denormalize_spec (x:=z) empty_valid (z.weight-z.rank) (Nat.le_refl _)
    have he := reverse_unique q p hq hx
    exact he
  | base1 x a hx p =>
    let z := State.mk (.I .empty 0) [a]
    obtain ⟨q,hq⟩ := denormalize_spec (x:=z) (single_valid a) (z.weight-z.rank) (Nat.le_refl _)
    have he := reverse_unique q p hq hx
    exact he
  | grow x w u v a b r hx p hrec ih =>
    let z := Grow w u v r
    obtain ⟨q,hq⟩ := denormalize_spec (x:=z) (grow_valid (code_source hrec)) (z.weight-z.rank) (Nat.le_refl _)
    have he := reverse_unique q p hq hx
    simp only [decodeState,ih,embed_word,embed_drop]
    exact he

def parseRaw : List Nat → Word
  | [] => .empty
  | v::r =>
    let w := parseRaw r
    if w.len-w.h≤v then .I w (w.len-v)
    else .II w (w.len-w.h-v-1)

theorem parseRaw_inverse {w : Word} (hw : w.legal) : parseRaw w.raw=w := by
  induction w with
  | empty => rfl
  | I w i ih =>
    rw [legal_I] at hw
    have hb := Word.bounds hw.1
    have hh : w.len-w.h≤w.len-i := by omega
    have hi : w.len-(w.len-i)=i := by omega
    simp [parseRaw,ih hw.1,hh,hi]
  | II w j ih =>
    rw [legal_II] at hw
    have hb := Word.bounds hw.1
    have hh : ¬w.len-w.h≤w.len-w.h-(j+1) := by omega
    have hj : w.len-w.h-(w.len-w.h-(j+1))-1=j := by omega
    simp [parseRaw,ih hw.1,hh,hj]

def encodeLiteral (s : Nat) (r : List Nat) (f : List Tree) : Option (Tree × Tree) :=
  encodeAux (r.length+forestMass f) s (embed (parseRaw r.reverse) f.reverse)

def decodeLiteral (s : Nat) (a b : Tree) : List Nat × List Tree :=
  let x := decodeState s a b
  (x.word.raw.reverse,(x.forest.drop (x.word.h+x.word.d)).reverse)

theorem encodeLiteral_spec {s : Nat} {r : List Nat} {f : List Tree} {a b : Tree} (h : LiteralCode s r f a b) :
    encodeLiteral s r f=some (a,b) := by
  obtain ⟨w,hw,he,hc⟩ := h
  have hl := raw_length w
  rw [he,List.length_reverse] at hl
  unfold encodeLiteral
  rw [←he,parseRaw_inverse hw]
  exact encodeAux_spec hc _ (by simp [embed_weight,forestMass_reverse,←hl])

theorem decodeLiteral_spec {s : Nat} {r : List Nat} {f : List Tree} {a b : Tree} (h : LiteralCode s r f a b) :
    decodeLiteral s a b=(r,f) := by
  obtain ⟨w,hw,he,hc⟩ := h
  simp [decodeLiteral,decodeState_spec hc,he]

/-- The actual executable functions are mutually inverse on their exact
    domains. This strengthens the relational all-size bijection above. -/
theorem executable_forward {s : Nat} {r : List Nat} {f : List Tree} (h : LiteralInput s r f) :
    ∃ a b, encodeLiteral s r f=some (a,b) ∧ decodeLiteral s a b=(r,f) ∧
      (s=0 → a=.leaf) ∧ r.length+forestMass f=s+a.mass+b.mass := by
  obtain ⟨a,b,hc⟩ := literal_total h
  exact ⟨a,b,encodeLiteral_spec hc,decodeLiteral_spec hc,(literal_output hc).2,literal_weight hc⟩

theorem executable_backward {s : Nat} (hs : s≤1) (a b : Tree) (ha : s=0 → a=.leaf) :
    let (r,f) := decodeLiteral s a b
    LiteralInput s r f ∧ encodeLiteral s r f=some (a,b) ∧ r.length+forestMass f=s+a.mass+b.mass := by
  obtain ⟨r,f,hc⟩ := literal_surjective hs a b ha
  rw [decodeLiteral_spec hc]
  exact ⟨literal_input hc,encodeLiteral_spec hc,literal_weight hc⟩

#print axioms TernaryForest109.executable_forward
#print axioms TernaryForest109.executable_backward
#print axioms TernaryForest109.raw_labels
#print axioms TernaryForest109.raw_surj
#print axioms TernaryForest109.raw_inj
#print axioms TernaryForest109.step_functional
#print axioms TernaryForest109.step_cofunctional
#print axioms TernaryForest109.source_iff_no_predecessor
#print axioms TernaryForest109.terminal_iff_no_successor
#print axioms TernaryForest109.forward_endpoint
#print axioms TernaryForest109.reverse_endpoint
#print axioms TernaryForest109.code_weight
#print axioms TernaryForest109.good_reverse_iff_avoid
#print axioms TernaryForest109.literal_input
#print axioms TernaryForest109.shifted_bijection
#print axioms TernaryForest109.unshifted_bijection

end TernaryForest109
