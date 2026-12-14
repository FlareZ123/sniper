import Std

namespace Agent102

def bxor (a b : Bool) : Bool := Bool.xor a b

def par : List Bool → Bool
  | [] => false
  | x :: xs => bxor x (par xs)

def dot : List Bool → List Bool → Bool
  | a :: as, b :: bs => bxor (a && b) (dot as bs)
  | _, _ => false

def add : List Bool → List Bool → List Bool
  | a :: as, b :: bs => bxor a b :: add as bs
  | _, _ => []

def lift (x : List Bool) : List Bool := x ++ [par x]

theorem par_append (x y : List Bool) : par (x ++ y) = bxor (par x) (par y) := by
  induction x with
  | nil => simp [par, bxor]
  | cons a xs ih =>
    simp only [List.cons_append, par, ih]
    cases a <;> cases par xs <;> cases par y <;> decide

theorem lift_even (x : List Bool) : par (lift x) = false := by
  rw [lift, par_append]
  cases par x <;> decide

theorem lift_unique (x : List Bool) (z : Bool) (h : par (x ++ [z]) = false) :
    z = par x := by
  rw [par_append] at h
  cases hz : par x <;> cases z <;> simp_all [par, bxor]

theorem dot_append_single (a x : List Bool) (b t : Bool) (h : a.length = x.length) :
    dot (a ++ [b]) (x ++ [t]) = bxor (dot a x) (b && t) := by
  induction a generalizing x with
  | nil =>
    cases x with
    | nil => cases b <;> cases t <;> decide
    | cons c cs => simp at h
  | cons c cs ih =>
    cases x with
    | nil => simp at h
    | cons v vs =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp only [List.cons_append, dot, ih vs h]
      cases c <;> cases v <;> cases dot cs vs <;> cases b <;> cases t <;> decide

theorem dot_par (x : List Bool) (b : Bool) :
    dot (List.replicate x.length b) x = (b && par x) := by
  induction x with
  | nil => cases b <;> decide
  | cons c cs ih =>
    simp only [List.length_cons, List.replicate_succ, dot, par, ih]
    cases b <;> cases c <;> cases par cs <;> decide

theorem add_len (a b : List Bool) (h : a.length = b.length) : (add a b).length = a.length := by
  induction a generalizing b with
  | nil => simp [add]
  | cons c cs ih =>
    cases b with
    | nil => simp at h
    | cons e es =>
      simp only [List.length_cons, Nat.succ.injEq] at h
      simp [add, ih es h]

theorem dot_add (a b x : List Bool) (hab : a.length = b.length) (hax : a.length = x.length) :
    dot (add a b) x = bxor (dot a x) (dot b x) := by
  induction a generalizing b x with
  | nil =>
    have hb : b = [] := List.length_eq_zero_iff.mp (by simpa using hab.symm)
    subst b
    simp [add, dot, bxor]
  | cons c cs ih =>
    cases b with
    | nil => simp at hab
    | cons e es =>
      cases x with
      | nil => simp at hax
      | cons v vs =>
        simp only [List.length_cons, Nat.succ.injEq] at hab hax
        simp only [add, dot, ih es vs hab hax]
        cases c <;> cases e <;> cases v <;> cases dot cs vs <;> cases dot es vs <;> decide

/-- The projective row equation after eliminating the last coordinate. -/
theorem restricted_row (a r x : List Bool) (b d : Bool)
    (ha : a.length = x.length) (hr : r.length = x.length) :
    bxor (dot (a ++ [b]) (lift x)) (dot (r ++ [d]) (lift x)) =
      bxor (dot (add a r) x) ((bxor b d) && par x) := by
  rw [lift, dot_append_single a x b (par x) ha, dot_append_single r x d (par x) hr,
    dot_add a r x (ha.trans hr.symm) ha]
  cases dot a x <;> cases dot r x <;> cases b <;> cases d <;> cases par x <;> decide

/-- Opposite off-diagonal entries remain complementary in the restricted basis. -/
theorem restricted_complement (aij aji air ari ajr arj d : Bool)
    (hij : bxor aij aji = true) (hir : bxor air ari = true) (hjr : bxor ajr arj = true) :
    bxor (bxor (bxor aij air) (bxor arj d))
      (bxor (bxor aji ajr) (bxor ari d)) = true := by
  cases aij <;> cases aji <;> cases air <;> cases ari <;> cases ajr <;> cases arj <;> cases d <;>
    simp_all [bxor]

/-- Switching changes the restricted projective row by zero. -/
theorem switch_cancel (aij air arj d si sj sr : Bool) :
    bxor (bxor (bxor aij (bxor si sj)) (bxor air (bxor si sr)))
      (bxor (bxor arj (bxor sr sj)) d) = bxor (bxor aij air) (bxor arj d) := by
  cases aij <;> cases air <;> cases arj <;> cases d <;> cases si <;> cases sj <;> cases sr <;> decide

/-- The homogeneous-pair fixed-pool counterexample: subtracting the two row equations. -/
theorem clone_subtract (b d c p q cross : Bool) :
    bxor (bxor cross (bxor (b && q) ((bxor d c) && p)))
      (bxor cross ((!b) && bxor p q)) =
    bxor (bxor p q) ((bxor (bxor b d) c) && p) := by
  cases b <;> cases d <;> cases c <;> cases p <;> cases q <;> cases cross <;> decide

theorem clone_if_free (p q : Bool) (h : bxor p q = true) : q = !p := by
  cases p <;> cases q <;> simp_all [bxor]

theorem clone_if_fixed (p q : Bool) (h : bxor (bxor p q) p = false) : q = false := by
  cases p <;> cases q <;> simp_all [bxor]

#print axioms par_append
#print axioms lift_even
#print axioms lift_unique
#print axioms dot_append_single
#print axioms dot_add
#print axioms restricted_row
#print axioms restricted_complement
#print axioms switch_cancel
#print axioms clone_subtract
#print axioms clone_if_free
#print axioms clone_if_fixed
end Agent102
