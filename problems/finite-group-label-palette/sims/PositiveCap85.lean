import Std

namespace PositiveCap85

def bit (b : Bool) : Nat := if b then 1 else 0
def bx (a b : Bool) : Bool := a != b

def color (B c0 f a : Bool) : Nat := bit (bx c0 f) + 2 * bit (bx B a)
def cap (B c0 t i : Bool) : Nat := (2 * bit B + 3 + 2 * bit (bx c0 t) + bit i) % 4

def hit (Bcap c0 t f B a : Bool) : Bool :=
  color B c0 f a == cap Bcap c0 t false ||
  color B c0 f a == cap Bcap c0 t true

-- The high bit of the actual residue, derived from the signed sum.
theorem actual_color (d r : Nat) (B c0 f a : Bool)
    (hd : d % 2 = 1) (hB : (d/2)%2 = bit B)
    (hs : ((if c0 then (-1 : Int) else 1) * (2*(r : Int)-(d : Int))) % 8 =
      (2*(bit f : Int)-1+4*(bit a : Int)) % 8) :
    (d/2+r)%4 = color B c0 f a := by
  cases B <;> cases c0 <;> cases f <;> cases a <;>
    simp [bit, color, bx] at * <;> omega

theorem exact_hit : ∀ Bcap c0 t f B a : Bool,
    hit Bcap c0 t f B a = true ↔ a = bx (bx (bx B Bcap) t) f := by decide

theorem inactive : ∀ Bcap c0 t f Bu Bw au aw : Bool,
    ∃ i : Bool, cap Bcap c0 t i ≠ color Bu c0 f au ∧
      cap Bcap c0 t i ≠ color Bw c0 f aw := by decide

theorem modeD : ∀ Bcap c0 t Bu Bw au aw : Bool,
    aw = bx (bx au Bu) Bw →
    ∃ i : Bool, cap Bcap c0 t i ≠ color Bu c0 true au ∧
      cap Bcap c0 t i ≠ color Bw c0 false aw := by decide

theorem modeA : ∀ Bcap c0 t Bu Bw au aw : Bool,
    t = bx (bx au Bu) Bcap →
    ∃ i : Bool, cap Bcap c0 t i ≠ color Bu c0 true au ∧
      cap Bcap c0 t i ≠ color Bw c0 false aw := by decide

theorem modeF : ∀ Bcap c0 t Bu Bw au aw : Bool,
    aw = bx true (bx (bx Bw Bcap) t) →
    ∃ i : Bool, cap Bcap c0 t i ≠ color Bu c0 true au ∧
      cap Bcap c0 t i ≠ color Bw c0 false aw := by decide

def spin (t : Bool) : Int := 2 * (bit t : Int)-1

theorem delete_positive_pair (a b : Int) (t : Bool) :
    (a-spin t)+(b-spin t)+2*spin t=a+b := by omega

def wireProper (a b c d e : Bool) : Bool :=
  (1+bit a+bit b != 1+bit b+bit c) &&
  (1+bit b+bit c != 1+bit c+bit d) &&
  (1+bit c+bit d != 1+bit d+bit e)

theorem wire_four_equal : ∀ a b c d e : Bool,
    wireProper a b c d e = true → a=e := by decide

theorem wire_four_lift : ∀ a b : Bool,
    wireProper a b (!a) (!b) a = true := by decide

-- A factor deficit is a multiple of four after doubling its even value.
theorem parity_deficit (eta : Int) (he : eta%2=0) (h : 2*eta > -4) :
    eta >= 0 := by omega

-- Both floor bounds on counted complement components translate by one
-- under increasing the boundary budget by three.
def tauBound (center : Bool) (d q lo : Int) : Int :=
  if center then (d+q)/3 else min ((d+q)/3)
    (1+(d-lo+q-(if lo=2 then 1 else 0))/3)

theorem tau_period (center : Bool) (d q lo : Int) :
    tauBound center (d+3) q lo = tauBound center d q lo + 1 := by
  cases center <;> simp [tauBound] <;> omega

theorem tau_mono (center : Bool) (d e q lo : Int) (h : d<=e) :
    tauBound center d q lo <= tauBound center e q lo := by
  cases center <;> simp [tauBound] <;> omega

-- If both degree-two terminals lie in the same shore of an otherwise
-- cubic bipartite graph, equality of the two shore degree sums is impossible.
theorem cubic_shore_impossible (A B : Nat) : 3*A ≠ 3*B+2 := by omega

end PositiveCap85

#print axioms PositiveCap85.actual_color
#print axioms PositiveCap85.exact_hit
#print axioms PositiveCap85.inactive
#print axioms PositiveCap85.modeD
#print axioms PositiveCap85.modeA
#print axioms PositiveCap85.modeF
#print axioms PositiveCap85.delete_positive_pair
#print axioms PositiveCap85.wire_four_equal
#print axioms PositiveCap85.wire_four_lift
#print axioms PositiveCap85.parity_deficit
#print axioms PositiveCap85.tau_period
#print axioms PositiveCap85.tau_mono
#print axioms PositiveCap85.cubic_shore_impossible
