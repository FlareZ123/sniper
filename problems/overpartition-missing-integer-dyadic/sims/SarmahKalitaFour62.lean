import SarmahKalitaOdd62

/-! The missing h=2 base on every odd dyadic ray. -/
namespace SarmahKalitaFour62
open SarmahKalita62 SarmahKalitaOdd62
set_option maxHeartbeats 1000000

theorem g_support_even (N : Int) (t : Trip) (ht : valid N t) (hN : N%2=0) :
    g t = if t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0 then (t.b-2*t.u).sign else 0 := by
  rcases t with ⟨u,a,b⟩
  simp [g,f,valid] at *
  congr 1
  apply propext
  constructor
  · rintro ⟨hx,hy,hz⟩
    have hb : b%2=0 := by omega
    have hr : (u*u+a*b)%2=0 := by rw [ht.2.2]; omega
    rw [Int.add_emod, Int.mul_emod a b 2, hb] at hr
    have hu : u%2=0 := sq_even_of_even u (by omega)
    have ha : a%2=1 := by omega
    have e : 2*u+2*a-b=2*(u+a)-b := by omega
    rw [e] at hz
    exact ⟨hu,ha,(odd_filter (u+a) b hy).mp hz⟩
  · rintro ⟨hu,ha,hb⟩
    have hy : (u+a)%2=1 := by omega
    have e : 2*u+2*a-b=2*(u+a)-b := by omega
    exact ⟨by omega,hy,by rw [e]; exact (odd_filter (u+a) b hy).mpr hb⟩

