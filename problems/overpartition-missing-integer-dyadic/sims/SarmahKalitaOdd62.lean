import SarmahKalita62

/-! Independent all-odd-ray extension of the weighted divisor congruence.
The parent module gives the actual finite triple enumeration and weighted
identity, not assumptions about a scalar recurrence. -/
namespace SarmahKalitaOdd62
open SarmahKalita62
set_option maxHeartbeats 1000000

-- Extract the entire power of two from the second factor.
theorem odd_factor_extract (n : Nat) (a b M : Int) (_ha : 0<a) (hb : 0<b)
    (hao : a%2=1) (he : a*b=(2:Int)^n*M) :
    ∃ c : Int, 0<c ∧ a*c=M ∧ b=(2:Int)^n*c := by
  induction n generalizing b with
  | zero => exact ⟨b,hb,by simpa using he,by simp⟩
  | succ n ih =>
    rw [Int.pow_succ] at he
    have hp : (a*b)%2=0 := by
      rw [he]
      have eq : (2:Int)^n*2*M=2*((2:Int)^n*M) := by grind
      rw [eq]; omega
    rw [Int.mul_emod,hao] at hp
    have hbe : b%2=0 := by omega
    have h2 : b=2*(b/2) := by omega
    have he' : a*(b/2)=(2:Int)^n*M := by
      have hh : a*b=2*(a*(b/2)) := by calc
        a*b=a*(2*(b/2)) := congrArg (fun z=>a*z) h2
        _=2*(a*(b/2)) := by grind
      have hr : (2:Int)^n*2*M=2*((2:Int)^n*M) := by grind
      rw [hh,hr] at he
      omega
    obtain ⟨c,hc,hac,hbc⟩ := ih (b/2) (by omega) he'
    refine ⟨c,hc,hac,?_⟩
    rw [Int.pow_succ]
    calc
      b=2*(b/2) := h2
      _=2*((2:Int)^n*c) := by rw [hbc]
      _=(2:Int)^n*2*c := by grind

theorem ray_div8 (n M : Nat) (hn : n≥3) : (((2^n*M:Nat):Int))%8=0 := by
  have hc : (((2^n*M:Nat):Int))=(2:Int)^n*(M:Int) := by simp
  rw [hc]
  rw [Int.mul_emod,pow2_div8 n hn]; simp

theorem ray_div4 (n M : Nat) (hn : n≥2) : (((2^n*M:Nat):Int))%4=0 := by
  have he : n=n-2+2 := by omega
  conv => lhs; lhs; rw [he,Nat.pow_add]
  simp [Int.mul_emod,Int.natCast_mul,Int.natCast_pow]

-- If M <= 2^(n-2), there cannot be a positive boundary b=2u.
theorem no_ray_exception (n M : Nat) (hn : n≥3) (hM : M≤2^(n-2))
    (u a b : Int) (hu : 0<u) (ha : 0<a) (hao : a%2=1)
    (hb : b%8=0) (he : u*u+a*b=(2:Int)^n*(M:Int)) : b≠2*u := by
  intro heq
  have hu4 : u%4=0 := by omega
  have hu2 : u=2*(u/2) := by omega
  have hprod : (u/2+a)*(2*u)=(2:Int)^n*(M:Int) := by
    have hh : (u/2+a)*(2*u)=u*u+a*b := by
      calc
        (u/2+a)*(2*u)=(2*(u/2))*u+a*(2*u) := by grind
        _=u*u+a*b := by rw [←hu2,←heq]
    rw [hh,he]
  obtain ⟨c,hc,hac,hbc⟩ := odd_factor_extract n (u/2+a) (2*u) (M:Int) (by omega) (by omega) (by omega) hprod
  have hpow : (2:Int)^n=(2:Int)^(n-1)*2 := by
    conv => lhs; rw [show n=n-1+1 by omega,Int.pow_succ]
  have hpow2 : (2:Int)^(n-1)=(2:Int)^(n-2)*2 := by
    conv => lhs; rw [show n-1=n-2+1 by omega,Int.pow_succ]
  have hpos : 0<(2:Int)^(n-2) := Int.pow_pos (by decide)
  have hU : u=(2:Int)^(n-1)*c := by rw [hpow] at hbc; grind
  have hUb : u≥(2:Int)^(n-1) := by
    rw [hU]
    have hp : 0≤(2:Int)^(n-1) := Int.le_of_lt (Int.pow_pos (by decide))
    simpa using Int.mul_le_mul_of_nonneg_left (show 1≤c by omega) hp
  have hhalf : u/2≥(2:Int)^(n-2) := by rw [hpow2] at hUb; omega
  have hA : u/2+a>(2:Int)^(n-2) := by omega
  have hMA : u/2+a≤(M:Int) := by
    rw [←hac]
    simpa using Int.mul_le_mul_of_nonneg_left (show 1≤c by omega) (show 0≤u/2+a by omega)
  have hm' : (M:Int)≤(2:Int)^(n-2) := by exact_mod_cast hM
  omega

