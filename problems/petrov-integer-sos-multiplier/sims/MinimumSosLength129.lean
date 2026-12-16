import Std

/-!
# Coefficient arithmetic for shortest SOS decompositions at the sharp multiplier

For m >= 1 let d = m^2 - 1, N = 4m - 2, and
  f_m(X) = (X^2 - d)^2 + X + m.

This standalone file uses actual integer coefficient triples for polynomials
of degree at most two, and the five literal coefficients of their square sums.
It proves, for an arbitrary finite list of such triples, that a representation
of N*f_m has sum of squared linear coefficients exactly two. It also checks
the universal five-square reconstruction and the ternary/binary norm identities.

Scope: no theorem about the representation of all integers by a ternary
quadratic form is assumed or asserted here. Dickson's representation theorem,
the Eisenstein prime-factor criterion, and the signed-coordinate classification
of the two norm-two vectors are analytical parts of the companion manuscript.
The elementary degree cutoff for an arbitrary polynomial SOS is also outside
this coefficient-only file. No sorry, extra axiom, or native_decide is used.
-/

namespace MinimumSosLength129

set_option maxRecDepth 10000
set_option maxHeartbeats 0

structure Quad where
  a : Int
  b : Int
  c : Int
  deriving DecidableEq, Repr

structure Coeff5 where
  c4 : Int
  c3 : Int
  c2 : Int
  c1 : Int
  c0 : Int
  deriving DecidableEq, Repr

def qeval (p : Quad) (x : Int) : Int := p.a * x * x + p.b * x + p.c

def eval5 (p : Coeff5) (x : Int) : Int :=
  p.c4 * x * x * x * x + p.c3 * x * x * x +
  p.c2 * x * x + p.c1 * x + p.c0

def total (f : Quad → Int) : List Quad → Int
  | [] => 0
  | p :: ps => f p + total f ps

def aa (ps : List Quad) : Int := total (fun p => p.a * p.a) ps
def ab (ps : List Quad) : Int := total (fun p => p.a * p.b) ps
def ac (ps : List Quad) : Int := total (fun p => p.a * p.c) ps
def bb (ps : List Quad) : Int := total (fun p => p.b * p.b) ps
def bc (ps : List Quad) : Int := total (fun p => p.b * p.c) ps
def cc (ps : List Quad) : Int := total (fun p => p.c * p.c) ps

/-- These are the literal X^4, X^3, X^2, X, 1 coefficients of sum p(X)^2. -/
def coefficients (ps : List Quad) : Coeff5 :=
  ⟨aa ps, 2 * ab ps, bb ps + 2 * ac ps, 2 * bc ps, cc ps⟩

def squareSum (ps : List Quad) (x : Int) : Int :=
  total (fun p => qeval p x * qeval p x) ps

/-- Literal coefficients of (4m-2)*((X^2-(m^2-1))^2+X+m). -/
def target (m : Int) : Coeff5 :=
  ⟨4 * m - 2, 0, -2 * (4 * m - 2) * (m * m - 1),
    4 * m - 2, (4 * m - 2) * ((m * m - 1) * (m * m - 1) + m)⟩

theorem square_nonnegative (z : Int) : 0 ≤ z * z := by
  by_cases hz : 0 ≤ z
  · exact Int.mul_nonneg hz hz
  · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

theorem square_positive (z : Int) (hz : z ≠ 0) : 0 < z * z := by
  by_cases hp : 0 < z
  · exact Int.mul_pos hp hp
  · exact Int.mul_pos_of_neg_of_neg (by omega) (by omega)

theorem total_squares_nonnegative (f : Quad → Int) (ps : List Quad) :
    0 ≤ total (fun p => f p * f p) ps := by
  induction ps with
  | nil => simp [total]
  | cons p ps ih =>
    have hp := square_nonnegative (f p)
    change 0 ≤ f p * f p + total (fun q => f q * f q) ps
    omega

theorem zero_square_total_zero_product (f g : Quad → Int) (ps : List Quad) :
    total (fun p => f p * f p) ps = 0 →
    total (fun p => f p * g p) ps = 0 := by
  induction ps with
  | nil => intro _; simp [total]
  | cons p ps ih =>
    intro h
    change f p * f p + total (fun q => f q * f q) ps = 0 at h
    have hp := square_nonnegative (f p)
    have ht := total_squares_nonnegative f ps
    have hfp : f p = 0 := by
      by_cases hz : f p = 0
      · exact hz
      · have hpos := square_positive (f p) hz
        omega
    have htail : total (fun q => f q * f q) ps = 0 := by omega
    have hi := ih htail
    simp [total, hfp, hi]

