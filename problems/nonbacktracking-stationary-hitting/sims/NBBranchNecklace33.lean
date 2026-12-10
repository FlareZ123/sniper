import Std

namespace NBBranchNecklace33

-- The exact two-port block contribution after multiplication by 2*d*(d-1),
-- with the common symmetric-mode term omitted. The external masses a,b
-- may vary; their sum s and target mean mu remain fixed.
def scaledBlock (d mu a b : Rat) : Rat :=
  2*d*d*((a-mu)*(a-mu)+(b-mu)*(b-mu)) + (d-1)*(a-b)*(a-b)

theorem mass_product_loss (d mu s a b : Rat) (hs : a+b=s) :
    scaledBlock d mu s 0 - scaledBlock d mu a b =
      4*(d*d+d-1)*a*b := by
  unfold scaledBlock
  grind

-- The first piece of the odd lower coefficient and the averaged chain
-- coefficient, expressed over their common cleared denominator.
theorem coefficient_difference_numerator (d : Rat) :
    3*(2*d*d-3*d+3) - (4*d*d-11*d+11) =
      2*(d*d+d-1) := by grind

-- Exterior current estimates from voltage drops along the two paths.
-- These identities hold even for signed currents on non-bridge edges.
theorem split_identity (p q s TL TR : Rat) (hs : p+q=s) :
    (TL+TR)*p-TR*s = TL*p-TR*q := by grind

theorem split_error (p q s TL TR E : Rat) (hs : p+q=s)
    (hlo : -E ≤ TL*p-TR*q) (hhi : TL*p-TR*q ≤ E) :
    -E ≤ (TL+TR)*p-TR*s ∧ (TL+TR)*p-TR*s ≤ E := by
  rw [split_identity p q s TL TR hs]
  exact ⟨hlo,hhi⟩

-- There are j external edges and j-1 internal block traversals on the
-- left, and ell-j+1 external edges and ell-j traversals on the right.
theorem shortcut_total (ell j r TL TR : Rat)
    (hl : TL=j+(j-1)*r) (hr : TR=ell-j+1+(ell-j)*r) :
    TL+TR=(ell+1)+(ell-1)*r := by grind

theorem shortcut_ratio_error (ell j r TL TR : Rat)
    (hl : TL=j+(j-1)*r) (hr : TR=ell-j+1+(ell-j)*r) :
    TR*(ell+1)-(ell-j+1)*(TL+TR) = r*(ell-2*j+1) := by grind

-- Exact local non-target block terminal voltage relation.
theorem block_drop (d u v z Il Ir s : Rat)
    (ha : (d-1)*(u-z)=Il+s) (hb : (d-1)*(v-z)=s-Ir) :
    (d-1)*(u-v)=Il+Ir := by grind

-- The finite path current estimate only needs a common source bound.
-- This is the cleared telescoping error, not a division by a possible zero.
theorem drop_error_combine (DL DR TL TR p q EL ER E : Rat)
    (hl : DL=TL*p+EL) (hr : DR=TR*q+ER)
    (hDlo : -9 ≤ DL-DR) (hDhi : DL-DR ≤ 9)
    (hLlo : -E ≤ EL) (hLhi : EL ≤ E)
    (hRlo : -E ≤ ER) (hRhi : ER ≤ E) :
    -(9+2*E) ≤ TL*p-TR*q ∧ TL*p-TR*q ≤ 9+2*E := by
  constructor <;> grind

-- Tree counts: a rooted full four/three-branching tree has L=2I+2,
-- E=I+L-1. Inserting h two-port blocks per edge yields this order.
theorem tree_order (d h I L E n : Rat)
    (hL : L=2*I+2) (hE : E=I+L-1)
    (hn : n=h*E*(d+1)+I*(d+1)+L*(d+2)) :
    n=h*(3*I+1)*(d+1)+I*(3*d+5)+2*(d+2) := by grind

def chainCoeff (d : Rat) : Rat :=
  2*d*d*(1/3-1/d+1/(d*d))/((d-1)*(d+1)) +
  1/(6*(d+1)) + (d-1)*(d-2)*(d-2)/(2*(d+1)*(d+1)*(d*d-2))

def branchCoeff (d : Rat) : Rat :=
  (d-1/2+1/(d-1))/(d+1) +
  (d-1)*(d-2)*(d-2)/(2*(d+1)*(d+1)*(d*d-2))

theorem cubic_chain : chainCoeff 3 = 101/336 := by unfold chainCoeff; grind

theorem cubic_branch : branchCoeff 3 = 85/112 := by unfold branchCoeff; grind

theorem cubic_improvement : branchCoeff 3-chainCoeff 3 = 11/24 := by rw [cubic_branch,cubic_chain]; grind

theorem quartic_bridgeless : chainCoeff 4 = 1139/3150 := by unfold chainCoeff; grind

-- All-bridge singleton hubs and one-terminal caps.
theorem singleton_order (d I L n : Rat)
    (hl : L=(d-2)*I+2) (hn : n=I+(d+2)*L) :
    n=(d*d-3)*I+2*(d+2) := by grind

theorem singleton_variance (d mu s p a : Rat)
    (hp : p+(d-1)*a=s) :
    (p-mu)*(p-mu)+(d-1)*(a-mu)*(a-mu) =
      p*p+(d-1)*a*a-2*mu*s+d*mu*mu := by grind

def capCoeff (d : Rat) : Rat :=
  1-1/(3*d)+2*(d-2)/(d*(d-1)*(d+1)*(d*d-2)) +
  (d-1)*(d-3)*(d-2)/(3*d*(d+2)*(d*d+d-3))

def singletonCoeff (d : Rat) : Rat :=
  ((d-1)+d*(d-2)*capCoeff d)/(d*d-3)

def differenceNumerator (d : Rat) : Rat :=
  6*d^6-15*d^5-24*d^4+76*d^3+20*d^2-95*d+18

def shiftedNumerator (x : Rat) : Rat :=
  6*x^6+93*x^5+561*x^4+1678*x^3+2648*x^2+2158*x+750

theorem positive_shift_identity (x : Rat) :
    differenceNumerator (x+3) = shiftedNumerator x := by
  unfold differenceNumerator shiftedNumerator
  grind

theorem cubic_singleton : singletonCoeff 3 = 395/504 := by
  unfold singletonCoeff capCoeff
  grind

theorem cubic_singleton_improvement : singletonCoeff 3-branchCoeff 3 = 25/1008 := by
  rw [cubic_singleton,cubic_branch]
  grind

#print axioms mass_product_loss
#print axioms coefficient_difference_numerator
#print axioms split_identity
#print axioms split_error
#print axioms shortcut_total
#print axioms shortcut_ratio_error
#print axioms block_drop
#print axioms drop_error_combine
#print axioms tree_order
#print axioms cubic_chain
#print axioms cubic_branch
#print axioms cubic_improvement
#print axioms quartic_bridgeless
#print axioms singleton_order
#print axioms singleton_variance
#print axioms positive_shift_identity
#print axioms cubic_singleton
#print axioms cubic_singleton_improvement
end NBBranchNecklace33
