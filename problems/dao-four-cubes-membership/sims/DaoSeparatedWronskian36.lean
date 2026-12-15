import Lean

namespace DaoSeparatedWronskian36

theorem dual_degree (r n b a d : Int) :
    r*(b+a)-n-(r-1)*(b+a+d)=b+a-n-(r-1)*d := by grind

theorem low_block (n r b a d m : Int) (h : b+d-r*m≤n-2) :
    b+a-n+d-r*m<a-1 := by omega

theorem wronskian_bound (n r b a d m dz e p u w h : Int)
    (he : e=b+a-n-(r-1)*d) (hp : p≤b+a-n+d-r*m) (hu : u≤e)
    (hd : dz≤d) (hdegree : u+r*dz=w+r*a)
    (hh : h≤p+w+a-1-(r-1)*dz) :
    h≤2*b-r*m+(3-r)*(a+d)-2*n-1 := by grind

theorem strict_exclusion (n r b a d m dz e p u w h : Int)
    (he : e=b+a-n-(r-1)*d) (hp : p≤b+a-n+d-r*m) (hu : u≤e)
    (hd : dz≤d) (hdegree : u+r*dz=w+r*a)
    (hh : h≤p+w+a-1-(r-1)*dz)
    (H : 2*b-r*m+(3-r)*(a+d)≤2*n) : h<0 := by
  have h1 := wronskian_bound n r b a d m dz e p u w h he hp hu hd hdegree hh
  omega

theorem monomial_gap (n r b a d m e p : Int)
    (he : e=b+a-n-(r-1)*d) (hp : p≤b+a-n+d-r*m)
    (h : 2*b-r*m+(2-r)*a+(3-r)*d≤2*n-1) : p+e+d-1<r*a-1 := by grind

theorem monomial_high (r a d vF vD : Int) (h : d≤(r-1)*a)
    (hvF : r*a≤vF) (hvD : vD≤d) : a-1<vF-vD := by grind

theorem equal_degree_low (n q : Int) (hn : 2≤n) :
    (n-1)*q+q-n*q≤n-2 := by grind

theorem equal_degree_strict_expression (n q : Int) :
    2*((n-1)*q)-n*q+(3-n)*(q+q)=(4-n)*q := by grind

theorem dimension_four (n q : Int) (hn : 4≤n) (hq : 0≤q) :
    (4-n)*q≤2*n := by
  have H := Int.mul_nonpos_of_nonpos_of_nonneg (show 4-n≤0 by omega) hq
  omega

theorem dimension_three (q : Int) (hq : q≤6) : (4-3)*q≤2*3 := by omega

theorem equal_degree_monomial_expression (n q : Int) :
    2*((n-1)*q)-n*q+(2-n)*q+(3-n)*q=(3-n)*q := by grind

theorem monomial_dimension_three_or_more (n q : Int) (hn : 3≤n) (hq : 0≤q) :
    (3-n)*q≤2*n-1 := by
  have H := Int.mul_nonpos_of_nonpos_of_nonneg (show 3-n≤0 by omega) hq
  omega

-- Equality of the ternary upper bound forces all individual degree bounds sharp.
theorem ternary_border (b a d m dz e p u w h : Int)
    (he : e=b+a-3-2*d) (hp : p≤b+a-3+d-3*m) (hu : u≤e)
    (hd : dz≤d) (hdegree : u+3*dz=w+3*a)
    (hh : h≤p+w+a-1-2*dz) (h0 : 0≤h) (H : 2*b-3*m≤7) :
    2*b-3*m=7 ∧ dz=d ∧ u=e ∧ p=b+a-3+d-3*m ∧ w=b-3+d-2*a ∧ h=0 := by omega

theorem border_infinity (b a d m : Int) : (b+a-3-2*d+3*d)-(b+a-3+d-3*m)=3*m := by omega

theorem equal_septics_range (a d e w : Int) (ha : 1≤a) (hd : 1≤d) (hD : d≤8)
    (he : e=11+a-2*d) (hw : w=11+d-2*a) (hW : 0≤w) :
    a≤9 ∧ d<21 ∧ e<21 ∧ w<21 := by omega

theorem large_degree_exists (a d e : Int) (ha : 1≤a) (hd : 1≤d)
    (he : e=11+a-2*d) : 1<d ∨ 1<e := by omega

theorem three_fibers (b r : Int) (hb : b=7) (hr : r≤2*b-2) : 3*b-r≥9 := by omega

theorem residue_quotient_degree (m M : Int) (hM : 2≤M) : 0≤m+M-2-m := by omega

#print axioms dual_degree
#print axioms low_block
#print axioms wronskian_bound
#print axioms strict_exclusion
#print axioms monomial_gap
#print axioms monomial_high
#print axioms equal_degree_low
#print axioms equal_degree_strict_expression
#print axioms dimension_four
#print axioms dimension_three
#print axioms equal_degree_monomial_expression
#print axioms monomial_dimension_three_or_more
#print axioms ternary_border
#print axioms border_infinity
#print axioms equal_septics_range
#print axioms large_degree_exists
#print axioms three_fibers
#print axioms residue_quotient_degree
end DaoSeparatedWronskian36
