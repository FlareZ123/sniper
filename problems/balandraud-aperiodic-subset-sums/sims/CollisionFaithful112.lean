import Std
namespace CollisionFaithful112

private theorem sq_nonneg (x : Int) : 0 <= x*x := by
  by_cases hx : 0 <= x
  · exact Int.mul_nonneg hx hx
  · have h : 0 <= -x := by omega
    have hp := Int.mul_nonneg h h
    grind

private theorem sq_mono (x y : Int) (hx : 0 <= x) (hxy : x <= y) :
    x*x <= y*y := by
  have hp := Int.mul_nonneg (show 0 <= y-x by omega) (show 0 <= y+x by omega)
  grind

private theorem sq_strict (x y : Int) (hx : 0 <= x) (hxy : x < y) :
    x*x < y*y := by
  have hp := Int.mul_pos (show 0 < y-x by omega) (show 0 < y+x by omega)
  grind

def F (m : Int) : Int := 1 + (m+1)*(m+1)/4

theorem F_bounds (m : Int) : m*m+2*m+4 <= 4*F m ∧ 4*F m <= m*m+2*m+5 := by
  unfold F
  let k := m/2
  have hk : m=2*k ∨ m=2*k+1 := by omega
  rcases hk with h|h
  · have e : (m+1)*(m+1)=4*(k*k+k)+1 := by rw [h]; grind
    have e2 : m*m+2*m=4*(k*k+k) := by rw [h]; grind
    omega
  · have e : (m+1)*(m+1)=4*(k*k+2*k+1) := by rw [h]; grind
    have e2 : m*m+2*m=4*(k*k+2*k+1)-1 := by rw [h]; grind
    omega

theorem origin_square (a h : Int) (hf : F a < h) : (a+1)*(a+1) < 4*h := by
  unfold F at hf
  omega

private theorem origin_small (a h m : Int) (hm : 4096 <= m) (hh : h <= m)
    (_ha : 0 <= a) (hf : F a < h) : 8*a <= m := by
  have hs := origin_square a h hf
  by_cases hn : 8*a <= m
  · exact hn
  · have hs2 := sq_strict m (8*(a+1)) (by omega) (by omega)
    have he : (8*(a+1))*(8*(a+1)) = 64*((a+1)*(a+1)) := by grind
    have hm2 := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= m by omega)
    have he2 : (m-4096)*m = m*m-4096*m := by grind
    omega

/-- An odd full-fibre virtual extraction of cost two cannot have a lifted
    period of order 7 <= h <= m. -/
theorem virtual_small_lift (m h a c : Int) (hm : 4096 <= m)
    (hh : 7 <= h) (hhm : h <= m) (ha : 0 <= a) (hf : F a < h)
    (hc : m-a-2 <= c) : m*m+2*m+5 <= c*c+2*h*c+4*h := by
  have ha8 := origin_small a h m hm hhm ha hf
  have hca : 0 <= m-a-2 := by omega
  have hc2 := sq_mono (m-a-2) c hca hc
  have hhc := Int.mul_nonneg (show 0 <= 2*h by omega) (show 0 <= c-(m-a-2) by omega)
  have ehe : (m-a-2)*(m-a-2)+2*h*(m-a-2)+4*h-(m*m+2*m+5)
      = 2*m*(h-a-3)+(a+2)*(a+2)-2*h*a-5 := by grind
  have hsqa := sq_nonneg (a+2)
  by_cases h16 : 16 <= h
  · have hs := origin_square a h hf
    have ha2 : 2*(a+1) <= h := by
      by_cases hn : 2*(a+1) <= h
      · exact hn
      · have hp := sq_strict h (2*(a+1)) (by omega) (by omega)
        have hsq := Int.mul_nonneg (show 0 <= h-16 by omega) (show 0 <= h by omega)
        have eq1 : (2*(a+1))*(2*(a+1))=4*((a+1)*(a+1)) := by grind
        have eq2 : (h-16)*h=h*h-16*h := by grind
        omega
    have hpos := Int.mul_nonneg (show 0 <= 4*(h-a-3)-h by omega) (show 0 <= m by omega)
    have hneg := Int.mul_nonneg (show 0 <= m-8*a by omega) (show 0 <= h by omega)
    have hmH := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= h by omega)
    grind
  · have hs := origin_square a h hf
    have ha7 : a <= 6 := by
      by_cases hn : a<=6
      · exact hn
      · have hp := sq_mono 8 (a+1) (by decide) (by omega)
        omega
    have hsma : h-a-3 >= 1 := by
      have cases : a=0 ∨ a=1 ∨ a=2 ∨ a=3 ∨ a=4 ∨ a=5 ∨ a=6 := by omega
      rcases cases with h0|h1|h2|h3|h4|h5|h6 <;> subst a <;> simp [F] at hf <;> omega
    have hpos := Int.mul_nonneg (show 0 <= h-a-4 by omega) (show 0 <= m by omega)
    have hneg := Int.mul_nonneg (show 0 <= 6-a by omega) (show 0 <= h by omega)
    grind

