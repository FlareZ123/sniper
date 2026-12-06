import Std

namespace Paseman51

def Prime (p : Nat) : Prop := 2 <= p ∧ ∀ d : Nat, d ∣ p → d = 1 ∨ d = p

def primeB (p : Nat) : Bool :=
  decide (2 <= p) && (List.range (Nat.sqrt p + 1)).all (fun d => decide (d < 2 ∨ p % d ≠ 0))

theorem primeB_correct (p : Nat) : primeB p = true ↔ Prime p := by
  simp only [primeB, Bool.and_eq_true, decide_eq_true_eq, List.all_eq_true, List.mem_range]
  constructor
  · rintro ⟨hp, ht⟩
    refine ⟨hp, ?_⟩
    intro d hd
    by_cases hd1 : d = 1
    · exact Or.inl hd1
    by_cases hdp : d = p
    · exact Or.inr hdp
    exfalso
    obtain ⟨q, hq⟩ := hd
    have hd2 : 2 ≤ d := by
      have hd0 : d ≠ 0 := by intro e; simp [e] at hq; omega
      omega
    have hq2 : 2 ≤ q := by
      have hq0 : q ≠ 0 := by intro e; simp [e] at hq; omega
      have hq1 : q ≠ 1 := by intro e; simp [e] at hq; exact hdp hq.symm
      omega
    have hsmall : d ≤ Nat.sqrt p ∨ q ≤ Nat.sqrt p := by
      by_cases hds0 : d ≤ Nat.sqrt p
      · exact Or.inl hds0
      by_cases hqs0 : q ≤ Nat.sqrt p
      · exact Or.inr hqs0
      exfalso
      have hds : Nat.sqrt p + 1 ≤ d := by omega
      have hqs : Nat.sqrt p + 1 ≤ q := by omega
      have hm := Nat.mul_le_mul hds hqs
      have hs : p < (Nat.sqrt p + 1) * (Nat.sqrt p + 1) := Nat.lt_succ_sqrt p
      omega
    rcases hsmall with hsmall | hsmall
    · have htest := ht d (by omega)
      have hm : p % d = 0 := Nat.mod_eq_zero_of_dvd ⟨q,hq⟩
      omega
    · have htest := ht q (by omega)
      have hm : p % q = 0 := Nat.mod_eq_zero_of_dvd ⟨d, by rw [hq,Nat.mul_comm]⟩
      omega
  · rintro ⟨hp, hpr⟩
    refine ⟨hp, ?_⟩
    intro d hd
    by_cases h : d < 2
    · exact Or.inl h
    · right
      intro hm
      have hdiv : d ∣ p := Nat.dvd_of_mod_eq_zero hm
      rcases hpr d hdiv with h1 | h2
      · omega
      · have hs := Nat.sqrt_le p
        have hs2 : p ≤ Nat.sqrt p := by omega
        have hm2 := Nat.mul_le_mul hs2 hs2
        have hp2 := Nat.mul_le_mul_left p hp
        omega

def primesUpTo (n : Nat) : List Nat := (List.range (n+1)).filter primeB

def pi (n : Nat) : Nat := (primesUpTo n).length

theorem mem_primesUpTo {p n : Nat} : p ∈ primesUpTo n ↔ p ≤ n ∧ Prime p := by
  simp [primesUpTo, primeB_correct, Nat.lt_succ_iff]


theorem prime_pos {p : Nat} (hp : Prime p) : 0 < p := by have := hp.1; omega

theorem prime_coprime {p a : Nat} (hp : Prime p) (h : ¬ p ∣ a) : Nat.Coprime p a := by
  rcases hp.2 _ (Nat.gcd_dvd_left p a) with h1 | h2
  · exact h1
  · exact False.elim (h (h2 ▸ Nat.gcd_dvd_right p a))

theorem prime_dvd_mul {p a b : Nat} (hp : Prime p) (h : p ∣ a*b) : p ∣ a ∨ p ∣ b := by
  by_cases ha : p ∣ a
  · exact Or.inl ha
  · exact Or.inr ((prime_coprime hp ha).dvd_of_dvd_mul_left h)

theorem prime_not_dvd_of_lt {p a : Nat} (hp : Prime p) (ha : 0 < a) (h : a < p) : ¬ p ∣ a := by
  intro hd
  have := Nat.le_of_dvd ha hd
  omega

