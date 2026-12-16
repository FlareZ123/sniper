import Std

/- Arithmetic cores only. Set partition and switching argument is analytic. -/
namespace SelectorSwitch22

theorem regionCounts (t m p q s l a j : Nat)
    (ha : a ≤ p) (hb : a ≤ q) (hc : p+q ≤ t+a)
    (hd : j ≤ s) (he : j ≤ l) (hf : s+l ≤ m+j) :
    a + (p-a) + (q-a) + (t+a-p-q) = t ∧
    j + (s-j) + (l-j) + (m+j-s-l) = m := by omega

theorem specialCompatible (t m p q s l a e j : Nat)
    (ha : a ≤ p) (hb : a ≤ q) (hc : q-a ≤ t-p)
    (hp : p ≤ t) (he : e ≤ 1) (hj : j ≤ s-1) (hs : 1 ≤ s)
    (hsl : s ≤ l) (hroom : s+l ≤ m) :
    a ≤ min p q ∧ p+q-a ≤ t ∧ e+j ≤ min s l ∧ s+l-(e+j) ≤ m := by
  omega

theorem allInCompatible (t m p q s l : Nat)
    (hq : q ≤ p) (hp : p ≤ t) (hs : s ≤ l) (hl : l ≤ m) :
    q ≤ min p q ∧ p+q-q ≤ t ∧ s ≤ min s l ∧ s+l-s ≤ m := by omega

theorem allOutCompatible (t m p q s l : Nat)
    (hp : p ≤ t) (hq : q ≤ t) (hcover : t ≤ p+q) (hroom : s+l ≤ m) :
    p+q-t ≤ min p q ∧ p+q-(p+q-t) ≤ t ∧ s+l ≤ m := by omega

theorem complementExtrema (m u v : Nat) (hu : 1 ≤ u) (huv : u ≤ v)
    (hv : v < m) (hlarge : m < u+v) :
    1 ≤ m-v ∧ m-v ≤ m-u ∧ m-u < m ∧ (m-v)+(m-u) < m := by omega

theorem occupancySwitch (b p s f : Nat) (hb : 2 ≤ b) (hp : 1 ≤ p)
    (hs : 1 ≤ s) (hf : f = s) :
    b*(p-1)+(b-1)+1 = b*p ∧
    (b*p+f) = (b*p+1)+(s-1) := by
  have h : p = p-1+1 := by omega
  have hh : b*p = b*(p-1)+b := by
    calc
      b*p = b*(p-1+1) := congrArg (fun x => b*x) h
      _ = b*(p-1)+b := by rw [Nat.mul_add, Nat.mul_one]
  omega

#print axioms regionCounts
#print axioms specialCompatible
#print axioms allInCompatible
#print axioms allOutCompatible
#print axioms complementExtrema
#print axioms occupancySwitch
end SelectorSwitch22
