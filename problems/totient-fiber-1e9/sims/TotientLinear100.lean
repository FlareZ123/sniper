import Std

namespace TotientLinear100

/-- Prime as having no nontrivial proper divisor. -/
def Prime (p : Nat) : Prop := 2 ≤ p ∧ ∀ d, 2 ≤ d → d ∣ p → p ≤ d

/-- Exact composite write guard for an increasing prime loop that stops
    immediately after its first prime divisor of u. -/
def Write (u p n : Nat) : Prop :=
  2 ≤ u ∧ Prime p ∧ u * p = n ∧ ∀ q, Prime q → q ∣ u → p ≤ q

/-- An elementary bounded least-witness construction, no Mathlib. -/
theorem leastWitness (P : Nat → Prop) (n : Nat) (hn : P n) :
    ∃ p, P p ∧ p ≤ n ∧ ∀ d, P d → p ≤ d := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases h : ∃ d, d < n ∧ P d
    · obtain ⟨d,hd,hP⟩ := h
      obtain ⟨p,hp,hpd,hm⟩ := ih d hd hP
      exact ⟨p,hp,by omega,hm⟩
    · exact ⟨n,hn,Nat.le_refl n,fun d hd => by
        by_cases hdn : d<n
        · exact False.elim (h ⟨d,hdn,hd⟩)
        · omega⟩

/-- Every integer at least two has a least prime divisor; it is also
    the least divisor greater than one. -/
theorem leastPrime (n : Nat) (hn : 2 ≤ n) :
    ∃ p, Prime p ∧ p ∣ n ∧ ∀ d, 2 ≤ d → d ∣ n → p ≤ d := by
  obtain ⟨p,⟨hp,hpn⟩,_,hm⟩ := leastWitness (fun d => 2 ≤ d ∧ d ∣ n) n ⟨hn,Nat.dvd_refl n⟩
  refine ⟨p,⟨hp,?_⟩,hpn,?_⟩
  · intro d hd hdp
    exact hm d ⟨hd,Nat.dvd_trans hdp hpn⟩
  · intro d hd hdn
    exact hm d ⟨hd,hdn⟩

/-- Distinct primes are coprime. -/
theorem primeCoprime {p q : Nat} (hp : Prime p) (hq : Prime q) (hne : p ≠ q) :
    p.Coprime q := by
  apply Nat.coprime_iff_gcd_eq_one.mpr
  have hd1 := Nat.gcd_dvd_left p q
  have hd2 := Nat.gcd_dvd_right p q
  have hg1 : p.gcd q ≤ p := Nat.le_of_dvd (by have := hp.1; omega) hd1
  have hg2 : p.gcd q ≤ q := Nat.le_of_dvd (by have := hq.1; omega) hd2
  have hpos : 0 < p.gcd q := by
    have := Nat.gcd_pos_of_pos_left q (show 0 < p from by have := hp.1; omega)
    exact this
  by_cases hg : 2 ≤ p.gcd q
  · have h1 := hp.2 _ hg hd1
    have h2 := hq.2 _ hg hd2
    exact False.elim (hne (by omega))
  · omega

/-- Every composite gets one write from an earlier index, and its prime
    is no larger than the cofactor. -/
theorem compositeWriteExists (n : Nat) (hn : 2 ≤ n) (hc : ¬Prime n) :
    ∃ u p, Write u p n ∧ p ≤ u ∧ u < n := by
  obtain ⟨p,hp,hpd,hm⟩ := leastPrime n hn
  obtain ⟨u,hu⟩ := hpd
  have hpu : 2 ≤ p := hp.1
  have hu2 : 2 ≤ u := by
    by_cases hu0 : u=0
    · simp [hu0] at hu
      omega
    by_cases hu1 : u=1
    · simp [hu1] at hu
      rw [hu] at hc
      exact False.elim (hc hp)
    omega
  have hnp : u*p=n := by rw [hu,Nat.mul_comm]
  have hud : u ∣ n := ⟨p,by rw [hnp]⟩
  have hle : p ≤ u := hm u hu2 hud
  have hlt : u < n := by
    have hmul := Nat.mul_le_mul_left u hpu
    omega
  refine ⟨u,p,⟨hu2,hp,hnp,?_⟩,hle,hlt⟩
  intro q hq hqu
  exact hm q hq.1 (Nat.dvd_trans hqu hud)

