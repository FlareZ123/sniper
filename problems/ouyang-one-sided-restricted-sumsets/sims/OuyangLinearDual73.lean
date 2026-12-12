import Lean

/- Arithmetic certificates for the linear-hole theorem and its cofinite
   consequence. The cyclic-set and BLT arguments are in the manuscript. -/
namespace OuyangLinearDual73

-- The density reduction: (n-2h)e <= 4n(h-1) implies e <= 6(h-1).
theorem density_bound (n h e : Int) (hh : h >= 1) (hn : n >= 8*h)
    (hd : (n-2*h)*e <= 4*n*(h-1)) : e <= 6*(h-1) := by
  by_cases he : e <= 6*(h-1)
  · exact he
  · have H := Int.mul_lt_mul_of_pos_left (Int.lt_of_not_ge he) (show n-2*h > 0 by omega)
    have H' := Int.mul_nonneg (show 0 <= 2*n-12*h by omega) (show 0 <= h-1 by omega)
    have heq : (n-2*h)*(6*(h-1)) = 4*n*(h-1)+(2*n-12*h)*(h-1) := by grind
    omega

-- A single integral capacity bound implies the two component exclusions
-- and the exterior zero-mass bound.
theorem correction_cap (n h e Delta : Int)
    (hh : h >= 1) (hn : n >= 8*h) (he : e >= -4)
    (hcap : (n-1)*Delta <= 4*h*(2*n+e)) : Delta <= 8*h+e+3 := by
  by_cases hlt : Delta <= 8*h+e+3
  · exact hlt
  · have H := Int.mul_le_mul_of_nonneg_left (show 8*h+e+4<=Delta by omega) (show 0<=n-1 by omega)
    have H' := Int.mul_nonneg (show 0 <= n-1-4*h by omega) (show 0 <= e+4 by omega)
    have heq : (n-1)*(8*h+e+4) = 4*h*(2*n+e)+(n-1-4*h)*(e+4)+8*h := by grind
    omega

theorem zero_components_impossible (n h e Delta : Int)
    (hh : h >= 1) (hn : n >= 8*h) (he : e >= -4)
    (hcap : (n-1)*Delta <= 4*h*(2*n+e))
    (hD : Delta >= n+2*e+8) : False := by
  have := correction_cap n h e Delta hh hn he hcap
  omega

theorem multiple_components_impossible (n h e Delta U : Int)
    (hh : h >= 1) (hn : n >= 8*h) (he : e >= -4)
    (hcap : (n-1)*Delta <= 4*h*(2*n+e))
    (hU : U <= e-2*h+4) (hD : U+Delta >= n+2*e+8) : False := by
  have := correction_cap n h e Delta hh hn he hcap
  omega

theorem correction_lt_eleven_h (n h e Delta : Int)
    (hh : h >= 1) (hn : n >= 8*h) (he : e <= 6*(h-1))
    (hcap : (n-1)*Delta <= 4*h*(2*n+e)) : Delta < 11*h := by
  by_cases hlt : Delta < 11*h
  · exact hlt
  · have H := Int.mul_le_mul_of_nonneg_left (Int.le_of_not_gt hlt) (show 0 <= n-1 by omega)
    have H' := Int.mul_lt_mul_of_pos_left (show 4*(2*n+e) < 11*(n-1) by omega) (show h > 0 by omega)
    have hc : 4*h*(2*n+e) = h*(4*(2*n+e)) := by grind
    have hc' : (n-1)*(11*h) = h*(11*(n-1)) := by grind
    omega

theorem exterior_bound (n h e Delta W : Int)
    (hh : h >= 1) (hn : n >= 8*h) (he : e >= -4)
    (hcap : (n-1)*Delta <= 4*h*(2*n+e))
    (hW : Delta >= h+6+e+W) : W <= 7*h-3 := by
  have := correction_cap n h e Delta hh hn he hcap
  omega

