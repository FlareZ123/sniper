import Std

namespace SixthPower35

def N : Nat := 171639364985380071718335412164807261962536146398789996614919174956958214546273091021312980048506914010415501483946652277613477388219379747046865764925216499989545386474607804981607339677008463594472235199401407995988811797281982123541645350508374530420901849
def A : Nat := 3786247323524504
def B : Nat := 890090614506281766617550
def L : Nat := 1685051603434345196605206132018310722600
def c : Nat := 293472415133635707392761858211732986049
def root : Nat := 7454802631623611664351925186831970383222381

theorem root_upper : N < (root+1)^6 := by decide
theorem root_lower : root^6 ≤ N := by decide
theorem n_positive : 0 < N := by decide
theorem lcm_ab : A.lcm B = L := by decide
theorem l_pos : 0 < L := by decide

theorem crt_unique (x y : Nat) (hx : x < L) (hy : y < L)
    (ha : x % A = y % A) (hb : x % B = y % B) : x = y := by
  by_cases h : x < y
  · have hA : A ∣ y-x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq ha.symm)
    have hB : B ∣ y-x := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hb.symm)
    have hd := Nat.lcm_dvd hA hB
    rw [lcm_ab] at hd
    have hl := Nat.le_of_dvd (show 0 < y-x by omega) hd
    omega
  · by_cases h' : y < x
    · have hA : A ∣ x-y := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq ha)
      have hB : B ∣ x-y := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq hb)
      have hd := Nat.lcm_dvd hA hB
      rw [lcm_ab] at hd
      have hl := Nat.le_of_dvd (show 0 < x-y by omega) hd
      omega
    · omega

theorem class_one (r : Nat) (ha : r % A = 1) (hb : r % B = 1) : r % L = 1 := by
  apply crt_unique (r % L) 1 (Nat.mod_lt r l_pos) (by decide)
  · rw [Nat.mod_mod_of_dvd _ (show A ∣ L by decide), ha]
    decide
  · rw [Nat.mod_mod_of_dvd _ (show B ∣ L by decide), hb]
    decide

theorem class_minus (r : Nat) (ha : r % A = 1) (hb : r % B = B-1) : r % L = c := by
  apply crt_unique (r % L) c (Nat.mod_lt r l_pos) (by decide)
  · rw [Nat.mod_mod_of_dvd _ (show A ∣ L by decide), ha]
    decide
  · rw [Nat.mod_mod_of_dvd _ (show B ∣ L by decide), hb]
    decide

-- Exactly 4424 candidates in each class. List reduction avoids recursive
-- Fin forall expansion, while List.all_eq_true bridges every index.
set_option maxRecDepth 30000 in
set_option maxHeartbeats 100000000 in
theorem exhaust_one_list : (List.range 4424).all (fun i => (1+L*(i+1)).gcd N == 1) = true := by decide

set_option maxRecDepth 30000 in
set_option maxHeartbeats 100000000 in
theorem exhaust_minus_list : (List.range 4424).all (fun i => (c+L*i).gcd N == 1) = true := by decide

theorem exhaust_one (i : Fin 4424) : (1+L*(i.val+1)).Coprime N := by
  have h := List.all_eq_true.mp exhaust_one_list i.val (List.mem_range.mpr i.isLt)
  simpa [Nat.coprime_iff_gcd_eq_one] using h

theorem exhaust_minus (i : Fin 4424) : (c+L*i.val).Coprime N := by
  have h := List.all_eq_true.mp exhaust_minus_list i.val (List.mem_range.mpr i.isLt)
  simpa [Nat.coprime_iff_gcd_eq_one] using h

-- Exact formal exhaustion: a hypothetical sixth-power divisor satisfying the
-- prime-order/Lucas congruences is impossible, with no bound on r assumed.
theorem no_small_in_classes (r : Nat) (hr : 2 ≤ r) (hroot : r ≤ root) (hd : r ∣ N)
    (ha : r % A = 1) (hb : r % B = 1 ∨ r % B = B-1) : False := by
  have hmod := Nat.mod_add_div r L
  rcases hb with h | h
  · have hc := class_one r ha h
    rw [hc] at hmod
    have hq : 1 ≤ r / L := by
      by_cases hq : r / L = 0
      · rw [hq,Nat.mul_zero,Nat.add_zero] at hmod
        omega
      · exact Nat.pos_of_ne_zero hq
    have hqmax : r / L ≤ 4424 := by
      by_cases hq' : r / L ≤ 4424
      · exact hq'
      · have hlt : 4425 ≤ r / L := by omega
        have hm := Nat.mul_le_mul_left L hlt
        have hc' : root < 1+L*4425 := by decide
        omega
    have he : r/L-1+1 = r/L := by omega
    have ht := exhaust_one ⟨r/L-1, by omega⟩
    change (1+L*(r/L-1+1)).Coprime N at ht
    rw [he,hmod] at ht
    have he := ht.eq_one_of_dvd hd
    omega
  · have hc := class_minus r ha h
    rw [hc] at hmod
    have hqmax : r / L < 4424 := by
      by_cases hq' : r / L < 4424
      · exact hq'
      · have hlt : 4424 ≤ r / L := by omega
        have hm := Nat.mul_le_mul_left L hlt
        have hc' : root < c+L*4424 := by decide
        omega
    have ht := exhaust_minus ⟨r/L,hqmax⟩
    change (c+L*(r/L)).Coprime N at ht
    rw [hmod] at ht
    have he := ht.eq_one_of_dvd hd
    omega