private theorem scaled_square_contradiction (x y : Int) (_hx : 0 <= x) (hy : 0 <= y)
    (hxy : x*x < y*y) : x < y := by
  by_cases hn : x < y
  · exact hn
  · have hp := sq_mono y x hy (by omega)
    omega

/-- A cost-two virtual extraction cannot have a lifted period of order > m. -/
theorem virtual_large_lift (m q a c : Int) (hm : 4096 <= m) (hq : 2 <= q)
    (hqm : 2*q <= m+4) (ha : 0 <= a)
    (hs : q*((a+1)*(a+1)) < (m+2)*(m+2)) (hc : m-a-2 <= c) : q < c+1 := by
  have hsq := sq_nonneg (a+1)
  by_cases hq8 : 8*q <= m
  · have h34 : 4*(a+1) < 3*(m+2) := by
      have hp := Int.mul_nonneg (show 0 <= q-2 by omega) hsq
      have hy : 2*((a+1)*(a+1)) < (m+2)*(m+2) := by grind
      have hxy : (4*(a+1))*(4*(a+1)) < (3*(m+2))*(3*(m+2)) := by
        have hz := sq_nonneg (m+2)
        grind
      exact scaled_square_contradiction _ _ (by omega) (by omega) hxy
    omega
  · have hq64 : 64 <= q := by omega
    have hp := Int.mul_nonneg (show 0 <= q-64 by omega) hsq
    have hxy : (8*(a+1))*(8*(a+1)) < (m+2)*(m+2) := by grind
    have hh := scaled_square_contradiction _ _ (by omega) (by omega) hxy
    omega

/-- Optimized rank-one extraction budget in the small lifted-period regime. -/
theorem optimized_small_lift (m h a c r L : Int) (hm : 4096 <= m)
    (hh : 2 <= h) (hhm : h <= m) (ha : 0 <= a) (hf : F a < h)
    (hcap : 2*(a+1) <= h) (hr : m <= 2*r) (hr2 : 2*L <= r*r)
    (hc : r+8-a <= c) : 2*L <= c*c+h*c+2*h := by
  have ha8 := origin_small a h m hm hhm ha hf
  have h0 : 0 <= r+8-a := by omega
  have hp := sq_mono (r+8-a) c h0 hc
  have hh1 := Int.mul_nonneg (show 0 <= h by omega) (show 0 <= c-(r+8-a) by omega)
  have hh2 := Int.mul_nonneg h0 (show 0 <= h-2*(a+1) by omega)
  have hs := origin_square a h hf
  have hn := sq_nonneg a
  have eq1 : (r+8-a)*(r+8-a)+2*(a+1)*(r+8-a) = (r+8)*(r+8)+2*(r+8)-a*a-2*a := by grind
  have eq2 : (r+8)*(r+8)=r*r+16*r+64 := by grind
  grind

