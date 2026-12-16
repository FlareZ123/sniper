import Std

/-! Independent coefficient-removal formalization for finite additive groups.
`sub x u` is target translation by -u. No group axioms are hidden in the
counting recurrence; the exact relationship with addition is explicit. -/
namespace DesignStrength18

abbrev Coeff (G : Type) := Nat → G → Int

def subsets {G : Type} : List G → List (List G)
  | [] => [[]]
  | u :: us => subsets us ++ (subsets us).map (fun a => u :: a)

def sumGroup {G : Type} (zero : G) (add : G → G → G) : List G → G
  | [] => zero
  | u :: us => add u (sumGroup zero add us)

def literalCount {G : Type} [DecidableEq G] (zero : G) (add : G → G → G)
    (us : List G) (k : Nat) (x : G) : Int :=
  ((subsets us).countP (fun t => decide (t.length = k ∧ sumGroup zero add t = x)) : Nat)

def insertFactor {G : Type} (sub : G → G → G) (u : G) (f : Coeff G) : Coeff G
  | 0, x => f 0 x
  | k+1, x => f (k+1) x + f k (sub x u)

def removeFactor {G : Type} (sub : G → G → G) (u : G) (f : Coeff G) : Coeff G
  | 0, x => f 0 x
  | k+1, x => f (k+1) x - removeFactor sub u f k (sub x u)

theorem literal_insert {G : Type} [DecidableEq G] (zero : G) (add sub : G → G → G)
    (h : ∀ u v x, add u v = x ↔ v = sub x u) (u : G) (us : List G)
    (k : Nat) (x : G) :
    literalCount zero add (u :: us) k x = insertFactor sub u (literalCount zero add us) k x := by
  cases k with
  | zero => simp [literalCount, subsets, List.countP_append, List.countP_map, insertFactor, Function.comp_def]
  | succ k => simp [literalCount, subsets, List.countP_append, List.countP_map, insertFactor, sumGroup, h, Function.comp_def]

theorem removal_inverse {G : Type} (sub : G → G → G) (u : G) (f : Coeff G)
    (k : Nat) (x : G) : removeFactor sub u (insertFactor sub u f) k x = f k x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => simp [removeFactor, insertFactor, ih]

theorem literal_remove {G : Type} [DecidableEq G] (zero : G) (add sub : G → G → G)
    (h : ∀ u v x, add u v = x ↔ v = sub x u) (u : G) (us : List G)
    (k : Nat) (x : G) :
    removeFactor sub u (literalCount zero add (u :: us)) k x = literalCount zero add us k x := by
  have he : literalCount zero add (u :: us) = insertFactor sub u (literalCount zero add us) := by
    funext j y
    exact literal_insert zero add sub h u us j y
  rw [he]
  exact removal_inverse sub u _ k x

-- The coefficient of a block forced to contain u is exactly the complement
-- coefficient with one lower degree and translated target.
def forceFactor {G : Type} (sub : G → G → G) (u : G) (f : Coeff G) : Coeff G
  | 0, _ => 0
  | k+1, x => removeFactor sub u f k (sub x u)

theorem force_insert {G : Type} (sub : G → G → G) (u : G) (f : Coeff G)
    (k : Nat) (x : G) : forceFactor sub u (insertFactor sub u f) (k+1) x = f k (sub x u) :=
  removal_inverse sub u f k (sub x u)

-- Literal forced-head counting, independently of any generating-function
-- interpretation. For a duplicate-free universe each enumerated list
-- corresponds to one subset.
def literalContainingHead {G : Type} [DecidableEq G] (zero : G) (add : G → G → G)
    (u : G) (us : List G) (k : Nat) (x : G) : Int :=
  (((subsets us).map (fun a => u :: a)).countP
    (fun t => decide (t.length = k ∧ sumGroup zero add t = x)) : Nat)

