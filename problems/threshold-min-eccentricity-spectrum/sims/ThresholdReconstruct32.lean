import Std

set_option maxHeartbeats 0
set_option maxRecDepth 100000
namespace ThresholdReconstruct32

abbrev State := Int × Int

def I (k x : Int) (p : State) : State := (x*p.1,k*p.1+x*p.2)
def D (k x : Int) (p : State) : State := ((x+1)*p.1-k*p.2,(x+1)*p.2)
def border (t x : Int) (p : State) : Int := (4*x+2-t)*p.1-t*p.2

def F4 (a b c d t x : Int) : Int := border t x (D d x (I c x (D b x (I a x (1,1)))))
def F5 (a b c d e t x : Int) : Int := border t x (D e x (I d x (D c x (I b x (D a x (1,1))))))

-- The z=x(x+1) expressions are exact for the run transfer matrices.
def form4 (U W L M J K E t x : Int) : Int :=
  let z := x*(x+1)
  let A := z*z-M*z+J
  let B := W*z-K
  let C := z*z-L*z
  let R := U*z-E
  x*(4*A+(t+2)*B-t*R)+(2-t)*A-4*z*B-t*C-t*R

def form5 (U W L M B T K J a t x : Int) : Int :=
  let z := x*(x+1)
  let A := z*z-M*z+K
  let P := W*z*z-T*z+B
  let C := z*z-L*z+a*J
  let R := U*z-J
  (x+1)*((2-t)*A-4*P-t*C-t*R)+4*z*A+(t+2)*P-t*z*R

theorem four_expansion (a b c d t x : Int) : F4 a b c d t x =
  form4 (a+c) (b+d) (b*c) (a*(b+d)+c*d) (a*b*c*d) (b*c*d) (a*b*c) t x := by
  unfold F4 border I D form4
  grind

theorem five_expansion (a b c d e t x : Int) : F5 a b c d e t x =
  form5 (b+d) (a+c+e) (a*(b+d)+c*d) (b*(c+e)+d*e)
    (a*b*c*d*e) (a*(b*(c+e)+d*e)+c*d*e) (b*c*d*e) (b*c*d) a t x := by
  unfold F5 border I D form5
  grind

-- A polynomial y(Az+B)+Cz+D vanishes identically only when all four
-- coefficients vanish; four literal integer points suffice.
theorem four_points (A B C D : Int)
    (h : ∀ x : Int, (x+1)*(A*(x*(x+1))+B)+C*(x*(x+1))+D=0) :
    A=0 ∧ B=0 ∧ C=0 ∧ D=0 := by
  have h0 := h 0
  have h1 := h (-1)
  have h2 := h 1
  have h3 := h (-2)
  simp at h0 h1 h2 h3
  omega

