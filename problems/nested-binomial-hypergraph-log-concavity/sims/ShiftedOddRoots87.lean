import Std

namespace ShiftedOddRoots87

-- Exact coefficient obstruction. The universal mathematical statement
-- concerns real factorizations; this is its integer-polynomial identity.
theorem coefficient_gap (X Y W : Int) (h1 h2 : Int)
    (H1 : h1 = X-W) (H2 : 2*h2 = 2*Y-2*W*X+W*(W-1)) :
    2*h2-h1^2 = 2*Y-X^2-W := by
  grind

-- Nonnegative consecutive-ratio comparison for t>=3, d>=2.
theorem ratio_margin (t d M : Int) (ht : 3 ≤ t) (hd : 2 ≤ d)
    (hm : 2*M = (t+1)*(t+2)) :
    (M+d)*(d+1) ≥ (t+d+1)^2 := by
  have h : (t-1)*d-(t+1) = (t-3)+(t-1)*(d-2) := by grind
  have h1 := Int.mul_nonneg (show 0 ≤ t-1 by omega) (show 0 ≤ d-2 by omega)
  have h2 : 0 ≤ (t-1)*d-(t+1) := by omega
  have h3 := Int.mul_nonneg (show 0 ≤ t by omega) h2
  have id : 2*((M+d)*(d+1)-(t+d+1)^2) = t*((t-1)*d-(t+1)) := by grind
  omega

-- A denominator-free induction step. It applies to the actual binomial
-- X,Y by their ordinary binomial recurrences.
theorem ratio_step (M X Y Xnext Ynext u v q : Int)
    (hm : 1 ≤ M) (hq : 0 < q) (hu0 : 0 ≤ u) (hx0 : 0 ≤ X)
    (huv : u^2 ≤ v*q) (h : (M+1)*X^2 ≤ 2*M*Y)
    (hx : q*Xnext = u*X) (hy : q*Ynext = v*Y) :
    (M+1)*Xnext^2 ≤ 2*M*Ynext := by
  have hu : 0 ≤ u^2 := Int.pow_nonneg hu0
  have ha : 0 ≤ (M+1)*X^2 := Int.mul_nonneg (by omega) (Int.pow_nonneg hx0)
  have hvq : 0 ≤ v*q := Int.le_trans hu huv
  have h1 := Int.mul_le_mul_of_nonneg_left huv ha
  have h2 := Int.mul_le_mul_of_nonneg_right h hvq
  have h3 := Int.le_trans h1 h2
  have hleft : ((M+1)*Xnext^2)*(q*q) = ((M+1)*X^2)*u^2 := by grind
  have hright : (2*M*Ynext)*(q*q) = (2*M*Y)*(v*q) := by grind
  apply Int.le_of_mul_le_mul_right _ (Int.mul_pos hq hq)
  omega

-- The strict negative Newton gap. All conditions are obtained from
-- the binomial ratio bound, monotonicity in d and Vandermonde's identity.
theorem strict_gap (M X Y W : Int) (hm : 1 ≤ M) (hxm : M ≤ X)
    (hxw : W < X) (h : (M+1)*X^2 ≤ 2*M*Y) : 0 < 2*Y-X^2-W := by
  have h1 := Int.mul_le_mul_of_nonneg_right hxm (show 0 ≤ X by omega)
  have h2 : M*X ≤ M*(2*Y-X^2) := by grind
  have h3 : X ≤ 2*Y-X^2 := Int.le_of_mul_le_mul_left h2 (by omega)
  omega

-- For a real factorization with constant term one, h1=sum alpha,
-- h2=sum_{i<j} alpha_i alpha_j. The following recurrence expresses
-- h1^2-2*h2 as a sum of squares. This version checks the exact identity
-- for integer factors, and the proof is a polynomial identity.
def firstTwo : List Int → Int × Int
  | [] => (0,0)
  | a :: xs => let (u,v) := firstTwo xs; (u+a,v+a*u)

theorem sum_square_identity (xs : List Int) :
    (firstTwo xs).1^2 - 2*(firstTwo xs).2 = (xs.map (fun x => x^2)).sum := by
  induction xs with
  | nil => decide
  | cons a xs ih =>
    simp [firstTwo, List.sum_cons]
    grind