theorem prime_dvd_prod {p : Nat} (hp : Prime p) (l : List Nat) : p ∣ l.prod ↔ ∃ a ∈ l, p ∣ a := by
  induction l with
  | nil => simp [Nat.dvd_one, show p ≠ 1 by have := hp.1; omega]
  | cons a l ih =>
    simp only [List.prod_cons, List.mem_cons]
    constructor
    · intro hd
      rcases prime_dvd_mul hp hd with h | h
      · exact ⟨a,Or.inl rfl,h⟩
      · obtain ⟨b,hb,hp⟩ := ih.mp h
        exact ⟨b,Or.inr hb,hp⟩
    · rintro ⟨b,hb,hp'⟩
      rcases hb with rfl | hb
      · exact Nat.dvd_mul_right_of_dvd hp' _
      · exact Nat.dvd_mul_left_of_dvd (ih.mpr ⟨b,hb,hp'⟩) _

theorem prime_coprime_prod {p : Nat} (hp : Prime p) (l : List Nat)
    (h : ∀ a ∈ l, Prime a ∧ p ≠ a) : Nat.Coprime p l.prod := by
  apply prime_coprime hp
  intro hd
  obtain ⟨a,ha,hda⟩ := (prime_dvd_prod hp l).mp hd
  rcases (h a ha).1.2 p hda with h1 | h2
  · have := hp.1; omega
  · exact (h a ha).2 h2

theorem prod_dvd_of_primes {l : List Nat} (h : l.Nodup) (hp : ∀ p ∈ l, Prime p)
    {n : Nat} (hd : ∀ p ∈ l, p ∣ n) : l.prod ∣ n := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have hp' := hp p (by simp)
    have ht : ∀ q ∈ l, Prime q := fun q hq => hp q (by simp [hq])
    have hd' : ∀ q ∈ l, q ∣ n := fun q hq => hd q (by simp [hq])
    have hnd := List.nodup_cons.mp h
    have hc : Nat.Coprime p l.prod := prime_coprime_prod hp' l (fun q hq => ⟨ht q hq, fun he => hnd.1 (he ▸ hq)⟩)
    exact hc.mul_dvd_of_dvd_of_dvd (hd p (by simp)) (ih hnd.2 ht hd')

theorem prod_pos_of_pos (l : List Nat) (h : ∀ p ∈ l, 0 < p) : 0 < l.prod := by
  induction l with
  | nil => simp
  | cons p l ih =>
    exact Nat.mul_pos (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

theorem prod_ge_pow (l : List Nat) (b : Nat) (h : ∀ p ∈ l, b ≤ p) : b ^ l.length ≤ l.prod := by
  induction l with
  | nil => simp
  | cons p l ih =>
    simp only [List.length_cons, Nat.pow_succ, List.prod_cons]
    rw [Nat.mul_comm (b ^ l.length) b]
    exact Nat.mul_le_mul (h p (by simp)) (ih (fun q hq => h q (by simp [hq])))

theorem primesUpTo_sorted (n : Nat) : (primesUpTo n).Pairwise (· < ·) :=
  List.Pairwise.sublist List.filter_sublist List.pairwise_lt_range

theorem primesUpTo_nodup (n : Nat) : (primesUpTo n).Nodup :=
  List.Nodup.sublist List.filter_sublist List.nodup_range

theorem primesUpTo_step (n : Nat) : primesUpTo (n+1) = primesUpTo n ++ (if primeB (n+1) then [n+1] else []) := by
  unfold primesUpTo
  rw [List.range_succ, List.filter_append]
  by_cases h : primeB (n+1) <;> simp [h]

theorem pi_step (n : Nat) : pi (n+1) = pi n + (if primeB (n+1) then 1 else 0) := by
  unfold pi
  rw [primesUpTo_step, List.length_append]
  by_cases h : primeB (n+1) <;> simp [h]

def fall (a : Nat) : Nat → Nat
  | 0 => 1
  | n+1 => (a+n+1) * fall a n

def fac (n : Nat) : Nat := fall 0 n

theorem fac_step (n : Nat) : fac (n+1) = (n+1)*fac n := by simp [fac,fall]

theorem fall_pos (a n : Nat) : 0 < fall a n := by
  induction n with
  | zero => simp [fall]
  | succ n ih => exact Nat.mul_pos (by omega) ih

theorem fac_pos (n : Nat) : 0 < fac n := fall_pos 0 n

theorem fall_first (a n : Nat) : fall a (n+1) = (a+1)*fall (a+1) n := by
  induction n with
  | zero => simp [fall]
  | succ n ih =>
    rw [fall, ih, fall]
    have he : a+(n+1)+1 = a+1+n+1 := by omega
    rw [he]
    ac_rfl

theorem fall_dvd {a n p : Nat} (hp : a < p) (hp' : p ≤ a+n) : p ∣ fall a n := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [fall]
    by_cases h : p = a+n+1
    · rw [← h]
      exact Nat.dvd_mul_right p _
    · exact Nat.dvd_mul_left_of_dvd (ih (by omega)) _

theorem prime_dvd_fall {p a n : Nat} (hp : Prime p) : p ∣ fall a n ↔ ∃ t, a < t ∧ t ≤ a+n ∧ p ∣ t := by
  induction n with
  | zero =>
    simp [fall, Nat.dvd_one, show p ≠ 1 by have := hp.1; omega]
    omega
  | succ n ih =>
    rw [fall]
    constructor
    · intro hd
      rcases prime_dvd_mul hp hd with h | h
      · exact ⟨a+n+1, by omega, by omega, h⟩
      · obtain ⟨t,ht,ht',hd⟩ := ih.mp h
        exact ⟨t,ht,by omega,hd⟩
    · rintro ⟨t,ht,ht',hd⟩
      exact Nat.dvd_trans hd (fall_dvd ht ht')

theorem prime_coprime_fac {p n : Nat} (hp : Prime p) (h : n < p) : Nat.Coprime p (fac n) := by
  apply prime_coprime hp
  intro hd
  obtain ⟨t,ht,ht',hd'⟩ := (prime_dvd_fall hp).mp hd
  exact prime_not_dvd_of_lt hp ht (by omega) hd'

-- Pascal coefficients on a rectangle: C(a,n) = (a+n choose n).
def binom : Nat → Nat → Nat
  | 0, _ => 1
  | a+1, 0 => 1
  | a+1, n+1 => binom a (n+1) + binom (a+1) n

theorem binom_zero_left (n : Nat) : binom 0 n = 1 := by simp [binom]

theorem binom_zero_right (a : Nat) : binom a 0 = 1 := by cases a <;> simp [binom]

theorem binom_succ (a n : Nat) : binom (a+1) (n+1) = binom a (n+1) + binom (a+1) n := by simp [binom]

theorem fall_pascal (a n : Nat) : fall (a+1) (n+1) = fall a (n+1) + (n+1)*fall (a+1) n := by
  rw [fall_first a n, fall]
  have he : a+1+n+1 = (a+1)+(n+1) := by omega
  rw [he, Nat.add_mul]

theorem binom_mul_fac (a n : Nat) : fac n * binom a n = fall a n := by
  induction a generalizing n with
  | zero => simp [binom_zero_left, fac]
  | succ a iha =>
    induction n with
    | zero => simp [binom_zero_right, fac, fall]
    | succ n ihn =>
      rw [binom_succ, Nat.mul_add, iha (n+1), fac_step, Nat.mul_assoc, ihn, ← fall_pascal]

theorem binom_pos (a n : Nat) : 0 < binom a n := by
  have h := fall_pos a n
  rw [← binom_mul_fac] at h
  exact Nat.pos_of_mul_pos_left h

theorem binom_bound (a n : Nat) (h : 0 < a+n) : binom a n ≤ 2^(a+n-1) := by
  induction a generalizing n with
  | zero => simp [binom_zero_left]; exact Nat.one_le_pow _ _ (by decide)
  | succ a iha =>
    induction n with
    | zero => simp [binom_zero_right]; exact Nat.one_le_pow _ _ (by decide)
    | succ n ihn =>
      rw [binom_succ]
      have h1 := iha (n+1) (by omega)
      have h2 := ihn (by omega)
      have e1 : a+(n+1)-1=a+n := by omega
      have e2 : a+1+n-1=a+n := by omega
      have e3 : a+1+(n+1)-1=a+n+1 := by omega
      rw [e1] at h1
      rw [e2] at h2
      rw [e3,Nat.pow_succ]
      omega


-- All primes in (a, a+n].
def bigPrimes (a n : Nat) : List Nat := ((List.range n).map (fun i => a+1+i)).filter primeB

theorem primes_split (a n : Nat) : primesUpTo (a+n) = primesUpTo a ++ bigPrimes a n := by
  unfold primesUpTo bigPrimes
  rw [show a+n+1=(a+1)+n by omega, List.range_add, List.filter_append]

theorem mem_bigPrimes {a n p : Nat} : p ∈ bigPrimes a n ↔ a < p ∧ p ≤ a+n ∧ Prime p := by
  simp only [bigPrimes, List.mem_filter, List.mem_map, List.mem_range, primeB_correct]
  constructor
  · rintro ⟨⟨i,hi,rfl⟩,hp⟩
    exact ⟨by omega,by omega,hp⟩
  · rintro ⟨ha,hn,hp⟩
    exact ⟨⟨p-a-1,by omega,by omega⟩,hp⟩

theorem bigPrimes_nodup (a n : Nat) : (bigPrimes a n).Nodup := by
  have h := primesUpTo_nodup (a+n)
  rw [primes_split,List.nodup_append] at h
  exact h.2.1

theorem bigPrimes_prod_dvd_binom (a n : Nat) (h : n ≤ a) : (bigPrimes a n).prod ∣ binom a n := by
  apply prod_dvd_of_primes (bigPrimes_nodup a n)
  · intro p hp; exact (mem_bigPrimes.mp hp).2.2
  · intro p hp
    obtain ⟨hpa,hpn,hpr⟩ := mem_bigPrimes.mp hp
    have hdiv := fall_dvd hpa hpn
    rw [← binom_mul_fac] at hdiv
    exact (prime_coprime_fac hpr (by omega)).dvd_of_dvd_mul_left hdiv

theorem bigPrimes_prod_bound (a n : Nat) (h : n ≤ a) (hpos : 0 < a+n) :
    (bigPrimes a n).prod ≤ 2^(a+n-1) :=
  Nat.le_trans (Nat.le_of_dvd (binom_pos a n) (bigPrimes_prod_dvd_binom a n h)) (binom_bound a n hpos)

def Q (n : Nat) : Nat := (primesUpTo n).prod

theorem Q_bound (n : Nat) : Q n ≤ 4^n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hn : n ≤ 1
    · have h : n=0 ∨ n=1 := by omega
      rcases h with rfl | rfl <;> decide
    · let a := (n+1)/2
      let b := n/2
      have hab : a+b=n := by dsimp [a,b]; omega
      have ha : a<n := by dsimp [a]; omega
      have hb : b≤a := by dsimp [a,b]; omega
      have hsum : 2*a+(a+b-1)≤2*n := by dsimp [a,b]; omega
      have hq := ih a ha
      have hlarge := bigPrimes_prod_bound a b hb (by omega)
      have hprod : Q n = Q a * (bigPrimes a b).prod := by
        unfold Q
        rw [← hab,primes_split,List.prod_append_nat]
      rw [hprod]
      calc
        _ ≤ 4^a * 2^(a+b-1) := Nat.mul_le_mul hq hlarge
        _ = 2^(2*a+(a+b-1)) := by rw [Nat.pow_add,Nat.pow_mul]
        _ ≤ 2^(2*n) := Nat.pow_le_pow_right (by decide) hsum
        _ = 4^n := by rw [Nat.pow_mul]

theorem pi_split (a n : Nat) : pi (a+n) = pi a + (bigPrimes a n).length := by
  unfold pi
  rw [primes_split,List.length_append]

-- A linear scan checks the finite base. No repeated primality scans.
def checkPi : Nat → Nat → Nat → Bool
  | 0, _, _ => true
  | t+1, n, c =>
    let c' := c + (if primeB n then 1 else 0)
    (decide (n < 10000 ∨ 8*c' ≤ n)) && checkPi t (n+1) c'

theorem checkPi_sound (t n c : Nat) (hn : 0<n) (hc : c=pi (n-1))
    (h : checkPi t n c = true) : ∀ m, n ≤ m → m<n+t → 10000≤m → 8*pi m≤m := by
  induction t generalizing n c with
  | zero => intro m h1 h2; omega
  | succ t ih =>
    simp only [checkPi,Bool.and_eq_true,decide_eq_true_eq] at h
    let c' := c + (if primeB n then 1 else 0)
    have he : c'=pi n := by
      dsimp [c']
      rw [hc]
      have hh := pi_step (n-1)
      rw [show n-1+1=n by omega] at hh
      exact hh.symm
    intro m hm hm' hm''
    by_cases e : m=n
    · subst m
      have hx : n < 10000 ∨ 8*c'≤n := h.1
      rw [he] at hx
      omega
    · apply ih (n+1) c' (by omega) (by simpa using he) h.2 m (by omega) (by omega) hm''

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pi_base_certificate : checkPi 131071 1 0 = true := by native_decide

theorem pi_base (n : Nat) (hn : 10000≤n) (hn' : n<131072) : 8*pi n ≤ n := by
  apply checkPi_sound 131071 1 0 (by decide) (by decide) pi_base_certificate n (by omega) (by omega) hn

-- Elementary induction: all primes above ceil(n/2) divide the central binomial.
theorem pi_bound (n : Nat) (hn : 10000≤n) : 8*pi n≤n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hb : n<131072
    · exact pi_base n hn hb
    · let a := (n+1)/2
      let b := n/2
      have hab : a+b=n := by dsimp [a,b]; omega
      have ha : a<n := by dsimp [a]; omega
      have ha' : 65536≤a := by dsimp [a]; omega
      have hba : b≤a := by dsimp [a,b]; omega
      have hp := ih a ha (by omega)
      have hlarge := bigPrimes_prod_bound a b hba (by omega)
      have hlower : (2^16)^(bigPrimes a b).length ≤ (bigPrimes a b).prod := by
        apply prod_ge_pow
        intro p hmem
        have := (mem_bigPrimes.mp hmem).1
        omega
      rw [← Nat.pow_mul] at hlower
      have hcount := (Nat.pow_le_pow_iff_right (by decide : 1<2)).mp (Nat.le_trans hlower hlarge)
      have hs := pi_split a b
      rw [hab] at hs
      have haux : a-b≤1 := by dsimp [a,b]; omega
      omega


-- Inverse Bernoulli in integer form.
theorem inverse_bernoulli (t j : Nat) (hj : j≤t+1) :
    (t+1-j)*(t+1)^j ≤ (t+1)*t^j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hstep : (t+1-(j+1))*(t+1) ≤ (t+1-j)*t := by
      rw [show t+1-(j+1)=t-j by omega, show t+1-j=t-j+1 by omega]
      rw [Nat.mul_add,Nat.add_mul,Nat.mul_one,Nat.one_mul]
      omega
    rw [Nat.pow_succ,Nat.pow_succ]
    calc
      _ = ((t+1-(j+1))*(t+1))*(t+1)^j := by ac_rfl
      _ ≤ ((t+1-j)*t)*(t+1)^j := Nat.mul_le_mul_right _ hstep
      _ = ((t+1-j)*(t+1)^j)*t := by ac_rfl
      _ ≤ ((t+1)*t^j)*t := Nat.mul_le_mul_right _ (ih (by omega))
      _ = _ := Nat.mul_assoc ..

-- A rational, logarithm-free substitute for the usual e^2 < 8 estimate.
theorem growth_bound (t : Nat) (ht : 2048≤t) : (t+1)^(2*t) < 8*t^(2*t) := by
  let j := (t+31)/32
  have hj : j≤t+1 := by dsimp [j]; omega
  have hcover : 2*t≤64*j := by dsimp [j]; omega
  have hratio : 1000*(t+1) ≤ 1033*(t+1-j) := by dsimp [j]; omega
  have hpos : 0<t+1-j := by dsimp [j]; omega
  have hB := inverse_bernoulli t j hj
  have hstep : 1000*(t+1)^j ≤ 1033*t^j := by
    apply Nat.le_of_mul_le_mul_left (c:=t+1-j) _ hpos
    calc
      _ = 1000*((t+1-j)*(t+1)^j) := by ac_rfl
      _ ≤ 1000*((t+1)*t^j) := Nat.mul_le_mul_left _ hB
      _ = (1000*(t+1))*t^j := by ac_rfl
      _ ≤ (1033*(t+1-j))*t^j := Nat.mul_le_mul_right _ hratio
      _ = _ := by ac_rfl
  have hpow := Nat.pow_le_pow_left hstep 64
  rw [Nat.mul_pow,Nat.mul_pow, ← Nat.pow_mul, ← Nat.pow_mul] at hpow
  have hc : 1033^64 < 8*1000^64 := by decide
  have htp : 0<t^(j*64) := Nat.pow_pos (by omega)
  have hbig : (t+1)^(j*64) < 8*t^(j*64) := by
    apply Nat.lt_of_mul_lt_mul_left (a:=1000^64)
    calc
      _ ≤ 1033^64*t^(j*64) := hpow
      _ < (8*1000^64)*t^(j*64) := Nat.mul_lt_mul_of_pos_right hc htp
      _ = _ := by ac_rfl
  let r := j*64-2*t
  have hr : 2*t+r=j*64 := by dsimp [r]; omega
  have hmul := Nat.mul_le_mul_left ((t+1)^(2*t)) (Nat.pow_le_pow_left (by omega : t≤t+1) r)
  have hfin : (t+1)^(2*t)*t^r < (8*t^(2*t))*t^r := by
    calc
      _ ≤ (t+1)^(2*t)*(t+1)^r := hmul
      _ = (t+1)^(j*64) := by rw [← Nat.pow_add,hr]
      _ < 8*t^(j*64) := hbig
      _ = _ := by rw [← hr,Nat.pow_add,Nat.mul_assoc]
  exact Nat.lt_of_mul_lt_mul_right hfin


-- A rank bound valid for every increasing list of distinct primes.
theorem rank_le_pi (l : List Nat) (hs : l.Pairwise (· < ·)) (hp : ∀ p ∈ l, Prime p)
    (i : Nat) (hi : i<l.length) : i+1≤pi l[i] := by
  have hn : l.Nodup := hs.imp (fun h => Nat.ne_of_lt h)
  have hsub : l.take (i+1) ⊆ primesUpTo l[i] := by
    intro p hmem
    obtain ⟨j,hj,hjp⟩ := List.mem_take_iff_getElem.mp hmem
    have hj' : j<l.length := by omega
    have hji : j≤i := by omega
    have hle : l[j]≤l[i] := by
      by_cases he : j=i
      · subst j; exact Nat.le_refl _
      · exact Nat.le_of_lt (hs.rel_getElem_of_lt hj' hi (by omega))
    apply mem_primesUpTo.mpr
    exact ⟨hjp ▸ hle,hp p (List.mem_of_mem_take hmem)⟩
  have hlen := (hn.sublist (List.take_sublist (i+1) l)).length_le_of_subset hsub
  rw [List.length_take, Nat.min_eq_left (by omega)] at hlen
  exact hlen

theorem pi_mono {a b : Nat} (h : a≤b) : pi a≤pi b := by
  apply (primesUpTo_nodup a).length_le_of_subset
  intro p hmem
  obtain ⟨hle,hp⟩ := mem_primesUpTo.mp hmem
  exact mem_primesUpTo.mpr ⟨by omega,hp⟩

def prefixPrimes : List Nat := primesUpTo 20000

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem prefixPrimes_mem {p : Nat} : p ∈ prefixPrimes ↔ p≤20000 ∧ Prime p := @mem_primesUpTo p 20000

theorem prefixPrimes_sorted : prefixPrimes.Pairwise (· < ·) := primesUpTo_sorted 20000

attribute [irreducible] prefixPrimes

def P (n : Nat) : Nat := (prefixPrimes.take n).prod

set_option maxHeartbeats 0 in
theorem prefix_long : 2048≤prefixPrimes.length := by native_decide

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem pi_lt_prefix_index (i p : Nat) (hi : i<prefixPrimes.length)
    (h : p<prefixPrimes[i]) : pi p≤i := by
  have hs := prefixPrimes_sorted
  have hmax := (prefixPrimes_mem.mp (List.getElem_mem hi)).1
  have hsub : primesUpTo p ⊆ prefixPrimes.take i := by
    intro q hq
    obtain ⟨hqp,hpr⟩ := mem_primesUpTo.mp hq
    have hm : q ∈ prefixPrimes := prefixPrimes_mem.mpr ⟨by omega,hpr⟩
    obtain ⟨j,hj,he⟩ := List.mem_iff_getElem.mp hm
    have hji : j<i := by
      by_cases hlt : j<i
      · exact hlt
      · by_cases heq : i=j
        · subst j; omega
        · have hh := hs.rel_getElem_of_lt hi hj (by omega : i<j)
          omega
    exact List.mem_take_iff_getElem.mpr ⟨j,by omega,he⟩
  have hlen := (primesUpTo_nodup p).length_le_of_subset hsub
  rw [List.length_take, Nat.min_eq_left (by omega)] at hlen
  exact hlen

theorem prefix_index_le (l : List Nat) (hs : l.Pairwise (· < ·)) (hp : ∀ p ∈ l, Prime p)
    (i : Nat) (hi : i<l.length) (hj : i<prefixPrimes.length) : prefixPrimes[i]≤l[i] := by
  have h := rank_le_pi l hs hp i hi
  by_cases hle : prefixPrimes[i]≤l[i]
  · exact hle
  · have hh := pi_lt_prefix_index i l[i] hj (by omega)
    omega

theorem prefix_prod_le (l : List Nat) (hs : l.Pairwise (· < ·)) (hp : ∀ p ∈ l, Prime p)
    (n : Nat) (hn : n≤l.length) (hn' : n≤prefixPrimes.length) : P n≤(l.take n).prod := by
  induction n with
  | zero => simp [P]
  | succ n ih =>
    have h0 := ih (by omega) (by omega)
    have hi : n<l.length := by omega
    have hj : n<prefixPrimes.length := by omega
    have h1 := prefix_index_le l hs hp n hi hj
    unfold P at *
    rw [List.take_succ_eq_append_getElem hj,List.take_succ_eq_append_getElem hi,List.prod_append_nat,List.prod_append_nat]
    simpa using Nat.mul_le_mul h0 h1

theorem large_index_bound (l : List Nat) (hs : l.Pairwise (· < ·)) (hp : ∀ p ∈ l, Prime p)
    (i : Nat) (hi : i<l.length) (hlarge : 2048≤i) : 8*(i+1)≤l[i] := by
  have h := rank_le_pi l hs hp i hi
  have hbig : 10000≤l[i] := by
    by_cases hbig : 10000≤l[i]
    · exact hbig
    · have hsmall := pi_mono (by omega : l[i]≤10000)
      have hb := pi_bound 10000 (by decide)
      omega
  have hb := pi_bound l[i] hbig
  omega

-- Only this single explicit base is needed for the unbounded product induction.
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem primorial_base : 2049^(2*2048) < P 2048 * fac 2048 := by native_decide

theorem primorial_tail_aux (l : List Nat) (hs : l.Pairwise (· < ·)) (hp : ∀ p ∈ l, Prime p)
    (j : Nat) (hn : 2048+j≤l.length) :
    (2048+j+1)^(2*(2048+j)) < (l.take (2048+j)).prod*fac (2048+j) := by
  induction j with
  | zero =>
    have h := prefix_prod_le l hs hp 2048 (by omega) prefix_long
    exact Nat.lt_of_lt_of_le primorial_base (Nat.mul_le_mul_right _ h)
  | succ j ih =>
    let t := 2048+j
    have ht : 2048≤t := by dsimp [t]; omega
    have hlen : t+1≤l.length := by dsimp [t]; omega
    have hprev : (t+1)^(2*t) < (l.take t).prod*fac t := ih (by omega)
    have hindex := large_index_bound l hs hp t (by omega) ht
    have hmul := Nat.mul_le_mul (Nat.le_of_lt hprev) (Nat.mul_le_mul_right (t+1) hindex)
    have hpow : (t+1+1)^(2*(t+1)) < 8*(t+1)^(2*(t+1)) := growth_bound (t+1) (by omega)
    have hpow2 : (t+1)^(2*t)*(8*(t+1)*(t+1)) = 8*(t+1)^(2*(t+1)) := by
      rw [show 2*(t+1)=2*t+2 by omega,Nat.pow_add,Nat.pow_succ,Nat.pow_succ]
      simp only [Nat.pow_zero,Nat.one_mul]
      ac_rfl
    have hrec : (l.take (t+1)).prod*fac (t+1) = ((l.take t).prod*fac t)*(l[t]*(t+1)) := by
      rw [List.take_succ_eq_append_getElem (by omega),List.prod_append_nat,fac_step]
      simp only [List.prod_cons,List.prod_nil,Nat.mul_one]
      ac_rfl
    change (t+1+1)^(2*(t+1)) < (l.take (t+1)).prod*fac (t+1)
    rw [hrec]
    exact Nat.lt_of_lt_of_le hpow (hpow2 ▸ hmul)

theorem primorial_tail (l : List Nat) (hs : l.Pairwise (· < ·)) (hp : ∀ p ∈ l, Prime p)
    (n : Nat) (hn : 2048≤n) (hlen : n≤l.length) :
    (n+1)^(2*n)<(l.take n).prod*fac n := by
  have h := primorial_tail_aux l hs hp (n-2048) (by omega)
  rwa [show 2048+(n-2048)=n by omega] at h


theorem div_interval_iff (a b p : Nat) (hp : 0<p) :
    a/p < b/p ↔ ∃ t, a<t ∧ t≤b ∧ p∣t := by
  constructor
  · intro h
    let m := a/p+1
    have h1 : a<m*p := (Nat.div_lt_iff_lt_mul hp).mp (by dsimp [m]; omega)
    have h2 : m*p≤b := (Nat.le_div_iff_mul_le hp).mp (by dsimp [m]; omega)
    exact ⟨m*p,h1,h2,Nat.dvd_mul_left p m⟩
  · rintro ⟨t,ha,hb,m,rfl⟩
    have h1 : a/p<m := (Nat.div_lt_iff_lt_mul hp).mpr (by rwa [Nat.mul_comm])
    have h2 : m≤b/p := (Nat.le_div_iff_mul_le hp).mpr (by rwa [Nat.mul_comm])
    omega

def windowFactors (a n : Nat) : List Nat :=
  (primesUpTo (a+n)).filter (fun p => decide (a/p < (a+n)/p))

theorem mem_windowFactors {a n p : Nat} : p ∈ windowFactors a n ↔ Prime p ∧ p∣fall a n := by
  simp only [windowFactors,List.mem_filter,mem_primesUpTo,decide_eq_true_eq]
  constructor
  · rintro ⟨⟨_,hp⟩,hd⟩
    exact ⟨hp,(prime_dvd_fall hp).mpr ((div_interval_iff a (a+n) p (by have := hp.1; omega)).mp hd)⟩
  · rintro ⟨hp,hd⟩
    obtain ⟨t,ht,ht',htd⟩ := (prime_dvd_fall hp).mp hd
    exact ⟨⟨by have := Nat.le_of_dvd (by omega : 0<t) htd; omega,hp⟩,
      (div_interval_iff a (a+n) p (by have := hp.1; omega)).mpr ⟨t,ht,ht',htd⟩⟩

theorem window_sorted (a n : Nat) : (windowFactors a n).Pairwise (· < ·) :=
  List.Pairwise.sublist List.filter_sublist (primesUpTo_sorted (a+n))

theorem window_prime_dvd (a n p : Nat) (hp : p ∈ windowFactors a n) : p ∣ Q n * binom a n := by
  obtain ⟨hpr,hd⟩ := mem_windowFactors.mp hp
  by_cases h : p≤n
  · have hq : p∣Q n := (prime_dvd_prod hpr _).mpr ⟨p,mem_primesUpTo.mpr ⟨h,hpr⟩,Nat.dvd_refl p⟩
    exact Nat.dvd_mul_right_of_dvd hq _
  · rw [← binom_mul_fac] at hd
    have hb := (prime_coprime_fac hpr (by omega)).dvd_of_dvd_mul_left hd
    exact Nat.dvd_mul_left_of_dvd hb _

theorem window_product_bound (a n : Nat) : (windowFactors a n |>.take n).prod * fac n ≤ Q n * fall a n := by
  let l := (windowFactors a n).take n
  have hs : l.Pairwise (· < ·) := List.Pairwise.sublist (List.take_sublist n _) (window_sorted a n)
  have hnd : l.Nodup := hs.imp (fun h => Nat.ne_of_lt h)
  have hp : ∀ p ∈ l, Prime p := fun p hp => (mem_windowFactors.mp (List.mem_of_mem_take hp)).1
  have hd : l.prod ∣ Q n * binom a n := prod_dvd_of_primes hnd hp (fun p hp => window_prime_dvd a n p (List.mem_of_mem_take hp))
  have hQ : 0<Q n := prod_pos_of_pos _ (fun p hp => by have := (mem_primesUpTo.mp hp).2.1; omega)
  have hle := Nat.le_of_dvd (Nat.mul_pos hQ (binom_pos a n)) hd
  have hmul := Nat.mul_le_mul_right (fac n) hle
  change l.prod*fac n ≤ Q n*fall a n
  rw [← binom_mul_fac]
  simpa only [Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm] using hmul

theorem symmetric_pair (k d : Nat) : (k-d)*(k+d) ≤ k*k := by
  rw [Nat.mul_add,Nat.sub_mul k d k]
  have h := Nat.mul_le_mul_right d (Nat.sub_le k d)
  by_cases hd : d≤k
  · have h2 := Nat.mul_le_mul_right k hd
    rw [Nat.mul_comm k d] at h
    omega
  · rw [Nat.sub_eq_zero_of_le (by omega : k≤d)] at h ⊢
    simp

theorem symmetric_product (c k : Nat) (h : c<k) : fall (k-c-1) (2*c+1) ≤ k^(2*c+1) := by
  induction c with
  | zero => simp [fall]; omega
  | succ c ih =>
    have hp := ih (by omega)
    have hrec : fall (k-(c+1)-1) (2*(c+1)+1) = ((k-(c+1))*(k+(c+1)))*fall (k-c-1) (2*c+1) := by
      rw [show 2*(c+1)+1=(2*c+1+1)+1 by omega, fall]
      rw [show k-(c+1)-1+(2*c+1+1)+1=k+(c+1) by omega]
      rw [fall_first]
      rw [show k-(c+1)-1+1=k-(c+1) by omega,show k-(c+1)=k-c-1 by omega]
      ac_rfl
    rw [hrec,show 2*(c+1)+1=(2*c+1)+2 by omega,Nat.pow_add]
    rw [Nat.mul_comm (k^(2*c+1))]
    exact Nat.mul_le_mul (by simpa [Nat.pow_succ] using symmetric_pair k (c+1)) hp


def omegaWindow (c k : Nat) : Nat := (windowFactors (k-c-1) (2*c+1)).length

theorem literal_window_factors (c k p : Nat) (hc : c<k) :
    p ∈ windowFactors (k-c-1) (2*c+1) ↔ Prime p ∧ ∃ t, k-c≤t ∧ t≤k+c ∧ p∣t := by
  rw [mem_windowFactors]
  constructor
  · rintro ⟨hp,hd⟩
    obtain ⟨t,ht,ht',htd⟩ := (prime_dvd_fall hp).mp hd
    exact ⟨hp,t,by omega,by omega,htd⟩
  · rintro ⟨hp,t,ht,ht',htd⟩
    exact ⟨hp,(prime_dvd_fall hp).mpr ⟨t,by omega,by omega,htd⟩⟩

def checkMiddle : Bool := (List.range 2048).all fun n =>
  decide (n<121 ∨ n%2=0 ∨ Q n*((n+1)/2)^(2*n)<P n*fac n)

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem middle_check : checkMiddle = true := by native_decide

theorem middle_bound (n : Nat) (hn : 121≤n) (hn' : n<2048) (ho : n%2=1) :
    Q n*((n+1)/2)^(2*n)<P n*fac n := by
  have h := List.all_eq_true.mp middle_check n (List.mem_range.mpr hn')
  have h' := of_decide_eq_true h
  rcases h' with h' | h' | h'
  · omega
  · omega
  · exact h'

theorem square_window_upper (c k : Nat) (hc : c<k) (hk : k≤(c+1)*(c+1)) :
    fall (k-c-1) (2*c+1) ≤ (c+1)^(2*(2*c+1)) := by
  have h := Nat.pow_le_pow_left hk (2*c+1)
  rw [← Nat.pow_two (c+1), ← Nat.pow_mul] at h
  exact Nat.le_trans (symmetric_product c k hc) h

theorem square_window_strict (c k : Nat) (hc : c<k) (hk : k≤(c+1)*(c+1)) (hlarge : 60≤c) :
    omegaWindow c k < 2*c+1 := by
  let n := 2*c+1
  let a := k-c-1
  let l := windowFactors a n
  have hs : l.Pairwise (· < ·) := window_sorted a n
  have hp : ∀ p ∈ l, Prime p := fun p hm => (mem_windowFactors.mp hm).1
  have hu : (l.take n).prod*fac n ≤ Q n*(c+1)^(2*n) :=
    Nat.le_trans (window_product_bound a n) (Nat.mul_le_mul_left _ (square_window_upper c k hc hk))
  change l.length<n
  by_cases hlt : l.length<n
  · exact hlt
  exfalso
  have hlen : n≤l.length := by omega
  by_cases hn : n<2048
  · have hmid := middle_bound n (by dsimp [n]; omega) hn (by dsimp [n]; omega)
    have he : (n+1)/2=c+1 := by dsimp [n]; omega
    rw [he] at hmid
    have hb := prefix_prod_le l hs hp n hlen (Nat.le_trans (Nat.le_of_lt hn) prefix_long)
    have hh := Nat.mul_le_mul_right (fac n) hb
    omega
  · have ht := primorial_tail l hs hp n (by omega) hlen
    have hq := Nat.mul_le_mul_right ((c+1)^(2*n)) (Q_bound n)
    have he : 4^n*(c+1)^(2*n) = (n+1)^(2*n) := by
      rw [show n+1=2*(c+1) by dsimp [n]; omega, Nat.mul_pow, Nat.pow_mul 2 2 n]
    rw [he] at hq
    omega

def equalityCenters (k : Nat) : Prop := k=4 ∨ k=9 ∨ k=14 ∨ k=16 ∨ k=34 ∨ k=36 ∨ k=64

instance (k : Nat) : Decidable (equalityCenters k) := by unfold equalityCenters; infer_instance

def checkSmall : Bool := (List.range 60).all fun c =>
  (List.range (2*c+1)).all fun i =>
    let k := c*c+1+i
    let w := omegaWindow c k
    decide (c=0 ∨ (w≤2*c+1 ∧ (w=2*c+1 ↔ equalityCenters k)))

set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
theorem small_check : checkSmall = true := by native_decide

theorem square_expand (c : Nat) : (c+1)*(c+1) = c*c+2*c+1 := by
  rw [Nat.add_mul,Nat.mul_add,Nat.one_mul,Nat.mul_one]
  omega

theorem paseman (c k : Nat) (hc : 0<c) (hlo : c*c<k) (hhi : k≤(c+1)*(c+1)) :
    omegaWindow c k≤2*c+1 ∧ (omegaWindow c k=2*c+1 ↔ equalityCenters k) := by
  have hck : c<k := Nat.lt_of_le_of_lt (by simpa using Nat.mul_le_mul_left c hc) hlo
  by_cases hs : c<60
  · let i := k-c*c-1
    have hhi' := square_expand c
    have hi : i<2*c+1 := by dsimp [i]; omega
    have hsmall := List.all_eq_true.mp (List.all_eq_true.mp small_check c (List.mem_range.mpr hs)) i (List.mem_range.mpr hi)
    have h := of_decide_eq_true hsmall
    have he : c*c+1+i=k := by dsimp [i]; omega
    rw [he] at h
    exact h.resolve_left (by omega)
  · have h := square_window_strict c k hck hhi (by omega)
    have hc2 : 3600≤c*c := Nat.mul_le_mul (by omega : 60≤c) (by omega : 60≤c)
    have hn : ¬ equalityCenters k := by unfold equalityCenters; omega
    exact ⟨by omega,⟨fun he => False.elim (by omega),fun he => False.elim (hn he)⟩⟩

#print axioms paseman
#print axioms literal_window_factors
#print axioms window_sorted

end Paseman51