/-- A write's prime is the least prime divisor of the output. -/
theorem writeLeast {u p n : Nat} (h : Write u p n) :
    p ∣ n ∧ ∀ q, Prime q → q ∣ n → p ≤ q := by
  obtain ⟨_,hp,hn,hmin⟩ := h
  refine ⟨⟨u,by rw [← hn,Nat.mul_comm]⟩,?_⟩
  intro q hq hqn
  by_cases he : q=p
  · omega
  · have hcop := primeCoprime hq hp he
    rw [← hn] at hqn
    exact hmin q hq (hcop.dvd_of_dvd_mul_right hqn)

/-- No composite can be assigned twice, regardless of iteration order. -/
theorem writeUnique {u p v q n : Nat} (h : Write u p n) (g : Write v q n) :
    u=v ∧ p=q := by
  have hl := writeLeast h
  have hr := writeLeast g
  have hpq := hl.2 q g.2.1 hr.1
  have hqp := hr.2 p h.2.1 hl.1
  have he : p=q := by omega
  have hn : u*p=v*p := by rw [h.2.2.1,he,g.2.2.1]
  have hp := h.2.1.1
  exact ⟨Nat.mul_right_cancel (by omega) hn,he⟩

/-- A prime is never assigned by a composite write. -/
theorem primeNoWrite {u p n : Nat} (hp : Prime n) (h : Write u p n) : False := by
  have hd := (writeLeast h).1
  have hprime := h.2.1.1
  have hmin := hp.2 p hprime hd
  have hmul := Nat.mul_le_mul_right p h.1
  have hn := h.2.2.1
  omega

/-- Odd composite writes have odd cofactor and odd prime, as required
    by the odd-only implementation. -/
theorem oddWrite {u p n : Nat} (h : Write u p n) (ho : n%2=1) :
    u%2=1 ∧ p%2=1 := by
  have he := h.2.2.1
  rw [← he,Nat.mul_mod] at ho
  rcases Nat.mod_two_eq_zero_or_one u with hu | hu <;>
    rcases Nat.mod_two_eq_zero_or_one p with hp | hp <;> simp_all

/-- The C++ optimization retains only primes at most sqrt(N). -/
theorem writePrimeBound {u p n N : Nat} (h : Write u p n) (hle : p ≤ u) (hn : n≤N) :
    p*p ≤ N := by
  have hp := Nat.mul_le_mul_right p hle
  rw [h.2.2.1] at hp
  exact Nat.le_trans hp hn

/-- Every positive integer is a power of two times an odd integer. -/
theorem oddPartExists (n : Nat) (hn : 0<n) : ∃ k u, u%2=1 ∧ n=2^k*u := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    rcases Nat.mod_two_eq_zero_or_one n with he | ho
    · have hdiv : 2 ∣ n := Nat.dvd_of_mod_eq_zero he
      have hd := Nat.div_mul_cancel hdiv
      have hpos : 0<n/2 := by omega
      have hlt : n/2<n := by omega
      obtain ⟨k,u,hu,h⟩ := ih (n/2) hlt hpos
      refine ⟨k+1,u,hu,?_⟩
      calc
        n = (n/2)*2 := hd.symm
        _ = (2^k*u)*2 := by rw [h]
        _ = 2^(k+1)*u := by rw [Nat.pow_succ]; ac_rfl
    · exact ⟨0,n,ho,by simp⟩

/-- The odd part decomposition is unique. -/
theorem oddPartUnique {k l u v : Nat} (hu : u%2=1) (hv : v%2=1)
    (he : 2^k*u=2^l*v) : k=l ∧ u=v := by
  induction k generalizing l u v with
  | zero =>
    cases l with
    | zero => simp at he; exact ⟨rfl,he⟩
    | succ l =>
      have hd : 2 ∣ 2^(l+1)*v := ⟨2^l*v,by rw [Nat.pow_succ]; ac_rfl⟩
      have hm := Nat.mod_eq_zero_of_dvd hd
      simp only [Nat.pow_zero,Nat.one_mul] at he
      rw [← he] at hm
      omega
  | succ k ih =>
    cases l with
    | zero =>
      have hd : 2 ∣ 2^(k+1)*u := ⟨2^k*u,by rw [Nat.pow_succ]; ac_rfl⟩
      have hm := Nat.mod_eq_zero_of_dvd hd
      simp only [Nat.pow_zero,Nat.one_mul] at he
      rw [he] at hm
      omega
    | succ l =>
      rw [Nat.pow_succ,Nat.pow_succ] at he
      have hh : (2^k*u)*2=(2^l*v)*2 := by
        calc
          (2^k*u)*2 = (2^k*2)*u := by ac_rfl
          _ = (2^l*2)*v := he
          _ = (2^l*v)*2 := by ac_rfl
      obtain ⟨hkl,huv⟩ := ih hu hv (Nat.mul_right_cancel (by decide) hh)
      exact ⟨congrArg Nat.succ hkl,huv⟩

