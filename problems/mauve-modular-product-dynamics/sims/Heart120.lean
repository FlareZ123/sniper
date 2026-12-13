import Std

namespace Heart120

def heart (a b : Nat) := (a*b) % (a+b)

def next {n : Nat} (i : Fin n) : Fin n := ⟨(i.val+1)%n, Nat.mod_lt _ (by have := i.isLt; omega)⟩

-- Bezout identity, with signed coefficients, obtained by Euclid induction.
theorem bezout (a b : Nat) : ∃ x y : Int, x*(a:Int)+y*(b:Int) = (a.gcd b : Int) := by
  induction a, b using Nat.gcd.induction with
  | H0 b => exact ⟨0, 1, by simp⟩
  | H1 a b ha ih =>
    obtain ⟨x,y,h⟩ := ih
    refine ⟨y-x*(b/a:Int), x, ?_⟩
    rw [Nat.gcd_rec a b, ← h]
    have he : (b%a:Nat) + a*(b/a) = b := Nat.mod_add_div b a
    have he' : ((b%a:Nat):Int) + (a:Int)*((b/a:Nat):Int) = b := by exact_mod_cast he
    grind

-- A residue satisfying a linear congruence for a coprime coefficient.
theorem linear_congruence {a m : Nat} (h : Nat.Coprime a m) (r : Int) :
    ∃ x : Int, (m:Int) ∣ x*(a:Int)-r := by
  obtain ⟨u,v,huv⟩ := bezout a m
  rw [h] at huv
  refine ⟨r*u, -r*v, ?_⟩
  grind

-- Merge two coprime congruences using Bezout.
theorem crt_two {m n : Nat} (h : Nat.Coprime m n) (r s : Int) :
    ∃ x : Int, (m:Int) ∣ x-r ∧ (n:Int) ∣ x-s := by
  obtain ⟨u,v,huv⟩ := bezout m n
  rw [h] at huv
  refine ⟨r+u*(m:Int)*(s-r), ?_, ?_⟩
  · refine ⟨u*(s-r), ?_⟩
    grind
  · refine ⟨v*(r-s), ?_⟩
    grind

-- Product of the first k moduli.
def prod (m : Nat → Nat) : Nat → Nat
  | 0 => 1
  | k+1 => prod m k * m k

theorem prod_dvd (m : Nat → Nat) (k i : Nat) (h : i < k) : m i ∣ prod m k := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [prod]
    by_cases h' : i=k
    · subst i; exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_mul_right_of_dvd (ih (by omega)) _

theorem prod_coprime (m : Nat → Nat) (k : Nat)
    (h : ∀ i, i<k → Nat.Coprime (m i) (m k)) : Nat.Coprime (prod m k) (m k) := by
  have aux : ∀ j, j≤k → Nat.Coprime (prod m j) (m k) := by
    intro j hj
    induction j with
    | zero => simp [prod]
    | succ j ih =>
      exact Nat.Coprime.mul_left (ih (by omega)) (h j (by omega))
  exact aux k (Nat.le_refl k)

-- Arbitrary finite family of pairwise coprime congruences.
theorem crt (m : Nat → Nat) (r : Nat → Int) (k : Nat)
    (hm : ∀ i j, i<j → j<k → Nat.Coprime (m i) (m j)) :
    ∃ x : Int, ∀ i, i<k → (m i:Int) ∣ x-r i := by
  induction k with
  | zero => exact ⟨0, by omega⟩
  | succ k ih =>
    obtain ⟨x,hx⟩ := ih (fun i j hij hj => hm i j hij (by omega))
    obtain ⟨y,hy1,hy2⟩ := crt_two (prod_coprime m k (fun i hi => hm i k hi (by omega))) x (r k)
    refine ⟨y, ?_⟩
    intro i hi
    by_cases eq : i=k
    · subst i; exact hy2
    · have hdiv : (m i:Int) ∣ (prod m k:Int) := by exact_mod_cast prod_dvd m k i (by omega)
      have h := Int.dvd_trans hdiv hy1
      have hh := Int.dvd_add h (hx i (by omega))
      rw [show y - x + (x - r i) = y - r i by omega] at hh
      exact hh

