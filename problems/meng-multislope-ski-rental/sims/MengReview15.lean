import Std
open Lean.Grind Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace MengReview15
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

-- Polynomial identity valid in any ordered field, not a sampled calculation.
theorem integrated_identity (l X A I B G F : R)
    (hF : F = l*X - A) :
    l*F*F - ((2*l*(l+1))*I - (l+1)*(A*A+B) + F*F - G) =
      l*(l+1)*(X*X-2*I) + 2*l*(X-A)*(X-A) +
      l*(l-3)*((l-1)*X*X + 2*X*(X-A)) + (l+1)*B+G := by
  subst F
  grind

theorem normalized_identity (d z e s w r : R)
    (hr : r = 2-d+e)
    (h : r*r*w = (4-d)*z+e*e-d*(1-d/2+e)+s) :
    r*r*(w-z) = (1-z)*e*e - (4-2*d)*z*e + (3*d-d*d)*z - d*(1-d/2+e)+s := by
  subst r
  grind

-- Completing the square for the stronger limit proof.
theorem square_completion (d z e s : R) :
    4*(1-z)*((1-z)*e*e - (4-2*d)*z*e + (3*d-d*d)*z - d*(1-d/2+e)+s) =
      (2*(1-z)*e-((4-2*d)*z+d))*(2*(1-z)*e-((4-2*d)*z+d)) +
      4*(1-z)*s -
      (4*(1-z)*(d*(1-d/2)-(3*d-d*d)*z)+((4-2*d)*z+d)*((4-2*d)*z+d)) := by
  grind

-- Both steps of the AM-GM optimization, with no division.
theorem cost_optimization (a b L M D : R) (hb : 0 < b)
    (hM : 0 < M)
    (h : M*a+b*L*L ≤ M*D*L) : 4*a*b ≤ M*D*D := by
  have h1 : 0 ≤ (2*b*L-M*D)^2 := OrderedRing.sq_nonneg
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left h (show 0 ≤ 4*b by grind)
  have h3 : 4*b*M*a ≤ M*M*D*D := by grind
  have h4 : M*(4*a*b) ≤ M*(M*D*D) := by grind
  apply Classical.byContradiction
  intro hn
  have ht : M*D*D < 4*a*b := by grind
  have h5 := OrderedRing.mul_lt_mul_of_pos_left ht hM
  grind

-- Scalar inequality underpinning the original quantitative bottleneck.
theorem drift_floor (d z e s w r : R)
    (hd : 0 ≤ d) (hd1 : d ≤ 1) (hzlo : -1/4 ≤ z) (hzhi : z ≤ 1/4)
    (hzsq : z*z ≤ d) (hehi : e ≤ 1) (hs : 0 ≤ s)
    (hrlo : 1 ≤ r) (hrhi : r ≤ 3)
    (heq : r*r*(w-z) = (1-z)*e*e - (4-2*d)*z*e + (3*d-d*d)*z - d*(1-d/2+e)+s) :
    e*e+2*s ≤ 18*(w-z)+342*d := by
  have he2 : 0 ≤ e*e := by
    have h := OrderedRing.sq_nonneg (a := e)
    grind
  have hz2 : 0 ≤ z*z := by
    have h := OrderedRing.sq_nonneg (a := z)
    grind
  have hd2 : 0 ≤ d*d := by
    have h := OrderedRing.sq_nonneg (a := d)
    grind
  have hza := OrderedRing.mul_le_mul_of_nonneg_right hzhi he2
  have hcross : 0 ≤ (e/2-(4-2*d)*z)^2 := OrderedRing.sq_nonneg
  have hc0 : 0 ≤ 4-2*d := by grind
  have hc1 : 4-2*d ≤ 4 := by grind
  have hc2 := OrderedRing.mul_le_mul_of_nonneg_right hc1 hc0
  have hc3 := OrderedRing.mul_le_mul_of_nonneg_left hc1 (show (0:R) ≤ 4 by grind)
  have hc4 : (4-2*d)*(4-2*d) ≤ 16 := by grind
  have hc5 := OrderedRing.mul_le_mul_of_nonneg_right hc4 hz2
  have hc6 := OrderedRing.mul_le_mul_of_nonneg_left hzsq (show (0:R) ≤ 16 by grind)
  have hd3 := OrderedRing.mul_le_mul_of_nonneg_left hd1 hd
  have hd4 : 0 ≤ 3*d-d*d := by grind
  have hd5 := OrderedRing.mul_le_mul_of_nonneg_left hzlo hd4
  have hd6 : 3*d-d*d ≤ 3*d := by grind
  have hd7 := OrderedRing.mul_le_mul_of_nonneg_left (show 1-d/2+e ≤ 2 by grind) hd
  have hmain : e*e/2+s-19*d ≤ r*r*(w-z) := by grind
  have hr0 : 0 ≤ r := by grind
  have hr2 := OrderedRing.mul_le_mul_of_nonneg_left hrlo hr0
  have hr3 := OrderedRing.mul_le_mul_of_nonneg_left hrhi hr0
  have hr4 : 1 ≤ r*r := by grind
  have hr5 : r*r ≤ 9 := by grind
  have hr6 := OrderedRing.mul_le_mul_of_nonneg_left hr4 (show 0 ≤ 19*d by grind)
  have hscaled : e*e/2+s ≤ r*r*(w-z+19*d) := by grind
  have hp : 0 ≤ w-z+19*d := by
    apply Classical.byContradiction
    intro hn
    have hlt : w-z+19*d < 0 := by grind
    have hneg := OrderedRing.mul_lt_mul_of_pos_left hlt (show 0 < r*r by grind)
    grind
  have hlast := OrderedRing.mul_le_mul_of_nonneg_right hr5 hp
  grind

