import Std

namespace CarouselLift24

def plus (b : Nat) : Nat := b/4 + (if b%4=3 then 1 else 0)

-- The exact sign count for the b-cycle's h-1 negative columns.
theorem sign_count (b : Nat) (hb : 11 ≤ b) (ho : b%2=1) :
    let h := (b-1)/2
    let p := plus b
    p≤h-1 ∧ h-1-p≤p ∧
    (2*p = h ∨ 2*p=h+1) ∧
    25*p<7*b ∧ 11*b<50*(p+1) := by
  simp only [plus]
  split <;> omega

-- The normalized angle interval [7/25,21/50] works at b>=13.
theorem allowed_plus (b m x : Nat) (hb : 11≤b) (ho : b%2=1)
    (hm : 0<m) (hx : 7*m≤25*x) : m*plus b < b*x := by
  have H := (sign_count b hb ho).2.2.2.1
  have H1 := Nat.mul_lt_mul_of_pos_right H hm
  have H2 := Nat.mul_le_mul_left b hx
  have H3 : 25*(m*plus b) < 25*(b*x) := by
    calc
      25*(m*plus b) = (25*plus b)*m := by ac_rfl
      _ < (7*b)*m := H1
      _ = b*(7*m) := by ac_rfl
      _ ≤ b*(25*x) := H2
      _ = 25*(b*x) := by ac_rfl
  exact Nat.lt_of_mul_lt_mul_left H3

theorem forced_plus_bound (b m x : Nat) (hb : 11≤b) (ho : b%2=1)
    (hm : 0<m) (hx : 7*m≤25*x) (hx2 : 2*x≤m) :
    b*(m-2*x) < 2*m*(plus b+1) := by
  have H := (sign_count b hb ho).2.2.2.2
  have Ha : 25*(m-2*x)≤11*m := by
    have E : 25*(m-2*x)+50*x=25*m := by omega
    omega
  have H1 := Nat.mul_le_mul_left b Ha
  have H2 := Nat.mul_lt_mul_of_pos_right H hm
  have H3 : 25*(b*(m-2*x)) < 25*(2*m*(plus b+1)) := by
    calc
      25*(b*(m-2*x)) = b*(25*(m-2*x)) := by ac_rfl
      _ ≤ b*(11*m) := H1
      _ = (11*b)*m := by ac_rfl
      _ < (50*(plus b+1))*m := H2
      _ = 25*(2*m*(plus b+1)) := by
        rw [show 50=25*2 by decide]
        ac_rfl
  exact Nat.lt_of_mul_lt_mul_left H3

-- One extra at normalized column 1, the other at h.
theorem extra_plus (b m x : Nat) (hb : 13≤b) (hm : 0<m)
    (hx : 50*x≤21*m) : 2*(b*x+m)<b*m := by
  have H : 50*(b*x)≤21*(b*m) := by
    simpa only [Nat.mul_assoc, Nat.mul_left_comm, Nat.mul_comm] using Nat.mul_le_mul_left b hx
  have H1 : 100*m<8*(b*m) := by
    simpa only [Nat.mul_assoc] using Nat.mul_lt_mul_of_pos_right (show 100<8*b by omega) hm
  have E : 50*(2*(b*x+m))=100*(b*x)+100*m := by
    rw [←Nat.mul_assoc, Nat.mul_add]
  have Ha : 50*(2*(b*x+m))<50*(b*m) := by omega
  exact Nat.lt_of_mul_lt_mul_left Ha

theorem extra_minus (b m x : Nat) (hb : 11≤b) (ho : b%2=1) (hm : 0<m)
    (hx : 50*x≤21*m) : b*x<m*((b-1)/2) := by
  have H := Nat.mul_le_mul_left b hx
  have H1 := Nat.mul_lt_mul_of_pos_right (show 21*b<50*((b-1)/2) by omega) hm
  have Ha : 50*(b*x)<50*(m*((b-1)/2)) := by
    calc
      50*(b*x) = b*(50*x) := by ac_rfl
      _ ≤ b*(21*m) := H
      _ = (21*b)*m := by ac_rfl
      _ < (50*((b-1)/2))*m := H1
      _ = 50*(m*((b-1)/2)) := by ac_rfl
  exact Nat.lt_of_mul_lt_mul_left Ha

