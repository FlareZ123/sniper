import Std

set_option warningAsError true
set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace FrozenRoute21

-- Active tag multiplicities 1,2,2; the frozen hole is excluded.
def ports : List (Nat × Nat) := [(0,1),(0,2),(0,3),(0,4),(1,3),(1,4),(2,3),(2,4)]

def oppositeIncluded (m s : Nat) : Bool :=
  (List.range 8).all fun i =>
    let (a,b) := ports[i]!
    (s.testBit a == s.testBit b) || m.testBit i

def permitted (m : Nat) : Bool :=
  m == 255 || (List.range 30).any (fun s => oppositeIncluded m (s+1))

def shares (e f : Nat × Nat) : Bool :=
  e.1 == f.1 || e.1 == f.2 || e.2 == f.1 || e.2 == f.2

def validRoute (m : Nat) (r : List Nat) : Bool :=
  let ids := (List.range 8).filter (fun i => m.testBit i)
  r.length == 8 && ids.all (fun i =>
    let j := r[i]!
    ids.contains j && i != j && shares ports[i]! ports[j]!) &&
  ids.all (fun i => ids.all (fun j => i == j || r[i]! != r[j]!))

-- Certificate indexed by the eight-bit edge mask; 8 is an unused sentinel.
def routes : List (List Nat) := [
  [], [], [], [],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [2, 3, 1, 0, 8, 8, 8, 8],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [4, 2, 3, 1, 0, 8, 8, 8],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [5, 2, 3, 1, 8, 0, 8, 8],
  [], [4, 8, 8, 8, 5, 0, 8, 8], [], [1, 0, 8, 8, 5, 4, 8, 8],
  [], [5, 8, 4, 8, 2, 0, 8, 8], [], [4, 2, 1, 8, 5, 0, 8, 8],
  [], [4, 8, 8, 5, 0, 3, 8, 8], [], [4, 3, 8, 1, 5, 0, 8, 8],
  [], [3, 8, 4, 5, 2, 0, 8, 8], [8, 2, 4, 1, 5, 3, 8, 8], [4, 3, 1, 5, 2, 0, 8, 8],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [3, 6, 0, 2, 8, 8, 1, 8],
  [], [], [], [],
  [8, 8, 4, 8, 6, 8, 2, 8], [4, 8, 0, 8, 6, 8, 2, 8], [8, 6, 4, 8, 2, 8, 1, 8], [4, 6, 0, 8, 2, 8, 1, 8],
  [], [], [], [4, 3, 8, 0, 6, 8, 1, 8],
  [8, 8, 3, 2, 6, 8, 4, 8], [3, 8, 4, 0, 6, 8, 2, 8], [8, 3, 4, 2, 6, 8, 1, 8], [4, 3, 6, 0, 2, 8, 1, 8],
  [], [], [], [],
  [], [5, 8, 6, 8, 8, 0, 2, 8], [], [5, 2, 6, 8, 8, 0, 1, 8],
  [], [], [8, 6, 8, 5, 8, 3, 1, 8], [5, 6, 8, 0, 8, 3, 1, 8],
  [], [5, 8, 6, 0, 8, 3, 2, 8], [8, 2, 6, 5, 8, 3, 1, 8], [5, 2, 6, 0, 8, 3, 1, 8],
  [], [5, 8, 8, 8, 6, 0, 4, 8], [], [4, 6, 8, 8, 5, 0, 1, 8],
  [8, 8, 6, 8, 5, 4, 2, 8], [5, 8, 6, 8, 0, 4, 2, 8], [8, 2, 6, 8, 5, 4, 1, 8], [2, 6, 4, 8, 5, 0, 1, 8],
  [], [3, 8, 8, 5, 6, 0, 4, 8], [8, 3, 8, 5, 6, 4, 1, 8], [4, 6, 8, 0, 5, 3, 1, 8],
  [8, 8, 4, 5, 6, 3, 2, 8], [4, 8, 6, 5, 0, 3, 2, 8], [8, 3, 6, 2, 5, 4, 1, 8], [4, 2, 0, 5, 6, 3, 1, 8],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [],
  [], [], [], [3, 7, 0, 2, 8, 8, 8, 1],
  [], [], [], [],
  [], [], [8, 7, 4, 8, 2, 8, 8, 1], [4, 7, 0, 8, 2, 8, 8, 1],
  [], [4, 8, 8, 7, 0, 8, 8, 3], [], [4, 3, 8, 7, 0, 8, 8, 1],
  [], [2, 8, 4, 7, 0, 8, 8, 3], [8, 3, 4, 7, 2, 8, 8, 1], [4, 7, 3, 0, 2, 8, 8, 1],
  [], [], [], [],
  [], [], [], [5, 2, 0, 8, 8, 7, 8, 1],
  [8, 8, 8, 5, 8, 7, 8, 3], [5, 8, 8, 0, 8, 7, 8, 3], [8, 7, 8, 5, 8, 3, 8, 1], [5, 7, 8, 0, 8, 3, 8, 1],
  [8, 8, 3, 2, 8, 7, 8, 5], [5, 8, 0, 2, 8, 7, 8, 3], [8, 2, 3, 5, 8, 7, 8, 1], [5, 2, 3, 0, 8, 7, 8, 1],
  [], [4, 8, 8, 8, 0, 7, 8, 5], [], [4, 7, 8, 8, 5, 0, 8, 1],
  [], [2, 8, 4, 8, 0, 7, 8, 5], [8, 2, 4, 8, 5, 7, 8, 1], [2, 7, 4, 8, 5, 0, 8, 1],
  [8, 8, 8, 7, 5, 4, 8, 3], [4, 8, 8, 7, 5, 0, 8, 3], [8, 3, 8, 7, 5, 4, 8, 1], [4, 7, 8, 0, 5, 3, 8, 1],
  [8, 8, 4, 5, 2, 7, 8, 3], [2, 8, 4, 5, 0, 7, 8, 3], [8, 3, 4, 2, 5, 7, 8, 1], [4, 2, 0, 7, 5, 3, 8, 1],
  [], [], [8, 6, 8, 8, 8, 8, 7, 1], [1, 0, 8, 8, 8, 8, 7, 6],
  [], [], [8, 7, 6, 8, 8, 8, 2, 1], [2, 0, 6, 8, 8, 8, 7, 1],
  [], [], [8, 6, 8, 7, 8, 8, 1, 3], [3, 6, 8, 0, 8, 8, 7, 1],
  [], [2, 8, 6, 0, 8, 8, 7, 3], [8, 3, 6, 7, 8, 8, 2, 1], [3, 7, 6, 0, 8, 8, 2, 1],
  [], [], [8, 7, 8, 8, 6, 8, 4, 1], [4, 6, 8, 8, 0, 8, 7, 1],
  [8, 8, 4, 8, 2, 8, 7, 6], [2, 8, 4, 8, 0, 8, 7, 6], [8, 7, 4, 8, 6, 8, 2, 1], [4, 7, 6, 8, 0, 8, 2, 1],
  [], [4, 8, 8, 0, 6, 8, 7, 3], [8, 3, 8, 7, 6, 8, 4, 1], [3, 0, 8, 7, 6, 8, 4, 1],
  [8, 8, 4, 7, 6, 8, 2, 3], [2, 8, 0, 7, 6, 8, 4, 3], [8, 3, 4, 7, 6, 8, 2, 1], [4, 3, 6, 7, 0, 8, 2, 1],
  [], [], [8, 6, 8, 8, 8, 7, 1, 5], [5, 6, 8, 8, 8, 0, 7, 1],
  [], [2, 8, 6, 8, 8, 0, 7, 5], [8, 2, 6, 8, 8, 7, 1, 5], [5, 6, 0, 8, 8, 7, 2, 1],
  [8, 8, 8, 5, 8, 3, 7, 6], [3, 8, 8, 5, 8, 0, 7, 6], [8, 6, 8, 5, 8, 3, 7, 1], [5, 6, 8, 0, 8, 3, 7, 1],
  [8, 8, 6, 5, 8, 7, 2, 3], [5, 8, 6, 2, 8, 0, 7, 3], [8, 6, 3, 5, 8, 7, 2, 1], [3, 0, 6, 5, 8, 7, 2, 1],
  [], [4, 8, 8, 8, 6, 0, 7, 5], [8, 6, 8, 8, 5, 7, 4, 1], [5, 6, 8, 8, 0, 7, 4, 1],
  [8, 8, 6, 8, 2, 7, 4, 5], [2, 8, 6, 8, 0, 7, 4, 5], [8, 6, 4, 8, 5, 7, 2, 1], [4, 7, 6, 8, 5, 0, 2, 1],
  [8, 8, 8, 5, 6, 4, 7, 3], [4, 8, 8, 5, 6, 0, 7, 3], [8, 6, 8, 7, 5, 3, 4, 1], [3, 7, 8, 5, 6, 0, 4, 1],
  [8, 8, 6, 7, 5, 4, 2, 3], [5, 8, 6, 7, 2, 0, 4, 3], [8, 7, 3, 5, 6, 4, 2, 1], [5, 0, 3, 7, 6, 4, 2, 1]
]

