import Std

/-! A formal check of the context-exclusion (bounded-gap) theorem and the
    capped arithmetic used in the Hajibaba--Jafari Rad tree grammar.
    No mathlib or external axioms. Labels are Fin 3; double Roman 2,3
    have been relabelled 1,2. -/
namespace ItalianEquality11

abbrev Label := Fin 3
mutual
  inductive LTree : Type where
    | node : Label → LForest → LTree
  inductive LForest : Type where
    | nil : LForest
    | cons : LTree → LForest → LForest
end
mutual
  inductive ShapeTree : Type where
    | node : ShapeForest → ShapeTree
  inductive ShapeForest : Type where
    | nil : ShapeForest
    | cons : ShapeTree → ShapeForest → ShapeForest
end
mutual
  def eraseT : LTree → ShapeTree
    | .node _ f => .node (eraseF f)
  def eraseF : LForest → ShapeForest
    | .nil => .nil
    | .cons t f => .cons (eraseT t) (eraseF f)
end

def label : LTree → Nat
  | .node q _ => q.val

def labelSum : LForest → Nat
  | .nil => 0
  | .cons t f => label t + labelSum f

def append : LForest → LForest → LForest
  | .nil, g => g
  | .cons t f, g => .cons t (append f g)

def appendS : ShapeForest → ShapeForest → ShapeForest
  | .nil, g => g
  | .cons t f, g => .cons t (appendS f g)

mutual
  def validT (p : Nat) : LTree → Prop
    | .node q f => (q.val ≠ 0 ∨ 2 ≤ p + labelSum f) ∧ validF q.val f
  def validF (p : Nat) : LForest → Prop
    | .nil => True
    | .cons t f => validT p t ∧ validF p f
end

theorem validT_mono {p p' : Nat} (h : p ≤ p') (t : LTree) :
    validT p t → validT p' t := by
  cases t with
  | node q f =>
    simp only [validT]
    rintro ⟨h0,hf⟩
    exact ⟨h0.imp id (by omega),hf⟩

theorem validF_mono {p p' : Nat} (h : p ≤ p') (f : LForest) :
    validF p f → validF p' f := by
  cases f with
  | nil => simp [validF]
  | cons t f =>
    intro hf
    exact ⟨validT_mono h t hf.1, validF_mono h f hf.2⟩

-- Root-2 replacement removes every dependence on the external parent.
def raiseRoot : LTree → LTree
  | .node _ f => .node 2 f