-- Every positive integer up to k divides this positive product.
def fac : Nat → Nat
  | 0 => 1
  | k+1 => fac k * (k+1)

theorem fac_pos (k : Nat) : 0 < fac k := by
  induction k with
  | zero => decide
  | succ k ih => exact Nat.mul_pos ih (by omega)

theorem dvd_fac (k j : Nat) (hj : 0<j) (hjk : j≤k) : j ∣ fac k := by
  induction k with
  | zero => omega
  | succ k ih =>
    simp only [fac]
    by_cases e : j=k+1
    · subst j; exact Nat.dvd_mul_left _ _
    · exact Nat.dvd_mul_right_of_dvd (ih (by omega)) _

-- Affine coprimality via the difference divisibility condition.
theorem affine_coprime {M x y k : Nat} (h : y = x + k) (hk : k ∣ M) :
    Nat.Coprime (M*x+1) (M*y+1) := by
  rw [Nat.Coprime, Nat.gcd_eq_one_iff]
  intro c hc1 hc2
  have hdiff : c ∣ M*k := by
    subst y
    rw [Nat.mul_add, Nat.add_right_comm] at hc2
    exact (Nat.dvd_add_iff_right hc1).mpr hc2
  have hMM : c ∣ M*M := Nat.dvd_trans hdiff (Nat.mul_dvd_mul_left M hk)
  have hMX : c ∣ (M*x)*(M*x) := by
    have heq : (M*x)*(M*x) = (M*M)*(x*x) := by ac_rfl
    rw [heq]
    exact Nat.dvd_mul_right_of_dvd hMM (x*x)
  have h3 : c ∣ (M*x+1)*(M*x) := Nat.dvd_mul_right_of_dvd hc1 _
  have h4 : c ∣ M*x := by
    rw [Nat.add_mul, Nat.one_mul] at h3
    exact (Nat.dvd_add_iff_right hMX).mpr h3
  have h5 : c ∣ 1 := (Nat.dvd_add_iff_right h4).mpr hc1
  exact Nat.dvd_one.mp h5

-- The cyclic sums of 2^i are 3*2^i except for the last, 2^(n-1)+1.
def base {n : Nat} (i : Fin n) : Nat := 2^i.val

def edge {n : Nat} (i : Fin n) : Nat := base i + base (next i)

theorem base_inj {n : Nat} {i j : Fin n} (h : base i = base j) : i=j := by
  apply Fin.ext
  rcases Nat.lt_trichotomy i.val j.val with hlt | heq | hgt
  · have := Nat.pow_lt_pow_of_lt (by decide : 1<2) hlt
    simp only [base] at h
    omega
  · exact heq
  · have := Nat.pow_lt_pow_of_lt (by decide : 1<2) hgt
    simp only [base] at h
    omega

theorem edge_nonlast {n : Nat} (i : Fin n) (hi : i.val+1<n) : edge i=3*2^i.val := by
  unfold edge base next
  simp [Nat.mod_eq_of_lt hi, Nat.pow_succ]
  omega

theorem edge_last {n : Nat} (i : Fin n) (hi : i.val+1=n) : edge i=2^i.val+1 := by
  unfold edge base next
  simp [hi]

theorem pow_two_even (i : Nat) (hi : 0<i) : 2^i % 2 = 0 := by
  obtain ⟨j,rfl⟩ : ∃ j, i=j+1 := ⟨i-1, by omega⟩
  simp [Nat.pow_succ]

theorem edge_inj {n : Nat} (hn : 3≤n) {i j : Fin n} (h : edge i = edge j) : i=j := by
  have il := i.isLt; have jl := j.isLt
  by_cases hi : i.val+1<n <;> by_cases hj : j.val+1<n
  · rw [edge_nonlast i hi, edge_nonlast j hj] at h
    apply base_inj
    simp [base]
    omega
  · rw [edge_nonlast i hi, edge_last j (by omega)] at h
    have hje := pow_two_even j.val (by omega)
    by_cases hi0 : i.val=0
    · rw [hi0] at h
      have hpow : 2^2 ≤ 2^j.val := Nat.pow_le_pow_right (by decide : 0<2) (by omega)
      simp at h
      omega
    · have hie := pow_two_even i.val (by omega)
      omega
  · rw [edge_last i (by omega), edge_nonlast j hj] at h
    have hie := pow_two_even i.val (by omega)
    by_cases hj0 : j.val=0
    · rw [hj0] at h
      have hpow : 2^2 ≤ 2^i.val := Nat.pow_le_pow_right (by decide : 0<2) (by omega)
      simp at h
      omega
    · have hje := pow_two_even j.val (by omega)
      omega
  · apply Fin.ext; omega

