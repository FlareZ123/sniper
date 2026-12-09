import Std

namespace NCIProduct

abbrev State (α : Type) := α → Prop
def emp : State α := fun _ => False
def full : State α := fun _ => True
def cup (A B : State α) : State α := fun x => A x ∨ B x
def diff (A B : State α) : State α := fun x => A x ∧ ¬ B x
def sub (A B : State α) : Prop := ∀ x, A x → B x
def disj (A B : State α) : Prop := ∀ x, A x → B x → False
def rect (A : State α) (B : State β) : State (α × β) := fun x => A x.1 ∧ B x.2

theorem state_ext {A B : State α} (h : ∀ x, A x ↔ B x) : A = B := funext (fun x => propext (h x))

-- Reachability by arbitrary guarded binary trees.
inductive Tree (G : State α → Prop) : State α → Prop
| empty : Tree G emp
| leaf {A} : G A → Tree G A
| add {A B} : Tree G A → Tree G B → disj A B → Tree G (cup A B)
| remove {A B} : Tree G A → Tree G B → sub B A → Tree G (diff A B)

-- Reachability by literal left-linear signed words, with arbitrary initial state.
inductive Step (G : State α → Prop) : State α → State α → Prop
| add {S A} : G A → disj S A → Step G S (cup S A)
| remove {S A} : G A → sub A S → Step G S (diff S A)

inductive Walk (G : State α → Prop) : State α → State α → Prop
| refl (A) : Walk G A A
| snoc {A B C} : Walk G A B → Step G B C → Walk G A C

def ProdGen (G : State α → Prop) (H : State β → Prop) (S : State (α × β)) : Prop :=
  (∃ A, G A ∧ S = rect A full) ∨ (∃ B, H B ∧ S = rect full B) ∨
  (∃ A B, G A ∧ H B ∧ S = rect A B)

-- Basic laws for multiplication by a fixed state.
theorem rect_emp_l (B : State β) : rect (emp : State α) B = emp := by
  apply state_ext; intro x; simp [rect, emp]
theorem rect_emp_r (A : State α) : rect A (emp : State β) = emp := by
  apply state_ext; intro x; simp [rect, emp]
theorem rect_cup_l (A C : State α) (B : State β) : rect (cup A C) B = cup (rect A B) (rect C B) := by
  apply state_ext; intro x; simp only [rect, cup]; grind
theorem rect_cup_r (A : State α) (B D : State β) : rect A (cup B D) = cup (rect A B) (rect A D) := by
  apply state_ext; intro x; simp only [rect, cup]; grind
theorem rect_diff_l (A C : State α) (B : State β) : rect (diff A C) B = diff (rect A B) (rect C B) := by
  apply state_ext; intro x; simp only [rect, diff]; grind
theorem rect_diff_r (A : State α) (B D : State β) : rect A (diff B D) = diff (rect A B) (rect A D) := by
  apply state_ext; intro x; simp only [rect, diff]; grind
theorem rect_disj_l {A C : State α} (h : disj A C) (B : State β) : disj (rect A B) (rect C B) := by
  intro x ha hc; exact h x.1 ha.1 hc.1
theorem rect_disj_r (A : State α) {B D : State β} (h : disj B D) : disj (rect A B) (rect A D) := by
  intro x hb hd; exact h x.2 hb.2 hd.2
theorem rect_sub_l {A C : State α} (h : sub A C) (B : State β) : sub (rect A B) (rect C B) := by
  intro x ha; exact ⟨h x.1 ha.1, ha.2⟩
theorem rect_sub_r (A : State α) {B D : State β} (h : sub B D) : sub (rect A B) (rect A D) := by
  intro x hb; exact ⟨hb.1, h x.2 hb.2⟩

-- The tensor construction multiplies leaves without violating guards.
theorem tree_rect_l {G : State α → Prop} {K : State (α × β) → Prop}
    {A : State α} (w : Tree G A) (B : State β)
    (gen : ∀ C, G C → Tree K (rect C B)) : Tree K (rect A B) := by
  induction w with
  | empty => rw [rect_emp_l]; exact .empty
  | leaf h => exact gen _ h
  | add wa wb hd ia ib => rw [rect_cup_l]; exact .add ia ib (rect_disj_l hd B)
  | remove wa wb hs ia ib => rw [rect_diff_l]; exact .remove ia ib (rect_sub_l hs B)

