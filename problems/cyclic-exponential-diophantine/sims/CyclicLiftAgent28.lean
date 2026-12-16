import Std

namespace CyclicLiftAgent28

def Cong (m a b : Nat) : Prop := a % m = b % m

theorem cr (m a : Nat) : Cong m a a := rfl

theorem cmul {m a b c d : Nat} (h : Cong m a b) (h' : Cong m c d) : Cong m (a*c) (b*d) := by
  unfold Cong at *
  rw [Nat.mul_mod a c m, Nat.mul_mod b d m, h,h']

theorem cpow {m a b : Nat} (h : Cong m a b) (e : Nat) : Cong m (a^e) (b^e) := by
  unfold Cong at *
  rw [Nat.pow_mod a e m, Nat.pow_mod b e m,h]

theorem cadd {m a b c d : Nat} (h : Cong m a b) (h' : Cong m c d) : Cong m (a+c) (b+d) := by
  unfold Cong at *
  rw [Nat.add_mod a c m, Nat.add_mod b d m,h,h']

theorem cdvd {m x : Nat} (h : m ∣ x) : Cong m x 0 := by
  unfold Cong
  rw [Nat.mod_eq_zero_of_dvd h,Nat.zero_mod]

theorem cdown {m n a b : Nat} (h : Cong m a b) (hd : n ∣ m) : Cong n a b := by
  unfold Cong at *
  rw [← Nat.mod_mod_of_dvd a hd,← Nat.mod_mod_of_dvd b hd,h]

theorem binom_first {m x y : Nat} (hz : Cong m (y*y) 0) (n : Nat) :
    Cong m ((x+y)^(n+1)) (x^(n+1)+(n+1)*x^n*y) := by
  induction n with
  | zero => simp [Cong]
  | succ n ih =>
    rw [Nat.pow_succ]
    have h := cmul ih (cr m (x+y))
    apply h.trans
    have he : (x^(n+1)+(n+1)*x^n*y)*(x+y) =
        x^(n+2)+(n+2)*x^(n+1)*y+((n+1)*x^n)*(y*y) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.pow_succ x (n+1), Nat.pow_succ x n]
      simp only [show (2 : Nat) = 1+1 by decide, Nat.add_mul, Nat.one_mul]
      ac_rfl
    rw [he]
    have h0 := cmul (cr m ((n+1)*x^n)) hz
    simpa [Cong,show n+1+1=n+2 by omega] using cadd (cr m (x^(n+2)+(n+2)*x^(n+1)*y)) h0

-- Multiplication by M converts parity into congruence modulo 2M.
theorem parity_mul {m x y : Nat} (h : Cong 2 x y) : Cong (2*m) (x*m) (y*m) := by
  unfold Cong at *
  rw [Nat.mul_mod_mul_right, Nat.mul_mod_mul_right,h]

-- Binomial square-term vanishes when m is even.
theorem square_zero {m : Nat} (h : 2 ∣ m) : Cong (2*m) (m*m) 0 := by
  apply cdvd
  obtain ⟨k,hk⟩ := h
  exact ⟨k,by rw [hk]; ac_rfl⟩

theorem pow_odd {x : Nat} (h : x%2=1) (k : Nat) : x^k%2=1 := by
  rw [Nat.pow_mod,h,Nat.one_pow]

theorem odd_power_flip {m x k : Nat} (hm : 2 ∣ m) (hx : x%2=1) (hk : k%2=1) :
    Cong (2*m) ((x+m)^k) (x^k+m) := by
  have hn : k-1+1=k := by omega
  have h := binom_first (x:=x) (square_zero hm) (k-1)
  rw [hn] at h
  apply h.trans
  apply cadd (cr _ _)
  have hpar : Cong 2 (k*x^(k-1)) 1 := by
    unfold Cong
    rw [Nat.mul_mod,hk,pow_odd hx]
  simpa using parity_mul (m:=m) hpar

-- Congruence modulo 2m lifts to congruence of squares modulo 4m.
theorem square_lift {m x y : Nat} (hm : 2 ∣ m) (h : Cong m x y) : Cong (2*m) (x^2) (y^2) := by
  have aux (r k : Nat) : Cong (2*m) ((r+m*k)^2) (r^2) := by
    have hsq : 2*m ∣ (m*k)*(m*k) := by
      obtain ⟨z,hz⟩ := hm
      refine ⟨z*k*k,?_⟩
      conv => lhs; rw [hz]
      conv => rhs; rw [hz]
      ac_rfl
    have h1 := binom_first (x:=r) (cdvd hsq) 1
    have h2 : 2*m ∣ (1+1)*r^1*(m*k) := by
      refine ⟨r*k,?_⟩
      simp only [Nat.pow_one,show (1+1:Nat)=2 by decide]
      ac_rfl
    exact h1.trans (by simpa [Cong] using cadd (cr (2*m) (r^2)) (cdvd h2))
  have h1 := aux (x%m) (x/m)
  have h2 := aux (y%m) (y/m)
  rw [Nat.mod_add_div] at h1 h2
  unfold Cong at h
  rw [h] at h1
  exact h1.trans h2.symm

-- For M divisible by 4, squaring a shifted odd unit flips the next bit.
theorem square_flip {m u v : Nat} (hm : 4 ∣ m) (hv : v%2=1)
    (h : Cong (2*m) u (v+m)) : Cong (2*(2*m)) (u^2) (v^2+2*m) := by
  have hl := square_lift (m:=2*m) (Nat.dvd_mul_right 2 m) h
  apply hl.trans
  have hsq : 2*(2*m) ∣ m*m := by
    obtain ⟨z,hz⟩ := hm
    refine ⟨z,?_⟩
    rw [hz]
    simp only [show (4:Nat)=2*2 by decide]
    ac_rfl
  have hbin := binom_first (x:=v) (cdvd hsq) 1
  apply hbin.trans
  apply cadd (cr _ _)
  have hv' : Cong 2 v 1 := hv
  have hpar := parity_mul (m:=2*m) hv'
  simp only [Nat.pow_one,show (1+1:Nat)=2 by decide]
  simpa [Nat.mul_comm,Nat.mul_assoc,Nat.mul_left_comm] using hpar

-- Repeated squaring preserves the single-bit flip at the correctly shifted precision.
theorem power2_flip {m x y : Nat} (hm : 4 ∣ m) (hy : y%2=1)
    (h : Cong (2*m) x (y+m)) (t : Nat) :
    Cong (2*(m*2^t)) (x^(2^t)) (y^(2^t)+m*2^t) := by
  induction t with
  | zero => simpa using h
  | succ t ih =>
    have hd := Nat.dvd_trans hm (Nat.dvd_mul_right m (2^t))
    have hh := square_flip hd (pow_odd hy (2^t)) ih
    rw [Nat.pow_succ 2 t,Nat.pow_mul,Nat.pow_mul]
    simpa [Nat.mul_assoc,Nat.mul_left_comm,Nat.mul_comm] using hh

-- Odd factors in an exponent do not destroy this flip.
theorem even_exp_flip {m x k : Nat} (hm : 4 ∣ m) (hx : x%2=1) (hk : k%2=1) (t : Nat) :
    Cong (2*(m*2^t)) ((x+m)^(2^t*k)) (x^(2^t*k)+m*2^t) := by
  have hp := power2_flip hm hx (cr (2*m) (x+m)) t
  rw [Nat.pow_mul,Nat.pow_mul]
  apply (cpow hp k).trans
  have hd : 2 ∣ m*2^t := by
    exact Nat.dvd_trans (by decide : 2 ∣ 4) (Nat.dvd_trans hm (Nat.dvd_mul_right _ _))
  exact odd_power_flip hd (pow_odd hx _) hk

-- Multiplication by an odd unit preserves a flip.
theorem mul_odd_flip {m x y : Nat} (hy : y%2=1) : Cong (2*m) ((x+m)*y) (x*y+m) := by
  rw [Nat.add_mul]
  apply cadd (cr _ _)
  simpa [Nat.mul_comm] using parity_mul (m:=m) (show Cong 2 y 1 from hy)

-- For g=1+M modulo 2M, exponent 2^j changes g by exactly M*2^j.
theorem unit_pow_flip {m g : Nat} (hm : 4 ∣ m) (hg : Cong (2*m) g (1+m)) (j : Nat) :
    Cong (2*(m*2^j)) (g^(2^j)) (1+m*2^j) := by
  simpa using power2_flip hm (by decide : 1%2=1) hg j

-- The two children of an exponent residue class have opposite next bits.
theorem discrete_log_flip {m g z : Nat} (hm : 4 ∣ m) (hg : Cong (2*m) g (1+m))
    (ho : g%2=1) (j : Nat) :
    Cong (2*(m*2^j)) (g^(z+2^j)) (g^z+m*2^j) := by
  rw [Nat.pow_add]
  apply (cmul (cr _ _) (unit_pow_flip hm hg j)).trans
  rw [Nat.mul_comm (g^z),Nat.add_comm 1]
  -- (1+M) times the odd unit g^z
  have h := mul_odd_flip (m:=m*2^j) (x:=1) (pow_odd ho z)
  simpa [Cong,Nat.add_comm] using h

-- A difference of exactly M cannot vanish modulo 2M when M>0.
theorem flip_distinct {m x : Nat} (hm : 0<m) : ¬ Cong (2*m) (x+m) x := by
  unfold Cong
  have hm' : m<2*m := by omega
  rw [Nat.add_mod, Nat.mod_eq_of_lt hm']
  have hx := Nat.mod_lt x (show 0<2*m by omega)
  by_cases hh : x%(2*m)<m
  · rw [Nat.mod_eq_of_lt (by omega : x%(2*m)+m<2*m)]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : x%(2*m)+m≥2*m)]
    rw [Nat.mod_eq_of_lt (by omega : x%(2*m)+m-2*m<2*m)]
    omega

-- Main b-even lift: a -> a+2^j for a odd, b=2^t*k, k odd.
-- c^a is unchanged at the lifted modulus when c^(2^j)=1 there.
theorem mixed_flip {a c k t j : Nat} (ha : a%2=1) (hk : k%2=1) (hj : 2≤j)
    (hc : Cong (2*(2^j*2^t)) (c^(2^j)) 1) :
    Cong (2*(2^j*2^t)) ((a+2^j)^(2^t*k)+c^a) (a^(2^t*k)+2^j*2^t+c^(a+2^j)) := by
  have hm : 4 ∣ 2^j := by simpa using Nat.pow_dvd_pow 2 hj
  apply cadd (even_exp_flip hm ha hk t)
  rw [Nat.pow_add]
  simpa [Cong] using (cmul (cr _ (c^a)) hc).symm

-- Literal equation implies the basic modular congruence without any analytic hypothesis.
def Positive (a b c : Nat) : Prop := a^b+b^c=c^a

theorem literal_to_test {m a b c : Nat} (h : Positive a b c) : Cong m (a^b+b^c) (c^a) := by
  unfold Positive at h
  rw [h]
  exact cr _ _

-- Exact fast modular exponentiation, with an explicit sufficient fuel bound.
def modPow : Nat → Nat → Nat → Nat → Nat
  | 0, _, _, m => 1%m
  | fuel+1, a, e, m =>
    if e=0 then 1%m else
    let r := modPow fuel a (e/2) m
    let s := r*r%m
    if e%2=0 then s else s*(a%m)%m

theorem modPow_correct (fuel a e m : Nat) (he : e<2^fuel) :
    modPow fuel a e m = a^e%m := by
  induction fuel generalizing e with
  | zero => have h : e=0 := by simp at he; omega
            subst e; rfl
  | succ f ih =>
    rw [modPow]
    by_cases hz : e=0
    · simp [hz]
    · simp only [hz, ite_false]
      have h2 : e/2<2^f := by rw [Nat.pow_succ] at he; omega
      rw [ih _ h2]
      let u := a^(e/2)
      change (if e%2=0 then ((u%m)*(u%m))%m else (((u%m)*(u%m))%m)*(a%m)%m) = a^e%m
      rw [Nat.mod_mul_mod]
      by_cases hm : e%2=0
      · have heq : e=e/2*2 := by omega
        simp only [hm, ite_true]
        conv => rhs; rw [heq,Nat.pow_mul]
        simp [u,Nat.pow_succ]
      · have heq : e=e/2*2+1 := by omega
        simp only [hm,ite_false]
        rw [Nat.mod_mul_mod]
        conv => rhs; rw [heq,Nat.pow_succ,Nat.pow_mul]
        simp [u,Nat.pow_succ]
        rw [Nat.mul_right_comm (a^(e/2)) (a^(e/2)%m) a, Nat.mul_mod_mod,
          Nat.mul_right_comm (a^(e/2)) a (a^(e/2))]

-- Cancellation of a summand in a positive modulus.
theorem cadd_cancel {m x y z : Nat} (hm : 0<m) (h : Cong m (x+z) (y+z)) : Cong m x y := by
  unfold Cong at *
  rw [Nat.add_mod x z m,Nat.add_mod y z m] at h
  have hx := Nat.mod_lt x hm
  have hy := Nat.mod_lt y hm
  have hz := Nat.mod_lt z hm
  by_cases h1 : x%m+z%m<m <;> by_cases h2 : y%m+z%m<m
  · rw [Nat.mod_eq_of_lt h1,Nat.mod_eq_of_lt h2] at h; omega
  · rw [Nat.mod_eq_of_lt h1,Nat.mod_eq_sub_mod (by omega : m≤y%m+z%m),Nat.mod_eq_of_lt (by omega : y%m+z%m-m<m)] at h; omega
  · rw [Nat.mod_eq_sub_mod (by omega : m≤x%m+z%m),Nat.mod_eq_of_lt (by omega : x%m+z%m-m<m),Nat.mod_eq_of_lt h2] at h; omega
  · rw [Nat.mod_eq_sub_mod (by omega : m≤x%m+z%m),Nat.mod_eq_of_lt (by omega : x%m+z%m-m<m),Nat.mod_eq_sub_mod (by omega : m≤y%m+z%m),Nat.mod_eq_of_lt (by omega : y%m+z%m-m<m)] at h; omega

theorem add_mod_self {m x : Nat} : Cong m (x+m) x := by
  exact Nat.add_mod_right x m

theorem half_cases {m x y : Nat} (hm : 0<m) (h : Cong m x y) :
    Cong (2*m) x y ∨ Cong (2*m) x (y+m) := by
  unfold Cong at *
  have hx := Nat.mod_lt x (show 0<2*m by omega)
  have hy := Nat.mod_lt y (show 0<2*m by omega)
  rw [← Nat.mod_mul_left_mod x 2 m,← Nat.mod_mul_left_mod y 2 m] at h
  rw [Nat.add_mod y m (2*m),Nat.mod_eq_of_lt (show m<2*m by omega)]
  by_cases h1 : x%(2*m)<m <;> by_cases h2 : y%(2*m)<m
  · rw [Nat.mod_eq_of_lt h1,Nat.mod_eq_of_lt h2] at h; exact Or.inl h
  · rw [Nat.mod_eq_of_lt h1,Nat.mod_eq_sub_mod (by omega : m≤y%(2*m)),Nat.mod_eq_of_lt (by omega : y%(2*m)-m<m)] at h
    apply Or.inr
    rw [Nat.mod_eq_sub_mod (by omega : 2*m≤y%(2*m)+m),Nat.mod_eq_of_lt (by omega : y%(2*m)+m-2*m<2*m)]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : m≤x%(2*m)),Nat.mod_eq_of_lt (by omega : x%(2*m)-m<m),Nat.mod_eq_of_lt h2] at h
    apply Or.inr
    rw [Nat.mod_eq_of_lt (by omega : y%(2*m)+m<2*m)]
    omega
  · rw [Nat.mod_eq_sub_mod (by omega : m≤x%(2*m)),Nat.mod_eq_of_lt (by omega : x%(2*m)-m<m),Nat.mod_eq_sub_mod (by omega : m≤y%(2*m)),Nat.mod_eq_of_lt (by omega : y%(2*m)-m<m)] at h
    exact Or.inl (by omega)