-- A positive common representative of all finite CRT residues.
theorem prod_pos (m : Nat → Nat) (k : Nat) (hm : ∀ i, i<k → 0<m i) : 0<prod m k := by
  induction k with
  | zero => simp [prod]
  | succ k ih =>
    exact Nat.mul_pos (ih (fun i hi => hm i (by omega))) (hm k (by omega))

theorem crt_positive (m : Nat → Nat) (r : Nat → Int) (k : Nat)
    (hp : ∀ i, i<k → 0<m i)
    (hm : ∀ i j, i<j → j<k → Nat.Coprime (m i) (m j)) :
    ∃ d : Nat, 0<d ∧ ∀ i, i<k → (m i:Int) ∣ (d:Int)-r i := by
  obtain ⟨x,hx⟩ := crt m r k hm
  let P : Int := (prod m k : Nat)
  have hP : 0<P := Int.natCast_pos.mpr (prod_pos m k hp)
  have hxp : 0≤x%P := Int.emod_nonneg _ (by omega)
  let y := x%P+P
  have hy : 0<y := by dsimp [y]; omega
  refine ⟨y.toNat, by omega, ?_⟩
  intro i hi
  rw [Int.toNat_of_nonneg (by omega : 0≤y)]
  have hdiv : (m i:Int) ∣ P := by
    dsimp [P]
    exact_mod_cast prod_dvd m k i hi
  have hd : P ∣ y-x := by
    have H := Int.dvd_add (Int.dvd_emod_sub_self (x:=x) (m:=P)) (Int.dvd_refl P)
    dsimp [y]
    rw [show x%P+P-x=x%P-x+P by omega]
    exact H
  have HH := Int.dvd_add (Int.dvd_trans hdiv hd) (hx i hi)
  rw [show y-x+(x-r i)=y-r i by omega] at HH
  exact HH

-- A bounded set of distinct offsets gives pairwise coprime affine numbers.
theorem coprime_offsets {Q c t x y : Nat} (hx : x≤Q) (hy : y≤Q) (hne : x≠y) :
    Nat.Coprime (c*fac Q*(t+x)+1) (c*fac Q*(t+y)+1) := by
  rcases Nat.lt_trichotomy x y with hlt | heq | hgt
  · apply affine_coprime (k:=y-x) (by omega)
    exact Nat.dvd_mul_left_of_dvd (dvd_fac Q (y-x) (by omega) (by omega)) c
  · contradiction
  · apply Nat.Coprime.symm
    apply affine_coprime (k:=x-y) (by omega)
    exact Nat.dvd_mul_left_of_dvd (dvd_fac Q (x-y) (by omega) (by omega)) c

theorem base_bound {n : Nat} (i : Fin n) : base i ≤ 2^n :=
  Nat.pow_le_pow_right (by decide) (Nat.le_of_lt i.isLt)

theorem edge_bound {n : Nat} (i : Fin n) : edge i ≤ 2^(n+1) := by
  have h1 := base_bound i
  have h2 := base_bound (next i)
  unfold edge
  rw [Nat.pow_succ]
  omega

theorem next_ne {n : Nat} (hn : 2≤n) (i : Fin n) : next i ≠ i := by
  intro h
  have e := congrArg Fin.val h
  have il := i.isLt
  simp only [next] at e
  by_cases hi : i.val+1<n
  · rw [Nat.mod_eq_of_lt hi] at e; omega
  · have eq : i.val+1=n := by omega
    rw [eq, Nat.mod_self] at e; omega