theorem g_pair_ray_even (n M : Nat) (hn : n≥3) (hM : M≤2^(n-2)) (t : Trip)
    (hv : valid ((2^n*M:Nat):Int) t) (hu : 0<t.u) : (g t+g (negateU t))%2=0 := by
  have hN := ray_div8 n M hn
  have hv' := (negateU_valid _ t hv).1
  rw [g_support _ _ hv hN,g_support _ _ hv' hN]
  rcases t with ⟨u,a,b⟩
  simp [valid] at hv
  change 0<u at hu
  simp [negateU]
  by_cases hc : u%2=0 ∧ a%2=1 ∧ b%8=0
  · have hne := no_ray_exception n M hn hM u a b hu hv.1 hc.2.1 hc.2.2 hv.2.2
    have hp : 0<b-2*(-u) := by omega
    simp [hc,Int.sign_eq_one_of_pos hp]
    by_cases hlt : b-2*u<0
    · rw [Int.sign_eq_neg_one_of_neg hlt]; decide
    · rw [Int.sign_eq_one_of_pos (show 0<b-2*u by omega)]; decide
  · simp [hc]

-- The zero-u contribution is exactly the number of positive divisors of M.
-- All the factors are proved to be odd, not assumed by the list definition.
theorem odd_of_odd_product (a c M : Int) (hM : M%2=1) (he : a*c=M) : a%2=1 := by
  have h : (a*c)%2=1 := by rw [he]; exact hM
  rw [Int.mul_emod] at h
  by_cases hn : a%2=1
  · exact hn
  · have hz : a%2=0 := by omega
    rw [hz] at h; simp at h

theorem odd_factor_div8 (N a b : Int) (hN : N%8=0) (hao : a%2=1) (he : a*b=N) : b%8=0 := by
  have h : (a*b)%8=0 := by rw [he]; exact hN
  rw [Int.mul_emod] at h
  have ha : a%8=1 ∨ a%8=3 ∨ a%8=5 ∨ a%8=7 := by omega
  have hb : b%8=0 ∨ b%8=1 ∨ b%8=2 ∨ b%8=3 ∨ b%8=4 ∨ b%8=5 ∨ b%8=6 ∨ b%8=7 := by omega
  rcases ha with ha|ha|ha|ha <;> rcases hb with hb|hb|hb|hb|hb|hb|hb|hb <;> rw [ha,hb] at h <;> omega

theorem g_zero_ray_sum (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1) :
    wsum (zeroPart (triples (2^n*M)) Trip.u) g=divisorCount (M:Int) := by
  let N := 2^n*M
  let B := zeroPart (triples N) Trip.u
  let L := B.filter oddA
  let D := divisors (M:Int)
  let F : Trip → Nat := fun t=>t.a.toNat
  let I : Nat → Trip := fun a=>⟨0,(a:Int),(N:Int)/(a:Int)⟩
  have hN := ray_div8 n M hn
  have hNcast : (N:Int)=(2:Int)^n*(M:Int) := by simp [N]
  have hMpos : 0<(M:Int) := by omega
  have hModd : (M:Int)%2=1 := by omega
  have hP : 0<(2:Int)^n := Int.pow_pos (by decide)
  have hNpos : 0<(N:Int) := by rw [hNcast]; exact Int.mul_pos hP hMpos
  have bm : ∀ t, t∈B ↔ valid (N:Int) t ∧ t.u=0 := by intro t; simp [B,zero_mem,triples_mem]
  have lm : ∀ t, t∈L ↔ valid (N:Int) t ∧ t.u=0 ∧ t.a%2=1 := by intro t; simp [L,bm,oddA,and_assoc]
  have bn : B.Nodup := zero_nodup _ _ (triples_nodup N)
  have ln : L.Nodup := List.Pairwise.filter _ bn
  have dn : D.Nodup := List.Pairwise.filter _ List.nodup_range
  have hW : wsum B g=wsum L (fun _=>1) := by
    unfold L
    rw [wsum_filter]
    apply wsum_congr
    intro t ht
    obtain ⟨hv,hu⟩ := (bm t).mp ht
    rw [g_support _ _ hv hN]
    have he : t.a*t.b=(N:Int) := by simpa [hu] using hv.2.2
    by_cases ha : t.a%2=1
    · have hb := odd_factor_div8 _ _ _ hN ha he
      simp [oddA,hu,ha,hb,Int.sign_eq_one_of_pos hv.2.1]
    · simp [oddA,ha]
  have hF : ∀ t, t∈L → F t∈D ∧ I (F t)=t := by
    intro t ht
    obtain ⟨hv,hu,ha⟩ := (lm t).mp ht
    have he : t.a*t.b=(N:Int) := by simpa [hu] using hv.2.2
    have he' : t.a*t.b=(2:Int)^n*(M:Int) := by rw [←hNcast]; exact he
    obtain ⟨c,hc,hac,hbc⟩ := odd_factor_extract n t.a t.b (M:Int) hv.1 hv.2.1 ha he'
    have hapos := hv.1
    have hcast : ((t.a.toNat:Nat):Int)=t.a := by omega
    have hle : t.a≤(M:Int) := by
      rw [←hac]; simpa using Int.mul_le_mul_of_nonneg_left (show 1≤c by omega) (show 0≤t.a by omega)
    have hd : (M:Int)%t.a=0 := Int.emod_eq_zero_of_dvd ⟨c,hac.symm⟩
    constructor
    · apply (divisors_mem _ _ hMpos).mpr
      simp [F,hcast,hle,hd]; omega
    · have hq : (N:Int)/t.a=t.b := by rw [←he]; exact Int.mul_ediv_cancel_left _ (by omega)
      rcases t with ⟨u,a,b⟩
      simp [F,I] at *
      simp [hu,hcast,hq]
  have hI : ∀ a, a∈D → I a∈L ∧ F (I a)=a := by
    intro a ha
    obtain ⟨hap,hal,had⟩ := (divisors_mem _ _ hMpos).mp ha
    have hAP : 0<(a:Int) := by omega
    have hAE : (a:Int)*((M:Int)/(a:Int))=(M:Int) := by
      have he := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero had)
      simpa [Int.mul_comm] using he
    have hAO := odd_of_odd_product (a:Int) ((M:Int)/(a:Int)) (M:Int) hModd hAE
    have hND : (N:Int)=(a:Int)*((2:Int)^n*((M:Int)/(a:Int))) := by
      rw [hNcast,←hAE]; grind
    have hNmod : (N:Int)%(a:Int)=0 := Int.emod_eq_zero_of_dvd ⟨_,hND⟩
    have hq : 0<(N:Int)/(a:Int) := exact_div_pos _ _ hNpos hAP hNmod
    constructor
    · apply (lm _).mpr
      refine ⟨⟨hAP,hq,?_⟩,rfl,hAO⟩
      have he := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hNmod)
      simpa [I,Int.mul_comm] using he
    · simp [F,I]
  rw [hW]
  exact wsum_bij L D ln dn F I hF hI (fun _=>1) (fun _=>1) (by intro _ _; rfl)

