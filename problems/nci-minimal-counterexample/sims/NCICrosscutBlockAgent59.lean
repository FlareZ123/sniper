import Std

namespace NCICrosscutBlock
abbrev State (α : Type) := α → Prop
def emp : State α := fun _ => False
def cup (A B : State α) : State α := fun x => A x ∨ B x
def inter (A B : State α) : State α := fun x => A x ∧ B x
def diff (A B : State α) : State α := fun x => A x ∧ ¬ B x
def sub (A B : State α) : Prop := ∀ x, A x → B x
def disj (A B : State α) : Prop := ∀ x, A x → B x → False
def pull (f : β → α) (A : State α) : State β := fun x => A (f x)
theorem ext {A B : State α} (h : ∀ x, A x ↔ B x) : A = B := funext (fun x => propext (h x))

inductive Tree (G : State α → Prop) : State α → Prop
| empty : Tree G emp
| leaf {A} : G A → Tree G A
| add {A B} : Tree G A → Tree G B → disj A B → Tree G (cup A B)
| remove {A B} : Tree G A → Tree G B → sub B A → Tree G (diff A B)

inductive Step (G : State α → Prop) : State α → State α → Prop
| add {S A} : G A → disj S A → Step G S (cup S A)
| remove {S A} : G A → sub A S → Step G S (diff S A)

inductive Walk (G : State α → Prop) : State α → State α → Prop
| refl (A) : Walk G A A
| snoc {A B C} : Walk G A B → Step G B C → Walk G A C

-- Pullback along any row map preserves all guards. In the crosscut application
-- a nonzero lattice row goes to its atom set (the greatest row to the sentinel).
theorem tree_pull {G : State α → Prop} {H : State β → Prop} (f : β → α)
    {A : State α} (w : Tree G A) (gen : ∀ D, G D → H (pull f D)) : Tree H (pull f A) := by
  induction w with
  | empty => exact .empty
  | leaf h => exact .leaf (gen _ h)
  | add wa wb hd ia ib => exact .add ia ib (fun x => hd (f x))
  | remove wa wb hs ia ib => exact .remove ia ib (fun x => hs (f x))
theorem walk_pull {G : State α → Prop} {H : State β → Prop} (f : β → α)
    {A B : State α} (w : Walk G A B) (gen : ∀ D, G D → H (pull f D)) :
    Walk H (pull f A) (pull f B) := by
  induction w with
  | refl => exact .refl _
  | snoc _ s ih => cases s with
    | add h hd => exact .snoc ih (.add (gen _ h) (fun x => hd (f x)))
    | remove h hs => exact .snoc ih (.remove (gen _ h) (fun x => hs (f x)))

theorem walk_trans {G : State α → Prop} {A B C : State α}
    (w : Walk G A B) (v : Walk G B C) : Walk G A C := by
  induction v with
  | refl => exact w
  | snoc _ s ih => exact .snoc ih s

theorem step_reverse {G : State α → Prop} {A B : State α} (s : Step G A B) : Step G B A := by
  cases s with
  | @add D h hd =>
    have he : diff (cup A D) D = A := by
      apply ext; intro x; simp only [diff,cup]; have hh := hd x; grind
    have hs : sub D (cup A D) := fun _ h => Or.inr h
    have z := Step.remove h hs; rwa [he] at z
  | @remove D h hs =>
    have he : cup (diff A D) D = A := by
      apply ext; intro x; simp only [diff,cup]; have hh := hs x; grind
    have hd : disj (diff A D) D := fun _ h1 h2 => h1.2 h2
    have z := Step.add h hd; rwa [he] at z

theorem walk_reverse {G : State α → Prop} {A B : State α} (w : Walk G A B) : Walk G B A := by
  induction w with
  | refl => exact .refl _
  | snoc _ s ih => exact walk_trans (.snoc (.refl _) (step_reverse s)) ih