theorem no_sixth_in_classes (r : Nat) (hr : 2 ≤ r) (hd : r^6 ∣ N)
    (ha : r % A = 1) (hb : r % B = 1 ∨ r % B = B-1) : False := by
  have hpow := Nat.le_of_dvd n_positive hd
  have hroot : r ≤ root := by
    by_cases h : r ≤ root
    · exact h
    · have hle : root+1 ≤ r := by omega
      have hl := Nat.pow_le_pow_left hle 6
      have hu := root_upper
      omega
  have hrdiv : r ∣ r^6 := by
    exact ⟨r^5, by rw [← Nat.pow_succ']⟩
  exact no_small_in_classes r hr hroot (Nat.dvd_trans hrdiv hd) ha hb

#print axioms no_sixth_in_classes
end SixthPower35

namespace SixthPower35

-- All modular arithmetic is kernel reduction, not execution of an untrusted
-- checker. Nat.powMod_def relates the binary algorithm to actual powers.
def orderPairs : List (Nat × Nat) := [(2,3),(257,2),(8329,2),(4567,2),(48413,2)]
def lucasFactors : List Nat := [2,3,5,7,1001563,6666449,18137359]

set_option maxRecDepth 50000 in
set_option maxHeartbeats 10000000 in
theorem fermat_cert : orderPairs.all (fun qb =>
  (N-1) % qb.1 == 0 && qb.2.powMod (N-1) N == 1 &&
  Nat.gcd (qb.2.powMod ((N-1)/qb.1) N - 1) N == 1) = true := by decide

-- In the quadratic algebra x^2=x-28, multiply (a+bx)(c+dx).
-- N-28 represents -28 modulo N.
def quadMul (m : Nat) (p q : Nat × Nat) : Nat × Nat :=
  ((p.1*q.1 + (m-28)*p.2*q.2)%m,
   (p.1*q.2 + p.2*q.1 + p.2*q.2)%m)

def quadPowFuel (m : Nat) : Nat → (Nat × Nat) → Nat → (Nat × Nat)
  | 0, _, _ => (1%m,0)
  | fuel+1, p, n =>
    if n=0 then (1%m,0)
    else
      let r := quadPowFuel m fuel (quadMul m p p) (n/2)
      if n%2=1 then quadMul m r p else r

def lucasMod (n : Nat) : Nat := (quadPowFuel N 860 (0,1) n).2

set_option maxRecDepth 50000 in
set_option maxHeartbeats 10000000 in
theorem lucas_zero : lucasMod (N+1) = 0 := by decide

set_option maxRecDepth 50000 in
set_option maxHeartbeats 10000000 in
theorem lucas_cert : lucasFactors.all (fun q =>
    (N+1)%q == 0 && Nat.gcd (lucasMod ((N+1)/q)) N == 1) = true := by decide

theorem basic_cert : A = 2^3*257*8329*4567*48413 ∧
  B = 2*3*5^2*7^2*1001563*6666449*18137359 ∧
  A ∣ N-1 ∧ B ∣ N+1 ∧ Nat.gcd (2*28*111) N = 1 := by decide

#print axioms fermat_cert
#print axioms lucas_zero
#print axioms lucas_cert
#print axioms basic_cert
end SixthPower35

namespace SixthPower35
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
variable {K : Type} [Field K]

-- A field in which m=0 sees the ordinary residue arithmetic modulo m.
theorem cast_mod (n m : Nat) (hm : (m : K) = 0) :
    ((n%m : Nat) : K) = (n : K) := by
  have h := congrArg (fun t : Nat => (t : K)) (Nat.mod_add_div n m)
  rw [Semiring.natCast_add, Semiring.natCast_mul, hm, Semiring.zero_mul, Semiring.add_zero] at h
  exact h

theorem cast_gcd_zero (m n : Nat) (hm : (m : K) = 0) (hn : (n : K) = 0) :
    ((m.gcd n : Nat) : K) = 0 := by
  induction m using Nat.strongRecOn generalizing n with
  | ind m ih =>
    by_cases hz : m = 0
    · subst m
      simpa using hn
    · rw [Nat.gcd_rec]
      apply ih (n%m) (Nat.mod_lt n (Nat.pos_of_ne_zero hz)) m
      · rw [cast_mod n m hm, hn]
      · exact hm

theorem coprime_cast_ne_zero (n m : Nat) (hm : (m : K) = 0)
    (hg : n.gcd m = 1) : (n : K) ≠ 0 := by
  intro hn
  have h := cast_gcd_zero n m hn hm
  rw [hg,Semiring.natCast_one] at h
  exact Field.zero_ne_one h.symm

theorem cast_powMod (b e m : Nat) (hm : (m : K) = 0) :
    ((b.powMod e m : Nat) : K) = (b : K)^e := by
  rw [Nat.powMod_def,cast_mod _ _ hm,Semiring.natCast_pow]

def evalQuad (x : K) (p : Nat × Nat) : K := (p.1 : K) + (p.2 : K)*x

set_option maxHeartbeats 2000000 in
theorem evalQuad_mul (m : Nat) (hm : (m : K) = 0) (hm28 : 28 ≤ m)
    (x : K) (hx : x*x = x-28) (p q : Nat × Nat) :
    evalQuad x (quadMul m p q) = evalQuad x p * evalQuad x q := by
  have hsum : m-28+28=m := by omega
  have hminus := congrArg (fun n : Nat => (n : K)) hsum
  rw [Semiring.natCast_add, hm] at hminus
  have hc : ((m-28 : Nat) : K) = -28 := by
    rw [← Semiring.ofNat_eq_natCast 28] at hminus
    grind
  unfold evalQuad quadMul
  simp only [cast_mod _ m hm,Semiring.natCast_add,Semiring.natCast_mul,hc]
  grind

theorem evalQuad_one (m : Nat) (hm : (m : K) = 0) (x : K) :
    evalQuad x (1%m,0) = 1 := by
  unfold evalQuad
  simp [cast_mod _ _ hm,Semiring.natCast_one,Semiring.natCast_zero,Semiring.zero_mul,Semiring.add_zero]

theorem evalQuad_x (x : K) : evalQuad x (0,1) = x := by
  unfold evalQuad
  simp [Semiring.natCast_zero,Semiring.natCast_one,Semiring.one_mul,Semiring.add_comm 0 x,Semiring.add_zero]

set_option maxHeartbeats 4000000 in
theorem evalQuad_pow (m : Nat) (hm : (m : K) = 0) (hm28 : 28 ≤ m)
    (x : K) (hx : x*x = x-28) (fuel : Nat) (p : Nat × Nat) (n : Nat)
    (hn : n < 2^fuel) : evalQuad x (quadPowFuel m fuel p n) = evalQuad x p ^ n := by
  induction fuel generalizing p n with
  | zero =>
    have hz : n=0 := by simpa using hn
    subst n
    rw [quadPowFuel,evalQuad_one m hm,Semiring.pow_zero]
  | succ f ih =>
    by_cases hz : n=0
    · subst n
      rw [quadPowFuel,ite_eq_left rfl,evalQuad_one m hm,Semiring.pow_zero]
    · have hhalf : n/2 < 2^f := by
        rw [Nat.pow_succ] at hn
        omega
      have he := ih (quadMul m p p) (n/2) hhalf
      rw [evalQuad_mul m hm hm28 x hx] at he
      rw [CommSemiring.mul_pow, ← Semiring.pow_add] at he
      simp only [quadPowFuel,ite_eq_right hz]
      by_cases ho : n%2=1
      · rw [ite_eq_left ho,evalQuad_mul m hm hm28 x hx,he,← Semiring.pow_succ]
        congr 1
        omega
      · rw [ite_eq_right ho,he]
        congr 1
        omega

theorem lucas_power_relation (hm : (N : K) = 0) (x y : K)
    (hx : x*x = x-28) (hy : y*y = y-28) (n : Nat) (hn : n < 2^860) :
    x^n-y^n = (lucasMod n : K)*(x-y) := by
  have ex := evalQuad_pow N hm (by decide) x hx 860 (0,1) n hn
  have ey := evalQuad_pow N hm (by decide) y hy 860 (0,1) n hn
  rw [evalQuad_x] at ex ey
  unfold evalQuad at ex ey
  unfold lucasMod
  grind

#print axioms lucas_power_relation
#print axioms cast_gcd_zero
end SixthPower35

namespace SixthPower35

def PrimeN (q : Nat) : Prop := 2 ≤ q ∧ ∀ d : Nat, d ∣ q → d=1 ∨ d=q

theorem prime_of_trial (q b : Nat) (hq : 2 ≤ q) (hb : q < (b+1)^2)
    (ht : (List.range (b-1)).all (fun i => q%(i+2) != 0) = true) : PrimeN q := by
  refine ⟨hq, ?_⟩
  intro d hd
  by_cases h1 : d=1
  · exact Or.inl h1
  · by_cases hq' : d=q
    · exact Or.inr hq'
    · exfalso
      rcases hd with ⟨e,he⟩
      have hd2 : 2 ≤ d := by
        by_cases hd0 : d=0
        · rw [hd0,Nat.zero_mul] at he
          omega
        · omega
      have he2 : 2 ≤ e := by
        by_cases he0 : e=0
        · rw [he0,Nat.mul_zero] at he
          omega
        · by_cases he1 : e=1
          · rw [he1,Nat.mul_one] at he
            omega
          · omega
      have hex : d ≤ b ∨ e ≤ b := by
        by_cases hd' : d ≤ b
        · exact Or.inl hd'
        · by_cases he' : e ≤ b
          · exact Or.inr he'
          · have hmul := Nat.mul_le_mul (show b+1 ≤ d by omega) (show b+1 ≤ e by omega)
            rw [← he] at hmul
            rw [Nat.pow_succ,Nat.pow_one] at hb
            omega
      rcases hex with hd' | he'
      · have hmem : d-2 ∈ List.range (b-1) := List.mem_range.mpr (by omega)
        have hbad := List.all_eq_true.mp ht (d-2) hmem
        have hs : d-2+2=d := by omega
        rw [hs] at hbad
        have hzero : q % d = 0 := Nat.mod_eq_zero_of_dvd ⟨e,he⟩
        simp [hzero] at hbad
      · have hmem : e-2 ∈ List.range (b-1) := List.mem_range.mpr (by omega)
        have hbad := List.all_eq_true.mp ht (e-2) hmem
        have hs : e-2+2=e := by omega
        rw [hs] at hbad
        have hzero : q % e = 0 := Nat.mod_eq_zero_of_dvd ⟨d,by rw [he,Nat.mul_comm]⟩
        simp [hzero] at hbad

theorem prime2 : PrimeN 2 := prime_of_trial 2 1 (by decide) (by decide) (by decide)
theorem prime3 : PrimeN 3 := prime_of_trial 3 1 (by decide) (by decide) (by decide)
theorem prime5 : PrimeN 5 := prime_of_trial 5 2 (by decide) (by decide) (by decide)
theorem prime7 : PrimeN 7 := prime_of_trial 7 2 (by decide) (by decide) (by decide)
theorem prime257 : PrimeN 257 := prime_of_trial 257 16 (by decide) (by decide) (by decide)
theorem prime8329 : PrimeN 8329 := prime_of_trial 8329 91 (by decide) (by decide) (by decide)
theorem prime4567 : PrimeN 4567 := prime_of_trial 4567 67 (by decide) (by decide) (by decide)
theorem prime48413 : PrimeN 48413 := prime_of_trial 48413 220 (by decide) (by decide) (by decide)
set_option maxRecDepth 30000 in
theorem prime1001563 : PrimeN 1001563 := prime_of_trial 1001563 1000 (by decide) (by decide) (by decide)
set_option maxRecDepth 30000 in
theorem prime6666449 : PrimeN 6666449 := prime_of_trial 6666449 2581 (by decide) (by decide) (by decide)
set_option maxRecDepth 30000 in
theorem prime18137359 : PrimeN 18137359 := prime_of_trial 18137359 4258 (by decide) (by decide) (by decide)

theorem prime_coprime (q n : Nat) (hp : PrimeN q) (hnd : ¬ q ∣ n) : q.Coprime n := by
  rw [Nat.coprime_iff_gcd_eq_one]
  rcases hp.2 (q.gcd n) (Nat.gcd_dvd_left q n) with h | h
  · exact h
  · have hd := Nat.gcd_dvd_right q n
    rw [h] at hd
    exact False.elim (hnd hd)

open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
variable {K : Type} [Field K]

theorem period_multiple (x : K) (m k : Nat) (hm : x^m=1) : x^(m*k)=1 := by
  induction k with
  | zero => rw [Nat.mul_zero,Semiring.pow_zero]
  | succ k ih => rw [Nat.mul_succ,Semiring.pow_add,ih,hm,Semiring.mul_one]

theorem period_mod (x : K) (m n : Nat) (hm : x^m=1) (hn : x^n=1) : x^(n%m)=1 := by
  have he := Nat.mod_add_div n m
  have h := period_multiple x m (n/m) hm
  rw [← he,Semiring.pow_add,h,Semiring.mul_one] at hn
  exact hn

theorem period_gcd (x : K) (m n : Nat) (hm : x^m=1) (hn : x^n=1) : x^(m.gcd n)=1 := by
  induction m using Nat.strongRecOn generalizing n with
  | ind m ih =>
    by_cases hz : m=0
    · subst m
      simpa using hn
    · rw [Nat.gcd_rec]
      exact ih (n%m) (Nat.mod_lt n (Nat.pos_of_ne_zero hz)) m (period_mod x m n hm hn) hm

theorem period_factor (x : K) (m k q e : Nat) (hp : PrimeN q) (hd : q^e ∣ m)
    (hm : x^m=1) (hk : x^k=1) (hn : x^(m/q) ≠ 1) : q^e ∣ k := by
  let g := m.gcd k
  have hg : x^g = 1 := period_gcd x m k hm hk
  obtain ⟨t,ht⟩ := Nat.gcd_dvd_left m k
  change m=g*t at ht
  have hnd : ¬ q ∣ t := by
    rintro ⟨s,hs⟩
    have he : m/q = g * s := calc
      m/q = (g*t)/q := congrArg (fun n : Nat => n/q) ht
      _ = (g*(q*s))/q := by rw [hs]
      _ = (q*(g*s))/q := by rw [← Nat.mul_assoc,Nat.mul_comm g q,Nat.mul_assoc]
      _ = g*s := Nat.mul_div_cancel_left _ (show 0<q by have := hp.1; omega)
    exact hn (he.symm ▸ period_multiple x g s hg)
  have hc := (prime_coprime q t hp hnd).pow_left e
  have hd' : q^e ∣ g * t := ht ▸ hd
  exact Nat.dvd_trans (hc.dvd_of_dvd_mul_right hd') (Nat.gcd_dvd_right m k)

#print axioms prime_of_trial
#print axioms period_factor
end SixthPower35

namespace SixthPower35
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
variable {K : Type} [Field K]

set_option maxHeartbeats 3000000 in
theorem fermat_factor (hm : (N : K)=0) (q b e k : Nat)
    (hmem : (q,b) ∈ orderPairs) (hp : PrimeN q) (hd : q^e ∣ N-1)
    (hk : (b : K)^k = 1) : q^e ∣ k := by
  have hc := List.all_eq_true.mp fermat_cert (q,b) hmem
  simp only [Bool.and_eq_true,beq_iff_eq] at hc
  rcases hc with ⟨⟨_,h1⟩,h2⟩
  have he := cast_powMod (K:=K) b (N-1) N hm
  rw [h1,Semiring.natCast_one] at he
  apply period_factor (b : K) (N-1) k q e hp hd he.symm hk
  intro hbad
  let t := b.powMod ((N-1)/q) N
  have ht : (t : K)=1 := (cast_powMod b ((N-1)/q) N hm).trans hbad
  have hg : (t-1).gcd N=1 := h2
  have htpos : 1 ≤ t := by
    by_cases hz : t=0
    · rw [hz,Nat.zero_sub,Nat.gcd_zero_left] at hg
      have hn : N ≠ 1 := by decide
      exact False.elim (hn hg)
    · exact Nat.pos_of_ne_zero hz
  have htadd := congrArg (fun n : Nat => (n : K)) (Nat.sub_add_cancel htpos)
  rw [Semiring.natCast_add,Semiring.natCast_one,ht] at htadd
  have hz : ((t-1 : Nat) : K)=0 := by grind
  exact coprime_cast_ne_zero (t-1) N hm hg hz

theorem fermat_period (hm : (N : K)=0) (k : Nat)
    (h2 : (2 : K)^k=1) (h3 : (3 : K)^k=1) : A ∣ k := by
  have h2' : ((2 : Nat) : K)^k = 1 := by
    rw [← Semiring.ofNat_eq_natCast (α:=K) 2]
    exact h2
  have h3' : ((3 : Nat) : K)^k = 1 := by
    rw [← Semiring.ofNat_eq_natCast (α:=K) 3]
    exact h3
  have h8 : 2^3 ∣ k := fermat_factor hm 2 3 3 k (by decide) prime2 (by decide) h3' 
  have h257 : 257^1 ∣ k := fermat_factor hm 257 2 1 k (by decide) prime257 (by decide) h2'
  have h8329 : 8329^1 ∣ k := fermat_factor hm 8329 2 1 k (by decide) prime8329 (by decide) h2'
  have h4567 : 4567^1 ∣ k := fermat_factor hm 4567 2 1 k (by decide) prime4567 (by decide) h2'
  have h48413 : 48413^1 ∣ k := fermat_factor hm 48413 2 1 k (by decide) prime48413 (by decide) h2'
  have d2 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^3 : Nat).Coprime (257^1)) h8 h257
  have d3 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^3*257^1 : Nat).Coprime (8329^1)) d2 h8329
  have d4 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^3*257^1*8329^1 : Nat).Coprime (4567^1)) d3 h4567
  have d5 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^3*257^1*8329^1*4567^1 : Nat).Coprime (48413^1)) d4 h48413
  exact d5