theorem form4_recover_K (U W L M J K E J' K' E' t : Int)
    (h : ∀ x : Int, form4 U W L M J K E t x = form4 U W L M J' K' E' t x) : K=K' := by
  let B := 4*(J-J')-(t+2)*(K-K')+t*(E-E')
  let C := 4*(K-K')
  let E0 := (2-t)*(J-J')+t*(E-E')-B
  have hd : ∀ x : Int, (x+1)*(0*(x*(x+1))+B)+C*(x*(x+1))+E0=0 := by
    intro x
    have hx := h x
    unfold form4 at hx
    dsimp [B,C,E0]
    grind
  have he := (four_points 0 B C E0 hd).2.2.1
  dsimp [C] at he
  omega

theorem recover_four (a b c d a' b' c' d' t : Int)
    (hb : 0<b) (hc : 0<c)
    (hU : a+c=a'+c') (hW : b+d=b'+d')
    (hM : a*(b+d)+c*d=a'*(b'+d')+c'*d')
    (hF : ∀ x : Int, F4 a b c d t x=F4 a' b' c' d' t x) :
    a=a' ∧ b=b' ∧ c=c' ∧ d=d' := by
  have hL : b*c=b'*c' := by grind
  have hform : ∀ x : Int, form4 (a+c) (b+d) (b*c) (a*(b+d)+c*d)
      (a*b*c*d) (b*c*d) (a*b*c) t x =
      form4 (a+c) (b+d) (b*c) (a*(b+d)+c*d)
      (a'*b'*c'*d') (b'*c'*d') (a'*b'*c') t x := by
    intro x
    have h := hF x
    rw [four_expansion, four_expansion, ← hM, ← hU, ← hW] at h
    rw [← hL] at h
    simpa only [← hL] using h
  have hK := form4_recover_K _ _ _ _ _ _ _ _ _ _ _ hform
  rw [← hL] at hK
  have hd := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (Int.mul_pos hb hc)) hK
  have hb' : b=b' := by omega
  have hcc : b*c=b*c' := by simpa only [← hb'] using hL
  have hc' := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt hb) hcc
  exact ⟨by omega,hb',hc',hd⟩

-- For five runs the spectrum fixes the following three further invariants.
theorem form5_extract (U W L M B T K J a T' K' J' a' t : Int)
    (h : ∀ x : Int, form5 U W L M B T K J a t x =
      form5 U W L M B T' K' J' a' t x) :
    T=T' ∧ 4*K+t*J=4*K'+t*J' ∧
      (2-t)*K-t*(a-1)*J=(2-t)*K'-t*(a'-1)*J' := by
  let A := 4*(T-T')
  let B0 := (2-t)*(K-K')-t*((a-1)*J-(a'-1)*J')
  let C := 4*(K-K')-(t+2)*(T-T')+t*(J-J')
  have hz : ∀ x : Int, (x+1)*(A*(x*(x+1))+B0)+C*(x*(x+1))+0=0 := by
    intro x
    have hx := h x
    unfold form5 at hx
    dsimp [A,B0,C]
    grind
  obtain ⟨ha,hb,hc,_⟩ := four_points A B0 C 0 hz
  have hT : T=T' := by dsimp [A] at ha; omega
  refine ⟨hT,?_,?_⟩
  · dsimp [C] at hc; rw [hT] at hc; grind
  · dsimp [B0] at hb; grind

-- If the two different first clique sizes survived the inverse equations,
-- the last sizes would have to move in the opposite direction by more.
theorem endpoint_order (a a' e e' J J' t H : Int)
    (ha : 1<a) (haa : a<a') (he : 0<e) (he' : 0<e')
    (hJ : 0<J) (hJ' : 0<J') (ht : 0<t)
    (hH : H=(4*e+t)*J) (hH' : H=(4*e'+t)*J')
    (hprod : a*e*J=a'*e'*J')
    (hY : (t+2)*e*J+(a-1)*H=(t+2)*e'*J'+(a'-1)*H) :
    a'*e'<a*e ∧ a'-a<e-e' := by
  have hd : 0<a'-a := by omega
  have hmul : (a'-a)*(a'*H-(t+2)*e*J)=0 := by grind
  have hmul' : (a'-a)*(a*H-(t+2)*e'*J')=0 := by grind
  have hc : a'*H=(t+2)*e*J := by
    have h := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt hd) (by simpa using hmul : (a'-a)*(a'*H-(t+2)*e*J)=(a'-a)*0)
    omega
  have hc' : a*H=(t+2)*e'*J' := by
    have h := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt hd) (by simpa using hmul' : (a'-a)*(a*H-(t+2)*e'*J')=(a'-a)*0)
    omega
  have heq : J*(a'*(4*e+t)-(t+2)*e)=0 := by grind
  have heq' : J'*(a*(4*e'+t)-(t+2)*e')=0 := by grind
  have heq1 : e*(t+2-4*a')=t*a' := by
    have h := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt hJ) (by simpa using heq : J*(a'*(4*e+t)-(t+2)*e)=J*0)
    grind
  have heq2 : e'*(t+2-4*a)=t*a := by
    have h := Int.eq_of_mul_eq_mul_left (Int.ne_of_gt hJ') (by simpa using heq' : J'*(a*(4*e'+t)-(t+2)*e')=J'*0)
    grind
  have hpos : 0<t+2-4*a' := Int.pos_of_mul_pos_right (by rw [heq1]; exact Int.mul_pos ht (by omega)) he
  have hpos2 : 0<4*(a'-a)*a'*e' := Int.mul_pos (Int.mul_pos (Int.mul_pos (by decide) hd) (by omega)) he'
  have hi : (t+2-4*a')*(a*e-a'*e')=4*(a'-a)*a'*e' := by grind
  have hgt : 0<a*e-a'*e' := Int.pos_of_mul_pos_right (hi.symm ▸ hpos2) hpos
  have hj : t*(e'-a)=(4*a-2)*e' := by grind
  have hgt' : 0<e'-a := Int.pos_of_mul_pos_right (hj.symm ▸ Int.mul_pos (by omega) he') ht
  have hp : 0<(a'-a)*(e'-a) := Int.mul_pos hd hgt'
  have hsum : a*((e-e')-(a'-a))=(a*e-a'*e')+(a'-a)*(e'-a) := by grind
  have hlast : 0<(e-e')-(a'-a) := Int.pos_of_mul_pos_right (hsum.symm ▸ (Int.add_pos hgt hp)) (by omega)
  exact ⟨by omega,by omega⟩

-- A simple multiplicative identity uses the middle alternating triple
-- invariant to contradict this forced endpoint order.
theorem five_order_impossible (a b c d e a' b' c' d' e' t H : Int)
    (ha : 1<a) (haa : a<a') (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e)
    (hb' : 0<b') (hc' : 0<c') (hd' : 0<d') (he' : 0<e') (ht : 0<t)
    (hU : b+d=b'+d') (hW : a+c+e=a'+c'+e')
    (hL : a*(b+d)+c*d=a'*(b'+d')+c'*d')
    (hM : b*(c+e)+d*e=b'*(c'+e')+d'*e')
    (hT : a*(b*(c+e)+d*e)+c*d*e=a'*(b'*(c'+e')+d'*e')+c'*d'*e')
    (hD : a*e*(b*c*d)=a'*e'*(b'*c'*d'))
    (hH : H=(4*e+t)*(b*c*d)) (hH' : H=(4*e'+t)*(b'*c'*d'))
    (hY : (t+2)*e*(b*c*d)+(a-1)*H=(t+2)*e'*(b'*c'*d')+(a'-1)*H) : False := by
  let J := b*c*d
  let J' := b'*c'*d'
  have hJ : 0<J := Int.mul_pos (Int.mul_pos hb hc) hd
  have hJ' : 0<J' := Int.mul_pos (Int.mul_pos hb' hc') hd'
  obtain ⟨hends,hdelta⟩ := endpoint_order a a' e e' J J' t H ha haa he he' hJ hJ' ht hH hH' hD hY
  have hcc : c<c' := by omega
  let U := b+d
  let delta := a'-a
  let eps := e-e'
  have hM0 : b*c+e*(b+d)=b'*c'+e'*(b'+d') := by
    clear hD hH hH' hY hT hL
    grind
  rw [← hU] at hM0
  have hbc : b'*c'=b*c+eps*U := by
    dsimp [eps,U]
    clear hD hH hH' hY hT hL
    grind
  have hL0 := hL
  rw [← hU] at hL0
  have hcd : c'*d'=c*d-delta*U := by
    dsimp [delta,U]
    clear hD hH hH' hY hT
    grind
  have ht0 := hT
  rw [← hM] at ht0
  have ht1 : e*(c*d)-e'*(c'*d')=(a'-a)*(b*c+e*U) := by
    dsimp [U]
    clear hD hH hH' hY hT
    grind
  have ht2 : eps*(c*d)-delta*(b*c)=delta*eps*U := by
    rw [hcd] at ht1
    clear hD hH hH' hY hT hM hM0 hL hL0 ht0
    dsimp [eps,delta,U] at ht1 ⊢
    grind
  have hmid : (b'*c')*(c'*d')=(b*c)*(c*d) := by
    rw [hbc,hcd]
    have heq : U*(eps*(c*d)-delta*(b*c)-delta*eps*U)=0 := by rw [ht2]; simp
    clear hD hH hH' hY hT hM hM0 hL hL0 ht0 ht1
    grind
  have hCJ : c*J=c'*J' := by
    dsimp [J,J']
    clear hD hH hH' hY hT hM hM0 hL hL0 ht0 ht1
    grind
  have hlt : c*J'<c'*J' := Int.mul_lt_mul_of_pos_right hcc hJ'
  have hJgt : J'<J := by
    have h := Int.lt_of_mul_lt_mul_left (hCJ.symm ▸ hlt) (by omega : 0≤c)
    exact h
  have hd1 : a'*e'*J'<a*e*J' := Int.mul_lt_mul_of_pos_right hends hJ'
  have hd2 : a*e*J'<a*e*J := Int.mul_lt_mul_of_pos_left hJgt (Int.mul_pos (by omega) he)
  have hh : a'*e'*J'<a*e*J := Int.lt_trans hd1 hd2
  exact (Int.ne_of_lt hh) hD.symm

-- Full five-run uniqueness, with no finite bound on the run sizes or t.
theorem recover_five (a b c d e a' b' c' d' e' t : Int)
    (ha : 1<a) (ha' : 1<a') (hb : 0<b) (hc : 0<c) (hd : 0<d) (he : 0<e)
    (hb' : 0<b') (hc' : 0<c') (hd' : 0<d') (he' : 0<e') (ht : 0<t)
    (hU : b+d=b'+d') (hW : a+c+e=a'+c'+e')
    (hM : b*(c+e)+d*e=b'*(c'+e')+d'*e')
    (hF : ∀ x : Int, F5 a b c d e t x=F5 a' b' c' d' e' t x) :
    a=a' ∧ b=b' ∧ c=c' ∧ d=d' ∧ e=e' := by
  have hL : a*(b+d)+c*d=a'*(b'+d')+c'*d' := by grind
  let J := b*c*d
  let J' := b'*c'*d'
  let K := b*c*d*e
  let K' := b'*c'*d'*e'
  let B := a*b*c*d*e
  let B' := a'*b'*c'*d'*e'
  let T := a*(b*(c+e)+d*e)+c*d*e
  let T' := a'*(b'*(c'+e')+d'*e')+c'*d'*e'
  have hB : B=B' := by
    have h := hF (-1)
    rw [five_expansion, five_expansion] at h
    unfold form5 at h
    simp at h
    have hm : (t+2)*B=(t+2)*B' := by dsimp [B,B']; grind
    exact Int.eq_of_mul_eq_mul_left (by omega) hm
  have hform : ∀ x : Int, form5 (b+d) (a+c+e) (a*(b+d)+c*d) (b*(c+e)+d*e)
      B T K J a t x = form5 (b+d) (a+c+e) (a*(b+d)+c*d) (b*(c+e)+d*e)
      B T' K' J' a' t x := by
    intro x
    have h := hF x
    rw [five_expansion, five_expansion] at h
    change form5 _ _ _ _ B T K J a t x = form5 _ _ _ _ B' T' K' J' a' t x at h
    rw [← hL,← hM,← hB,← hU,← hW] at h
    exact h
  obtain ⟨hT,hH0,hY0⟩ := form5_extract _ _ _ _ _ _ _ _ _ _ _ _ _ _ hform
  let H := 4*K+t*J
  have hH : H=(4*e+t)*J := by dsimp [H,K,J]; grind
  have hH' : H=(4*e'+t)*J' := by
    change 4*K+t*J=(4*e'+t)*J'
    rw [hH0]; dsimp [K',J']; grind
  have hB0 : a*e*J=a'*e'*J' := by
    simpa only [B,B',J,J',Int.mul_assoc,Int.mul_comm,Int.mul_left_comm] using hB
  have hY : (t+2)*e*J+(a-1)*H=(t+2)*e'*J'+(a'-1)*H := by
    have e1 : (t+2)*e*J+(a-1)*H=4*B-((2-t)*K-t*(a-1)*J) := by
      dsimp [B,H,K,J]; grind
    have e2 : (t+2)*e'*J'+(a'-1)*H=4*B'-((2-t)*K'-t*(a'-1)*J') := by
      rw [hH']; dsimp [B',K',J']; grind
    rw [e1,e2,hB,hY0]
  have haa : a=a' := by
    rcases Int.lt_trichotomy a a' with hl|heq|hr
    · exact False.elim (five_order_impossible _ _ _ _ _ _ _ _ _ _ _ _ ha hl hb hc hd he hb' hc' hd' he' ht hU hW hL hM hT hB0 hH hH' hY)
    · exact heq
    · exact False.elim (five_order_impossible _ _ _ _ _ _ _ _ _ _ _ _ ha' hr hb' hc' hd' he' hb hc hd he ht hU.symm hW.symm hL.symm hM.symm hT.symm hB0.symm hH' hH hY.symm)
  have hK : K=K' := by
    have h : a*K=a*K' := by
      have hp : a*K=a'*K' := by simpa only [B,B',K,K',Int.mul_assoc] using hB
      simpa only [← haa] using hp
    exact Int.eq_of_mul_eq_mul_left (by omega) h
  have hJ : J=J' := by
    rw [hK] at hH0
    have h : t*J=t*J' := by omega
    exact Int.eq_of_mul_eq_mul_left (by omega) h
  have heq : e=e' := by
    have h : J*e=J*e' := by
      change J*e=J'*e' at hK
      simpa only [← hJ] using hK
    exact Int.eq_of_mul_eq_mul_left (Int.ne_of_gt (Int.mul_pos (Int.mul_pos hb hc) hd)) h
  have hcc : c=c' := by omega
  have hdd : d=d' := by
    rw [← haa,← hU,← hcc] at hL
    have h : c*d=c*d' := by omega
    exact Int.eq_of_mul_eq_mul_left (by omega) h
  exact ⟨haa,by omega,hcc,hdd,heq⟩

-- Cross-parity comparison: the only possible masking is F5=x F4.
theorem cross_form (U W L M J4 K4 E4 T K J a t : Int)
    (h : ∀ x : Int, form5 (U-1) (W+1) (L+U-1) (M-W) (J4-K4) T K J a t x =
       x*form4 U W L M J4 K4 E4 t x) :
    T=K4+M-W ∧ 4*K-4*(J4-K4)+t*(J+L-E4)=0 := by
  let A := 4*(T-K4-M+W)
  let B := (t-2)*(J4-K4)+(2-t)*K-t*(a-1)*J
  let C := (t+6)*K4-t*E4+t*J-4*J4+4*K+t*L+(t+2)*(M-T-W)
  have hz : ∀ x : Int, (x+1)*(A*(x*(x+1))+B)+C*(x*(x+1))+0=0 := by
    intro x
    have hx := h x
    unfold form5 form4 at hx
    dsimp [A,B,C]
    grind
  obtain ⟨ha,_,hc,_⟩ := four_points A B C 0 hz
  have hT : T=K4+M-W := by dsimp [A] at ha; omega
  refine ⟨hT,?_⟩
  dsimp [C] at hc
  rw [hT] at hc
  grind

theorem cross_zero_impossible (a L p k t J K D : Int)
    (ha : 1<a) (hL : 0<L) (hp : 1<p) (hk : 2≤k) (ht : 0<t) (ht4 : t≤4) (hJ : 0<J)
    (hK : K=k*J) (hD : D=p*K)
    (h : 4*K-4*D+t*(J+L-a*L)=0) : False := by
  have hpos : 0<t*(a-1)*L := Int.mul_pos (Int.mul_pos ht (by omega)) hL
  have hle : t-4*(p-1)*k<0 := by
    have hh : 0≤(p-2)*k := Int.mul_nonneg (by omega) (by omega)
    grind
  have heq : (t-4*(p-1)*k)*J=t*(a-1)*L := by grind
  have hneg := Int.mul_neg_of_neg_of_pos hle hJ
  omega

theorem no_four_five (a b c d p q r s k t : Int)
    (ha : 1<a) (hb : 0<b) (hc : 0<c) (hp : 1<p)
    (hq : 0<q) (hr : 0<r) (hs : 0<s) (hk : 2≤k) (ht : 0<t) (ht4 : t≤4)
    (hU : q+s=a+c-1) (hW : p+r+k=b+d+1)
    (hM : q*(r+k)+s*k=a*(b+d)+c*d-(b+d))
    (hF : ∀ x : Int, F5 p q r s k t x=x*F4 a b c d t x) : False := by
  have hL : p*(q+s)+r*s=b*c+(a+c)-1 := by
    clear hF
    grind
  have hD : p*q*r*s*k=a*b*c*d-b*c*d := by
    have h := hF (-1)
    rw [five_expansion,four_expansion] at h
    unfold form4 form5 at h
    simp at h
    have heq : (t+2)*(p*q*r*s*k)=(t+2)*(a*b*c*d-b*c*d) := by grind
    exact Int.eq_of_mul_eq_mul_left (by omega) heq
  have hform : ∀ x : Int,
      form5 (a+c-1) (b+d+1) (b*c+(a+c)-1) (a*(b+d)+c*d-(b+d))
        (a*b*c*d-b*c*d) (p*(q*(r+k)+s*k)+r*s*k) (q*r*s*k) (q*r*s) p t x =
      x*form4 (a+c) (b+d) (b*c) (a*(b+d)+c*d) (a*b*c*d) (b*c*d) (a*b*c) t x := by
    intro x
    have h := hF x
    rw [five_expansion,four_expansion,hD,hL,hU,hW] at h
    -- Keep the actual five-run triple coefficient unaltered.
    rw [← hM]
    exact h
  have h := (cross_form _ _ _ _ _ _ _ _ _ _ _ _ hform).2
  have hD0 : a*b*c*d-b*c*d=p*(q*r*s*k) := by grind
  exact cross_zero_impossible a (b*c) p k t (q*r*s) (q*r*s*k) (a*b*c*d-b*c*d)
    ha (Int.mul_pos hb hc) hp hk ht ht4 (Int.mul_pos (Int.mul_pos hq hr) hs)
    (by grind) hD0 (by grind)

-- A fixed first block leaves a finite arithmetic search for MAX integrality.
theorem max_fixed_first_bound (s u v b c : Int)
    (hs : 0<s) (hu : 0<u) (hv : 0<v) (hb : 0<b) (hc : 0<c)
    (hgap : c*s*(s+1)=u*v*(2*s+u+v+c+1))
    (hbprod : u*b*c=s*(s+1)*(u+c)) :
    u*v<s*(s+1) ∧ c≤s*(s+1)*u := by
  have he : c*(s*(s+1)-u*v)=u*v*(2*s+u+v+1) := by grind
  have hpos := Int.mul_pos (Int.mul_pos hu hv) (by omega : 0<2*s+u+v+1)
  have h1 : 0<s*(s+1)-u*v := Int.pos_of_mul_pos_right (he.symm ▸ hpos) hc
  have he2 : c*(u*b-s*(s+1))=s*(s+1)*u := by grind
  have hpos2 := Int.mul_pos (Int.mul_pos hs (by omega : 0<s+1)) hu
  have h2 : 0<u*b-s*(s+1) := Int.pos_of_mul_pos_right (he2.symm ▸ hpos2) hc
  have h3 : 0≤c*(u*b-s*(s+1)-1) := Int.mul_nonneg (by omega) (by omega)
  exact ⟨by omega,by grind⟩

#print axioms four_expansion
#print axioms five_expansion
#print axioms four_points
#print axioms recover_four
#print axioms form5_extract
#print axioms endpoint_order
#print axioms five_order_impossible
#print axioms recover_five
#print axioms cross_form
#print axioms cross_zero_impossible
#print axioms no_four_five
#print axioms max_fixed_first_bound
end ThresholdReconstruct32