/-- Optimized rank-one budget, large lifted period of index >= 3. -/
theorem optimized_large_lift (m q a c r : Int) (hm : 4096 <= m)
    (hq : 3 <= q) (hqm : 3*q <= m) (ha : 0 <= a) (hr : 0 <= r)
    (hr2 : (m+2)*(m+2) <= 3*(r*r))
    (hs : q*((a+1)*(a+1)) < (m+2)*(m+2)) (hc : r+8-a <= c) : q <= c+1 := by
  have hsq := sq_nonneg (a+1)
  have hr16 : 9*m <= 16*r := by
    by_cases hn : 9*m <= 16*r
    · exact hn
    · have hp := sq_strict (16*r) (9*m) (by omega) (by omega)
      have hm0 := sq_nonneg m
      grind
  by_cases hq3 : q=3
  · subst q
    have hxy : (a+1)*(a+1) < r*r := by omega
    have hlt := scaled_square_contradiction _ _ (by omega) hr hxy
    omega
  · by_cases hq16 : 16*q <= m
    · have hp := Int.mul_nonneg (show 0 <= q-4 by omega) hsq
      have hxy : (2*(a+1))*(2*(a+1)) < (m+2)*(m+2) := by grind
      have ha2 := scaled_square_contradiction _ _ (by omega) (by omega) hxy
      omega
    · have hp := Int.mul_nonneg (show 0 <= q-256 by omega) hsq
      have hxy : (16*(a+1))*(16*(a+1)) < (m+2)*(m+2) := by grind
      have ha16 := scaled_square_contradiction _ _ (by omega) (by omega) hxy
      omega

/-- The order bound from the A116 defect estimate when at least 80
    singleton sign-orbits are present. -/
theorem asymmetry_order (m M N s u g delta : Int) (hm : 4096 <= m)
    (hu : 80 <= u) (hus : u <= m) (hms : 2*s=m+u) (hgs : u+3 <= 2*(g+1))
    (hd : 0 <= delta) (hdef : 4*(g+1)*delta <= 11*s*s)
    (hN : N < F m) (hM : M=N+delta) : 3*M <= m*m := by
  have hs : 0 <= s := by omega
  have hs2 := sq_mono s m hs (by omega)
  have hp := Int.mul_nonneg (show 0 <= 4*(g+1)-166 by omega) hd
  have hD : 166*delta <= 11*m*m := by grind
  have hF := (F_bounds m).2
  have hsmall := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= m by omega)
  grind

/-- Exact weight identity for the first t=kg+r word-ball slots. -/
theorem word_weight (g k r : Int) :
    (2*(k*g+r)+g)*(2*(k*g+r)+g)-4*g*(g*k*(k+1)+2*r*(k+1))=(g-2*r)*(g-2*r) := by grind

/-- Balanced index-two support gives at least the same boundary estimate
    at the large-support stage. -/
theorem balanced_compare (z g : Int) (_hz : 0 <= z) (hg : 2 <= g) (hgz : g <= 2*z) :
    2*(2*z+g-2)*(2*z+g-2) <= (4*z+g-2)*(4*z+g-2) := by
  have h := sq_mono (g-2) (2*z) (by omega) (by omega)
  have hp := sq_nonneg (2*z)
  grind

/-- Exact floor gain: ell=floor(u/4) is affordable, and every early slot
    contributes at least u/2 in the singleton envelope. -/