theorem ratio_pow_iff (x y : K) (hy : y≠0) (n : Nat) :
    (x*y⁻¹)^n=1 ↔ x^n=y^n := by
  rw [CommSemiring.mul_pow,← Field.inv_pow]
  have hyn : y^n≠0 := fun h => hy (Field.of_pow_eq_zero y n h)
  constructor
  · intro h
    have h' := congrArg (fun z : K => z*y^n) h
    rw [Semiring.mul_assoc,Field.inv_mul_cancel hyn,Semiring.mul_one,Semiring.one_mul] at h'
    exact h'
  · intro h
    rw [h,Field.mul_inv_cancel hyn]

set_option exponentiation.threshold 2000 in
set_option maxRecDepth 10000 in
theorem exponent_bound : N+1 < 2^860 := by decide

theorem lucas_ratio_period (hm : (N : K)=0) (x y : K) (hy0 : y≠0)
    (hx : x*x=x-28) (hy : y*y=y-28) : (x*y⁻¹)^(N+1)=1 := by
  apply (ratio_pow_iff x y hy0 (N+1)).2
  have h := lucas_power_relation hm x y hx hy (N+1) exponent_bound
  rw [lucas_zero,Semiring.natCast_zero,Semiring.zero_mul] at h
  grind

theorem lucas_ratio_nonperiod (hm : (N : K)=0) (x y : K) (hy0 : y≠0) (hxy : x≠y)
    (hx : x*x=x-28) (hy : y*y=y-28) (q : Nat) (hq : q ∈ lucasFactors) :
    (x*y⁻¹)^((N+1)/q)≠1 := by
  intro hbad
  have h := (ratio_pow_iff x y hy0 ((N+1)/q)).1 hbad
  have hn : (N+1)/q < 2^860 := Nat.lt_of_le_of_lt (Nat.div_le_self _ _) exponent_bound
  have hr := lucas_power_relation hm x y hx hy ((N+1)/q) hn
  have hc := List.all_eq_true.mp lucas_cert q hq
  simp only [Bool.and_eq_true,beq_iff_eq] at hc
  have hnz := coprime_cast_ne_zero (lucasMod ((N+1)/q)) N hm hc.2
  have hz : (lucasMod ((N+1)/q) : K)*(x-y)=0 := by grind
  rcases Field.of_mul_eq_zero hz with h0 | h0
  · exact hnz h0
  · exact hxy (by grind)