/-- The literal coefficient interpretation is checked for any finite list. -/
theorem sum_coefficients_evaluate (ps : List Quad) (x : Int) :
    eval5 (coefficients ps) x = squareSum ps x := by
  induction ps with
  | nil => simp [eval5, coefficients, squareSum, aa, ab, ac, bb, bc, cc, total]
  | cons p ps ih =>
    simp only [eval5, coefficients, squareSum, aa, ab, ac, bb, bc, cc, total, qeval] at *
    grind

/-- The target tuple represents exactly the displayed quartic, with all coefficients. -/
theorem target_coefficients_evaluate (m x : Int) :
    eval5 (target m) x =
      (4 * m - 2) *
        ((x * x - (m * m - 1)) * (x * x - (m * m - 1)) + x + m) := by
  simp only [eval5, target]
  grind

/-- The coordinate of A+Z, where Z=C+(m^2-1)A-(m-1)B. -/
def wcoord (m : Int) (p : Quad) : Int :=
  m * m * p.a - (m - 1) * p.b + p.c

def wnorm (m : Int) (ps : List Quad) : Int :=
  total (fun p => wcoord m p * wcoord m p) ps

def wmixed (m : Int) (ps : List Quad) : Int :=
  total (fun p => wcoord m p * p.b) ps

/-- Universal exact norm expansion, before imposing the target coefficients. -/
theorem shifted_norm_identity (m : Int) (ps : List Quad) :
    wnorm m ps =
      m * m * m * m * aa ps - m * m * (m - 1) * (2 * ab ps) +
      m * m * (bb ps + 2 * ac ps) + (1 - 2 * m) * bb ps -
      (m - 1) * (2 * bc ps) + cc ps := by
  induction ps with
  | nil => simp [wnorm, aa, ab, ac, bb, bc, cc, total]
  | cons p ps ih =>
    simp only [wnorm, aa, ab, ac, bb, bc, cc, total, wcoord] at *
    grind

/-- Universal exact mixed product expansion, for the same actual coordinates. -/
theorem shifted_mixed_identity (m : Int) (ps : List Quad) :
    wmixed m ps = m * m * ab ps - (m - 1) * bb ps + bc ps := by
  induction ps with
  | nil => simp [wmixed, ab, bb, bc, total]
  | cons p ps ih =>
    simp only [wmixed, ab, bb, bc, total, wcoord] at *
    grind

/-- Every finite quadratic-coefficient representation at N=4m-2 has ||B||^2=2.

The argument includes m=1. Nonnegative norm gives S<=4; S=4 would force
A+Z=0 and then the odd integer 3-2m would vanish. Parity excludes S=1,3.
-/
theorem minimum_linear_norm_two (m : Int) (hm : 1 ≤ m) (ps : List Quad)
    (hcoeff : coefficients ps = target m) : bb ps = 2 := by
  have h4 := congrArg Coeff5.c4 hcoeff
  have h3 := congrArg Coeff5.c3 hcoeff
  have h2 := congrArg Coeff5.c2 hcoeff
  have h1 := congrArg Coeff5.c1 hcoeff
  have h0 := congrArg Coeff5.c0 hcoeff
  change aa ps = 4 * m - 2 at h4
  change 2 * ab ps = 0 at h3
  change bb ps + 2 * ac ps = -2 * (4 * m - 2) * (m * m - 1) at h2
  change 2 * bc ps = 4 * m - 2 at h1
  change cc ps = (4 * m - 2) * ((m * m - 1) * (m * m - 1) + m) at h0
  have hS0 : 0 ≤ bb ps := total_squares_nonnegative (fun p => p.b) ps
  have hSpos : 0 < bb ps := by
    by_cases hz : bb ps = 0
    · have hbc : bc ps = 0 :=
        zero_square_total_zero_product (fun p => p.b) (fun p => p.c) ps hz
      omega
    · omega
  have heven : ∃ k : Int, bb ps = 2 * k := by
    refine ⟨-(4 * m - 2) * (m * m - 1) - ac ps, ?_⟩
    grind
  have hW0 : 0 ≤ wnorm m ps :=
    total_squares_nonnegative (wcoord m) ps
  have hW : wnorm m ps = (2 * m - 1) * (4 - bb ps) := by
    have hi := shifted_norm_identity m ps
    rw [h4, h3, h2, h1, h0] at hi
    grind
  have hS4 : bb ps ≤ 4 := by
    by_cases hle : bb ps ≤ 4
    · exact hle
    · have hp : 0 < 2 * m - 1 := by omega
      have hs : 4 - bb ps < 0 := by omega
      have hnegative := Int.mul_neg_of_pos_of_neg hp hs
      omega
  have hne4 : bb ps ≠ 4 := by
    intro heq
    have hWzero : wnorm m ps = 0 := by
      rw [heq] at hW
      simpa using hW
    have hWmixed : wmixed m ps = 0 :=
      zero_square_total_zero_product (wcoord m) (fun p => p.b) ps hWzero
    have hab : ab ps = 0 := by omega
    have hbc : bc ps = 2 * m - 1 := by omega
    have hi := shifted_mixed_identity m ps
    rw [hWmixed, hab, hbc, heq] at hi
    simp only [Int.mul_zero, Int.sub_mul, Int.mul_sub] at hi
    omega
  rcases heven with ⟨k, hk⟩
  omega