theorem four_edges_impossible (n h e Delta ell : Int)
    (hh : h >= 1) (hn : n >= 8*h) (hc : Delta < 11*h)
    (hD : Delta >= h+6+e+ell)
    (hl : 3*(n+h-2)-ell <= 2*n+e) : False := by omega

theorem middle_switch (h e ell W Wnew Delta : Int)
    (hD : Delta >= h+6+e+ell) (hbound : Delta <= 5*h)
    (hw : W >= 0) (hs : Wnew = e+ell-2*h+4-W) : Wnew <= 2*h-2 := by omega

theorem arc_margins (n h e W W' s : Int)
    (hh : h >= 1) (hn : n >= 8*h) (he : e >= -4)
    (hw : W <= 3*h-2) (hw' : W' <= 3*h-2) (hs : 1 <= s ∧ s <= 2) :
    0 < n+e-h+1+s-W ∧ W+W'+h+1 < n-s := by omega

theorem disjoint_preimages (n h W W' s s' : Int)
    (hh : h >= 1) (hn : n >= 8*h)
    (hw : W <= 3*h-2) (hw' : W' <= 3*h-2)
    (_hs : 1 <= s ∧ s <= 2) (hs' : 1 <= s' ∧ s' <= 2) :
    h+3-s-s'+W+W' < n-s := by omega

theorem far_orientation (p n h e W deficit : Int)
    (hh : h >= 1) (hn : n >= 8*h) (hp : p >= 3*n)
    (he : e <= 6*(h-1)) (hw : W >= 0) (hd : deficit >= 0) :
    p-(n+h-1-deficit) > n+e-h+3-W := by omega

theorem near_sparse_bound (n h e W deficit Delta : Int)
    (hD : Delta >= h+6+e+W+deficit) (hU : Delta <= 4*h)
    (ht : n+h-1-deficit < n+e-h+3-W) : 2*W <= h-3 := by omega

theorem sparse_cost (h e W deficit loss s : Int)
    (hh : h >= 1) (he : e >= -4)
    (hcases : (s=1 ∧ W<=2*h-2 ∧ loss<=h) ∨
      (s=2 ∧ W<=3*h-6-e-deficit ∧ deficit>=0 ∧ loss<=h) ∨
      (s=2 ∧ 2*W<=h-3 ∧ loss<=2*h)) :
    s+W+loss <= 4*h ∧ (e>=0 → s+W+loss <= 4*h-1) := by
  rcases hcases with h1 | h2 | h3
  · rcases h1 with ⟨hs,hw,hl⟩
    exact ⟨by omega, by omega⟩
  · rcases h2 with ⟨hs,hw,hd,hl⟩
    exact ⟨by omega, by omega⟩
  · rcases h3 with ⟨hs,hw,hl⟩
    exact ⟨by omega, by omega⟩

theorem final_pair_contradiction (n h m c costA costC : Int)
    (hn : n >= 8*h) (hm : m>=n) (hc : c>=n+4)
    (ha : costA <= 4*h-1) (hb : costC <= 4*h)
    (budget : m+c-costA-costC-4 <= n) : False := by omega

theorem dual_density_slack (p n m c X : Int)
    (hn : n >= 8) (hp : p >= 3*n) (hm : m>=n) (hc : c>=n+4)
    (hmc : m+c=p-n+4) (hx : X=m ∧ m<=c ∨ X=c ∧ c<m) :
    X >= n ∧ X+2*n <= p ∧ 4*(X+n)<=3*p := by
  rcases hx with ⟨rfl, h⟩ | ⟨rfl,h⟩ <;> omega

#print axioms density_bound
#print axioms correction_cap
#print axioms zero_components_impossible
#print axioms multiple_components_impossible
#print axioms correction_lt_eleven_h
#print axioms exterior_bound
#print axioms four_edges_impossible
#print axioms middle_switch
#print axioms arc_margins
#print axioms disjoint_preimages
#print axioms far_orientation
#print axioms near_sparse_bound
#print axioms sparse_cost
#print axioms final_pair_contradiction
#print axioms dual_density_slack
end OuyangLinearDual73
