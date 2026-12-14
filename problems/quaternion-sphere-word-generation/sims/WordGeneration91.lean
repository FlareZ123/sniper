import Lean

set_option warningAsError true
set_option maxHeartbeats 0

namespace WordGeneration91

/-- The unit-quaternion group, abstracted to the laws used in the word
    normalization. `scalar` denotes the central constants (in the actual
    unit-quaternion group exactly +1 and -1). -/
structure Ops (G : Type) where
  one : G
  mul : G → G → G
  inv : G → G
  assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul : ∀ a, mul one a = a
  mul_one : ∀ a, mul a one = a
  inv_one : inv one = one
  inv_inv : ∀ a, inv (inv a) = a
  inv_mul : ∀ a b, inv (mul a b) = mul (inv b) (inv a)
  mul_inv : ∀ a, mul a (inv a) = one
  inv_mul_self : ∀ a, mul (inv a) a = one
  scalar : G → Prop
  scalar_comm : ∀ a, scalar a → ∀ x, mul x a = mul a x

variable {G : Type} (o : Ops G)

def signed (s : Bool) (x : G) : G := if s then x else o.inv x

inductive Atom (G : Type) where
  | c : G → Atom G
  | v : Bool → Atom G

def evalAtom (x : G) : Atom G → G
  | .c a => a
  | .v s => signed o s x

def eval (x : G) : List (Atom G) → G
  | [] => o.one
  | a::w => o.mul (evalAtom o x a) (eval x w)

def invAtom : Atom G → Atom G
  | .c a => .c (o.inv a)
  | .v s => .v (!s)

def revInv : List (Atom G) → List (Atom G)
  | [] => []
  | a::w => revInv w ++ [invAtom o a]

def subAtom (v : List (Atom G)) : Atom G → List (Atom G)
  | .c a => [.c a]
  | .v true => v
  | .v false => revInv o v

def subst (v : List (Atom G)) : List (Atom G) → List (Atom G)
  | [] => []
  | a::w => subAtom o v a ++ subst v w

theorem eval_append (x : G) (a b : List (Atom G)) :
    eval o x (a ++ b) = o.mul (eval o x a) (eval o x b) := by
  induction a with
  | nil => simp [eval, o.one_mul]
  | cons h t ih => simp [eval, ih, o.assoc]

theorem eval_single (x : G) (a : Atom G) : eval o x [a] = evalAtom o x a := by
  simp [eval, o.mul_one]

theorem eval_invAtom (x : G) (a : Atom G) :
    evalAtom o x (invAtom o a) = o.inv (evalAtom o x a) := by
  cases a with
  | c a => rfl
  | v s => cases s <;> simp [evalAtom, invAtom, signed, o.inv_inv]

theorem eval_revInv (x : G) (w : List (Atom G)) :
    eval o x (revInv o w) = o.inv (eval o x w) := by
  induction w with
  | nil => simp [eval, revInv, o.inv_one]
  | cons a t ih => simp [eval, revInv, eval_append, eval_invAtom, ih, o.inv_mul, o.mul_one]

theorem eval_subAtom (x : G) (v : List (Atom G)) (a : Atom G) :
    eval o x (subAtom o v a) = evalAtom o (eval o x v) a := by
  cases a with
  | c a => simp [subAtom, eval_single, evalAtom]
  | v s => cases s <;> simp [subAtom, evalAtom, signed, eval_revInv]

theorem eval_subst (x : G) (v w : List (Atom G)) :
    eval o x (subst o v w) = eval o (eval o x v) w := by
  induction w with
  | nil => rfl
  | cons a t ih => simp [subst, eval_append, eval_subAtom, ih, eval]

/-- Isometries in the source are represented by a separate constructor.
    For the quaternion sphere their familiar O(4) description proves
    `iso_word`: f(x) = a*x^s*b for fixed unit a,b and a sign s. -/
