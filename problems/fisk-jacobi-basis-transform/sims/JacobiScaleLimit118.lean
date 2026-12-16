
import Lean
namespace JacobiScaleLimit118
open Lean.Grind

section Field
variable {K : Type} [Field K]

-- Normalized logistic resolvents; the same algebra applies to the measure
-- determining functions on [0,infinity].
theorem resolvent_partial_fraction (u v x : K)
    (huv : u-v ≠ 0) (hu : 1+u*x ≠ 0) (hv : 1+v*x ≠ 0) :
    1/((1+u*x)*(1+v*x)) =
      (u/(1+u*x)-v/(1+v*x))/(u-v) := by
  grind

theorem normalized_resolvent (u x : K) (h : 1+u*x ≠ 0) :
    u*(1+x)/(1+u*x) = 1+(u-1)/(1+u*x) := by
  grind

theorem normalized_complement (v x : K) (hv : v ≠ 0) (h : 1+v*x ≠ 0) :
    (1+x)/(1+v*x) = 1/v+(1-1/v)/(1+v*x) := by
  grind

theorem boundary_partial_fraction (t : K) (ht : t ≠ 0) (h : 2-t ≠ 0) :
    2/(t*(2-t)) = 1/t+1/(2-t) := by grind

theorem logistic_difference (z y : K)
    (hz : z ≠ 0) (hzy : 1+z*y ≠ 0) (hy : 1+y ≠ 0) (h1 : z-1 ≠ 0) :
    (z*y/(1+z*y))*(1- y/(1+y)) =
    (z*y/(1+z*y)-y/(1+y))/(1-1/z) := by grind

-- Scalar Fourier transform identity after writing p = pi*t, S=sinh p,
-- C=cosh p. The actual integral transforms are established analytically.
theorem fourier_product (s p S C : K)
    (hp : p ≠ 0) (hS : S ≠ 0) (hC : C ≠ 0) (h2 : (2:K) ≠ 0) :
    (s/(2*p))*(S/C)*(p/S)^2 = s*p/(2*S*C) := by grind

end Field

-- Rademacher corner averaging. The coincident-index factors are paired.
def sign (b : Bool) : Int := if b then 1 else -1

theorem sign_square (b : Bool) : sign b * sign b = 1 := by cases b <;> decide

theorem sign_fourth (b : Bool) :
    sign b * sign b * sign b * sign b = 1 := by cases b <;> decide

def four (f : Bool → Bool → Bool → Bool → Int) : Int :=
  (([false,true].flatMap fun a =>
    [false,true].flatMap fun b =>
    [false,true].flatMap fun c =>
    [false,true].map fun d => f a b c d)).sum

theorem distinct_corners_average :
    four (fun a b c d => sign a * sign b * sign c * sign d) = 0 := by decide

theorem repeated_row_average :
    four (fun a b _ _ => sign a * sign a * sign b * sign b) = 16 := by decide

theorem repeated_col_average :
    four (fun a b _ _ => sign a * sign b * sign b * sign a) = 16 := by decide

theorem single_corner_average :
    four (fun a _ _ _ => sign a * sign a * sign a * sign a) = 16 := by decide

section Finite
variable {K : Type} [CommRing K]

def avgCorner (i k j l : Nat) (w : Nat → Nat → K) : K :=
  if i=k then w i j * w i l else
  if j=l then w i j * w k j else 0

def rowTerm (i k j l : Nat) (w : Nat → Nat → K) : K :=
  if i=k then w i j * w i l else 0
def colTerm (i k j l : Nat) (w : Nat → Nat → K) : K :=
  if j=l then w i j * w k j else 0
def diagonalTerm (i k j l : Nat) (w : Nat → Nat → K) : K :=
  if i=k ∧ j=l then w i j * w i j else 0

theorem corner_inclusion_exclusion (i k j l : Nat) (w : Nat → Nat → K) :
    avgCorner i k j l w =
      rowTerm i k j l w + colTerm i k j l w - diagonalTerm i k j l w := by
  by_cases hik : i=k <;> by_cases hjl : j=l <;>
    simp [avgCorner,rowTerm,colTerm,diagonalTerm,hik,hjl] <;> grind

-- Arbitrary finite ranges; summation is recursive to make the exact
-- aggregation theorem independent of any matrix or probability library.
def sumN (n : Nat) (f : Nat → K) : K :=
  match n with
  | 0 => 0
  | n+1 => sumN n f + f n

theorem sumN_add (n : Nat) (f g : Nat → K) :
    sumN n (fun i => f i+g i)=sumN n f+sumN n g := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_sub (n : Nat) (f g : Nat → K) :
    sumN n (fun i => f i-g i)=sumN n f-sumN n g := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_mul_left (n : Nat) (a : K) (f : Nat → K) :
    sumN n (fun i => a*f i)=a*sumN n f := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_mul_right (n : Nat) (a : K) (f : Nat → K) :
    sumN n (fun i => f i*a)=sumN n f*a := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih => simp only [sumN,ih]; grind

theorem sumN_zero (n : Nat) : sumN n (fun _ => (0:K)) = 0 := by
  induction n with
  | zero => rfl
  | succ n ih => simp [sumN,ih] <;> grind

