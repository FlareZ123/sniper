import Std

namespace AnchorShear35

def add (a b : Bool) : Bool := a != b

def mul (a b : Bool) : Bool := a && b

-- A Boolean calculation underlying q(Tx)=q(x)+f(x)g(x)+(q(w)+c)f(x).
theorem quadraticShear (q f g qw c : Bool) :
    add (add q (mul f qw)) (mul f (add g (mul c f))) =
      add (add q (mul f g)) (mul (add qw c) f) := by
  cases q <;> cases f <;> cases g <;> cases qw <;> cases c <;> decide

theorem polarShear (b f1 f2 g1 g2 c : Bool) :
    add (add b (mul f2 (add g1 (mul c f1))))
        (mul f1 (add g2 (mul c f2))) =
      add (add b (mul f2 g1)) (mul f1 g2) := by
  cases b <;> cases f1 <;> cases f2 <;> cases g1 <;> cases g2 <;> cases c <;> decide

-- q restricted to K is f; its transported value is zero exactly at qw+c=1.
theorem cancellation (f qw c : Bool) :
    add f (mul (add qw c) f) = mul (not (add qw c)) f := by
  cases f <;> cases qw <;> cases c <;> decide

theorem cancellationAtAnchor (qw c : Bool) :
    (add true (mul (add qw c) true) = false) ↔ add qw c = true := by
  cases qw <;> cases c <;> decide

-- Coordinatewise involution, when f(w)=0.
theorem involutionCoordinate (x fx w : Bool) :
    add (add x (mul fx w)) (mul fx w) = x := by
  cases x <;> cases fx <;> cases w <;> decide

-- Identity for the descended norm and all of the toggled basis norms.
theorem descendedToggle (q f g qw c : Bool) (hc : add qw c = true) :
    add (add (add q (mul f qw)) (mul f (add g (mul c f)))) f =
      add q (mul f g) := by
  cases q <;> cases f <;> cases g <;> cases qw <;> cases c <;> simp [add, mul] at hc ⊢

-- If the corresponding row of X has exactly two ones, its overlap with a row of M
-- is odd iff exactly one of the two entries of M is one.
theorem twoSupport (a b : Bool) : add a b = true ↔ a ≠ b := by
  cases a <;> cases b <;> decide

#print axioms quadraticShear
#print axioms polarShear
#print axioms cancellation
#print axioms cancellationAtAnchor
#print axioms involutionCoordinate
#print axioms descendedToggle
#print axioms twoSupport
end AnchorShear35
