import Std

namespace UniformScales107
structure Pole where
  x : Nat
  y : Nat
  z : Nat
  d : Nat
  deriving DecidableEq, Repr

def V : Pole := ⟨1,1,1,0⟩
def tri (P Q R : Pole) : Pole :=
  ⟨P.x*Q.x+P.y*R.z*Q.y,
   P.y*R.x+P.x*Q.z*R.y,
   Q.y*R.y+Q.x*R.x*P.z,
   P.d+Q.d+R.d+P.z*Q.z*R.z⟩
def p312 (p : Pole) : Pole := ⟨p.z,p.x,p.y,p.d⟩
def p231 (p : Pole) : Pole := ⟨p.y,p.z,p.x,p.d⟩
def T := tri V V V
def seed4 := tri (tri T V V) V V

def W (p : Pole) : Pole := tri (p231 (tri (p312 p) V T)) V V

theorem seed : seed4 = ⟨8,8,4,6⟩ := by decide

theorem scale_five (t d : Nat) : W ⟨2*t,2*t,t,d⟩ = ⟨2*(5*t+1),2*(5*t+1),5*t+1,d+9*t+1⟩ := by
  simp [W,tri,V,T,p312,p231]; constructor <;> omega

def s (t : Nat) : Nat → Nat | 0 => t | n+1 => 5*s t n+1
def h (t : Nat) : Nat → Nat | 0 => t | n+1 => 8*h t n+2

theorem five_closed (t n : Nat) : 4*s t n+1 = (4*t+1)*5^n := by
  induction n with
  | zero => simp [s]
  | succ n ih =>
    rw [s,Nat.pow_succ,←Nat.mul_assoc,←ih]
    omega

theorem eight_closed (t n : Nat) : 7*h t n+2 = (7*t+2)*8^n := by
  induction n with
  | zero => simp [h]
  | succ n ih =>
    rw [h,Nat.pow_succ,←Nat.mul_assoc,←ih]
    omega

def iterate (p : Pole) : Nat → Pole | 0 => p | n+1 => W (iterate p n)
def dc (t d : Nat) : Nat → Nat | 0 => d | n+1 => dc t d n+9*s t n+1

theorem iterate_state (t d n : Nat) : iterate ⟨2*t,2*t,t,d⟩ n = ⟨2*s t n,2*s t n,s t n,dc t d n⟩ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate,ih,scale_five]; rfl

#print axioms seed
#print axioms scale_five
#print axioms five_closed
#print axioms eight_closed
#print axioms iterate_state
end UniformScales107
