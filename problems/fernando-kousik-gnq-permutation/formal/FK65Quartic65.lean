import Std
open Lean.Grind
namespace FK65Quartic65
set_option maxHeartbeats 0
set_option linter.unusedSectionVars false
variable {F : Type} [Field F] [IsCharP F 2]

def C (A d : F) : F := A^2+d^2+d

def U (A d : F) : F := (A^2+1)*d^2+A^2*d+A^3*(A^2+A+1)

def E1 (A d u : F) : F := u^2+A^2*u+(A+1)*d^2+A*d+A^4

def E0 (A d u : F) : F := A^4+A^3*u+A^3+A^2*u+A*d^2+A*u^2+d^2*u+d^2+d*u

def E (A d : F) : F := A^10+A^9+A^8+A^7*d^2+A^7*d+A^7+A^6+
  A^4*d^4+A^4*d^2+A^2*d^4+A^2*d^3+A*d^6+A*d^5+A*d^4+A*d^3+d^6

def v (a A b d : F) : F := a*b+A*a+d

def numerator (a A b d : F) : F :=
  a*(b+a)^2*(b+a+1)^2 +
  v a A b d*(v a A b d+b)*(b+1)*(b+a+1)^2 +
  (v a A b d+a)*(v a A b d+a+b+1)*b*(b+a)^2

theorem reduce_numerator (a A b d u : F) (ha : a^2+a=A) (hb : b^2+b=A*a+u) :
    numerator a A b d = a*E1 A d u+E0 A d u := by
  unfold numerator v E1 E0
  grind

theorem eliminate_linear (A d u : F) : E0 A d u + A*E1 A d u = C A d*u+U A d := by
  unfold E0 E1 C U
  grind

theorem eliminate_poly (A d : F) :
    U A d ^ 2 + A^2*U A d*C A d+((A+1)*d^2+A*d+A^4)*C A d^2 = E A d := by
  unfold U C E
  grind

theorem multiply_E1 (A d u : F) :
    C A d^2*E1 A d u = (C A d*u)^2+A^2*(C A d*u)*C A d+
      ((A+1)*d^2+A*d+A^4)*C A d^2 := by
  unfold E1
  grind

theorem E_conditions (A d u : F) (hc : C A d ≠ 0) (hcu : C A d*u=U A d) (he : E A d=0) :
    E1 A d u=0 ∧ E0 A d u=0 := by
  have h := multiply_E1 A d u
  rw [hcu, eliminate_poly, he] at h
  have h1 : E1 A d u=0 := by grind
  have h0 := eliminate_linear A d u
  rw [h1,hcu] at h0
  exact ⟨h1, by grind⟩

theorem numerator_zero (a A b d u : F) (ha : a^2+a=A) (hb : b^2+b=A*a+u)
    (hc : C A d ≠ 0) (hcu : C A d*u=U A d) (he : E A d=0) : numerator a A b d=0 := by
  rw [reduce_numerator a A b d u ha hb, (E_conditions A d u hc hcu he).1,
    (E_conditions A d u hc hcu he).2]
  grind

-- Binary Frobenius, matching q=2^k, and the exact reduced h.
def B : Nat → F → F
  | 0, x => x
  | n+1, x => (B n x)^2

theorem B_eq_pow (k : Nat) (x : F) : B k x=x^(2^k) := by
  induction k with
  | zero => simp [B, Semiring.pow_one]
  | succ k ih =>
    rw [B, ih, Nat.pow_succ, Nat.mul_two, Semiring.pow_add]
    grind

theorem B_add (k : Nat) (x y : F) : B k (x+y)=B k x+B k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_mul (k : Nat) (x y : F) : B k (x*y)=B k x*B k y := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_one (k : Nat) : B k (1:F)=1 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_zero (k : Nat) : B k (0:F)=0 := by
  induction k with
  | zero => rfl
  | succ k ih => simp only [B, ih]; grind

