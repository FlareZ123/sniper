import Std

namespace C6Periodicity121

-- Two neutral Y centers with the same hubs have distance 2 to the
-- distinguished hub and 3 to the other two. Equal exits cost 4 or 6;
-- distinct exits cost at least 2+3+1.
theorem equal_hub_not_five (p : Nat) (_hp : p=2 ∨ p=3) : p+p ≠ 5 := by omega

theorem distinct_hub_not_five (p q r : Nat)
    (hp : 2 <= p) (hq : 2 <= q) (hlarge : 3 <= p ∨ 3 <= q)
    (hr : 1 <= r) : p+q+r ≠ 5 := by omega

theorem far_attachment_roots_adjacent (a b k : Nat)
    (ha : 2 <= a) (hb : 2 <= b) (hk : 1 <= k)
    (h : a+b+k=5) : k=1 := by omega

theorem universal_limb_positive (r e : Int)
    (hr : 2 <= r) (he : 2*r-1 <= e) : 1 <= 3*e-4*r := by omega

theorem positive_attachment_budget (D reduced p K : Int)
    (hD : D <= K) (hlo : -8 <= reduced) (heq : D=reduced+p) : p <= K+8 := by omega

theorem self_compatible_charge_positive (D b : Int)
    (hb : 2 <= b) (hD : 8*D >= -8+(b-1)) : 0 <= D := by omega

theorem root_four_ear_incompatible (a b : Nat)
    (ha : a=1 ∨ a=4) (hb : b=2 ∨ b=3) : a+b ≠ 5 := by omega

theorem generalized_block_discharge (b h k f K t m : Int)
    (hK : 0 <= K) (ht : 0 <= t)
    (hm : m <= 5*b+K+75+t) (hh : 820*h <= 2*m)
    (hb : b <= 41*h+6601*k+8*f+60+8*(K-1)) :
    b <= 2*(6601*k+8*f+127+t+9*K) := by omega

theorem generalized_block_order (n b k f K t : Int)
    (hn : n <= 12*b+2*K+228+3*t)
    (hb : b <= 2*(6601*k+8*f+127+t+9*K))
    (hk : k <= 6082357867539200146+2*t)
    (hf : f <= 741479686400000) :
    n <= 24*(6601*(6082357867539200146+2*t)+8*741479686400000+127+t+9*K)+2*K+228+3*t := by omega

def S : Nat := 2^15
def C (K t : Nat) : Nat :=
  24*(6601*(6082357867539200146+2*t)+8*741479686400000+127+t+9*K)+2*K+228+3*t

def B (K : Nat) : Nat → Nat
  | 0 => 1
  | d+1 => C (K+35*S) (K+14)+(K+8+5*S)*B (K+8) d

theorem cutoff_value : B 4 5 = 694752092185986494353006572856215620998975074 := by decide

theorem period_three_defect (n e : Int) :
    3*(e+4)-4*(n+3)+3=3*e-4*n+3 := by omega

theorem period_three_from_bounds (a b : Int) (hu : b <= a+4) (hl : a <= b-4) : b=a+4 := by omega

end C6Periodicity121
#print axioms C6Periodicity121.equal_hub_not_five
#print axioms C6Periodicity121.distinct_hub_not_five
#print axioms C6Periodicity121.far_attachment_roots_adjacent
#print axioms C6Periodicity121.universal_limb_positive
#print axioms C6Periodicity121.positive_attachment_budget
#print axioms C6Periodicity121.self_compatible_charge_positive
#print axioms C6Periodicity121.root_four_ear_incompatible
#print axioms C6Periodicity121.generalized_block_discharge
#print axioms C6Periodicity121.generalized_block_order
#print axioms C6Periodicity121.cutoff_value
#print axioms C6Periodicity121.period_three_defect
#print axioms C6Periodicity121.period_three_from_bounds