theorem literal_force {G : Type} [DecidableEq G] (zero : G) (add sub : G → G → G)
    (h : ∀ u v x, add u v = x ↔ v = sub x u) (u : G) (us : List G)
    (k : Nat) (x : G) :
    forceFactor sub u (literalCount zero add (u :: us)) k x =
      literalContainingHead zero add u us k x := by
  cases k with
  | zero => simp [forceFactor, literalContainingHead, List.countP_map, Function.comp_def]
  | succ k => simp [forceFactor, literal_remove zero add sub h, literalContainingHead,
      literalCount, List.countP_map, Function.comp_def, sumGroup, h]

-- Translation iteration and the alternating geometric expansion.
def iterSub {G : Type} (sub : G → G → G) (u : G) : Nat → G → G
  | 0, x => x
  | j+1, x => iterSub sub u j (sub x u)

-- Shift operator (the monomial z[u]) and finite geometric inverse.
def shift {G : Type} (sub : G → G → G) (u : G) (f : Coeff G) : Coeff G
  | 0, _ => 0
  | k+1, x => f k (sub x u)

def shiftPow {G : Type} (sub : G → G → G) (u : G) (f : Coeff G) : Nat → Coeff G
  | 0 => f
  | n+1 => shift sub u (shiftPow sub u f n)

def geom {G : Type} (sub : G → G → G) (u : G) (f : Coeff G) : Nat → Coeff G
  | 0 => fun _ _ => 0
  | n+1 => fun k x => f k x - shift sub u (geom sub u f n) k x

def sign : Nat → Int
  | 0 => 1
  | n+1 => -sign n

theorem geom_telescopes {G : Type} (sub : G → G → G) (u : G) (f : Coeff G)
    (n k : Nat) (x : G) :
    insertFactor sub u (geom sub u f n) k x = f k x - sign n * shiftPow sub u f n k x := by
  induction n generalizing k x with
  | zero => cases k <;> simp [insertFactor, geom, shiftPow, sign]
  | succ n ih =>
    cases k with
    | zero => simp [insertFactor, geom, shift, shiftPow]
    | succ k =>
      have hn := ih k (sub x u)
      cases k with
      | zero => simp [insertFactor, geom, shift, shiftPow, sign, Int.neg_mul] at hn ⊢; omega
      | succ k => simp [insertFactor, geom, shift, shiftPow, sign, Int.neg_mul] at hn ⊢; omega

theorem shiftPow_eval {G : Type} (sub : G → G → G) (u : G) (f : Coeff G)
    (n k : Nat) (x : G) :
    shiftPow sub u f n k x = if n ≤ k then f (k-n) (iterSub sub u n x) else 0 := by
  induction n generalizing k x with
  | zero => simp [shiftPow, iterSub]
  | succ n ih => cases k with
    | zero => simp [shiftPow, shift]
    | succ k => simp [shiftPow, shift, ih, iterSub, Nat.succ_le_succ_iff, Nat.succ_sub_succ_eq_sub]

theorem sign_odd (a : Nat) : sign (2*a+1) = -1 := by
  have he : ∀ a : Nat, sign (2*a) = 1 := by
    intro a
    induction a with
    | zero => rfl
    | succ a ih => rw [show 2*(a+1) = 2*a+1+1 by omega]; simp [sign, ih]
  simp [sign, he]

def periodFactor {G : Type} (p : Nat) (f : Coeff G) : Coeff G :=
  fun k x => f k x + if p ≤ k then f (k-p) x else 0

-- Exact algebraic form of the odd-p finite residue expansion, with the
-- exponent-p translation property explicitly required, not assumed silently.
theorem periodic_removal {G : Type} (sub : G → G → G) (u : G) (f : Coeff G)
    (a : Nat) (hper : ∀ x, iterSub sub u (2*a+1) x = x) (k : Nat) (x : G) :
    removeFactor sub u (periodFactor (2*a+1) f) k x = geom sub u f (2*a+1) k x := by
  have he : insertFactor sub u (geom sub u f (2*a+1)) = periodFactor (2*a+1) f := by
    funext j y
    rw [geom_telescopes, shiftPow_eval, sign_odd, hper]
    simp [periodFactor]
  rw [← he]
  exact removal_inverse sub u _ k x