/-- Totient histogram slots are injective on the only possible totient
    values: 1 and positive even integers. -/
def ValidTotient (f : Nat) : Prop := f=1 ∨ (0<f ∧ f%2=0)

theorem slotInjective {f g : Nat} (hf : ValidTotient f) (hg : ValidTotient g)
    (h : f/2=g/2) : f=g := by
  unfold ValidTotient at hf hg
  omega

/-- Literal source statistic: the bounded preimage count for an integer
    totient m, using the coprime-residue definition of Euler phi. -/
def phiLiteral (n : Nat) : Nat :=
  (List.range n).countP (fun a => a.gcd n == 1)

def fiber (N m : Nat) : Nat :=
  (List.range N).countP (fun i => phiLiteral (i+1) == m)

/-- A correct phi table can be counted by half-index slots without
    changing any fiber count. This is the literal histogram interface. -/
theorem slotFiberCorrect (N m : Nat) (F : Nat → Nat)
    (hF : ∀ i, i<N → F (i+1)=phiLiteral (i+1))
    (hValid : ∀ i, i<N → ValidTotient (phiLiteral (i+1)))
    (hm : ValidTotient m) :
    (List.range N).countP (fun i => F (i+1)/2 == m/2) = fiber N m := by
  unfold fiber
  apply List.countP_congr
  intro i hi
  have h := List.mem_range.mp hi
  rw [hF i h]
  simp only [beq_iff_eq]
  exact ⟨slotInjective (hValid i h) hm,fun e => congrArg (fun x : Nat => x/2) e⟩


/-- Divisibility by p is precisely the obstruction to being coprime to p. -/
theorem coprimePrime {a p : Nat} (hp : Prime p) : a.Coprime p ↔ ¬p ∣ a := by
  constructor
  · intro hc hd
    exact Nat.not_coprime_of_dvd_of_dvd (by have := hp.1; omega) hd (Nat.dvd_refl p) hc
  · intro hnd
    apply Nat.coprime_iff_gcd_eq_one.mpr
    have hpos := Nat.gcd_pos_of_pos_right a (show 0<p from by have := hp.1; omega)
    have hle := Nat.le_of_dvd (show 0<p from by have := hp.1; omega) (Nat.gcd_dvd_right a p)
    by_cases h : 2≤a.gcd p
    · have hge := hp.2 _ h (Nat.gcd_dvd_right a p)
      have he : a.gcd p=p := by omega
      have hd := Nat.gcd_dvd_left a p
      rw [he] at hd
      exact False.elim (hnd hd)
    · omega

/-- Coprimality with u is invariant under adding a multiple of u. -/
theorem liftCoprime (a k u p : Nat) :
    (a+k*u).Coprime (u*p) ↔ a.Coprime u ∧ (a+k*u).Coprime p := by
  rw [Nat.coprime_mul_iff_right]
  unfold Nat.Coprime
  rw [Nat.gcd_add_mul_right_left]

/-- Multiplication by a unit followed by translation permutes residues. -/
theorem residueInjective {u p a k l : Nat} (hc : p.Coprime u) (hk : k<p) (hl : l<p)
    (he : (a+k*u)%p=(a+l*u)%p) : k=l := by
  have cancel : ∀ i j : Nat, i<p → j≤i →
      (a+i*u)%p=(a+j*u)%p → i=j := by
    intro i j hi hj h
    have hd : p ∣ (a+i*u)-(a+j*u) := Nat.dvd_of_mod_eq_zero (Nat.sub_mod_eq_zero_of_mod_eq h)
    rw [Nat.add_sub_add_left,← Nat.sub_mul] at hd
    have hd2 := hc.dvd_of_dvd_mul_right hd
    by_cases hz : i-j=0
    · omega
    · have := Nat.le_of_dvd (show 0<i-j from by omega) hd2
      omega
  by_cases h : k≤l
  · exact (cancel l k hl h he.symm).symm
  · exact cancel k l hk (by omega) he

