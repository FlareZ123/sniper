import Cert91Part21
import TwoFatBranches91
open Lean.Grind
namespace TwoFat91
variable {F : Type} [Field F] [IsCharP F 2]
theorem noNormalizedTwoFatWindow (l s d a b v w x y : F) (hl : l ≠ 0) (hd : d ≠ 0) (H : MinorLaw l s d a b v w x y) : False := by
  have E := extract l s d a b v w x y H
  by_cases hs : s = 0
  · subst s
    exact zero_branch l d a b v w x y hl hd E
  · obtain ⟨hc,hD,hL,hQ⟩ := consequences l s d a b v w x y E
    obtain ⟨e1,e2,e3⟩ := elimin l s d hc hD hL hQ
    exact nonzero_branch l s d a b v w x y hs E e1 e2 e3
#print axioms noNormalizedTwoFatWindow
end TwoFat91
