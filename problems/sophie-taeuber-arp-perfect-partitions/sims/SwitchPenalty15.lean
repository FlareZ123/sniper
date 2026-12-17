import Std

set_option warningAsError true

namespace SwitchPenalty15

def det (x y X Y : Int) : Int := x*Y-y*X

def mass (x y c p : Int) : Int := 2*x*y-c*c-p*p

def polar (x y c p X Y C P : Int) : Int := x*Y+y*X-c*C-p*P

-- The two interpolated rays bound a parallelogram of twice signed determinant.
theorem corner_shoelace (u v a b : Int) :
    det (u*a) 0 (u*a) (v*b) + det (u*a) (v*b) 0 (v*b) =
      2*(u*v)*(a*b) := by
  unfold det
  grind

theorem shape_difference (x y c p X Y C P : Int) :
    mass (x-X) (y-Y) (c-C) (p-P) =
      mass x y c p + mass X Y C P - 2*polar x y c p X Y C P := by
  unfold mass polar
  grind

theorem switched_gap_positive (a b : Int) (ha : 0 < a) (hb : 0 < b) : 0 < a*b :=
  Int.mul_pos ha hb

theorem cross_from_gap (cross gap total : Int) (h : cross=total-gap)
    (hge : total≤cross) (hg : 0≤gap) : gap=0 ∧ cross=total := by omega

theorem rounding_gate (K L M : Int) (_hK : 0<K) (_hL : 0<L) (hM : 0≤M)
    (h : K*L≤M*M) (gate : (K-L)*(K-L)<2*(K+L)-1) : K+L≤2*M := by
  by_cases hn : K+L≤2*M
  · exact hn
  have h1 : 0≤K+L-1-2*M := by omega
  have h2 : 0≤K+L-1+2*M := by omega
  have hp := Int.mul_nonneg h1 h2
  have hp2 : 0≤(K-L)*(K-L)-2*(K+L)+1+4*(K*L)-4*(M*M) := by
    calc
      0 ≤ (K+L-1-2*M)*(K+L-1+2*M) := hp
      _ = _ := by grind
  omega

theorem scale_rigidity (n m cross gap : Int)
    (h : cross=6*n*m-gap) (hge : 3*(n*n+m*m)≤cross) (hg : 0≤gap) :
    n=m ∧ gap=0 := by
  have hs : 0≤(n-m)*(n-m) := by
    by_cases h : 0≤n-m
    · exact Int.mul_nonneg h h
    · exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)
  simp [Int.mul_sub, Int.mul_comm] at hs
  simp [Int.mul_add, Int.mul_assoc] at hge h
  have hz : (n-m)*(n-m)=0 := by
    simp [Int.mul_sub, Int.mul_comm]
    omega
  have he : n-m=0 := by
    exact (Int.mul_eq_zero.mp hz).elim id id
  have hnm : n=m := by omega
  subst m
  omega

theorem even_nonzero (s : Int) (hs : s≠0) (h : ∃ k : Int, s=2*k) :
    2≤s ∨ s≤-2 := by obtain ⟨k,hk⟩:=h; omega

theorem canonical_count (X Y p c s L r : Int)
    (ha : 2*r-L=2*X*Y-p*p-c*c) (hl : L=p+c+2*s) :
    2*r=2*X*Y-p*(p-1)-c*(c-1)+2*s := by
  simp [Int.mul_sub, Int.mul_one] at *
  omega

#print axioms corner_shoelace
#print axioms shape_difference
#print axioms switched_gap_positive
#print axioms cross_from_gap
#print axioms rounding_gate
#print axioms scale_rigidity
#print axioms even_nonzero
#print axioms canonical_count
end SwitchPenalty15
