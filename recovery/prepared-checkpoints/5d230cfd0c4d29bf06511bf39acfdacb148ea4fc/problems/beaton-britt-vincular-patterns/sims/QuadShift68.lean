import Std

namespace QuadShift68
set_option linter.unusedSimpArgs false
abbrev Vec := Nat → Int

def pref (x : Int) (f : Vec) : Nat → Int
  | 0 => 0
  | d+1 => pref x f d + (Int.ofNat d + 1)*x*f d

def K (x w : Int) (f : Vec) : Vec :=
  fun d => pref x f d + (Int.ofNat d + x*w)*f d

def one : Vec := fun _ => 1
def v (w : Int) : Vec := fun d => if d=0 then w else 1

theorem pref_linear (x c : Int) (f g : Vec) (d : Nat) :
    pref x (fun j => f j + c*g j) d = pref x f d + c*pref x g d := by
  induction d with
  | zero => simp [pref]
  | succ d ih =>
    simp only [pref,ih,Int.mul_add,Int.mul_comm,Int.mul_left_comm,Int.mul_assoc]
    grind

theorem K_linear (x w c : Int) (f g : Vec) :
    K x w (fun j => f j + c*g j) = fun d => K x w f d + c*K x w g d := by
  funext d
  simp only [K,pref_linear,Int.mul_add,Int.mul_assoc,Int.mul_comm,Int.mul_left_comm]
  grind

theorem K_scalar_shift (x w : Int) (f : Vec) :
    K x w f = fun d => K x 1 f d + (x*(w-1))*f d := by
  funext d
  simp only [K,Int.mul_one,Int.add_mul,Int.mul_sub,Int.sub_mul,Int.mul_assoc]
  grind

theorem K_commute (x w : Int) (f : Vec) :
    K x 1 (K x w f) = K x w (K x 1 f) := by
  rw [K_scalar_shift x w f,K_linear,K_scalar_shift x w (K x 1 f)]

theorem pref_v (x w : Int) (d : Nat) :
    pref x (v w) (d+1) = pref x one (d+1) + x*(w-1) := by
  induction d with
  | zero => simp [pref,v,one,Int.mul_sub]; omega
  | succ d ih =>
    change pref x (v w) (d+1) + (Int.ofNat (d+1)+1)*x*(v w (d+1)) = pref x one (d+1) + (Int.ofNat (d+1)+1)*x*(one (d+1)) + x*(w-1)
    rw [ih]
    simp only [v,one,Nat.succ_ne_zero,ite_false,Int.mul_one]
    omega

theorem K_boundary (x w : Int) : K x 1 (v w) = K x w one := by
  funext d
  cases d with
  | zero => simp [K,pref,v,one]
  | succ d =>
    simp only [K,pref_v,v,one,Nat.succ_ne_zero,ite_false,Int.mul_one,Int.mul_sub]
    omega

def iter (x w : Int) : Nat → Vec → Vec
  | 0,f => f
  | m+1,f => K x w (iter x w m f)

theorem commute_iter (x w : Int) (m : Nat) (f : Vec) :
    K x 1 (iter x w m f) = iter x w m (K x 1 f) := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [iter,K_commute,ih]

theorem iter_next (x w : Int) (m : Nat) (f : Vec) :
    iter x w m (K x w f) = iter x w (m+1) f := by
  induction m with
  | zero => rfl
  | succ m ih => simp only [iter] at *; rw [ih]

-- Exact operator identity for the all-size profile shift. For m+1 internal
-- insertions, the left side weights the root at the final state and excludes
-- the first insertion's unary mark; the right side marks each insertion.
theorem profile_shift (x w : Int) (m : Nat) :
    K x 1 (iter x w m (v w)) = iter x w (m+1) one := by
  rw [commute_iter,K_boundary,iter_next]

#print axioms K_linear
#print axioms K_scalar_shift
#print axioms K_commute
#print axioms K_boundary
#print axioms profile_shift
end QuadShift68
