import Std

namespace GeneralStrip130

inductive Tree where
  | minus
  | plus
  | fork (left right : Tree)
  deriving Repr, DecidableEq

def neg : Tree → Nat
  | .minus => 1
  | .plus => 0
  | .fork a b => neg a + neg b

def pos : Tree → Nat
  | .minus => 0
  | .plus => 1
  | .fork a b => pos a + pos b

def leaves : Tree → Nat
  | .minus => 1
  | .plus => 1
  | .fork a b => leaves a + leaves b

def internal : Tree → Nat
  | .minus => 0
  | .plus => 0
  | .fork a b => internal a + internal b + 1

def freq (p q : Nat) : Tree → Int
  | .minus => -(p : Int)
  | .plus => q
  | .fork a b => freq p q a + freq p q b

theorem leaf_split (t : Tree) : leaves t = neg t + pos t := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [leaves, neg, pos]; omega

theorem node_count (t : Tree) : internal t + 1 = leaves t := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [internal, leaves]; omega

theorem freq_eq (p q : Nat) (t : Tree) :
    freq p q t = (q : Int)*(pos t : Int) - (p : Int)*(neg t : Int) := by
  induction t with
  | minus => simp [freq, pos, neg]
  | plus => simp [freq, pos, neg]
  | fork a b ha hb => simp only [freq, pos, neg, ha, hb]; grind

theorem return_counts (p q : Nat) (hp : 0 < p) (_hq : 0 < q)
    (hc : Nat.Coprime p q) (t : Tree) (hf : freq p q t = 0) :
    ∃ ell : Nat, 0 < ell ∧ neg t = q*ell ∧ pos t = p*ell ∧
      leaves t = (p+q)*ell ∧ internal t + 1 = (p+q)*ell := by
  have h0 := freq_eq p q t
  have eqi : (q : Int)*(pos t : Int) = (p : Int)*(neg t : Int) := by omega
  have eqn : q * pos t = p * neg t := by exact_mod_cast eqi
  have dp : p ∣ q * pos t := by rw [eqn]; exact Nat.dvd_mul_right _ _
  have dpos : p ∣ pos t := hc.dvd_of_dvd_mul_left dp
  obtain ⟨ell, he⟩ := dpos
  have hn : neg t = q*ell := by
    apply Nat.mul_left_cancel hp
    rw [← eqn, he]
    grind
  have hsplit := leaf_split t
  have hnodes := node_count t
  have hell : 0 < ell := by
    by_cases he0 : ell = 0
    · simp [he0] at he hn
      omega
    · omega
  refine ⟨ell,hell,hn,he,?_,?_⟩
  · rw [hsplit,hn,he]; grind
  · rw [hnodes,hsplit,hn,he]; grind

def external : Tree → Nat
  | .minus => 0
  | .plus => 0
  | .fork a b => external a + external b + leaves a + leaves b

def depthSquares : Tree → Nat
  | .minus => 0
  | .plus => 0
  | .fork a b => depthSquares a + depthSquares b + 2*(external a + external b) + leaves a + leaves b

def subtreeSum : Tree → Nat
  | .minus => 1
  | .plus => 1
  | .fork a b => subtreeSum a + subtreeSum b + leaves a + leaves b

def subtreeSquares : Tree → Nat
  | .minus => 1
  | .plus => 1
  | .fork a b => subtreeSquares a + subtreeSquares b + (leaves a + leaves b)^2

theorem subtree_size_sum (t : Tree) : subtreeSum t = external t + leaves t := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [subtreeSum, external, leaves, ha, hb]; omega

-- The root and every ancestor contribute a common depth shift of 1.
theorem depth_shift_invariance (n d e : Int) :
    n*(e+2*d+n)-(d+n)^2 = n*e-d^2 := by grind

-- Ordered off-diagonal sum; weights can be arbitrary rationals.
def sqSum : List Rat → Rat
  | [] => 0
  | a::as => a*a + sqSum as

def offSum : List Rat → Rat
  | [] => 0
  | a::as => 2*a*as.sum + offSum as

