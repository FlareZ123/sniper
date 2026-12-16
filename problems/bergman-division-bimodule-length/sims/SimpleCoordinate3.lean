import Std

namespace SimpleCoordinate3

/- The abstraction below is a lattice of subbimodules represented by membership
predicates. We need only the additive group and distributivity of left/right
operations, not commutativity of either scalar ring. -/
structure Ops (A L R : Type) where
  zero : A
  add : A → A → A
  neg : A → A
  left : L → A → A
  right : R → A → A
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm : ∀ a b, add a b = add b a
  add_zero : ∀ a, add a zero = a
  add_neg : ∀ a, add a (neg a) = zero
  neg_add : ∀ a b, neg (add a b) = add (neg a) (neg b)
  left_add : ∀ l a b, left l (add a b) = add (left l a) (left l b)
  right_add : ∀ r a b, right r (add a b) = add (right r a) (right r b)

structure Sub {A L R : Type} (o : Ops A L R) where
  mem : A → Prop
  zero_mem : mem o.zero
  add_mem : ∀ a b, mem a → mem b → mem (o.add a b)
  neg_mem : ∀ a, mem a → mem (o.neg a)
  left_mem : ∀ l a, mem a → mem (o.left l a)
  right_mem : ∀ r a, mem a → mem (o.right r a)

variable {A L R : Type} {o : Ops A L R}

def Incl (X Y : Sub o) : Prop := ∀ a, X.mem a → Y.mem a

def Simple (W : Sub o) : Prop :=
  (∃ w, W.mem w ∧ w ≠ o.zero) ∧
  ∀ X : Sub o, (∃ w, W.mem w ∧ X.mem w ∧ w ≠ o.zero) → Incl W X

def join (X Y : Sub o) : Sub o where
  mem a := ∃ x y, X.mem x ∧ Y.mem y ∧ a = o.add x y
  zero_mem := ⟨o.zero, o.zero, X.zero_mem, Y.zero_mem, (o.add_zero _).symm⟩
  add_mem := by
    intro a b ha hb
    obtain ⟨x,y,hx,hy,rfl⟩ := ha
    obtain ⟨z,w,hz,hw,rfl⟩ := hb
    refine ⟨o.add x z,o.add y w,X.add_mem _ _ hx hz,Y.add_mem _ _ hy hw,?_⟩
    rw [o.add_assoc, ← o.add_assoc y z w, o.add_comm y z, o.add_assoc z y w, ← o.add_assoc x z (o.add y w)]
  neg_mem := by
    intro a ha
    obtain ⟨x,y,hx,hy,rfl⟩ := ha
    exact ⟨o.neg x,o.neg y,X.neg_mem _ hx,Y.neg_mem _ hy,o.neg_add _ _⟩
  left_mem := by
    intro l a ha
    obtain ⟨x,y,hx,hy,rfl⟩ := ha
    exact ⟨o.left l x,o.left l y,X.left_mem _ _ hx,Y.left_mem _ _ hy,o.left_add _ _ _⟩
  right_mem := by
    intro r a ha
    obtain ⟨x,y,hx,hy,rfl⟩ := ha
    exact ⟨o.right r x,o.right r y,X.right_mem _ _ hx,Y.right_mem _ _ hy,o.right_add _ _ _⟩

theorem join_left (X Y : Sub o) : Incl X (join X Y) := by
  intro a ha
  exact ⟨a,o.zero,ha,Y.zero_mem,(o.add_zero a).symm⟩

theorem join_right (X Y : Sub o) : Incl Y (join X Y) := by
  intro a ha
  exact ⟨o.zero,a,X.zero_mem,ha,by rw [o.add_comm, o.add_zero]⟩

