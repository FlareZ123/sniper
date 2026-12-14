import Std

noncomputable section

/-! Independent review calculations. The first identity specializes the
quadratic in Bernstein--Blekherman--Sinn, Example 3.1, to the twelve
binary observations of Agent88's four-star matrix after column
permutation (3,4,1,2). The second calculation checks the concrete
counterexample to Rubei's Corollary 7(2). These are review certificates,
not an additional independent persistent reviewer or a complete
formalization of the real rank-classification theorem. -/
namespace PriorSpecialization53

def det2 (a b c d : Rat) : Rat := a*d-b*c

def det3 (a b c d e f g h i : Rat) : Rat :=
  a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g)

def bbsPolynomial (t : Rat) : Rat :=
  det2 t 1 1 0 * det3 t 1 0 0 1 1 1 0 0 -
  det2 t 1 0 1 * det3 t 1 0 1 0 1 1 1 0

theorem exact_bbs_specialization (t : Rat) :
    bbsPolynomial t = t^2-t-1 := by
  unfold bbsPolynomial det2 det3
  grind

theorem exact_discriminant : (-1 : Rat)^2-4*1*(-1)=5 := by grind

-- Their four exceptional-locus cubics, after the same specialization.
theorem exceptional_coefficients :
    ((1 : Rat)*1*1-0*1*0 = 1) ∧
    ((1 : Rat)*1*1-0*0*1 = 1) ∧
    ((0 : Rat)*1*0-1*1*1 = -1) ∧
    ((1 : Rat)*0*0-1*1*1 = -1) := by grind

def sourceMatrix (i : Fin 2) (j : Fin 3) : Rat :=
  if i.val = j.val then 1 else 0

def claimedGenerator (j : Fin 3) : Rat :=
  if j = 0 then -sourceMatrix 0 1
  else if j = 1 then sourceMatrix 0 0
  else 0

def rowDot (i : Fin 2) : Rat :=
  sourceMatrix i 0 * claimedGenerator 0 +
  sourceMatrix i 1 * claimedGenerator 1 +
  sourceMatrix i 2 * claimedGenerator 2

theorem claimed_generator_not_in_full_kernel :
    rowDot 0 = 0 ∧ rowDot 1 = 1 := by
  simp [rowDot, sourceMatrix, claimedGenerator]
  grind

#print axioms exact_bbs_specialization
#print axioms exact_discriminant
#print axioms exceptional_coefficients
#print axioms claimed_generator_not_in_full_kernel

end PriorSpecialization53