theorem B_pow (k n : Nat) (x : F) : B k (x^n)=(B k x)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero, B_one]
  | succ n ih => rw [Semiring.pow_succ, B_mul, ih, Semiring.pow_succ]

def H (k : Nat) (x : F) : F := x+x*B k x*(B k x+B k (B k x))^(2^k-2)

def T4 (k : Nat) (x : F) : F := x+B k x+B k (B k x)+B k (B k (B k x))

theorem B_H (k : Nat) (x : F) : B k (H k x)=H k (B k x) := by
  simp [H, B_add, B_mul, B_pow]

theorem v_frobenius (k : Nat) (a A b d : F) (ha : a^2+a=A)
    (hA : B k A=A) (hd : B k d=d) (haq : B k a=a+1) (hbq : B k b=b+a) :
    B k (v a A b d)=v a A b d+b := by
  simp [v, B_add, B_mul, hA, hd, haq, hbq]
  grind

theorem w_power (k : Nat) (hk : 1≤k) (w : F) :
    w^(2^k-2)*w^2=B k w := by
  rw [← Semiring.pow_add, B_eq_pow]
  have h : 2≤2^k := by
    simpa using Nat.pow_le_pow_right (by decide : 0<2) hk
  rw [Nat.sub_add_cancel h]

theorem scale_sum (x a b p r : F) :
    (x+x*(x+b)*p+(x+a+(x+a)*(x+a+b+1)*r))*(b+a)^2*(b+a+1)^2 =
      a*(b+a)^2*(b+a+1)^2+x*(x+b)*(p*(b+a)^2)*(b+a+1)^2+
      (x+a)*(x+a+b+1)*(r*(b+a+1)^2)*(b+a)^2 := by grind

theorem cancel_squares (z p r : F) (hp : p≠0) (hr : r≠0) (h : z*p^2*r^2=0) : z=0 := by grind

theorem char2_sum_zero (x y : F) (h : x+y=0) : y=x := by grind

theorem trace_identity (x a b : F) : x+(x+b)+(x+a)+(x+b+a+1)=1 := by grind

theorem add_nonzero (x a : F) (ha : a≠0) : x+a≠x := by grind