inductive Generated (iso : (G → G) → Prop) : (G → G) → Prop where
  | constant (a : G) : Generated iso (fun _ => a)
  | identity : Generated iso id
  | isometry {f : G → G} : iso f → Generated iso f
  | conjugate {f : G → G} : Generated iso f → Generated iso (fun x => o.inv (f x))
  | compose {f g : G → G} : Generated iso f → Generated iso g → Generated iso (fun x => f (g x))
  | product {f g : G → G} : Generated iso f → Generated iso g → Generated iso (fun x => o.mul (f x) (g x))

theorem generated_word (iso : (G → G) → Prop)
    (iso_word : ∀ f, iso f → ∃ a b s, ∀ x, f x = o.mul a (o.mul (signed o s x) b))
    (f : G → G) (hf : Generated o iso f) :
    ∃ w : List (Atom G), ∀ x, f x = eval o x w := by
  induction hf with
  | constant a => exact ⟨[.c a], fun x => (eval_single o x (.c a)).symm⟩
  | identity => exact ⟨[.v true], fun x => (eval_single o x (.v true)).symm⟩
  | isometry h =>
    obtain ⟨a,b,s,hs⟩ := iso_word _ h
    exact ⟨[.c a,.v s,.c b], fun x => by simpa [eval, evalAtom, o.mul_one] using hs x⟩
  | conjugate _ ih =>
    obtain ⟨w,hw⟩ := ih
    exact ⟨revInv o w, fun x => by simp only [eval_revInv, hw x]⟩
  | compose _ _ ihf ihg =>
    obtain ⟨w,hw⟩ := ihf
    obtain ⟨v,hv⟩ := ihg
    exact ⟨subst o v w, fun x => by rw [eval_subst, ← hv x, ← hw]⟩
  | product _ _ ihf ihg =>
    obtain ⟨w,hw⟩ := ihf
    obtain ⟨v,hv⟩ := ihg
    exact ⟨w ++ v, fun x => by rw [eval_append, ← hw x, ← hv x]⟩

/-- Canonical alternating form: a leading constant and a list of
    signed variables, each immediately followed by a constant. -/
def tailEval (x : G) : List (Bool × G) → G
  | [] => o.one
  | (s,a)::w => o.mul (signed o s x) (o.mul a (tailEval x w))

def formEval (x a : G) (w : List (Bool × G)) : G := o.mul a (tailEval o x w)

/-- Combine adjacent constants, and insert a unit between adjacent letters. -/
def form : List (Atom G) → G × List (Bool × G)
  | [] => (o.one, [])
  | .c a :: w => let (b,t) := form w; (o.mul a b,t)
  | .v s :: w => let (b,t) := form w; (o.one,(s,b)::t)

theorem form_correct (w : List (Atom G)) (x : G) :
    eval o x w = formEval o x (form o w).1 (form o w).2 := by
  induction w with
  | nil => simp [eval, form, formEval, tailEval, o.one_mul]
  | cons a t ih =>
    cases a with
    | c a =>
      simp only [eval, evalAtom, form]
      rw [ih]
      simp [formEval, o.assoc]
    | v s =>
      simp only [eval, evalAtom, form]
      rw [ih]
      simp [formEval, tailEval, o.one_mul]

/-- Every variable sign is the inverse of its opposite. -/
theorem signed_cancel (s : Bool) (x : G) :
    o.mul (signed o s x) (signed o (!s) x) = o.one := by
  cases s <;> simp [signed, o.mul_inv, o.inv_mul_self]

/-- On the unit sphere an opposite-sign pair across a scalar can be
    removed exactly, without changing the map. -/
theorem scalar_cancel (s : Bool) (a x y : G) (ha : o.scalar a) :
    o.mul (signed o s x) (o.mul a (o.mul (signed o (!s) x) y)) = o.mul a y := by
  rw [← o.assoc (signed o s x) a, o.scalar_comm a ha (signed o s x), o.assoc a,
      ← o.assoc (signed o s x), signed_cancel, o.one_mul]

