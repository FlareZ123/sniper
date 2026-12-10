import Std

/-! Integrality and local convolution lifting for the normal-linear-support
regular inverse theorem. No assumptions about finite group characters are
encoded implicitly: the manuscript proves the group/action/Clifford bridge.
Here every path through an invariant order-p flag is modeled by its three
binary fiber types. The bound is universal, not a bounded case check. -/
namespace NormalLinearInverse89

structure Layer where
  full : Bool -- the target linear-character orbit has p lifts
  free : Bool -- the order-p subgroup acts freely on this twist point
  grows : Bool -- the K-orbit of this twist point grows by p
  grow_free : grows = true → free = true

def fullBit (l : Layer) : Nat := if l.full then 1 else 0
def growBit (l : Layer) : Nat := if l.grows then 1 else 0
def fixedBit (l : Layer) : Nat := if l.free then 0 else 1

def loss (l : Layer) : Nat :=
  if l.full then (if l.free then (if l.grows then 1 else 0) else 1) else 0

theorem local_loss_bounds (l : Layer) :
    loss l ≤ fullBit l ∧ loss l ≤ growBit l + fixedBit l := by
  cases l with
  | mk f b g h =>
    cases f <;> cases b <;> cases g <;> simp [loss, fullBit, growBit, fixedBit] at *

def total (f : Layer → Nat) (ls : List Layer) := (ls.map f).sum

theorem path_loss_bounds (ls : List Layer) :
    total loss ls ≤ total fullBit ls ∧
    total loss ls ≤ total growBit ls + total fixedBit ls := by
  induction ls with
  | nil => simp [total]
  | cons l ls ih =>
    have hl := local_loss_bounds l
    simp only [total, List.map_cons, List.sum_cons] at *
    omega

-- v is log_p of the target orbit size; v' is log_p of the selected
-- restriction orbit size; w is log_p of the degree of its constituent.
-- The sum of fixed layers is bounded by the linear-twist stabilizer exponent,
-- at most 2*w. Clifford multiplicity p^m has 2*m <= 2*u+v-v'.
theorem integral_exponent (ls : List Layer) (u v vp w m : Nat)
    (hv : total fullBit ls = v)
    (hvp : total growBit ls ≤ vp)
    (hw : total fixedBit ls ≤ 2*w)
    (hm : 2*m+vp ≤ 2*u+v) :
    total loss ls + m ≤ u+v+w := by
  have h := path_loss_bounds ls
  omega

theorem clifford_divisibility (p : Nat) (ls : List Layer) (u v vp w m : Nat)
    (hv : total fullBit ls = v)
    (hvp : total growBit ls ≤ vp)
    (hw : total fixedBit ls ≤ 2*w)
    (hm : 2*m+vp ≤ 2*u+v) :
    p^m ∣ p^(u+v+w-total loss ls) := by
  apply Nat.pow_dvd_pow
  have h := integral_exponent ls u v vp w m hv hvp hw hm
  omega

-- Each selected orbit contributes p^ell copies of one coefficient. In a
-- full-orbit layer a fixed twist point has p identical action terms; a
-- free point contributes exactly the selected K-orbit's lift multiplicity.
-- Singleton layers have ell=0. Thus removing zero terms, each local fiber
-- contributes precisely the former quotient coefficient.
structure Fiber where
  exponent : Nat
  ell : Nat
  fits : ell ≤ exponent

def fiberTerms (p : Nat) (f : Fiber) : List Nat :=
  List.replicate (p^f.ell) (p^(f.exponent-f.ell))

theorem sum_replicate_nat (n a : Nat) : (List.replicate n a).sum = n*a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ, ih, Nat.succ_mul, Nat.add_comm]

theorem fiber_sum (p : Nat) (f : Fiber) :
    (fiberTerms p f).sum = p^f.exponent := by
  rw [fiberTerms, sum_replicate_nat, ← Nat.pow_add]
  congr 1
  have hf := f.fits
  omega

theorem all_fibers_convolution (p : Nat) (fs : List Fiber) :
    (fs.flatMap (fiberTerms p)).sum = (fs.map (fun f => p^f.exponent)).sum := by
  induction fs with
  | nil => simp
  | cons f fs ih =>
    simp [List.flatMap_cons, List.sum_append, fiber_sum, ih]

-- A path's intermediate losses cannot exhaust the available exponent.
theorem loss_budget (ls : List Layer) (u v w : Nat)
    (h : total fullBit ls ≤ v) : total loss ls ≤ u+v+w := by
  have hh := (path_loss_bounds ls).1
  omega

-- A new full layer with ell=1 always has a p available if the total
-- planned number of full layers has not yet been reached.
theorem next_layer_budget (ls : List Layer) (l : Layer) (u v w : Nat)
    (h : total fullBit (l::ls) ≤ v) : loss l ≤ u+v+w-total loss ls := by
  have hh := loss_budget (l::ls) u v w h
  simp only [total, List.map_cons, List.sum_cons] at *
  omega

#print axioms local_loss_bounds
#print axioms path_loss_bounds
#print axioms integral_exponent
#print axioms clifford_divisibility
#print axioms sum_replicate_nat
#print axioms fiber_sum
#print axioms all_fibers_convolution
#print axioms loss_budget
#print axioms next_layer_budget
end NormalLinearInverse89
