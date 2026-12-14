import Lean
import Std

set_option maxHeartbeats 0
set_option maxRecDepth 10000
namespace HexDirectional63

structure Shape where
  x : Int
  y : Int
  c : Int
  e : Int
  deriving DecidableEq

def area (s : Shape) : Int := 2*s.x*s.y-s.c*s.c-s.e*s.e
def bil (s w : Shape) : Int := s.x*w.y+s.y*w.x-s.c*w.c-s.e*w.e
def add (s w : Shape) : Shape := ⟨s.x+w.x,s.y+w.y,s.c+w.c,s.e+w.e⟩
def sub (s w : Shape) : Shape := ⟨s.x-w.x,s.y-w.y,s.c-w.c,s.e-w.e⟩
def smul (t : Int) (s : Shape) : Shape := ⟨t*s.x,t*s.y,t*s.c,t*s.e⟩
def zero : Shape := ⟨0,0,0,0⟩

theorem mass_expansion (s w : Shape) :
    area (add s w) = area s + 2*bil s w + area w := by
  cases s; cases w; simp [area, bil, add]; grind

theorem mass_difference (s w : Shape) :
    area s - area w = bil (add s w) (sub s w) := by
  cases s; cases w; simp [area, bil, add, sub]; grind

theorem second_mass_difference (a b c : Shape) :
    area a + area c - 2*area b =
      2*bil b (add (sub a b) (sub c b)) + area (sub a b) + area (sub c b) := by
  cases a; cases b; cases c; simp [area, bil, add, sub]; grind

def tcoord (s : Shape) : Int := s.x+s.y
def zcoord (s : Shape) : Int := s.x-s.y
def spacelikeSq (s : Shape) : Int := (zcoord s)^2+2*s.c^2+2*s.e^2

theorem lorentz_norm (s : Shape) :
    2*area s=tcoord s*tcoord s-spacelikeSq s := by
  cases s; simp [area, tcoord, zcoord, spacelikeSq]; grind

theorem weighted_lagrange (a b c d e f : Int) :
    (a*a+2*b*b+2*c*c)*(d*d+2*e*e+2*f*f)-(a*d+2*b*e+2*c*f)^2 =
      2*(a*e-b*d)^2+2*(a*f-c*d)^2+4*(b*f-c*e)^2 := by grind

-- Exact identity useful for coercivity even when the area difference is not zero.
theorem tangent_certificate (s w : Shape) :
    2*area s*spacelikeSq w + 2*tcoord s*tcoord s*area w +
      2*(zcoord s*w.c-s.c*zcoord w)^2 +
      2*(zcoord s*w.e-s.e*zcoord w)^2 +
      4*(s.c*w.e-s.e*w.c)^2 =
    4*bil s w*tcoord s*tcoord w - 4*bil s w*bil s w := by
  cases s; cases w; simp [area, bil, tcoord, zcoord, spacelikeSq]; grind


theorem mul_self_nonneg (m : Int) : 0 ≤ m*m := by
  have h := Int.sq_nonneg m
  grind