theorem tree_rect_r {H : State β → Prop} {K : State (α × β) → Prop}
    (A : State α) {B : State β} (w : Tree H B)
    (gen : ∀ D, H D → Tree K (rect A D)) : Tree K (rect A B) := by
  induction w with
  | empty => rw [rect_emp_r]; exact .empty
  | leaf h => exact gen _ h
  | add wa wb hd ia ib => rw [rect_cup_r]; exact .add ia ib (rect_disj_r A hd)
  | remove wa wb hs ia ib => rw [rect_diff_r]; exact .remove ia ib (rect_sub_r A hs)

-- Cross-shaped target, for arbitrary factor targets, not just punctured lattices.
theorem tree_product {G : State α → Prop} {H : State β → Prop}
    {A : State α} {B : State β} (wa : Tree G A) (wb : Tree H B) :
    Tree (ProdGen G H) (cup (rect A full) (rect full B)) := by
  have ha := tree_rect_l wa (full : State β) (K := ProdGen G H)
    (fun C hc => Tree.leaf (Or.inl ⟨C, hc, rfl⟩))
  have hb := tree_rect_r (full : State α) wb (K := ProdGen G H)
    (fun D hd => Tree.leaf (Or.inr (Or.inl ⟨D, hd, rfl⟩)))
  have hc := tree_rect_l wa B (K := ProdGen G H) (fun C hC =>
    tree_rect_r C wb (fun D hD => Tree.leaf (Or.inr (Or.inr ⟨C, D, hC, hD, rfl⟩))))
  have hsub : sub (rect A B) (rect full B) := by intro x h; exact ⟨True.intro, h.2⟩
  have hd : disj (rect A full) (diff (rect full B) (rect A B)) := by
    intro x h1 h2; exact h2.2 ⟨h1.1, h2.1.2⟩
  have heq : cup (rect A full) (diff (rect full B) (rect A B)) = cup (rect A full) (rect full B) := by
    apply state_ext; intro x; simp only [cup, rect, full, diff]; grind
  rw [← heq]; exact .add ha (.remove hb hc hsub) hd

-- A framed rectangle lifting for left-linear walks; the frame is outside
-- the affected rectangle, so each guard is preserved.
theorem walk_trans {G : State α → Prop} {A B C : State α}
    (w : Walk G A B) (v : Walk G B C) : Walk G A C := by
  induction v with
  | refl => exact w
  | snoc _ s ih => exact .snoc ih s

theorem step_reverse {G : State α → Prop} {A B : State α} (s : Step G A B) : Step G B A := by
  cases s with
  | @add C hC hd =>
    have hs : sub C (cup A C) := by intro x h; exact Or.inr h
    have he : diff (cup A C) C = A := by
      apply state_ext; intro x; simp only [diff, cup]; constructor
      · intro h; exact h.1.resolve_right h.2
      · intro h; exact ⟨Or.inl h, hd x h⟩
    have z := Step.remove hC hs; rwa [he] at z
  | @remove C hC hs =>
    have hd : disj (diff A C) C := by intro x h1 h2; exact h1.2 h2
    have he : cup (diff A C) C = A := by
      apply state_ext; intro x; simp only [diff, cup]; constructor
      · intro h; exact h.elim And.left (hs x)
      · intro h; by_cases hc : C x
        · exact Or.inr hc
        · exact Or.inl ⟨h, hc⟩
    have z := Step.add hC hd; rwa [he] at z

theorem walk_reverse {G : State α → Prop} {A B : State α} (w : Walk G A B) : Walk G B A := by
  induction w with
  | refl => exact .refl _
  | snoc _ s ih => exact walk_trans (.snoc (.refl _) (step_reverse s)) ih

-- Lift a factor word into a rectangle with arbitrary disjoint background.
theorem walk_rect_frame_l {G : State α → Prop} {K : State (α × β) → Prop}
    {A C : State α} (w : Walk G A C) (B : State β) (F : State (α × β))
    (hf : disj F (rect full B)) (gen : ∀ D, G D → K (rect D B)) :
    Walk K (cup F (rect A B)) (cup F (rect C B)) := by
  induction w with
  | refl => exact .refl _
  | @snoc S T _ s ih =>
    cases s with
    | @add D hD hd =>
      have hdis : disj (cup F (rect S B)) (rect D B) := by
        intro x h1 h2; rcases h1 with h1 | h1
        · exact hf x h1 ⟨True.intro, h2.2⟩
        · exact hd x.1 h1.1 h2.1
      have he : cup F (rect (cup S D) B) = cup (cup F (rect S B)) (rect D B) := by
        apply state_ext; intro x; simp only [cup, rect]; grind
      rw [he]; exact .snoc ih (.add (gen _ hD) hdis)
    | @remove D hD hs =>
      have hsub : sub (rect D B) (cup F (rect S B)) := by
        intro x h; exact Or.inr ⟨hs x.1 h.1, h.2⟩
      have he : cup F (rect (diff S D) B) = diff (cup F (rect S B)) (rect D B) := by
        apply state_ext; intro x; simp only [cup, rect, diff]; have hh := hf x; simp only [rect, full, true_and] at hh; grind
      rw [he]; exact .snoc ih (.remove (gen _ hD) hsub)