theorem L_ray_parity (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1)
    (hbound : M≤2^(n-2)) : wsum (triples (2^n*M)) g%2=divisorCount (M:Int)%2 := by
  rw [sign_pair_sum,g_zero_ray_sum n M hn hM hMo]
  have he := wsum_even (positive (2^n*M)) (fun t=>g t+g (negateU t)) (by
    intro t ht
    obtain ⟨hv,hu⟩ := (positive_mem _ _).mp ht
    exact g_pair_ray_even n M hn hbound t hv hu)
  omega

theorem S_ray (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1)
    (hbound : M≤2^(n-2)) : S (2^n*M)%4=2*(divisorCount (M:Int)%2) := by
  have hN := ray_div8 n M hn
  have hN4 : ((2^n*M:Nat):Int)%4=0 := by omega
  have id := weighted_identity ((2^n*M:Nat):Int) (triples (2^n*M)) (triples_nodup _) (triples_mem _)
  have bg : wsum (zeroPart (triples (2^n*M)) d1) g=0 := by
    rw [wsum_congr _ g (fun _=>0) (by intro t ht; obtain ⟨hm,hd⟩ := (zero_mem _ _ _).mp ht; exact g_boundary_zero _ t ((triples_mem _ _).mp hm) hN hd),wsum_zero]
  have bh := h_boundary_multiple4 (2^n*M) hN
  have hl := L_ray_parity n M hn hM hMo hbound
  rw [R_eq_S _ hN4,bg] at id
  omega

