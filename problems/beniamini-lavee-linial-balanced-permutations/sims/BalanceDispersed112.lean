import Std

namespace BalanceDispersed112

-- The sign of a triple is a linear combination of its three pair signs.
def pairSign (a b : Nat) : Int := if a < b then 1 else -1

def patternSign (a b c : Nat) : Int :=
  if a < b then
    if b < c then 1 else if a < c then -1 else 1
  else
    if a < c then -1 else if b < c then 1 else -1

theorem sign_identity (a b c : Nat) :
    patternSign a b c = pairSign a b - pairSign a c + pairSign b c := by
  by_cases h1 : a < b <;> by_cases h2 : a < c <;> by_cases h3 : b < c <;>
    simp [patternSign, pairSign, h1, h2, h3] <;> omega

-- The two sums of first-order pair coefficients are equal after multiplying by 2.
theorem weight_cancellation (n i : Int) :
    2*(n-i)*n-2*(n-i)*(n-i+1) =
    2*(i-1)*n-2*(i-1)*i := by
  -- Int polynomial normalization by distributivity.
  simp only [Int.sub_mul, Int.mul_sub, Int.mul_add]
  rw [Int.mul_right_comm 2 n i]
  omega

-- Bernstein rank vectors at x=1/6,1/2,5/6 (scaled by 36).
theorem positions_det :
    (25:Int)*(18*25-9*10)-10*(9*25-9*1)+1*(9*10-18*1) = 6912 := by decide

-- Mean Bernstein vectors on the three equal value bands (scaled by 27).
theorem bands_det :
    (19:Int)*(13*19-7*7)-7*(7*19-7*1)+1*(7*7-13*1) = 2916 := by decide

-- The map from the four independent entries of a zero-row/column-sum
-- 3 by 3 matrix to the six permutation sums.
def image (a b c d : Int) : Int × Int × Int × Int × Int × Int :=
  (2*a+b+c+2*d, a-b-c-2*d, a+2*b+2*c+d,
   -a+b-2*c-d, -a-2*b+c-d, -2*a-b-c+d)

theorem image_subspace (a b c d : Int) :
    let (u,v,w,x,y,z) := image a b c d
    u+v+w+x+y+z=0 ∧ u-v-w+x+y-z=0 := by
  dsimp [image]
  omega

theorem image_injective (a b c d : Int)
    (h : image a b c d = (0,0,0,0,0,0)) :
    a=0 ∧ b=0 ∧ c=0 ∧ d=0 := by
  have h1 := congrArg Prod.fst h
  have h2 := congrArg (fun t => t.2.1) h
  have h3 := congrArg (fun t => t.2.2.1) h
  have h4 := congrArg (fun t => t.2.2.2.1) h
  have h5 := congrArg (fun t => t.2.2.2.2.1) h
  have h6 := congrArg (fun t => t.2.2.2.2.2) h
  dsimp [image] at h1 h2 h3 h4 h5 h6
  omega

-- Literal six permutation sums of the outer product of two vectors with sum zero.
theorem outer_product_image (a b c d : Int) :
    image (a*c) (a*d) (b*c) (b*d) =
    (a*c+b*d+(-a-b)*(-c-d), a*c+b*(-c-d)+(-a-b)*d,
     a*d+b*c+(-a-b)*(-c-d), a*d+b*(-c-d)+(-a-b)*c,
     a*(-c-d)+b*c+(-a-b)*d, a*(-c-d)+b*d+(-a-b)*c) := by
  simp [image, Int.sub_mul, Int.mul_sub, Int.neg_mul, Int.mul_neg]
  omega

#print axioms sign_identity
#print axioms weight_cancellation
#print axioms positions_det
#print axioms bands_det
#print axioms image_subspace
#print axioms image_injective
#print axioms outer_product_image

end BalanceDispersed112
