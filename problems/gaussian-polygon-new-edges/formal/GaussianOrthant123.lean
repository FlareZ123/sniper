import Std

/-! Finite algebra in the Gaussian orthant-section argument. The real
Gaussian heat-flow, integrals and probabilistic identities are analytic
arguments in the accompanying manuscript, not assumed as extra axioms here.
This verifies the projection contraction for all finite rational vectors and
maximum-magnitude distribution bound for all sample sizes. -/
namespace GaussianOrthant123
set_option maxHeartbeats 0

/-- Vectors with the same length are represented by a list of coordinate
pairs. This eliminates silent truncation from a zip operation. -/
def normU : List (Rat × Rat) → Rat
  | [] => 0
  | (u, _) :: xs => u*u + normU xs

def normB : List (Rat × Rat) → Rat
  | [] => 0
  | (_, b) :: xs => b*b + normB xs

def dot : List (Rat × Rat) → Rat
  | [] => 0
  | (u,b) :: xs => u*b + dot xs

def projectedSq (t : Rat) : List (Rat × Rat) → Rat
  | [] => 0
  | (u,b) :: xs => (b-t*u)*(b-t*u) + projectedSq t xs

/-- Exact expansion for arbitrary parameter t, dimension and coordinates. -/
theorem projected_expansion (t : Rat) (xs : List (Rat × Rat)) :
    projectedSq t xs = normB xs - 2*t*dot xs + t*t*normU xs := by
  induction xs with
  | nil => simp [projectedSq,normB,dot,normU] <;> grind
  | cons x xs ih =>
    rcases x with ⟨u,b⟩
    simp only [projectedSq,normB,dot,normU,ih]
    grind

/-- If u is unit, projection P=I-uu^T loses exactly (u·b)^2 in squared norm. -/
theorem projection_defect (xs : List (Rat × Rat)) (hu : normU xs = 1) :
    normB xs - projectedSq (dot xs) xs = dot xs * dot xs := by
  rw [projected_expansion,hu]
  grind

theorem projection_contraction (xs : List (Rat × Rat)) (hu : normU xs = 1) :
    projectedSq (dot xs) xs ≤ normB xs := by
  have h := projection_defect xs hu
  have hs : 0 ≤ dot xs * dot xs := by
    rcases (Rat.le_total : (0 : Rat) ≤ dot xs ∨ dot xs ≤ 0) with hp|hn
    · exact Rat.mul_nonneg hp hp
    · have hp : 0 ≤ -dot xs := by grind
      have hh := Rat.mul_nonneg hp hp
      grind
  grind

/-- Exact dimension/frame weight sum: sum_i (1-u_i^2)=k-1. -/
def weightSum : List (Rat × Rat) → Rat
  | [] => 0
  | (u,_) :: xs => 1-u*u+weightSum xs

theorem weight_sum_identity (xs : List (Rat × Rat)) :
    weightSum xs = (xs.length : Rat) - normU xs := by
  induction xs with
  | nil => simp [weightSum,normU] <;> grind
  | cons x xs ih =>
    rcases x with ⟨u,b⟩
    simp only [weightSum,normU,ih,List.length_cons,Rat.natCast_add,Rat.natCast_ofNat]
    grind

theorem frame_trace (xs : List (Rat × Rat)) (hu : normU xs=1) :
    weightSum xs = (xs.length : Rat)-1 := by
  rw [weight_sum_identity,hu]

/-- For 0<=b<=1, b^(n+1)<=b. -/
theorem pow_succ_le_base (b : Rat) (hb : 0 ≤ b) (hb1 : b ≤ 1) (n : Nat) :
    b^(n+1) ≤ b := by
  induction n with
  | zero => simp [Rat.pow_one]
  | succ n ih =>
    rw [Rat.pow_succ]
    have h1 := Rat.mul_le_mul_of_nonneg_right ih hb
    have h2 := Rat.mul_le_mul_of_nonneg_right hb1 hb
    simp only [Rat.one_mul] at h2
    exact Rat.le_trans h1 h2

theorem magnitude_step (a b x y : Rat) (ha : 0 ≤ a) (hd : 0 ≤ a-b)
    (hs : a+b=1) (hxy : x-y ≤ a-b) (hy : y≤b) :
    x*a-y*b ≤ a-b := by
  have h1 := Rat.mul_le_mul_of_nonneg_left hxy ha
  have h2 := Rat.mul_le_mul_of_nonneg_left hy hd
  have h3 := (Rat.add_le_add_right (c := (a-b)*y)).2 h1
  have h4 := (Rat.add_le_add_left (c := a*(a-b))).2 h2
  have h5 := Rat.le_trans h3 h4
  have e1 : a*(x-y)+(a-b)*y=x*a-y*b := by grind
  have e2 : a*(a-b)+(a-b)*b=a-b := by grind
  rw [e1,e2] at h5
  exact h5

/-- For a=Phi(t), b=1-a, t>=0, the CDF of |M_s| is a^s-b^s.
This proves it is bounded by the half-normal CDF a-b for all s>=1. -/
theorem maximum_magnitude_dominance (a b : Rat) (hb : 0 ≤ b)
    (hba : b ≤ a) (hs : a+b=1) (n : Nat) :
    a^(n+1)-b^(n+1) ≤ a-b := by
  have ha : 0 ≤ a := Rat.le_trans hb hba
  have hb1 : b ≤ 1 := by grind
  induction n with
  | zero => simp [Rat.pow_one]
  | succ n ih =>
    have hp := pow_succ_le_base b hb hb1 n
    have hd : 0 ≤ a-b := by grind
    rw [Rat.pow_succ a (n+1),Rat.pow_succ b (n+1)]
    exact magnitude_step a b _ _ ha hd hs ih hp

/-- The segment case (two points) gives equality of the magnitude law. -/
theorem two_sample_equality (a b : Rat) (hs : a+b=1) : a^2-b^2=a-b := by grind

/-- Strict comparison needed for the original A4 log-concave constant:
8*pi^2/(pi-2) < 100 follows from the elementary rational pi bounds. -/
theorem original_constant_square (p : Rat) (hp : 3 < p) (hup : p < 22/7) :
    8*p*p < 100*(p-2) := by
  have h0 : 0 ≤ p := by grind
  have h1 : p ≤ 22/7 := by grind
  have h2 := Rat.mul_le_mul_of_nonneg_right h1 h0
  have h3 := Rat.mul_le_mul_of_nonneg_left h1 (show (0:Rat) ≤ 22/7 by decide +kernel)
  grind

#print axioms projected_expansion
#print axioms projection_defect
#print axioms projection_contraction
#print axioms frame_trace
#print axioms maximum_magnitude_dominance
#print axioms two_sample_equality
#print axioms original_constant_square
end GaussianOrthant123