-- In fact the odd-factor recurrence is exact, not merely modulo two.
theorem oddAOdd_eq_S (N : Nat) : wsum (oddAOddU (4*N)) (fun _=>1)=S (4*N) := by
  unfold oddAOddU S
  rw [wsum_filter]
  apply wsum_congr
  intro t ht
  obtain ⟨hv,hu,hu2⟩ := (oddPositive_mem _ _).mp ht
  have hN : ((4*N:Nat):Int)%4=0 := by simp
  have hr := odd_residual ((4*N:Nat):Int) t.u t.a t.b hN hu2 hv.2.2
  have ha := (factors_3_mod4 t.a t.b hr).1
  simp [oddA,ha]

theorem S_scale_even (N : Nat) : S (4*N)%2=0 := by
  have h := oddAOdd_even N
  rw [oddAOdd_eq_S] at h
  exact h

theorem T_scale_exact (N : Nat) : T (4*N)=T N+S (4*N) := by
  rw [T_partition (4*N),oddAEven_scale N,oddAOdd_eq_S]
  omega

theorem C_scale_exact (N : Nat) : C (4*N)=C N-S (4*N)+2*S N+2*T N := by
  have he := E_scale N
  have hu := E_plus_S N
  have hc := C_eq_E_S N
  have hc' := C_eq_E_S (4*N)
  omega

theorem S_ray_even (n M : Nat) (hn : n≥2) : S (2^n*M)%2=0 := by
  have he : n=n-2+2 := by omega
  have hpow : (2:Nat)^n=4*2^(n-2) := by conv => lhs; rw [he,pow2_step]
  rw [hpow,Nat.mul_assoc]
  exact S_scale_even _

theorem ray_step (n M : Nat) : (2:Nat)^(n+2)*M=4*(2^n*M) := by rw [pow2_step,Nat.mul_assoc]

theorem C_ray_step (n M : Nat) (hn : n≥2) (hM : 0<M) (hMo : M%2=1)
    (hbound : M≤2^n) :
    C (2^(n+2)*M)%4=(C (2^n*M)-2*divisorCount (M:Int)+2*T (2^n*M))%4 := by
  have hs := S_ray (n+2) M (by omega) hM hMo (by simpa using hbound)
  have hs0 := S_ray_even n M hn
  have hc := C_scale_exact (2^n*M)
  rw [←ray_step] at hc
  omega

theorem C_ray_period4 (n M : Nat) (hn : n≥2) (hM : 0<M) (hMo : M%2=1)
    (hbound : M≤2^n) : C (2^(n+4)*M)%4=C (2^n*M)%4 := by
  have h1 := C_ray_step n M hn hM hMo hbound
  have hb : M≤2^(n+2) := by rw [pow2_step]; omega
  have h2 := C_ray_step (n+2) M (by omega) hM hMo hb
  rw [show n+2+2=n+4 by omega] at h2
  have ht := T_scale (2^n*M)
  rw [←ray_step] at ht
  omega

-- This is the actual signed positive-divisor sum, with no counting axioms.
theorem literalC_ray_period4 (n M : Nat) (hn : n≥2) (hM : 0<M) (hMo : M%2=1)
    (hbound : M≤2^n) : literalC (2^(n+4)*M)%4=literalC (2^n*M)%4 := by
  rw [literalC_eq,literalC_eq]
  exact C_ray_period4 n M hn hM hMo hbound

-- Full exceptional-divisor formula (no size restriction).
def exceptional (t : Trip) : Bool := decide (t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0 ∧ t.b=2*t.u)
def exceptionalTriples (N : Nat) : List Trip := (positive N).filter exceptional
def exceptionalDivisors (n M : Nat) : List Nat :=
  (divisors (M:Int)).filter (fun r=>decide ((M:Int)/(r:Int)>(2:Int)^(n-2)*(r:Int)))