/-- An injective self-map on the finite residue list is a permutation;
    used here without relying on any library finite-field axiom. -/
theorem rangeMapPerm {p : Nat} (f : Nat → Nat)
    (hr : ∀ k, k<p → f k<p)
    (hi : ∀ k l, k<p → l<p → f k=f l → k=l) :
    ((List.range p).map f).Perm (List.range p) := by
  have hnd : ((List.range p).map f).Nodup := by
    change List.Pairwise (· ≠ ·) ((List.range p).map f)
    rw [List.pairwise_map]
    exact List.Pairwise.imp_of_mem (fun ha hb hn he => hn (hi _ _ (List.mem_range.mp ha) (List.mem_range.mp hb) he)) List.nodup_range
  have hsub : ((List.range p).map f) ⊆ List.range p := by
    intro x hx
    obtain ⟨k,hk,rfl⟩ := List.mem_map.mp hx
    exact List.mem_range.mpr (hr k (List.mem_range.mp hk))
  apply (List.perm_ext_iff_of_nodup hnd List.nodup_range).mpr
  intro x
  refine ⟨fun hx => hsub hx,?_⟩
  intro hx
  by_cases hm : x ∈ (List.range p).map f
  · exact hm
  · have hn := List.nodup_cons.mpr ⟨hm,hnd⟩
    have hs : x :: (List.range p).map f ⊆ List.range p := by
      intro y hy
      rcases List.mem_cons.mp hy with hy | hy
      · simpa [hy] using hx
      · exact hsub hy
    have hlen := hn.length_le_of_subset hs
    simp at hlen
    omega

/-- Precisely p-1 nonzero residues appear among the p translated unit multiples. -/
theorem unitLiftCount {u p a : Nat} (hp : 0<p) (hc : p.Coprime u) :
    (List.range p).countP (fun k => ((a+k*u)%p != 0))=p-1 := by
  have hperm := rangeMapPerm (p:=p) (fun k => (a+k*u)%p)
      (fun _ _ => Nat.mod_lt _ hp) (fun _ _ hk hl he => residueInjective hc hk hl he)
  have he := hperm.countP_eq (fun x => x != 0)
  rw [List.countP_map] at he
  change (List.range p).countP (fun k => ((a+k*u)%p != 0)) = (List.range p).countP (fun x => x != 0) at he
  rw [he]
  cases p with
  | zero => omega
  | succ p =>
    rw [List.range_succ_eq_map,List.countP_cons,List.countP_map]
    simp
    have h : (List.range p).countP ((fun x : Nat => x != 0) ∘ Nat.succ) = (List.range p).length := by
      apply List.countP_eq_length.mpr
      intro k _
      simp
    simpa using h

/-- For any base residue a, count its p lifts coprime to up. -/
theorem primeLiftCount {u p a : Nat} (hp : Prime p) :
    (List.range p).countP (fun k => (a+k*u).gcd (u*p) == 1) =
    if a.Coprime u then (if p ∣ u then p else p-1) else 0 := by
  by_cases ha : a.Coprime u
  · rw [ite_eq_left ha]
    by_cases hd : p ∣ u
    · rw [ite_eq_left hd]
      have hAll : (List.range p).countP (fun k => (a+k*u).gcd (u*p) == 1)=(List.range p).length := by
        apply List.countP_eq_length.mpr
        intro k _
        apply beq_iff_eq.mpr
        apply Nat.coprime_iff_gcd_eq_one.mp
        apply (liftCoprime a k u p).mpr
        refine ⟨ha,?_⟩
        have hcp : a.Coprime p := ha.coprime_dvd_right hd
        apply (coprimePrime hp).mpr
        intro hbad
        have hdu : p ∣ k*u := Nat.dvd_trans hd (Nat.dvd_mul_left u k)
        have hda := (Nat.dvd_add_left hdu).mp hbad
        exact (coprimePrime hp).mp hcp hda
      simpa using hAll
    · rw [ite_eq_right hd]
      have hc := ((coprimePrime hp).mpr hd).symm
      rw [← unitLiftCount (a:=a) (show 0<p from by have := hp.1; omega) hc]
      apply List.countP_congr
      intro k _
      simp only [beq_iff_eq,bne_iff_ne]
      change (a+k*u).Coprime (u*p) ↔ (a+k*u)%p≠0
      rw [liftCoprime,coprimePrime hp,Nat.dvd_iff_mod_eq_zero]
      exact ⟨fun h => h.2,fun h => ⟨ha,h⟩⟩
  · rw [ite_eq_right ha]
    apply List.countP_eq_zero.mpr
    intro k _ h
    exact ha ((liftCoprime a k u p).mp (beq_iff_eq.mp h)).1

