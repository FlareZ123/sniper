import Std

/- Algebraic and combinatorial core of the single-exception-pair
   Pick-residue budget. The analytic LP and Pick representation
   arguments are in the accompanying manuscript. -/
namespace SinglePair70

def f1 (q0 q1 x a : Rat) : Rat := (x-a)*q0+q1
def f2 (q0 q1 q2 x a : Rat) : Rat :=
  (x-a)^2*q0+2*(x-a)*q1+q2

theorem dual_hankel_identity (q0 q1 q2 x a : Rat) :
    q0*f2 q0 q1 q2 x a-(f1 q0 q1 x a)^2 = q0*q2-q1^2 := by
  unfold f1 f2
  grind

theorem at_middle_zero (q0 q1 q2 x a c : Rat)
    (h0 : q0 ≠ 0) (h1 : f1 q0 q1 x a=0) :
    (f2 q0 q1 q2 x a+c*q0)/q0 =
      c-( (q1/q0)^2-q2/q0) := by
  have hh := dual_hankel_identity q0 q1 q2 x a
  rw [h1] at hh
  grind

theorem residue_positive_iff (r c B : Rat) (hr : 0<r) :
    0<r*(c-B) ↔ B<c := by
  constructor
  · intro h
    by_cases hn : B<c
    · exact hn
    · have hc : c-B ≤ 0 := by grind
      have hp := Rat.mul_le_mul_of_nonneg_left hc (Rat.le_of_lt hr)
      grind
  · intro h
    exact Rat.mul_pos hr (by grind)

theorem residue_zero_iff (r c B : Rat) (hr : 0<r) :
    r*(c-B)=0 ↔ c=B := by
  constructor
  · intro h
    grind
  · intro h
    rw [h]
    grind

theorem residue_nonpositive (r c B : Rat) (hr : 0<r) (h : c≤B) :
    r*(c-B)≤0 := by
  have hc : c-B≤0 := by grind
  have hp := Rat.mul_le_mul_of_nonneg_left hc (Rat.le_of_lt hr)
  grind

/- Sorted pole list, with `true` meaning a positive (bad) residue.
   There is a virtual good endpoint at each infinity. An interval
   is guaranteed a real root if neither of its endpoints is bad. -/
def badPoles : List Bool → Nat
  | [] => 0
  | b::bs => (if b then 1 else 0)+badPoles bs

def badIntervals : Bool → List Bool → Nat
  | a, [] => if a then 1 else 0
  | a, b::bs => (if a || b then 1 else 0)+badIntervals b bs

def goodIntervals : Bool → List Bool → Nat
  | a, [] => if a then 0 else 1
  | a, b::bs => (if a || b then 0 else 1)+goodIntervals b bs

theorem interval_partition (a : Bool) (bs : List Bool) :
    goodIntervals a bs + badIntervals a bs = bs.length+1 := by
  induction bs generalizing a with
  | nil => cases a <;> decide
  | cons b bs ih =>
    have h := ih b
    cases a <;> cases b <;> simp [goodIntervals,badIntervals] at * <;> omega

theorem bad_intervals_bound (a : Bool) (bs : List Bool) :
    badIntervals a bs ≤ (if a then 1 else 0)+2*badPoles bs := by
  induction bs generalizing a with
  | nil => cases a <;> decide
  | cons b bs ih =>
    have h := ih b
    cases a <;> cases b <;> simp [badIntervals,badPoles] at * <;> omega

theorem rational_numerator_nonreal_budget (bs : List Bool)
    (realRoots nonrealRoots : Nat)
    (hdegree : realRoots+nonrealRoots≤bs.length+1)
    (hreal : goodIntervals false bs≤realRoots) :
    nonrealRoots≤2*badPoles bs := by
  have h1 := interval_partition false bs
  have h2 := bad_intervals_bound false bs
  simp at h2
  omega

/- At a threshold c, the positive and negative perturbations give
   different numbers of bad residues. Combining the two local
   multiplicity-splitting budgets yields the improved boundary bound. -/
theorem joint_defect_budget (nlt neq nonreal excess plus minus : Nat)
    (hp : plus≤2*(nlt+neq)) (hm : minus≤2*nlt)
    (hs : 2*nonreal+2*excess≤plus+minus) :
    nonreal+excess≤2*nlt+neq := by
  omega

/- A pole term's displacement from 0 to i. This is the squared
   inequality for |1/(i-lambda)+1/lambda| ≤ 1/lambda^2,
   using the actual real and imaginary parts. -/
def deltaRe (l : Rat) : Rat := 1/l-l/(l^2+1)
def deltaIm (l : Rat) : Rat := -1/(l^2+1)

theorem displacement_identity (l : Rat) (hl : l≠0) :
    (deltaRe l)^2+(deltaIm l)^2 = 1/(l^2*(l^2+1)) := by
  unfold deltaRe deltaIm
  have hn : l^2+1≠0 := by
    have hs : 0≤l*l := by
      by_cases h : 0≤l
      · exact Rat.mul_nonneg h h
      · have hh : 0≤-l := by grind
        have hsq := Rat.mul_nonneg hh hh
        grind
    grind
  grind

