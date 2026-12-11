import Std

namespace TerminalLineCut17

theorem hinge_integral (d q r z : Int) (_hd : 0 < d) (hr : 0 <= r)
    (hrd : r < d) :
    (d-r)*(z-q) <= max 0 (d*z-(d*q+r)) := by
  by_cases hz : z <= q
  · have hh : (d-r)*(z-q) <= 0 :=
      Int.mul_nonpos_of_nonneg_of_nonpos (by omega) (by omega)
    omega
  · have hp : 0 <= r*(z-q-1) := Int.mul_nonneg hr (by omega)
    have he : d*z-(d*q+r) - (d-r)*(z-q) = r*(z-q-1) := by
      grind
    have hb : (d-r)*(z-q) <= d*z-(d*q+r) := by omega
    omega

theorem per_group_bound (d q r z X : Int) (_hd : 0 < d) (hr : 0 <= r)
    (hrd : r < d) (hX : 0 <= X) (hcut : d*z-(d*q+r) <= X) :
    (d-r)*(z-q) <= X := by
  have hb := hinge_integral d q r z _hd hr hrd
  omega

theorem summed_hinge (d q r : Int) (pairs : List (Int × Int))
    (_hd : 0 < d) (hr : 0 <= r) (hrd : r < d)
    (h : ∀ p ∈ pairs, 0 <= p.2 ∧ d*p.1-(d*q+r) <= p.2) :
    (d-r)*((pairs.map Prod.fst).sum - (Int.ofNat pairs.length)*q) <=
      (pairs.map Prod.snd).sum := by
  induction pairs with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have hb := per_group_bound d q r p.1 p.2 _hd hr hrd hp.1 hp.2
    have hi := ih (fun w hw => h w (by simp [hw]))
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have he : (d-r)*(p.1 + (ps.map Prod.fst).sum - (Int.ofNat ps.length+1)*q) =
        (d-r)*(p.1-q)+(d-r)*((ps.map Prod.fst).sum-(Int.ofNat ps.length)*q) := by grind
    rw [show Int.ofNat (ps.length+1) = Int.ofNat ps.length + 1 by rfl, he]
    omega

theorem color_reverse (cu cv ds dv x : Int)
    (h1 : cu-ds = cv-dv-x) : x = ds-dv-(cu-cv) := by omega

theorem deficit_le (R s h : Int) (hR : 0 < R)
    (hh : R*h <= R*(s-1)) : h <= s-1 := by
  exact (Int.le_of_mul_le_mul_left hh hR)

#print axioms hinge_integral
#print axioms per_group_bound
#print axioms summed_hinge
#print axioms color_reverse
#print axioms deficit_le
end TerminalLineCut17