theorem lucas_factor (hm : (N : K)=0) (x y : K) (hy0 : y≠0) (hxy : x≠y)
    (hx : x*x=x-28) (hy : y*y=y-28) (q e k : Nat) (hq : q ∈ lucasFactors)
    (hp : PrimeN q) (hd : q^e ∣ N+1) (hk : (x*y⁻¹)^k=1) : q^e ∣ k :=
  period_factor (x*y⁻¹) (N+1) k q e hp hd (lucas_ratio_period hm x y hy0 hx hy) hk
    (lucas_ratio_nonperiod hm x y hy0 hxy hx hy q hq)

theorem lucas_period (hm : (N : K)=0) (x y : K) (hy0 : y≠0) (hxy : x≠y)
    (hx : x*x=x-28) (hy : y*y=y-28) (k : Nat) (hk : (x*y⁻¹)^k=1) : B ∣ k := by
  have h2 := lucas_factor hm x y hy0 hxy hx hy 2 1 k (by decide) prime2 (by decide) hk
  have h3 := lucas_factor hm x y hy0 hxy hx hy 3 1 k (by decide) prime3 (by decide) hk
  have h5 := lucas_factor hm x y hy0 hxy hx hy 5 2 k (by decide) prime5 (by decide) hk
  have h7 := lucas_factor hm x y hy0 hxy hx hy 7 2 k (by decide) prime7 (by decide) hk
  have h100 := lucas_factor hm x y hy0 hxy hx hy 1001563 1 k (by decide) prime1001563 (by decide) hk
  have h666 := lucas_factor hm x y hy0 hxy hx hy 6666449 1 k (by decide) prime6666449 (by decide) hk
  have h181 := lucas_factor hm x y hy0 hxy hx hy 18137359 1 k (by decide) prime18137359 (by decide) hk
  have d2 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^1 : Nat).Coprime (3^1)) h2 h3
  have d3 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^1*3^1 : Nat).Coprime (5^2)) d2 h5
  have d4 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^1*3^1*5^2 : Nat).Coprime (7^2)) d3 h7
  have d5 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^1*3^1*5^2*7^2 : Nat).Coprime (1001563^1)) d4 h100
  have d6 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^1*3^1*5^2*7^2*1001563^1 : Nat).Coprime (6666449^1)) d5 h666
  have d7 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by decide : (2^1*3^1*5^2*7^2*1001563^1*6666449^1 : Nat).Coprime (18137359^1)) d6 h181
  exact d7