-- Nonnegative remainder at l >= 3, establishing strict spectral ceiling.
theorem ceiling_square (l X E : R) :
    E*E+(l-3)*((l-1)*X*X/2+X*E) =
    (E+(l-3)*X/2)^2+(l-3)*(l+1)*X*X/4 := by
  grind

-- No loss of the starting positive band by a large jump.
theorem entry_floor (d h z e s w r : R)
    (hh : 0 < h) (hh1 : h ≤ 1/64) (hd : d = h*h)
    (hz : h ≤ z) (he : e ≤ 1) (hs : 0 ≤ s)
    (hrlo : 1 ≤ r) (hrhi : r ≤ 3)
    (heq : r*r*w = (4-d)*z+e*e-d*(1-d/2+e)+s) : h/3 ≤ w := by
  have hd0 : 0 ≤ d := by
    subst d
    exact OrderedRing.mul_nonneg (show 0 ≤ h by grind) (show 0 ≤ h by grind)
  have hd1 := OrderedRing.mul_le_mul_of_nonneg_left hh1 (show 0 ≤ h by grind)
  have hd2 : d ≤ h/64 := by grind
  have hd3 : d ≤ 1/4096 := by grind
  have hd4 : 0 ≤ 4-d := by grind
  have h1 := OrderedRing.mul_le_mul_of_nonneg_left hz hd4
  have h2 := OrderedRing.mul_le_mul_of_nonneg_left (show 1-d/2+e ≤ 2 by grind) hd0
  have h3 := OrderedRing.sq_nonneg (a := e)
  have h4 := OrderedRing.mul_le_mul_of_nonneg_right (show d ≤ 1/4096 by grind) (show 0 ≤ h by grind)
  have hb : 3*h ≤ r*r*w := by grind
  have hr0 : 0 ≤ r := by grind
  have hr2 := OrderedRing.mul_le_mul_of_nonneg_left hrhi hr0
  have hr3 : r*r ≤ 9 := by grind
  have hr4 : 0 < r*r := OrderedRing.mul_pos (by grind) (by grind)
  apply Classical.byContradiction
  intro hn
  have hw : w < h/3 := by grind
  have hlt := OrderedRing.mul_lt_mul_of_pos_left hw hr4
  have hle := OrderedRing.mul_le_mul_of_nonneg_right hr3 (show 0 ≤ h/3 by grind)
  grind

theorem endpoint_negative (d z s : R) (hd1 : d ≤ 1/4096)
    (hs : 0 ≤ s) (h : -(3-d)*z = (1-d)^2-d*d/2+s) : z ≤ -1/4 := by
  have h1 := OrderedRing.sq_nonneg (a := d)
  have h2 : (3:R)/4 ≤ -(3-d)*z := by grind
  apply Classical.byContradiction
  intro hn
  have hz : -1/4 < z := by grind
  have h3 := OrderedRing.mul_lt_mul_of_pos_left hz (show 0 < 3-d by grind)
  grind

-- All-length Cauchy-Schwarz, with an explicit length in the field.
def countR : List R → R
  | [] => 0
  | _::xs => 1 + countR xs

def sumR : List R → R
  | [] => 0
  | x::xs => x + sumR xs

def sqSum : List R → R
  | [] => 0
  | x::xs => x*x + sqSum xs

def sqDiffSum (a : R) : List R → R
  | [] => 0
  | x::xs => (a-x)^2 + sqDiffSum a xs

theorem square_diff_identity (a : R) (xs : List R) :
    sqDiffSum a xs = countR xs*a*a - 2*a*sumR xs+sqSum xs := by
  induction xs with
  | nil => simp only [sqDiffSum, countR, sumR, sqSum]; grind
  | cons x xs ih => simp only [sqDiffSum, countR, sumR, sqSum, ih]; grind