#print axioms coefficient_gap
#print axioms ratio_margin
#print axioms ratio_step
#print axioms strict_gap
#print axioms sum_square_identity
end ShiftedOddRoots87

namespace ShiftedOddRoots87

-- Exact coefficients from the defining generating numerator, even t.
def choose (n k : Nat) : Nat :=
  if k > n then 0 else
    (List.range k).foldl (fun a i => a*(n-i)/(i+1)) 1

def hCoeff (t d k : Nat) : Int :=
  (List.range (k+1)).foldl (fun s i =>
    let v := Int.ofNat (choose (t*d+1) i * choose (choose (k-i+t) t) d)
    if i%2 == 0 then s+v else s-v) 0

def hVector (t d : Nat) : List Int :=
  (List.range (t*d-t+1)).map (hCoeff t d)

def gammaCoeff (q k : Nat) (g : List Int) : Int :=
  (List.range (q+1)).foldl (fun s i =>
    if i ≤ k then s+g[i]!*Int.ofNat (choose (2*(q-i)) (k-i)) else s) 0

theorem even_three_vectors :
  hVector 4 3 = [0,10,325,1410,2285,1410,325,10,0] ∧
  hVector 6 3 = [0,35,2611,39025,237405,674520,951664,674520,237405,39025,2611,35,0] := by decide

theorem even_three_gamma :
  (List.range 7).map (fun k => gammaCoeff 3 k [10,265,200,95]) =
    [10,325,1410,2285,1410,325,10] ∧
  (List.range 11).map (fun k => gammaCoeff 5 k [35,2261,19362,53725,35224,4536]) =
    [35,2611,39025,237405,674520,951664,674520,237405,39025,2611,35] := by decide

-- Primitive, signed Sturm sequences of gamma / 5 and gamma / 7.
def p4 (x : Int) : Int := 19*x^3+40*x^2+53*x+2
def p4d (x : Int) : Int := 57*x^2+80*x+53
def p4s2 (x : Int) : Int := 127-203*x

theorem sturm4a (x : Int) :
  171*p4 x = (57*x+40)*p4d x-14*p4s2 x := by
  unfold p4 p4d p4s2
  grind

theorem sturm4b (x : Int) :
  41209*p4d x = (-11571*x-23479)*p4s2 x-5165910*(-1) := by
  unfold p4d p4s2
  grind

def p6 (x : Int) : Int := 648*x^5+5032*x^4+7675*x^3+2766*x^2+323*x+5
def p6d (x : Int) : Int := 3240*x^4+20128*x^3+23025*x^2+5532*x+323
def p6s2 (x : Int) : Int := 6443762*x^3+11122035*x^2+2956368*x+193042
def p6s3 (x : Int) : Int := 78786964715*x^2+27383557524*x+2495635087
def p6s4 (x : Int) : Int := 15407500503286*x+4062379572233

theorem sturm6a (x : Int) :
  2025*p6 x = (405*x+629)*p6d x-p6s2 x := by
  unfold p6 p6d p6s2
  grind

theorem sturm6b (x : Int) :
  10380517178161*p6d x = (5219447220*x+23416162034)*p6s2 x-467775*p6s3 x := by
  unfold p6d p6s2 p6s3
  grind

theorem sturm6c (x : Int) :
  6207385809002655031225*p6s2 x = (507684449325857830*x+699818251706029737)*p6s3 x-134946723316093*p6s4 x := by
  unfold p6s2 p6s3 p6s4
  grind

theorem sturm6d (x : Int) :
  237391071758758343296797796*p6s3 x = (1213910198498738823553490*x+101849620316332967265269)*p6s4 x-178689671008933935383200762384192575*(-1) := by
  unfold p6s3 p6s4
  grind

def variations : List Int → Nat
  | a::b::xs => (if a*b<0 then 1 else 0)+variations (b::xs)
  | _ => 0

theorem sturm_counts :
  variations [-1,1,1,-1] - variations [1,1,1,-1] = 1 ∧
  variations [-1,1,-1,1,-1,-1] - variations [1,1,1,1,1,-1] = 3 := by decide

#print axioms even_three_vectors
#print axioms even_three_gamma
#print axioms sturm4a
#print axioms sturm4b
#print axioms sturm6a
#print axioms sturm6b
#print axioms sturm6c
#print axioms sturm6d
#print axioms sturm_counts
end ShiftedOddRoots87
