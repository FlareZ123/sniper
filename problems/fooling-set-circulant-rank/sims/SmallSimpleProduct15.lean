import Lean

namespace SmallSimpleProduct15

-- The product hypothesis controls the opposing top block in a subgroup cut.
theorem opposite_top (p q r : Int) (hp : 3 ≤ p) (hq : p+2 ≤ q)
    (hr : r ≤ (p-1)*(q-1)-1) : p*r ≤ (p-1)*q*(q-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hr (show 0 ≤ p by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ q-p-2 by omega) (show 0 ≤ q by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ p-1 by omega) (show 0 ≤ q*(q-2)-p*(q-1) by grind)
  grind

-- The top block at the smallest positive opposite conductor suffices to pay
-- r*p-1, and its payment grows at least as fast as r*C thereafter.
theorem pure_top_threshold (p q r : Int) (hp : 3 ≤ p) (hq : p+2 ≤ q)
    (hpOdd : p=3 ∨ 5 ≤ p) (hqOdd : q=5 ∨ 7 ≤ q)
    (hr : r ≤ (p-1)*(q-1)-1) : p*r ≤ (p-2)*q*(q-1)+1 := by
  have h1 := Int.mul_le_mul_of_nonneg_left hr (show 0 ≤ p by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ p-2 by omega) (show 0 ≤ q-p-2 by omega)
  have h3 : (p-2)*q-p*(p-1) ≥ p-4 := by grind
  rcases hpOdd with hp3|hp5
  · subst p
    rcases hqOdd with hq5|hq7
    · subst q; omega
    · have h4 := Int.mul_nonneg (show 0 ≤ q-6 by omega) (show 0 ≤ q-1 by omega)
      grind
  · have h4 := Int.mul_nonneg (show 0 ≤ (p-2)*q-p*(p-1) by omega) (show 0 ≤ q-1 by omega)
    have he : (p-2)*q*(q-1)+1-p*((p-1)*(q-1)-1) = ((p-2)*q-p*(p-1))*(q-1)+p+1 := by grind
    omega

-- Exact coefficient-sum surpluses in the two separate-top comparisons,
-- after multiplying rational coefficients by p*q.
theorem separate_coefficients (p q r : Int) (hp : 3 ≤ p) (hq : p+2 ≤ q)
    (hr : r ≤ (p-1)*(q-1)-1) :
    p*q*(r+1) ≤ q*(p-1)*(q+r-2)+p*(q-1)*(p-1) ∧
    p*q*(r+1) ≤ q*(p-1)*(q-1)+p*(q-1)*(p+r-2) := by
  have h1 := Int.mul_le_mul_of_nonneg_left hr (show 0 ≤ q by omega)
  have h2 := Int.mul_le_mul_of_nonneg_left hr (show 0 ≤ p by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ p-3 by omega) (show 0 ≤ q-1 by omega)
  have h4 : 0 ≤ p*(q-1)-2*q := by grind
  have h5 := Int.mul_nonneg (show 0 ≤ p-1 by omega) h4
  have h6 := Int.mul_nonneg (show 0 ≤ q-3 by omega) (show 0 ≤ p-1 by omega)
  have h7 : 0 ≤ q*(p-1)-2*p := by grind
  have h8 := Int.mul_nonneg (show 0 ≤ q-1 by omega) h7
  constructor <;> grind

-- A weighted coefficient-sum comparison, applicable after arbitrary positive
-- rescaling of the rational coefficients.
theorem split_compare (E F r x y D : Int) (hD : 0 < D) (hE : 0 ≤ E) (hF : 0 ≤ F)
    (hx : D ≤ x) (hy : D ≤ y) (hs : (r+1)*D ≤ x+y) :
    D*min (r*E+F) (E+r*F) ≤ x*E+y*F := by
  by_cases h : E ≤ F
  · have h1 := Int.mul_nonneg (show 0 ≤ y-D by omega) (show 0 ≤ F-E by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ x+y-(r+1)*D by omega) hE
    have hl := Int.mul_le_mul_of_nonneg_left (Int.min_le_left (r*E+F) (E+r*F)) (show 0 ≤ D by omega)
    grind
  · have h1 := Int.mul_nonneg (show 0 ≤ x-D by omega) (show 0 ≤ E-F by omega)
    have h2 := Int.mul_nonneg (show 0 ≤ x+y-(r+1)*D by omega) hF
    have hr := Int.mul_le_mul_of_nonneg_left (Int.min_le_right (r*E+F) (E+r*F)) (show 0 ≤ D by omega)
    grind

-- C>=p extends the threshold at p to every higher conductor C. The equality
-- p*c=(p-1)*C is the totient formula.
theorem pure_top_all (p r C c B : Int) (hp : 3 ≤ p) (hC : p ≤ C)
    (hB : 1 ≤ B) (hphi : p*c=(p-1)*C) (hth : p*r ≤ (p-2)*B+1) :
    r*C-1 ≤ (c-1)*B := by
  have h1 : 0 ≤ (p-1)*B-p*r := by grind
  have h2 := Int.mul_nonneg h1 (show 0 ≤ C-p by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ (p-2)*B+1-p*r by omega) (show 0 ≤ p by omega)
  have hm := congrArg (fun x : Int => x*B) hphi
  have he : p*((c-1)*B-(r*C-1))=((p-1)*B-p*r)*(C-p)+((p-2)*B+1-p*r)*p := by grind
  have h4 : 0 ≤ p*((c-1)*B-(r*C-1)) := by rw [he]; omega
  have h5 := Int.nonneg_of_mul_nonneg_right h4 (show 0 < p by omega)
  omega

-- Raw mixed-both allocation. The inequality 3H<=E follows from p>=3.
theorem mixed_both (E F H r : Int) (hE : 9 ≤ E) (hF : 9 ≤ F)
    (hH : 3*H ≤ E) (hr : 5 ≤ r) :
    min (r*E+F-1) (E+r*F-1) ≤ (r-1)*(E-H)+(r-1)*(F-1)+1 := by
  have h1 := Int.mul_nonneg (show 0 ≤ r-5 by omega) (show 0 ≤ 2*E-3 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ r-1 by omega) (show 0 ≤ E-3*H by omega)
  have h3 : 0 ≤ (r-3)*E-(r-1)*H-r+3 := by grind
  by_cases hef : E ≤ F
  · have h4 := Int.mul_nonneg (show 0 ≤ r-2 by omega) (show 0 ≤ F-E by omega)
    have ht := Int.min_le_left (r*E+F-1) (E+r*F-1)
    grind
  · have ht := Int.min_le_right (r*E+F-1) (E+r*F-1)
    grind

-- Scaled deficit cap: delta<=rH-1 and p*(delta+1)<=rF.
theorem deficit (E F H p r : Int) (hp : 3 ≤ p) (hr : 5 ≤ r)
    (hH : p*H ≤ E) :
    let delta := min (r*E+F-1) (E+r*F-1)-r*(E-H)-F
    delta ≤ r*H-1 ∧ p*(delta+1) ≤ r*F := by
  intro delta
  have hl := Int.min_le_left (r*E+F-1) (E+r*F-1)
  have hright := Int.min_le_right (r*E+F-1) (E+r*F-1)
  have h0 : delta ≤ r*H-1 := by dsimp [delta]; grind
  refine ⟨h0,?_⟩
  by_cases hef : E ≤ F
  · have h1 := Int.mul_le_mul_of_nonneg_left (show delta+1 ≤ r*H by omega) (show 0 ≤ p by omega)
    have h2 := Int.mul_le_mul_of_nonneg_left (show p*H ≤ F by omega) (show 0 ≤ r by omega)
    grind
  · have h1 := Int.mul_nonneg (show 0 ≤ p-2 by omega) (show 0 ≤ r-1 by omega)
    have h2 : 0 ≤ p*(r-1)-r := by grind
    have h3 := Int.mul_nonneg h2 (show 0 ≤ E-F by omega)
    have h4 : delta+1 ≤ r*H-(r-1)*(E-F) := by dsimp [delta]; grind
    have h5 := Int.mul_le_mul_of_nonneg_left h4 (show 0 ≤ p by omega)
    have h6 := Int.mul_le_mul_of_nonneg_left hH (show 0 ≤ r by omega)
    grind

-- A mixed F-top contributes enough surplus under the one-per-F-frequency
-- baseline. This is the exact scaled version of (r-2)*beta>=r/p.
theorem mixed_top_coeff (p q r : Int) (hp : 3 ≤ p) (hq : 5 ≤ q) (hr : 5 ≤ r) :
    q*r ≤ p*(q-1)*(r-2) := by
  have h1 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ r-2 by omega)
  have h2 := Int.mul_nonneg (show 0 ≤ p-3 by omega) (show 0 ≤ (q-1)*(r-2) by
    exact Int.mul_nonneg (by omega) (by omega))
  have h3 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ 2*r-6 by omega)
  grind