/-- The five actual coefficient triples; the last two may be zero triples. -/
def canonical (m t u v : Int) : List Quad :=
  [⟨t, 1, m - (m * m - 1) * t⟩,
   ⟨-t, 1, m - 1 + (m * m - 1) * t⟩,
   ⟨-(t + 1), 0, 1 + (m * m - 1) * (t + 1)⟩,
   ⟨u, 0, -(m * m - 1) * u⟩,
   ⟨v, 0, -(m * m - 1) * v⟩]

/-- Complete coefficient tuple of the universal normalized construction. -/
theorem canonical_coefficients (m t u v : Int) :
    coefficients (canonical m t u v) =
      ⟨3 * t * t + 2 * t + 1 + u * u + v * v,
       0,
       -2 * (m * m - 1) * (3 * t * t + 2 * t + 1 + u * u + v * v),
       4 * m - 2,
       (m * m - 1) * (m * m - 1) *
         (3 * t * t + 2 * t + 1 + u * u + v * v) + (4 * m - 2) * m⟩ := by
  simp [coefficients, canonical, aa, ab, ac, bb, bc, cc, total, Coeff5.mk.injEq]
  grind

/-- The normalized triples give the target iff the displayed residual is two squares. -/
theorem normalized_coefficients_iff (m t u v : Int) :
    coefficients (canonical m t u v) = target m ↔
      u * u + v * v = 4 * m - 3 - 3 * t * t - 2 * t := by
  rw [canonical_coefficients]
  simp only [target, Coeff5.mk.injEq]
  constructor
  · intro h
    grind
  · intro h
    have hk : 3 * t * t + 2 * t + 1 + u * u + v * v = 4 * m - 2 := by omega
    rw [hk]
    grind

/-- Universal five-square identity, fully displayed rather than hidden in predicates. -/
theorem normalized_five_square_identity (m t u v x : Int)
    (h : u * u + v * v = 4 * m - 3 - 3 * t * t - 2 * t) :
    let q := x * x - (m * m - 1)
    (t * q + x + m) * (t * q + x + m) +
    (-t * q + x + m - 1) * (-t * q + x + m - 1) +
    (-(t + 1) * q + 1) * (-(t + 1) * q + 1) +
    (u * q) * (u * q) + (v * q) * (v * q) =
      (4 * m - 2) * (q * q + x + m) := by
  have hc := (normalized_coefficients_iff m t u v).mpr h
  have he := sum_coefficients_evaluate (canonical m t u v) x
  rw [hc, target_coefficients_evaluate] at he
  simp only [squareSum, total, canonical, qeval] at he
  dsimp
  grind

/-- Exact change of variable for the classical ternary representation input. -/
theorem ternary_parameter_identity (m t u v : Int) :
    (u * u + v * v = 4 * m - 3 - 3 * t * t - 2 * t) ↔
      (3 * t + 1) * (3 * t + 1) + 3 * u * u + 3 * v * v =
        4 * (3 * m - 2) := by
  grind

/-- Exact binary Eisenstein-norm identity behind the four-square criterion. -/
theorem binary_eisenstein_identity (r s : Int) :
    (2 * r + s) * (2 * r + s) + 3 * s * s =
      4 * (r * r + r * s + s * s) := by
  grind

end MinimumSosLength129

#print axioms MinimumSosLength129.sum_coefficients_evaluate
#print axioms MinimumSosLength129.target_coefficients_evaluate
#print axioms MinimumSosLength129.shifted_norm_identity
#print axioms MinimumSosLength129.shifted_mixed_identity
#print axioms MinimumSosLength129.minimum_linear_norm_two
#print axioms MinimumSosLength129.canonical_coefficients
#print axioms MinimumSosLength129.normalized_coefficients_iff
#print axioms MinimumSosLength129.normalized_five_square_identity
#print axioms MinimumSosLength129.ternary_parameter_identity
#print axioms MinimumSosLength129.binary_eisenstein_identity