-- h is the smaller signed-row supply; the heavily used row loses p+1.
theorem row_capacity (b R : Nat) (hb : 13≤b) (ho : b%2=1)
    (hr : R=1 ∨ (4≤R ∧ 14*R≤b+7)) :
    plus b+1+(R+1)≤(b-1)/2 := by
  simp only [plus]
  rcases hr with h | h <;> split <;> omega

-- Supply after withholding a future singleton unit and two adjustments.
theorem reserve_capacity (b R : Nat) (hb : 11≤b)
    (hr : R=1 ∨ (4≤R ∧ 14*R≤b+7)) :
    2*R+2≤(b-1)/2 ∧
    (R=1 ∨ (R+1)/2≤R-2) ∧
    2*R+1≤(b-1)/2-R := by omega

-- Each of the two arcs of length 7/50 contains at least floor(7b/50)
-- grid points. Even before considering current allocations, more points
-- are suitable than the total number b/r=2R-1 of r-multiples.
theorem reserve_grid (b R : Nat) (hb : 11≤b)
    (hr : R=1 ∨ (4≤R ∧ 14*R≤b+7)) :
    2*R-1 < 2*(7*b/50) := by omega

-- Scalar kernel of the forbidden-residue matching argument.
theorem concentrated_group (t R c : Nat) (h : 2*R+1≤t)
    (hc : t-R<c) (hct : c≤t) :
    R<c ∧ t-c+2≤t-R ∧ 2*(t-R)≥t+1 := by omega

theorem swap_two_sums (r x1 x2 y1 y2 z : Int) (hr : 0<r)
    (h1 : (x1+y1)%r=z) (h2 : (x2+y2)%r=z)
    (hy : y1%r≠y2%r) : (x1+y2)%r≠z ∧ (x2+y1)%r≠z := by
  constructor <;> intro H
  · have E : (x1+y1)%r=(x1+y2)%r := h1.trans H.symm
    have D := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp E
    have D' : (y1-y2)%r=0 := by
      rwa [show x1+y1-(x1+y2)=y1-y2 by omega] at D
    exact hy (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr D')
  · have E : (x2+y1)%r=(x2+y2)%r := H.trans h2.symm
    have D := Int.emod_eq_emod_iff_emod_sub_eq_zero.mp E
    have D' : (y1-y2)%r=0 := by
      rwa [show x2+y1-(x2+y2)=y1-y2 by omega] at D
    exact hy (Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr D')

-- A swap in the final row always exists if the residue forbidden by the
-- current position is the only one still available.
theorem matching_repair_count (t R C prior usedNonbad : Nat)
    (hC : C≤t-R) (hprior : prior<C)
    (hused : t-R≤usedNonbad) : prior<usedNonbad := by omega

-- Conservative all-repeated base estimate: fewer than .043m units used
-- by the two-prime A50 construction. The four summands are separately
-- bounded by .0065m,.0042m,.0307m,.0014m.
theorem base_unit_bound (m A B C D : Nat)
    (hA : 10000*A≤65*m) (hB : 10000*B≤42*m)
    (hC : 10000*C≤307*m) (hD : 10000*D≤14*m) :
    1000*(A+B+C+D)≤43*m := by omega

theorem base_pair_count (m U V : Nat) (hm : 5929≤m)
    (hU : 1000*U≤43*m) (hV : 1000*V+3000≥107*m) :
    4+2*U<V := by omega

#print axioms sign_count
#print axioms allowed_plus
#print axioms forced_plus_bound
#print axioms extra_plus
#print axioms extra_minus
#print axioms row_capacity
#print axioms reserve_capacity
#print axioms reserve_grid
#print axioms concentrated_group
#print axioms swap_two_sums
#print axioms matching_repair_count
#print axioms base_unit_bound
#print axioms base_pair_count

end CarouselLift24