#print axioms fermat_period
#print axioms lucas_period
end SixthPower35

namespace SixthPower35
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
variable {K : Type} [Field K]

theorem pow_pred (x : K) (hx0 : x≠0) (r : Nat) (hr : 1≤r) (hx : x^r=x) : x^(r-1)=1 := by
  have h : x^(r-1)*x=x := by
    rw [← Semiring.pow_succ,Nat.sub_add_cancel hr,hx]
  have he := congrArg (fun t : K => t*x⁻¹) h
  rw [Semiring.mul_assoc, Field.mul_inv_cancel hx0, Semiring.mul_one] at he
  exact he

theorem mod_one_of_dvd_pred (r m : Nat) (hr : 1≤r) (hm : 1<m) (hd : m ∣ r-1) : r%m=1 := by
  have he : r-1+1=r := Nat.sub_add_cancel hr
  rw [← he,Nat.add_mod,Nat.mod_eq_zero_of_dvd hd,Nat.zero_add,Nat.mod_eq_of_lt hm,Nat.mod_eq_of_lt hm]

theorem mod_minus_of_dvd_succ (r m : Nat) (hm : 1<m) (hd : m ∣ r+1) : r%m=m-1 := by
  have he := Nat.mod_eq_zero_of_dvd hd
  rw [Nat.add_mod,Nat.mod_eq_of_lt hm] at he
  have hlt : r%m<m := Nat.mod_lt _ (by omega)
  by_cases h : r%m+1<m
  · rw [Nat.mod_eq_of_lt h] at he
    omega
  · omega

