import Std
namespace AzuriteScalar

theorem openOrOneException {V : Type} (A B : V → Prop)
    (h : ∀ x y, x ≠ y → A x ∨ B y) :
    (∀ x, A x) ∨ (∀ x, B x) ∨
    ∃ z, ¬ A z ∧ ¬ B z ∧ ∀ x, x ≠ z → A x ∧ B x := by
  classical
  by_cases ha : ∀ x, A x
  · exact Or.inl ha
  by_cases hb : ∀ x, B x
  · exact Or.inr (Or.inl hb)
  obtain ⟨x, hx⟩ := Classical.not_forall.mp ha
  obtain ⟨y, hy⟩ := Classical.not_forall.mp hb
  have eq : x = y := Classical.byContradiction fun hn => (h x y hn).elim hx hy
  subst y
  right; right
  refine ⟨x, hx, hy, ?_⟩
  intro z hz
  exact ⟨(h z x hz).resolve_right hy, (h x z (Ne.symm hz)).resolve_left hx⟩

-- These check final scalar inequalities from separately certified profile ceilings.
-- They do not check the profile ceilings or graph-to-expectation argument.
def scalar (n e d lam T X U : Nat) : Bool :=
  let p := n-e-d
  let w := if e == 2 then 3 else 0
  decide (Int.ofNat (100000000*(e*1000000+d*T+(p-1)*X+U)) - Int.ofNat (1000000*lam*w) < Int.ofNat (100000000*1000000*(3*(n-1)/5+1)))
theorem check_23_0_6 : scalar 23 0 6 0 798904 534128 521554 = true := by decide
#print axioms check_23_0_6
theorem check_25_0_6 : scalar 25 0 6 0 1000000 454131 433098 = true := by decide
#print axioms check_25_0_6
theorem check_27_0_6 : scalar 27 0 6 0 1000000 457771 447674 = true := by decide
#print axioms check_27_0_6
theorem check_29_0_6 : scalar 29 0 6 0 1000000 459993 449938 = true := by decide
#print axioms check_29_0_6
theorem check_31_2_6 : scalar 31 2 6 0 1000000 459993 449938 = true := by decide
#print axioms check_31_2_6
theorem check_32_2_7 : scalar 32 2 7 6091518 739755 515408 510069 = true := by decide
#print axioms check_32_2_7
theorem check_33_2_6 : scalar 33 2 6 0 1000000 463572 446993 = true := by decide
#print axioms check_33_2_6
theorem check_34_2_7 : scalar 34 2 7 0 1000000 419182 398550 = true := by decide
#print axioms check_34_2_7
theorem check_35_2_6 : scalar 35 2 6 0 1000000 464342 455307 = true := by decide
#print axioms check_35_2_6
theorem check_35_2_7 : scalar 35 2 7 5532915 727098 523681 523681 = true := by decide
#print axioms check_35_2_7
theorem check_37_2_6 : scalar 37 2 6 0 1000000 466668 457828 = true := by decide
#print axioms check_37_2_6
theorem check_37_2_7 : scalar 37 2 7 6326960 741301 523630 523630 = true := by decide
#print axioms check_37_2_7
theorem check_39_2_6 : scalar 39 2 6 0 1000000 467673 459357 = true := by decide
#print axioms check_39_2_6
theorem check_39_2_7 : scalar 39 2 7 6139381 746748 525803 525803 = true := by decide
#print axioms check_39_2_7
theorem check_40_2_7 : scalar 40 2 7 5727231 735093 528789 528789 = true := by decide
#print axioms check_40_2_7
theorem check_42_2_7 : scalar 42 2 7 6298918 749941 527468 527468 = true := by decide
#print axioms check_42_2_7
theorem check_44_2_7 : scalar 44 2 7 6549896 761839 528162 528162 = true := by decide
#print axioms check_44_2_7
#print axioms openOrOneException
end AzuriteScalar