theorem g_pair_ray_mod2 (N : Nat) (hN : (N:Int)%8=0) (t : Trip)
    (hv : valid (N:Int) t) (hu : 0<t.u) :
    (g t+g (negateU t))%2=(if exceptional t then 1 else 0) := by
  have hv' := (negateU_valid _ t hv).1
  rw [g_support _ _ hv hN,g_support _ _ hv' hN]
  rcases t with ⟨u,a,b⟩
  simp [valid] at hv
  change 0<u at hu
  simp [negateU,exceptional]
  by_cases hc : u%2=0 ∧ a%2=1 ∧ b%8=0
  · have hp : 0<b-2*(-u) := by omega
    simp [hc,Int.sign_eq_one_of_pos hp]
    by_cases he : b=2*u
    · simp [he]
    · simp [he]
      by_cases hlt : b-2*u<0
      · rw [Int.sign_eq_neg_one_of_neg hlt]; decide
      · rw [Int.sign_eq_one_of_pos (show 0<b-2*u by omega)]; decide
  · simp [hc]; intro h1 h2 h3; exact False.elim (hc ⟨h1,h2,h3⟩)

theorem powers_from_sub2 (n : Nat) (hn : n≥3) :
    (2:Int)^n=4*(2:Int)^(n-2) ∧ (2:Int)^(n-2)%2=0 := by
  constructor
  · conv => lhs; rw [show n=n-2+2 by omega,Int.pow_add]
    grind
  · conv => lhs; lhs; rw [show n-2=n-3+1 by omega,Int.pow_succ]
    omega

theorem exceptional_bijection (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1) :
    wsum (exceptionalTriples (2^n*M)) (fun _=>1)=wsum (exceptionalDivisors n M) (fun _=>1) := by
  let N := 2^n*M
  let p := (2:Int)^(n-2)
  let L := exceptionalTriples N
  let D := exceptionalDivisors n M
  let F : Trip → Nat := fun t=>(t.u/(2*p)).toNat
  let I : Nat → Trip := fun r=>⟨2*p*(r:Int),(M:Int)/(r:Int)-p*(r:Int),4*p*(r:Int)⟩
  have hNcast : (N:Int)=4*p*(M:Int) := by
    simp only [N,Int.natCast_mul]
    have he := (powers_from_sub2 n hn).1
    have he' : ((2^n:Nat):Int)=(2:Int)^n := by simp
    rw [he',he]
  have hp : 0<p := Int.pow_pos (by decide)
  have hpe : p%2=0 := (powers_from_sub2 n hn).2
  have hMP : 0<(M:Int) := by omega
  have hMO : (M:Int)%2=1 := by omega
  have lm : ∀ t, t∈L ↔ valid (N:Int) t ∧ 0<t.u ∧ t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0 ∧ t.b=2*t.u := by
    intro t; simp [L,exceptionalTriples,exceptional,positive_mem,and_assoc]
  have dm : ∀ r, r∈D ↔ 0<r ∧ (r:Int)≤(M:Int) ∧ (M:Int)%(r:Int)=0 ∧ (M:Int)/(r:Int)>p*(r:Int) := by
    intro r; simp [D,exceptionalDivisors,divisors_mem _ _ hMP,p,and_assoc]
  have ln : L.Nodup := List.Pairwise.filter _ (positive_nodup N)
  have dn : D.Nodup := List.Pairwise.filter _ (List.Pairwise.filter _ List.nodup_range)
  have hF : ∀ t, t∈L → F t∈D ∧ I (F t)=t := by
    intro t ht
    obtain ⟨hv,hu,hue,hao,hbe,hb⟩ := (lm t).mp ht
    rcases t with ⟨u,a,b⟩
    change 0<u at hu
    change u%2=0 at hue
    change a%2=1 at hao
    change b%8=0 at hbe
    change b=2*u at hb
    have hv' : 0<a ∧ 0<b ∧ u*u+a*b=(N:Int) := hv
    have hu4 : u%4=0 := by omega
    have hu2 : u=2*(u/2) := by omega
    have hprod : (u/2+a)*(2*u)=(2:Int)^n*(M:Int) := by
      have hh : (u/2+a)*(2*u)=u*u+a*b := by
        calc
          (u/2+a)*(2*u)=(2*(u/2))*u+a*(2*u) := by grind
          _=u*u+a*b := by rw [←hu2,←hb]
      rw [hh,hv'.2.2]
      simp [N]
    obtain ⟨c,hc,hac,hbc⟩ := odd_factor_extract n (u/2+a) (2*u) (M:Int) (by omega) (by omega) (by omega) hprod
    have huval : u=2*p*c := by
      rw [(powers_from_sub2 n hn).1] at hbc
      change 2*u=4*p*c at hbc
      grind
    have hq : u/(2*p)=c := by
      rw [huval]
      exact Int.mul_ediv_cancel_left _ (by omega)
    have hval : F ⟨u,a,b⟩=c.toNat := by simp [F,hq]
    have hcCast : ((c.toNat:Nat):Int)=c := by omega
    have hMdiv : (M:Int)/c=u/2+a := by rw [←hac,Int.mul_comm]; exact Int.mul_ediv_cancel_left _ (by omega)
    have hc_le : c≤(M:Int) := by
      rw [←hac]
      simpa using Int.mul_le_mul_of_nonneg_right (show 1≤u/2+a by omega) (show 0≤c by omega)
    have hd : (M:Int)%c=0 := Int.emod_eq_zero_of_dvd ⟨u/2+a,by rw [←hac,Int.mul_comm]⟩
    have hh : u/2=p*c := by
      have he : u=2*(p*c) := by rw [huval]; grind
      omega
    constructor
    · apply (dm _).mpr
      rw [hval]
      simp [hcCast,hc_le,hd,hMdiv,←hh]
      omega
    · rw [hval]
      simp only [I,hcCast,hMdiv]
      have eqA : u/2+a-p*c=a := by omega
      rw [eqA]
      congr 1 <;> grind
  have hI : ∀ r, r∈D → I r∈L ∧ F (I r)=r := by
    intro r hr
    obtain ⟨hrp,hrle,hrmod,hrgt⟩ := (dm r).mp hr
    let R : Int := (r:Int)
    let A : Int := (M:Int)/R
    have hR : 0<R := by dsimp [R]; omega
    have hAE : R*A=(M:Int) := by
      have he := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero hrmod)
      simpa [R,A,Int.mul_comm] using he
    have hAO : A%2=1 := odd_of_odd_product A R (M:Int) hMO (by rw [Int.mul_comm,hAE])
    have hA : 0<A-p*R := by exact Int.sub_pos_of_lt hrgt
    have hpR : 0<p*R := Int.mul_pos hp hR
    have heU : (2*p*R)%2=0 := by
      have e : 2*p*R=2*(p*R) := by grind
      rw [e]; omega
    have heB : (4*p*R)%8=0 := by
      have he : p=2*(p/2) := by omega
      have he' : 4*p*R=8*(p/2*R) := by grind
      rw [he']; omega
    have heA : (A-p*R)%2=1 := by
      have hm : (p*R)%2=0 := by rw [Int.mul_emod,hpe]; simp
      omega
    constructor
    · apply (lm _).mpr
      change valid (N:Int) ⟨2*p*R,A-p*R,4*p*R⟩ ∧ 0<2*p*R ∧ (2*p*R)%2=0 ∧ (A-p*R)%2=1 ∧ (4*p*R)%8=0 ∧ 4*p*R=2*(2*p*R)
      refine ⟨⟨hA,by grind,?_⟩,by grind,heU,heA,heB,by grind⟩
      change (2*p*R)*(2*p*R)+(A-p*R)*(4*p*R)=(N:Int)
      rw [hNcast,←hAE]
      grind
    · change ((2*p*R)/(2*p)).toNat=r
      rw [Int.mul_ediv_cancel_left _ (by omega)]
      simp [R]
  exact wsum_bij L D ln dn F I hF hI (fun _=>1) (fun _=>1) (by intro _ _; rfl)

theorem L_ray_full_parity (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1) :
    wsum (triples (2^n*M)) g%2=
      (divisorCount (M:Int)+wsum (exceptionalDivisors n M) (fun _=>1))%2 := by
  rw [sign_pair_sum,g_zero_ray_sum n M hn hM hMo]
  have he := wsum_mod2 (positive (2^n*M)) (fun t=>g t+g (negateU t))
    (fun t=>if exceptional t then 1 else 0) (by
      intro t ht
      obtain ⟨hv,hu⟩ := (positive_mem _ _).mp ht
      rw [g_pair_ray_mod2 _ (ray_div8 n M hn) _ hv hu]
      cases exceptional t <;> decide)
  have hf : wsum (positive (2^n*M)) (fun t=>if exceptional t then 1 else 0)=
      wsum (exceptionalTriples (2^n*M)) (fun _=>1) := by
    unfold exceptionalTriples
    rw [wsum_filter]
  rw [hf,exceptional_bijection n M hn hM hMo] at he
  omega

theorem S_ray_full (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1) :
    S (2^n*M)%4=2*((divisorCount (M:Int)+wsum (exceptionalDivisors n M) (fun _=>1))%2) := by
  have hN := ray_div8 n M hn
  have hN4 : ((2^n*M:Nat):Int)%4=0 := by omega
  have id := weighted_identity ((2^n*M:Nat):Int) (triples (2^n*M)) (triples_nodup _) (triples_mem _)
  have bg : wsum (zeroPart (triples (2^n*M)) d1) g=0 := by
    rw [wsum_congr _ g (fun _=>0) (by intro t ht; obtain ⟨hm,hd⟩ := (zero_mem _ _ _).mp ht; exact g_boundary_zero _ t ((triples_mem _ _).mp hm) hN hd),wsum_zero]
  have bh := h_boundary_multiple4 (2^n*M) hN
  have hl := L_ray_full_parity n M hn hM hMo
  rw [R_eq_S _ hN4,bg] at id
  omega

-- Literal unsigned divisor sum restricted to positive odd square indices.
def literalS (N : Nat) : Int := wsum (indices N) (fun u=>
  if u%2=1 then divisorCount ((N:Int)-(u:Int)*(u:Int)) else 0)

theorem literalS_eq (N : Nat) : literalS N=S N := by
  have eq := wsum_bij (positive N) (divPairs N) (positive_nodup _) (divPairs_nodup _) toPair (fromPair N)
    (pair_to N) (pair_from N) (fun t=>if t.u%2=1 then 1 else 0)
    (fun p=>if p.1%2=1 then 1 else 0) (by
      intro t ht
      have hu := ((positive_mem _ _).mp ht).2
      have he : (t.u.toNat:Int)=t.u := by omega
      change (if t.u.toNat%2=1 then (1:Int) else 0)=(if t.u%2=1 then 1 else 0)
      by_cases hp : t.u.toNat%2=1
      · have hi : t.u%2=1 := by omega
        simp [hp,hi]
      · have hi : t.u%2≠1 := by omega
        simp [hp,hi])
  have hs : S N=wsum (positive N) (fun t=>if t.u%2=1 then 1 else 0) := by
    unfold S oddPositive
    rw [wsum_filter]
    simp
  rw [hs,eq]
  unfold literalS divPairs
  rw [wsum_flatMap]
  apply wsum_congr
  intro u hu
  rw [wsum_map]
  by_cases hp : u%2=1
  · simp [hp,divisorCount]
  · simp [hp,wsum_zero]

-- The exact general all-M congruence, including every exceptional divisor.
theorem literalS_ray_full (n M : Nat) (hn : n≥3) (hM : 0<M) (hMo : M%2=1) :
    literalS (2^n*M)/2%2=(divisorCount (M:Int)+wsum (exceptionalDivisors n M) (fun _=>1))%2 := by
  rw [literalS_eq]
  have h := S_ray_full n M hn hM hMo
  omega

theorem literalS_ray_even (n M : Nat) (hn : n≥2) : literalS (2^n*M)%2=0 := by
  rw [literalS_eq]
  exact S_ray_even n M hn

#print axioms odd_factor_extract
#print axioms no_ray_exception
#print axioms g_pair_ray_even
#print axioms g_zero_ray_sum
#print axioms L_ray_parity
#print axioms S_ray
#print axioms oddAOdd_eq_S
#print axioms T_scale_exact
#print axioms C_scale_exact
#print axioms C_ray_step
#print axioms literalC_ray_period4
#print axioms exceptional_bijection
#print axioms L_ray_full_parity
#print axioms S_ray_full
#print axioms literalS_eq
#print axioms literalS_ray_full
#print axioms literalS_ray_even
end SarmahKalitaOdd62
