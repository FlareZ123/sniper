import Std

namespace EvenSingletonEqual115

-- Marked singletons consume one position in the component and one gap
-- in the start-span inequality. Their contributions cancel.
theorem marked_supply (t d span P u r delta : Nat) (hd : 1 ≤ d)
    (hdelta : delta ≤ 1) (hspan : 2*P+u*(2*d)+r ≤ span)
    (hlen : 2*t+r=2*d+span+2) : d+(1-delta) ≤ t-(P+u+delta) := by
  have hu : u ≤ u*d := Nat.le_mul_of_pos_right u (by omega)
  have he : u*(2*d)=2*(u*d) := by ac_rfl
  rw [he] at hspan
  omega

-- If the paired-tile anchor falls short, all inherited singletons must
-- be exterior marks, the occupancy parity is even, and the shortfall is 1.
theorem deficient_anchor (e r ext P f : Nat) (he : r+2 ≤ e)
    (hf : f=(e-r)/2) (hm : ext≤r) (hp : (e-1-ext)/2≤P)
    (hdef : P<f) : e=r+2*f ∧ ext=r ∧ P+1=f := by omega

theorem alpha_le_length (e r f d : Nat) (hf : 1≤f)
    (he : e=r+2*f) (hd : e-1≤2*d) : f+r≤2*d := by omega

-- Denominator supply after expanding the binomial coefficient into
-- factors (y+i)/i. The algebraic condition is precisely alpha*(y+i) <= i*d*C.
theorem point_good (alpha d C y i s : Nat)
    (hs : d*C+y≤s) (h : alpha*(y+i)≤i*(d*C)) :
    (y+i)*(alpha+i)≤i*(s+i) := by
  have h' := Nat.mul_le_mul_left i hs
  calc
    (y+i)*(alpha+i) = alpha*(y+i)+i*y+i*i := by
      simp only [Nat.add_mul,Nat.mul_add]; ac_rfl
    _ ≤ i*(d*C)+i*y+i*i := by omega
    _ = i*(d*C+y)+i*i := by simp [Nat.mul_add,Nat.add_assoc]
    _ ≤ i*s+i*i := by omega
    _ = i*(s+i) := by simp [Nat.mul_add]

theorem all_later_good (alpha d C y i s : Nat)
    (ha : alpha≤2*d) (hy : y+2≤C) (hi : 2≤i) (hs : d*C+y≤s) :
    (y+i)*(alpha+i)≤i*(s+i) := by
  apply point_good alpha d C y i s hs
  have h0 : 2*(y+i)≤i*C := by
    have H := Nat.mul_le_mul_left i hy
    have H' := Nat.mul_le_mul_right y hi
    simp only [Nat.mul_add] at H
    have H'' : i*2=2*i := Nat.mul_comm _ _
    rw [H''] at H
    omega
  calc
    alpha*(y+i) ≤ (2*d)*(y+i) := Nat.mul_le_mul_right _ ha
    _ = d*(2*(y+i)) := by ac_rfl
    _ ≤ d*(i*C) := Nat.mul_le_mul_left _ h0
    _ = i*(d*C) := by ac_rfl

theorem first_factor_two (alpha d C y s : Nat)
    (ha : alpha≤2*d) (hy : y+1≤C) (hs : d*C+y≤s) :
    (y+1)*(alpha+1)≤2*(s+1) := by
  have h0 : (y+1)*alpha≤2*(d*C) := calc
    (y+1)*alpha ≤ C*(2*d) := Nat.mul_le_mul hy ha
    _ = 2*(d*C) := by ac_rfl
  rw [Nat.mul_add,Nat.mul_one]
  omega

theorem y_zero_good (alpha d C i s : Nat) (ha : alpha≤2*d) (hC : 2≤C)
    (hs : d*C≤s) : i*(alpha+i)≤i*(s+i) := by
  have H := Nat.mul_le_mul_left d hC
  rw [Nat.mul_comm d 2] at H
  exact Nat.mul_le_mul_left _ (by omega)

theorem first_y_one_good (alpha d C s : Nat)
    (ha : alpha≤2*d) (hC : 4≤C) (hs : d*C+1≤s) :
    2*(alpha+1)≤s+1 := by
  have H := Nat.mul_le_mul_left d hC
  omega

theorem first_y_one_three (alpha d s : Nat)
    (ha : alpha≤2*d) (hs : 3*d+1≤s) : 3*(2*(alpha+1))≤4*(s+1) := by omega

-- Both orientations in the exceptional C=3,y=1 case: 2/3+1/4 <= 1.
theorem exceptional_sum : 8+3≤12 := by decide

#print axioms marked_supply
#print axioms deficient_anchor
#print axioms alpha_le_length
#print axioms point_good
#print axioms all_later_good
#print axioms first_factor_two
#print axioms y_zero_good
#print axioms first_y_one_good
#print axioms first_y_one_three
#print axioms exceptional_sum
end EvenSingletonEqual115
