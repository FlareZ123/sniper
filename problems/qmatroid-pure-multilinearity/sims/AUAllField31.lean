import Std
open Lean.Grind

namespace AUAllField31

-- The three products over the remaining q-2 lines have signs as below.
-- The missing slopes therefore satisfy b = a*c, in every characteristic.
theorem missing_slope_product {K : Type} [Field K]
    (a b c p0 p1 p2 : K)
    (h0 : a*p0 = -1) (h1 : b*p1 = -1) (h2 : c*p2 = -1)
    (hp : p1 = -(p0*p2)) : b = a*c := by
  have hn : p1 ≠ 0 := by
    intro h
    have he : (0:K) = -1 := by rw [h] at h1; grind
    grind
  have he : (a*c)*p1 = -1 := by
    rw [hp]
    grind
  grind

-- P and Q need not be additive maps. Exact commutation and the pointwise
-- relation Q=I+P imply the orbit recurrence after every linear row map.
def iter {S : Type} (f : S -> S) : Nat -> S -> S
  | 0 => id
  | n+1 => fun x => f (iter f n x)

theorem iter_commute {S : Type} (P Q : S -> S)
    (hc : forall x, P (Q x) = Q (P x)) (b : Nat) (x : S) :
    P (iter Q b x) = iter Q b (P x) := by
  induction b with
  | zero => rfl
  | succ b ih => simp only [iter, hc, ih]

theorem orbit_recurrence {S V : Type} [Add V]
    (P Q : S -> S) (v : S -> V)
    (hc : forall x, P (Q x) = Q (P x))
    (hq : forall x, v (Q x) = v x + v (P x))
    (a b : Nat) (x : S) :
    v (iter Q (b+1) (iter P a x)) =
      v (iter Q b (iter P a x)) + v (iter Q b (iter P (a+1) x)) := by
  change v (Q (iter Q b (iter P a x))) = _
  rw [hq, iter_commute P Q hc]
  rfl

-- Two commuting differences, with coefficients in a commutative ring.
def da {R : Type} [Sub R] (g : Nat -> Nat -> R) (a b : Nat) := g (a+1) b - g a b
def db {R : Type} [Sub R] (g : Nat -> Nat -> R) (a b : Nat) := g a (b+1) - g a b

theorem diff_comm {R : Type} [CommRing R] (g : Nat -> Nat -> R) :
    da (db g) = db (da g) := by
  funext a b
  unfold da db
  grind

theorem da_scale {R : Type} [CommRing R] (k : R) (g : Nat -> Nat -> R) :
    da (fun a b => k * g a b) = fun a b => k * da g a b := by
  funext a b
  unfold da
  grind

theorem db_scale {R : Type} [CommRing R] (k : R) (g : Nat -> Nat -> R) :
    db (fun a b => k * g a b) = fun a b => k * db g a b := by
  funext a b
  unfold db
  grind

def ida {R : Type} [Sub R] (g : Nat -> Nat -> R) : Nat -> Nat -> Nat -> R
  | 0 => g
  | n+1 => da (ida g n)

def idb {R : Type} [Sub R] (g : Nat -> Nat -> R) : Nat -> Nat -> Nat -> R
  | 0 => g
  | n+1 => db (idb g n)

theorem db_ida {R : Type} [CommRing R] (g : Nat -> Nat -> R) (n : Nat) :
    db (ida g n) = ida (db g) n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [ida]; rw [<-diff_comm, ih]

theorem ida_scale {R : Type} [CommRing R] (k : R) (g : Nat -> Nat -> R) (n : Nat) :
    ida (fun a b => k * g a b) n = fun a b => k * ida g n a b := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [ida]; rw [ih, da_scale]

theorem ida_add {R : Type} [CommRing R] (g : Nat -> Nat -> R) (m n : Nat) :
    ida (ida g m) n = ida g (m+n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change da (ida (ida g m) n) = da (ida g (m+n))
    rw [ih]

theorem propagate_balance {R : Type} [CommRing R] (g : Nat -> Nat -> R) (eta : R)
    (h : db g = fun a b => eta * da g a b) (j : Nat) :
    idb g j = fun a b => eta^j * ida g j a b := by
  induction j with
  | zero =>
    funext a b
    change g a b = eta^0 * g a b
    grind
  | succ j ih =>
    simp only [idb, ida]
    rw [ih, db_scale, db_ida, h, ida_scale]
    funext a b
    have he : ida (da g) j = da (ida g j) := by
      change ida (ida g 1) j = ida g (j+1)
      rw [ida_add, Nat.add_comm]
    rw [he]
    grind

-- Any additive coefficient functional with ell(x-y)=ell(x)-ell(y).
theorem trace_da_zero {R F : Type} [CommRing R] [CommRing F]
    (ell : R -> F) (hs : forall x y, ell (x-y) = ell x - ell y)
    (g : Nat -> Nat -> R) (ht : forall a b, ell (g a b) = 0) (n a b : Nat) :
    ell (ida g n a b) = 0 := by
  induction n generalizing a with
  | zero => exact ht a b
  | succ n ih => simp only [ida, da, hs, ih]; grind

theorem trace_db_zero {R F : Type} [CommRing R] [CommRing F]
    (ell : R -> F) (hs : forall x y, ell (x-y) = ell x - ell y)
    (g : Nat -> Nat -> R) (ht : forall a b, ell (g a b) = 0) (n a b : Nat) :
    ell (idb g n a b) = 0 := by
  induction n generalizing b with
  | zero => exact ht a b
  | succ n ih => simp only [idb, db, hs, ih]; grind

-- Main interpolation: no finiteness, semisimplicity, or field assumption
-- on R. The separating hypothesis is exactly the coefficient pairing
-- of a monogenic cyclic algebra of dimension D+1.
theorem trace_nilpotence {R F : Type} [CommRing R] [CommRing F]
    (ell : R -> F) (hs : forall x y, ell (x-y) = ell x - ell y)
    (g : Nat -> Nat -> R) (eta : R) (D : Nat)
    (h : db g = fun a b => eta * da g a b)
    (ht : forall a b, ell (g a b) = 0)
    (sep : forall x, (forall j, j <= D -> ell (eta^j*x) = 0) -> x=0) :
    forall a b, ida g D a b = 0 := by
  intro a b
  apply sep
  intro j hj
  have htj : forall a b, ell (eta^j * ida g j a b) = 0 := by
    intro a b
    have hz := trace_db_zero ell hs g ht j a b
    rw [propagate_balance g eta h j] at hz
    exact hz
  have hz := trace_da_zero ell hs (fun a b => eta^j * ida g j a b) htj (D-j) a b
  rw [ida_scale, ida_add] at hz
  have he : j+(D-j)=D := by omega
  rwa [he] at hz

#print axioms missing_slope_product
#print axioms orbit_recurrence
#print axioms propagate_balance
#print axioms trace_nilpotence
end AUAllField31
