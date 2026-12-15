import Std

namespace HighTernary60

/-! Exact integer layer for the high-ternary pair exclusion.
The order and real-logarithmic estimates are supplied separately in the manuscript. -/

theorem shifted_divisor (r p m F R : Int)
    (hp : F = m*p) (hr : r ∣ F-R) : r ∣ R-m*(p-r) := by
  obtain ⟨k,hk⟩ := hr
  exact ⟨m-k, by grind⟩

theorem power_reduction (r t : Int) (e q b : Nat)
    (h : r ∣ (2 : Int)^e-t) : r ∣ (2 : Int)^(e*q+b)-t^q*(2 : Int)^b := by
  induction q with
  | zero => simp
  | succ q ih =>
    obtain ⟨k,hk⟩ := h
    obtain ⟨l,hl⟩ := ih
    refine ⟨k*(2 : Int)^(e*q+b)+t*l, ?_⟩
    rw [Nat.mul_succ]
    have he : e*q+e+b = e*q+b+e := by omega
    rw [he, Int.pow_add, Int.pow_succ]
    grind

theorem residue_exponents (e f : Nat) (he : 0 < e) (hf : e ≤ 2*f) :
    f % e ≤ f ∧ (2*f) % e ≤ f := by
  constructor
  · exact Nat.mod_le _ _
  · by_cases h : e ≤ f
    · have hlt := Nat.mod_lt (2*f) he
      omega
    · have h1 : (2*f) % e = 2*f-e := by
        rw [Nat.mod_eq_sub_mod hf]
        apply Nat.mod_eq_of_lt
        omega
      omega

theorem reduced_ternary (r t s : Int) (e f : Nat) (_he : 0 < e)
    (h : r ∣ (2 : Int)^e-t) :
    r ∣ ((2 : Int)^(2*f)-s*(2 : Int)^f+1) -
      (t^((2*f)/e)*(2 : Int)^((2*f)%e)-s*t^(f/e)*(2 : Int)^(f%e)+1) := by
  have h1 := power_reduction r t e (f/e) (f%e) h
  have h2 := power_reduction r t e ((2*f)/e) ((2*f)%e) h
  have eq1 : e*(f/e)+f%e=f := by
    have := Nat.mod_add_div f e
    omega
  have eq2 : e*((2*f)/e)+(2*f)%e=2*f := by
    have := Nat.mod_add_div (2*f) e
    omega
  rw [eq1] at h1
  rw [eq2] at h2
  obtain ⟨k,hk⟩ := h1
  obtain ⟨l,hl⟩ := h2
  exact ⟨l-s*k, by grind⟩

theorem reverse_reduction (p s : Int) (e f : Nat) (hef : 2*f ≤ e)
    (h : p ∣ (2 : Int)^(2*f)-s*(2 : Int)^f+1) :
    p ∣ (2 : Int)^e-(2 : Int)^(e-2*f)*(s*(2 : Int)^f-1) := by
  obtain ⟨k,hk⟩ := h
  refine ⟨(2 : Int)^(e-2*f)*k, ?_⟩
  have he : e = (e-2*f)+2*f := by omega
  have hpow : (2 : Int)^e = (2 : Int)^(e-2*f) * (2 : Int)^(2*f) := by
    rw [← Int.pow_add]
    exact congrArg (fun n : Nat => (2 : Int)^n) he
  rw [hpow]
  grind

/- Exact parity and exceptional power-of-two obstruction. -/
theorem two_power_even (n : Nat) (hn : 0 < n) : (2 : Int)^n % 2 = 0 := by
  cases n with
  | zero => omega
  | succ k => simp [Int.pow_succ]

theorem odd_factor_of_two_power (m n : Nat) (hm : m % 2 = 1)
    (hd : m ∣ 2^n) : m = 1 := by
  have hcop : Nat.Coprime m 2 := by
    change Nat.gcd m 2 = 1
    rw [Nat.gcd_comm m 2, Nat.gcd_rec, hm]
    decide
  exact (hcop.pow_right n).eq_one_of_dvd hd