/-- Rectangular lifting of residues has unique coordinates. -/
theorem liftInjective {u a b k l : Nat} (hu : 0<u) (ha : a<u) (hb : b<u)
    (he : a+k*u=b+l*u) : a=b ∧ k=l := by
  have hm := congrArg (fun x : Nat => x%u) he
  rw [Nat.add_mul_mod_self_right,Nat.add_mul_mod_self_right,Nat.mod_eq_of_lt ha,Nat.mod_eq_of_lt hb] at hm
  subst b
  have hkl : k*u=l*u := by omega
  exact ⟨rfl,Nat.mul_right_cancel hu hkl⟩

/-- Enumerating all base residues a<u and k<p gives exactly [0,up). -/
theorem liftRangePerm {u p : Nat} (hu : 0<u) :
    ((List.range u).flatMap (fun a => (List.range p).map (fun k => a+k*u))).Perm (List.range (u*p)) := by
  have hnd : ((List.range u).flatMap (fun a => (List.range p).map (fun k => a+k*u))).Nodup := by
    change List.Pairwise (· ≠ ·) _
    rw [List.pairwise_flatMap]
    constructor
    · intro a ha
      rw [List.pairwise_map]
      exact List.Pairwise.imp_of_mem (fun _ _ hn he => hn (liftInjective hu (List.mem_range.mp ha) (List.mem_range.mp ha) he).2) List.nodup_range
    · apply List.Pairwise.imp_of_mem _ (List.nodup_range (n:=u))
      intro a b ha hb hn x hx y hy he
      obtain ⟨k,_,rfl⟩ := List.mem_map.mp hx
      obtain ⟨l,_,rfl⟩ := List.mem_map.mp hy
      exact hn (liftInjective hu (List.mem_range.mp ha) (List.mem_range.mp hb) he).1
  apply (List.perm_ext_iff_of_nodup hnd List.nodup_range).mpr
  intro x
  constructor
  · intro hx
    obtain ⟨a,ha,hmap⟩ := List.mem_flatMap.mp hx
    obtain ⟨k,hkr,rfl⟩ := List.mem_map.mp hmap
    have hka : k+1≤p := by have := List.mem_range.mp hkr; omega
    have hmul := Nat.mul_le_mul_right u hka
    rw [Nat.add_mul,Nat.one_mul,Nat.mul_comm p u] at hmul
    exact List.mem_range.mpr (by have := List.mem_range.mp ha; omega)
  · intro hx
    have h := List.mem_range.mp hx
    have hk : x/u<p := Nat.div_lt_of_lt_mul h
    refine List.mem_flatMap.mpr ⟨x%u,List.mem_range.mpr (Nat.mod_lt x hu),?_⟩
    exact List.mem_map.mpr ⟨x/u,List.mem_range.mpr hk,Nat.mod_add_div' x u⟩

/-- A constant number of lifts for each true base predicate multiplies its count. -/
theorem sumCount {α : Type} (P : α → Bool) (c : Nat) (l : List α) :
    (l.map (fun x => if P x then c else 0)).sum = l.countP P*c := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.map_cons,List.sum_cons,ih,List.countP_cons]
    by_cases h : P a=true
    · simp [h,Nat.add_mul,Nat.add_comm]
    · simp [h]

/-- The actual literal Euler totient obeys the linear sieve recurrence.
    No multiplicativity or prime-power formula is assumed. -/
theorem phiRecurrence {u p : Nat} (hu : 0<u) (hp : Prime p) :
    phiLiteral (u*p) = phiLiteral u*(if p ∣ u then p else p-1) := by
  unfold phiLiteral
  rw [← (liftRangePerm (p:=p) hu).countP_eq (fun a => a.gcd (u*p) == 1)]
  rw [List.countP_flatMap]
  have h : (List.range u).map (List.countP (fun a => a.gcd (u*p) == 1) ∘
      (fun a => (List.range p).map (fun k => a+k*u))) =
      (List.range u).map (fun a => if a.gcd u == 1 then (if p ∣ u then p else p-1) else 0) := by
    apply List.map_congr_left
    intro a _
    simp only [Function.comp_apply,List.countP_map]
    change (List.range p).countP (fun k => (a+k*u).gcd (u*p) == 1) = _
    rw [primeLiftCount hp]
    simp only [beq_iff_eq,Nat.coprime_iff_gcd_eq_one]
  rw [h,sumCount]

