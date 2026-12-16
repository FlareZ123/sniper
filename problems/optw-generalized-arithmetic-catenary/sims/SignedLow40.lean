import Std

set_option linter.unusedSimpArgs false
set_option linter.unusedVariables false

namespace SignedLow40

/-- Integer ceiling division. -/
def ceilD (x k : Int) : Int := -((-x)/k)

theorem ceil_le_iff (x k m : Int) (hk : 0<k) : ceilD x k <= m ↔ x<=m*k := by
  unfold ceilD
  have H := Int.le_ediv_iff_mul_le (a := -m) (b := -x) hk
  rw [Int.neg_mul] at H
  omega

theorem ceil_bound (x k : Int) (hk : 0<k) : x<=ceilD x k*k :=
  (ceil_le_iff x k (ceilD x k) hk).1 (Int.le_refl _)

/-- Original compressed-state distance (not a surrogate cost). -/
def D (a h b k s m : Int) : Int :=
  max (max 0 (-m)) (max (ceilD (m-a*s) (k-1)) (ceilD (a*s-k*m) (k-1))) +
  max (max 0 (-b*s+h*m)) (max m (b*s-(h-1)*m))

/-- If the budget is at most h, a forward move cannot increase x=y-g*l. -/
theorem low_edge_nonincreasing (a h b k g s m N : Int)
    (hh : 0<h) (hs : 1<=s) (hb : b<h*g) (hN : N<=h)
    (edge : D a h b k s m <= N) : m<=g*s := by
  have hp : 0<=max (max 0 (-m)) (max (ceilD (m-a*s) (k-1)) (ceilD (a*s-k*m) (k-1))) := by omega
  unfold D at edge
  have hz : -b*s+h*m<=N := by omega
  by_cases hm : m<=g*s
  · exact hm
  · have hh1 := Int.mul_le_mul_of_nonneg_left (show g*s+1<=m by omega) (show 0<=h by omega)
    have hb1 := Int.mul_lt_mul_of_pos_right hb (show 0<s by omega)
    rw [Int.mul_add, Int.mul_one, ← Int.mul_assoc] at hh1
    rw [Int.neg_mul] at hz
    omega

/-- The transformed cost for s forward layers and j units of decreasing x. -/
def G (k rho g delta h s j : Int) : Int :=
  ceilD (rho*s+k*j) (k-1) +
  max (max 0 (delta*s-h*j)) (max (g*s-j) ((g-delta)*s+(h-1)*j))