-- If the cross-difference flips by half the modulus, exactly one child is a root.
theorem unique_child {m f0 g0 f1 g1 : Nat} (hm : 0<m) (h0 : Cong m f0 g0)
    (hflip : Cong (2*m) (f1+g0) (f0+m+g1)) :
    Cong (2*m) f1 g1 ↔ ¬ Cong (2*m) f0 g0 := by
  constructor
  · intro h1 h0'
    have h := (cadd h1 (cr (2*m) g0)).symm.trans (hflip.trans (cadd (cadd h0' (cr _ m)) (cr _ g1)))
    have he : g0+m+g1=(g1+g0)+m := by ac_rfl
    rw [he] at h
    exact flip_distinct hm h.symm
  · intro h
    rcases half_cases hm h0 with hbad|hgood
    · exact False.elim (h hbad)
    · have h2 := hflip.trans (cadd (cadd hgood (cr _ m)) (cr _ g1))
      have he : g0+m+m+g1=(g1+g0)+2*m := by omega
      rw [he] at h2
      exact cadd_cancel (by omega : 0<2*m) (h2.trans add_mod_self)

-- The root predicate is periodic when the cross-difference is unchanged.
theorem root_period_step {m f0 g0 f1 g1 : Nat} (hm : 0<m)
    (h : Cong m (f1+g0) (f0+g1)) : Cong m f1 g1 ↔ Cong m f0 g0 := by
  constructor
  · intro h1
    have h2 := (cadd h1 (cr m g0)).symm.trans h
    have h3 : Cong m (g0+g1) (f0+g1) := by simpa [Cong,Nat.add_comm] using h2
    exact (cadd_cancel hm h3).symm
  · intro h0
    have h2 := h.trans (cadd h0 (cr m g1))
    rw [Nat.add_comm g0 g1] at h2
    exact cadd_cancel hm h2

-- A structural induction proving residue-class completeness for any periodic root predicate.
theorem root_periodic {step : Nat} {P : Nat → Prop} (hp : ∀ x, P (x+step) ↔ P x) (x : Nat) :
    P x ↔ P (x%step) := by
  have h (r k : Nat) : P (r+step*k) ↔ P r := by
    induction k with
    | zero => simp
    | succ k ih => rw [Nat.mul_succ,← Nat.add_assoc]; exact (hp _).trans ih
  have hh := h (x%step) (x/step)
  rw [Nat.mod_add_div] at hh
  exact hh

-- Parent congruence follows from a lifted congruence modulo twice its modulus.
theorem child_to_parent {m x y : Nat} (h : Cong (2*m) x y) : Cong m x y :=
  cdown h (Nat.dvd_mul_left m 2)

-- Raising a principal unit to powers of 2 raises its precision.
theorem principal_unit {m c : Nat} (hm : 2 ∣ m) (hc : Cong m c 1) (j : Nat) :
    Cong (m*2^j) (c^(2^j)) 1 := by
  induction j with
  | zero => simpa using hc
  | succ j ih =>
    have h := square_lift (Nat.dvd_trans hm (Nat.dvd_mul_right m (2^j))) ih
    rw [Nat.pow_succ 2 j,Nat.pow_mul]
    simpa [Nat.mul_comm,Nat.mul_assoc,Nat.mul_left_comm] using h

-- An exponent inverse is sufficient, conditional only on the usual unit exponent law.
theorem inverse_power_root {m x y e inv M k : Nat} (h : Cong m (x^e) y)
    (hinv : e*inv=1+M*k) (hunit : Cong m (x^M) 1) : Cong m x (y^inv) := by
  have h1 := cpow h inv
  rw [← Nat.pow_mul,hinv,Nat.pow_add,Nat.pow_one,Nat.pow_mul] at h1
  have h2 := cmul (cr m x) (cpow hunit k)
  exact (by simpa [Cong] using h2.symm : Cong m x (x*(x^M)^k)).trans h1

-- Full literal two-sided reductions; no approximation of a logarithm is involved.
theorem modulus_divides_power {p t c b j : Nat} (hq : p^t ∣ b)
    (h : j ≤ t*c) : p^j ∣ b^c := by
  apply Nat.dvd_trans (Nat.pow_dvd_pow p h)
  rw [Nat.pow_mul]
  by_cases hc : c=0
  · simp [hc]
  · exact (Nat.pow_dvd_pow_iff hc).2 hq

theorem literal_middle {m a b c : Nat} (hd : m ∣ b^c) (h : Positive a b c) : Cong m (a^b) (c^a) := by
  have hh := cadd (cr m (a^b)) (cdvd hd)
  unfold Positive at h
  rw [h,Nat.add_zero] at hh
  exact hh.symm

theorem literal_smaller {m a b c : Nat} (hd : m ∣ c^a) (h : Positive a b c) : Cong m (a^b+b^c) 0 := by
  unfold Positive at h
  rw [h]
  exact cdvd hd

theorem literal_larger {m a b c : Nat} (hd : m ∣ a^b) (h : Positive a b c) : Cong m (b^c) (c^a) := by
  have hh := cadd (cdvd hd) (cr m (b^c))
  unfold Positive at h
  rw [h,Nat.zero_add] at hh
  exact hh.symm

-- A parent root for the b-even mixed equation lifts uniquely to one of two children.
theorem mixed_unique_child {a c k t j : Nat} (ha : a%2=1) (hk : k%2=1) (hj : 2≤j)
    (hc : Cong (2^(t+2)) c 1) (h0 : Cong (2^j*2^t) (a^(2^t*k)) (c^a)) :
    Cong (2*(2^j*2^t)) ((a+2^j)^(2^t*k)) (c^(a+2^j)) ↔
    ¬ Cong (2*(2^j*2^t)) (a^(2^t*k)) (c^a) := by
  have hd : 2 ∣ 2^(t+2) := by simpa using Nat.pow_dvd_pow 2 (show 1≤t+2 by omega)
  have hcu := principal_unit hd hc j
  have hm : 2*(2^j*2^t) ∣ 2^(t+2)*2^j := by
    refine ⟨2,?_⟩
    rw [Nat.pow_add]
    change 2^t * (2*2) * 2^j = _
    ac_rfl
  have hf := mixed_flip ha hk hj (cdown hcu hm)
  exact unique_child (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) h0 hf

-- A parent root for the a-even discrete logarithm also lifts uniquely.
theorem discrete_unique_child {m g z y : Nat} (hm : 4 ∣ m) (hm0 : 0<m)
    (hg : Cong (2*m) g (1+m)) (ho : g%2=1) (j : Nat)
    (h0 : Cong (m*2^j) (g^z) y) :
    Cong (2*(m*2^j)) (g^(z+2^j)) y ↔ ¬ Cong (2*(m*2^j)) (g^z) y := by
  apply unique_child (Nat.mul_pos hm0 (Nat.pow_pos (by decide))) h0
  exact cadd (discrete_log_flip hm hg ho j) (cr _ y)

-- All nonnegative representatives of a fixed residue class have the same root status.
theorem discrete_period {m g y : Nat} (hm : 4 ∣ m)
    (hg : Cong (2*m) g (1+m)) (ho : g%2=1) (j z : Nat) :
    Cong (m*2^j) (g^z) y ↔ Cong (m*2^j) (g^(z%(2^j))) y := by
  apply root_periodic (step:=2^j) (P:=fun u => Cong (m*2^j) (g^u) y) (x:=z)
  intro x
  have h := child_to_parent (discrete_log_flip hm hg ho (z:=x) j)
  exact ⟨fun h1 => (h.trans add_mod_self).symm.trans h1,fun h0 => h.trans (add_mod_self.trans h0)⟩

-- Periodicity of the mixed equation includes the restriction to odd a.
theorem mixed_period {c k t j : Nat} (hk : k%2=1) (hj : 2≤j)
    (hc : Cong (2^(t+2)) c 1) (a : Nat) :
    (a%2=1 ∧ Cong (2^j*2^t) (a^(2^t*k)) (c^a)) ↔
    (a%(2^j)%2=1 ∧ Cong (2^j*2^t) ((a%(2^j))^(2^t*k)) (c^(a%(2^j)))) := by
  apply root_periodic (step:=2^j) (P:=fun u => u%2=1 ∧ Cong (2^j*2^t) (u^(2^t*k)) (c^u)) (x:=a)
  intro x
  have hd : 2 ∣ 2^j := by simpa using Nat.pow_dvd_pow 2 (show 1≤j by omega)
  have hp : (x+2^j)%2=x%2 := by rw [Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.add_zero,Nat.mod_mod]
  rw [hp]
  by_cases hx : x%2=1
  · simp only [hx,true_and]
    have hdiv : 2 ∣ 2^(t+2) := by simpa using Nat.pow_dvd_pow 2 (show 1≤t+2 by omega)
    have hcu := principal_unit hdiv hc j
    have hm : 2*(2^j*2^t) ∣ 2^(t+2)*2^j := by
      refine ⟨2,?_⟩
      rw [Nat.pow_add]
      change 2^t * (2*2) * 2^j = _
      ac_rfl
    have hf := child_to_parent (mixed_flip hx hk hj (cdown hcu hm))
    have he : x^(2^t*k)+2^j*2^t+c^(x+2^j)=(x^(2^t*k)+c^(x+2^j))+(2^j*2^t) := by ac_rfl
    rw [he] at hf
    exact root_period_step (Nat.mul_pos (Nat.pow_pos (by decide)) (Nat.pow_pos (by decide))) (hf.trans add_mod_self)
  · simp [hx]

-- Final rows of the independent full-range log-free enumeration.
def finalRows : List (Nat × Nat × Nat) := [
  (2431,731,288), (4063,675,568), (12623,1093,4), (14847,3511,64),
  (17407,4049,192), (23807,1093,64), (29695,3511,128), (36415,10735,68),
  (38911,9837,512), (40191,3511,32), (42983,1813,18), (53759,7651,128),
  (59391,3511,256), (81919,10533,4096), (103751,7808,1025), (106751,5465,32),
  (127487,7759,608), (148607,5997,3680), (148607,7183,120), (151551,57087,80),
  (184319,17555,1024), (198287,33923,324), (217151,22255,2724), (266239,12479,11584),
  (279935,120289,6444), (401407,31599,512), (437415,293682,17), (475769,97894,17),
  (495615,23169,352), (572159,32061,11584), (699559,293682,17), (710783,31609,29776),
  (744791,276126,17), (819199,345727,768), (868985,97894,17), (899433,293682,17),
  (925127,92042,17), (1028863,71503,43024), (1046607,46205,76), (1138007,276126,17),
  (1158311,293682,17), (1171455,114871,60416), (1226265,276126,17), (1310719,52665,32768),
  (1312239,53675,68), (1318343,92042,17), (1489257,293682,17), (1619481,276126,17),
  (1627711,339477,27152), (1699767,97894,17), (1961911,97894,17), (2114169,97894,17),
  (2375679,110235,77824), (2376313,97894,17), (2420663,97894,17), (2456511,154429,10768),
  (2621439,139713,106496), (2628745,92042,17), (3087497,92042,17), (3433429,104870,34249),
  (3730943,173981,8320), (3890519,276126,17), (3910823,293682,17), (4304039,293682,17),
  (4349271,276126,17), (4371993,276126,17), (4611415,276126,17), (4766057,293682,17),
  (4830745,276126,17), (5028201,293682,17), (5092889,276126,17), (5160959,146111,77568),
  (5382143,166801,7680), (5486953,293682,17), (5549223,293682,17), (5811367,293682,17),
  (7056551,293682,17), (7449767,293682,17), (7680703,286805,3376), (7798783,344455,237568),
  (7888215,276126,17), (8239465,293682,17), (8369689,276126,17), (8478039,276126,17),
  (8632681,293682,17), (8959513,276126,17), (9198935,276126,17), (9680409,276126,17),
  (9788759,276126,17), (9877865,293682,17), (10140009,293682,17), (10202279,293682,17),
  (10270233,276126,17), (10661031,293682,17), (10923175,293682,17), (11385193,293682,17)
]

def finalTest (r : Nat × Nat × Nat) : Bool :=
  let (a,b,c) := r
  decide (a<2^24 ∧ b<2^24 ∧ c<2^24 ∧
    (modPow 24 a b (2^64) + modPow 24 b c (2^64))%(2^64) ≠ modPow 24 c a (2^64))

-- The kernel evaluates exact modular arithmetic for every candidate.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem final_certificate : finalRows.all finalTest = true := by decide

theorem final_excludes (a b c : Nat) (hrow : (a,b,c) ∈ finalRows) : ¬ Positive a b c := by
  have h := List.all_eq_true.mp final_certificate _ hrow
  unfold finalTest at h
  have hh := of_decide_eq_true h
  obtain ⟨ha,hb,hc,hn⟩ := hh
  rw [modPow_correct _ _ _ _ hb,modPow_correct _ _ _ _ hc,modPow_correct _ _ _ _ ha] at hn
  intro heq
  apply hn
  rw [← Nat.add_mod,heq]

#print axioms mixed_unique_child
#print axioms mixed_period
#print axioms discrete_unique_child
#print axioms discrete_period
#print axioms inverse_power_root
#print axioms modulus_divides_power
#print axioms literal_middle
#print axioms literal_smaller
#print axioms literal_larger
#print axioms final_certificate
#print axioms final_excludes
end CyclicLiftAgent28
