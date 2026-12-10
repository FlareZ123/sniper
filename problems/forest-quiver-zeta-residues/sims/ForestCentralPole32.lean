import Std
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- All proper connected ideal exponents are below twice D in magnitude;
-- the one-source internal exponents lie strictly above D.
theorem central_geometry (M s B c d a b ai bj Beta D : Int)
    (hM : M=s+B+c) (hD : D=s+d) (hAB : a+b=D)
    (hc : 0<c) (hd : 0<d) (ha : d<a) (hb : d<b)
    (hB : B<=s) (hai : a<=ai) (hai' : ai<s)
    (hbj : b<=bj) (hbj' : bj<Beta) (hBeta : Beta<=B)
    (h2 : M<2*D) :
    D<M ∧ (D<M-s+ai ∧ M-s+ai<M) ∧
    (D<M-Beta+bj ∧ M-Beta+bj<M) ∧
    (D<=ai+bj ∧ ai+bj<M) ∧ (0<M-ai ∧ M-ai<M) ∧
    (0<M-bj ∧ M-bj<M) := by omega

theorem central_unique_min (a b ai bj D : Int)
    (hD : a+b=D) (ha : a<=ai) (hb : b<=bj) (h : ai+bj=D) :
    ai=a ∧ bj=b := by omega

-- Both endpoint collisions force the excluded full-order collision.
theorem two_endpoint_collision (M D a b : Int)
    (hD : D=a+b) (ha : a=M-D) (hb : b=M-D) : 2*M=3*D := by omega

-- The easy automatic noncollision regions.
theorem single_inner_mass_window (M s c d a b ai bj D : Int)
    (hM : M=2*s+c) (hD : D=s+d) (hc : d<=c) (hc' : c<2*d)
    (ha : ai<s) (hb : bj<s) : M<2*D ∧ ai<M-D ∧ bj<M-D := by omega

theorem longer_inner_mass_window (M s B B1 c d a b ai bj D : Int)
    (hM : M=s+B+c) (hD : D=s+d) (hAB : a+b=D)
    (hc : d<=c) (hc' : c<=s-B-B1+2*d)
    (hB : B1<=B) (hb : b<B1) (hai : a<=ai) (hbj : bj<B1)
    (h1 : 0<B1) : M<2*D ∧ M-D<ai ∧ bj<M-D := by omega

-- Primitive order f or 2f can occur above f/2 and below f only
-- in the second case with quotient exactly three, i.e. 2M=3D.
theorem support_order_f (f q : Int) (hf : 0<f) (hq : 0<q)
    (hlo : f*q<2*f) (hhi : f<f*q) : False := by
  have p := Int.mul_nonneg (show 0<=f by omega) (show 0<=q-1 by omega)
  have q2 : q<2 := by
    by_cases h : q<2
    · exact h
    · have hmul := Int.mul_nonneg (show 0<=f by omega) (show 0<=q-2 by omega)
      grind
  have q1 : q=1 := by omega
  subst q
  simp_all

theorem support_order_2f (f q : Int) (hf : 0<f) (hq : 0<q)
    (hlo : f*q<4*f) (hhi : 2*f<f*q) : q=3 := by
  have qlt : q<4 := by
    by_cases h : q<4
    · exact h
    · have hmul := Int.mul_nonneg (show 0<=f by omega) (show 0<=q-4 by omega)
      grind
  have qgt : 2<q := by
    by_cases h : 2<q
    · exact h
    · have hmul := Int.mul_nonneg (show 0<=f by omega) (show 0<=2-q by omega)
      grind
  omega

-- A nonprimitive factor of a cyclotomic value has order f*k/power;
-- above f/2 this requires k=2, power=3, quotient=1.
theorem support_imprimitive (f k power t q : Int)
    (hf : 0<f) (hk : 1<=k ∧ k<=2) (hp : 3<=power)
    (ht : 0<t) (hq : 0<q) (hord : power*t=k*f)
    (hlo : f*q<2*t) : k=2 ∧ power=3 ∧ q=1 := by
  have p := Int.mul_nonneg (show 0<=power-3 by omega) (show 0<=t by omega)
  have p2 := Int.mul_nonneg (show 0<=2-k by omega) (show 0<=f by omega)
  have qlt : q<2 := by
    by_cases h : q<2
    · exact h
    · have w := Int.mul_nonneg (show 0<=f by omega) (show 0<=q-2 by omega)
      grind
  have hq1 : q=1 := by omega
  subst q
  have hk2 : k=2 := by
    by_cases h : k=2
    · exact h
    · have h1 : k=1 := by omega
      subst k
      grind
  subst k
  have hp3 : power=3 := by
    by_cases h : power=3
    · exact h
    · have w := Int.mul_nonneg (show 0<=power-4 by omega) (show 0<=t by omega)
      grind
  exact ⟨rfl,hp3,rfl⟩

-- If primitive order six occurs, reduced quotient is one (the only
-- other candidate, two, is not coprime to six). For Q=1 the strict
-- f/2 < D/d < f/2+1 window leaves exactly f=11.
theorem order_six_exception (f q : Int) (hf : 5<=f) (hq : 1<=q)
    (hlo : f*q<12) (hhi : 12<(f+2)*q) (hnot : q≠2) :
    f=11 ∧ q=1 := by
  have qlt : q<3 := by
    by_cases h : q<3
    · exact h
    · have w := Int.mul_nonneg (show 0<=f-5 by omega) (show 0<=q by omega)
      grind
  have hq1 : q=1 := by omega
  subst q
  simp at hlo hhi
  omega

-- Interior mass excludes every scale whenever the coarsest remaining
-- mass quantum is at least half the total internal mass.
theorem interior_zero_charge (M d s f Q pPower : Int)
    (hM : M=f*d) (hd : 0<d) (hQ : 1<=Q) (hS : 2*Q*d<s)
    (hp : 0<pPower) (h : pPower*(f-2*Q-1)<=2*f) :
    pPower*(M-s-d)<2*M := by
  have a := Int.mul_nonneg (show 0<=d by omega) (show 0<=2*f-pPower*(f-2*Q-1) by omega)
  have b := Int.mul_pos hp (show 0<s-2*Q*d by omega)
  have ident : 2*M-pPower*(M-s-d) = d*(2*f-pPower*(f-2*Q-1))+pPower*(s-2*Q*d) := by
    rw [hM]
    grind
  omega

-- f=6, v_3(d)<=1 would give at most 2/6<1/2 in the terminal term.
theorem f6_two_scales : (2:Int)*2<6 := by decide
-- For v_3(d)=2 and s<7d/3, H_2<=1, H_3<=5 give 7/18<1/2.
theorem f6_three_scales : (2:Int)*(2*1+5)<18 := by decide

theorem f6_small_mass (d s : Int) (hd : 0<d) (h : 3*s<7*d) :
    9*(s-d)<2*(6*d) ∧ 27*(s-d)<6*(6*d) := by omega

#print axioms central_geometry
#print axioms central_unique_min
#print axioms two_endpoint_collision
#print axioms single_inner_mass_window
#print axioms longer_inner_mass_window
#print axioms support_order_f
#print axioms support_order_2f
#print axioms support_imprimitive
#print axioms order_six_exception
#print axioms interior_zero_charge
#print axioms f6_two_scales
#print axioms f6_three_scales
#print axioms f6_small_mass
