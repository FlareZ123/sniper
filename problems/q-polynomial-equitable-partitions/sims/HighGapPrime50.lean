import Std

/-! Finite arithmetic used by the high-gap primary reductions.
The coatom scalar-shell factorization, Fourier digit bounds, and
mixed-complement arguments are analytic, not represented here. -/
namespace HighGapPrime50

theorem pair16 (a b : Nat) (ha : 3 <= a) (hb : 3 <= b)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (hab : a ≠ b)
    (h : a*b <= 16) : (a=3 ∧ b=5) ∨ (a=5 ∧ b=3) := by
  have h1 := Nat.mul_le_mul_right b ha
  have h2 := Nat.mul_le_mul_left a hb
  have ha5 : a <= 5 := by omega
  have hb5 : b <= 5 := by omega
  omega

theorem pair32 (a b : Nat) (ha : 3 <= a) (hb : 3 <= b)
    (oa : a % 2 = 1) (ob : b % 2 = 1) (hab : a ≠ b)
    (primeA : a % 3 ≠ 0 ∨ a=3) (primeB : b % 3 ≠ 0 ∨ b=3)
    (h : a*b <= 32) :
    (a=3 ∧ (b=5 ∨ b=7)) ∨ (b=3 ∧ (a=5 ∨ a=7)) := by
  have h1 := Nat.mul_le_mul_right b ha
  have h2 := Nat.mul_le_mul_left a hb
  have ha10 : a <= 10 := by omega
  have hb10 : b <= 10 := by omega
  have lower : a=3 ∨ b=3 := by
    by_cases h3a : a=3
    · exact Or.inl h3a
    by_cases h3b : b=3
    · exact Or.inr h3b
    have a5 : 5 <= a := by omega
    have b5 : 5 <= b := by omega
    by_cases hlt : a < b
    · have b7 : 7 <= b := by omega
      have hh := Nat.mul_le_mul a5 b7
      omega
    · have a7 : 7 <= a := by omega
      have hh := Nat.mul_le_mul a7 b5
      omega
  rcases lower with h3 | h3
  · subst a
    exact Or.inl (by omega)
  · subst b
    exact Or.inr (by omega)

theorem threeZTwoSingletons (p q r : Nat)
    (hp : 3 <= p) (hq : 3 <= q) (hr : 3 <= r)
    (op : p%2=1) (oq : q%2=1) (orr : r%2=1)
    (pp : p%3≠0 ∨ p=3) (pq : q%3≠0 ∨ q=3) (pr : r%3≠0 ∨ r=3)
    (hpq : p ≠ q) (hpr : p ≠ r) (hqr : q ≠ r)
    (h1 : p*r <= 32) (h2 : q*r <= 32) :
    r=3 ∧ ((p=5 ∧ q=7) ∨ (p=7 ∧ q=5)) := by
  have x := pair32 p r hp hr op orr hpr pp pr h1
  have y := pair32 q r hq hr oq orr hqr pq pr h2
  omega

theorem threeMergerTailContradiction (m k : Nat)
    (hk : k ≥ 1) (hdiv : m = 147*k) (hbound : m <= 32) : False := by omega

theorem twoDisjointPairs16 (a b c d : Nat)
    (ha : 3<=a) (hb : 3<=b) (hc : 3<=c) (hd : 3<=d)
    (oa : a%2=1) (ob : b%2=1) (oc : c%2=1) (od : d%2=1)
    (hab : a≠b) (hcd : c≠d) (hac : a≠c) (had : a≠d)
    (h1 : a*b<=16) (h2 : c*d<=16) : False := by
  have x := pair16 a b ha hb oa ob hab h1
  have y := pair16 c d hc hd oc od hcd h2
  omega

#print axioms pair16
#print axioms pair32
#print axioms threeZTwoSingletons
#print axioms threeMergerTailContradiction
#print axioms twoDisjointPairs16
end HighGapPrime50