def reduced : List (Bool × G) → Prop
  | [] => True
  | [_] => True
  | (s,a)::(t,b)::w => (s = t ∨ ¬ o.scalar a) ∧ reduced ((t,b)::w)

/-- A non-reduced alternating word has an equivalent strictly shorter form. -/
theorem shorten (w : List (Bool × G)) (h : ¬ reduced o w) :
    ∃ a v, v.length < w.length ∧ ∀ x, tailEval o x w = formEval o x a v := by
  induction w with
  | nil => exact False.elim (h trivial)
  | cons p tail ih =>
    rcases p with ⟨s,a⟩
    cases tail with
    | nil => exact False.elim (h trivial)
    | cons q rest =>
      rcases q with ⟨t,b⟩
      classical
      by_cases good : s = t ∨ ¬ o.scalar a
      · have bad : ¬ reduced o ((t,b)::rest) := fun hr => h ⟨good,hr⟩
        obtain ⟨c,v,hlen,hv⟩ := ih bad
        refine ⟨o.one,(s,o.mul a c)::v,by simp at hlen ⊢; omega,?_⟩
        intro x
        change o.mul (signed o s x) (o.mul a (tailEval o x ((t,b)::rest))) = _
        rw [hv x]
        simp [formEval, tailEval, o.one_mul, o.assoc]
      · have hne : s ≠ t := fun hs => good (Or.inl hs)
        have ha : o.scalar a := Classical.byContradiction (fun hna => good (Or.inr hna))
        have ht : t = !s := by cases s <;> cases t <;> simp_all
        subst t
        refine ⟨o.mul a b, rest, by simp; omega, ?_⟩
        intro x
        simp only [tailEval, formEval]
        rw [scalar_cancel o s a x (o.mul b (tailEval o x rest)) ha, o.assoc]

/-- Strong induction on length gives a reduced word, with no bound on
    initial expression length and no uniqueness assumption. -/
theorem reduced_form (a : G) (w : List (Bool × G)) :
    ∃ b v, reduced o v ∧ ∀ x, formEval o x a w = formEval o x b v := by
  let P := fun n : Nat => ∀ (a : G) (w : List (Bool × G)), w.length = n →
    ∃ b v, reduced o v ∧ ∀ x, formEval o x a w = formEval o x b v
  have all : ∀ n, P n := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro a w hn
      classical
      by_cases hr : reduced o w
      · exact ⟨a,w,hr,fun _ => rfl⟩
      · obtain ⟨c,v,hv,he⟩ := shorten o w hr
        have hlt : v.length < n := hn ▸ hv
        obtain ⟨b,t,ht,hbt⟩ := ih v.length hlt (o.mul a c) v rfl
        exact ⟨b,t,ht,fun x => by rw [← hbt x]; simp only [formEval]; rw [he x]; simp [formEval, o.assoc]⟩
  exact all w.length a w rfl

theorem generated_reduced (iso : (G → G) → Prop)
    (iso_word : ∀ f, iso f → ∃ a b s, ∀ x, f x = o.mul a (o.mul (signed o s x) b))
    (f : G → G) (hf : Generated o iso f) :
    ∃ a w, reduced o w ∧ ∀ x, f x = formEval o x a w := by
  obtain ⟨w,hw⟩ := generated_word o iso iso_word f hf
  obtain ⟨a,v,hr,hv⟩ := reduced_form o (form o w).1 (form o w).2
  exact ⟨a,v,hr,fun x => (hw x).trans ((form_correct o w x).trans (hv x))⟩

#print axioms eval_append
#print axioms eval_revInv
#print axioms eval_subst
#print axioms generated_word
#print axioms form_correct
#print axioms signed_cancel
#print axioms scalar_cancel
#print axioms shorten
#print axioms reduced_form
#print axioms generated_reduced
end WordGeneration91