/-- phi(1)=1 and phi(p)=p-1 for primes, from the literal recurrence. -/
theorem phiOne : phiLiteral 1=1 := by decide

theorem phiPrime {p : Nat} (hp : Prime p) : phiLiteral p=p-1 := by
  have h := phiRecurrence (u:=1) (p:=p) (by decide) hp
  rw [Nat.one_mul,phiOne] at h
  have hn : ¬p ∣ 1 := by
    intro hd
    have := Nat.le_of_dvd (by decide : 0<1) hd
    have := hp.1
    omega
  simpa [hn] using h


/-- The factor 2 used in the odd-part enumeration is prime. -/
theorem primeTwo : Prime 2 := by
  exact ⟨by decide,fun _ hd _ => hd⟩

theorem phiOddDouble {u : Nat} (hu : 0<u) (ho : u%2=1) :
    phiLiteral (u*2)=phiLiteral u := by
  have hn : ¬2 ∣ u := fun h => by have := Nat.mod_eq_zero_of_dvd h; omega
  simpa [hn] using phiRecurrence hu primeTwo

theorem phiEvenDouble {u : Nat} (hu : 0<u) (he : u%2=0) :
    phiLiteral (u*2)=phiLiteral u*2 := by
  have hd : 2 ∣ u := Nat.dvd_of_mod_eq_zero he
  simpa [hd] using phiRecurrence hu primeTwo

/-- The literal totient of a positive n is positive and at most n. -/
theorem phiBound {n : Nat} (hn : 0<n) : 0<phiLiteral n ∧ phiLiteral n≤n := by
  have hb : phiLiteral n ≤ n := by
    unfold phiLiteral
    rw [List.countP_eq_length_filter]
    simpa using List.length_filter_le (fun a : Nat => a.gcd n == 1) (List.range n)
  have hp : 0<phiLiteral n := by
    by_cases h : n=1
    · simp [h,phiOne]
    · by_cases hz : phiLiteral n=0
      · have ho : (1:Nat) ∈ List.range n := List.mem_range.mpr (by omega)
        have hbad := (List.countP_eq_zero.mp hz) 1 ho
        simp at hbad
      · omega
  exact ⟨hp,hb⟩

/-- Every totient above n=2 is even, proved from the literal recurrence. -/
theorem phiParity {n : Nat} (hn : 2<n) : phiLiteral n % 2=0 := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    by_cases hp : Prime n
    · rw [phiPrime hp]
      have hnodd : n%2=1 := by
        rcases Nat.mod_two_eq_zero_or_one n with he | ho
        · have hd : 2 ∣ n := Nat.dvd_of_mod_eq_zero he
          have := hp.2 2 (by decide) hd
          omega
        · exact ho
      omega
    · obtain ⟨u,p,hw,hpu,hun⟩ := compositeWriteExists n (by omega) hp
      have hu := hw.1
      rw [← hw.2.2.1,phiRecurrence (by omega) hw.2.1]
      by_cases hlarge : 2<u
      · have he := ih u hun hlarge
        rw [Nat.mul_mod,he,Nat.zero_mul,Nat.zero_mod]
      · have heu : u=2 := by omega
        have hep : p=2 := by have := hw.2.1.1; omega
        subst u
        subst p
        decide

theorem phiValid {n : Nat} (hn : 0<n) : ValidTotient (phiLiteral n) := by
  by_cases h : 2<n
  · exact Or.inr ⟨(phiBound hn).1,phiParity h⟩
  · have he : n=1 ∨ n=2 := by omega
    rcases he with he | he <;> subst n <;> exact Or.inl (by decide)

/-- Correctness of the entire least-prime recurrence as an integer table.
    Any F obeying the exact initial/prime/unique-composite assignments
    agrees with the literal coprime-residue totient at every positive
    index through the bound. -/
