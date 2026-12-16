import Std
namespace DihedralChain44

def bit : List Nat := [0,1]
def entry (c out : Nat) : Nat :=
  (bit.flatMap fun a => bit.flatMap fun b => bit.flatMap fun d => bit.map fun e => (a,b,d,e)).filter
    (fun (a,b,d,e) => a*b == 0 && a*c == d*e && (b+d)%2 == out) |>.length

theorem transfer : entry 0 0 = 5 ∧ entry 0 1 = 4 ∧ entry 1 0 = 3 ∧ entry 1 1 = 4 := by decide

def row (x y : Nat) : Nat × Nat := (5*x+3*y,4*x+4*y)
def steps (t : Nat) (v : Nat × Nat) : Nat × Nat :=
  match t with | 0 => v | t+1 => row (steps t v).1 (steps t v).2

theorem uniform (t : Nat) : steps t (1,1) = (8^t,8^t) := by
  induction t with
  | zero => rfl
  | succ t ih => simp [steps,ih,row,Nat.pow_succ]; omega

theorem odd_initial (t : Nat) : ((steps t (1,0)).1+(steps t (1,0)).2)%2 = 1 := by
  induction t with
  | zero => decide
  | succ t ih =>
    simp only [steps,row]
    omega

theorem row_sum_closed (t : Nat) :
  7*((steps t (1,0)).1+(steps t (1,0)).2)+1 = 8^(t+1) := by
  have aux (n : Nat) : (steps n (1,0)).1 = (steps n (1,0)).2 + 1 := by
    induction n with
    | zero => decide
    | succ n ih => simp only [steps,row] at *; omega
  induction t with
  | zero => decide
  | succ t ih =>
    simp only [steps,row,Nat.pow_succ] at *
    have h := aux t
    omega

theorem order_exponent (t r : Nat) :
    (3*t+2+r)+1+(4*t+2+2*r)+(2*t+1)=3*(3*t+2+r) := by omega

theorem valuation_exponent (t r : Nat) :
    2*(3*t+2+r)-1+2*(2*t+1+r)=4*(3*t+2+r)-3-2*t := by omega

#print axioms transfer
#print axioms uniform
#print axioms odd_initial
#print axioms row_sum_closed
#print axioms order_exponent
#print axioms valuation_exponent
end DihedralChain44
