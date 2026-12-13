import Lean

namespace Primary50

def den (s x q : Int) : Int := x*(x+2*s+6)+q*(2*s-q-2)
def num (s x : Int) : Int := (s+1)*x*(x+2)

theorem sq_nonneg (x : Int) : 0 ≤ x*x := by
  by_cases h : 0 ≤ x
  · exact Int.mul_nonneg h h
  · have hn : 0 ≤ -x := by omega
    have he : -x * -x = x*x := by grind only
    rw [← he]
    exact Int.mul_nonneg hn hn

theorem denominator (s x q : Int) (_hs : 13 ≤ s) (hx : 4 ≤ x)
    (hq : 0 ≤ q) (hq' : q ≤ 2*s) : 0 < den s x q := by
  have h1 := Int.mul_nonneg (by omega : 0 ≤ x-4) (by omega : 0 ≤ x+2*s+6)
  have h2 := Int.mul_nonneg (by omega : 0 ≤ q+2) (by omega : 0 ≤ 2*s-q)
  have eq : den s x q = (x-4)*(x+2*s+6)+(q+2)*(2*s-q)+4*x+4*s+24 := by
    unfold den
    grind only
  omega

theorem gap14_identity (s x q : Int) :
    let u := s-14
    let v := x-(s-2)*(s-3)
    num s x - (s-2)*den s x q =
      (((u+35)*u+411)*u+1649)*u+348 +
      ((4*u+82)*u+414+3*v)*v + (s-2)*((q-s+1)*(q-s+1)) := by
  unfold den num
  grind only

theorem gap14 (s x q : Int) (hs : 14 ≤ s) (hx : (s-2)*(s-3) ≤ x) :
    (s-2)*den s x q < num s x := by
  let u := s-14
  let v := x-(s-2)*(s-3)
  have hu : 0 ≤ u := by unfold u; omega
  have hv : 0 ≤ v := by unfold v; omega
  have g₁ := Int.mul_nonneg (by omega : 0 ≤ u+35) hu
  have g₂ := Int.mul_nonneg (by omega : 0 ≤ (u+35)*u+411) hu
  have g₃ := Int.mul_nonneg (by omega : 0 ≤ ((u+35)*u+411)*u+1649) hu
  have g₄ := Int.mul_nonneg (by omega : 0 ≤ 4*u+82) hu
  have g₅ := Int.mul_nonneg (by omega : 0 ≤ (4*u+82)*u+414+3*v) hv
  have g₆ := Int.mul_nonneg (by omega : 0 ≤ s-2) (sq_nonneg (q-s+1))
  have g := gap14_identity s x q
  dsimp only at g
  unfold u at g₃
  unfold u v at g₅
  omega

theorem gap13 (x : Int) (hx : 110 ≤ x) (even : x % 2 = 0) :
    11*den 13 x (x%28) < num 13 x := by
  let v := x-110
  have hv : 0 ≤ v := by unfold v; omega
  have eq : num 13 x - 11*den 13 x (x%28) = -924+336*v+3*v*v+11*((x%28-12)*(x%28-12)) := by
    unfold den num v
    grind only
  by_cases h : v ≥ 4
  · have g1 := Int.mul_nonneg (by omega : 0 ≤ 3*v) hv
    have g2 := Int.mul_nonneg (by decide : (0:Int) ≤ 11) (sq_nonneg (x%28-12))
    omega
  · have hsmall : x = 110 ∨ x = 112 := by unfold v at h; omega
    rcases hsmall with hsmall|hsmall <;> rw [hsmall] <;> decide

theorem gap (s x : Int) (hs : 13 ≤ s) (hx : (s-2)*(s-3) ≤ x)
    (even : x%2=0) : (s-2)*den s x (x%(2*s+2)) < num s x := by
  by_cases h : s=13
  · subst s
    exact gap13 x (by omega) even
  · exact gap14 s x _ (by omega) hx

theorem scalar_gain (s b a : Int) (hs : 13 ≤ s) (hb : (s-2)*(s-3) ≤ 2*b)
    (ratio : num s (2*b) ≤ a*den s (2*b) ((2*b)%(2*s+2))) : s-1 ≤ a := by
  have ev : (2*b)%2=0 := by omega
  have h0 := Int.mul_nonneg (by omega : 0 ≤ s-3) (by omega : 0 ≤ s-4)
  have e : (s-2)*(s-3) = (s-3)*(s-4)+2*(s-3) := by grind only
  have hq := Int.emod_nonneg (2*b) (by omega : 2*s+2 ≠ 0)
  have hq2 := Int.emod_lt_of_pos (2*b) (by omega : 0 < 2*s+2)
  have hqeven : ((2*b)%(2*s+2))%2=0 := by
    have E := Int.emod_add_mul_ediv (2*b) (2*s+2)
    have I : (2*s+2)*((2*b)/(2*s+2)) = 2*((s+1)*((2*b)/(2*s+2))) := by grind only
    omega
  have hp := denominator s (2*b) ((2*b)%(2*s+2)) hs (by omega) hq (by omega)
  have hg := gap s (2*b) hs hb ev
  by_cases hn : s-1 ≤ a
  · exact hn
  · have hm := Int.mul_le_mul_of_nonneg_right (by omega : a ≤ s-2) (by omega : 0 ≤ den s (2*b) ((2*b)%(2*s+2)))
    omega

#print axioms denominator
#print axioms gap14_identity
#print axioms gap14
#print axioms gap13
#print axioms gap
#print axioms scalar_gain
end Primary50
