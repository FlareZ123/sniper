import Std
namespace Variance76

def f (x : Int) : Int := if x=0 then 4 else if x=1 then 2 else if x=2 then 1 else 0
def P (x : Int) : Int := 5*x+2*f x
def weighted (d t : Int) := (d-t)*P t+t*P (d-t)

theorem P0 : P 0 = 8 := by decide
theorem P1 : P 1 = 9 := by decide
theorem P2 : P 2 = 12 := by decide
theorem Pge3 (x : Int) (h : 3<=x) : P x = 5*x := by
  unfold P f
  simp [show x ≠ 0 by omega, show x ≠ 1 by omega, show x ≠ 2 by omega]

theorem weighted_symm (d t : Int) : weighted d t = weighted d (d-t) := by
  unfold weighted
  have h : d-(d-t)=t := by omega
  rw [h]; omega

-- Multiplying the variance-refined correction by 18*d^2 yields this inequality.
theorem large_half (d t : Int) (hd : 6<=d) (ht : 0<=t) (hhalf : t<=d-t) :
    4*d*weighted d t - 36*t*(d-t) <= 10*d*d*d-9*d*d := by
  have hrest : 3<=d-t := by omega
  unfold weighted
  rw [Pge3 _ hrest]
  by_cases h0 : t=0
  · subst t
    rw [P0]
    have hp := Int.mul_nonneg (Int.mul_nonneg (show 0<=d by omega) (show 0<=d by omega)) (show 0<=10*d-41 by omega)
    grind
  by_cases h1 : t=1
  · subst t
    rw [P1]
    have h := show 0<=d-6 by omega
    have hs := Int.mul_nonneg h h
    have hc := Int.mul_nonneg hs h
    grind
  by_cases h2 : t=2
  · subst t
    rw [P2]
    have h := show 0<=d-6 by omega
    have hs := Int.mul_nonneg h h
    have hc := Int.mul_nonneg hs h
    grind
  have h3 : 3<=t := by omega
  rw [Pge3 _ h3]
  have hs := Int.mul_nonneg (show 0<=d-2*t by omega) (show 0<=d-2*t by omega)
  have hp := Int.mul_nonneg (show 0<=10*d-9 by omega) hs
  grind

theorem variance_large (d t : Int) (hd : 6<=d) (ht : 0<=t) (htd : t<=d) :
    4*d*weighted d t - 36*t*(d-t) <= 10*d*d*d-9*d*d := by
  by_cases h : t<=d-t
  · exact large_half d t hd ht h
  · have hh := large_half d (d-t) hd (by omega) (by omega)
    rw [← weighted_symm] at hh
    grind

-- The exact maximum for 1<=d<=5 is 184/75 after division by 18*d^2.
theorem variance_small (d t : Int) (hd : 0<=d) (hd5 : d<=5) (ht : 0<=t) (htd : t<=d) :
    75*(4*d*weighted d t-36*t*(d-t)) <= 184*18*d*d := by
  have hd' : d=0 ∨ d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 := by omega
  have ht' : t=0 ∨ t=1 ∨ t=2 ∨ t=3 ∨ t=4 ∨ t=5 := by omega
  rcases hd' with h|h|h|h|h|h <;> rcases ht' with h'|h'|h'|h'|h'|h' <;> subst d <;> subst t <;> first | decide | omega

theorem variance_small_sharp : 75*(4*5*weighted 5 2-36*2*(5-2)) = 184*18*5*5 := by decide

-- A clique subset with a internal edges and volume v<=m-3 is robust if 9a>=2v.
theorem clique_margin (m a v : Int) (ha : 0<a) (hvol : v<=m-3) (hmarg : 2*v<=9*a) :
    0<m-v+a ∧ 0<=5*min a (m-v+a)-2*(v-2*a) ∧ 3<=max (a-(m-v+a)) ((m-v+a)-a) := by omega

#print axioms variance_large
#print axioms variance_small
#print axioms variance_small_sharp
#print axioms clique_margin
end Variance76