theorem h_boundary_count (N : Nat) (ell : Int) (hel : 0<ell)
    (hell : ell%2=0) (hsq' : ell*ell=(N:Int)) :
    wsum (zeroPart (triples N) d2) h=ell := by
  let B := zeroPart (triples N) d2
  change wsum B h=ell
  have bm : ∀ t, t∈B ↔ valid (N:Int) t ∧ d2 t=0 := by intro t; simp [B,zero_mem,triples_mem]
  have bn : B.Nodup := zero_nodup _ _ (triples_nodup N)
  have bw : ∀ t, t∈B → h t=if t.u%2=1 then 1 else 0 := by
    intro t ht; obtain ⟨hv,hd⟩ := (bm t).mp ht; exact h_boundary_weight N t hv hd
  let L := B.filter (fun t => decide (t.u%2=1))
  let src := List.range ell.toNat
  let F : Nat → Trip := fun i => ⟨2*(i:Int)+1-ell,2*(i:Int)+1,2*ell-(2*(i:Int)+1)⟩
  let I : Trip → Nat := fun t => ((t.a-1)/2).toNat
  have lm : ∀ t, t∈L ↔ valid (N:Int) t ∧ d2 t=0 ∧ t.u%2=1 := by
    intro t; simp [L,bm,and_assoc]
  have bf : ∀ i, i∈src → F i∈L ∧ I (F i)=i := by
    intro i hi
    have hil : (i:Int)<ell := by
      have hh : i<ell.toNat := List.mem_range.mp hi
      omega
    have hia : 0≤(i:Int) := by omega
    constructor
    · apply (lm _).mpr
      simp [F,valid,d2]
      grind
    · simp [I,F] <;> omega
  have bi : ∀ s, s∈L → I s∈src ∧ F (I s)=s := by
    intro s hs
    obtain ⟨hv',hd',hu⟩ := (lm s).mp hs
    have e : (s.a+s.b)*(s.a+s.b)=(2*ell)*(2*ell) := by
      have h1:=square_boundary2 _ s hv' hd'
      grind
    have hsum : s.a+s.b=2*ell := square_pos_inj _ _ (by unfold valid at hv'; omega) (by omega) e
    have hdiff : 2*s.u=s.a-s.b := by unfold d2 at hd'; omega
    have ha : 0<s.a ∧ s.a<2*ell := by unfold valid at hv'; omega
    have hao : s.a%2=1 := by omega
    constructor
    · unfold I src
      rw [List.mem_range]
      omega
    · rcases s with ⟨u,a,b⟩
      simp [F,I] at *
      omega
  have eq := wsum_bij src L List.nodup_range (List.Pairwise.filter _ bn) F I bf bi
    (fun _=>1) (fun _=>1) (by intro _ _; rfl)
  rw [wsum_ones,wsum_ones] at eq
  have hlen : (src.length:Int)=ell := by simp [src]; omega
  have hsum : wsum B h=wsum L (fun _=>1) := by
    unfold L
    rw [wsum_filter]
    apply wsum_congr
    intro x hx
    simpa using bw x hx
  rw [hsum,wsum_ones,←eq,hlen]


-- If the transformed support is nonzero at N=4M for M odd,
-- the square index is 2 modulo 4. In particular b=2u is impossible.
theorem support_four (M : Nat) (hMo : M%2=1) (t : Trip) (hv : valid (4*(M:Int)) t)
    (hc : t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0) : t.u%4=2 := by
  have e := hv.2.2
  have h8 : (t.u*t.u+t.a*t.b)%8=4 := by rw [e]; omega
  rw [Int.add_emod,Int.mul_emod t.a t.b, hc.2.2] at h8
  have hs : (t.u*t.u)%8=4 := by omega
  rw [Int.mul_emod] at hs
  have hu : t.u%8=0 ∨ t.u%8=2 ∨ t.u%8=4 ∨ t.u%8=6 := by omega
  rcases hu with hu|hu|hu|hu <;> rw [hu] at hs <;> omega

theorem g_pair_four_even (M : Nat) (hMo : M%2=1) (t : Trip) (hv : valid (4*(M:Int)) t)
    (hu : 0<t.u) : (g t+g (negateU t))%2=0 := by
  have hN : (4*(M:Int))%2=0 := by omega
  have hv' := (negateU_valid _ t hv).1
  rw [g_support_even _ _ hv hN,g_support_even _ _ hv' hN]
  have hg := fun hc => support_four M hMo t hv hc
  rcases t with ⟨u,a,b⟩
  simp [valid] at hv
  change 0<u at hu
  simp [negateU]
  by_cases hc : u%2=0 ∧ a%2=1 ∧ b%8=0
  · have hu4 : u%4=2 := hg hc
    have hne : b≠2*u := by omega
    have hp : 0<b-2*(-u) := by omega
    simp [hc,Int.sign_eq_one_of_pos hp]
    by_cases hlt : b-2*u<0
    · rw [Int.sign_eq_neg_one_of_neg hlt]; decide
    · rw [Int.sign_eq_one_of_pos (show 0<b-2*u by omega)]; decide
  · simp [hc]

theorem L_four_even (M : Nat) (hMo : M%2=1) : wsum (triples (4*M)) g%2=0 := by
  rw [sign_pair_sum]
  have he := wsum_even (positive (4*M)) (fun t=>g t+g (negateU t)) (by
    intro t ht
    obtain ⟨hv,hu⟩ := (positive_mem _ _).mp ht
    exact g_pair_four_even M hMo t (by simpa using hv) hu)
  have hz : wsum (zeroPart (triples (4*M)) Trip.u) g=0 := by
    rw [wsum_congr _ g (fun _=>0) (by
      intro t ht
      obtain ⟨hm,hu⟩ := (zero_mem _ _ _).mp ht
      have hv : valid (4*(M:Int)) t := by simpa using (triples_mem _ _).mp hm
      rw [g_support_even _ _ hv (by omega)]
      have hn : ¬(t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0) := by intro hc; have hh := support_four M hMo t hv hc; omega
      simp [hn]),wsum_zero]
  omega

theorem boundary_four_square (M : Nat) (t : Trip) (hv : valid (4*(M:Int)) t) (hd : d2 t=0) :
    ∃ s : Int, 0<s ∧ s*s=(M:Int) := by
  have hp : 0<t.a+t.b := by unfold valid at hv; omega
  have hpar : (t.a+t.b)%2=0 := by unfold d2 at hd; omega
  let ell : Int := (t.a+t.b)/2
  have hel : 0<ell := by dsimp [ell]; omega
  have e2 : t.a+t.b=2*ell := by dsimp [ell]; omega
  have hsq := square_boundary2 _ t hv hd
  rw [e2] at hsq
  have hsq' : ell*ell=4*(M:Int) := by grind
  have he := sq_even_of_even ell (by rw [hsq']; omega)
  refine ⟨ell/2, by omega, ?_⟩
  have eq : ell=2*(ell/2) := by omega
  have h := calc
    4*((ell/2)*(ell/2)) = (2*(ell/2))*(2*(ell/2)) := by grind
    _ = ell*ell := by rw [←eq]
    _ = 4*(M:Int) := hsq'
  omega

theorem boundary_four_nonsquare (M : Nat) (hn : ¬ ∃ s:Int, 0<s ∧ s*s=(M:Int)) :
    wsum (zeroPart (triples (4*M)) d2) h=0 := by
  let B := zeroPart (triples (4*M)) d2
  have hnil : B=[] := by
    cases hB : B with
    | nil => rfl
    | cons t l =>
      have ht : t∈B := by simp [hB]
      obtain ⟨hm,hd⟩ := (zero_mem _ _ _).mp ht
      have hv : valid (4*(M:Int)) t := by simpa using (triples_mem _ _).mp hm
      exact False.elim (hn (boundary_four_square M t hv hd))
  change wsum B h=0
  simp [hnil,wsum]

theorem S_four_boundary (M : Nat) (hMo : M%2=1) :
    S (4*M)%4=wsum (zeroPart (triples (4*M)) d2) h%4 := by
  have hN : (((4*M:Nat):Int))%4=0 := by omega
  have id := weighted_identity ((4*M:Nat):Int) (triples (4*M)) (triples_nodup _) (triples_mem _)
  have bg : wsum (zeroPart (triples (4*M)) d1) g=0 := by
    rw [wsum_congr _ g (fun _=>0) (by
      intro t ht
      obtain ⟨hm,hd⟩ := (zero_mem _ _ _).mp ht
      rw [g_support_even _ _ ((triples_mem _ _).mp hm) (by omega)]
      unfold d1 at hd
      have hh : ¬(t.u%2=0 ∧ t.a%2=1 ∧ t.b%8=0) := by omega
      simp [hh]),wsum_zero]
  rw [R_eq_S _ hN,bg] at id
  have he := L_four_even M hMo
  omega

-- Pair all positive divisors with their exact quotients.
def companion (M : Int) (a : Nat) : Nat := (M/(a:Int)).toNat

theorem companion_valid (M : Int) (hM : 0<M) (a : Nat) (ha : a∈divisors M) :
    companion M a∈divisors M ∧ companion M (companion M a)=a ∧
    (a:Int)*(companion M a:Int)=M := by
  obtain ⟨hap,hab,had⟩ := (divisors_mem M a hM).mp ha
  have hq := exact_div_pos M (a:Int) hM (by omega) had
  have he := Int.ediv_mul_cancel (Int.dvd_of_emod_eq_zero had)
  have hb : (companion M a:Int)=M/(a:Int) := by unfold companion; omega
  have hm : (a:Int)*(companion M a:Int)=M := by rw [hb,Int.mul_comm]; exact he
  have hbp : 0<(companion M a:Int) := by omega
  have hbnd : (companion M a:Int)≤M := by
    have hh := Int.mul_nonneg (show 0≤(a:Int)-1 by omega) (show 0≤(companion M a:Int) by omega)
    grind
  have hdiv : M%(companion M a:Int)=0 := by
    calc
      _ = ((a:Int)*(companion M a:Int))%(companion M a:Int) := congrArg (fun x:Int=>x%(companion M a:Int)) hm.symm
      _ = 0 := Int.mul_emod_left _ _
  refine ⟨(divisors_mem M _ hM).mpr ⟨by omega,hbnd,hdiv⟩,?_,hm⟩
  unfold companion at ⊢
  -- keep the quotient in the outer expression named for cancellation
  change (M/(companion M a:Int)).toNat=a
  have hh : M/(companion M a:Int)=(a:Int) := by
    calc
      _ = ((a:Int)*(companion M a:Int))/(companion M a:Int) := congrArg (fun x:Int=>x/(companion M a:Int)) hm.symm
      _ = (a:Int) := Int.mul_ediv_cancel _ (by omega)
  rw [hh]; simp

theorem companion_fixed (M : Int) (hM : 0<M) (a : Nat) (ha : a∈divisors M) :
    companion M a=a ↔ (a:Int)*(a:Int)=M := by
  have hm := (companion_valid M hM a ha).2.2
  have ap := ((divisors_mem M a hM).mp ha).1
  constructor
  · intro h; simpa [h] using hm
  · intro h
    have h' : (a:Int)*((companion M a:Int)-(a:Int))=0 := by grind
    have he := Int.mul_eq_zero.mp h'
    rcases he with he|he <;> omega

theorem divisor_parity (M : Int) (hM : 0<M) :
    divisorCount M%2=wsum (divisors M) (fun a=>if companion M a=a then 1 else 0)%2 := by
  let l := divisors M
  let p := fun a=>decide (a<companion M a)
  let q := fun a=>decide (companion M a<a)
  have hn : l.Nodup := List.Pairwise.filter _ List.nodup_range
  have f : ∀ a, a∈l.filter p → companion M a∈l.filter q ∧ companion M (companion M a)=a := by
    intro a ha
    obtain ⟨hm,hd⟩ := List.mem_filter.mp ha
    obtain ⟨hm',he,_⟩ := companion_valid M hM a hm
    exact ⟨List.mem_filter.mpr ⟨hm',by simpa [p,q,he] using hd⟩,he⟩
  have g : ∀ a, a∈l.filter q → companion M a∈l.filter p ∧ companion M (companion M a)=a := by
    intro a ha
    obtain ⟨hm,hd⟩ := List.mem_filter.mp ha
    obtain ⟨hm',he,_⟩ := companion_valid M hM a hm
    exact ⟨List.mem_filter.mpr ⟨hm',by simpa [p,q,he] using hd⟩,he⟩
  have eq := wsum_bij (l.filter p) (l.filter q) (List.Pairwise.filter _ hn) (List.Pairwise.filter _ hn)
    (companion M) (companion M) f g (fun _=>1) (fun _=>1) (by intro _ _; rfl)
  have de : divisorCount M=wsum (l.filter p) (fun _=>1)+wsum (l.filter q) (fun _=>1)+
      wsum l (fun a=>if companion M a=a then 1 else 0) := by
    unfold divisorCount
    change wsum l (fun _=>1)=_
    rw [wsum_filter,wsum_filter,←wsum_add,←wsum_add]
    apply wsum_congr
    intro a ha
    by_cases h : a<companion M a
    · have h' : ¬companion M a<a := by omega
      have h'' : companion M a≠a := by omega
      simp [p,q,h,h',h'']
    · by_cases h' : companion M a<a
      · have h'' : companion M a≠a := by omega
        simp [p,q,h,h',h'']
      · have h'' : companion M a=a := by omega
        simp [p,q,h'']
  change divisorCount M%2=wsum l (fun a=>if companion M a=a then 1 else 0)%2
  omega

theorem divisor_square_odd (M s : Int) (hM : 0<M) (hs : 0<s) (he : s*s=M) : divisorCount M%2=1 := by
  rw [divisor_parity M hM]
  have hmem : s.toNat∈divisors M := by
    have he' : (s.toNat:Int)=s := by omega
    apply (divisors_mem M _ hM).mpr
    rw [he']
    refine ⟨by omega,?_,?_⟩
    · have h := Int.mul_nonneg (show 0≤s-1 by omega) (show 0≤s by omega); grind
    · rw [←he]; exact Int.mul_emod_left _ _
  rw [wsum_congr _ _ (fun a=>if a=s.toNat then 1 else 0) (by
    intro a ha
    have hfix := companion_fixed M hM a ha
    have hp := ((divisors_mem M a hM).mp ha).1
    have eq : (a:Int)*(a:Int)=M ↔ a=s.toNat := by
      constructor
      · intro hh; have h:=square_pos_inj (a:Int) s (by omega) hs (by rw [hh,he]); omega
      · intro hh
        have h : (a:Int)=s := by omega
        rw [h,he]
    simp [hfix,eq])]
  have hn : (divisors M).Nodup := List.Pairwise.filter _ List.nodup_range
  rw [wsum_indicator_one _ _ hn hmem]
  decide

theorem divisor_nonsquare_even (M : Int) (hM : 0<M) (hn : ¬ ∃ s:Int,0<s ∧ s*s=M) : divisorCount M%2=0 := by
  rw [divisor_parity M hM]
  rw [wsum_congr _ _ (fun _=>0) (by
    intro a ha
    have hp := ((divisors_mem M a hM).mp ha).1
    have hf : companion M a≠a := by intro h; exact hn ⟨(a:Int),by omega,(companion_fixed M hM a ha).mp h⟩
    simp [hf]),wsum_zero]
  decide

theorem S_four (M : Nat) (hM : 0<M) (hMo : M%2=1) : S (4*M)%4=2*(divisorCount (M:Int)%2) := by
  rw [S_four_boundary M hMo]
  by_cases hs : ∃ s:Int,0<s ∧ s*s=(M:Int)
  · obtain ⟨s,hsp,hss⟩ := hs
    have hh := h_boundary_count (4*M) (2*s) (by omega) (by omega) (by simp; grind)
    rw [hh,divisor_square_odd (M:Int) s (by omega) hsp hss]
    have hmod : (s*s)%2=1 := by rw [hss]; omega
    have hpar : s%2=1 := by
      rw [Int.mul_emod] at hmod
      have h0 : s%2=0 ∨ s%2=1 := by omega
      rcases h0 with h0|h1
      · rw [h0] at hmod; omega
      · exact h1
    omega
  · rw [boundary_four_nonsquare M hs,divisor_nonsquare_even (M:Int) (by omega) hs]
    decide

theorem literalS_four (M : Nat) (hM : 0<M) (hMo : M%2=1) :
    literalS (4*M)/2%2=divisorCount (M:Int)%2 := by
  rw [literalS_eq]
  have h := S_four M hM hMo
  omega

-- A closed finite-base congruence, valid even before the exceptional
-- sum stabilizes. Its terms are actual signed/unsigned divisor counts.
def X (n M : Nat) : Int := if n≥3 then wsum (exceptionalDivisors n M) (fun _=>1) else 0

def J (p M : Nat) : Nat → Int
  | 0 => 0
  | j+1 => J p M j + X (p+2*(j+1)) M

theorem S_with_X (n M : Nat) (hn : n≥2) (hM : 0<M) (hMo : M%2=1) :
    S (2^n*M)%4=(2*(divisorCount (M:Int)+X n M))%4 := by
  by_cases h3 : n≥3
  · have h := S_ray_full n M h3 hM hMo
    simp [X,h3]
    omega
  · have e : n=2 := by omega
    subst n
    have h := S_four M hM hMo
    simp [X] at ⊢
    change S (4*M)%4=(2*divisorCount (M:Int))%4
    omega

theorem ray_j_step (p j M : Nat) : 2^(p+2*(j+1))*M=4*(2^(p+2*j)*M) := by
  have h : p+2*(j+1)=p+2*j+2 := by omega
  rw [h,ray_step]

theorem T_ray_base (p M : Nat) (j : Nat) : T (2^(p+2*j)*M)%2=T (2^p*M)%2 := by
  induction j with
  | zero => simp
  | succ j ih => rw [ray_j_step,T_scale,ih]

-- Modulo-four accumulator; using C+2S also covers the initial step.
def accumulator (N : Nat) : Int := C N+2*S N

theorem acc_scale (N : Nat) : accumulator (4*N)=accumulator N+S (4*N)+2*T N := by
  unfold accumulator
  rw [C_scale_exact]
  omega

theorem wsum_four_telescope (p M j : Nat) (hM : 0<M) (hMo : M%2=1) :
    accumulator (2^(p+2*j)*M)%4=(accumulator (2^p*M)+2*(j:Int)*(T (2^p*M)+divisorCount (M:Int))+2*J p M j)%4 := by
  induction j with
  | zero => simp [J]
  | succ j ih =>
    rw [ray_j_step,acc_scale]
    have hs := S_with_X (p+2*(j+1)) M (by omega) hM hMo
    rw [ray_j_step] at hs
    have ht := T_ray_base p M j
    have hT : (2*T (2^(p+2*j)*M))%4=(2*T (2^p*M))%4 := by omega
    have hJ : J p M (j+1)=J p M j+X (p+2*(j+1)) M := rfl
    have e : accumulator (2^p*M)+2*((j+1:Nat):Int)*(T (2^p*M)+divisorCount (M:Int))+2*J p M (j+1)
      = (accumulator (2^p*M)+2*(j:Int)*(T (2^p*M)+divisorCount (M:Int))+2*J p M j)
      +2*(divisorCount (M:Int)+X (p+2*(j+1)) M)+2*T (2^p*M) := by rw [hJ]; simp; grind
    rw [e]
    omega

theorem literalC_finite_base (p M j : Nat) (hj : 0<j) (hM : 0<M) (hMo : M%2=1) :
    literalC (2^(p+2*j)*M)%4=(literalC (2^p*M)+2*literalS (2^p*M)+2*(j:Int)*(T (2^p*M)+divisorCount (M:Int))+2*J p M j)%4 := by
  rw [literalC_eq,literalC_eq,literalS_eq]
  have he := S_ray_even (p+2*j) M (by omega)
  have h := wsum_four_telescope p M j hM hMo
  unfold accumulator at h
  omega

-- The exact exception count vanishes once the index has reached the cutoff.
theorem X_zero (n M : Nat) (hn : n≥3) (hM : 0<M) (hb : M≤2^(n-2)) : X n M=0 := by
  have he : exceptionalDivisors n M=[] := by
    let L := exceptionalDivisors n M
    have hnone : ∀ a, a∉L := by
      intro a ha
      have hh : a∈exceptionalDivisors n M := ha
      unfold exceptionalDivisors at hh
      obtain ⟨hm,hx⟩ := List.mem_filter.mp hh
      have hp := ((divisors_mem (M:Int) a (by omega)).mp hm).1
      obtain ⟨hc,_,he⟩ := companion_valid (M:Int) (by omega) a hm
      have hcap : (companion (M:Int) a:Int)≤(M:Int) := ((divisors_mem (M:Int) _ (by omega)).mp hc).2.1
      have hq : (companion (M:Int) a:Int)=(M:Int)/(a:Int) := by
        unfold companion
        have hx := exact_div_pos (M:Int) (a:Int) (by omega) (by omega) ((divisors_mem (M:Int) a (by omega)).mp hm).2.2
        omega
      have hb' : (M:Int)≤(2:Int)^(n-2) := by exact_mod_cast hb
      have hpw : 0≤(2:Int)^(n-2) := Int.pow_nonneg (by decide)
      have hn' : 0≤(2:Int)^(n-2)*((a:Int)-1) := Int.mul_nonneg hpw (by omega)
      have hineq : (M:Int)/(a:Int)>(2:Int)^(n-2)*(a:Int) := by simpa using hx
      grind
    cases hL : L with
    | nil => exact hL
    | cons a l => exact False.elim (hnone a (by simp [hL]))
  simp [X,hn,he,wsum]

theorem J_stable (p M j k : Nat) (hj : 0<j) (hM : 0<M) (hb : M≤2^(p+2*j)) :
    J p M (j+k)=J p M j := by
  induction k with
  | zero => simp
  | succ k ih =>
    change J p M (j+k+1)=J p M j
    change J p M (j+k)+X (p+2*(j+k+1)) M=J p M j
    rw [ih]
    have h3 : p+2*(j+k+1)≥3 := by omega
    have he : p+2*(j+k+1)-2=p+2*(j+k) := by omega
    have hb' : M≤2^(p+2*(j+k+1)-2) := by
      rw [he]
      exact Nat.le_trans hb (Nat.pow_le_pow_right (by decide) (by omega))
    rw [X_zero _ _ h3 hM hb',Int.add_zero]

theorem literalC_eventual_base (p M j k : Nat) (hj : 0<j) (hM : 0<M) (hMo : M%2=1) (hb : M≤2^(p+2*j)) :
    literalC (2^(p+2*(j+k))*M)%4=(literalC (2^p*M)+2*literalS (2^p*M)+2*((j+k:Nat):Int)*(T (2^p*M)+divisorCount (M:Int))+2*J p M j)%4 := by
  rw [literalC_finite_base p M (j+k) (by omega) hM hMo,J_stable p M j k hj hM hb]

#print axioms S_with_X
#print axioms T_ray_base
#print axioms literalC_finite_base
#print axioms X_zero
#print axioms J_stable
#print axioms literalC_eventual_base
#print axioms g_support_even
#print axioms h_boundary_count
#print axioms support_four
#print axioms L_four_even
#print axioms boundary_four_square
#print axioms boundary_four_nonsquare
#print axioms S_four_boundary
#print axioms companion_valid
#print axioms companion_fixed
#print axioms divisor_parity
#print axioms divisor_square_odd
#print axioms divisor_nonsquare_even
#print axioms literalS_four
end SarmahKalitaFour62