theorem D_eq_G (a h b k rho g delta s j : Int)
    (hk : 2<=k) (hrho : 0<=rho) (hg : 0<=g) (hs : 0<=s) (hj : 0<=j)
    (ha : a=k*g+rho) (hd : delta=h*g-b) :
    D a h b k s (g*s-j)=G k rho g delta h s j := by
  have hp : 0<=rho*s+k*j := Int.add_nonneg (Int.mul_nonneg hrho hs) (Int.mul_nonneg (by omega) hj)
  have hk1 := show 0<k-1 by omega
  let C := ceilD (rho*s+k*j) (k-1)
  have hc : rho*s+k*j<=C*(k-1) := ceil_bound _ _ hk1
  have hC0 : 0<=C := by
    apply Int.le_of_mul_le_mul_right _ hk1
    rw [Int.zero_mul]
    omega
  have hg1 : g<=a := by
    have H := Int.mul_le_mul_of_nonneg_right (show 1<=k by omega) hg
    rw [Int.one_mul] at H
    omega
  have hm : g*s-j<=a*s := by have := Int.mul_le_mul_of_nonneg_right hg1 hs; omega
  have hab : a*s-k*(g*s-j)=rho*s+k*j := by
    rw [ha, Int.add_mul, Int.mul_sub, ← Int.mul_assoc]
    omega
  have hneg : -(g*s-j)<=C := by
    apply Int.le_of_mul_le_mul_right _ hk1
    have H0 := Int.mul_nonneg hg hs
    have H1 := Int.mul_le_mul_of_nonneg_right (show -(g*s-j)<=j by omega) (show 0<=k-1 by omega)
    have H2 := Int.mul_le_mul_of_nonneg_left (show k-1<=k by omega) hj
    rw [Int.mul_comm j k] at H2
    have hp0 := Int.mul_nonneg hrho hs
    omega
  have hleft : ceilD (g*s-j-a*s) (k-1)<=C := by
    apply (ceil_le_iff _ _ _ hk1).2
    omega
  have hz : -b*s+h*(g*s-j)=delta*s-h*j := by
    rw [hd, Int.sub_mul, Int.mul_sub, ← Int.mul_assoc, Int.neg_mul]
    omega
  have hz' : b*s-(h-1)*(g*s-j)=(g-delta)*s+(h-1)*j := by
    rw [hd, Int.sub_mul, Int.mul_sub, Int.sub_mul, Int.sub_mul, Int.one_mul, ← Int.mul_assoc]
    simp only [Int.sub_mul, Int.one_mul]
    omega
  unfold D G
  rw [hab, hz, hz']
  change max (max 0 (-(g*s-j))) (max (ceilD (g*s-j-a*s) (k-1)) C) + _ = C + _
  omega

/-- Integer formulation of the four scaled affine inequalities for G. -/
def scaledOK (k rho g delta h s j N : Int) : Prop :=
  rho*s+k*j <= (k-1)*N ∧
  (rho+(k-1)*delta)*s+(k-(k-1)*h)*j <= (k-1)*N ∧
  (rho+(k-1)*g)*s+(k-(k-1))*j <= (k-1)*N ∧
  (rho+(k-1)*(g-delta))*s+(k+(k-1)*(h-1))*j <= (k-1)*N

theorem G_iff_scaled (k rho g delta h s j N : Int) (hk : 2<=k) :
    G k rho g delta h s j<=N ↔ scaledOK k rho g delta h s j N := by
  let C := ceilD (rho*s+k*j) (k-1)
  have hk1 := show 0<k-1 by omega
  have H (z : Int) : C+z<=N ↔ rho*s+k*j<=(k-1)*N-(k-1)*z := by
    have H' := ceil_le_iff (rho*s+k*j) (k-1) (N-z) hk1
    change C<=N-z ↔ _ at H'
    rw [Int.sub_mul, Int.mul_comm N (k-1), Int.mul_comm z (k-1)] at H'
    omega
  have H0 := H 0
  have H1 := H (delta*s-h*j)
  have H2 := H (g*s-j)
  have H3 := H ((g-delta)*s+(h-1)*j)
  unfold G scaledOK
  change C+max (max 0 (delta*s-h*j)) (max (g*s-j) ((g-delta)*s+(h-1)*j))<=N ↔ _
  simp only [Int.zero_mul, Int.sub_zero, Int.mul_sub, Int.mul_add, Int.add_mul, Int.sub_mul, ← Int.mul_assoc] at H0 H1 H2 H3 ⊢
  omega

/-- The ceiling of rho/(k-1) plus max(g,delta) bounds all slopes. -/
def slopeBound (k rho g delta : Int) : Int := ceilD rho (k-1)+max g delta

theorem slopes_lower (k rho g delta : Int) (hk : 2<=k) (hrho : 0<=rho)
    (hg : 0<=g) (hd : 0<=delta) :
    -(k-1)*slopeBound k rho g delta<=rho ∧
    -(k-1)*slopeBound k rho g delta<=rho+(k-1)*delta ∧
    -(k-1)*slopeBound k rho g delta<=rho+(k-1)*g ∧
    -(k-1)*slopeBound k rho g delta<=rho+(k-1)*(g-delta) := by
  let c := ceilD rho (k-1)
  have hc : rho<=c*(k-1) := ceil_bound _ _ (by omega)
  have hc0 : 0<=c := by
    apply Int.le_of_mul_le_mul_right _ (show 0<k-1 by omega)
    rw [Int.zero_mul]
    omega
  have hH : 0<=c+max g delta := by omega
  have h1 := Int.mul_nonneg (show 0<=k-1 by omega) hH
  have h2 := Int.mul_nonneg (show 0<=k-1 by omega) hd
  have h3 := Int.mul_nonneg (show 0<=k-1 by omega) hg
  have h4 := Int.mul_le_mul_of_nonneg_left (show 0<=c+max g delta+g-delta by omega) (show 0<=k-1 by omega)
  simp only [Int.mul_sub, Int.mul_add, Int.mul_zero] at h4
  unfold slopeBound
  change -(k-1)*(c+max g delta)<=rho ∧
    -(k-1)*(c+max g delta)<=rho+(k-1)*delta ∧
    -(k-1)*(c+max g delta)<=rho+(k-1)*g ∧
    -(k-1)*(c+max g delta)<=rho+(k-1)*(g-delta)
  simp only [Int.neg_mul, Int.mul_add, Int.mul_sub] at *
  omega

/-- A scaled affine inequality stays true when dividing by j and rounding s down.
Only the lower slope bound is needed, because the error is nonnegative. -/
theorem round_affine_down (A B K j s u N H : Int)
    (hK : 0<K) (hj : 1<=j) (hH0 : 0<=H) (hH : H<=N)
    (hA : -K*H<=A) (err0 : 0<=s-j*u) (err1 : s-j*u<=j-1)
    (edge : A*s+B*j<=K*N) : A*u+B<=K*N := by
  have hp := Int.mul_le_mul_of_nonneg_left hH (show 0<=K by omega)
  have hAe : (-A)*(s-j*u)<=K*H*(s-j*u) := by
    apply Int.mul_le_mul_of_nonneg_right _ err0
    rw [Int.neg_mul] at hA
    omega
  have hKN : 0<=K*N := Int.mul_nonneg (by omega) (by omega)
  have he2 := Int.mul_le_mul_of_nonneg_right hp err0
  have he3 := Int.mul_le_mul_of_nonneg_left err1 hKN
  have he4 : (-A)*(s-j*u)<=K*N*(j-1) := by omega
  have Hsum : A*s+B*j+(-A)*(s-j*u)<=K*N+K*N*(j-1) := by omega
  have Hleft : A*s+B*j+(-A)*(s-j*u)=(A*u+B)*j := by
    simp only [Int.neg_mul, Int.mul_sub, Int.add_mul]
    rw [← Int.mul_assoc A j u, Int.mul_comm A j, Int.mul_assoc j A u, Int.mul_comm j (A*u)]
    omega
  have Hright : K*N+K*N*(j-1)=K*N*j := by rw [Int.mul_sub, Int.mul_one]; omega
  rw [Hleft,Hright] at Hsum
  exact Int.le_of_mul_le_mul_right Hsum (by omega)

theorem slopeBound_nonneg (k rho g delta : Int) (hk : 2<=k) (hrho : 0<=rho)
    (hg : 0<=g) (hd : 0<=delta) : 0<=slopeBound k rho g delta := by
  have hc := ceil_bound rho (k-1) (by omega)
  have hc0 : 0<=ceilD rho (k-1) := by
    apply Int.le_of_mul_le_mul_right _ (show 0<k-1 by omega)
    rw [Int.zero_mul]
    omega
  unfold slopeBound
  omega

theorem G_floor_round (k rho g delta h s j N : Int)
    (hk : 2<=k) (hrho : 0<=rho) (hg : 0<=g) (hd : 0<=delta)
    (hj : 1<=j) (hN : slopeBound k rho g delta<=N)
    (edge : G k rho g delta h s j<=N) : G k rho g delta h (s/j) 1<=N := by
  let K := k-1
  let H := slopeBound k rho g delta
  let u := s/j
  have hK : 0<K := by dsimp [K]; omega
  have hH : 0<=H := slopeBound_nonneg _ _ _ _ hk hrho hg hd
  have hdv := (Int.ediv_emod_unique (show 0<j by omega) (a:=s) (q:=s/j) (r:=s%j)).1 ⟨rfl,rfl⟩
  have he0 : 0<=s-j*u := by dsimp [u]; omega
  have he1 : s-j*u<=j-1 := by dsimp [u]; omega
  have hb := slopes_lower k rho g delta hk hrho hg hd
  have hE := (G_iff_scaled k rho g delta h s j N hk).1 edge
  have R (A B : Int) (hA : -K*H<=A) (hAB : A*s+B*j<=K*N) : A*u+B<=K*N :=
    round_affine_down A B K j s u N H hK hj hH hN hA he0 he1 hAB
  have H1 := R rho k hb.1 hE.1
  have H2 := R (rho+(k-1)*delta) (k-(k-1)*h) hb.2.1 hE.2.1
  have H3 := R (rho+(k-1)*g) (k-(k-1)) hb.2.2.1 hE.2.2.1
  have H4 := R (rho+(k-1)*(g-delta)) (k+(k-1)*(h-1)) hb.2.2.2 hE.2.2.2
  apply (G_iff_scaled k rho g delta h (s/j) 1 N hk).2
  unfold scaledOK
  change rho*u+k*1<=K*N ∧ _
  simp only [Int.mul_one]
  exact ⟨H1,H2,H3,H4⟩

theorem G_zero_one (k rho g delta h : Int) (hk : 2<=k) (hh : 1<=h) :
    G k rho g delta h 0 1=h+1 := by
  unfold G
  simp only [Int.mul_zero, Int.mul_one, Int.zero_add, Int.zero_sub]
  have h2 : ceilD k (k-1)<=2 := (ceil_le_iff _ _ _ (by omega)).2 (by omega)
  have h1 : ¬ ceilD k (k-1)<=1 := by
    intro H
    have H' := (ceil_le_iff _ _ _ (show 0<k-1 by omega)).1 H
    omega
  omega

theorem G_one_zero (k rho g delta h : Int) (hg : 0<=g) (hd : 0<=delta) :
    G k rho g delta h 1 0=slopeBound k rho g delta := by
  unfold G slopeBound
  simp only [Int.mul_zero, Int.mul_one, Int.add_zero, Int.sub_zero]
  omega

theorem G_low_round (k rho g delta h s j N : Int)
    (hk : 2<=k) (hrho : 0<=rho) (hg : 0<=g) (hd : 0<=delta)
    (hh : 1<=h) (hs : 0<=s) (hj : 1<=j)
    (hN : slopeBound k rho g delta<=N) (hN2 : N<=h)
    (edge : G k rho g delta h s j<=N) :
    1<=s/j ∧ G k rho g delta h (s/j) 1<=N := by
  have he := G_floor_round k rho g delta h s j N hk hrho hg hd hj hN edge
  refine ⟨?_,he⟩
  have h0 := Int.ediv_nonneg hs (show 0<=j by omega)
  by_cases hu : 1<=s/j
  · exact hu
  · have hh0 : s/j=0 := by omega
    rw [hh0,G_zero_one _ _ _ _ _ hk hh] at he
    omega

/-- The actual compressed-state inequalities in shifted coordinates. -/
def feasible (r q h k rho delta A l x : Int) : Prop :=
  0<=l ∧ r+rho*l<=k*x ∧ x<=r+A*l ∧ h*x+delta*l<=q

def lo (r A x : Int) : Int := max 0 (ceilD (x-r) A)
def hi (r q h k rho delta x : Int) : Int :=
  if rho=0 then (q-h*x)/delta else min ((k*x-r)/rho) ((q-h*x)/delta)

theorem column_iff (r q h k rho delta A l x : Int) (hA : 0<A) (hd : 0<delta)
    (hrho : 0<=rho) (hx : r<=k*x) :
    feasible r q h k rho delta A l x ↔ lo r A x<=l ∧ l<=hi r q h k rho delta x := by
  have he1 := ceil_le_iff (x-r) A l hA
  have he2 := Int.le_ediv_iff_mul_le (a:=l) (b:=q-h*x) hd
  rw [Int.mul_comm l A] at he1
  rw [Int.mul_comm l delta] at he2
  unfold feasible lo hi
  by_cases h0 : rho=0
  · simp [h0]
    omega
  · simp only [h0, ite_false]
    have he3 := Int.le_ediv_iff_mul_le (a:=l) (b:=k*x-r) (show 0<rho by omega)
    rw [Int.mul_comm l rho] at he3
    omega

theorem lo_monotone (r A x y : Int) (hA : 0<A) (hxy : x<=y) : lo r A x<=lo r A y := by
  have H := ceil_bound (y-r) A hA
  have H' := (ceil_le_iff (x-r) A (ceilD (y-r) A) hA).2 (by omega)
  unfold lo
  omega

theorem lo_increment (r A x : Int) (hA : 1<=A) : lo r A (x+1)<=lo r A x+1 := by
  have H := ceil_bound (x-r) A (by omega)
  have H' : x+1-r <= (ceilD (x-r) A+1)*A := by rw [Int.add_mul,Int.one_mul];omega
  have H'' := (ceil_le_iff (x+1-r) A (ceilD (x-r) A+1) (by omega)).2 H'
  unfold lo
  omega

theorem upper_floor_interp (C D E l x s j i : Int) (hC : 0<=C) (hj : 1<=j)
    (hi0 : 0<=i) (hi1 : i<=j)
    (left : C*l<=D*x+E) (right : C*(l+s)<=D*(x-j)+E) :
    C*(l+(i*s)/j)<=D*(x-i)+E := by
  have hleft := Int.mul_le_mul_of_nonneg_right left (show 0<=j-i by omega)
  have hright := Int.mul_le_mul_of_nonneg_right right hi0
  have hsum : (C*l)*(j-i)+(C*(l+s))*i <= (D*x+E)*(j-i)+(D*(x-j)+E)*i := by omega
  have hL : (C*l)*(j-i)+(C*(l+s))*i=C*l*j+C*(i*s) := by
    simp only [Int.mul_add,Int.add_mul,Int.mul_sub,← Int.mul_assoc]
    rw [Int.mul_right_comm C s i]
    omega
  have hR : (D*x+E)*(j-i)+(D*(x-j)+E)*i=(D*(x-i)+E)*j := by
    simp only [Int.mul_sub,Int.add_mul,← Int.mul_assoc]
    simp only [Int.sub_mul]
    rw [Int.mul_right_comm D j i]
    omega
  rw [hL,hR] at hsum
  have hfloor := Int.ediv_mul_le (i*s) (show j≠0 by omega)
  have hf := Int.mul_le_mul_of_nonneg_left hfloor hC
  rw [← Int.mul_assoc] at hf
  have hfin : C*(l+(i*s)/j)*j<=(D*(x-i)+E)*j := by
    simp only [Int.mul_add,Int.add_mul] at hsum ⊢
    omega
  exact Int.le_of_mul_le_mul_right hfin (by omega)

/-- A forward move spanning j columns supplies an adjacent-column displacement
u=floor(s/j) that is feasible at every crossed cut. -/
theorem rounded_step_capacity (r q h k rho delta A l x s j i : Int)
    (hA : 0<A) (hd : 0<delta) (hrho : 0<=rho) (hs : 0<=s) (hj : 1<=j)
    (hi0 : 1<=i) (hi1 : i<=j)
    (left : feasible r q h k rho delta A l x)
    (right : feasible r q h k rho delta A (l+s) (x-j)) :
    s/j <= hi r q h k rho delta (x-i)-lo r A (x-i+1) := by
  have hL : lo r A (x-i+1)<=l := by
    have H := lo_monotone r A (x-i+1) x hA (by omega)
    have H' : lo r A x<=l := by
      unfold lo
      have H'' := (ceil_le_iff (x-r) A l hA).2 (by rw [Int.mul_comm];have := left.2.2.1;omega)
      have := left.1
      omega
    omega
  have hW := upper_floor_interp rho k (-r) l x s j i hrho hj (by omega) hi1
    (by have := left.2.1;omega) (by have := right.2.1;omega)
  have hQ := upper_floor_interp delta (-h) q l x s j i (by omega) hj (by omega) hi1
    (by rw [Int.neg_mul];have := left.2.2.2;omega)
    (by rw [Int.neg_mul];have := right.2.2.2;omega)
  have hB : l+(i*s)/j<=hi r q h k rho delta (x-i) := by
    unfold hi
    rw [Int.neg_mul] at hQ
    have HB := (Int.le_ediv_iff_mul_le (a:=l+(i*s)/j) (b:=q-h*(x-i)) hd).2
      (by rw [Int.mul_comm];omega)
    by_cases hr : rho=0
    · simpa [hr] using HB
    · simp only [hr,ite_false]
      have HW := (Int.le_ediv_iff_mul_le (a:=l+(i*s)/j) (b:=k*(x-i)-r) (show 0<rho by omega)).2
        (by rw [Int.mul_comm];omega)
      omega
  have his : s<=i*s := by have H := Int.mul_le_mul_of_nonneg_right hi0 hs; simpa using H
  have hstep := Int.ediv_le_ediv (show 0<j by omega) his
  omega

/-- A low-threshold edge can be replaced at every crossed column cut by an
actual pair of feasible compressed states at that same threshold. -/
theorem low_move_replacement (a h b k rho g delta A r q l x s j i N : Int)
    (hk : 2<=k) (hrho : 0<=rho) (hg : 0<=g) (hd : 0<delta)
    (hh : 1<=h) (hs : 1<=s) (hj : 1<=j) (hA : 0<A)
    (ha : a=k*g+rho) (hdelta : delta=h*g-b)
    (hi0 : 1<=i) (hi1 : i<=j)
    (hN : slopeBound k rho g delta<=N) (hN2 : N<=h)
    (left : feasible r q h k rho delta A l x)
    (right : feasible r q h k rho delta A (l+s) (x-j))
    (edge : D a h b k s (g*s-j)<=N) :
    ∃ u : Int, 1<=u ∧ feasible r q h k rho delta A l (x-i+1) ∧
      feasible r q h k rho delta A (l+u) (x-i) ∧
      D a h b k u (g*u-1)<=N := by
  have hE := D_eq_G a h b k rho g delta s j hk hrho hg (by omega) (by omega) ha hdelta
  rw [hE] at edge
  have hround := G_low_round k rho g delta h s j N hk hrho hg (by omega) hh (by omega) hj hN hN2 edge
  let u := s/j
  have hu : 1<=u := hround.1
  have h0 := left.1
  have h1 := left.2.1
  have h2 := left.2.2.1
  have h3 := left.2.2.2
  have h4 := right.2.1
  have hs0 := Int.mul_nonneg hrho (show 0<=s by omega)
  have h5 := Int.mul_le_mul_of_nonneg_left (show x-j<=x-i+1 by omega) (show 0<=k by omega)
  have h6 := Int.mul_le_mul_of_nonneg_left (show x-i+1<=x by omega) (show 0<=h by omega)
  have h7 := Int.mul_nonneg (show 0<=A by omega) (show 0<=u by omega)
  have hW := upper_floor_interp rho k (-r) l x s j i hrho hj (by omega) hi1
    (by omega) (by omega)
  have hQ := upper_floor_interp delta (-h) q l x s j i (by omega) hj (by omega) hi1
    (by rw [Int.neg_mul]; omega) (by rw [Int.neg_mul]; have := right.2.2.2;omega)
  have his : s<=i*s := by have H := Int.mul_le_mul_of_nonneg_right hi0 (show 0<=s by omega); simpa using H
  have hstep := Int.ediv_le_ediv (show 0<j by omega) his
  have hWu := Int.mul_le_mul_of_nonneg_left (show l+u<=l+(i*s)/j by dsimp [u];omega) hrho
  have hQu := Int.mul_le_mul_of_nonneg_left (show l+u<=l+(i*s)/j by dsimp [u];omega) (show 0<=delta by omega)
  have H := D_eq_G a h b k rho g delta u 1 hk hrho hg (by omega) (by omega) ha hdelta
  refine ⟨u,hu,?_,?_,?_⟩
  · unfold feasible
    simp only [Int.mul_add,Int.mul_sub,Int.mul_one] at h4 h5 h6 hs0 ⊢
    omega
  · unfold feasible
    simp only [Int.mul_add,Int.neg_mul] at hW hQ hWu hQu ⊢
    omega
  · rw [H]
    exact hround.2

theorem interval_difference (A B C D u : Int) (hAB : A<=B) (hCD : C<=D)
    (hu1 : C-B<=u) (hu2 : u<=D-A) :
    ∃ l : Int, A<=l ∧ l<=B ∧ C<=l+u ∧ l+u<=D := by
  refine ⟨max A (C-u), ?_⟩
  omega

theorem min_envelope (F G : Int → Int) (lo hi x : Int)
    (hx : lo<=x ∧ x<=hi)
    (finc : ∀ a b, a<=b → F a<=F b)
    (gdec : ∀ a b, a<=b → G b<=G a) :
    min (min (F lo) (G lo)) (min (F hi) (G hi)) <= min (F x) (G x) := by
  have H1 := finc lo x hx.1
  have H2 := gdec x hi hx.2
  omega

end SignedLow40

#print axioms SignedLow40.low_edge_nonincreasing
#print axioms SignedLow40.D_eq_G
#print axioms SignedLow40.G_iff_scaled
#print axioms SignedLow40.slopes_lower
#print axioms SignedLow40.round_affine_down
#print axioms SignedLow40.G_floor_round
#print axioms SignedLow40.G_zero_one
#print axioms SignedLow40.G_one_zero
#print axioms SignedLow40.G_low_round

#print axioms SignedLow40.column_iff
#print axioms SignedLow40.lo_monotone
#print axioms SignedLow40.lo_increment
#print axioms SignedLow40.upper_floor_interp
#print axioms SignedLow40.rounded_step_capacity
#print axioms SignedLow40.interval_difference
#print axioms SignedLow40.min_envelope

#print axioms SignedLow40.low_move_replacement
