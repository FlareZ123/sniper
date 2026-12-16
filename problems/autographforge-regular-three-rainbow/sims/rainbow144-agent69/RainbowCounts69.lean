import Std
set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace RainbowCounts69

def cat (a c b : Nat) : Prop :=
  (c = 0 ∧ 3 ≤ a ∧ (a = 3 → 7 ≤ b)) ∨
  (c = 1 ∧ 2 ≤ a) ∨ 2 ≤ c

theorem counts_impossible
    (a0 a1 a2 b0 b1 b2 c0 c1 c2 d0 d1 d2 : Nat)
    (hc : c0+c1+c2 ≤ 4) (hd : d0+d1+d2 ≤ 4)
    (hh : 10 ≤ a0+a1+a2+b0+b1+b2)
    (hw : a0+a1+a2+b0+b1+b2+c0+c1+c2+d0+d1+d2 ≤ 16)
    (ha0 : cat a0 c0 (b0+b1+b2))
    (ha1 : cat a1 c1 (b0+b1+b2))
    (ha2 : cat a2 c2 (b0+b1+b2))
    (hb0 : cat b0 d0 (a0+a1+a2))
    (hb1 : cat b1 d1 (a0+a1+a2))
    (hb2 : cat b2 d2 (a0+a1+a2)) : False := by
  unfold cat at *
  omega
#print axioms counts_impossible
end RainbowCounts69