theorem ordered_off_diagonal (w : List Rat) :
    offSum w + sqSum w = w.sum*w.sum := by
  induction w with
  | nil => simp [offSum, sqSum]; grind
  | cons a as ih => simp only [offSum, sqSum, List.sum_cons]; grind

-- In a uniformly randomly permuted fixed zero-sum label multiset,
-- variances equal pq and each distinct ordered covariance is -pq/(n-1).
-- This is the cleared covariance calculation for all weight lists.
theorem weighted_covariance (w : List Rat) (n v : Rat) :
    v*((n-1)*sqSum w - offSum w) =
      v*(n*sqSum w-w.sum*w.sum) := by
  have h := ordered_off_diagonal w
  grind

-- The inverse-series coefficient and phase optimization, over an exact field.
-- z/w = 1-alpha*w/K+(T+(2*alpha^2-beta)*w^2)/K^2+O(K^-3).
-- c = alpha*w/kappa; d is determined by the next coefficient of (K0/K)^kappa.
theorem inversion_second (kappa alpha beta T w c d : Rat)
    (hc : kappa*c = alpha*w)
    (hd : -kappa*d+kappa*(kappa+1)*c*c/2 =
      alpha*w*c+T+(2*alpha*alpha-beta)*w*w) :
    2*kappa*kappa*d = -2*kappa*T +
      (2*kappa*beta-(3*kappa+1)*alpha*alpha)*w*w := by
  grind

theorem completed_phase_square (kappa alpha beta T m t : Rat) :
    2*kappa*(kappa*t*t/2-alpha*m*t+T+(beta-3*alpha*alpha/2)*m*m) =
      (kappa*t-alpha*m)^2 + 2*kappa*T +
        (2*kappa*beta-(3*kappa+1)*alpha*alpha)*m*m := by grind


-- Formal generating-function rational algebra.  w = sqrt(1-4x), v=1/w.
-- All the displayed derivative expressions in the manuscript are explicit
-- rational functions, here represented as polynomials in w and its inverse v.
def C (w : Rat) : Rat := (1-w)/2
def D (w v : Rat) : Rat := (w-1)^2*(w+1)*v^2/4
def E (w v : Rat) : Rat := -(w-2)*(w-1)^2*(w+1)*v^3/4
def F (w v : Rat) : Rat := -(w-1)^2*(w+1)*(w^3-5)*v^5/8
def U (w v : Rat) : Rat := -(w-1)*(w+1)*(w^2+1)*v^4/8
def thetaC (w v : Rat) : Rat := -(w-1)*(w+1)*v/4
def theta2C (w v : Rat) : Rat := -(w-1)*(w+1)*(w^2+1)*v^3/8
def theta3C (w v : Rat) : Rat := -(w-1)*(w+1)*(w^4+3)*v^5/16
def thetaC2 (w v : Rat) : Rat := (w-1)^2*(w+1)*v/4
def theta2C2 (w v : Rat) : Rat := (w-1)^2*(w+1)*(2*w^2+w+1)*v^3/8
def thetaCD (w v : Rat) : Rat := -(w-1)^3*(w+1)*(w^2+w+1)*v^4/8
def thetaD (w v : Rat) : Rat := (w-1)^2*(w+1)*(w^2+w+2)*v^4/8
def thetaE (w v : Rat) : Rat := -(w-1)^2*(w+1)*(w^3+w^2-6)*v^5/8

theorem catalan_function (w : Rat) : C w = (1-w*w)/4 + C w*C w := by
  unfold C; grind

theorem external_function (w v : Rat) (h : w*v=1) :
    w*D w v = thetaC2 w v := by
  unfold D thetaC2; grind

theorem depth_square_function (w v : Rat) (h : w*v=1) :
    w*E w v = 4*C w*D w v + thetaC2 w v := by
  unfold E C D thetaC2; grind

theorem path_square_function (w v : Rat) (h : w*v=1) :
    w*F w v = 2*(D w v)^2 + 4*thetaCD w v + theta2C2 w v := by
  unfold F D thetaCD theta2C2; grind

theorem subtree_square_function (w v : Rat) (h : w*v=1) :
    w*U w v = theta2C w v := by
  unfold U theta2C; grind