theorem twice_mod_relation (e f : Nat) (he : 0 < e) :
    ((2*f)%e = 0 →
       (f%e = 0 ∧ (2*f)/e = 2*(f/e)) ∨
       (2*(f%e)=e ∧ (2*f)/e=2*(f/e)+1)) ∧
    (f%e=0 → (2*f)%e=0) := by
  have hdecomp : 2*f = e*(2*(f/e))+2*(f%e) := by
    have h := Nat.div_add_mod f e
    grind
  have hmod : (2*f)%e = (2*(f%e))%e := by
    calc
      (2*f)%e = (e*(2*(f/e))+2*(f%e))%e := congrArg (· % e) hdecomp
      _ = (2*(f%e))%e := Nat.mul_add_mod ..
  have hdiv : (2*f)/e = 2*(f/e)+(2*(f%e))/e := by
    calc
      (2*f)/e = (e*(2*(f/e))+2*(f%e))/e := congrArg (· / e) hdecomp
      _ = 2*(f/e)+(2*(f%e))/e := Nat.mul_add_div he ..
  constructor
  · intro hc
    by_cases hb : f%e=0
    · left
      constructor
      · exact hb
      · simp [hdiv,hb]
    · right
      have hbnd := Nat.mod_lt f he
      have hh : (2*(f%e))%e=0 := by omega
      have hge : e ≤ 2*(f%e) := by
        by_cases hlt : 2*(f%e)<e
        · rw [Nat.mod_eq_of_lt hlt] at hh
          omega
        · omega
      have hsub : (2*(f%e))%e=2*(f%e)-e := by
        rw [Nat.mod_eq_sub_mod hge]
        exact Nat.mod_eq_of_lt (by omega)
      have heq : 2*(f%e)=e := by omega
      constructor
      · exact heq
      · rw [hdiv,heq,Nat.div_self (by omega)]
  · intro hb
    simp [hmod,hb]

theorem sign_power (t : Int) (n : Nat) (ht : t=1 ∨ t=-1) : t^n=1 ∨ t^n=-1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Int.pow_succ]
    rcases ht with h|h <;> rcases ih with g|g <;> rw [g,h] <;> decide

theorem sign_even_power (t : Int) (n : Nat) (ht : t=1 ∨ t=-1) : t^(2*n)=1 := by
  rw [Int.pow_mul]
  have h : t^2=1 := by rcases ht with h|h <;> simp [h]
  rw [h,Int.one_pow]

def remainder (t s : Int) (e f : Nat) : Int :=
  t^((2*f)/e)*(2 : Int)^((2*f)%e)-s*t^(f/e)*(2 : Int)^(f%e)+1

theorem reduced_shape (t s : Int) (e f : Nat)
    (he : 0 < e) (ht : t=1 ∨ t=-1) (hs : s=1 ∨ s=-1)
    (heven : e%2=0 → t=-1) :
    (remainder t s e f)%2=1 ∨
    (2*(f%e)=e ∧ (remainder t s e f).natAbs=2^(f%e)) := by
  have hmod := twice_mod_relation e f he
  by_cases hc : (2*f)%e=0
  · rcases hmod.1 hc with hb|hb
    · left
      unfold remainder
      rw [hb.1,hc,hb.2,sign_even_power t _ ht]
      rcases sign_power t (f/e) ht with h|h <;>
        rcases hs with g|g <;> simp [h,g]
    · right
      refine ⟨hb.1,?_⟩
      have hte := heven (by omega)
      unfold remainder
      rw [hc,hb.2,Int.pow_add,sign_even_power t _ ht]
      simp only [Int.pow_zero,Int.pow_one,Int.one_mul,Int.mul_one]
      have hform : t-s*t^(f/e)*(2 : Int)^(f%e)+1 = (-(s*t^(f/e)))*(2 : Int)^(f%e) := by grind
      rw [hform,Int.natAbs_mul,Int.natAbs_neg,Int.natAbs_mul,Int.natAbs_pow]
      rcases hs with g|g <;> simp [hte,g]
  · left
    have h1 := two_power_even ((2*f)%e) (by omega)
    have hb : f%e≠0 := by intro hb; exact hc (hmod.2 hb)
    have h2 := two_power_even (f%e) (by omega)
    unfold remainder
    simp [Int.add_emod,Int.sub_emod,Int.mul_emod,h1,h2]

theorem exact_general (r p m t s : Int) (e f : Nat)
    (he : 0 < e) (ht : t=1 ∨ t=-1) (hs : s=1 ∨ s=-1)
    (heven : e%2=0 → t=-1)
    (hR : r ∣ (2 : Int)^e-t)
    (hP : (2 : Int)^(2*f)-s*(2 : Int)^f+1 = m*p)
    (hm : m.natAbs % 2 = 1) (hgap : (p-r)%2=0)
    (hnear : (p-r).natAbs < 2^(e/2))
    (hsmall : (remainder t s e f-m*(p-r)).natAbs < r.natAbs) : False := by
  have hd := shifted_divisor r p m _ _ hP (reduced_ternary r t s e f he hR)
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd hsmall
  change remainder t s e f - m*(p-r) = 0 at hz
  have hEq : remainder t s e f = m*(p-r) := by omega
  rcases reduced_shape t s e f he ht hs heven with hodd|hpw
  · rw [hEq,Int.mul_emod,hgap] at hodd
    simp at hodd
  · have hh : (m*(p-r)).natAbs=2^(f%e) := hEq ▸ hpw.2
    rw [Int.natAbs_mul] at hh
    have hdiv : m.natAbs ∣ 2^(f%e) := ⟨(p-r).natAbs,hh.symm⟩
    have hOne := odd_factor_of_two_power m.natAbs (f%e) hm hdiv
    rw [hOne,Nat.one_mul] at hh
    have heq : f%e=e/2 := by
      have := hpw.1
      omega
    rw [heq] at hh
    omega

