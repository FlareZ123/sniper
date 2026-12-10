import Lean

namespace NBSharpReview47

/-- The nonbacktracking Poisson recurrence multiplied by the local degree,
with the degree-two-safe midpoint and directed current formulation. -/
theorem poisson_midpoint (d a b B g U j rho : Rat)
    (hd : 0 < d)
    (hrec : (d-1)*a+b=d*B+(d-1)*g)
    (hU : d*U=d*B+(d-1)*g)
    (hj : j=b-a) (hrho : d*rho=d/2-1) :
    (a+b)/2=U+rho*j := by
  have h : d*((a+b)/2-U-rho*j)=0 := by grind
  have hd0 : d ≠ 0 := by grind
  have hz : (a+b)/2-U-rho*j=0 := by
    rcases Rat.mul_eq_zero.mp h with h | h
    · exact False.elim (hd0 h)
    · exact h
  grind

/-- The boundary update adds exactly 1/d_v to the original resistance. -/
theorem target_boundary (a U rho rhov iv : Rat)
    (hm : a/2=U-rho*a) (hiv : rhov+iv=1/2) :
    U=(rho+rhov+iv)*a := by grind

/-- The full source-normalized trace/hit cancellation, with exact
reciprocals rather than a hidden division-by-zero assumption. -/
theorem gap_cancellation (N d invN invd n E Ep : Rat)
    (hN : N*invN=1) (hd : d*invd=1) :
    (d*invN)*(Ep+n-1)*invN -
      ((d*invN)*E*invN+n*(d*invN)*invN+invd-2*invN)
    = d*invN*invN*(Ep-E-(N*invd-1)^2) := by
  have hsq : d*invN*invN*(N*invd-1)^2 = invd-2*invN+d*invN*invN := by
    calc
      d*invN*invN*(N*invd-1)^2 =
        (d*invd)*invd*(N*invN)^2-2*(d*invd)*(N*invN)*invN+d*invN*invN := by grind
      _ = invd-2*invN+d*invN*invN := by rw [hN,hd]; grind
  grind

/-- Nonnegative opposite-target currents with sum p yield the exact
variance deficit term 2ab. -/
theorem edge_current_deficit (a b p : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hp : a+b=p) : a^2+b^2 ≤ p^2 := by
  have h := Rat.mul_nonneg ha hb
  have he : p^2=a^2+b^2+2*(a*b) := by grind
  rw [he]
  grind

/-- The bridge-current gap uses the actual side edge counts, each
including its own incident bridge, with no stochastic excursion premise. -/
theorem bridge_gap (m ml mr invm : Rat) (hm : ml+mr=m) (hi : m*invm=1) :
    (invm^2/2)*(((2*ml-1)^2+(2*mr-1)^2)/2-(m-1)^2)
      = (ml-mr)^2*invm^2/2 := by grind

/-- The last block summation is valid for arbitrary finite lists, not
just the finite set of tested degree profiles. A triple is (rho,w,s). -/
structure VertexTerm where
  rho : Rat
  w : Rat
  s : Rat

def lhs (v : VertexTerm) : Rat := v.rho+1/6-v.w*(v.s-1)
def rhs (v : VertexTerm) : Rat := v.rho+(2-v.s)/6

theorem weighted_vertex_slack (v : VertexTerm) (hs : 1 ≤ v.s) (hw : v.w ≤ 1/6) :
    rhs v ≤ lhs v := by
  have h := Rat.mul_nonneg (show 0 ≤ 1/6-v.w by grind) (show 0 ≤ v.s-1 by grind)
  unfold lhs rhs
  grind

theorem weighted_list_slack (vs : List VertexTerm)
    (hs : ∀ v ∈ vs, 1 ≤ v.s) (hw : ∀ v ∈ vs, v.w ≤ 1/6) :
    (vs.map rhs).sum ≤ (vs.map lhs).sum := by
  induction vs with
  | nil => simp
  | cons v vs ih =>
    have h := weighted_vertex_slack v (hs v List.mem_cons_self) (hw v List.mem_cons_self)
    have ht := ih (fun u hu => hs u (List.mem_cons_of_mem _ hu))
      (fun u hu => hw u (List.mem_cons_of_mem _ hu))
    simp only [List.map_cons, List.sum_cons]
    grind

private theorem rhs_sum (vs : List VertexTerm) :
    (vs.map rhs).sum = (vs.map VertexTerm.rho).sum +
      (2*(vs.length : Rat)-(vs.map VertexTerm.s).sum)/6 := by
  induction vs with
  | nil => simp; grind
  | cons v vs ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have hlen : ((vs.length+1 : Nat) : Rat) = (vs.length : Rat)+1 := by
      exact Rat.natCast_add _ _
    rw [hlen, ih]
    unfold rhs
    grind

/-- Foster's expected-degree sum closes the entire arbitrary-order
weighted vertex allocation. -/
theorem block_margin (vs : List VertexTerm)
    (hs : ∀ v ∈ vs, 1 ≤ v.s) (hw : ∀ v ∈ vs, v.w ≤ 1/6)
    (hF : (vs.map VertexTerm.s).sum = 2*((vs.length : Rat)-1)) :
    (vs.map VertexTerm.rho).sum+1/3 ≤ (vs.map lhs).sum := by
  have h := weighted_list_slack vs hs hw
  rw [rhs_sum,hF] at h
  grind

#print axioms poisson_midpoint
#print axioms target_boundary
#print axioms gap_cancellation
#print axioms edge_current_deficit
#print axioms bridge_gap
#print axioms weighted_vertex_slack
#print axioms weighted_list_slack
#print axioms block_margin
end NBSharpReview47