theorem raise_valid {p : Nat} (t : LTree) (h : validT p t) (p' : Nat) :
    validT p' (raiseRoot t) := by
  cases t with
  | node q f =>
    have hq : q.val ≤ 2 := by have := q.isLt; omega
    exact ⟨Or.inl (by decide), validF_mono hq f h.2⟩

theorem raise_label (t : LTree) : label (raiseRoot t) = 2 := by cases t; rfl

theorem label_le_two (t : LTree) : label t ≤ 2 := by
  cases t with
  | node q f =>
    change q.val ≤ 2
    have := q.isLt
    omega

theorem raise_shape (t : LTree) : eraseT (raiseRoot t) = eraseT t := by cases t; rfl

def I (q : Label) : Nat := q.val
def D (q : Label) : Nat := if q.val = 0 then 0 else if q.val = 1 then 2 else 3

mutual
  def costT (c : Label → Nat) : LTree → Nat
    | .node q f => c q + costF c f
  def costF (c : Label → Nat) : LForest → Nat
    | .nil => 0
    | .cons t f => costT c t + costF c f
end

theorem pointwise (q : Label) : D q ≤ 2 * I q := by
  have h := q.isLt
  unfold D I
  split
  · exact Nat.zero_le _
  · split <;> omega

mutual
  theorem compareT (t : LTree) : costT D t ≤ 2 * costT I t := by
    cases t with
    | node q f =>
      have h := pointwise q
      have hf := compareF f
      simp only [costT]
      omega
  theorem compareF (f : LForest) : costF D f ≤ 2 * costF I f := by
    cases f with
    | nil => simp [costF]
    | cons t f =>
      have ht := compareT t
      have hf := compareF f
      simp only [costF]
      omega
end

theorem raise_cost_D (t : LTree) : costT D (raiseRoot t) ≤ costT D t + 3 := by
  cases t with
  | node q f =>
    change 3 + costF D f ≤ D q + costF D f + 3
    omega

theorem append_sum (f g : LForest) : labelSum (append f g) = labelSum f + labelSum g := by
  cases f with
  | nil => simp [append,labelSum]
  | cons t f => simp [append,labelSum,append_sum f g,Nat.add_assoc]

theorem append_cost (c : Label → Nat) (f g : LForest) :
    costF c (append f g) = costF c f + costF c g := by
  cases f with
  | nil => simp [append,costF]
  | cons t f => simp [append,costF,append_cost c f g,Nat.add_assoc]

theorem append_valid (p : Nat) (f g : LForest) :
    validF p (append f g) ↔ validF p f ∧ validF p g := by
  cases f with
  | nil => simp [append,validF]
  | cons t f => simp [append,validF,append_valid p f g,and_assoc]

theorem append_shape (f g : LForest) :
    eraseF (append f g) = appendS (eraseF f) (eraseF g) := by
  cases f with
  | nil => rfl
  | cons t f => simp [append,eraseF,appendS,append_shape f g]

-- A one-hole rooted context. The siblings may themselves be arbitrary trees.
inductive Context : Type where
  | hole : Context
  | step : Label → LForest → LForest → Context → Context

def plug : Context → LTree → LTree
  | .hole, t => t
  | .step q l r c, t => .node q (append l (.cons (plug c t) r))

def outsideCost (w : Label → Nat) : Context → Nat
  | .hole => 0
  | .step q l r c => w q + costF w l + costF w r + outsideCost w c

theorem plug_cost (w : Label → Nat) (c : Context) (t : LTree) :
    costT w (plug c t) = outsideCost w c + costT w t := by
  induction c with
  | hole => simp [plug,outsideCost]
  | step q l r c ih =>
    simp only [plug,costT,append_cost,costF,outsideCost,ih]
    omega

theorem outside_compare (c : Context) : outsideCost D c ≤ 2 * outsideCost I c := by
  induction c with
  | hole => simp [outsideCost]
  | step q l r c ih =>
    have hq := pointwise q
    have hl := compareF l
    have hr := compareF r
    simp only [outsideCost]
    omega

theorem plug_label_mono (c : Context) (t u : LTree) (h : label t ≤ label u) :
    label (plug c t) ≤ label (plug c u) := by
  cases c with
  | hole => exact h
  | step q l r c => exact Nat.le_refl _

theorem plug_same_shape (c : Context) (t u : LTree) (h : eraseT t = eraseT u) :
    eraseT (plug c t) = eraseT (plug c u) := by
  induction c with
  | hole => exact h
  | step q l r c ih => simp [plug,eraseT,append_shape,eraseF,ih]

-- The central structural lemma: a feasible substitute with a no-smaller root
-- label and no dependence on the parent is valid in every exterior context.
theorem plug_valid_replace (c : Context) (t u : LTree)
    (hu : validT 0 u) (hl : label t ≤ label u) (p : Nat)
    (ht : validT p (plug c t)) : validT p (plug c u) := by
  induction c generalizing p with
  | hole => exact validT_mono (Nat.zero_le p) u hu
  | step q l r c ih =>
    simp only [plug,validT,append_sum,labelSum,append_valid,validF] at ht ⊢
    obtain ⟨hq,hlf,hct,hrf⟩ := ht
    have hmono := plug_label_mono c t u hl
    have hq' : q.val ≠ 0 ∨ 2 ≤ p + (labelSum l + (label (plug c u) + labelSum r)) := by
      rcases hq with hq | hq
      · exact Or.inl hq
      · exact Or.inr (by omega)
    exact ⟨hq',hlf,ih q.val hct,hrf⟩

-- If the external-parent-2 D witness is cheaper by more than 3 than twice
-- a lower bound for the I cost of the old subtree, the entire labelled tree
-- can be replaced by a feasible labelling of the identical underlying tree
-- whose D cost is strictly below twice the old I cost.
theorem strict_gap_context (c : Context) (oldSub dSub : LTree) (mI : Nat)
    (hshape : eraseT oldSub = eraseT dSub)
    (hold : validT 0 (plug c oldSub)) (hd : validT 2 dSub)
    (hlower : mI ≤ costT I oldSub)
    (hgap : costT D dSub + 3 < 2 * mI) :
    ∃ improved : LTree, eraseT improved = eraseT (plug c oldSub) ∧
      validT 0 improved ∧ costT D improved < 2 * costT I (plug c oldSub) := by
  let u := raiseRoot dSub
  have hu : validT 0 u := raise_valid dSub hd 0
  have hl : label oldSub ≤ label u := by
    change label oldSub ≤ label (raiseRoot dSub)
    rw [raise_label]
    exact label_le_two oldSub
  have hs : eraseT u = eraseT oldSub := (raise_shape dSub).trans hshape.symm
  have hc : costT D u ≤ costT D dSub + 3 := raise_cost_D dSub
  have hctx := outside_compare c
  refine ⟨plug c u, plug_same_shape c u oldSub hs,
    plug_valid_replace c oldSub u hu hl 0 hold, ?_⟩
  rw [plug_cost,plug_cost]
  omega

-- The finite gap accumulator cannot hide an overflow.
theorem gap_cap_seven (s ai ad : Nat) (had : ad ≤ 3) (hs : 7 ≤ s) :
    3 < s + 2 * ai - ad ∧ 3 < min 7 s + 2 * ai - ad := by omega

theorem gap_exact_below_seven (s ai ad : Nat) (hs : s < 7) :
    min 7 s + 2 * ai - ad = s + 2 * ai - ad := by omega

-- Truncating a nonnegative threshold-convolution entry at b does not
-- change any subsequent minimum with a root-2 option of cost b.
theorem cap_add (b x y : Nat) :
    min b (min b x + min b y) = min b (x + y) := by omega

theorem cap_min (b x y : Nat) :
    min b (min (min b x) (min b y)) = min b (min x y) := by omega

theorem cap_conv1 (b x0 x1 y0 y1 : Nat) :
    min b (min (min b x0 + min b y1) (min b x1 + min b y0)) =
      min b (min (x0 + y1) (x1 + y0)) := by omega

theorem cap_conv2 (b x0 x1 x2 y0 y1 y2 : Nat) :
    min b (min (min b x0 + min b y2) (min (min b x1 + min b y1) (min b x2 + min b y0))) =
      min b (min (x0 + y2) (min (x1 + y1) (x2 + y0))) := by
  rw [← cap_min b (min b x0 + min b y2)
    (min (min b x1 + min b y1) (min b x2 + min b y0)), cap_add]
  rw [cap_conv1 b x1 x2 y0 y1, cap_min]

theorem normalized_order (b a u0 u1 u2 v : Nat)
    (h01 : u0 ≤ u1) (h12 : u1 ≤ u2) (h2 : u2 ≤ b) :
    let w := min b (a+v)
    let alpha := min u0 w
    let y := min u1 w - alpha
    let x0 := min u2 w - alpha
    let x1 := w - alpha
    let x2 := b - alpha
    y ≤ x0 ∧ x0 ≤ x1 ∧ x1 ≤ x2 ∧ x2 ≤ b := by
  dsimp
  omega

-- Exact acceptance algebra, once boundary costs are normalized.
theorem accept_equiv (mI mD xI xD : Nat) (h : mD ≤ 2*mI) :
    2*(mI+xI)=mD+xD ↔ (2*mI-mD)+2*xI=xD := by omega

#print axioms strict_gap_context
#print axioms gap_cap_seven
#print axioms cap_conv2
#print axioms normalized_order
#print axioms accept_equiv
end ItalianEquality11
