import Lean
open Lean.Grind
set_option maxHeartbeats 0
set_option linter.unusedVariables false
namespace GlobalRank47
variable {K : Type} [Field K]
def hessDet (r s t : K) := -(2*r+s)*(s*s+t*t)+r*r*s
theorem singletonDet : hessDet (K:=K) 1 1 0 = -2 ∧ hessDet (K:=K) 1 (-1) 0 = -2 ∧ hessDet (K:=K) 1 0 1 = -2 ∧ hessDet (K:=K) 1 0 (-1) = -2 ∧ hessDet (K:=K) 0 1 (-1) = -2 ∧ hessDet (K:=K) 0 1 1 = -2 := by
  unfold hessDet
  grind

theorem mulNz (a b : K) (ha : a ≠ 0) (hb : b ≠ 0) : a*b ≠ 0 := by grind
theorem cancelZero (a b : K) (ha : a ≠ 0) (h : a*b=0) : b=0 := by grind

theorem selfContraction (r s t : K) (hTwo : (2:K) ≠ 0)
 (h0 : 2*r*r+2*r*s=0) (h1 : r*r+s*s-t*t=0) (h2 : -2*s*t=0) : r=0 ∧ s=0 ∧ t=0 := by
 have h3 : 2*(s*t)=0 := by grind
 have h4 : s*t=0 := cancelZero _ _ hTwo h3
 have h5 : 2*(r*(r+s))=0 := by grind
 have h6 : r*(r+s)=0 := cancelZero _ _ hTwo h5
 by_cases hs : s=0
 · have hr : r*r=0 := by grind
   have hr0 : r=0 := by
     by_cases hn : r = 0
     · exact hn
     · exact False.elim (mulNz r r hn hn hr)
   have ht : t*t=0 := by grind
   have ht0 : t=0 := by
     by_cases hn : t = 0
     · exact hn
     · exact False.elim (mulNz t t hn hn ht)
   exact ⟨hr0,hs,ht0⟩
 · have ht : t=0 := cancelZero _ _ hs h4
   by_cases hr : r=0
   · have hss : s*s=0 := by grind
     exact False.elim (mulNz s s hs hs hss)
   · have hrs : r+s=0 := cancelZero _ _ hr h6
     have hss : 2*(s*s)=0 := by grind
     exact False.elim (mulNz (2:K) (s*s) hTwo (mulNz s s hs hs) hss)

theorem slopeSwap (t C D : K) (hD : D ≠ 0) (h0 : C+t*D=0) (h1 : C=0) : t=0 := by
 have h2 : D*t=0 := by grind
 exact cancelZero D t hD h2

#print axioms singletonDet
#print axioms selfContraction
#print axioms slopeSwap
end GlobalRank47