theorem sieveCorrect (N : Nat) (F : Nat → Nat)
    (hOne : F 1=1)
    (hPrime : ∀ p, p≤N → Prime p → F p=p-1)
    (hWrite : ∀ u p n, n≤N → Write u p n →
       F n = F u*(if p ∣ u then p else p-1)) :
    ∀ n, 0<n → n≤N → F n=phiLiteral n := by
  intro n
  induction n using Nat.strongRecOn with
  | ind n ih =>
    intro hn hnN
    by_cases he : n=1
    · simpa [he,phiOne] using hOne
    · have hge : 2≤n := by omega
      by_cases hp : Prime n
      · rw [hPrime n hnN hp,phiPrime hp]
      · obtain ⟨u,p,hw,_,hlt⟩ := compositeWriteExists n hge hp
        have hu : 0<u := by have := hw.1; omega
        rw [hWrite u p n hnN hw,ih u hlt hu (by omega),← phiRecurrence hu hw.2.1,hw.2.2.1]

/-- Values outside the valid slot domain contribute no preimages. -/
theorem invalidFiberZero (N m : Nat) (h : ¬ValidTotient m) : fiber N m=0 := by
  apply List.countP_eq_zero.mpr
  intro i _ hi
  have he := beq_iff_eq.mp hi
  have hv := phiValid (n:=i+1) (by omega)
  rw [he] at hv
  exact h hv

theorem aboveBoundFiberZero (N m : Nat) (h : N<m) : fiber N m=0 := by
  apply List.countP_eq_zero.mpr
  intro i hi he
  have hb := (phiBound (n:=i+1) (by omega)).2
  have hlt := List.mem_range.mp hi
  have heq := beq_iff_eq.mp he
  omega

/-- Literal maximum statement from the source: the maximizing value m,
    exact count c, and all positive-integer preimages bounded by N. -/
def MaxFiber (N m c : Nat) : Prop := fiber N m=c ∧ ∀ t, fiber N t≤c

/-- An exhaustively scanned histogram of a correct table certifies the
    exact literal maximum, including all absent or oversized values.
    The concrete billion-point computation supplies the table and scan
    hypotheses; this theorem does not claim their kernel evaluation. -/
theorem scanCorrect (N m c : Nat) (F H : Nat → Nat)
    (hF : ∀ n, 0<n → n≤N → F n=phiLiteral n)
    (hH : ∀ j, j≤N/2 → H j=(List.range N).countP (fun i => F (i+1)/2==j))
    (hm : ValidTotient m) (hmN : m≤N) (hc : H (m/2)=c)
    (hmax : ∀ j, j≤N/2 → H j≤c) : MaxFiber N m c := by
  have hf : ∀ t, ValidTotient t → t≤N → H (t/2)=fiber N t := by
    intro t ht htN
    rw [hH (t/2) (by omega)]
    exact slotFiberCorrect N t F (fun i hi => hF (i+1) (by omega) (by omega))
      (fun i _ => phiValid (n:=i+1) (by omega)) ht
  refine ⟨(hf m hm hmN).symm.trans hc,?_⟩
  intro t
  by_cases ht : ValidTotient t
  · by_cases htn : t≤N
    · rw [← hf t ht htn]
      exact hmax _ (by omega)
    · rw [aboveBoundFiberZero N t (by omega)]
      omega
  · rw [invalidFiberZero N t ht]
    omega

#print axioms primeTwo
#print axioms phiOddDouble
#print axioms phiEvenDouble
#print axioms phiBound
#print axioms phiParity
#print axioms phiValid
#print axioms sieveCorrect
#print axioms invalidFiberZero
#print axioms aboveBoundFiberZero
#print axioms scanCorrect

#print axioms coprimePrime
#print axioms liftCoprime
#print axioms residueInjective
#print axioms rangeMapPerm
#print axioms unitLiftCount
#print axioms primeLiftCount
#print axioms liftInjective
#print axioms liftRangePerm
#print axioms sumCount
#print axioms phiRecurrence
#print axioms phiOne
#print axioms phiPrime

#print axioms leastWitness
#print axioms leastPrime
#print axioms primeCoprime
#print axioms compositeWriteExists
#print axioms writeLeast
#print axioms writeUnique
#print axioms primeNoWrite
#print axioms oddWrite
#print axioms writePrimeBound
#print axioms oddPartExists
#print axioms oddPartUnique
#print axioms slotInjective
#print axioms slotFiberCorrect

end TotientLinear100
