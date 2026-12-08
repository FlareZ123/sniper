import Std

/-! Scalar obligations of the bridge-block induction.  The graph-theoretic
matching-polytope, Hall, and local lifting arguments are analytic. -/
namespace BridgeBlocks47

theorem hall_after_one_loss (b i e : Nat)
    (h₁ : 2*b ≤ i+1) (h₂ : i ≤ 2*e) : b ≤ e := by omega

theorem root_weight (n d m s : Nat)
    (h : n = 2*m+d) (hs : m ≤ s) : n ≤ 2*s+d := by omega

theorem excluded_parent_weight (n d m s : Nat)
    (h : n = 2*m+d+1) (hs : m ≤ s) : n ≤ 2*s+d+1 := by omega

theorem unrestricted_parent_weight (n d m s a : Nat)
    (h : n = 2*m+d+1) (hs : m+1 ≤ s+a) : n+1 ≤ 2*(s+a)+d := by omega

theorem combine_excluded (n childN d m s childChosen : Nat)
    (h : n = 2*m+d+1) (hs : m ≤ s)
    (hc : childN+d ≤ 2*childChosen) :
    n+childN ≤ 2*(s+childChosen)+1 := by omega

theorem combine_unrestricted (n childN d m s a childChosen : Nat)
    (h : n = 2*m+d+1) (hs : m+1 ≤ s+a)
    (hc : childN+d ≤ 2*childChosen) :
    n+childN+1 ≤ 2*(s+a+childChosen) := by omega

theorem combine_root (n childN d m s childChosen : Nat)
    (h : n = 2*m+d) (hs : m ≤ s)
    (hc : childN+d ≤ 2*childChosen) :
    n+childN ≤ 2*(s+childChosen) := by omega

theorem local_gain_internal (m a x : Nat) (ha : m ≤ a) (hx : 1 ≤ x) :
    m+1 ≤ a+x := by omega

theorem pair_probabilities_scaled (ab ac bc z total : Nat)
    (h₁ : 2*(ab+ac)=total) (h₂ : 2*(ab+bc)=total)
    (h₃ : 2*(ac+bc)=total) (ht : ab+ac+bc+z=total) :
    4*ab=total ∧ 4*ac=total ∧ 4*bc=total ∧ 4*z=total := by omega

#print axioms hall_after_one_loss
#print axioms root_weight
#print axioms excluded_parent_weight
#print axioms unrestricted_parent_weight
#print axioms combine_excluded
#print axioms combine_unrestricted
#print axioms combine_root
#print axioms local_gain_internal
#print axioms pair_probabilities_scaled
end BridgeBlocks47
