import Std
namespace MultiHubSupercritical64

-- Completing the square at the fine scale, with denominators cleared.
theorem fine_square (A s : Int) :
    4*s*s-4*A*s+A*A=(2*s-A)*(2*s-A) := by grind

theorem fine_nonnegative (A s : Int) : 0<=4*s*s-4*A*s+A*A := by
  have h : 0<=(2*s-A)*(2*s-A) := by
    by_cases hz : 0<=2*s-A
    · exact Int.mul_nonneg hz hz
    · have hneg : 0<=A-2*s := by omega
      have h := Int.mul_nonneg hneg hneg
      grind
  grind

def disjoint (t p r v : Int) := 4*(t-5)*(p-2*r+v)+8*(p-r)
def adjacent (t p r : Int) := 2*(t-4)*(p-r)+2*p

theorem collision_difference (t p r v : Int) :
    disjoint t p r v-2*adjacent t p r = -4*((t-4)*r-(t-5)*v) := by
  unfold disjoint adjacent
  grind

theorem collision_negative (t p r v : Int) (ht : 5<=t) (hv : 0<v) (hr : v<=r) :
    disjoint t p r v-2*adjacent t p r<0 := by
  have h : 0<=(t-4)*(r-v) := Int.mul_nonneg (by omega) (by omega)
  have he := collision_difference t p r v
  grind

-- The exact one-hub and double-hub pair-count changes under a transfer.
theorem pair_sum_transfer (s u : Int) :
    s*(s-1)+u*(u-1)-(s-1)*(s-2)-(u+1)*u=2*(s-u-1) := by grind

theorem pair_product_transfer (s u : Int) :
    s*(s-1)*u*(u-1)-(s-1)*(s-2)*(u+1)*u =
      -2*(s-u-1)*(s-1)*u := by grind

theorem transfer_strict (s u P : Int) (hs : u+2<=s) (hp : 0<P) :
    (s-1)*(s-2)*P+(u+1)*u*P < s*(s-1)*P+u*(u-1)*P := by
  have h : 0<(s-u-1)*P := Int.mul_pos (by omega) hp
  grind

-- Twice the quadratic expansion, avoiding integer divisions.
def quad2 (k a b c : Int) := 2*a+2*k*b+k*(k-1)*c
def mixed2 (k t a0 a1 a2 b0 b1 b2 : Int) :=
    (t-k-1)*quad2 k a0 a1 a2+quad2 k b0 b1 b2

theorem mixed_second (k t a0 a1 a2 b0 b1 b2 : Int) :
    mixed2 (k+2) t a0 a1 a2 b0 b1 b2 -
      2*mixed2 (k+1) t a0 a1 a2 b0 b1 b2 +
      mixed2 k t a0 a1 a2 b0 b1 b2 = 2*((t-3*k-3)*a2-2*a1+b2) := by
  unfold mixed2 quad2
  grind

theorem mixed_negative (k t a1 a2 b2 : Int) (hk : 0<=k) (ha : 0<=a2)
    (hm : t*a2+b2<2*a1) : (t-3*k-3)*a2-2*a1+b2<0 := by
  have h : 0<=(3*k+3)*a2 := Int.mul_nonneg (by omega) ha
  grind

-- Common-degree k=1 term, t(s)=N-h*s.
def common1 (s N h D R : Int) := h*s*(s-1)*((N-h*s-2)*D+R)

theorem common_second (s N h D R : Int) :
    common1 (s+2) N h D R-2*common1 (s+1) N h D R+common1 s N h D R =
      2*h*((N-h*s-2)*D+R-h*(2*s+2)*D) := by
  unfold common1
  grind

theorem common_positive (s t h D R : Int) (hh : 0<h) (hD : 0<D) (hR : 0<=R)
    (ht : 2+h*(2*s+2)<t) : 0<2*h*((t-2)*D+R-h*(2*s+2)*D) := by
  have h1 : 0<(t-2-h*(2*s+2))*D := Int.mul_pos (by omega) hD
  have h2 : (t-2)*D+R-h*(2*s+2)*D=(t-2-h*(2*s+2))*D+R := by grind
  rw [h2]
  exact Int.mul_pos (by omega) (by omega)

#print axioms fine_square
#print axioms fine_nonnegative
#print axioms collision_difference
#print axioms collision_negative
#print axioms pair_sum_transfer
#print axioms pair_product_transfer
#print axioms transfer_strict
#print axioms mixed_second
#print axioms mixed_negative
#print axioms common_second
#print axioms common_positive
end MultiHubSupercritical64