theorem remainder_abs_bound (t s : Int) (e f : Nat)
    (he : 0 < e) (hf : e ≤ 2*f) (ht : t=1 ∨ t=-1) (hs : s=1 ∨ s=-1) :
    (remainder t s e f).natAbs ≤ 2^(f+1)+1 := by
  obtain ⟨hb,hc⟩ := residue_exponents e f he hf
  have hta : t.natAbs=1 := by rcases ht with h|h <;> simp [h]
  have hsa : s.natAbs=1 := by rcases hs with h|h <;> simp [h]
  unfold remainder
  calc
    _ ≤ (t^((2*f)/e)*(2 : Int)^((2*f)%e)-s*t^(f/e)*(2 : Int)^(f%e)).natAbs+1 := by
      exact Int.natAbs_add_le _ _
    _ ≤ (t^((2*f)/e)*(2 : Int)^((2*f)%e)).natAbs+
        (s*t^(f/e)*(2 : Int)^(f%e)).natAbs+1 :=
      Nat.add_le_add_right (Int.natAbs_sub_le _ _) 1
    _ = 2^((2*f)%e)+2^(f%e)+1 := by simp [Int.natAbs_mul,Int.natAbs_pow,hta,hsa]
    _ ≤ 2^(f+1)+1 := by
      have hb' : (2 : Nat)^(f%e) ≤ 2^f := Nat.pow_le_pow_right (by decide) hb
      have hc' : (2 : Nat)^((2*f)%e) ≤ 2^f := Nat.pow_le_pow_right (by decide) hc
      rw [Nat.pow_succ]
      omega

theorem exact_bound (r p m t s : Int) (e f W : Nat)
    (he : 0 < e) (hf : e ≤ 2*f) (ht : t=1 ∨ t=-1) (hs : s=1 ∨ s=-1)
    (heven : e%2=0 → t=-1)
    (hR : r ∣ (2 : Int)^e-t)
    (hP : (2 : Int)^(2*f)-s*(2 : Int)^f+1 = m*p)
    (hm : m.natAbs % 2 = 1) (hgap : (p-r)%2=0)
    (hW : (p-r).natAbs ≤ W) (hnear : W < 2^(e/2))
    (hsize : 2^(f+1)+1 + m.natAbs*W < r.natAbs) : False := by
  apply exact_general r p m t s e f he ht hs heven hR hP hm hgap
  · omega
  · have hh := remainder_abs_bound t s e f he hf ht hs
    have hb := Int.natAbs_sub_le (remainder t s e f) (m*(p-r))
    rw [Int.natAbs_mul] at hb
    have hp := Nat.mul_le_mul_left m.natAbs hW
    omega

theorem exact_reverse (r p n t s : Int) (e f : Nat)
    (hef : 2*f < e) (ht : t=1 ∨ t=-1)
    (hR : (2 : Int)^e-t=n*r)
    (hP : p ∣ (2 : Int)^(2*f)-s*(2 : Int)^f+1)
    (hgap : (r-p)%2=0)
    (hsize : ((2 : Int)^(e-2*f)*(s*(2 : Int)^f-1)-t-n*(r-p)).natAbs < p.natAbs) : False := by
  have hd := reverse_reduction p s e f (by omega) hP
  have hdd : p ∣ ((2 : Int)^e-t)-((2 : Int)^(e-2*f)*(s*(2 : Int)^f-1)-t) := by
    obtain ⟨l,hl⟩ := hd
    exact ⟨l,by grind⟩
  have hd' := shifted_divisor p r n _ _ hR hdd
  have hz := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hd' hsize
  have he := two_power_even (e-2*f) (by omega)
  have hodd : ((2 : Int)^(e-2*f)*(s*(2 : Int)^f-1)-t-n*(r-p))%2=1 := by
    rcases ht with h|h <;> simp [Int.add_emod,Int.sub_emod,Int.mul_emod,he,hgap,h]
  rw [hz] at hodd
  omega

#print axioms shifted_divisor
#print axioms power_reduction
#print axioms residue_exponents
#print axioms reduced_ternary
#print axioms reverse_reduction
#print axioms two_power_even
#print axioms odd_factor_of_two_power
#print axioms twice_mod_relation
#print axioms sign_power
#print axioms sign_even_power
#print axioms reduced_shape
#print axioms exact_general
#print axioms remainder_abs_bound
#print axioms exact_bound
#print axioms exact_reverse
end HighTernary60