-- A vertical move is implemented using a whole-column step and a forward
-- or reverse copy of the horizontal word. Its state is A×full ∪ full×S.
def cross (A : State α) (B : State β) : State (α × β) := cup (rect A full) (rect full B)

theorem cross_add {G : State α → Prop} {H : State β → Prop}
    {A : State α} (wa : Walk G emp A) {S D : State β} (hD : H D)
    (hd : disj S D) : Walk (ProdGen G H) (cross A S) (cross A (cup S D)) := by
  let F : State (α × β) := diff (cross A S) (rect full D)
  have hf : disj F (rect full D) := by intro x h1 h2; exact h1.2 h2
  have he1 : cup F (rect A D) = cross A S := by
    apply state_ext; intro x; simp only [F, cross, diff, cup, rect, full, and_true, true_and]
    have hh := hd x.2; grind
  have he0 : cup F (rect (emp : State α) D) = F := by
    rw [rect_emp_l]; apply state_ext; intro x; simp [cup, emp]
  have w := walk_rect_frame_l (walk_reverse wa) D F hf (K := ProdGen G H)
    (fun C hC => Or.inr (Or.inr ⟨C, D, hC, hD, rfl⟩))
  rw [he1, he0] at w
  have he2 : cup F (rect full D) = cross A (cup S D) := by
    apply state_ext; intro x; simp only [F, cross, diff, cup, rect, full, and_true, true_and]; grind
  rw [← he2]
  exact .snoc w (.add (Or.inr (Or.inl ⟨D,hD,rfl⟩)) hf)

theorem cross_remove {G : State α → Prop} {H : State β → Prop}
    {A : State α} (wa : Walk G emp A) {S D : State β} (hD : H D)
    (hs : sub D S) : Walk (ProdGen G H) (cross A S) (cross A (diff S D)) := by
  have hd : disj (diff S D) D := by intro x h1 h2; exact h1.2 h2
  have he : cup (diff S D) D = S := by
    apply state_ext; intro x; simp only [cup,diff]; have hh := hs x; grind
  have w := cross_add (H := H) wa hD hd
  rw [he] at w
  exact walk_reverse w

theorem cross_walk {G : State α → Prop} {H : State β → Prop}
    {A : State α} (wa : Walk G emp A) {S T : State β} (wb : Walk H S T) :
    Walk (ProdGen G H) (cross A S) (cross A T) := by
  induction wb with
  | refl => exact .refl _
  | snoc _ s ih =>
    cases s with
    | add hD hd => exact walk_trans ih (cross_add wa hD hd)
    | remove hD hs => exact walk_trans ih (cross_remove wa hD hs)

theorem walk_product {G : State α → Prop} {H : State β → Prop}
    {A : State α} {B : State β} (wa : Walk G emp A) (wb : Walk H emp B) :
    Walk (ProdGen G H) emp (cross A B) := by
  have hframe : disj (emp : State (α × β)) (rect full full) := by intro x h; exact False.elim h
  have w := walk_rect_frame_l wa (full : State β) emp hframe (K := ProdGen G H)
    (fun C hC => Or.inl ⟨C,hC,rfl⟩)
  have he0 : cup (emp : State (α × β)) (rect emp full) = emp := by
    rw [rect_emp_l]; apply state_ext; intro x; simp [cup,emp]
  have he1 : cup emp (rect A full) = cross A (emp : State β) := by
    apply state_ext; intro x; simp [cup,emp,cross,rect,full]
  rw [he0, he1] at w
  exact walk_trans w (cross_walk wa wb)

-- Slice projections, including generators whose image is empty.
def sliceL (b : β) (S : State (α × β)) : State α := fun a => S (a,b)
def sliceR (a : α) (S : State (α × β)) : State β := fun b => S (a,b)

