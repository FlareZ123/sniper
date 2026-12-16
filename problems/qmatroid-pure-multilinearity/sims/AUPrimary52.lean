import Std

/-! Abstract operator core of binary almost-uniform head transport.
The spaces can be function spaces on the unit group of a cyclic algebra.
No finite-field or q-matroid library is assumed. The analytic manuscript
identifies the hypotheses with the incidence and coefficient pairing. -/
namespace AUPrimary52
open Lean.Grind

class BinaryAdd (V : Type u) extends AddCommMonoid V where
  add_self : ∀ a : V, a + a = 0

variable {V : Type u} {W : Type v} [BinaryAdd V] [BinaryAdd W]

@[simp] theorem bz (a : V) : a + 0 = a := AddCommMonoid.add_zero a
@[simp] theorem zb (a : V) : 0 + a = a := by
  rw [AddCommMonoid.add_comm, bz]
@[simp] theorem bb (a : V) : a + a = 0 := BinaryAdd.add_self a

theorem shuffle (a b c d : V) : (a+b)+(c+d) = (a+c)+(b+d) := by
  rw [AddCommMonoid.add_assoc, ← AddCommMonoid.add_assoc b c d,
    AddCommMonoid.add_comm b c, AddCommMonoid.add_assoc c b d,
    ← AddCommMonoid.add_assoc a c (b+d)]

theorem cancel_middle (a b c : V) : (a+b)+(b+c) = a+c := by
  rw [AddCommMonoid.add_assoc, ← AddCommMonoid.add_assoc b b c, bb, zb]

structure Lin (V : Type u) (W : Type v) [BinaryAdd V] [BinaryAdd W] where
  f : V → W
  zero : f 0 = 0
  add : ∀ a b, f (a+b) = f a + f b

instance : CoeFun (Lin V W) (fun _ => V → W) := ⟨Lin.f⟩

@[simp] theorem Lin.map_zero (F : Lin V W) : F 0 = 0 := F.zero
@[simp] theorem Lin.map_add (F : Lin V W) (a b : V) : F (a+b) = F a + F b := F.add a b

variable {Z : Type w} [BinaryAdd Z]

def Lin.comp (F : Lin W Z) (G : Lin V W) : Lin V Z :=
  ⟨fun x => F (G x), by simp, fun a b => by simp⟩

def Lin.sum (F G : Lin V W) : Lin V W :=
  ⟨fun x => F x + G x, by simp, fun a b => by simp [shuffle]⟩

def Lin.ident : Lin V V := ⟨id, rfl, fun _ _ => rfl⟩

@[simp] theorem comp_apply (F : Lin W Z) (G : Lin V W) (x : V) : F.comp G x = F (G x) := rfl
@[simp] theorem sum_apply (F G : Lin V W) (x : V) : F.sum G x = F x + G x := rfl
@[simp] theorem ident_apply (x : V) : (Lin.ident : Lin V V) x = x := rfl

def Com (P Q : Lin V V) : Prop := ∀ x, P (Q x) = Q (P x)

def Lin.pow (F : Lin V V) : Nat → Lin V V
  | 0 => Lin.ident
  | n+1 => F.comp (F.pow n)

@[simp] theorem pow_zero (F : Lin V V) (x : V) : F.pow 0 x = x := rfl
@[simp] theorem pow_succ (F : Lin V V) (n : Nat) (x : V) : F.pow (n+1) x = F (F.pow n x) := rfl

theorem com_symm {F G : Lin V V} (h : Com F G) : Com G F := fun x => (h x).symm

theorem com_self (F : Lin V V) : Com F F := fun _ => rfl

theorem com_sum_right {F G H : Lin V V} (fg : Com F G) (fh : Com F H) : Com F (G.sum H) := by
  intro x; simp [fg x, fh x]

theorem com_ident (F : Lin V V) : Com F Lin.ident := fun _ => rfl

theorem com_pow {F G : Lin V V} (h : Com F G) (n : Nat) : Com F (G.pow n) := by
  intro x
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [pow_succ]
    rw [h (G.pow n x), ih]

theorem com_pow_pow {F G : Lin V V} (h : Com F G) (n m : Nat) : Com (F.pow n) (G.pow m) :=
  com_symm (com_pow (com_symm (com_pow h m)) n)

theorem pow_add (F : Lin V V) (a b : Nat) (x : V) : F.pow (a+b) x = F.pow a (F.pow b x) := by
  induction a with
  | zero => simp
  | succ a ih => rw [Nat.succ_add, pow_succ, pow_succ, ih]

theorem square_sum {F G : Lin V V} (h : Com F G) (x : V) :
    (F.sum G).pow 2 x = F.pow 2 x + G.pow 2 x := by
  simp only [pow_succ, pow_zero, sum_apply, Lin.map_add]
  rw [h, cancel_middle]

theorem pow_two_sum {F G : Lin V V} (h : Com F G) (k : Nat) (x : V) :
    (F.sum G).pow (2^k) x = F.pow (2^k) x + G.pow (2^k) x := by
  induction k generalizing x with
  | zero => rfl
  | succ k ih =>
    rw [Nat.pow_succ, Nat.mul_two, pow_add, pow_add, pow_add, ih, ih]
    simp only [Lin.map_add]
    rw [com_pow_pow h (2^k) (2^k), cancel_middle]

