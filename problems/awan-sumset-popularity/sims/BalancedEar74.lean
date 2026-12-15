import Lean

namespace AwanBalancedEar74
open Lean.Grind Std
set_option linter.unusedSectionVars false

section Ordered
variable {R : Type} [CommRing R] [LE R] [LT R]
  [LawfulOrderLT R] [IsLinearOrder R] [OrderedRing R]

theorem posPow (a : R) (ha : 0 < a) (n : Nat) : 0 < a ^ n := by
  induction n with
  | zero => simp [Semiring.pow_zero]; exact OrderedRing.zero_lt_one
  | succ n ih => rw [Semiring.pow_succ]; exact OrderedRing.mul_pos ih ha

theorem positiveSuperadd (a b : R) (ha : 0 < a) (hb : 0 < b) (k : Nat) :
    a^(k+2) + b^(k+2) < (a+b)^(k+2) := by
  induction k with
  | zero =>
    have hp := OrderedRing.mul_pos ha hb
    simp only [Nat.zero_add, Semiring.pow_two]
    grind
  | succ k ih =>
    have hab : 0 < a+b := by grind
    have h := OrderedRing.mul_lt_mul_of_pos_right ih hab
    have h1 := OrderedRing.mul_pos (posPow a ha (k+2)) hb
    have h2 := OrderedRing.mul_pos (posPow b hb (k+2)) ha
    have h' : a^(k+2)*a + b^(k+2)*b < (a+b)^(k+2)*(a+b) := by
      grind
    change a^(k+2+1) + b^(k+2+1) < (a+b)^(k+2+1)
    simp only [Semiring.pow_succ a (k+2), Semiring.pow_succ b (k+2),
      Semiring.pow_succ (a+b) (k+2)]
    exact h' 

theorem negOdd (a : R) (k : Nat) : (-a)^(2*k+1) = -(a^(2*k+1)) := by
  induction k with
  | zero => simp [Semiring.pow_one]
  | succ k ih =>
    have h : 2*(k+1)+1 = (2*k+1)+2 := by omega
    rw [h, Semiring.pow_add (-a) (2*k+1) 2, Semiring.pow_add a (2*k+1) 2,
      ih, Semiring.pow_two (-a), Semiring.pow_two a]
    grind

theorem negOddLarge (a : R) (k : Nat) : (-a)^(2*k+3) = -(a^(2*k+3)) := by
  have h : 2*k+3 = 2*(k+1)+1 := by omega
  rw [h, negOdd]

theorem noPosPair (a b c : R) (k : Nat) (ha : 0 < a) (hb : 0 < b)
    (hs : a+b+c=0) (hp : a^(2*k+3)+b^(2*k+3)+c^(2*k+3)=0) : False := by
  have hc : c = -(a+b) := by grind
  have h := positiveSuperadd a b ha hb (2*k+1)
  have he : 2*k+1+2 = 2*k+3 := by omega
  rw [he] at h
  rw [hc, negOddLarge] at hp
  grind

theorem oddTriple (a b c : R) (k : Nat) (hs : a+b+c=0)
    (hp : a^(2*k+3)+b^(2*k+3)+c^(2*k+3)=0) : a=0 ∨ b=0 ∨ c=0 := by
  by_cases ha0 : a=0
  · exact Or.inl ha0
  by_cases hb0 : b=0
  · exact Or.inr (Or.inl hb0)
  by_cases hc0 : c=0
  · exact Or.inr (Or.inr hc0)
  exfalso
  have nsum : -a + -b + -c = 0 := by grind
  have npow : (-a)^(2*k+3)+(-b)^(2*k+3)+(-c)^(2*k+3)=0 := by
    simp only [negOddLarge]
    grind
  by_cases ha : 0<a
  · by_cases hb : 0<b
    · exact noPosPair a b c k ha hb hs hp
    · by_cases hc : 0<c
      · exact noPosPair a c b k ha hc (by grind) (by grind)
      · exact noPosPair (-b) (-c) (-a) k (by grind) (by grind) (by grind) (by grind)
  · by_cases hb : 0<b
    · by_cases hc : 0<c
      · exact noPosPair b c a k hb hc (by grind) (by grind)
      · exact noPosPair (-a) (-c) (-b) k (by grind) (by grind) (by grind) (by grind)
    · exact noPosPair (-a) (-b) (-c) k (by grind) (by grind) nsum npow

theorem oddFermatZero (p q : R) (k : Nat)
    (h : -(p^(2*k+3)) + q^(2*k+3) + (p-q)^(2*k+3)=0) : p=0 ∨ q=0 ∨ p=q := by
  have hh : (-p)^(2*k+3) + q^(2*k+3) + (p-q)^(2*k+3)=0 := by
    rw [negOddLarge]
    exact h
  have h0 := oddTriple (-p) q (p-q) k (by grind) hh
  grind

theorem oddPowStrictPos (a b : R) (k : Nat) (ha : 0<a) (hab : a<b) :
    a^(2*k+3) < b^(2*k+3) := by
  have hd : 0 < b-a := by grind
  have hp := positiveSuperadd a (b-a) ha hd (2*k+1)
  have he : 2*k+1+2 = 2*k+3 := by omega
  rw [he] at hp
  have hsum : a+(b-a)=b := by grind
  rw [hsum] at hp
  have hpos := posPow (b-a) hd (2*k+3)
  grind

