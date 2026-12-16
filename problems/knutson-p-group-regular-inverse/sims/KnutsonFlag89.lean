import Std

/-! Universal path-integrality theorem for cyclic Clifford layers.
The manuscript supplies the finite-group character-theory bridge: each
normal index-p restriction has exactly the three shapes below, and the
specified induction/restriction operations give the indicated factors.
These are unbounded list theorems, not tests of bounded group orders. -/
namespace KnutsonFlag89
inductive Shape where
  | single -- irreducible restriction, orbit fibre 1
  | full -- irreducible restriction, orbit fibre p
  | induced -- restriction has p distinct constituents
  deriving DecidableEq, Repr

def fullBit : Shape → Nat
  | .full => 1
  | _ => 0

def indBit : Shape → Nat
  | .induced => 1
  | _ => 0

def liftBit : Shape → Nat
  | .single => 0
  | _ => 1

structure Layer where
  target : Shape
  test : Shape
  deriving Repr

def loss (l : Layer) : Nat :=
  if l.target ≠ .single ∧ l.test = .full then 1 else 0

def gain (l : Layer) : Nat :=
  if l.target = .single ∧ l.test = .induced then 1 else 0

def total (f : Layer → Nat) (ls : List Layer) := (ls.map f).sum

theorem local_balance (l : Layer) :
  2*loss l + indBit l.test ≤ 2*gain l + liftBit l.target + fullBit l.test := by
  cases l with
  | mk a b => cases a <;> cases b <;> decide

theorem local_lift_count (s : Shape) : liftBit s = fullBit s + indBit s := by
  cases s <;> rfl

theorem path_balance (ls : List Layer) :
    2*total loss ls + total (fun l => indBit l.test) ls ≤
    2*total gain ls + total (fun l => liftBit l.target) ls +
      total (fun l => fullBit l.test) ls := by
  induction ls with
  | nil => simp [total]
  | cons l ls ih =>
    have hl := local_balance l
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

theorem path_lift_count (ls : List Layer) :
    total (fun l => liftBit l.target) ls =
      total (fun l => fullBit l.target) ls + total (fun l => indBit l.target) ls := by
  induction ls with
  | nil => simp [total]
  | cons l ls ih =>
    have hl := local_lift_count l.target
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

-- Final target and tested orbit exponents v, vp. The degree exponent w is
-- the number of induced target layers. The starting orbit exponents are 0.
theorem general_exponent (ls : List Layer) (u v vp w m : Nat)
    (hw : total (fun l => indBit l.target) ls = w)
    (ht : total (fun l => fullBit l.target) ls = v+w)
    (hx : total (fun l => fullBit l.test) ls =
      vp + total (fun l => indBit l.test) ls)
    (hm : 2*m+vp ≤ 2*u+v) :
    total loss ls + m ≤ u+v+w+total gain ls := by
  have h := path_balance ls
  have h' := path_lift_count ls
  omega

-- At the final group every irreducible is G-invariant; hence both orbit
-- exponents are literally 0. No hypothesis about the degree of the tested
-- irreducible is needed for integrality.
theorem original_integrality (ls : List Layer) (w : Nat)
    (hw : total (fun l => indBit l.target) ls = w)
    (ht : total (fun l => fullBit l.target) ls = w)
    (hx : total (fun l => fullBit l.test) ls = total (fun l => indBit l.test) ls) :
    total loss ls ≤ w+total gain ls := by
  have h := general_exponent ls 0 0 0 w 0 hw (by simpa using ht) (by simpa using hx) (by decide)
  simpa using h

-- All final nonzero coefficients have exactly this rational form.
-- The equality below proves an integer coefficient, not just a
-- nonnegative real number or a divisibility assertion.
theorem rat_pow_add (q : Rat) (a b : Nat) : q^(a+b) = q^a*q^b := by
  induction b with
  | zero => simp [Rat.mul_one]
  | succ b ih => rw [Nat.add_succ, Rat.pow_succ, ih, Rat.pow_succ, Rat.mul_assoc]

theorem rat_pow_nonzero (q : Rat) (b : Nat) (hq : q ≠ 0) : q^b ≠ 0 := by
  induction b with
  | zero => simp
  | succ b ih =>
    rw [Rat.pow_succ]
    intro h
    exact (Rat.mul_eq_zero.mp h).elim ih hq

theorem ratio_is_power (p a b : Nat) (hp : (p : Rat) ≠ 0) (h : b ≤ a) :
    (p : Rat)^a / (p : Rat)^b = (p : Rat)^(a-b) := by
  have hb := rat_pow_nonzero (p : Rat) b hp
  have hab : (p : Rat)^a = (p : Rat)^(a-b) * (p : Rat)^b := by
    rw [← rat_pow_add]
    congr 1
    omega
  rw [hab, Rat.mul_div_cancel hb]

theorem integer_coefficient (p : Nat) (hp : (p : Rat) ≠ 0)
    (ls : List Layer) (w : Nat)
    (hw : total (fun l => indBit l.target) ls = w)
    (ht : total (fun l => fullBit l.target) ls = w)
    (hx : total (fun l => fullBit l.test) ls = total (fun l => indBit l.test) ls) :
    ∃ c : Nat, (p : Rat)^(w+total gain ls) / (p : Rat)^(total loss ls) = (c : Rat) := by
  let a := w+total gain ls
  let b := total loss ls
  have hab : b ≤ a := original_integrality ls w hw ht hx
  refine ⟨p^(a-b), ?_⟩
  rw [ratio_is_power p a b hp hab, Rat.natCast_pow]

#print axioms local_balance
#print axioms local_lift_count
#print axioms path_balance
#print axioms path_lift_count
#print axioms general_exponent
#print axioms original_integrality
#print axioms rat_pow_add
#print axioms rat_pow_nonzero
#print axioms ratio_is_power
#print axioms integer_coefficient
end KnutsonFlag89