theorem sumN_single (n j : Nat) (a : K) :
    sumN n (fun i => if i=j then a else 0) =
      if j<n then a else 0 := by
  induction n with
  | zero => simp [sumN] <;> grind
  | succ n ih =>
    simp only [sumN,ih]
    by_cases h : j<n
    · have hne : n ≠ j := by omega
      have h' : j<n+1 := by omega
      simp [h,hne,h'] <;> grind
    · by_cases h' : n=j
      · have ht : j<n+1 := by omega
        simp [h'] <;> grind
      · have ht : ¬ j<n+1 := by omega
        simp [h,h',ht] <;> grind

theorem sumN_swap (n m : Nat) (f : Nat → Nat → K) :
    sumN n (fun i => sumN m (f i)) =
    sumN m (fun j => sumN n (fun i => f i j)) := by
  induction n with
  | zero => simp [sumN,sumN_zero]
  | succ n ih =>
    simp only [sumN]
    rw [ih, ← sumN_add]

def sum4 (n m : Nat) (f : Nat → Nat → Nat → Nat → K) : K :=
  sumN n (fun i => sumN n (fun k => sumN m (fun j => sumN m (fun l => f i k j l))))

theorem sum4_add (n m : Nat) (f g : Nat → Nat → Nat → Nat → K) :
    sum4 n m (fun i k j l => f i k j l + g i k j l) = sum4 n m f + sum4 n m g := by
  simp only [sum4,sumN_add]

theorem sum4_sub (n m : Nat) (f g : Nat → Nat → Nat → Nat → K) :
    sum4 n m (fun i k j l => f i k j l - g i k j l) = sum4 n m f - sum4 n m g := by
  simp only [sum4,sumN_sub]

theorem sumN_congr (n : Nat) (f g : Nat → K)
    (h : ∀ i, i<n → f i=g i) : sumN n f = sumN n g := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [sumN]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

theorem row_collapse (n m : Nat) (w : Nat → Nat → K) :
    sum4 n m (fun i k j l => rowTerm i k j l w) =
    sumN n (fun i => (sumN m (w i))*(sumN m (w i))) := by
  unfold sum4
  apply sumN_congr
  intro i hi
  have he : (fun k => sumN m (fun j => sumN m (fun l => rowTerm i k j l w))) =
            (fun k => if k=i then sumN m (fun j => sumN m (fun l => w i j*w i l)) else 0) := by
    funext k
    by_cases hk : k=i
    · subst k
      simp [rowTerm]
    · have hne : i ≠ k := Ne.symm hk
      simp [rowTerm,hk,hne,sumN_zero]
  rw [he,sumN_single,ite_eq_left hi]
  simp only [sumN_mul_left,sumN_mul_right]

theorem col_collapse (n m : Nat) (w : Nat → Nat → K) :
    sum4 n m (fun i k j l => colTerm i k j l w) =
    sumN m (fun j => (sumN n (fun i => w i j))*(sumN n (fun i => w i j))) := by
  unfold sum4
  have he : ∀ i k, sumN m (fun j => sumN m (fun l => colTerm i k j l w)) =
                      sumN m (fun j => w i j * w k j) := by
    intro i k
    apply sumN_congr
    intro j hj
    have hl : (fun l => colTerm i k j l w) = (fun l => if l=j then w i j*w k j else 0) := by
      funext l
      by_cases h : l=j
      · subst l; simp [colTerm]
      · have hne : j ≠ l := Ne.symm h
        simp [colTerm,h,hne]
    rw [hl,sumN_single,ite_eq_left hj]
  simp only [he]
  simp only [sumN_swap n m]
  simp only [sumN_mul_left,sumN_mul_right]

theorem diagonal_collapse (n m : Nat) (w : Nat → Nat → K) :
    sum4 n m (fun i k j l => diagonalTerm i k j l w) =
    sumN n (fun i => sumN m (fun j => w i j*w i j)) := by
  unfold sum4
  apply sumN_congr
  intro i hi
  have he : (fun k => sumN m (fun j => sumN m (fun l => diagonalTerm i k j l w))) =
            (fun k => if k=i then sumN m (fun j => w i j*w i j) else 0) := by
    funext k
    by_cases hk : k=i
    · subst k
      rw [ite_eq_left rfl]
      apply sumN_congr
      intro j hj
      have hl : (fun l => diagonalTerm i i j l w) =
                (fun l => if l=j then w i j*w i j else 0) := by
        funext l
        by_cases h : l=j
        · subst l; simp [diagonalTerm]
        · have hne : j ≠ l := Ne.symm h
          simp [diagonalTerm,h,hne]
      rw [hl,sumN_single,ite_eq_left hj]
    · have hne : i ≠ k := Ne.symm hk
      simp [diagonalTerm,hk,hne,sumN_zero]
  rw [he,sumN_single,ite_eq_left hi]

-- Exact finite fourth-moment aggregation, valid over any commutative ring.
theorem fourth_moment_sum (n m : Nat) (w : Nat → Nat → K) :
    sum4 n m (fun i k j l => avgCorner i k j l w) =
    sumN n (fun i => (sumN m (w i))*(sumN m (w i))) +
    sumN m (fun j => (sumN n (fun i => w i j))*(sumN n (fun i => w i j))) -
    sumN n (fun i => sumN m (fun j => w i j*w i j)) := by
  simp only [corner_inclusion_exclusion,sum4_sub,sum4_add,row_collapse,col_collapse,diagonal_collapse]

end Finite

#print axioms resolvent_partial_fraction
#print axioms normalized_resolvent
#print axioms normalized_complement
#print axioms boundary_partial_fraction
#print axioms logistic_difference
#print axioms fourier_product
#print axioms sign_square
#print axioms sign_fourth
#print axioms distinct_corners_average
#print axioms repeated_row_average
#print axioms repeated_col_average
#print axioms single_corner_average
#print axioms corner_inclusion_exclusion
#print axioms sumN_single
#print axioms sumN_swap
#print axioms row_collapse
#print axioms col_collapse
#print axioms diagonal_collapse
#print axioms fourth_moment_sum

end JacobiScaleLimit118