theorem asym_gain (m u b k ell : Int) (_hm : 0 <= m) (hu : 80 <= u) (hum : u <= m)
    (hb : m <= 4*b) (hk : k <= 2) (hell : ell=u/4) :
    ell <= b ∧ u <= 8*ell ∧ u <= 2*(u-k-ell) ∧ u*u <= 16*ell*(u-k-ell) := by
  have he1 : ell<=b := by omega
  have he2 : u<=8*ell := by omega
  have he3 : u<=2*(u-k-ell) := by omega
  have hp := Int.mul_nonneg (show 0 <= 8*ell-u by omega) (show 0 <= u by omega)
  have hq := Int.mul_nonneg (show 0 <= 2*(u-k-ell)-u by omega) (show 0 <= 8*ell by omega)
  have hr := Int.mul_nonneg (show 0 <= ell by omega) (show 0 <= u-k-ell by omega)
  grind

/-- Exact budget from the least integer square root of 4F(m)-2M. -/
theorem budget_bounds (m M r : Int) (hm : 4096 <= m) (hMlo : m*m < 4*M)
    (hMhi : 3*M <= m*m) (hr : 0 <= r)
    (hr2 : 4*F m-2*M <= r*r) (hrmin : (r-1)*(r-1) < 4*F m-2*M) :
    m <= 2*r ∧ (m+2)*(m+2) <= 3*r*r ∧ 4*(r+8)<=3*m ∧
      (r+8)*(r+8) <= 4*F m-2*M+18*m+81 := by
  have hF := F_bounds m
  have hm0 := sq_nonneg m
  have h1 : m<=2*r := by
    by_cases hn : m<=2*r
    · exact hn
    · have hp := sq_strict (2*r) m (by omega) (by omega)
      grind
  have h2 : (m+2)*(m+2) <= 3*r*r := by grind
  have h3 : 4*(r+8)<=3*m := by
    by_cases hn : 4*(r+8)<=3*m
    · exact hn
    · have hh : 11*m <= 15*(r-1) := by omega
      have hp := sq_mono (11*m) (15*(r-1)) (by omega) hh
      have hq := Int.mul_nonneg (show 0 <= m-4096 by omega) (show 0 <= m by omega)
      grind
  have h4 : r-1 <= m := by omega
  have he : (r+8)*(r+8)=(r-1)*(r-1)+18*(r-1)+81 := by grind
  omega

/-- The order-dependent budget loses at most 6m from the ideal half-group
    growth before the signed-envelope singleton gain is counted. -/
theorem budget_payment (m M r : Int) (hm : 4096 <= m)
    (h : (r+8)*(r+8) <= 4*F m-2*M+18*m+81) :
    2*M-24*m <= m*m-(r+8)*(r+8) := by
  have hf := (F_bounds m).2
  omega

/-- The rank-one, at-most-five HP kernel defect bound. -/
theorem refined_defect (s b : Int) (hs : 1 <= s)
    (h : 16*(s+1)*b*(b-1) <= (s-1)*((4*b+2*s+4)*(4*b+2*s+4)+16*(s+1))) :
    2*b < s*s+3*s := by
  by_cases hn : 2*b < s*s+3*s
  · exact hn
  · let t := 2*b-s*s-3*s
    have ht : 0<=t := by omega
    have hs2 := sq_nonneg s
    have ht2 := sq_nonneg t
    have hs3 := Int.mul_nonneg (show 0<=s by omega) hs2
    have hpos := Int.mul_nonneg ht (show 0<=8*(s*s)+32*s+8 by omega)
    have he : 16*(s+1)*b*(b-1)-(s-1)*((4*b+2*s+4)*(4*b+2*s+4)+16*(s+1))
        = 4*s*s*s+4*s*s+24*s+8*t*t+t*(8*s*s+32*s+8)+32 := by dsimp [t]; grind
    grind

#print axioms F_bounds
#print axioms origin_square
#print axioms virtual_small_lift
#print axioms virtual_large_lift
#print axioms optimized_small_lift
#print axioms optimized_large_lift
#print axioms asymmetry_order
#print axioms word_weight
#print axioms balanced_compare
#print axioms asym_gain
#print axioms budget_bounds
#print axioms budget_payment
#print axioms refined_defect
end CollisionFaithful112