theorem coprime_product_sum {a b : Nat} (h : Nat.Coprime a b) :
    Nat.Coprime (a*b) (a+b) := by
  have ha : Nat.Coprime a (a+b) := by simpa [Nat.Coprime] using h
  have hb : Nat.Coprime b (a+b) := by
    simpa [Nat.Coprime, Nat.gcd_comm b a] using h.symm
  exact Nat.Coprime.mul_left ha hb

theorem odd_coprime_two {a : Nat} (h : a%2=1) : Nat.Coprime a 2 := by
  rw [Nat.Coprime, Nat.gcd_comm, Nat.gcd_rec 2 a, h]
  decide

theorem int_coprime_dvd {m n : Nat} {z : Int} (h : Nat.Coprime m n)
    (hm : (m:Int)∣z) (hn : (n:Int)∣z) : ((m*n:Nat):Int)∣z :=
  Int.ofNat_dvd_left.mpr (h.mul_dvd_of_dvd_of_dvd (Int.ofNat_dvd_left.mp hm) (Int.ofNat_dvd_left.mp hn))

theorem scaled_heart_of_congruence {d a b c : Nat} (hc : c<a+b)
    (h : ((a+b:Nat):Int)∣(d:Int)*a*b-c) : heart (d*a) (d*b) = d*c := by
  have he := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd h)
  have hm : (d*a*b)%(a+b)=c := by
    have he' : ((d*a*b)%(a+b):Nat)=c%(a+b) := by exact_mod_cast he
    rw [Nat.mod_eq_of_lt hc] at he'
    exact he'
  unfold heart
  rw [←Nat.mul_add, show d*a*(d*b)=d*(d*a*b) by ac_rfl, Nat.mul_mod_mul_left, hm]

-- CRT is applied to the odd half-sums, with modulus two appended.
theorem cycle_scale {n : Nat} (a h : Fin n → Nat)
    (hpos : ∀ i, 0<h i)
    (hodd : ∀ i, h i % 2 = 1)
    (hcop : ∀ i j, i≠j → Nat.Coprime (h i) (h j))
    (hs : ∀ i, a i+a (next i)=2*h i)
    (haodd : ∀ i, a i % 2=1)
    (hacop : ∀ i, Nat.Coprime (a i) (a (next i)))
    (htri : ∀ i, a (next (next i)) < a i+a (next i)) :
    ∃ d : Nat, 0<d ∧ ∀ i, heart (d*a i) (d*a (next i))=d*a (next (next i)) := by
  have local_residue : ∀ i : Fin n, ∃ r : Int, (h i:Int)∣r*(a i:Int)*a (next i)-a (next (next i)) := by
    intro i
    have hc : Nat.Coprime (a i*a (next i)) (h i) := by
      apply Nat.Coprime.coprime_dvd_right (m:=a i+a (next i))
      · rw [hs i]; exact Nat.dvd_mul_left _ _
      · exact coprime_product_sum (hacop i)
    obtain ⟨r,hr⟩ := linear_congruence hc (a (next (next i)):Int)
    refine ⟨r, ?_⟩
    simpa [Int.mul_assoc] using hr
  let residue (i : Fin n) := Classical.choose (local_residue i)
  let m (i : Nat) := if hi : i<n then h ⟨i,hi⟩ else 2
  let r (i : Nat) := if hi : i<n then residue ⟨i,hi⟩ else 1
  have mpos : ∀ i, i<n+1 → 0<m i := by
    intro i hi
    by_cases hlt : i<n
    · simpa [m,hlt] using hpos ⟨i,hlt⟩
    · simp [m,hlt]
  have mcop : ∀ i j, i<j → j<n+1 → Nat.Coprime (m i) (m j) := by
    intro i j hij hj
    have hi : i<n := by omega
    by_cases hjn : j<n
    · simp only [m,hi,hjn,dite_eq_left]
      apply hcop
      intro eq
      have he := congrArg Fin.val eq
      change i=j at he
      omega
    · simp [m,hi,hjn]
      exact odd_coprime_two (hodd ⟨i,hi⟩)
  obtain ⟨d,hd,hdc⟩ := crt_positive m r (n+1) mpos mcop
  refine ⟨d,hd, ?_⟩
  have d2 : (2:Int)∣(d:Int)-1 := by
    have H := hdc n (by omega)
    simpa [m,r] using H
  have dodd : (d:Int)%2=1 := by
    have H := Int.emod_eq_emod_iff_emod_sub_eq_zero.mpr (Int.emod_eq_zero_of_dvd d2)
    simpa using H
  intro i
  have hi := i.isLt
  have H := hdc i.val (by omega)
  have hdi : (h i:Int)∣(d:Int)-residue i := by simpa [m,r,hi] using H
  have hr := Classical.choose_spec (local_residue i)
  have Hmul := Int.dvd_mul_of_dvd_left (Int.dvd_mul_of_dvd_left (c:=(a i:Int)) hdi) (c:=(a (next i):Int))
  have Hsum := Int.dvd_add Hmul hr
  have Hexpr : (h i:Int)∣(d:Int)*a i*a (next i)-a (next (next i)) := by
    dsimp [residue] at *
    rw [show ((d:Int)-Classical.choose (local_residue i))*a i*a (next i)+(Classical.choose (local_residue i)*a i*a (next i)-a (next (next i)))=(d:Int)*a i*a (next i)-a (next (next i)) by grind] at Hsum
    exact Hsum
  have aoddI : ∀ j : Fin n, (a j:Int)%2=1 := by
    intro j; exact_mod_cast haodd j
  have Htwo : (2:Int)∣(d:Int)*a i*a (next i)-a (next (next i)) := by
    apply Int.ofNat_dvd_left.mpr
    -- Work directly with the signed remainder.
    have HM : ((d:Int)*a i*a (next i)-a (next (next i)))%2=0 := by
      have p1 : ((d:Int)*a i)%2=1 := by rw [Int.mul_emod, dodd, aoddI i]; decide
      have p2 : ((d:Int)*a i*a (next i))%2=1 := by rw [Int.mul_emod, p1, aoddI (next i)]; decide
      rw [Int.sub_emod, p2, aoddI (next (next i))]
      decide
    exact Int.ofNat_dvd_left.mp (Int.dvd_of_emod_eq_zero HM)
  have HH := int_coprime_dvd (odd_coprime_two (hodd i)).symm Htwo Hexpr
  apply scaled_heart_of_congruence (htri i)
  rw [hs i]
  exact HH