theorem frozen_mask_certificate :
    (List.range 256).all (fun m => !permitted m || validRoute m routes[m]!) = true := by decide

/-- When all active holes have one sign, balance with a single frozen
    label implies that every active cross-tag pair is in range. -/
theorem all_nonnegative_pair (r f a b c d e : Int)
    (hf : -r <= f) (ha : 0 <= a) (hb : 0 <= b)
    (hc : 0 <= c) (hd : 0 <= d) (he : 0 <= e)
    (hs : f+a+b+c+d+e=0) : 0 <= a+b ∧ a+b <= r := by omega

theorem all_nonpositive_pair (r f a b c d e : Int)
    (hf : f <= r) (ha : a <= 0) (hb : b <= 0)
    (hc : c <= 0) (hd : d <= 0) (he : e <= 0)
    (hs : f+a+b+c+d+e=0) : -r <= a+b ∧ a+b <= 0 := by omega

/-- A frozen label is uniquely recovered as minus the sum of the five
    active holes. -/
theorem frozen_recovery (f a b c d e : Int)
    (h : f+a+b+c+d+e=0) : f = -(a+b+c+d+e) := by omega

inductive Coeff where | neg | zero | pos deriving DecidableEq

def v : Coeff → Int
  | .neg => -1
  | .zero => 0
  | .pos => 1