-- The hypotheses are precisely the field facts supplied by the splitting
-- field of X^2-X+28 over F_r for a prime r dividing N.
theorem no_small_with_field_witness (r : Nat) (hr : 2≤r) (hroot : r≤root) (hd : r ∣ N)
    (hm : (N : K)=0) (h2 : (2:K)^(r-1)=1) (h3 : (3:K)^(r-1)=1)
    (x y : K) (hx0 : x≠0) (hy0 : y≠0) (hxy : x≠y)
    (hx : x*x=x-28) (hy : y*y=y-28)
    (hfrob : (x^r=x ∧ y^r=y) ∨ (x^r=y ∧ y^r=x)) : False := by
  have ha := fermat_period hm (r-1) h2 h3
  apply no_small_in_classes r hr hroot hd (mod_one_of_dvd_pred r A (by omega) (by decide) ha)
  rcases hfrob with ⟨hfx,hfy⟩ | ⟨hfx,hfy⟩
  · apply Or.inl
    have hxp := pow_pred x hx0 r (by omega) hfx
    have hyp := pow_pred y hy0 r (by omega) hfy
    have hp : (x*y⁻¹)^(r-1)=1 := (ratio_pow_iff x y hy0 _).2 (hxp.trans hyp.symm)
    exact mod_one_of_dvd_pred r B (by omega) (by decide) (lucas_period hm x y hy0 hxy hx hy _ hp)
  · apply Or.inr
    have hp : (x*y⁻¹)^(r+1)=1 := by
      apply (ratio_pow_iff x y hy0 _).2
      rw [Semiring.pow_succ,Semiring.pow_succ,hfx,hfy,CommSemiring.mul_comm y x]
    exact mod_minus_of_dvd_succ r B (by decide) (lucas_period hm x y hy0 hxy hx hy _ hp)