/-- The nontrivial intended assertion of MO 513069 Q1, quantified over
    all periods n≥3 and all lower bounds B. The basis has pairwise
    distinct entries, pairwise coprime entries, and all cyclic equations. -/
theorem primitive_cycles_unbounded (n B : Nat) (hn : 3≤n) :
    ∃ (a : Fin n → Nat) (d : Nat), 0<d ∧
      (∀ i, B<a i) ∧
      (∀ i j, i≠j → a i≠a j ∧ Nat.Coprime (a i) (a j)) ∧
      (∀ i, heart (d*a i) (d*a (next i))=d*a (next (next i))) := by
  let Q := 2^(n+1)
  let F := fac Q
  let M := 4*F
  let t := B+Q+1
  let a (i : Fin n) := M*(t+base i)+1
  let h (i : Fin n) := 2*F*(2*t+edge i)+1
  have hF : 0<F := fac_pos Q
  have hM : 0<M := by dsimp [M]; omega
  have baseQ : ∀ i : Fin n, base i≤Q := by
    intro i
    exact Nat.le_trans (base_bound i) (Nat.pow_le_pow_right (by decide) (by omega))
  have paircop : ∀ i j : Fin n, i≠j → Nat.Coprime (a i) (a j) := by
    intro i j hij
    exact coprime_offsets (baseQ i) (baseQ j) (fun eq => hij (base_inj eq))
  have pairdistinct : ∀ i j : Fin n, i≠j → a i≠a j := by
    intro i j hij eq
    apply hij
    apply base_inj
    dsimp [a] at eq
    have he : M*(t+base i)=M*(t+base j) := by omega
    have he' := Nat.eq_of_mul_eq_mul_left hM he
    omega
  have hcop : ∀ i j : Fin n, i≠j → Nat.Coprime (h i) (h j) := by
    intro i j hij
    exact coprime_offsets (edge_bound i) (edge_bound j) (fun eq => hij (edge_inj hn eq))
  have hpos : ∀ i, 0<h i := by intro i; dsimp [h]; omega
  have hodd : ∀ i, h i%2=1 := by intro i; dsimp [h]; simp [Nat.add_mod, Nat.mul_mod]
  have hs : ∀ i, a i+a (next i)=2*h i := by
    intro i
    dsimp [a,h,M,edge]
    grind
  have haodd : ∀ i, a i%2=1 := by intro i; dsimp [a,M]; simp [Nat.add_mod, Nat.mul_mod]
  have htri : ∀ i, a (next (next i))<a i+a (next i) := by
    intro i
    have hb := baseQ (next (next i))
    have ht : Q<t := by dsimp [t]; omega
    have hh : t+base (next (next i)) < (t+base i)+(t+base (next i)) := by omega
    have H := Nat.mul_lt_mul_of_pos_left hh hM
    rw [Nat.mul_add M (t+base i) (t+base (next i))] at H
    change M*(t+base (next (next i)))+1 < M*(t+base i)+1+(M*(t+base (next i))+1)
    omega
  obtain ⟨d,hd,hcyc⟩ := cycle_scale a h hpos hodd hcop hs haodd (fun i => paircop i (next i) (fun he => next_ne (by omega) i he.symm)) htri
  refine ⟨a,d,hd,?_,?_,hcyc⟩
  · intro i
    have H := Nat.le_mul_of_pos_left (t+base i) hM
    change B < M*(t+base i)+1
    have ht : B<t := Nat.lt_succ_of_le (Nat.le_add_right B Q)
    omega
  · intro i j hij
    exact ⟨pairdistinct i j hij,paircop i j hij⟩