-- Arbitrary fixed background disjoint from each generator used by a walk.
theorem walk_frame {G H : State α → Prop} {A B : State α} (w : Walk G A B)
    (F : State α) (gen : ∀ D, G D → H D ∧ disj F D) : Walk H (cup F A) (cup F B) := by
  induction w with
  | refl => exact .refl _
  | @snoc S T _ s ih => cases s with
    | @add D h hd =>
      obtain ⟨hg,hf⟩ := gen D h
      have hd' : disj (cup F S) D := by
        intro x h1 h2; exact h1.elim (fun h => hf x h h2) (fun h => hd x h h2)
      have he : cup F (cup S D) = cup (cup F S) D := by
        apply ext; intro x; simp only [cup]; grind
      rw [he]; exact .snoc ih (.add hg hd')
    | @remove D h hs =>
      obtain ⟨hg,hf⟩ := gen D h
      have hs' : sub D (cup F S) := fun x h => Or.inr (hs x h)
      have he : cup F (diff S D) = diff (cup F S) D := by
        apply ext; intro x; simp only [cup,diff]; have hh := hf x; grind
      rw [he]; exact .snoc ih (.remove hg hs')

def Within (G : State α → Prop) (R : State α) (D : State α) : Prop := G D ∧ sub D R

-- Local clearing and filling of a whole column with a fixed positive background T.
-- In the block theorem, R is a pure B-column and D is its A-empty portion.
theorem splice_add {G : State α → Prop} {T S D R : State α}
    (hD : D = diff R T) (hg : G R) (hS : disj S T) (hd : disj S D)
    (w : Walk (Within G R) emp (inter T R)) :
    Walk G (cup T S) (cup T (cup S D)) := by
  let F := diff (cup T S) R
  have hf : disj F R := fun _ h1 h2 => h1.2 h2
  have hsR : disj S R := by
    intro x h1 h2; by_cases ht : T x
    · exact hS x h1 ht
    · exact hd x h1 (by rw [hD]; exact ⟨h2,ht⟩)
  have he1 : cup F (inter T R) = cup T S := by
    apply ext; intro x; simp only [F,cup,diff,inter]; have hh := hsR x; grind
  have he0 : cup F emp = F := by apply ext; intro x; simp [cup,emp]
  have ww := walk_frame (walk_reverse w) F (H := G) (fun _ h =>
    ⟨h.1,fun x h1 h2 => hf x h1 (h.2 x h2)⟩)
  rw [he1,he0] at ww
  have he2 : cup F R = cup T (cup S D) := by
    rw [hD]; apply ext; intro x; simp only [F,cup,diff]; grind
  rw [← he2]; exact .snoc ww (.add hg hf)

-- All stages of an arbitrary auxiliary walk can be spliced into the background.
-- No rectangularity or independence assumption on the actual rows is needed.
theorem splice_walk {G H : State α → Prop} {T S : State α}
    (w : Walk H emp S)
    (gen : ∀ D, H D → ∃ R, G R ∧ D = diff R T ∧
      Walk (Within G R) emp (inter T R)) : Walk G T (cup T S) := by
  have inv : ∀ {A : State α}, Walk H emp A → disj A T := by
    intro A z
    induction z with
    | refl => intro x h; exact False.elim h
    | @snoc B C _ s ih => cases s with
      | @add D h hd =>
        obtain ⟨R,_,he,_⟩ := gen D h
        intro x h1 h2; rcases h1 with h1|h1
        · exact ih x h1 h2
        · rw [he] at h1; exact h1.2 h2
      | remove _ _ => exact fun x h1 h2 => ih x h1.1 h2
  induction w with
  | refl =>
    have he : cup T emp = T := by apply ext; intro x; simp [cup,emp]
    rw [he]; exact .refl _
  | @snoc A B old s ih =>
    have hi := inv old
    cases s with
    | @add D h hd =>
      obtain ⟨R,hg,he,ww⟩ := gen D h
      exact walk_trans ih (splice_add he hg hi hd ww)
    | @remove D h hs =>
      obtain ⟨R,hg,he,ww⟩ := gen D h
      have hh : disj (diff A D) T := fun x h1 h2 => hi x h1.1 h2
      have hd : disj (diff A D) D := fun x h1 h2 => h1.2 h2
      have he' : cup (diff A D) D = A := by
        apply ext; intro x; simp only [cup,diff]; have hz := hs x; grind
      have sp := splice_add he hg hh hd ww
      rw [he'] at sp; exact walk_trans ih (walk_reverse sp)

end NCICrosscutBlock
#print axioms NCICrosscutBlock.tree_pull
#print axioms NCICrosscutBlock.walk_pull
#print axioms NCICrosscutBlock.splice_add
#print axioms NCICrosscutBlock.splice_walk
