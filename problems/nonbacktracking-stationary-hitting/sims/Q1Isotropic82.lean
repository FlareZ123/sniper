import Std
set_option autoImplicit false
namespace Q1Isotropic82

def U (s r : Rat) : Rat := (s+r)*s-(s+r)-s
def W (s r : Rat) : Rat := (s+r)*s-(s+r)-2
def A (s r : Rat) : Rat := U s r+r*(s+r-2)
def B (s r : Rat) : Rat := (s+r)*W s r-s*A s r

def denom (s r : Rat) : Rat := (s+r-2)*U s r*W s r
def num (s r : Rat) : Rat := (s-1)*A s r*B s r

def pospoly (v u : Rat) : Rat :=
  u^4*(v+2) + u^3*(2*v^2+12*v+16) +
  u^2*(v^3+15*v^2+50*v+48) + u*(4*v^3+32*v^2+76*v+58) +
  v^3+9*v^2+23*v+18

set_option maxHeartbeats 1000000 in
theorem alpha_gap_poly (v u : Rat) :
    denom (v+3) (u+1)-num (v+3) (u+1)=pospoly v u := by
  unfold denom num B A U W pospoly
  grind

theorem pospoly_pos (v u : Rat) (hv : 0 <= v) (hu : 0 <= u) :
    0 < pospoly v u := by
  unfold pospoly
  have hv2 : 0 <= v^2 := by
    have := Rat.mul_nonneg hv hv
    grind
  have hv3 : 0 <= v^3 := by
    have := Rat.mul_nonneg hv2 hv
    grind
  have hu2 : 0 <= u^2 := by
    have := Rat.mul_nonneg hu hu
    grind
  have hu3 : 0 <= u^3 := by
    have := Rat.mul_nonneg hu2 hu
    grind
  have hu4 : 0 <= u^4 := by
    have := Rat.mul_nonneg hu3 hu
    grind
  have h1 := Rat.mul_nonneg hu4 (show 0 <= v+2 by grind)
  have h2 := Rat.mul_nonneg hu3 (show 0 <= 2*v^2+12*v+16 by grind)
  have h3 := Rat.mul_nonneg hu2 (show 0 <= v^3+15*v^2+50*v+48 by grind)
  have h4 := Rat.mul_nonneg hu (show 0 <= 4*v^3+32*v^2+76*v+58 by grind)
  grind

theorem alpha_lt_one_cleared (s r : Rat) (hs : 3 <= s) (hr : 1 <= r) :
    num s r < denom s r := by
  have h := alpha_gap_poly (s-3) (r-1)
  have hp := pospoly_pos (s-3) (r-1) (by grind) (by grind)
  have hs' : s-3+3=s := by grind
  have hr' : r-1+1=r := by grind
  rw [hs',hr'] at h
  grind

theorem external_edge_budget (s r M E : Rat)
    (hM : M*(s-2)=(s+r)*((s+r)*(s-1)-2))
    (hE : M=s*(s+1)+2*s*r+2*E) :
    2*E*(s-2)=r*(r+2)*(s-1) := by grind

theorem rank_budget_strict (s r E : Rat) (hs : 3 <= s)
    (hE : 2*E*(s-2)=r*(r+2)*(s-1)) (hRank : s <= 2*E) :
    s-2 < r*(r+2) := by
  by_cases hn : s-2 < r*(r+2)
  · exact hn
  · have h1 := Rat.mul_nonneg (show 0 <= 2*E-s by grind) (show 0 <= s-2 by grind)
    have h2 := Rat.mul_nonneg (show 0 <= s-2-r*(r+2) by grind) (show 0 <= s-1 by grind)
    grind

#print axioms alpha_gap_poly
#print axioms pospoly_pos
#print axioms alpha_lt_one_cleared
#print axioms external_edge_budget
#print axioms rank_budget_strict
end Q1Isotropic82