theorem oddPowStrict (a b : R) (k : Nat) (hab : a<b) :
    a^(2*k+3) < b^(2*k+3) := by
  by_cases ha : 0<a
  · exact oddPowStrictPos a b k ha hab
  by_cases hb : b<0
  · have h := oddPowStrictPos (-b) (-a) k (by grind) (by grind)
    simp only [negOddLarge] at h
    grind
  have ha0 : a≤0 := by grind
  have hb0 : 0≤b := by grind
  by_cases haz : a=0
  · have hbp : 0<b := by grind
    have h := posPow b hbp (2*k+3)
    rw [haz, show 2*k+3=2*k+2+1 by omega, Semiring.pow_succ (0:R) (2*k+2)]
    rw [show 2*k+3=2*k+2+1 by omega] at h
    grind
  · have hap : 0 < -a := by grind
    have h := posPow (-a) hap (2*k+3)
    rw [negOddLarge] at h
    by_cases hbz : b=0
    · rw [hbz, show 2*k+3=2*k+2+1 by omega, Semiring.pow_succ (0:R) (2*k+2)]
      rw [show 2*k+3=2*k+2+1 by omega] at h
      grind
    · have hbp : 0<b := by grind
      have hp := posPow b hbp (2*k+3)
      grind

theorem oddSumSign (a b : R) (k : Nat) (h : 0 < a+b) :
    0 < a^(2*k+3) + b^(2*k+3) := by
  have h' := oddPowStrict (-b) a k (by grind)
  rw [negOddLarge] at h'
  grind

theorem oddRootSingle (p q : R) (k : Nat)
    (h : q^(2*k+3)+(p-q)^(2*k+3)=0) : p=0 := by
  by_cases hp : p>0
  · have hh := oddSumSign q (p-q) k (by grind)
    grind
  by_cases hn : p<0
  · have hh := oddSumSign (-q) (-(p-q)) k (by grind)
    simp only [negOddLarge] at hh
    grind
  · grind

theorem oddRootNone (p q : R) (k : Nat)
    (h : p^(2*k+3)+q^(2*k+3)+(p-q)^(2*k+3)=0) : p=0 := by
  by_cases hp : p>0
  · have hh := oddSumSign q (p-q) k (by grind)
    have hpw := posPow p hp (2*k+3)
    grind
  by_cases hn : p<0
  · have hh := oddSumSign (-q) (-(p-q)) k (by grind)
    simp only [negOddLarge] at hh
    have hpw := posPow (-p) (by grind) (2*k+3)
    rw [negOddLarge] at hpw
    grind
  · grind

theorem negEven (x : R) (k : Nat) : (-x)^(2*k+2) = x^(2*k+2) := by
  induction k with
  | zero => simp [Semiring.pow_two]; grind
  | succ k ih =>
    have he : 2*(k+1)+2=(2*k+2)+2 := by omega
    rw [he, Semiring.pow_add (-x) (2*k+2) 2, Semiring.pow_add x (2*k+2) 2,
      ih, Semiring.pow_two (-x), Semiring.pow_two x]
    grind

theorem evenPowPos (x : R) (k : Nat) (hx : x≠0) : 0 < x^(2*k+2) := by
  by_cases hp : 0<x
  · exact posPow x hp (2*k+2)
  · have hn : 0 < -x := by grind
    have h := posPow (-x) hn (2*k+2)
    rwa [negEven] at h

theorem evenPowNonneg (x : R) (k : Nat) : 0 ≤ x^(2*k+2) := by
  by_cases hx : x=0
  · rw [hx, show 2*k+2=2*k+1+1 by omega, Semiring.pow_succ (0:R) (2*k+1)]
    grind
  · have h := evenPowPos x k hx
    grind

theorem negativePencil (p q a b rest : R) (k : Nat) (ha : a<0) (hb : b<0)
    (hr : rest≤0) (h : p≠0 ∨ q≠0) :
    a*p^(2*k+2) + b*q^(2*k+2) + rest < 0 := by
  have hp := evenPowNonneg p k
  have hq := evenPowNonneg q k
  have ha' : 0 < -a := by grind
  have hb' : 0 < -b := by grind
  have hap : 0 ≤ (-a)*p^(2*k+2) := OrderedRing.mul_nonneg (by grind) hp
  have hbq : 0 ≤ (-b)*q^(2*k+2) := OrderedRing.mul_nonneg (by grind) hq
  cases h with
  | inl hp0 =>
    have hp1 := evenPowPos p k hp0
    have hh := OrderedRing.mul_pos ha' hp1
    grind
  | inr hq0 =>
    have hq1 := evenPowPos q k hq0
    have hh := OrderedRing.mul_pos hb' hq1
    grind

end Ordered

#print axioms posPow
#print axioms positiveSuperadd
#print axioms negOdd
#print axioms negOddLarge
#print axioms noPosPair
#print axioms oddTriple
#print axioms oddFermatZero
#print axioms oddPowStrictPos
#print axioms oddPowStrict
#print axioms oddSumSign
#print axioms oddRootSingle
#print axioms oddRootNone
#print axioms negEven
#print axioms evenPowNonneg
#print axioms evenPowPos
#print axioms negativePencil
end AwanBalancedEar74