theorem square_diff_nonneg (a : R) (xs : List R) : 0 ≤ sqDiffSum a xs := by
  induction xs with
  | nil => simp only [sqDiffSum]; grind
  | cons x xs ih =>
    simp only [sqDiffSum]
    have h := OrderedRing.sq_nonneg (a := a-x)
    grind

theorem finite_cauchy (xs : List R) : sumR xs*sumR xs ≤ countR xs*sqSum xs := by
  induction xs with
  | nil => simp only [sumR, countR, sqSum]; grind
  | cons x xs ih =>
    have h := square_diff_nonneg x xs
    rw [square_diff_identity] at h
    simp only [sumR, countR, sqSum]
    grind

-- Prefix sums on the 1-based indexing of the source's d-coordinates.
def psum (f : Nat → R) : Nat → R
  | 0 => 0
  | n+1 => psum f n + f (n+1)

def gap (x : Nat → R) (j : Nat) : R := x j - x (j-1)

theorem prefix_congr (f g : Nat → R) (n : Nat)
    (h : ∀ j, 1 ≤ j → j ≤ n → f j = g j) : psum f n = psum g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [psum, psum, ih (fun j hj hjn => h j hj (by omega)), h (n+1) (by omega) (by omega)]

theorem prefix_add (f g : Nat → R) (n : Nat) :
    psum (fun j => f j + g j) n = psum f n + psum g n := by
  induction n with
  | zero => simp only [psum]; grind
  | succ n ih => simp only [psum, ih]; grind

theorem prefix_mul (c : R) (f : Nat → R) (n : Nat) :
    psum (fun j => c*f j) n = c*psum f n := by
  induction n with
  | zero => simp only [psum]; grind
  | succ n ih => simp only [psum, ih]; grind

theorem right_square_telescoping (x : Nat → R) (n : Nat) :
    2*psum (fun j => x j*gap x j) n =
      x n*x n - x 0*x 0 + psum (fun j => gap x j*gap x j) n := by
  induction n with
  | zero => simp only [psum]; grind
  | succ n ih =>
    simp only [psum]
    have hg : gap x (n+1) = x (n+1)-x n := by simp [gap]
    rw [hg]
    grind

theorem left_square_telescoping (x : Nat → R) (n : Nat) :
    2*psum (fun j => x (j-1)*gap x j) n =
      x n*x n - x 0*x 0 - psum (fun j => gap x j*gap x j) n := by
  induction n with
  | zero => simp only [psum]; grind
  | succ n ih =>
    simp only [psum, Nat.add_sub_cancel]
    have hg : gap x (n+1) = x (n+1)-x n := by simp [gap]
    rw [hg]
    grind

-- Constant predecessor block identity, no assumption of nonempty blocks.
theorem constant_block (f x : Nat → R) (c : R) (lo hi : Nat) (hle : lo ≤ hi)
    (h : ∀ j, lo < j → j ≤ hi → f j = c*gap x j) :
    psum f hi = psum f lo + c*(x hi-x lo) := by
  induction hi with
  | zero =>
    have he : lo=0 := by omega
    subst lo
    simp only [psum]
    grind
  | succ n ih =>
    by_cases he : lo = n+1
    · subst lo; grind
    · have hln : lo ≤ n := by omega
      have hh := ih hln (fun j hj hjn => h j hj (by omega))
      have hn := h (n+1) (by omega) (by omega)
      simp only [psum, hh, hn]
      have hg : gap x (n+1) = x (n+1)-x n := by simp [gap]
      rw [hg]
      grind

-- Q is the one-based inverse table. The block hypothesis follows from
-- P(j) <= i iff j <= Q(i); it permits empty blocks.
theorem regroup_blocks (P Q : Nat → Nat) (a x : Nat → R) (n : Nat)
    (hq0 : Q 0=0) (hmono : ∀ k, 1 ≤ k → k ≤ n → Q (k-1) ≤ Q k)
    (hblock : ∀ k j, 1 ≤ k → k ≤ n → Q (k-1) < j → j ≤ Q k → P j=k) :
    psum (fun j => a (P j)*gap x j) (Q n) =
      psum (fun k => a k*gap (fun i => x (Q i)) k) n := by
  induction n with
  | zero => simp only [hq0, psum]
  | succ n ih =>
    have hp := ih (fun k hk hkn => hmono k hk (by omega))
      (fun k j hk hkn hlo hhi => hblock k j hk (by omega) hlo hhi)
    have hb := constant_block (fun j => a (P j)*gap x j) x (a (n+1)) (Q n) (Q (n+1))
      (by simpa only [Nat.add_sub_cancel] using hmono (n+1) (by omega) (by omega))
      (fun j hj hjn => by
        have he := hblock (n+1) j (by omega) (by omega) (by simpa only [Nat.add_sub_cancel] using hj) hjn
        rw [he])
    simp only [psum]
    rw [hb, hp]
    have hg : gap (fun i => x (Q i)) (n+1) = x (Q (n+1))-x (Q n) := by simp [gap]
    rw [hg]