-- Linearity and uniform-part cancellation for arbitrarily many forced points.
def plus {G : Type} (f g : Coeff G) : Coeff G := fun k x => f k x + g k x

def uniform {G : Type} (c : Nat → Int) : Coeff G := fun k _ => c k

theorem removal_add {G : Type} (sub : G → G → G) (u : G) (f g : Coeff G)
    (k : Nat) (x : G) : removeFactor sub u (plus f g) k x =
      removeFactor sub u f k x + removeFactor sub u g k x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => simp [removeFactor, plus, ih]; omega

theorem force_add {G : Type} (sub : G → G → G) (u : G) (f g : Coeff G)
    (k : Nat) (x : G) : forceFactor sub u (plus f g) k x =
      forceFactor sub u f k x + forceFactor sub u g k x := by
  cases k <;> simp [forceFactor, removal_add]

def removeUniform (c : Nat → Int) : Nat → Int
  | 0 => c 0
  | k+1 => c (k+1) - removeUniform c k

def forceUniform (c : Nat → Int) : Nat → Int
  | 0 => 0
  | k+1 => removeUniform c k

theorem removal_uniform {G : Type} (sub : G → G → G) (u : G) (c : Nat → Int)
    (k : Nat) (x : G) : removeFactor sub u (uniform c) k x = removeUniform c k := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih => simp [removeFactor, removeUniform, uniform, ih]

theorem force_uniform {G : Type} (sub : G → G → G) (u : G) (c : Nat → Int)
    (k : Nat) (x : G) : forceFactor sub u (uniform c) k x = forceUniform c k := by
  cases k <;> simp [forceFactor, forceUniform, removal_uniform]

def forceAll {G : Type} (sub : G → G → G) (f : Coeff G) : List G → Coeff G
  | [] => f
  | u :: us => forceAll sub (forceFactor sub u f) us

def uniformAll (c : Nat → Int) : Nat → Nat → Int
  | 0 => c
  | n+1 => uniformAll (forceUniform c) n

theorem forceAll_uniform {G : Type} (sub : G → G → G) (c : Nat → Int)
    (us : List G) (k : Nat) (x : G) :
    forceAll sub (uniform c) us k x = uniformAll c us.length k := by
  induction us generalizing c with
  | nil => rfl
  | cons u us ih =>
    have he : forceFactor sub u (uniform c) = uniform (forceUniform c) := by
      funext j y
      exact force_uniform sub u c j y
    simp only [forceAll, he, List.length_cons, uniformAll]
    exact ih (forceUniform c)

theorem forceAll_add {G : Type} (sub : G → G → G) (f g : Coeff G)
    (us : List G) (k : Nat) (x : G) :
    forceAll sub (plus f g) us k x =
      forceAll sub f us k x + forceAll sub g us k x := by
  induction us generalizing f g with
  | nil => rfl
  | cons u us ih =>
    have he : forceFactor sub u (plus f g) = plus (forceFactor sub u f) (forceFactor sub u g) := by
      funext j y
      exact force_add sub u f g j y
    simp only [forceAll, he]
    exact ih (forceFactor sub u f) (forceFactor sub u g)

theorem equal_size_uniform_cancels {G : Type} (sub : G → G → G) (c : Nat → Int)
    (f : Coeff G) (us vs : List G) (h : us.length = vs.length) (k : Nat) (x : G) :
    forceAll sub (plus (uniform c) f) us k x - forceAll sub (plus (uniform c) f) vs k x =
      forceAll sub f us k x - forceAll sub f vs k x := by
  rw [forceAll_add, forceAll_add, forceAll_uniform, forceAll_uniform, h]
  omega

#print axioms literal_insert
#print axioms removal_inverse
#print axioms literal_remove
#print axioms force_insert
#print axioms literal_force
#print axioms geom_telescopes
#print axioms shiftPow_eval
#print axioms sign_odd
#print axioms periodic_removal
#print axioms forceAll_uniform
#print axioms forceAll_add
#print axioms equal_size_uniform_cancels
end DesignStrength18
