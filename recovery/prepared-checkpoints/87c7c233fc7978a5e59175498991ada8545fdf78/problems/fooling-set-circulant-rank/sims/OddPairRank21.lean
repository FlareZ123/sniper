import Std

namespace OddPairRank21

-- Denominator-cleared two-root identity in the even-row case.
theorem two_roots (u v s : Int) (hs : s ≠ 0)
    (h0 : u*v=0) (h1 : (u+s)*(v+s)=0) :
    (u=0 ∧ v= -s) ∨ (u= -s ∧ v=0) := by
  rcases Int.mul_eq_zero.mp h0 with hu | hv
  · subst u
    have h : s*(v+s)=0 := by simpa using h1
    rcases Int.mul_eq_zero.mp h with hs0 | hv0
    · contradiction
    · exact Or.inl ⟨rfl,by omega⟩
  · subst v
    have h : (u+s)*s=0 := by simpa using h1
    rcases Int.mul_eq_zero.mp h with hu0 | hs0
    · exact Or.inr ⟨by omega,rfl⟩
    · contradiction

-- For a non-even common row, one product identity at every y fixes
-- both added constants, without requiring the symmetrization hypothesis.
theorem non_even_pair {Y : Type} (neg : Y → Y) (y0 : Y)
    (hn : ∀ y, neg (neg y)=y) (h0 : neg y0=y0)
    (T : Y → Int) (a b : Int) (ho : ∃ y, T y ≠ T (neg y))
    (prod : ∀ y, (T y+a)*(T (neg y)+b)=0) :
    a=b ∧ T y0+a=0 := by
  obtain ⟨y,hy⟩ := ho
  have p := prod y
  have q := prod (neg y)
  rw [hn y] at q
  have hh : (b-a)*(T y-T (neg y))=0 := by grind
  have ha : a=b := by
    rcases Int.mul_eq_zero.mp hh with h | h <;> omega
  subst b
  have hh := prod y0
  rw [h0] at hh
  rcases Int.mul_eq_zero.mp hh with h | h <;> exact ⟨rfl,h⟩

-- Primitive mixed conductor cost plus the independently required other
-- primitive sector excludes all mixed top sectors when P>=Q.
-- Here A=phi(P), B=phi(e), C=phi(Q), scaled rational bounds encoded
-- without division: 3*A>=2*P, B>=2, 3*C>=2*Q.
theorem top_plus_other (P Q A B C : Nat)
    (hPQ : Q ≤ P) (hA : 2*P ≤ 3*A) (hB : 2 ≤ B)
    (hC : 2*Q ≤ 3*C) : P+Q ≤ A*B+C := by
  have hAB : A*2 ≤ A*B := Nat.mul_le_mul_left A hB
  omega

-- Full mixed primitive pair when Q>=5; same scaled totient bounds.
theorem full_top_large (P Q A B : Nat)
    (hPQ : Q ≤ P) (hQ : 5 ≤ Q) (hA : 2*P ≤ 3*A)
    (hB : 2*Q ≤ 3*B) : P+Q ≤ A*B := by
  have hB4 : 4 ≤ B := by omega
  have hAB : A*4 ≤ A*B := Nat.mul_le_mul_left A hB4
  omega

theorem full_top_three (P A : Nat) (hP : 5 ≤ P) (hA : 4*P ≤ 5*A) :
    P+2 ≤ A*2 := by omega

-- After subgroup restriction has forced c-d extra x-only modes,
-- an odd-prime-power maximal nontrivial x conductor d (d>=p>=3)
-- cannot fit d-2 remaining extra dimensions.
theorem odd_max_budget (d w z : Nat) (hd : 3 ≤ d)
    (hw : 2*d ≤ 3*w) (hz : 2 ≤ z) : d-2 < (w-1)*z := by
  have h := Nat.mul_le_mul_left (w-1) hz
  omega

-- Both the even- and non-even-row subgroup trivial Fourier coefficients
-- have strict negative numerator for distinct odd prime powers.
-- Non-even: 1/p - h*(Q-1)/(2*Q). Even sym: 1/p + h*(2/Q-1).
theorem non_even_mean (p Q h : Nat) (hp : 3 ≤ p) (hQ : 3 ≤ Q)
    (hd : p ≠ Q) (hh : 1 ≤ h) :
    2*(Q:Int)-(p:Int)*(h:Int)*((Q:Int)-1) < 0 := by
  have hh' : (1:Int) ≤ h := by omega
  have hph : (p:Int) ≤ (p:Int)*(h:Int) := by
    simpa using Int.mul_le_mul_of_nonneg_left hh' (show 0 ≤ (p:Int) by omega)
  have hq1 : 0 ≤ (Q:Int)-1 := by omega
  have hprod := Int.mul_le_mul_of_nonneg_right hph hq1
  by_cases hp3 : p=3
  · subst p
    have hq4 : (4:Int) ≤ Q := by omega
    have hstrict : 2*(Q:Int)<3*((Q:Int)-1) := by omega
    omega
  · have hp4 : (4:Int) ≤ p := by omega
    have hstrict : 2*(Q:Int)<4*((Q:Int)-1) := by omega
    have hh2 := Int.mul_le_mul_of_nonneg_right hp4 hq1
    omega

theorem even_mean (p Q h : Nat) (hp : 3 ≤ p) (hQ : 3 ≤ Q)
    (hd : p ≠ Q) (hh : 1 ≤ h) :
    (Q:Int)-(p:Int)*(h:Int)*((Q:Int)-2) < 0 := by
  have hh' : (1:Int) ≤ h := by omega
  have hph : (p:Int) ≤ (p:Int)*(h:Int) := by
    simpa using Int.mul_le_mul_of_nonneg_left hh' (show 0 ≤ (p:Int) by omega)
  have hq1 : 0 ≤ (Q:Int)-2 := by omega
  have hprod := Int.mul_le_mul_of_nonneg_right hph hq1
  by_cases hp3 : p=3
  · subst p
    have hq4 : (4:Int) ≤ Q := by omega
    have hstrict : (Q:Int)<3*((Q:Int)-2) := by omega
    omega
  · have hp4 : (4:Int) ≤ p := by omega
    have hstrict : (Q:Int)<4*((Q:Int)-2) := by omega
    have hh2 := Int.mul_le_mul_of_nonneg_right hp4 hq1
    omega

#print axioms two_roots
#print axioms non_even_pair
#print axioms top_plus_other
#print axioms full_top_large
#print axioms full_top_three
#print axioms odd_max_budget
#print axioms non_even_mean
#print axioms even_mean

end OddPairRank21