-- A source-faithful eigen-equation model with one-based X_j=d_j,
-- a_j=A_(j-1), P(j)=p(j-1)+1, Q(i)=q(i-1), and artificial zero index.
-- The matrix construction and existence of positive Perron data are in prose.
-- This theorem derives the integrated recurrence for ALL psum lengths.
theorem integrated_from_blocks (P Q : Nat → Nat) (a x : Nat → R) (l : R) (n : Nat)
    (hx0 : x 0=0) (ha0 : a 0=0) (hq0 : Q 0=0)
    (hmono : ∀ k, 1 ≤ k → k ≤ n → Q (k-1) ≤ Q k)
    (hblock : ∀ k j, 1 ≤ k → k ≤ n → Q (k-1) < j → j ≤ Q k → P j=k)
    (hhist : ∀ j, 1 ≤ j → j ≤ Q n → l*a j=(l+1)*a (P j)+x (j-1))
    (hlev : ∀ j, j ≤ n → x (Q j)=l*x j-a j) :
    let I := fun i => psum (fun j => a j*gap x j) i
    let G := fun i => psum (fun j => gap x j*gap x j) i
    let B := fun i => psum (fun j => gap a j*gap a j) i
    let J2 := fun i => x i*x i-2*I i
    l*J2 (Q n) = l*(l+1)*J2 n + 2*l*(x n-a n)*(x n-a n) +
      l*(l-3)*((l-1)*x n*x n+2*x n*(x n-a n))+(l+1)*B n+G (Q n) := by
  dsimp only
  let I := fun i => psum (fun j => a j*gap x j) i
  let G := fun i => psum (fun j => gap x j*gap x j) i
  let B := fun i => psum (fun j => gap a j*gap a j) i
  let F := fun j => x (Q j)
  have heq : l*I (Q n) = (l+1)*psum (fun j => a (P j)*gap x j) (Q n) +
      psum (fun j => x (j-1)*gap x j) (Q n) := by
    dsimp only [I]
    rw [← prefix_mul, ← prefix_mul, ← prefix_add]
    apply prefix_congr
    intro j hj hjn
    have hh := hhist j hj hjn
    grind
  have hreg := regroup_blocks P Q a x n hq0 hmono hblock
  have hg : psum (fun j => a j*gap F j) n =
      l*I n-psum (fun j => a j*gap a j) n := by
    have hp : psum (fun j => a j*gap F j) n =
        psum (fun j => l*(a j*gap x j)+(-1)*(a j*gap a j)) n := by
      apply prefix_congr
      intro j hj hjn
      have h1 := hlev j hjn
      have h2 := hlev (j-1) (by omega)
      dsimp only [F, gap]
      grind
    rw [hp, prefix_add, prefix_mul, prefix_mul]
    dsimp only [I]
    grind
  have hr := right_square_telescoping a n
  have hl := left_square_telescoping x (Q n)
  have hf := hlev n (by omega)
  rw [hreg] at heq
  change l*I (Q n) = (l+1)*psum (fun j => a j*gap F j) n +
    psum (fun j => x (j-1)*gap x j) (Q n) at heq
  rw [hg] at heq
  rw [ha0] at hr
  rw [hx0] at hl
  change 2*psum (fun j => a j*gap a j) n = a n*a n-0*0+B n at hr
  change 2*psum (fun j => x (j-1)*gap x j) (Q n) = x (Q n)*x (Q n)-0*0-G (Q n) at hl
  have hh : 2*l*I (Q n) = 2*l*(l+1)*I n-(l+1)*(a n*a n+B n)+x (Q n)*x (Q n)-G (Q n) := by grind
  have hpoly := integrated_identity l (x n) (a n) (I n) (B n) (G (Q n)) (x (Q n)) hf
  change l*(x (Q n)*x (Q n)-2*I (Q n)) = l*(l+1)*(x n*x n-2*I n)+
    2*l*(x n-a n)*(x n-a n)+l*(l-3)*((l-1)*x n*x n+2*x n*(x n-a n))+(l+1)*B n+G (Q n)
  grind

#print axioms integrated_identity
#print axioms normalized_identity
#print axioms square_completion
#print axioms cost_optimization
#print axioms drift_floor
#print axioms ceiling_square
#print axioms entry_floor
#print axioms endpoint_negative
#print axioms square_diff_identity
#print axioms square_diff_nonneg
#print axioms finite_cauchy
#print axioms prefix_congr
#print axioms prefix_add
#print axioms prefix_mul
#print axioms right_square_telescoping
#print axioms left_square_telescoping
#print axioms constant_block
#print axioms regroup_blocks
#print axioms integrated_from_blocks
end MengReview15
