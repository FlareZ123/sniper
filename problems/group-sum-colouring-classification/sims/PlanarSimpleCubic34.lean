import Std.Tactic

namespace PlanarSimpleCubic34

def width (h : Nat) : Nat :=
  3*h^5+37*h^4+192*h^3+552*h^2+876*h+522

theorem width24 : width 24 < 5*24^5 := by decide

theorem width_bound (h : Nat) (hh : 24<=h) : width h < 5*h^5 := by
  have p : 0<h := by omega
  have h2 : 576<=h^2 := by
    have H := Nat.mul_le_mul hh hh
    simpa [Nat.pow_succ, Nat.pow_zero] using H
  have h3 : 13824<=h^3 := by
    have H := Nat.mul_le_mul h2 hh
    simpa [Nat.pow_succ] using H
  have h4 : 331776<=h^4 := by
    have H := Nat.mul_le_mul h3 hh
    simpa [Nat.pow_succ] using H
  have t3 : 192*h^3 <= 8*h^4 := by
    have H : 192<=8*h := by omega
    calc
      192*h^3 <= (8*h)*h^3 := Nat.mul_le_mul_right _ H
      _ = 8*h^4 := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have t2 : 552*h^2 <= h^4 := by
    have H : 552<=h^2 := by omega
    calc
      552*h^2 <= h^2*h^2 := Nat.mul_le_mul_right _ H
      _ = h^4 := by rw [← Nat.pow_add]
  have t1 : 876*h <= h^4 := by
    have H : 876<=h^3 := by omega
    calc
      876*h <= h^3*h := Nat.mul_le_mul_right _ H
      _ = h^4 := (Nat.pow_succ h 3).symm
  have t0 : 522<h^4 := by omega
  have bound : 37*h^4+192*h^3+552*h^2+876*h+522 < 48*h^4 := by omega
  have H : 48<=2*h := by omega
  have endBound : 48*h^4<=2*h^5 := by
    calc
      48*h^4 <= (2*h)*h^4 := Nat.mul_le_mul_right _ H
      _ = 2*h^5 := by simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  unfold width
  omega

theorem neumann_margin (h : Nat) (hh : 24<=h) :
    3*(h-1)*width h < 2*(h^6*(h-15)) := by
  have hp : 0<h := by omega
  have hq : h-1<=h := by omega
  have w := width_bound h hh
  have A : 3*(h-1)*width h <= (3*h)*width h :=
    Nat.mul_le_mul_right _ (Nat.mul_le_mul_left 3 hq)
  have B : (3*h)*width h < (3*h)*(5*h^5) :=
    Nat.mul_lt_mul_of_pos_left w (by omega)
  have C : (3*h)*(5*h^5) = 15*h^6 := by
    simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  have d : 15<=2*(h-15) := by omega
  have D : 15*h^6 <= 2*(h^6*(h-15)) := by
    calc
      15*h^6 <= (2*(h-15))*h^6 := Nat.mul_le_mul_right _ d
      _ = 2*(h^6*(h-15)) := by simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
  omega

theorem simple_order_bound (n m h : Nat) (hm : 2*m=3*n) :
    n+m*(6*(2*h*(h-1))) = n*(1+18*h*(h-1)) := by
  calc
    n+m*(6*(2*h*(h-1))) = n+(2*m)*(6*h*(h-1)) := by
      simp [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]
    _ = n*(1+18*h*(h-1)) := by
      rw [hm]
      simp [Nat.mul_add, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

#print axioms width24
#print axioms width_bound
#print axioms neumann_margin
#print axioms simple_order_bound
end PlanarSimpleCubic34