-- A cover block that is also the maximal interaction can pay both charges.
theorem same_block (r q c k : Int) (hr : 5 ≤ r) (hq : 5 ≤ q) (hc : 2 ≤ c) (hk : q-1 ≤ k) :
    ((r-1)*c-1)+(q-1)*(c-1) ≤ ((r-1)*c-1)*k := by
  have h0 := Int.mul_nonneg (show 0 ≤ r-2 by omega) (show 0 ≤ c by omega)
  have h1 : 0 ≤ (r-1)*c-1 := by grind
  have h2 := Int.mul_nonneg h1 (show 0 ≤ k-(q-1) by omega)
  have h3 := Int.mul_nonneg (show 0 ≤ r-3 by omega) (show 0 ≤ c by omega)
  have h4 : 0 ≤ ((r-1)*c-1)-2*(c-1) := by grind
  have h5 := Int.mul_nonneg h4 (show 0 ≤ q-2 by omega)
  have h6 := Int.mul_nonneg (show 0 ≤ q-3 by omega) (show 0 ≤ c-1 by omega)
  grind

-- H-maximal interaction restores every missing intermediate level after the
-- telescoping sum. c=phi(H), and j is the exponent of H.
theorem cover_payment (H c j q : Int) (hH : 3 ≤ H) (hc : 2*H ≤ 3*c)
    (hj : 3*j ≤ H) (hq : 5 ≤ q) : H+j ≤ (q-1)*(c-1) := by
  have h1 := Int.mul_nonneg (show 0 ≤ q-5 by omega) (show 0 ≤ c-1 by omega)
  grind

