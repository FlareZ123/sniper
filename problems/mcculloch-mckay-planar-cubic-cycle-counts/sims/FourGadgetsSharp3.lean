import Std
set_option maxHeartbeats 0
namespace FourGadgetsSharp3
-- For any multiset of the four networks and direct rungs, the path
-- budget and deficit obey these identities; no assumptions about
-- arrangement are needed to prove the impossibility of count 684.
theorem no684 (u a b c t S D : Nat)
    (hS : S=u+4*a+7*b+8*c+14*t)
    (hD : D=3*a+14*b+22*c+77*t)
    (he : 1368+2*D=S*(S-1)) : False := by
  have hDmax : 2*D≤11*S := by omega
  have hSl : 38≤S := by
    by_cases hn : 38≤S
    · exact hn
    · have h : S≤37 := by omega
      have h1 := Nat.mul_le_mul h (show S-1≤36 by omega)
      omega
  have hSh : S≤43 := by
    by_cases hn : S≤43
    · exact hn
    · have h : 44≤S := by omega
      have h1 := Nat.mul_le_mul_left S (show 43≤S-1 by omega)
      have h2 := Nat.mul_le_mul_right 32 h
      omega
  have hs : S=38 ∨ S=39 ∨ S=40 ∨ S=41 ∨ S=42 ∨ S=43 := by omega
  have ht : t=0 ∨ t=1 ∨ t=2 ∨ t=3 := by omega
  have hc : c=0 ∨ c=1 ∨ c=2 ∨ c=3 ∨ c=4 ∨ c=5 := by omega
  rcases hs with h|h|h|h|h|h <;> rw [h] at he hS <;>
    rcases ht with h|h|h|h <;> subst t <;>
    rcases hc with h|h|h|h|h|h <;> subst c <;> omega
#print axioms no684
end FourGadgetsSharp3
