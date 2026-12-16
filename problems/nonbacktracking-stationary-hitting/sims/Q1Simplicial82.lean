import Std
set_option autoImplicit false
namespace Q1Simplicial82

def a (x h : Rat) : Rat := (1-2*x)*(x-h/2)

theorem affine_division (q t h c : Rat) (hc : (1-q-t)*c=1) :
    a q h*c=2*q+1-h-2*t-(1-2*t)*(1-t-h/2)*c := by
  unfold a
  grind

theorem neighbor_contradiction (u v Y delta : Rat)
    (hu : 0 < u) (hv : 0 <= v) (hv1 : v <= 1) (hY : u <= Y)
    (hd : 0 < delta) (he : Y=u*v-delta*(1+u)*(1+v)) : False := by
  have h1 : 0 < delta*(1+u)*(1+v) := by
    apply Rat.mul_pos
    apply Rat.mul_pos <;> grind
    grind
  have h2 : 0 <= u*(1-v) := Rat.mul_nonneg (by grind) (by grind)
  grind

theorem equal_neighbor_scalar (q t h : Rat)
    (he : t*(1-q-t)=a t h+t*a q h+(q-t)*(q-t)) :
    h*(1-t-2*q*t)=2*q*q*(1-2*t) := by
  unfold a at he
  grind

theorem edges_above_clique (D s m : Int) (hs : 3 <= s) (hD : s < D)
    (he : 2*m*(s-2)=D*D*(s-1)-2*D) : D*(D+1)<2*m := by
  have hp : 0 < D*(D-s) := Int.mul_pos (by omega) (by omega)
  have he' : (2*m-D*(D+1))*(s-2)=D*(D-s) := by grind
  by_cases hn : D*(D+1)<2*m
  · exact hn
  · have hnp : (2*m-D*(D+1))*(s-2) <= 0 :=
      Int.mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)
    omega

theorem edges_upper (D s m : Int) (hs : 3 <= s) (hD : s <= D)
    (he : 2*m*(s-2)=D*D*(s-1)-2*D) : m <= D*(D-1) := by
  have hp : 0 <= (s-3)*D*(D-2) := Int.mul_nonneg (Int.mul_nonneg (by omega) (by omega)) (by omega)
  have he' : (2*D*(D-1)-2*m)*(s-2)=(s-3)*D*(D-2) := by grind
  by_cases hn : m <= D*(D-1)
  · exact hn
  · have hnp : (2*D*(D-1)-2*m)*(s-2) < 0 :=
      Int.mul_neg_of_neg_of_pos (by grind) (by omega)
    omega

theorem split_edges_bound (D v m : Int) (hv : v <= D)
    (he : 2*m <= 2*v*D-v*(v-1)) : 2*m <= D*(D+1) := by
  have hp : 0 <= (D-v)*(D-v+1) := Int.mul_nonneg (by omega) (by omega)
  grind

#print axioms affine_division
#print axioms neighbor_contradiction
#print axioms equal_neighbor_scalar
#print axioms edges_above_clique
#print axioms edges_upper
#print axioms split_edges_bound
end Q1Simplicial82