-- The exact quartic image obstruction: a trace-one input outside F_(q²)
-- is sent by h into F_(q²).  The field existence and point count are external.
theorem quartic_image (k : Nat) (hk : 2≤k) (a A b d u : F)
    (ha : a^2+a=A) (hb : b^2+b=A*a+u)
    (hA : B k A=A) (hd : B k d=d) (haq : B k a=a+1) (hbq : B k b=b+a)
    (hc : C A d ≠ 0) (hcu : C A d*u=U A d) (he : E A d=0) :
    B k (B k (H k (v a A b d)))=H k (v a A b d) ∧
    T4 k (v a A b d)=1 ∧ B k (B k (v a A b d))≠v a A b d := by
  let x := v a A b d
  have hxq : B k x=x+b := v_frobenius k a A b d ha hA hd haq hbq
  have hxq2 : B k (B k x)=x+a := by rw [hxq,B_add,hxq,hbq]; grind
  have hxq3 : B k (B k (B k x))=x+b+a+1 := by rw [hxq2,B_add,hxq,haq]; grind
  have hne : a≠0 := by
    intro h
    rw [h,B_zero] at haq
    grind
  have hbq2 : B k (B k b)=b+1 := by rw [hbq,B_add,hbq,haq]; grind
  have haq2 : B k (B k a)=a := by rw [haq,B_add,haq,B_one]; grind
  have h0 : b+a≠0 := by
    intro h
    have hh : B k (B k (b+a))=b+a+1 := by simp [B_add,hbq2,haq2]; grind
    rw [h,B_zero,B_zero] at hh
    grind
  have h1 : b+a+1≠0 := by
    intro h
    have hh : B k (B k (b+a+1))=b+a := by simp [B_add,hbq2,haq2,B_one]; grind
    rw [h,B_zero,B_zero] at hh
    grind
  have hp0 : (b+a)^(2^k-2)*(b+a)^2=b+1 := by
    rw [w_power k (by omega),B_add,hbq,haq]
    grind
  have hp1 : (b+a+1)^(2^k-2)*(b+a+1)^2=b := by
    rw [w_power k (by omega),B_add,B_add,hbq,haq,B_one]
    grind
  have hxa : B k (x+a)=x+b+a+1 := by rw [B_add,hxq,haq]; grind
  have hxa2 : B k (B k (x+a))=x := by simp [B_add,hxq2,haq2]; grind
  have hH0 : H k x=x+x*(x+b)*(b+a)^(2^k-2) := by
    unfold H
    rw [hxq2,hxq]
    have hh : x+b+(x+a)=b+a := by grind
    rw [hh]
  have hH1 : H k (x+a)=x+a+(x+a)*(x+a+b+1)*(b+a+1)^(2^k-2) := by
    unfold H
    rw [hxa2,hxa]
    have hh : x+b+a+1+x=b+a+1 := by grind
    rw [hh]
    grind
  have hnum := numerator_zero a A b d u ha hb hc hcu he
  have hscaled : (H k x+H k (x+a))*(b+a)^2*(b+a+1)^2=numerator a A b d := by
    rw [hH0,hH1]
    unfold numerator
    change (x+x*(x+b)*(b+a)^(2^k-2)+(x+a+(x+a)*(x+a+b+1)*(b+a+1)^(2^k-2)))*(b+a)^2*(b+a+1)^2 = _
    change _ = a*(b+a)^2*(b+a+1)^2+x*(x+b)*(b+1)*(b+a+1)^2+(x+a)*(x+a+b+1)*b*(b+a)^2
    rw [scale_sum,hp0,hp1]
  rw [hnum] at hscaled
  have hs := cancel_squares _ _ _ h0 h1 hscaled
  refine ⟨?_,?_,?_⟩
  · rw [B_H,B_H,hxq2]
    exact char2_sum_zero _ _ hs
  · unfold T4
    rw [hxq3,hxq2,hxq]
    exact trace_identity x a b
  · rw [hxq2]
    exact add_nonzero x a hne

theorem B_comp (i j : Nat) (x : F) : B (i+j) x=B i (B j x) := by
  induction i with
  | zero => simp [B]
  | succ i ih => rw [Nat.succ_add]; simp only [B, ih]

theorem B_comm (i j : Nat) (x : F) : B i (B j x)=B j (B i x) := by
  rw [← B_comp, Nat.add_comm, B_comp]

theorem B_period_multiple (k n : Nat) (x : F) (hx : B k x=x) : B (n*k) x=x := by
  induction n with
  | zero => simp [B]
  | succ n ih => rw [Nat.succ_mul, B_comp, hx, ih]

theorem H_fixed (k : Nat) (hk : 2≤k) (y : F) (hy : B k y=y) : H k y=y := by
  unfold H
  rw [hy,hy]
  have h : y+y=0 := by grind
  rw [h]
  have hn : 0<2^k-2 := by
    have hb : 4≤2^k := by simpa using Nat.pow_le_pow_right (by decide : 0<2) hk
    omega
  obtain ⟨j,hj⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  rw [hj,Semiring.pow_succ]
  grind