/-- Equal coefficients on the newest pair preserve the previous relation. -/
theorem equal_coeff_conservation (c : Coeff) (a b x y s : Int)
    (h : a+b=x+y) : s+v c*a+v c*b=s+v c*x+v c*y := by
  cases c <;> simp [v] <;> omega

/-- Unequal coefficients pin the remaining free coordinate of an exposed edge. -/
theorem unequal_coeff_pin (c d : Coeff) (x y x' y' : Int)
    (hcd : c ≠ d) (h : x+y=x'+y')
    (hs : v c*x+v d*y=v c*x'+v d*y') : x=x' ∧ y=y' := by
  cases c <;> cases d <;> simp_all [v] <;> omega

/-- A zero-sum relation in an old root with nonconstant coefficients gives
    at most one value of one coordinate when the other is fixed. -/
theorem root_coeff_pin (c d e : Coeff) (x y y' z z' : Int)
    (hne : d ≠ e) (h : x+y+z=0) (h' : x+y'+z'=0)
    (hs : v c*x+v d*y+v e*z=v c*x+v d*y'+v e*z') : y=y' ∧ z=z' := by
  apply unequal_coeff_pin d e y z y' z' hne (by omega)
  omega

/-- Cross-root invalidity is incompatible with a one-sign active sum. -/
theorem invalid_positive_cross (r f a b c d e : Int)
    (hf : -r<=f) (_ha : 0<a) (_hb : 0<b) (hc : 0<c)
    (hd : 0<d) (he : 0<e) (hs : f+a+b+c+d+e=0)
    (hab : r<a+b) : False := by omega

theorem invalid_negative_cross (r f a b c d e : Int)
    (hf : f<=r) (_ha : a<0) (_hb : b<0) (hc : c<0)
    (hd : d<0) (he : e<0) (hs : f+a+b+c+d+e=0)
    (hab : a+b < -r) : False := by omega

#print axioms frozen_mask_certificate
#print axioms all_nonnegative_pair
#print axioms all_nonpositive_pair
#print axioms frozen_recovery
#print axioms equal_coeff_conservation
#print axioms unequal_coeff_pin
#print axioms root_coeff_pin
#print axioms invalid_positive_cross
#print axioms invalid_negative_cross

end FrozenRoute21