theorem displacement_squared_bound (l : Rat) (hl : l≠0) :
    (deltaRe l)^2+(deltaIm l)^2 ≤ 1/l^4 := by
  rw [displacement_identity l hl]
  have hs : 0<l^2 := by
    by_cases h : 0<l
    · have hsq := Rat.mul_pos h h
      grind
    · have hh : 0< -l := by grind
      have hsq := Rat.mul_pos hh hh
      grind
  have h1 : 0<l^4 := by
    have hsq := Rat.mul_pos hs hs
    grind
  have h2 : 0<l^2*(l^2+1) := Rat.mul_pos hs (by grind)
  have hc : l^4≤l^2*(l^2+1) := by grind
  have hi1 := Rat.inv_pos.mpr h1
  have hi2 := Rat.inv_pos.mpr h2
  have hh := Rat.mul_le_mul_of_nonneg_right hc (Rat.le_of_lt (Rat.mul_pos hi1 hi2))
  grind

/- Sharp finite witness: P(D)=cos(D) on degree <=2; g=1,a=0,c=2.
   Its good middle output is x and the exceptional output is x^2+1.
   In particular the single bad residue gives a conjugate pair. -/
def cosAction2 (p0 p1 p2 x : Rat) : Rat :=
  p0+p1*x+p2*x^2-p2

theorem cos_good_middle (x : Rat) :
    cosAction2 0 1 0 x=x := by
  unfold cosAction2
  grind

theorem cos_exception (x : Rat) :
    cosAction2 2 0 1 x=x^2+1 := by
  unfold cosAction2
  grind

theorem cos_exception_no_real (x : Rat) :
    cosAction2 2 0 1 x≠0 := by
  rw [cos_exception]
  have hs : 0≤x*x := by
    by_cases h : 0≤x
    · exact Rat.mul_nonneg h h
    · have hn : 0≤-x := by grind
      have hp := Rat.mul_nonneg hn hn
      grind
  grind

#print axioms dual_hankel_identity
#print axioms at_middle_zero
#print axioms residue_positive_iff
#print axioms residue_zero_iff
#print axioms residue_nonpositive
#print axioms interval_partition
#print axioms bad_intervals_bound
#print axioms rational_numerator_nonreal_budget
#print axioms joint_defect_budget
#print axioms displacement_identity
#print axioms displacement_squared_bound
#print axioms cos_good_middle
#print axioms cos_exception
#print axioms cos_exception_no_real


/- Effective localization: each tail zero of absolute value l at most
   L*X contributes <= (L*X)^2/l^2 to the near count, and its reciprocal
   contributes <= L*X/l^2 to the reciprocal-sum estimate. -/
theorem inverse_square_count_term (l T : Rat)
    (hl : 0<l) (hT : l≤T) :
    1 ≤ T^2/l^2 := by
  have ht : 0≤T := by grind
  have h1 := Rat.mul_le_mul_of_nonneg_right hT (Rat.le_of_lt hl)
  have h2 := Rat.mul_le_mul_of_nonneg_left hT ht
  have hsq : 0<l^2 := by
    have hh := Rat.mul_pos hl hl
    grind
  have hi := Rat.inv_pos.mpr hsq
  have h3 : l^2≤T^2 := by grind
  have hh := Rat.mul_le_mul_of_nonneg_right h3 (Rat.le_of_lt hi)
  grind

theorem inverse_sum_tail_term (l T : Rat)
    (hl : 0<l) (hT : l≤T) :
    1/l ≤ T/l^2 := by
  have hsq : 0<l^2 := by
    have hh := Rat.mul_pos hl hl
    grind
  have hi := Rat.inv_pos.mpr hsq
  have hh := Rat.mul_le_mul_of_nonneg_right hT (Rat.le_of_lt hi)
  grind

theorem sqrt_split_bound (u v A B : Rat)
    (hu : 0≤u) (hv : 0≤v) (_ha : 0≤A) (_hb : 0≤B)
    (h1 : A^2≤u^2) (h2 : B^2≤v^2) :
    A+B≤u+v := by
  have hA : A≤u := by
    by_cases h : A≤u
    · exact h
    · have hp : u<A := by grind
      have hh := Rat.mul_lt_mul_of_pos_left hp (show 0<A+u by grind)
      grind
  have hB : B≤v := by
    by_cases h : B≤v
    · exact h
    · have hp : v<B := by grind
      have hh := Rat.mul_lt_mul_of_pos_left hp (show 0<B+v by grind)
      grind
  grind

theorem explicit_localization_contradiction
    (u hlin tlin hcount tcount hsqrt tsqrt : Rat)
    (h1 : hlin≤1/16) (h2 : tlin≤1/16)
    (h3 : hcount≤1/16) (h4 : tcount≤1/16)
    (h5 : hsqrt≤1/8) (h6 : tsqrt≤1/8)
    (hupper : u≤hlin+tlin+hcount+tcount+hsqrt+tsqrt)
    (hlower : 3/4≤u) : False := by grind

#print axioms inverse_square_count_term
#print axioms inverse_sum_tail_term
#print axioms sqrt_split_bound
#print axioms explicit_localization_contradiction

end SinglePair70