theorem H_quadratic_mul (k : Nat) (hk : 2≤k) (y : F) (hy : B k (B k y)=y)
    (hs : y+B k y≠0) : H k y*(y+B k y)=y^2 := by
  let s := y+B k y
  have hfixed : B k s=s := by unfold s; rw [B_add,hy]; grind
  have hpow := w_power k (by omega) s
  rw [hfixed] at hpow
  have hq : s^(2^k-2)*s=1 := by
    have hmul : (s^(2^k-2)*s)*s=s := by
      calc
        _ = s^(2^k-2)*s^2 := by grind
        _ = s := hpow
    exact (by grind : s^(2^k-2)*s=1)
  have h : H k y=y+y*B k y*s^(2^k-2) := by
    unfold H s
    rw [hy]
    have he : B k y+y=y+B k y := by grind
    rw [he]
  rw [h]
  change (y+y*B k y*s^(2^k-2))*s=y^2
  calc
    _ = y*s+y*B k y*(s^(2^k-2)*s) := by grind
    _ = y^2 := by rw [hq]; unfold s; grind

theorem fixed_sqrt (k : Nat) (hk : 1≤k) (z : F) (hz : B k (B k z)=z) :
    ∃ y : F, B k (B k y)=y ∧ y^2=z := by
  let y := B (2*k-1) z
  refine ⟨y,?_,?_⟩
  · unfold y
    rw [B_comm k (2*k-1), B_comm k (2*k-1), hz]
  · change B ((2*k-1)+1) z=z
    rw [show (2*k-1)+1=k+k by omega, B_comp, hz]

theorem quadratic_surjective (k : Nat) (hk : 2≤k) (z : F) (hz : B k (B k z)=z) :
    ∃ y : F, B k (B k y)=y ∧ H k y=z := by
  let s := z+B k z
  by_cases hs : s=0
  · have hh : B k z=z := char2_sum_zero _ _ hs
    exact ⟨z,hz,H_fixed k hk z hh⟩
  have hsf : B k s=s := by unfold s; rw [B_add,hz]; grind
  have hsz : B k (B k (s*z))=s*z := by simp [B_mul,hsf,hz]
  obtain ⟨y,hy,hy2⟩ := fixed_sqrt k (by omega) (s*z) hsz
  have hyq2 : (B k y)^2=s*B k z := by
    rw [← B_pow, hy2, B_mul, hsf]
  have htrace : y+B k y=s := by
    have hsq : (y+B k y)^2=s^2 := by
      calc
        _ = y^2+(B k y)^2 := by grind
        _ = s*z+s*B k z := by rw [hy2,hyq2]
        _ = s^2 := by unfold s; grind
    grind
  have htrnz : y+B k y≠0 := by rw [htrace]; exact hs
  have hh := H_quadratic_mul k hk y hy htrnz
  rw [htrace,hy2] at hh
  exact ⟨y,hy,by grind⟩

def Trace (k : Nat) : Nat → F → F
  | 0, _ => 0
  | e+1, x => x+Trace k e (B k x)

theorem trace_shift (k e : Nat) (x : F) :
    B k (Trace k e x)+Trace k e x=x+B (e*k) x := by
  induction e generalizing x with
  | zero => simp [Trace,B_zero,B]; grind
  | succ e ih =>
    simp only [Trace,B_add,Nat.succ_mul,B_comp]
    have hh := ih (B k x)
    grind

theorem trace_add (k r s : Nat) (x : F) :
    Trace k (r+s) x=Trace k r x+Trace k s (B (r*k) x) := by
  induction r generalizing x with
  | zero => simp [Trace,B]; grind
  | succ r ih =>
    rw [Nat.succ_add,Trace,Trace,ih,Nat.succ_mul,B_comp]
    have h := B_comm (r*k) k x
    grind

theorem trace_multiple_zero (k r n : Nat) (x : F) (hp : B (r*k) x=x)
    (ht : Trace k r x=0) : Trace k (n*r) x=0 := by
  induction n with
  | zero => simp [Trace]
  | succ n ih =>
    rw [Nat.succ_mul,trace_add,ih,Nat.mul_assoc,B_period_multiple _ _ _ hp,ht]
    grind

theorem quadratic_trace4_zero (k : Nat) (x : F) (hx : B k (B k x)=x) : Trace k 4 x=0 := by
  simp [Trace,hx]
  grind

