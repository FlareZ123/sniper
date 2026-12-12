import Lean

theorem incidence_identity (c h q : Int) :
 (q+1)*(c-h+q)-2*(c+q) = (q-1)*(c+q)-(q+1)*h := by grind

theorem incidence_shadow_bound (e c h q a X : Int)
 (he : 0 < e) (hq : 2 <= q) (hX : 0 <= X)
 (hshadow : (c+q)*e <= (q+1)*a)
 (hinc : X=(c-h+q)*e-2*a) :
 (q+1)*h <= (q-1)*(c+q) := by
 have hp : 0 <= q+1 := by omega
 have hmul := Int.mul_nonneg hp hX
 have hi : ((q-1)*(c+q)-(q+1)*h)*e = (q+1)*X + 2*((q+1)*a-(c+q)*e) := by grind
 have hh : 0 <= ((q-1)*(c+q)-(q+1)*h)*e := by omega
 by_cases hb : (q+1)*h <= (q-1)*(c+q)
 · exact hb
 · have hn : (q-1)*(c+q)-(q+1)*h < 0 := by omega
   have hbad := Int.mul_neg_of_neg_of_pos hn he
   omega

theorem incidence_shadow_strict (e c h q a X : Int)
 (he : 0 < e) (hq : 2 <= q) (hX : 0 < X)
 (hshadow : (c+q)*e <= (q+1)*a)
 (hinc : X=(c-h+q)*e-2*a) :
 (q+1)*h < (q-1)*(c+q) := by
 have hp : 0 < q+1 := by omega
 have hmul := Int.mul_pos hp hX
 have hi : ((q-1)*(c+q)-(q+1)*h)*e = (q+1)*X + 2*((q+1)*a-(c+q)*e) := by grind
 have hh : 0 < ((q-1)*(c+q)-(q+1)*h)*e := by omega
 by_cases hb : (q+1)*h < (q-1)*(c+q)
 · exact hb
 · have hn : (q-1)*(c+q)-(q+1)*h <= 0 := by omega
   have hbad := Int.mul_nonpos_of_nonpos_of_nonneg hn (Int.le_of_lt he)
   omega

theorem incidence_equality (e c h q a X : Int)
 (he : 0 < e) (hq : 2 <= q) (hX : 0 <= X)
 (hshadow : (c+q)*e <= (q+1)*a)
 (hinc : X=(c-h+q)*e-2*a)
 (heq : (q+1)*h = (q-1)*(c+q)) :
 X=0 ∧ (c+q)*e = (q+1)*a := by
 have hp : 0 < q+1 := by omega
 have hh : (q+1)*X+2*((q+1)*a-(c+q)*e)=0 := by grind
 have h1 := Int.mul_nonneg (Int.le_of_lt hp) hX
 have hz : (q+1)*X=0 := by omega
 have hzero : X=0 := by
  by_cases hne : X=0
  · exact hne
  · have hpos : 0 < X := by omega
    have hbad := Int.mul_pos hp hpos
    omega
 exact ⟨hzero, by omega⟩

theorem cubic_ratio_cap (q c h r g : Int) (hq : 2 <= q)
 (hbound : (q+1)*h <= (q-1)*(c+q))
 (hr : 3*c+2*q-1 <= r+1)
 (hg : g+2 <= 3*(c+h)+2) :
 (q+1)*(g+2) + (q+1)*(q-2) <= 2*q*(r+1) := by
 have hq1 : 0 <= q+1 := by omega
 have hq2 : 0 <= 2*q := by omega
 have hx := Int.mul_le_mul_of_nonneg_left hg hq1
 have hy := Int.mul_le_mul_of_nonneg_left hr hq2
 grind

theorem qthree_equality_bipartite (h c n : Int)
 (hh : 3 <= h) (hc : c = 2*h-3) (hn : n=h+c)
 (ha : n-1=2*(h-1)) : False := by omega

theorem qthree_equality_pentagon (h c n t : Int)
 (hc : c=2*h-3) (hn : n=h+c)
 (ha : n-1=5*t) (hb : h-1=2*t) : h=3 ∧ c=3 ∧ n=6 ∧ t=1 := by omega

#print axioms incidence_identity
#print axioms incidence_shadow_bound
#print axioms incidence_shadow_strict
#print axioms incidence_equality
#print axioms cubic_ratio_cap
#print axioms qthree_equality_bipartite
#print axioms qthree_equality_pentagon