theorem tree_moment_function (w v : Rat) (h : w*v=1) :
    3*(thetaE w v - F w v + thetaD w v + theta2C w v - U w v) =
      2*theta3C w v - 3*theta2C w v + thetaC w v := by
  unfold thetaE F thetaD theta2C U theta3C thetaC; grind


-- The recursive moment statistics really are the corresponding lists
-- of leaf depths and descendant-leaf counts, not proxy definitions.
def depths : Tree → List Nat
  | .minus => [0]
  | .plus => [0]
  | .fork a b => (depths a).map Nat.succ ++ (depths b).map Nat.succ

def sizes : Tree → List Nat
  | .minus => [1]
  | .plus => [1]
  | .fork a b => (leaves a + leaves b) :: (sizes a ++ sizes b)

def natSqSum : List Nat → Nat
  | [] => 0
  | a::as => a*a + natSqSum as

theorem sq_append (a b : List Nat) : natSqSum (a++b) = natSqSum a+natSqSum b := by
  induction a with
  | nil => simp [natSqSum]
  | cons h t ih => simp only [List.cons_append,natSqSum,ih]; omega

theorem depths_length (t : Tree) : (depths t).length = leaves t := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp [depths,leaves,ha,hb]

theorem sum_succ_map (l : List Nat) : (l.map Nat.succ).sum = l.sum+l.length := by
  induction l with
  | nil => decide
  | cons a as ih => simp only [List.map_cons,List.sum_cons,List.length_cons,ih]; omega

theorem sq_succ_map (l : List Nat) : natSqSum (l.map Nat.succ) = natSqSum l+2*l.sum+l.length := by
  induction l with
  | nil => decide
  | cons a as ih => simp only [List.map_cons,List.sum_cons,List.length_cons,natSqSum,ih]; grind

theorem external_is_depth_sum (t : Tree) : external t = (depths t).sum := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [external,depths,List.sum_append,sum_succ_map,depths_length,ha,hb]; omega

theorem squared_depth_sum (t : Tree) : depthSquares t = natSqSum (depths t) := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [depthSquares,depths,sq_append,sq_succ_map,depths_length,ha,hb,external_is_depth_sum]; omega

theorem actual_subtree_sum (t : Tree) : subtreeSum t = (sizes t).sum := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [subtreeSum,sizes,List.sum_cons,List.sum_append,ha,hb]; omega

theorem actual_subtree_squares (t : Tree) : subtreeSquares t = natSqSum (sizes t) := by
  induction t with
  | minus => decide
  | plus => decide
  | fork a b ha hb => simp only [subtreeSquares,sizes,natSqSum,sq_append,ha,hb]; grind

-- The two-marked-leaf spine decomposition yields G(x)=2*x^2/w^5.
-- Its ordered pair sums have denominators w^3 and w^4, respectively.
theorem pair_spine_moment (q w v x : Rat) (h1 : q+w=1) (h2 : w*v=1) :
    x*x*v*(2*v^3 + 2*q*v^4) = 2*x*x*v^5 := by grind

theorem pair_spine_coefficient_identity (x w v : Rat) (h1 : w*w+4*x=1) (h2 : w*v=1) :
    2*x*x*v^5 = (3*x*x*(2*v^3)+2*x*x*x*(12*v^5))/3 := by grind

#print axioms sq_append
#print axioms depths_length
#print axioms sum_succ_map
#print axioms sq_succ_map
#print axioms external_is_depth_sum
#print axioms squared_depth_sum
#print axioms actual_subtree_sum
#print axioms actual_subtree_squares
#print axioms pair_spine_moment
#print axioms pair_spine_coefficient_identity

#print axioms catalan_function
#print axioms external_function
#print axioms depth_square_function
#print axioms path_square_function
#print axioms subtree_square_function
#print axioms tree_moment_function

#print axioms leaf_split
#print axioms node_count
#print axioms freq_eq
#print axioms return_counts
#print axioms subtree_size_sum
#print axioms depth_shift_invariance
#print axioms ordered_off_diagonal
#print axioms weighted_covariance
#print axioms inversion_second
#print axioms completed_phase_square

end GeneralStrip130