theorem null_orthogonal_trivial (s w : Shape)
    (hs : 0 < area s) (hw : area w = 0) (hb : bil s w = 0) : w = zero := by
  have hcert := tangent_certificate s w
  rw [hw, hb] at hcert
  simp only [Int.mul_zero, Int.zero_mul, Int.add_zero, Int.sub_zero] at hcert
  have hzn := Int.sq_nonneg (zcoord w)
  have hcn := Int.sq_nonneg w.c
  have hen := Int.sq_nonneg w.e
  have hs0 : 0 ≤ spacelikeSq w := by unfold spacelikeSq; omega
  have h1 := Int.sq_nonneg (zcoord s*w.c-s.c*zcoord w)
  have h2 := Int.sq_nonneg (zcoord s*w.e-s.e*zcoord w)
  have h3 := Int.sq_nonneg (s.c*w.e-s.e*w.c)
  have hs1 : 0 ≤ 2*area s*spacelikeSq w := Int.mul_nonneg (by omega) hs0
  have hprod : 2*area s*spacelikeSq w=0 := by omega
  have hh : spacelikeSq w = 0 := (Int.mul_eq_zero.mp hprod).resolve_left (by omega)
  unfold spacelikeSq at hh
  have hz0 : (zcoord w)^2=0 := by omega
  have hc0 : w.c^2=0 := by omega
  have he0 : w.e^2=0 := by omega
  have ht0 : tcoord w*tcoord w=0 := by have h := lorentz_norm w; unfold spacelikeSq at h; omega
  have hzz : zcoord w=0 := by
    have h : zcoord w*zcoord w=0 := by simpa [Int.pow_succ] using hz0
    exact (Int.mul_eq_zero.mp h).elim id id
  have htt : tcoord w=0 := (Int.mul_eq_zero.mp ht0).elim id id
  have hcc : w.c=0 := by
    have h : w.c*w.c=0 := by simpa [Int.pow_succ] using hc0
    exact (Int.mul_eq_zero.mp h).elim id id
  have hee : w.e=0 := by
    have h : w.e*w.e=0 := by simpa [Int.pow_succ] using he0
    exact (Int.mul_eq_zero.mp h).elim id id
  cases w
  simp [zero, tcoord, zcoord] at *
  omega

theorem progression_area (s w : Shape) (m : Int) :
    area (add s (smul m w))=area s+2*m*bil s w+m*m*area w := by
  cases s; cases w; simp [area, bil, add, smul]; grind

theorem progression_second (s w : Shape) (m : Int) :
    area (add s (smul (2*m) w))-2*area (add s (smul m w))+area s =
      2*m*m*area w := by
  rw [progression_area, progression_area]; grind

-- Three widely separated samples of an integer arithmetic progression
-- in the area window already force the shape increment to be zero.
theorem no_long_progression (s w : Shape) (A D m : Int)
    (hA : 0 < A) (hD : 0 ≤ D) (hm : D < m)
    (h0 : A ≤ area s ∧ area s ≤ A+D)
    (h1 : A ≤ area (add s (smul m w)) ∧ area (add s (smul m w)) ≤ A+D)
    (h2 : A ≤ area (add s (smul (2*m) w)) ∧ area (add s (smul (2*m) w)) ≤ A+D) :
    w = zero := by
  have hmpos : 0 < m := by omega
  have hm2 : m ≤ m*m := by
    have h := Int.mul_nonneg (show 0 ≤ m by omega) (show 0 ≤ m-1 by omega)
    grind
  have he := progression_second s w m
  have hlow : -(2*D) ≤ 2*m*m*area w := by omega
  have hhigh : 2*m*m*area w ≤ 2*D := by omega
  have hq : area w=0 := by
    apply Classical.byContradiction
    intro hn
    have hpos : 0 ≤ 2*m*m := by
      exact Int.mul_nonneg (by omega) (by omega)
    by_cases h : 0 < area w
    · have h' := Int.mul_le_mul_of_nonneg_left (show 1 ≤ area w by omega) hpos
      grind
    · have h' := Int.mul_le_mul_of_nonneg_left (show area w ≤ -1 by omega) hpos
      grind
  have hp := progression_area s w m
  rw [hq] at hp
  have hb : bil s w = 0 := by
    apply Classical.byContradiction
    intro hn
    have hpos : 0 ≤ 2*m := by omega
    by_cases h : 0 < bil s w
    · have h' := Int.mul_le_mul_of_nonneg_left (show 1 ≤ bil s w by omega) hpos
      grind
    · have h' := Int.mul_le_mul_of_nonneg_left (show bil s w ≤ -1 by omega) hpos
      grind
  exact null_orthogonal_trivial s w (by omega) hq hb

#print axioms mass_expansion
#print axioms mass_difference
#print axioms second_mass_difference
#print axioms lorentz_norm
#print axioms weighted_lagrange
#print axioms tangent_certificate
#print axioms null_orthogonal_trivial
#print axioms progression_area
#print axioms progression_second
#print axioms no_long_progression
end HexDirectional63
