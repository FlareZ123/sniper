import Std.Tactic

-- Universal algebra used in the weighted Cassini proof. All arithmetic
-- is integral after clearing the positive denominators on the common support.

theorem even_numerator (a b c d t : Int) :
    (a+t)*(b+t)*(c+t)*(d+t) + (a-t)*(b-t)*(c-t)*(d-t) =
      2*a*b*c*d + 2*(a*b+a*c+a*d+b*c+b*d+c*d)*t^2 + 2*t^4 := by
  grind

theorem cassini_step (x p q : Int) :
    (x*(p+q))^2 - p*(x*(x*(p+q)+p)) = -x*(p^2-q*(x*(p+q))) := by
  grind

theorem cassini_base (x : Int) :
    (2*x+x^2)^2 - (1+x)*(x+3*x^2+x^3) = -x := by grind

theorem likelihood_ratio (k r s : Int) :
    (2*s-k+1)*(k-r+1)-(2*r-k+1)*(k-s+1) = (k+3)*(s-r) := by grind

theorem newton_margin (h u : Int) :
    (h+2)^2*(u+1)-(2*h+1)*u = (h^2+2*h+3)*u+(h+2)^2 := by grind
theorem newton_margin_pos (h u : Nat) :
    (2*h+1)*u < (h+2)^2*(u+1) := by
  have hh : 2*h+1 < (h+2)^2 := by grind
  have hp : 0 < (h+2)^2 := by grind
  calc
    (2*h+1)*u ≤ (h+2)^2*u := Nat.mul_le_mul_right u (Nat.le_of_lt hh)
    _ < (h+2)^2*(u+1) := by grind

def choose : Nat → Nat → Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, k+1 => choose n k + choose n (k+1)

def chooseFast (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun c j => c * (n-j)/(j+1)) 1

def A (k r : Nat) : Nat :=
  if r > k+1 then 0 else chooseFast (r+1) (k+1-r)

def B (n k : Nat) : Nat :=
  if n=0 then (if k=0 then 1 else 0) else
    (List.range n).foldl (fun c r => c + A k r * chooseFast (n-r-1) k) 0

def strictLC (n : Nat) : Bool :=
  (List.range (2*(n-1)/3)).all (fun k =>
    if k=0 then true else decide (B n k ^ 2 > B n (k-1) * B n (k+1)))

theorem source_rows : (List.range 5).map (B 7) = [2,14,31,16,1] := by decide +kernel
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem lc_through_30 : (List.range 31).all strictLC = true := by decide +kernel

#print axioms even_numerator
#print axioms cassini_step
#print axioms cassini_base
#print axioms likelihood_ratio
#print axioms newton_margin
#print axioms newton_margin_pos
#print axioms source_rows
#print axioms lc_through_30