theorem pow_ident (n : Nat) (x : V) : (Lin.ident : Lin V V).pow n x = x := by
  induction n with
  | zero => rfl
  | succ n ih => simpa only [pow_succ, ident_apply] using ih

/-- Intertwining of a trace map with a shift propagates to all iterates. -/
theorem trace_pow (ell : Lin V W) (D : Lin V V) (D' : Lin W W)
    (h : ∀ x, ell (D x) = D' (ell x)) (n : Nat) (x : V) :
    ell (D.pow n x) = D'.pow n (ell x) := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [pow_succ, h, ih]

/-- If E and M commute, and D and M commute, then Ef=MDf yields
    E^j f = M^j D^j f. -/
theorem transport_iter (E M D : Lin V V) (em : Com E M) (ed : Com E D)
    (md : Com M D) (f : V) (h : E f = M (D f)) (j : Nat) :
    E.pow j f = M.pow j (D.pow j f) := by
  induction j with
  | zero => rfl
  | succ j ih =>
    simp only [pow_succ, ih]
    rw [com_pow em j, com_pow ed j, h]
    rw [com_symm (com_pow md j), com_symm (com_pow (com_self M) j),
      com_symm (com_pow (com_self D) j)]

/-- Abstract nilpotence from a separating coefficient pairing. Here the trace
    and D,E shifts act on different binary additive spaces. -/
theorem transport_nilpotent (E M D : Lin V V) (E' D' : Lin W W)
    (ell : Lin V W) (em : Com E M) (ed : Com E D) (md : Com M D)
    (te : ∀ x, ell (E x) = E' (ell x))
    (td : ∀ x, ell (D x) = D' (ell x))
    (r : Nat) (sep : ∀ x : V, (∀ j, j < r → ell (M.pow j x) = 0) → x = 0)
    (f : V) (h : E f = M (D f)) (tr : ell f = 0) :
    D.pow r f = 0 := by
  apply sep
  intro j hj
  have tracej : ell (M.pow j (D.pow j f)) = 0 := by
    rw [← transport_iter E M D em ed md f h j, trace_pow ell E E' te, tr]
    exact Lin.map_zero _
  have split : r = (r-j)+j := by omega
  have pd : D.pow r f = D.pow (r-j) (D.pow j f) := by
    calc
      _ = D.pow ((r-j)+j) f := congrArg (fun n => D.pow n f) split
      _ = _ := pow_add D (r-j) j f
  rw [pd, com_pow_pow md j (r-j), trace_pow ell D D' td, tracej]
  exact Lin.map_zero _

/-- Main binary transport theorem: let E=I+Q and D=P+Q be the
    commuting shift differences. Under the separating trace constraints,
    f is fixed by both shifts raised to any power of two at least r. -/
theorem binary_transport (P Q M : Lin V V) (P' Q' : Lin W W)
    (pq : Com P Q) (mp : Com M P) (mq : Com M Q)
    (ell : Lin V W)
    (tp : ∀ x, ell (P x) = P' (ell x))
    (tq : ∀ x, ell (Q x) = Q' (ell x))
    (r k : Nat) (rk : r ≤ 2^k)
    (sep : ∀ x : V, (∀ j, j < r → ell (M.pow j x) = 0) → x = 0)
    (f : V) (h : Lin.ident.sum Q f = M (P.sum Q f)) (tr : ell f = 0) :
    P.pow (2^k) f = f ∧ Q.pow (2^k) f = f := by
  let E := (Lin.ident : Lin V V).sum Q
  let D := P.sum Q
  let E' := (Lin.ident : Lin W W).sum Q'
  let D' := P'.sum Q'
  have em : Com E M := com_symm (com_sum_right (com_ident M) mq)
  have ed : Com E D := com_sum_right
    (com_symm (com_sum_right (com_ident P) pq))
    (com_symm (com_sum_right (com_ident Q) (com_self Q)))
  have md : Com M D := com_sum_right mp mq
  have te : ∀ x, ell (E x) = E' (ell x) := by intro x; simp [E,E',tq]
  have td : ∀ x, ell (D x) = D' (ell x) := by intro x; simp [D,D',tp,tq]
  have nil : D.pow r f = 0 := transport_nilpotent E M D E' D' ell em ed md te td r sep f h tr
  have nL : D.pow (2^k) f = 0 := by
    have split : 2^k = (2^k-r)+r := by omega
    rw [split, pow_add, nil]
    exact Lin.map_zero _
  have eL : E.pow (2^k) f = 0 := by
    rw [transport_iter E M D em ed md f h, nL]
    exact Lin.map_zero _
  have dq : P.pow (2^k) f + Q.pow (2^k) f = 0 := by
    rw [← pow_two_sum pq]; exact nL
  have eq : f + Q.pow (2^k) f = 0 := by
    have ee := pow_two_sum (com_symm (com_ident Q)) k f
    rw [pow_ident] at ee
    rw [← ee]; exact eL
  have cancel {a b : V} (hab : a+b=0) : a=b := by
    calc
      a = a + (b+b) := by simp
      _ = (a+b)+b := (AddCommMonoid.add_assoc a b b).symm
      _ = b := by rw [hab, zb]
  exact ⟨(cancel dq).trans (cancel eq).symm, (cancel eq).symm⟩

#print axioms binary_transport
#print axioms transport_nilpotent
end AUPrimary52
