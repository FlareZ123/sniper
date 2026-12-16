import Std
namespace TeichAgent28

def Cong (m a b : Nat) : Prop := a % m = b % m

theorem cong_refl (m a : Nat) : Cong m a a := rfl

theorem cong_mul {m a b c d : Nat} (h : Cong m a b) (h' : Cong m c d) : Cong m (a*c) (b*d) := by
  unfold Cong at *
  rw [Nat.mul_mod a c m, Nat.mul_mod b d m, h,h']

theorem cong_pow {m a b : Nat} (h : Cong m a b) (e : Nat) : Cong m (a^e) (b^e) := by
  unfold Cong at *
  rw [Nat.pow_mod a e m, Nat.pow_mod b e m,h]

theorem cong_add {m a b c d : Nat} (h : Cong m a b) (h' : Cong m c d) : Cong m (a+c) (b+d) := by
  unfold Cong at *
  rw [Nat.add_mod a c m, Nat.add_mod b d m,h,h']

theorem cong_dvd {m x : Nat} (h : m ∣ x) : Cong m x 0 := by
  unfold Cong
  rw [Nat.mod_eq_zero_of_dvd h,Nat.zero_mod]

theorem cong_swap {m a b : Nat} (h : Cong m a b) : Cong m b a := h.symm

theorem cong_chain {m a b c : Nat} (h : Cong m a b) (h' : Cong m b c) : Cong m a c := h.trans h'

theorem pow_multiple {m x e k : Nat} (h : Cong m (x^e) 1) : Cong m (x^(e*k)) 1 := by
  rw [Nat.pow_mul]
  simpa using cong_pow h k

theorem pow_remainder {m x u v : Nat} (hu : Cong m (x^u) 1) (hv : Cong m (x^v) 1) : Cong m (x^(u%v)) 1 := by
  have hh : u%v+v*(u/v)=u := Nat.mod_add_div u v
  have h1 := cong_mul (cong_refl m (x^(u%v))) (pow_multiple (k:=u/v) hv)
  rw [← Nat.pow_add, hh, Nat.mul_one] at h1
  exact cong_chain (cong_swap h1) hu

theorem pow_gcd {m x : Nat} (u v : Nat) (hu : Cong m (x^u) 1) (hv : Cong m (x^v) 1) : Cong m (x^(u.gcd v)) 1 := by
  by_cases h : v=0
  · subst v; simpa using hu
  · rw [Nat.gcd_comm u v,Nat.gcd_rec,Nat.gcd_comm (u%v) v]
    exact pow_gcd (v) (u%v) hv (pow_remainder hu hv)
termination_by v
decreasing_by exact Nat.mod_lt _ (Nat.pos_of_ne_zero h)

theorem pow_coprime {m x u v : Nat} (hc : u.Coprime v) (hu : Cong m (x^u) 1) (hv : Cong m (x^v) 1) : Cong m x 1 := by
  have h := pow_gcd u v hu hv
  rw [Nat.Coprime.gcd_eq_one hc,Nat.pow_one] at h
  exact h

-- Euler's theorem hypotheses are explicitly separated from the algebraic implication.
theorem odd_prime_rule {m a b c d q : Nat}
    (hq : q ∣ b) (hco : a.Coprime q)
    (heA : Cong m (a^(q*d)) 1) (heC : Cong m (c^(q*d)) 1)
    (heq : Cong m (c^a) (a^b)) : Cong m (c^d) 1 := by
  obtain ⟨k,hk⟩ := hq
  have ha := pow_multiple (k:=k) heA
  have h1 := cong_pow heq d
  rw [← Nat.pow_mul, ← Nat.pow_mul, hk] at h1
  have ht : q*k*d=q*d*k := by ac_rfl
  rw [ht, Nat.mul_comm a d, Nat.pow_mul] at h1
  have h2 : Cong m ((c^d)^a) 1 := cong_chain h1 ha
  rw [Nat.mul_comm q d,Nat.pow_mul] at heC
  exact pow_coprime hco h2 heC

theorem even_prime_rule {m a b c q : Nat}
    (hq : q ∣ b) (hco : a.Coprime q)
    (heA : Cong m (a^q) 1) (heC : Cong m (c^q) 1)
    (heq : Cong m (c^a) (a^b)) : Cong m c 1 := by
  obtain ⟨k,hk⟩ := hq
  rw [hk] at heq
  exact pow_coprime hco (cong_chain heq (pow_multiple (k:=k) heA)) heC

-- Literal equations, not equations modulo a test modulus.
def Positive (a b c : Nat) : Prop := a^b+b^c=c^a
def Negative (a b c : Nat) : Prop := c^a+b^c=a^b

theorem literal_to_cong {m a b c : Nat} (hd : m ∣ b^c)
    (h : Positive a b c ∨ Negative a b c) : Cong m (c^a) (a^b) := by
  have hz := cong_dvd hd
  cases h with
  | inl hp =>
    unfold Positive at hp
    have hh := cong_add (cong_refl m (a^b)) hz
    rw [hp,Nat.add_zero] at hh
    exact hh
  | inr hn =>
    unfold Negative at hn
    have hh := cong_add (cong_refl m (c^a)) hz
    rw [hn,Nat.add_zero] at hh
    exact cong_swap hh

-- A first-order binomial expansion in any quotient where y^2 vanishes.
theorem binom_first {m x y : Nat} (hz : Cong m (y*y) 0) (n : Nat) :
    Cong m ((x+y)^(n+1)) (x^(n+1)+(n+1)*x^n*y) := by
  induction n with
  | zero => simp [Cong]
  | succ n ih =>
    rw [Nat.pow_succ]
    have h := cong_mul ih (cong_refl m (x+y))
    apply cong_chain h
    have he : (x^(n+1)+(n+1)*x^n*y)*(x+y) =
        x^(n+2)+(n+2)*x^(n+1)*y+((n+1)*x^n)*(y*y) := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add, Nat.pow_succ x (n+1), Nat.pow_succ x n]
      simp only [show (2 : Nat) = 1+1 by decide, Nat.add_mul, Nat.one_mul]
      ac_rfl
    rw [he]
    have h0 := cong_mul (cong_refl m ((n+1)*x^n)) hz
    simpa using cong_add (cong_refl m (x^(n+2)+(n+2)*x^(n+1)*y)) h0

-- Lift congruence of residues from m to p*m by taking p-th powers.
theorem lift_power {m p x y : Nat} (hp : 0 < p) (hdiv : p ∣ m) (hxy : Cong m x y) :
    Cong (p*m) (x^p) (y^p) := by
  have h1 (r k : Nat) : Cong (p*m) ((r+m*k)^p) (r^p) := by
    have hsq : p*m ∣ (m*k)*(m*k) := by
      obtain ⟨z,hz⟩ := hdiv
      refine ⟨z*k*k,?_⟩
      conv => lhs; rw [hz]
      conv => rhs; rw [hz]
      ac_rfl
    have hlinear : p*m ∣ p*(m*k) := by
      exact ⟨k,by ac_rfl⟩
    have hbase := binom_first (x:=r) (cong_dvd hsq) (p-1)
    have he : p-1+1=p := by omega
    rw [he] at hbase
    apply cong_chain hbase
    have h0 := cong_mul (cong_dvd hlinear) (cong_refl (p*m) (r^(p-1)))
    rw [Nat.zero_mul] at h0
    have hc : p*r^(p-1)*(m*k)=p*(m*k)*r^(p-1) := by ac_rfl
    rw [hc]
    simpa using cong_add (cong_refl (p*m) (r^p)) h0
  have hx : x%m+m*(x/m)=x := Nat.mod_add_div x m
  have hy : y%m+m*(y/m)=y := Nat.mod_add_div y m
  have hx' := h1 (x%m) (x/m)
  have hy' := h1 (y%m) (y/m)
  rw [hx] at hx'; rw [hy] at hy'
  unfold Cong at hxy
  rw [hxy] at hx'
  exact cong_chain hx' (cong_swap hy')

theorem lift_iter {p x y : Nat} (hp : 0 < p) (hxy : Cong p x y) (t : Nat) :
    Cong (p^(t+1)) (x^(p^t)) (y^(p^t)) := by
  induction t with
  | zero => simpa using hxy
  | succ t ih =>
    have hd : p ∣ p^(t+1) := by rw [Nat.pow_succ]; exact Nat.dvd_mul_left _ _
    have h := lift_power hp hd ih
    rw [← Nat.pow_mul, ← Nat.pow_mul] at h
    rw [Nat.pow_succ p t, Nat.pow_succ p (t+1), Nat.mul_comm (p^(t+1)) p]
    exact h

-- Euler at odd prime powers follows from ordinary Fermat by lifting.
def FermatAt (p : Nat) : Prop := ∀ x : Nat, x.Coprime p → Cong p (x^(p-1)) 1

theorem euler_from_fermat {p x : Nat} (hp : 0 < p) (hF : FermatAt p)
    (hc : x.Coprime p) (t : Nat) : Cong (p^(t+1)) (x^(p^t*(p-1))) 1 := by
  have h := lift_iter hp (hF x hc) t
  rw [← Nat.pow_mul, Nat.mul_comm (p-1) (p^t), Nat.one_pow] at h
  exact h

theorem geometric_exponent {p : Nat} (hp : 0 < p) (t : Nat) :
    ∃ k : Nat, p^t = 1+(p-1)*k := by
  induction t with
  | zero => exact ⟨0,by simp⟩
  | succ t ih =>
    obtain ⟨k,hk⟩ := ih
    refine ⟨1+k*p,?_⟩
    rw [Nat.pow_succ,hk,Nat.add_mul,Nat.one_mul,Nat.mul_add,Nat.mul_one]
    have he : p=1+(p-1) := by omega
    rw [Nat.mul_assoc,he] -- replace the first p only via congruence below
    -- the equality now follows by associativity and commutativity of addition
    omega

theorem pow_fix {m x p : Nat} (hp : 0 < p) (h : Cong m (x^(p-1)) 1) (t : Nat) :
    Cong m (x^(p^t)) x := by
  obtain ⟨k,hk⟩ := geometric_exponent hp t
  rw [hk,Nat.pow_add,Nat.pow_one]
  simpa using cong_mul (cong_refl m x) (pow_multiple (k:=k) h)

theorem residue_rep {p x : Nat} (hp : 0 < p)
    (h : Cong (p^(t+1)) (x^(p-1)) 1) :
    Cong (p^(t+1)) x ((x%p)^(p^t)) := by
  have hres : Cong p x (x%p) := by simp [Cong]
  exact cong_chain (cong_swap (pow_fix hp h t)) (lift_iter hp hres t)

theorem modulus_divides_power {p t c b j : Nat} (hq : p^t ∣ b)
    (h : t+j ≤ t*c) : p^(t+j) ∣ b^c := by
  apply Nat.dvd_trans (Nat.pow_dvd_pow p h)
  rw [Nat.pow_mul]
  by_cases hc : c=0
  · simp [hc]
  · exact (Nat.pow_dvd_pow_iff hc).2 hq

theorem odd_prime_power_literal {p t a b c : Nat} (hp : 1<p) (ht : 1≤t)
    (hc : 1<c) (hq : p^t ∣ b) (ha : a.Coprime b) (hcb : c.Coprime b)
    (hF : FermatAt p) (heq : Positive a b c ∨ Negative a b c) :
    Cong (p^(t+1)) (c^(p-1)) 1 := by
  have hp0 : 0<p := by omega
  have hd : p ∣ p^t := by
    have h := Nat.pow_dvd_pow p ht
    simpa using h
  have hpa := Nat.Coprime.coprime_dvd_right (Nat.dvd_trans hd hq) ha
  have hpc := Nat.Coprime.coprime_dvd_right (Nat.dvd_trans hd hq) hcb
  have hdiv : t+1≤t*c := by
    have hh := Nat.mul_le_mul_left t (show 2≤c by omega)
    omega
  apply odd_prime_rule hq (Nat.Coprime.coprime_dvd_right hq ha)
      (euler_from_fermat hp0 hF hpa t) (euler_from_fermat hp0 hF hpc t)
  exact literal_to_cong (modulus_divides_power hq hdiv) heq

theorem coprime_mod_nonzero {p x : Nat} (hp : 1<p) (hc : x.Coprime p) : 0<x%p := by
  by_cases h : x%p=0
  · have hd : p ∣ x := Nat.dvd_of_mod_eq_zero h
    have he := Nat.gcd_eq_right_iff_dvd.2 hd
    have hh := Nat.Coprime.gcd_eq_one hc
    omega
  · omega

theorem odd_square_mod8 {x : Nat} (h : x%2=1) : Cong 8 (x^2) 1 := by
  have he : x=1+2*(x/2) := by omega
  rw [he]
  let k := x/2
  change Cong 8 ((1+2*k)^2) 1
  have he' : (1+2*k)^2=1+4*(k*(k+1)) := by
    simp only [Nat.pow_succ,Nat.pow_zero,Nat.one_mul,Nat.mul_add,Nat.add_mul,Nat.mul_one]
    have heq : (2*k)*(2*k)=4*(k*k) := by
      rw [show (4 : Nat)=2*2 by decide]; ac_rfl
    rw [heq]
    omega
  rw [he']
  have hd : 2 ∣ k*(k+1) := by
    rcases Nat.mod_two_eq_zero_or_one k with h0|h1
    · exact Nat.dvd_trans (Nat.dvd_of_mod_eq_zero h0) (Nat.dvd_mul_right _ _)
    · have h2 : (k+1)%2=0 := by omega
      exact Nat.dvd_trans (Nat.dvd_of_mod_eq_zero h2) (Nat.dvd_mul_left _ _)
  obtain ⟨r,hr⟩ := hd
  rw [hr]
  unfold Cong
  omega

theorem even_unit_lift {x : Nat} (h : x%2=1) (t : Nat) :
    Cong (2^(t+3)) (x^(2^(t+1))) 1 := by
  induction t with
  | zero => simpa using odd_square_mod8 h
  | succ t ih =>
    have hd : 2 ∣ 2^(t+3) := by rw [Nat.pow_succ]; exact Nat.dvd_mul_left _ _
    have hh := lift_power (p:=2) (by decide) hd ih
    rw [← Nat.pow_mul,Nat.one_pow] at hh
    rw [Nat.pow_succ 2 (t+1),Nat.pow_succ 2 (t+3),Nat.mul_comm (2^(t+3)) 2]
    exact hh

theorem even_unit {x t : Nat} (h : x%2=1) (ht : 1≤t) :
    Cong (2^(t+2)) (x^(2^t)) 1 := by
  obtain ⟨k,hk⟩ : ∃ k : Nat, t=k+1 := ⟨t-1,by omega⟩
  rw [hk]
  exact even_unit_lift h k

theorem even_prime_power_literal {t a b c : Nat} (ht : 1≤t)
    (hc : 1<c) (hq : 2^t ∣ b) (ha : a.Coprime b) (hcb : c.Coprime b)
    (heq : Positive a b c ∨ Negative a b c) : Cong (2^(t+2)) c 1 := by
  have hd : 2 ∣ 2^t := by simpa using Nat.pow_dvd_pow 2 ht
  have hpa := Nat.Coprime.coprime_dvd_right (Nat.dvd_trans hd hq) ha
  have hpc := Nat.Coprime.coprime_dvd_right (Nat.dvd_trans hd hq) hcb
  have hoa : a%2=1 := by have h := coprime_mod_nonzero (by decide) hpa; omega
  have hoc : c%2=1 := by have h := coprime_mod_nonzero (by decide) hpc; omega
  have hdiv : t+2≤t*c := by
    have hh := Nat.mul_le_mul_left t (show 3≤c by omega)
    omega
  apply even_prime_rule hq (Nat.Coprime.coprime_dvd_right hq ha) (even_unit hoa ht) (even_unit hoc ht)
  exact literal_to_cong (modulus_divides_power hq hdiv) heq

-- Structurally recursive fast power (the fuel is a bit-length bound).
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

-- Literal completeness of the root representation, including its nonzero residue.
theorem odd_candidate_rep {p t a b c fuel : Nat} (hp : 1<p) (ht : 1≤t)
    (hc : 1<c) (hq : p^t ∣ b) (ha : a.Coprime b) (hcb : c.Coprime b)
    (hF : FermatAt p) (heq : Positive a b c ∨ Negative a b c)
    (hf : p^t<2^fuel) :
    ∃ r k : Nat, 1≤r ∧ r<p ∧ c=modPow fuel r (p^t) (p^(t+1)) + p^(t+1)*k := by
  have hroot := odd_prime_power_literal hp ht hc hq ha hcb hF heq
  have hrep := residue_rep (by omega) hroot
  have hd : p ∣ p^t := by simpa using Nat.pow_dvd_pow p ht
  have hcop := Nat.Coprime.coprime_dvd_right (Nat.dvd_trans hd hq) hcb
  refine ⟨c%p,c/(p^(t+1)),coprime_mod_nonzero hp hcop,Nat.mod_lt _ (by omega),?_⟩
  rw [modPow_correct _ _ _ _ hf]
  unfold Cong at hrep
  rw [← hrep]
  exact (Nat.mod_add_div _ _).symm

theorem even_candidate_rep {t a b c : Nat} (ht : 1≤t)
    (hc : 1<c) (hq : 2^t ∣ b) (ha : a.Coprime b) (hcb : c.Coprime b)
    (heq : Positive a b c ∨ Negative a b c) :
    ∃ k : Nat, 1≤k ∧ c=1+2^(t+2)*k := by
  have h := even_prime_power_literal ht hc hq ha hcb heq
  have hmod : 1<2^(t+2) := by
    have hl := Nat.pow_le_pow_right (n:=2) (by decide) (show 1≤t+2 by omega)
    simp at hl; omega
  unfold Cong at h
  rw [Nat.mod_eq_of_lt hmod] at h
  refine ⟨c/(2^(t+2)),?_ ,?_⟩
  · have hh := Nat.mod_add_div c (2^(t+2))
    rw [h] at hh
    by_cases hz : c/(2^(t+2))=0
    · rw [hz,Nat.mul_zero] at hh; omega
    · exact Nat.pos_of_ne_zero hz
  · have hh := Nat.mod_add_div c (2^(t+2)); rw [h] at hh; exact hh.symm

-- A finite interval is excluded by a single split and one-sided analytic
-- rejection implications. No monotonicity of rounded interval endpoints is assumed.
theorem split_excludes {P : Nat → Prop} {lo hi k : Nat}
    (hk : lo≤k ∧ k≤hi) (hleft : lo<k → ∀ x, lo≤x → x<k → ¬P x)
    (hright : k<hi → ∀ x, k≤x → x<hi → ¬P x)
    (x : Nat) (hx : lo≤x ∧ x<hi) : ¬P x := by
  by_cases h : x<k
  · exact hleft (by omega) x hx.1 h
  · exact hright (by omega) x (by omega) hx.2

#print axioms split_excludes
#print axioms modPow_correct
#print axioms odd_candidate_rep
#print axioms even_candidate_rep
#print axioms odd_prime_power_literal
#print axioms even_prime_power_literal
#print axioms residue_rep
#print axioms lift_iter
#print axioms pow_gcd
#print axioms odd_prime_rule
#print axioms even_prime_rule
#print axioms literal_to_cong
end TeichAgent28
