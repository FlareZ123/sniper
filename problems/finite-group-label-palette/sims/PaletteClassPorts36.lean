import Std

/- Arithmetic core for the signed four-edge-class port interpolation theorem.
   The graph decomposition and Lovasz parity-factor theorem are used analytically. -/
namespace PaletteClassPorts36

def shortSpin (t : Int) : Int :=
  if t % 8 <= 4 then t % 8 else t % 8 - 8

theorem short_spin_bounds (t : Int) :
    -4 <= shortSpin t ∧ shortSpin t <= 4 ∧
      shortSpin t % 8 = t % 8 := by
  unfold shortSpin
  split <;> omega

theorem residual_spin (d p t : Int) (hd : 3 <= d)
    (hp : 0 <= p ∧ p <= 1) (ht : t % 4 = (2*p-d) % 4) :
    ∃ r : Int, 0 <= r ∧ r <= d ∧ r % 2 = p ∧
      (2*r-d) % 8 = t % 8 ∧ -4 <= 2*r-d ∧ 2*r-d <= 4 := by
  have hz := short_spin_bounds t
  have hm : shortSpin t % 4 = (2*p-d) % 4 := by omega
  have hfit : -d <= shortSpin t ∧ shortSpin t <= d := by omega
  refine ⟨(d+shortSpin t)/2, ?_⟩
  omega

theorem residual_small (d p t : Int) (hd : 2 <= d)
    (hp : 0 <= p ∧ p <= 1) (ht : t % 4 = (2*p-d) % 4)
    (hb : -2 <= t ∧ t <= 2) :
    ∃ r : Int, 0 <= r ∧ r <= d ∧ r % 2 = p ∧ 2*r-d = t := by
  refine ⟨(d+t)/2, ?_⟩
  omega

theorem half_interval (d p : Int) (hd : 2 <= d)
    (hp : 0 <= p ∧ p <= 1) :
    let g := p
    let f := d - (d-p)%2
    0 <= g ∧ g <= f ∧ f <= d ∧ g%2 = p ∧ f%2 = p ∧
      2*g <= d ∧ d <= 2*f ∧ d-2*g >= d-2 ∧ 2*f-d >= d-2 := by
  dsimp
  omega

theorem even_deficit (eta : Int) (he : eta%2 = 0)
    (hl : -3 <= 2*eta) : 0 <= eta := by omega

theorem port_reserve (eta B slack corr : Int) (he : eta%2 = 0)
    (hB : B <= slack+3) (hc : -B <= corr)
    (h : 2*eta >= slack+corr) : 0 <= eta := by omega

theorem singleton_spin (m P j : Int) :
    2*(m-P+2*j)-2*m = 4*j-2*P := by omega

theorem singleton_zero_middle (m P j : Int) :
    (m-P+2*j)%2 = m%2 ↔ P%2 = 0 := by omega

theorem positive_loop_toggle (m P j : Int) :
    (2*(m-P+2*(j+1))-2*m) % 8 =
      (2*(m-P+2*j)-2*m+4) % 8 := by omega

theorem forced_neighbor_equal (dv dw s sigma : Int)
    (hs : s = -2 ∨ s = 2) (hb : sigma = -1 ∨ sigma = 1)
    (hd : (dv-dw)%4 = 0)
    (hw : (2*dv+s-(2*dw+2*sigma))%8 = 4) :
    2*sigma = -s := by omega

theorem forced_neighbor_mixed (dv dw s sigma : Int)
    (hs : s = -2 ∨ s = 2) (hb : sigma = -1 ∨ sigma = 1)
    (hd : (dv-dw)%4 = 2)
    (hw : (2*dv+s-(2*dw+2*sigma))%8 = 4) :
    2*sigma = s := by omega

theorem forced_neighbor_converse (dv dw s sigma : Int)
    (hs : s = -2 ∨ s = 2) (hb : sigma = -1 ∨ sigma = 1)
    (h : ((dv-dw)%4 = 0 ∧ 2*sigma = -s) ∨
         ((dv-dw)%4 = 2 ∧ 2*sigma = s)) :
    (2*dv+s-(2*dw+2*sigma))%8 = 4 := by omega

theorem opposite_port_residual (d p s a b : Int)
    (hd : 4 <= d) (hp : 0 <= p ∧ p <= 1)
    (ha : a = 0 ∨ a = 1) (hb : b = 0 ∨ b = 1)
    (hab : a+b=1) (hs : s = -2 ∨ s = 2)
    (hpar : s%4 = (2*p-d)%4) :
    ∃ r : Int, 0 <= r ∧ r <= d-2 ∧ r%2 = (p-a-b)%2 ∧
      2*r-(d-2) = s := by
  refine ⟨(d-2+s)/2, ?_⟩
  omega

#print axioms short_spin_bounds
#print axioms residual_spin
#print axioms residual_small
#print axioms half_interval
#print axioms even_deficit
#print axioms port_reserve
#print axioms singleton_spin
#print axioms singleton_zero_middle
#print axioms positive_loop_toggle
#print axioms forced_neighbor_equal
#print axioms forced_neighbor_mixed
#print axioms forced_neighbor_converse
#print axioms opposite_port_residual
end PaletteClassPorts36
