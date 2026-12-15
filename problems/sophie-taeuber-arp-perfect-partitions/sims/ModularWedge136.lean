import Lean

namespace ModularWedge136

-- The root solver is algebraically equivalent to the literal mass equation.
theorem top_root (zp z q p k : Int) :
    k = (zp-z)*(zp+z-2*q)-p*p ↔
    (z-q)*(z-q) = (zp-q)*(zp-q)-p*p-k := by
  constructor <;> intro H <;> grind

theorem lower_root (xn pn c y p k : Int) :
    k = 2*(xn-pn+c)*y-c*c-p*p ↔
    (y-c)*(y-c) = y*y+2*y*(xn-pn)-p*p-k := by
  constructor <;> intro H <;> grind

-- A rank certificate bounds arbitrary paths, without assuming distinct states.
theorem rank_path (r : Nat → Nat) (m : Nat)
    (H : ∀ i, i<m → r i < r (i+1)) : r 0 + m ≤ r m := by
  induction m with
  | zero => omega
  | succ m ih =>
    have h := ih (fun i hi => H i (by omega))
    have hs := H m (by omega)
    omega

-- Integer reduced-cost certificates telescope along paths.
theorem potential_path (f : Nat → Int) (m : Nat) (a b : Int)
    (w : Nat → Int)
    (H : ∀ i, i<m → b*(w (i+1)-w i)-a ≥ f (i+1)-f i) :
    b*(w m-w 0)-a*(m : Int) ≥ f m-f 0 := by
  induction m with
  | zero => simp
  | succ m ih =>
    have h := ih (fun i hi => H i (by omega))
    have hs := H m (by omega)
    push_cast
    grind

#print axioms top_root
#print axioms lower_root
#print axioms rank_path
#print axioms potential_path
end ModularWedge136