-- Common E,F top interaction. All inequalities here are integer-scaled;
-- A,B denote the exact totients, E>=p^2 and F>=q^2.
theorem common_top (p q r E F A B : Int) (hp : 3 ≤ p) (hq : p+2 ≤ q)
    (hE : p*p ≤ E) (hF : q*q ≤ F)
    (hA : p*A=(p-1)*E) (hB : q*B=(q-1)*F)
    (hr : r ≤ (p-1)*(q-1)-1) : r*E+F ≤ A*B := by
  have hp0 : 0 ≤ p := by omega
  have hq0 : 0 ≤ q := by omega
  have hE0 : 0 ≤ E := Int.le_trans (Int.mul_nonneg hp0 hp0) hE
  have hF0 : 0 ≤ F := Int.le_trans (Int.mul_nonneg hq0 hq0) hF
  let D := (p-1)*(q-1)
  have hD0 : 0 ≤ D := Int.mul_nonneg (by omega) (by omega)
  have hgap := Int.mul_nonneg hp0 (show 0 ≤ q-p-2 by omega)
  have h1 : 2*q ≤ (p+2)*(q-p) := by grind
  have h2 : 4*q ≤ 5*(q-1) := by omega
  have h3 := Int.mul_nonneg hp0 (show 0 ≤ p-3 by omega)
  have h4 : 5*(p+2) ≤ 8*p*(p-1) := by grind
  have h5 := Int.mul_le_mul_of_nonneg_right h1 (show 0 ≤ 4*q by omega)
  have h6 := Int.mul_le_mul_of_nonneg_left h2 (show 0 ≤ (p+2)*(q-p) by exact Int.mul_nonneg (by omega) (by omega))
  have h7 := Int.mul_le_mul_of_nonneg_right h4 (show 0 ≤ (q-1)*(q-p) by exact Int.mul_nonneg (by omega) (by omega))
  have h8 : q*q ≤ p*D*(q-p) := by dsimp [D]; grind
  have h9 := Int.mul_le_mul_of_nonneg_left h8 hp0
  have h10 := Int.mul_le_mul_of_nonneg_right hE (show 0 ≤ D*(q-p) by exact Int.mul_nonneg hD0 (by omega))
  have h11 : p*q*q ≤ D*E*(q-p) := by grind
  have h12 := Int.mul_le_mul_of_nonneg_left hF hp0
  have h13 : (q-p)*F ≤ q*(F-p*q) := by grind
  have h14 := Int.mul_le_mul_of_nonneg_left h13 (Int.mul_nonneg hD0 hE0)
  have h15 := Int.mul_le_mul_of_nonneg_right h11 hF0
  have h16 : q*(p*q*F) ≤ q*(D*E*(F-p*q)) := by grind
  have h17 := Int.le_of_mul_le_mul_left h16 (show 0 < q by omega)
  have h18 : p*q*(D*E+F) ≤ D*E*F := by grind
  have h19 := Int.mul_le_mul_of_nonneg_right (show r ≤ D by dsimp [D]; omega) hE0
  have h20 := Int.mul_le_mul_of_nonneg_left (show r*E+F ≤ D*E+F by omega) (Int.mul_nonneg hp0 hq0)
  have h21 := congrArg (fun x : Int => x*(q*B)) hA
  have h22 := congrArg (fun x : Int => x*((p-1)*E)) hB
  have h23 : p*q*(A*B)=D*E*F := by dsimp [D]; grind
  have h24 : p*q*(r*E+F) ≤ p*q*(A*B) := by omega
  exact Int.le_of_mul_le_mul_left h24 (Int.mul_pos (by omega) (by omega))

#print axioms opposite_top
#print axioms pure_top_threshold
#print axioms separate_coefficients
#print axioms split_compare
#print axioms pure_top_all
#print axioms mixed_both
#print axioms deficit
#print axioms mixed_top_coeff
#print axioms same_block
#print axioms cover_payment
#print axioms common_top

end SmallSimpleProduct15