theorem no_sixth_with_field_witness (r : Nat) (hr : 2≤r) (hd : r^6 ∣ N)
    (hm : (N : K)=0) (h2 : (2:K)^(r-1)=1) (h3 : (3:K)^(r-1)=1)
    (x y : K) (hx0 : x≠0) (hy0 : y≠0) (hxy : x≠y)
    (hx : x*x=x-28) (hy : y*y=y-28)
    (hfrob : (x^r=x ∧ y^r=y) ∨ (x^r=y ∧ y^r=x)) : False := by
  have hroot : r ≤ root := by
    have hpow := Nat.le_of_dvd n_positive hd
    by_cases h : r ≤ root
    · exact h
    · have hl := Nat.pow_le_pow_left (show root+1≤r by omega) 6
      have hu := root_upper
      omega
  have hrdiv : r ∣ r^6 := ⟨r^5, by rw [← Nat.pow_succ']⟩
  exact no_small_with_field_witness r hr hroot (Nat.dvd_trans hrdiv hd) hm h2 h3 x y hx0 hy0 hxy hx hy hfrob

#print axioms no_small_with_field_witness
#print axioms no_sixth_with_field_witness
end SixthPower35

namespace SixthPower35

def C : Nat := 14988387633294898846248416184785329682333752545872402193259746473481959110434031545716232445170548362798342760528273081635967084906945879586717948072580598805813985447360788191259774018967684983576471508800931596301099613974282703443959810294964694518707036641604872363801104891080173449157946889
def P0 : Nat := 4646118447151
def P1 : Nat := 18795234122991601675617311

theorem factorization : C = P0*P1*N := by decide

theorem no_small_factor_sixth (n b : Nat) (hn : 0<n) (hb : n < (b+1)^6)
    (ht : (List.range (b-1)).all (fun i => n%(i+2)^6 != 0)=true)
    (r : Nat) (hr : 2≤r) (hd : r^6∣n) : False := by
  have hpow := Nat.le_of_dvd hn hd
  have hrb : r≤b := by
    by_cases h : r ≤ b
    · exact h
    · have hl := Nat.pow_le_pow_left (show b+1≤r by omega) 6
      omega
  have ht' := List.all_eq_true.mp ht (r-2) (List.mem_range.mpr (by omega))
  have he : r-2+2=r := by omega
  rw [he,Nat.mod_eq_zero_of_dvd hd] at ht'
  simp at ht'

theorem p0_sixth (r : Nat) (hr : 2≤r) (hd : r^6∣P0) : False :=
  no_small_factor_sixth P0 129 (by decide) (by decide) (by decide) r hr hd

set_option maxRecDepth 100000 in
set_option maxHeartbeats 100000000 in
theorem p1_sixth (r : Nat) (hr : 2≤r) (hd : r^6∣P1) : False :=
  no_small_factor_sixth P1 16305 (by decide) (by decide) (by decide) r hr hd

theorem prime_power_product (r a b : Nat) (hp : PrimeN r) (hc : a.Coprime b)
    (hd : r^6∣a*b) : r^6∣a ∨ r^6∣b := by
  by_cases ha : r∣a
  · have hb : ¬r∣b := by
      intro hb
      have hg := Nat.dvd_gcd ha hb
      rw [hc.gcd_eq_one] at hg
      have h := Nat.le_of_dvd (by decide : 0<1) hg
      have := hp.1
      omega
    exact Or.inl ((prime_coprime r b hp hb).pow_left 6 |>.dvd_of_dvd_mul_right hd)
  · exact Or.inr ((prime_coprime r a hp ha).pow_left 6 |>.dvd_of_dvd_mul_left hd)

theorem cofactor_reduction (r : Nat) (hp : PrimeN r) (hd : r^6∣41113*C) : r^6∣N := by
  rcases prime_power_product r 41113 C hp (by decide) hd with h | h
  · exact False.elim (no_small_factor_sixth 41113 5 (by decide) (by decide) (by decide) r hp.1 h)
  · rw [factorization] at h
    rcases prime_power_product r (P0*P1) N hp (by decide) h with h | h
    · rcases prime_power_product r P0 P1 hp (by decide) h with h | h
      · exact False.elim (p0_sixth r hp.1 h)
      · exact False.elim (p1_sixth r hp.1 h)
    · exact h

#print axioms factorization
#print axioms p0_sixth
#print axioms p1_sixth
#print axioms cofactor_reduction
end SixthPower35

namespace SixthPower35
open Lean.Grind
attribute [local instance] Semiring.natCast Ring.intCast
variable {K : Type} [Field K]

-- If a hypothetical prime sixth-power divisor of 41113*C exists, it
-- divides N. Instantiate K as the splitting field of X^2-X+28 over F_r.
-- The standard field facts are kept explicit; the entire arithmetic
-- implication, including small-factor exclusion, is kernel checked.
theorem no_cofactor_sixth_with_field_witness (r : Nat) (hp : PrimeN r)
    (hd : r^6 ∣ 41113*C) (hm : (N : K)=0)
    (h2 : (2:K)^(r-1)=1) (h3 : (3:K)^(r-1)=1)
    (x y : K) (hx0 : x≠0) (hy0 : y≠0) (hxy : x≠y)
    (hx : x*x=x-28) (hy : y*y=y-28)
    (hfrob : (x^r=x ∧ y^r=y) ∨ (x^r=y ∧ y^r=x)) : False :=
  no_sixth_with_field_witness r hp.1 (cofactor_reduction r hp hd) hm h2 h3 x y hx0 hy0 hxy hx hy hfrob

#print axioms no_cofactor_sixth_with_field_witness
end SixthPower35