theorem tree_slice_l {K : State (α × β) → Prop} {G : State α → Prop}
    {S : State (α × β)} (w : Tree K S) (b : β)
    (hg : ∀ D, K D → sliceL b D = emp ∨ G (sliceL b D)) : Tree G (sliceL b S) := by
  induction w with
  | empty => exact .empty
  | leaf h => rcases hg _ h with h | h
              · rw [h]; exact .empty
              · exact .leaf h
  | add wa wb hd ia ib => exact .add ia ib (fun a ha hb => hd (a,b) ha hb)
  | remove wa wb hs ia ib => exact .remove ia ib (fun a hb => hs (a,b) hb)

theorem walk_slice_l {K : State (α × β) → Prop} {G : State α → Prop}
    {S T : State (α × β)} (w : Walk K S T) (b : β)
    (hg : ∀ D, K D → sliceL b D = emp ∨ G (sliceL b D)) :
    Walk G (sliceL b S) (sliceL b T) := by
  induction w with
  | refl => exact .refl _
  | @snoc S T _ s ih =>
    cases s with
    | @add D hD hd =>
      rcases hg _ hD with he | h
      · have hh : sliceL b (cup S D) = sliceL b S := by
          change cup (sliceL b S) (sliceL b D) = sliceL b S
          rw [he]; apply state_ext; intro x; simp [cup,emp]
        rw [hh]; exact ih
      · exact .snoc ih (.add h (fun a ha hb => hd (a,b) ha hb))
    | @remove D hD hs =>
      rcases hg _ hD with he | h
      · have hh : sliceL b (diff S D) = sliceL b S := by
          change diff (sliceL b S) (sliceL b D) = sliceL b S
          rw [he]; apply state_ext; intro x; simp [diff,emp]
        rw [hh]; exact ih
      · exact .snoc ih (.remove h (fun a ha => hs (a,b) ha))

-- The factor-top slice has exactly the factor generators and empty images.
theorem product_slice_gen {G : State α → Prop} {H : State β → Prop} (b : β)
    (avoid : ∀ D, H D → ¬ D b) (D : State (α × β)) (h : ProdGen G H D) :
    sliceL b D = emp ∨ G (sliceL b D) := by
  rcases h with ⟨A,hA,rfl⟩ | ⟨B,hB,rfl⟩ | ⟨A,B,hA,hB,rfl⟩
  · right; have he : sliceL b (rect A full) = A := by
      apply state_ext; intro x; simp [sliceL,rect,full]
    rwa [he]
  · left; apply state_ext; intro x; simp [sliceL,rect,full,emp,avoid B hB]
  · left; apply state_ext; intro x; simp [sliceL,rect,emp,avoid B hB]

-- Punctured targets: restricting to the other top recovers exactly the
-- first factor. The symmetric claim follows by exchanging the factors.
def puncture (a : α) : State α := fun x => x ≠ a

theorem product_puncture (a : α) (b : β) :
    cross (puncture a) (puncture b) = puncture (a,b) := by
  apply state_ext; intro x; rcases x with ⟨x,y⟩; simp [cross,cup,rect,full,puncture]; grind

theorem tree_puncture_project {G : State α → Prop} {H : State β → Prop} (a : α) (b : β)
    (avoid : ∀ D, H D → ¬ D b) (w : Tree (ProdGen G H) (puncture (a,b))) :
    Tree G (puncture a) := by
  have h := tree_slice_l w b (product_slice_gen b avoid)
  have he : sliceL b (puncture (a,b)) = puncture a := by
    apply state_ext; intro x; simp [sliceL,puncture]
  rwa [he] at h

theorem walk_puncture_project {G : State α → Prop} {H : State β → Prop} (a : α) (b : β)
    (avoid : ∀ D, H D → ¬ D b) (w : Walk (ProdGen G H) emp (puncture (a,b))) :
    Walk G emp (puncture a) := by
  have h := walk_slice_l w b (product_slice_gen b avoid)
  have he : sliceL b (puncture (a,b)) = puncture a := by
    apply state_ext; intro x; simp [sliceL,puncture]
  rw [he] at h; exact h

end NCIProduct

#print axioms NCIProduct.tree_product
#print axioms NCIProduct.walk_product
#print axioms NCIProduct.tree_puncture_project
#print axioms NCIProduct.walk_puncture_project