-- If the image of V in A/K is nonzero and contained in the image of the
-- simple W, then it equals that image. Expressed without a quotient type.
theorem simple_image_exchange (W V K : Sub o) (hs : Simple W)
    (h : Incl V (join W K)) (hn : ∃ v, V.mem v ∧ ¬ K.mem v) :
    Incl W (join V K) := by
  obtain ⟨v,hv,hvk⟩ := hn
  obtain ⟨w,k,hw,hk,eq⟩ := h v hv
  have hwk : ¬ K.mem w := by
    intro hkw
    apply hvk
    rw [eq]
    exact K.add_mem _ _ hkw hk
  have hwn : w ≠ o.zero := by
    intro e
    exact hwk (e ▸ K.zero_mem)
  have wvk : (join V K).mem w := by
    refine ⟨v,o.neg k,hv,K.neg_mem _ hk,?_⟩
    rw [eq,o.add_assoc,o.add_neg,o.add_zero]
  exact hs.2 (join V K) ⟨w,hw,wvk,hwn⟩

-- Actual coordinate noncontainment, given the subbimodule K of maps taking
-- coordinate i into D and E of maps taking coordinate i into D+Y.
-- The analytic bridge establishes these K/E and the image length test.
theorem coordinate_noncontainment (W V K E : Sub o) (hs : Simple W)
    (hn : ∃ v, V.mem v ∧ ¬ K.mem v)
    (hVE : Incl V E) (hKE : Incl K E) (hWE : ¬ Incl W E) :
    ¬ Incl V (join W K) := by
  intro h
  apply hWE
  intro w hw
  obtain ⟨v,k,hv,hk,eq⟩ := simple_image_exchange W V K hs h hn w hw
  rw [eq]
  exact E.add_mem _ _ (hVE _ hv) (hKE _ hk)

-- A list of candidate edge costs, with a mark for either endpoint. The
-- abstract graph summation requires only that the total marks count vertices
-- and the marked dimensions sum to the vertex dimensions.
structure EdgeCost where
  a : Nat
  b : Nat
  len : Nat
  markA : Bool
  markB : Bool

def marks (e : EdgeCost) : Nat := (if e.markA then 1 else 0) + (if e.markB then 1 else 0)
def demand (e : EdgeCost) : Nat := (if e.markA then e.a else 0) + (if e.markB then e.b else 0)
def valid (e : EdgeCost) : Prop :=
  1 ≤ e.len ∧ (e.markA = true → e.a ≤ e.len) ∧ (e.markB = true → e.b ≤ e.len) ∧
  (e.markA = true → e.markB = true → e.a + e.b ≤ e.len + 1)

theorem local_budget (e : EdgeCost) (h : valid e) : demand e + 1 ≤ e.len + marks e := by
  rcases e with ⟨a,b,l,u,v⟩
  cases u <;> cases v <;> simp_all [valid,marks,demand] <;> omega

def totalLen : List EdgeCost → Nat := List.foldr (fun e s => e.len+s) 0
def totalMarks : List EdgeCost → Nat := List.foldr (fun e s => marks e+s) 0
def totalDemand : List EdgeCost → Nat := List.foldr (fun e s => demand e+s) 0

theorem graph_budget (es : List EdgeCost) (h : ∀ e ∈ es, valid e) :
    totalDemand es + es.length ≤ totalLen es + totalMarks es := by
  induction es with
  | nil => simp [totalDemand,totalLen,totalMarks]
  | cons e es ih =>
    have he := local_budget e (h e (by simp))
    have ht := ih (fun f hf => h f (by simp [hf]))
    simp [totalDemand,totalLen,totalMarks] at ht ⊢
    omega

-- The two-line variant of the recursive projective condition permits the
-- diagonal 2x2 space. Over F3 the four lines have these representatives.
-- A nonzero diagonal matrix with both entries nonzero has two independent
-- rows/columns, so its image is not a line; only axes can occur.
def det3 (a b : Nat) : Nat := a*b % 3

theorem diagonal_rank_one_F3 : ∀ a b : Fin 3,
    (a.val ≠ 0 ∨ b.val ≠ 0) → det3 a.val b.val = 0 →
    (a.val ≠ 0 ∧ b.val = 0) ∨ (a.val = 0 ∧ b.val ≠ 0) := by
  decide

theorem two_line_budget_fails : 2 + 2 - 1 > (2 : Nat) := by decide

#print axioms simple_image_exchange
#print axioms coordinate_noncontainment
#print axioms local_budget
#print axioms graph_budget
#print axioms diagonal_rank_one_F3
#print axioms two_line_budget_fails

end SimpleCoordinate3