-- Convert a cyclic tuple into an actual infinite recurrence trajectory.
def cycIndex (n : Nat) (hn : 0<n) (k : Nat) : Fin n := ⟨k%n,Nat.mod_lt _ hn⟩

theorem cycIndex_succ (n : Nat) (hn : 0<n) (k : Nat) :
    cycIndex n hn (k+1)=next (cycIndex n hn k) := by
  apply Fin.ext
  change (k+1)%n=(k%n+1)%n
  exact (Nat.mod_add_mod k n 1).symm

theorem cycIndex_period (n : Nat) (hn : 0<n) (k : Nat) :
    cycIndex n hn (k+n)=cycIndex n hn k := by
  apply Fin.ext
  change (k+n)%n=k%n
  exact Nat.add_mod_right k n

/-- Source-faithful least-period trajectory theorem. The gcd of all trajectory
    terms is exactly d (expressed as an equality of common-divisor sets).
    Since all primitive coordinates exceed any prescribed B, this proves
    infinitely many bases, even after quotienting by rotations. -/
theorem actual_primitive_orbits (n B : Nat) (hn : 3≤n) :
    ∃ (a : Fin n → Nat) (d : Nat) (u : Nat → Nat), 0<d ∧
      (∀ i, B<a i) ∧
      (∀ k, u k = d*a (cycIndex n (by omega) k)) ∧
      (∀ k, u (k+2)=heart (u k) (u (k+1))) ∧
      (∀ k, u (k+n)=u k) ∧
      (∀ p, 0<p → p<n → u p≠u 0) ∧
      (∀ c : Nat, (∀ k, c∣u k) ↔ c∣d) := by
  obtain ⟨a,d,hd,hB,hpair,hcyc⟩ := primitive_cycles_unbounded n B hn
  let ix := cycIndex n (by omega)
  let u := fun k => d*a (ix k)
  refine ⟨a,d,u,hd,hB,fun _ => rfl,?_,?_,?_,?_⟩
  · intro k
    change d*a (ix (k+2))=heart (d*a (ix k)) (d*a (ix (k+1)))
    have h1 : ix (k+1)=next (ix k) := cycIndex_succ n (by omega) k
    have h2 : ix (k+2)=next (ix (k+1)) := cycIndex_succ n (by omega) (k+1)
    rw [h2,h1]
    exact (hcyc (ix k)).symm
  · intro k
    change d*a (ix (k+n))=d*a (ix k)
    have H : ix (k+n)=ix k := cycIndex_period n (by omega) k
    rw [H]
  · intro p hp hpn h
    have he : a (ix p)=a (ix 0) := Nat.eq_of_mul_eq_mul_left hd h
    have hne : ix p≠ix 0 := by
      intro eq
      have H := congrArg Fin.val eq
      change p%n=0%n at H
      rw [Nat.mod_eq_of_lt hpn, Nat.zero_mod] at H
      omega
    exact (hpair (ix p) (ix 0) hne).1 he
  · intro c
    constructor
    · intro hc
      have hne : ix 0≠ix 1 := by
        intro eq
        have H := congrArg Fin.val eq
        change 0%n=1%n at H
        rw [Nat.zero_mod,Nat.mod_eq_of_lt (by omega : 1<n)] at H
        omega
      have H := Nat.dvd_gcd (hc 0) (hc 1)
      change c∣Nat.gcd (d*a (ix 0)) (d*a (ix 1)) at H
      rw [Nat.gcd_mul_left,(hpair (ix 0) (ix 1) hne).2,Nat.mul_one] at H
      exact H
    · intro hc k
      exact Nat.dvd_mul_right_of_dvd hc _

