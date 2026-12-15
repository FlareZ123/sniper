import Std

def dot : List Nat -> List Nat -> Nat
  | [], _ => 0
  | a :: as, x :: xs => a * x + dot as xs
  | _ :: _, [] => 0

inductive CoeffLe : List Nat -> List Nat -> Prop
  | nil : CoeffLe [] []
  | cons {a b : Nat} {as bs : List Nat} : a <= b -> CoeffLe as bs -> CoeffLe (a :: as) (b :: bs)

structure Affine where
  base : Nat
  coeffs : List Nat

def Affine.eval (a : Affine) (x : List Nat) : Nat := a.base + dot a.coeffs x

def Affine.Dominates (a b : Affine) : Prop := b.base <= a.base /\ CoeffLe b.coeffs a.coeffs

theorem dot_mono_coeffs {a b x : List Nat} (h : CoeffLe a b) : dot a x <= dot b x := by
  induction h generalizing x with
  | nil => simp [dot]
  | @cons a b as bs hab htail ih =>
    cases x with
    | nil => simp [dot]
    | cons x xs =>
      simp only [dot]
      have hm : a * x <= b * x := Nat.mul_le_mul_right x hab
      exact Nat.add_le_add hm ih

theorem Affine.eval_mono {a b : Affine} {x : List Nat}
    (h : Affine.Dominates b a) : a.eval x <= b.eval x := by
  unfold Affine.Dominates at h
  unfold Affine.eval
  exact Nat.add_le_add h.1 (dot_mono_coeffs h.2)

theorem box_intersection_cover {m : Nat}
    (a b w : Fin m -> Affine) (x : List Nat) (y : Fin m -> Nat)
    (hcover : forall i, Affine.Dominates (w i) (a i) \/ Affine.Dominates (w i) (b i))
    (ha : forall i, y i <= (a i).eval x)
    (hb : forall i, y i <= (b i).eval x) :
    forall i, y i <= (w i).eval x := by
  intro i
  rcases hcover i with hwa | hwb
  · exact Nat.le_trans (ha i) (Affine.eval_mono hwa)
  · exact Nat.le_trans (hb i) (Affine.eval_mono hwb)
