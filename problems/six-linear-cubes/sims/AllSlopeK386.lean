import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000

namespace AllSlopeK386

-- All weights are signed cubes. Scalar identities for the weighted moments.
def L (w x : Fin 6 → Int) : Int := w 0*x 0+w 1*x 1+w 2*x 2+w 3*x 3+w 4*x 4+w 5*x 5
def Q (w x : Fin 6 → Int) : Int := w 0*(x 0)^2+w 1*(x 1)^2+w 2*(x 2)^2+w 3*(x 3)^2+w 4*(x 4)^2+w 5*(x 5)^2
def F (w x : Fin 6 → Int) : Int := w 0*(x 0)^3+w 1*(x 1)^3+w 2*(x 2)^3+w 3*(x 3)^3+w 4*(x 4)^3+w 5*(x 5)^3

theorem translation (w x : Fin 6 → Int) (s : Int) (h0 : L w (fun _ => 1)=0) (h1 : L w x=0) (h2 : Q w x=0) :
  L w (fun i => x i+s)=0 ∧ Q w (fun i => x i+s)=0 ∧ F w (fun i => x i+s)=F w x := by
  unfold L Q F at *
  constructor <;> grind

-- For x_i=0 or 1, the constant/linear/quadratic terms of 2F-3Q,
-- after perturbing by h_i, are exactly those in the node-Hessian proof.
theorem nodeExpansion (x h : Int) (hx : x=0 ∨ x=1) :
  2*(x+h)^3-3*(x+h)^2 = -x+3*(2*x-1)*h^2+2*h^3 := by
  rcases hx with hx|hx <;> subst x <;> grind

theorem twoValues (a b x y z : Int) (hx : x*x=a*x+b) (hy : y*y=a*y+b) (hz : z*z=a*z+b) (hxy : x≠y) : z=x ∨ z=y := by
  have h1 : (x-y)*(x+y-a)=0 := by grind
  have h2 : x+y=a := by
    rcases Int.mul_eq_zero.mp h1 with h|h
    · omega
    · omega
  have h3 : (z-x)*(z-y)=0 := by grind
  rcases Int.mul_eq_zero.mp h3 with h|h <;> omega

-- At a binary indicator, the two weighted moment constraints coincide.
theorem indicatorMoments (w : Fin 6 → Int) (m : Fin 6 → Bool) :
    F w (fun i => if m i then 1 else 0) = Q w (fun i => if m i then 1 else 0) ∧
    Q w (fun i => if m i then 1 else 0) = L w (fun i => if m i then 1 else 0) := by
  unfold F Q L
  cases h0 : m 0 <;> cases h1 : m 1 <;> cases h2 : m 2 <;> cases h3 : m 3 <;> cases h4 : m 4 <;> cases h5 : m 5 <;> simp_all

-- Every ruling line through an opposite-pair node has pure cubic restriction.
-- Here the binary node is the indicator of the first pair. Orthogonality
-- forces the first two coordinates of any other direction to agree.
theorem pairNodeScaling (w : Fin 6 → Int) (y : Fin 6 → Int) (s t : Int)
  (hw : w 1 = -w 0) (hn : w 0 ≠ 0) (hb : w 0*y 0+w 1*y 1=0) :
  F w (fun i => s*(if i=0 ∨ i=1 then 1 else 0)+t*y i) = t^3*F w y := by
  have he : w 0*(y 0-y 1)=0 := by grind
  have h : y 0 = y 1 := by
    rcases Int.mul_eq_zero.mp he with h|h <;> omega
  unfold F
  simp [hw,h]
  grind

-- Exact degree/intersection arithmetic in P^1 x P^1.
def inter (a b c d : Nat) := a*d+b*c

theorem nonlineSplit (a b : Nat) (ha : 1≤a) (hb : 1≤b) (ha' : a≤2) (hb' : b≤2) :
  4 ≤ inter a b (3-a) (3-b) := by
  have haa : a=1 ∨ a=2 := by omega
  have hbb : b=1 ∨ b=2 := by omega
  rcases haa with h|h <;> rcases hbb with k|k <;> subst a <;> subst b <;> decide