-- Fixed points explain the literal period-one exception in the source.
theorem fixed_point_formula (x : Nat) : heart x x = x*(x%2) := by
  unfold heart
  rw [show x+x=x*2 by omega, Nat.mul_mod_mul_left]

theorem positive_fixed_iff_odd (x : Nat) (hx : 0<x) : heart x x=x ↔ x%2=1 := by
  rw [fixed_point_formula]
  constructor
  · intro h
    exact Nat.eq_of_mul_eq_mul_left hx (by simpa using h)
  · intro h; rw [h,Nat.mul_one]

theorem primitive_one_exception {a : Nat} (h : ∀ c : Nat, c∣a → c=1) : a=1 :=
  h a (Nat.dvd_refl a)

-- Exact local quadratic identity used in the near-Fibonacci obstruction.
def cassini (x y : Int) : Int := y*y-x*y-x*x

theorem cassini_update (x y d : Int) :
    cassini y (x+y-d) = -cassini x y-d*(2*x+y)+d*d := by
  unfold cassini
  grind

theorem deficit_congruence (x y : Nat) :
    ((x+y:Nat):Int) ∣ cassini x y - ((x+y:Nat):Int) + heart x y := by
  have h := Int.dvd_self_sub_emod (x:=(x:Int)*y) (m:=((x+y:Nat):Int))
  have he : ((x:Int)*y)%((x+y:Nat):Int) = (heart x y:Int) := by simp [heart]
  rw [he] at h
  obtain ⟨k,hk⟩ := h
  refine ⟨(y:Int)-(x:Int)-1-k,?_⟩
  unfold cassini
  push_cast at *
  grind

theorem deficit_coefficients (x y d e t v : Int)
    (h1 : cassini x y=t*(x+y)+d)
    (h2 : cassini y (x+y-d)=v*(x+2*y-d)+e) :
    (t+2*d+v)*x+(t+d+2*v)*y=d*(v+d-1)-e := by
  have H := cassini_update x y d
  grind

theorem vanishing_coefficients (d t v : Int)
    (h1 : t+2*d+v=0) (h2 : t+d+2*v=0) : v=d ∧ t= -3*d := by omega

theorem successive_vanishing_impossible (d e t v w : Int) (hd : 0<d) (he : 0<e)
    (h1 : t+2*d+v=0) (h2 : t+d+2*v=0)
    (h3 : v+2*e+w=0) (h4 : v+e+2*w=0) : False := by omega

#print axioms actual_primitive_orbits
#print axioms positive_fixed_iff_odd
#print axioms primitive_one_exception
#print axioms deficit_congruence
#print axioms deficit_coefficients
#print axioms successive_vanishing_impossible
#print axioms cycle_scale
#print axioms primitive_cycles_unbounded
#print axioms bezout
#print axioms linear_congruence
#print axioms crt
#print axioms dvd_fac
#print axioms affine_coprime
#print axioms edge_inj

end Heart120