theorem v_period4 (k : Nat) (a A b d : F) (ha : a^2+a=A)
    (hA : B k A=A) (hd : B k d=d) (haq : B k a=a+1) (hbq : B k b=b+a) :
    B (4*k) (v a A b d)=v a A b d := by
  let x := v a A b d
  have h1 : B k x=x+b := v_frobenius k a A b d ha hA hd haq hbq
  have h2 : B k (B k x)=x+a := by rw [h1,B_add,h1,hbq]; grind
  have h3 : B k (B k (B k x))=x+b+a+1 := by rw [h2,B_add,h1,haq]; grind
  have h4 : B k (B k (B k (B k x)))=x := by rw [h3,B_add,B_add,B_add,h1,hbq,haq,B_one]; grind
  change B (4*k) x=x
  rw [show 4*k=k+(k+(k+k)) by omega,B_comp,B_comp,B_comp]
  exact h4

theorem quadratic_period4 (k : Nat) (y : F) (hy : B k (B k y)=y) : B (4*k) y=y := by
  rw [show 4*k=(k+k)+(k+k) by omega,B_comp]
  have h : B (k+k) y=y := by rw [B_comp,hy]
  rw [h,h]

def G (k e : Nat) (x : F) : F := H k x+Trace k e x

-- From one point of the quartic curve obtain a literal collision for
-- every positive multiple of four, including e=4 and e=8.
theorem multiple4_collision (k n : Nat) (hk : 2≤k) (a A b d u : F)
    (ha : a^2+a=A) (hb : b^2+b=A*a+u)
    (hA : B k A=A) (hd : B k d=d) (haq : B k a=a+1) (hbq : B k b=b+a)
    (hc : C A d ≠ 0) (hcu : C A d*u=U A d) (he : E A d=0) :
    ∃ x y : F, x≠y ∧ B ((n*4)*k) x=x ∧ B ((n*4)*k) y=y ∧ G k (n*4) x=G k (n*4) y := by
  let x := v a A b d
  obtain ⟨hHx,_,hxne⟩ := quartic_image k hk a A b d u ha hb hA hd haq hbq hc hcu he
  change B k (B k (H k x))=H k x at hHx
  have hxp : B (4*k) x=x := v_period4 k a A b d ha hA hd haq hbq
  have hxep : B ((n*4)*k) x=x := by rw [Nat.mul_assoc]; exact B_period_multiple _ _ _ hxp
  have htf : B k (Trace k (n*4) x)=Trace k (n*4) x := by
    have hh := trace_shift k (n*4) x
    rw [hxep] at hh
    grind
  let z := G k (n*4) x
  have hz : B k (B k z)=z := by
    unfold z G
    change B k (B k (H k x+Trace k (n*4) x))=H k x+Trace k (n*4) x
    simp only [B_add,htf,hHx]
  obtain ⟨y,hy,hyH⟩ := quadratic_surjective k hk z hz
  have hyp := quadratic_period4 k y hy
  have hyep : B ((n*4)*k) y=y := by rw [Nat.mul_assoc]; exact B_period_multiple _ _ _ hyp
  have hyt : Trace k (n*4) y=0 := trace_multiple_zero k 4 n y hyp (quadratic_trace4_zero k y hy)
  refine ⟨x,y,?_,hxep,hyep,?_⟩
  · intro heq
    apply hxne
    change B k (B k x)=x
    rw [heq,hy]
  · unfold G at *
    rw [hyt]
    have heq : H k y=H k x+Trace k (n*4) x := hyH
    grind

#print axioms reduce_numerator
#print axioms eliminate_linear
#print axioms eliminate_poly
#print axioms E_conditions
#print axioms numerator_zero
#print axioms quartic_image
#print axioms quadratic_surjective
#print axioms trace_shift
#print axioms trace_add
#print axioms trace_multiple_zero
#print axioms quadratic_trace4_zero
#print axioms multiple4_collision
end FK65Quartic65