theorem residual23Split (a b : Nat) (ha : 1≤a) (hb : 1≤b) (ha' : a≤1) (hb' : b≤2) :
  inter a b (2-a) (3-b) = 3 := by
  have haa : a=1 := by omega
  have hbb : b=1 ∨ b=2 := by omega
  rcases hbb with h|h <;> subst a <;> subst b <;> decide

theorem residual22Split (a b : Nat) (ha : 1≤a) (hb : 1≤b) (ha' : a≤1) (hb' : b≤1) :
  inter a b (2-a) (2-b) = 2 := by
  have haa : a=1 := by omega
  have hbb : b=1 := by omega
  subst a; subst b; decide

theorem lineBudget : inter 1 0 2 3 = 3 ∧ inter 1 0 2 2 + inter 0 1 2 2 + inter 1 0 0 1 = 5 := by decide

-- Number of opposite pairs and matchings in each fully paired multiplicity pattern.
theorem pairedCounts : 1^2+1^2+1^2=3 ∧ 2^2+1^2=5 ∧ (3:Nat)^2=9 ∧ 1*1*1=1 ∧ 2*1=2 ∧ 3*2*1=6 := by decide

def countOpp (a : Array Int) : Nat := ((List.range 6).flatMap (fun i => (List.range 6).filterMap (fun j => if i<j ∧ a[i]! + a[j]! = 0 then some (i,j) else none))).length

-- Three realized nodal types without a full matching, including smooth.
theorem examples : countOpp #[6,24,32,-5,-27,-30] = 0 ∧
  countOpp #[2,-2,1,12,-9,-10] = 1 ∧ countOpp #[1,1,-1,12,-9,-10] = 2 ∧
  6^3+24^3+32^3+(-5:Int)^3+(-27:Int)^3+(-30:Int)^3=0 ∧
  2^3+(-2:Int)^3+1^3+12^3+(-9:Int)^3+(-10:Int)^3=0 ∧
  1^3+1^3+(-1:Int)^3+12^3+(-9:Int)^3+(-10:Int)^3=0 := by decide

-- Integral binary cubic covariants: no black-box elliptic conversion.
def cub (a b c d x y : Int) := a*x^3+b*x^2*y+c*x*y^2+d*y^3

def hes (a b c d x y : Int) := (b^2-3*a*c)*x^2+(b*c-9*a*d)*x*y+(c^2-3*b*d)*y^2

def cov (a b c d x y : Int) :=
  (-27*a^2*d+9*a*b*c-2*b^3)*x^3+
  (-27*a*b*d+18*a*c^2-3*b^2*c)*x^2*y+
  (27*a*c*d-18*b^2*d+3*b*c^2)*x*y^2+
  (27*a*d^2-9*b*c*d+2*c^3)*y^3

def disc (a b c d : Int) := b^2*c^2-4*a*c^3-4*b^3*d-27*a^2*d^2+18*a*b*c*d

theorem covariantIdentity (a b c d x y : Int) :
  (cov a b c d x y)^2 = 4*(hes a b c d x y)^3-27*disc a b c d*(cub a b c d x y)^2 := by
  unfold cov hes disc cub
  grind

theorem mordellNecessary (a b c d x y N h : Int) (hf : cub a b c d x y=N*h^3) :
  (4*cov a b c d x y)^2=(4*hes a b c d x y)^3-432*disc a b c d*N^2*h^6 := by
  have hc := covariantIdentity a b c d x y
  rw [hf] at hc
  grind

#print axioms translation
#print axioms nodeExpansion
#print axioms twoValues
#print axioms indicatorMoments
#print axioms pairNodeScaling
#print axioms nonlineSplit
#print axioms residual23Split
#print axioms residual22Split
#print axioms lineBudget
#print axioms pairedCounts
#print axioms examples
#print axioms covariantIdentity
#print axioms mordellNecessary

end AllSlopeK386
