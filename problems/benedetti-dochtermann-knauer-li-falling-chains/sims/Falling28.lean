import Std
namespace Falling28

theorem local_degree_equiv (I J X Y prevL prevU B inPos inNeg naturalDegree : Int)
    (hdiff : prevL - prevU = inPos - inNeg)
    (hdeg : naturalDegree = B - inPos + inNeg) :
    (I - prevL ≤ J - prevU ∧ X + prevU ≤ Y + prevL) ↔
      naturalDegree ≤ B - max (I-J) (X-Y) := by omega

theorem full_cap (s t A B smallerBefore : Int)
    (hs : s - 1 = smallerBefore + A)
    (ht : t - 1 = smallerBefore + B) :
    B - max (t-s) 0 = min A B := by omega

theorem block_cap (p q b A B d : Int)
    (hp : b-1 ≤ p) (hq : b-1 ≤ q)
    (hA : p ≤ A) (hB : q ≤ B) (hd : d ≤ b-1) :
    d ≤ min A B := by omega

theorem combine_cap (a b A B d : Int)
    (ha : a ≤ A) (hb : b ≤ B) (hd : d ≤ min a b) : d ≤ min A B := by omega

#print axioms local_degree_equiv
#print axioms full_cap
#print axioms block_cap
#print axioms combine_cap
end Falling28
