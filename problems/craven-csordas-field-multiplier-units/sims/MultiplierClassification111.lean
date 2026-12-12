import Std

/-! Core-Lean certificate for the exact multiplier-sequence classification
on an imperfect separably closed field of characteristic p.  The analytic
bridge: every nonlinear irreducible is X^(p^e)-b, e>0, b not a p-th power.
For distinct-index finite coefficient lists, splitting (including zero)
is thus equivalent to the absence of the explicit bad-remainder witness.
The kernel proof below needs only the field operations and an omitted
p-th power, not a polynomial or algebraic-closure library. -/
namespace Agent111.Multiplier
open Lean.Grind
universe u
variable {K : Type u} [Field K]

abbrev Poly (K : Type u) := List (Nat × K)

def missing (p : Nat) (b : K) : Prop := ∀ a : K, a^p ≠ b

def remEval (q r : Nat) (b : K) : Poly K → K
  | [] => 0
  | (i,a)::xs => (if i%q=r then a*b^(i/q) else 0) + remEval q r b xs

def scale (g : Nat → K) (f : Poly K) : Poly K :=
  f.map fun t => (t.1, g t.1 * t.2)

def nonzero (f : Poly K) : Prop := ∃ t ∈ f, t.2 ≠ 0

def distinct (f : Poly K) : Prop := (f.map Prod.fst).Nodup

def bad (p : Nat) (f : Poly K) : Prop :=
  nonzero f ∧ ∃ e : Nat, 0 < e ∧ ∃ b : K, missing p b ∧
    ∀ r : Nat, r < p^e → remEval (p^e) r b f = 0

def multiplier (p : Nat) (g : Nat → K) : Prop :=
  ∀ f : Poly K, distinct f → ¬ bad p f → ¬ bad p (scale g f)

def sparse (p : Nat) (g : Nat → K) : Prop :=
  ∀ i j : Nat, g i ≠ 0 → g j ≠ 0 → i % p = j % p → i=j

def full (g : Nat → K) : Prop := ∀ i, g i ≠ 0

def geometricPeriodic (p : Nat) (g : Nat → K) : Prop :=
  full g ∧ ∃ u : K, u ≠ 0 ∧ ∀ i : Nat, g (i+p) = u^p * g i

private theorem pow_mul (a : K) (m n : Nat) : a^(m*n) = (a^m)^n := by
  induction n with
  | zero => simp [Semiring.pow_zero]
  | succ n ih => rw [Nat.mul_succ, Semiring.pow_add, ih, Semiring.pow_succ]

private theorem mul_pow (a b : K) (n : Nat) : (a*b)^n = a^n*b^n := by
  induction n with
  | zero => simp [Semiring.pow_zero, Semiring.one_mul]
  | succ n ih => simp only [Semiring.pow_succ, ih]; grind

private theorem pow_ne_zero {a : K} (ha : a ≠ 0) (n : Nat) : a^n ≠ 0 :=
  fun h => ha (Field.of_pow_eq_zero _ _ h)

private theorem missing_ne_zero {p : Nat} (hp : 0 < p) {b : K}
    (hb : missing p b) : b ≠ 0 := by
  intro h; apply hb 0
  subst b
  cases p with
  | zero => omega
  | succ p => simp [Semiring.pow_succ, Semiring.mul_zero]

private theorem p_dvd_q {p e : Nat} (he : 0<e) : p ∣ p^e := by
  have h := Nat.pow_dvd_pow p (show 1 ≤ e by omega)
  simpa using h

private theorem same_mod_p {p e i j : Nat} (he : 0<e) (h : i%(p^e)=j%(p^e)) :
    i%p=j%p := by
  have hd : p ∣ p^e := p_dvd_q he
  have h' := congrArg (fun x : Nat => x%p) h
  simpa only [Nat.mod_mod_of_dvd _ hd] using h'

private theorem unequal_mod_window {i j q : Nat} (hij : i<j) (hwin : j<i+q) :
    i%q ≠ j%q := by
  intro hm
  have hi := Nat.div_add_mod i q
  have hj := Nat.div_add_mod j q
  have hd : i/q ≤ j/q := Nat.div_le_div_right (Nat.le_of_lt hij)
  by_cases he : i/q=j/q
  · rw [he,hm] at hi
    omega
  · have hh : i/q+1 ≤ j/q := by omega
    have hl := Nat.mul_le_mul_left q hh
    rw [Nat.mul_add, Nat.mul_one] at hl
    omega

private theorem pow_two_large {p e : Nat} (hp : 2≤p) (he : 2≤e) : p+1 < p^e := by
  have h : p^2 ≤ p^e := Nat.pow_le_pow_right (by omega) he
  have h' : 2*p ≤ p*p := by
    have := Nat.mul_le_mul_right p hp
    simpa [Nat.mul_comm] using this
  rw [Nat.pow_succ, Nat.pow_one] at h
  omega

private theorem adjacent_mod_ne {p i : Nat} (hp : 2≤p) : i%p ≠ (i+1)%p :=
  unequal_mod_window (by omega) (by omega)

private theorem rem_zero_of_terms (f : Poly K) (q r : Nat) (b : K)
    (h : ∀ t ∈ f, t.1%q=r → t.2=0) : remEval q r b f=0 := by
  induction f with
  | nil => rfl
  | cons t xs ih =>
    rcases t with ⟨i,a⟩
    have ht := h (i,a) (by simp)
    have hx := ih (fun t ht hr => h t (by simp [ht]) hr)
    simp only [remEval,hx]
    by_cases hm : i%q=r
    · have ha : a=0 := ht hm
      simp [hm,ha,Semiring.zero_mul,AddCommMonoid.zero_add]
    · simp [hm,AddCommMonoid.zero_add]

private theorem rem_isolated (f : Poly K) (q : Nat) (b : K) (i : Nat) (a : K)
    (hd : distinct f) (hi : (i,a) ∈ f)
    (h : ∀ t ∈ f, t.1 ≠ i → t.1%q=i%q → t.2=0) :
    remEval q (i%q) b f = a*b^(i/q) := by
  induction f with
  | nil => simp at hi
  | cons t xs ih =>
    rcases t with ⟨j,c⟩
    simp only [distinct,List.map_cons,List.nodup_cons] at hd
    rcases List.mem_cons.mp hi with he|hx
    · cases he
      have hz := rem_zero_of_terms xs q (i%q) b (fun t ht hm => by
        have hn : t.1 ≠ i := by
          intro he
          apply hd.1
          exact List.mem_map.mpr ⟨t,ht,he⟩
        exact h t (by simp [ht]) hn hm)
      simp [remEval,hz,AddCommMonoid.add_zero]
    · have hji : j≠i := by
        intro he
        apply hd.1
        exact List.mem_map.mpr ⟨(i,a),hx,he.symm⟩
      have hr := ih hd.2 hx (fun t ht hn hm => h t (by simp [ht]) hn hm)
      simp only [remEval,hr]
      by_cases hm : j%q=i%q
      · have hc : c=0 := h (j,c) (by simp) hji hm
        simp [hm,hc,Semiring.zero_mul,AddCommMonoid.zero_add]
      · simp [hm,AddCommMonoid.zero_add]

private theorem scale_distinct (g : Nat → K) (f : Poly K) (hd : distinct f) :
    distinct (scale g f) := by
  unfold distinct scale at *
  simpa [List.map_map,Function.comp_def] using hd

-- A single nonzero coefficient in a residue modulo p prevents every bad
-- inseparable remainder, since p divides p^e for every positive e.
theorem isolated_good (p : Nat) (hp : 2≤p) (f : Poly K) (hd : distinct f)
    (i : Nat) (a : K) (hi : (i,a) ∈ f) (ha : a≠0)
    (h : ∀ t ∈ f, t.1 ≠ i → t.1%p=i%p → t.2=0) : ¬bad p f := by
  rintro ⟨_,e,he,b,hb,hr⟩
  have hq : 0<p^e := Nat.pow_pos (by omega)
  have hz := hr (i%(p^e)) (Nat.mod_lt _ hq)
  have heq := rem_isolated f (p^e) b i a hd hi (fun t ht hn hm =>
    h t ht hn (same_mod_p he hm))
  rw [heq] at hz
  exact ((Field.of_mul_eq_zero hz).resolve_left ha |> pow_ne_zero (missing_ne_zero (by omega) hb) (i/(p^e)))

-- Sparse support is sufficient in every degree, with zero polynomial
-- explicitly admitted by the bad-witness predicate.
theorem sparse_sufficient (p : Nat) (hp : 2≤p) (g : Nat → K) (hs : sparse p g) :
    multiplier p g := by
  intro f hd _ hbad
  obtain ⟨t,ht,htnz⟩ := hbad.1
  obtain ⟨v,hv,heq⟩ := List.mem_map.mp ht
  subst t
  have hgnz : g v.1 ≠ 0 := by intro hz; apply htnz; simp [hz,Semiring.zero_mul]
  apply isolated_good p hp (scale g f) (scale_distinct g f hd) v.1
    (g v.1*v.2) ht htnz ?_ hbad
  intro w hw hne hm
  obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hw
  change g z.1*z.2=0
  by_cases hgz : g z.1=0
  · simp [hgz,Semiring.zero_mul]
  · exact False.elim (hne (hs z.1 v.1 hgz hgnz hm))


private theorem mul_div_cancel (a b : K) (ha : a≠0) : a*(b/a)=b := by
  rw [Field.div_eq_mul_inv]
  have := Field.mul_inv_cancel ha
  grind

private theorem div_ne_zero (a b : K) (ha : a≠0) (hb : b≠0) : a/b≠0 := by
  intro h
  have he := mul_div_cancel b a hb
  rw [h,Semiring.mul_zero] at he
  exact ha he.symm

private theorem neg_ne_zero {a : K} (ha : a≠0) : -a≠0 := by
  intro h; apply ha; grind

-- A repeated support residue forbids a zero in every different residue.
theorem repeated_forbids_other_zero (p : Nat) (hp : 2≤p) (g : Nat → K)
    (hm : multiplier p g) (b : K) (hb : missing p b)
    (i j l : Nat) (hij : i≠j) (hmod : i%p=j%p) (hl : l%p≠i%p)
    (hi : g i≠0) (hj : g j≠0) : g l≠0 := by
  intro hzero
  have hli : l≠i := fun h => hl (congrArg (fun x : Nat => x%p) h)
  have hlj : l≠j := fun h => hl ((congrArg (fun x : Nat => x%p) h).trans hmod.symm)
  have h1 : (1:K)≠0 := Ne.symm Field.zero_ne_one
  let f : Poly K := [(i,(-b^(j/p))/g i),(j,b^(i/p)/g j),(l,1)]
  have hdist : distinct f := by simp [f,distinct,hij,Ne.symm hli,Ne.symm hlj]
  have hgood : ¬bad p f := by
    apply isolated_good p hp f hdist l 1 (by simp [f]) h1
    intro t ht hn hr
    simp only [f,List.mem_cons,List.not_mem_nil,or_false] at ht
    rcases ht with ht|ht|ht
    · subst t; exact False.elim (hl hr.symm)
    · subst t; exact False.elim (hl (hr.symm.trans hmod.symm))
    · subst t; exact False.elim (hn rfl)
  have hs : scale g f = [(i,-b^(j/p)),(j,b^(i/p)),(l,0)] := by
    simp [f,scale,mul_div_cancel _ _ hi,mul_div_cancel _ _ hj,hzero,Semiring.zero_mul]
  apply hm f hdist hgood
  rw [hs]
  refine ⟨⟨(j,b^(i/p)),by simp,pow_ne_zero (missing_ne_zero (by omega) hb) _⟩,1,by omega,b,hb,?_⟩
  intro r _
  rw [Nat.pow_one]
  simp only [remEval,← hmod,Semiring.zero_mul]
  by_cases hr : i%p=r <;> by_cases hlr : l%p=r <;> simp [hr,hlr] <;> grind

theorem repeated_implies_full (p : Nat) (hp : 2≤p) (g : Nat → K)
    (hm : multiplier p g) (b : K) (hb : missing p b)
    (i j : Nat) (hij : i≠j) (hmod : i%p=j%p) (hi : g i≠0) (hj : g j≠0) : full g := by
  have hs := repeated_forbids_other_zero p hp g hm b hb i j (i+1) hij hmod
    (Ne.symm (adjacent_mod_ne hp)) hi hj
  have hsp := repeated_forbids_other_zero p hp g hm b hb i j (i+1+p) hij hmod
    (by rw [Nat.add_mod_right]; exact Ne.symm (adjacent_mod_ne hp)) hi hj
  intro l
  by_cases hl : l%p=i%p
  · apply repeated_forbids_other_zero p hp g hm b hb (i+1) (i+1+p) l (by omega)
      (Nat.add_mod_right (i+1) p).symm _ hs hsp
    rw [hl]; exact adjacent_mod_ne hp
  · exact repeated_forbids_other_zero p hp g hm b hb i j l hij hmod hl hi hj

private theorem remainder_pair_cancel (p : Nat) (hp : 0<p) (k : Nat) (b : K)
    (r : Nat) :
    (if k%p=r then (-b)*b^(k/p) else 0) +
      (if (k+p)%p=r then (1:K)*b^((k+p)/p) else 0) = 0 := by
  rw [Nat.add_mod_right,Nat.add_div_right k hp,Semiring.pow_add,Semiring.pow_one]
  by_cases hr : k%p=r <;> simp [hr] <;> grind

omit [Field K] in
private theorem four_distinct (p k : Nat) (hp : 2≤p) (a b c d : K) :
    distinct ([(k,a),(k+1,b),(k+p,c),(k+1+p,d)] : Poly K) := by
  simp [distinct]
  omega

private theorem bad_four (p k : Nat) (hp : 2≤p) (b : K) (hb : missing p b) :
    bad p ([(k,-b),(k+1,-b),(k+p,1),(k+1+p,1)] : Poly K) := by
  refine ⟨⟨(k+p,1),by simp,Ne.symm Field.zero_ne_one⟩,1,by omega,b,hb,?_⟩
  intro r _
  rw [Nat.pow_one]
  have h1 := remainder_pair_cancel p (by omega) k b r
  have h2 := remainder_pair_cancel p (by omega) (k+1) b r
  simp only [remEval]
  grind

-- On four terms, no p^e obstruction with e>=2 is possible if the
-- first coefficient is nonzero: its residue is isolated since p+1<p^e.
private theorem four_bad_order_one (p k : Nat) (hp : 2≤p) (a b c d : K) (ha : a≠0)
    (e : Nat) (he : 0<e) (x : K) (hx : missing p x)
    (hrem : ∀ r<p^e, remEval (p^e) r x [(k,a),(k+1,b),(k+p,c),(k+1+p,d)] = 0) : e=1 := by
  apply Classical.byContradiction
  intro he1
  have hlarge := pow_two_large hp (show 2≤e by omega)
  have hq : 0<p^e := Nat.pow_pos (by omega)
  have h01 : k%(p^e)≠(k+1)%(p^e) := unequal_mod_window (by omega) (by omega)
  have h02 : k%(p^e)≠(k+p)%(p^e) := unequal_mod_window (by omega) (by omega)
  have h03 : k%(p^e)≠(k+1+p)%(p^e) := unequal_mod_window (by omega) (by omega)
  have hz := hrem (k%(p^e)) (Nat.mod_lt _ hq)
  simp [remEval,Ne.symm h01,Ne.symm h02,Ne.symm h03,AddCommMonoid.add_zero] at hz
  exact pow_ne_zero (missing_ne_zero (by omega) hx) _ ((Field.of_mul_eq_zero hz).resolve_left ha)

-- A degree-p+1 test: preimage of X^k(X^p-b)(X+1).
theorem adjacent_cross (p : Nat) (hp : 2≤p) (g : Nat → K)
    (hg : full g) (hm : multiplier p g) (b : K) (hb : missing p b) (k : Nat) :
    g (k+p)*g (k+1) = g (k+1+p)*g k := by
  let f : Poly K := [(k,-b/g k),(k+1,-b/g (k+1)),(k+p,1/g (k+p)),(k+1+p,1/g (k+1+p))]
  have hd : distinct f := four_distinct p k hp _ _ _ _
  have hs : scale g f = [(k,-b),(k+1,-b),(k+p,1),(k+1+p,1)] := by
    simp [f,scale,mul_div_cancel _ _ (hg _)]
  have hbad : bad p f := by
    apply Classical.byContradiction
    intro hgood
    apply hm f hd hgood
    rw [hs]
    exact bad_four p k hp b hb
  obtain ⟨_,e,he,x,hx,hrem⟩ := hbad
  have hb0 := missing_ne_zero (by omega) hb
  have hfirst := div_ne_zero (-b) (g k) (neg_ne_zero hb0) (hg k)
  have he1 := four_bad_order_one p k hp _ _ _ _ hfirst e he x hx hrem
  subst e
  rw [Nat.pow_one] at hrem
  have hne := adjacent_mod_ne (i:=k) hp
  have h0 := hrem (k%p) (Nat.mod_lt _ (by omega))
  have h1 := hrem ((k+1)%p) (Nat.mod_lt _ (by omega))
  simp only [f,remEval,Nat.add_mod_right,ite_eq_right hne,ite_eq_right (Ne.symm hne),
    Nat.add_div_right _ (show 0<p by omega),Semiring.pow_succ,
    AddCommMonoid.add_zero,AddCommMonoid.zero_add] at h0 h1
  have hx0 := missing_ne_zero (by omega) hx
  have he0 : -b/g k + (1/g (k+p))*x = 0 := by
    have h : (-b/g k + (1/g (k+p))*x)*x^(k/p)=0 := by grind
    exact (Field.of_mul_eq_zero h).resolve_right (pow_ne_zero hx0 _)
  have he1 : -b/g (k+1) + (1/g (k+1+p))*x = 0 := by
    have h : (-b/g (k+1) + (1/g (k+1+p))*x)*x^((k+1)/p)=0 := by grind
    exact (Field.of_mul_eq_zero h).resolve_right (pow_ne_zero hx0 _)
  have hA := mul_div_cancel (g k) (-b) (hg k)
  have hB := mul_div_cancel (g (k+p)) 1 (hg (k+p))
  have hC := mul_div_cancel (g (k+1)) (-b) (hg (k+1))
  have hD := mul_div_cancel (g (k+1+p)) 1 (hg (k+1+p))
  have hh0 : x*g k = b*g (k+p) := by grind
  have hh1 : x*g (k+1) = b*g (k+1+p) := by grind
  have hcross : b*(g (k+p)*g (k+1) - g (k+1+p)*g k)=0 := by grind
  have hz := (Field.of_mul_eq_zero hcross).resolve_left hb0
  grind


private theorem one_pow (n : Nat) : (1:K)^n=1 := by
  induction n with
  | zero => exact Semiring.pow_zero 1
  | succ n ih => rw [Semiring.pow_succ,ih,Semiring.one_mul]

private theorem two_good (p : Nat) (hp : 2≤p) :
    ¬bad p ([(0,-1),(p,1)] : Poly K) := by
  rintro ⟨_,e,he,b,hb,hr⟩
  by_cases he1 : e=1
  · subst e
    rw [Nat.pow_one] at hr
    have hz := hr 0 (by omega)
    have hp0 : 0<p := by omega
    simp [remEval,Nat.div_self hp0,Semiring.pow_zero,Semiring.pow_one] at hz
    have hb1 : b=1 := by grind
    exact hb 1 ((one_pow p).trans hb1.symm)
  · have hlarge := pow_two_large hp (show 2≤e by omega)
    have hq : 0<p^e := Nat.pow_pos (by omega)
    have hz := hr 0 hq
    have hn : p≠0 := by omega
    simp [remEval,Nat.mod_eq_of_lt (show p<p^e by omega),hn,Semiring.pow_zero] at hz
    grind

private theorem bad_two_output (p : Nat) (hp : 2≤p) (g : Nat → K) (hg : full g)
    (hb : missing p (g 0 / g p)) :
    bad p (scale g [(0,-1),(p,1)]) := by
  have hs : scale g [(0,-1),(p,1)] = [(0,-g 0),(p,g p)] := by
    simp only [scale,List.map_cons,List.map_nil]
    congr <;> grind
  rw [hs]
  refine ⟨⟨(p,g p),by simp,hg p⟩,1,by omega,g 0/g p,hb,?_⟩
  intro r _
  rw [Nat.pow_one]
  have hdiv := mul_div_cancel (g p) (g 0) (hg p)
  have hp0 : 0<p := by omega
  by_cases hr : r=0
  · subst r
    simp [remEval,Nat.div_self hp0,Semiring.pow_zero,Semiring.pow_one]
    grind
  · simp [remEval,Ne.symm hr,AddCommMonoid.zero_add]

theorem full_necessary (p : Nat) (hp : 2≤p) (g : Nat → K) (hg : full g)
    (hm : multiplier p g) (b : K) (hb : missing p b) : geometricPeriodic p g := by
  have hdist : distinct ([(0,-1),(p,1)] : Poly K) := by simp [distinct]; omega
  have hex : ∃ v : K, v^p=g 0/g p := by
    apply Classical.byContradiction
    intro hno
    have hmiss : missing p (g 0/g p) := fun v h => hno ⟨v,h⟩
    exact hm _ hdist (two_good p hp) (bad_two_output p hp g hg hmiss)
  obtain ⟨v,hv⟩ := hex
  have hv0 : v≠0 := by
    intro h
    subst v
    have hp0 : 0<p := by omega
    have hz : (0:K)^p=0 := by
      cases p with
      | zero => omega
      | succ p => simp [Semiring.pow_succ,Semiring.mul_zero]
    rw [hz] at hv
    exact div_ne_zero (g 0) (g p) (hg 0) (hg p) hv.symm
  let u := v⁻¹
  have hu : u≠0 := by
    have h := Field.mul_inv_cancel hv0
    change v*u=1 at h
    intro hz; rw [hz,Semiring.mul_zero] at h
    exact Field.zero_ne_one h
  have hprod : v^p*u^p=1 := by
    rw [←mul_pow]
    change (v*v⁻¹)^p=1
    rw [Field.mul_inv_cancel hv0,one_pow]
  have hbase : g p=u^p*g 0 := by
    rw [hv] at hprod
    have hh := mul_div_cancel (g p) (g 0) (hg p)
    grind
  refine ⟨hg,u,hu,?_⟩
  intro k
  induction k with
  | zero => simpa using hbase
  | succ k ih =>
    have h := adjacent_cross p hp g hg hm b hb k
    have hi : g (k+p)=u^p*g k := ih
    have hzero : (g (k+1+p)-u^p*g (k+1))*g k=0 := by grind
    have hz := (Field.of_mul_eq_zero hzero).resolve_right (hg k)
    change g (k+1+p)=u^p*g (k+1)
    grind

private theorem step_iterate (p : Nat) (g : Nat → K) (u : K)
    (hs : ∀ i, g (i+p)=u^p*g i) (r m : Nat) :
    g (r+p*m)=u^(p*m)*g r := by
  induction m with
  | zero => simp [Semiring.pow_zero,Semiring.one_mul]
  | succ m ih =>
    rw [Nat.mul_succ,←Nat.add_assoc,hs,ih,Semiring.pow_add]
    grind

private theorem rem_scaled (p : Nat) (g : Nat → K) (u : K)
    (hs : ∀ i, g (i+p)=u^p*g i) (q : Nat) (hq : p∣q) (r : Nat) (b : K)
    (f : Poly K) :
    remEval q r b (scale g f) = g r * remEval q r (b*u^q) f := by
  induction f with
  | nil => simp [scale,remEval,Semiring.mul_zero]
  | cons t xs ih =>
    obtain ⟨i,a⟩ := t
    simp only [scale,List.map_cons,remEval]
    change (if i%q=r then g i*a*b^(i/q) else 0)+remEval q r b (scale g xs) =
      g r*((if i%q=r then a*(b*u^q)^(i/q) else 0)+remEval q r (b*u^q) xs)
    rw [ih]
    by_cases hm : i%q=r
    · have hdecomp : i=r+q*(i/q) := by
        have h := Nat.mod_add_div i q
        rw [hm] at h
        exact h.symm
      obtain ⟨v,hv⟩ := hq
      have hqv : q*(i/q)=p*(v*(i/q)) := by rw [hv,Nat.mul_assoc]
      have hg : g i = (u^q)^(i/q)*g r := by
        calc
          g i = g (r+p*(v*(i/q))) := by rw [←hqv,←hdecomp]
          _ = u^(p*(v*(i/q)))*g r := step_iterate p g u hs r (v*(i/q))
          _ = (u^q)^(i/q)*g r := by rw [←hqv,pow_mul]
      simp only [ite_eq_left hm,hg,mul_pow]
      grind
    · simp [hm,AddCommMonoid.zero_add]

private theorem missing_times_power (p : Nat) (e : Nat) (he : 0<e) (b u : K)
    (hb : missing p b) (hu : u≠0) : missing p (b*u^(p^e)) := by
  intro a ha
  have hindex : e=(e-1)+1 := by omega
  let v := u^(p^(e-1))
  have hv : v≠0 := pow_ne_zero hu _
  have hpow : u^(p^e)=v^p := by
    change u^(p^e)=(u^(p^(e-1)))^p
    rw [←pow_mul]
    have heq : p^e=p^(e-1)*p := by
      calc
        p^e = p^((e-1)+1) := congrArg (fun z : Nat => p^z) hindex
        _ = _ := Nat.pow_succ ..
    rw [heq]
  rw [hpow] at ha
  have hdiv := mul_div_cancel v a hv
  have heq : v^p*(a/v)^p=b*v^p := by
    rw [←mul_pow,hdiv,ha]
  have hz : v^p*((a/v)^p-b)=0 := by grind
  have hh := (Field.of_mul_eq_zero hz).resolve_left (pow_ne_zero hv _)
  exact hb (a/v) (by grind)

theorem geometric_periodic_sufficient (p : Nat) (g : Nat → K)
    (hs : geometricPeriodic p g) : multiplier p g := by
  obtain ⟨hg,u,hu,hstep⟩ := hs
  intro f _ hgood hbad
  obtain ⟨hnz,e,he,b,hb,hrem⟩ := hbad
  apply hgood
  refine ⟨?_,e,he,b*u^(p^e),missing_times_power p e he b u hb hu,?_⟩
  · obtain ⟨t,ht,htnz⟩ := hnz
    obtain ⟨v,hv,rfl⟩ := List.mem_map.mp ht
    refine ⟨v,hv,?_⟩
    intro hz
    apply htnz
    change g v.1*v.2=0
    rw [hz,Semiring.mul_zero]
  · intro r hr
    have h := hrem r hr
    rw [rem_scaled p g u hstep (p^e) (p_dvd_q he) r b f] at h
    exact (Field.of_mul_eq_zero h).resolve_left (hg r)

/-- Exact, all-degree classification for the bad-remainder model of
an imperfect separably closed field. No finite degree or support cutoff.
The model is equivalent to literal polynomial splitting by the analytic
irreducible-binomial lemma (every nonlinear irreducible is X^(p^e)-b). -/
theorem classify (p : Nat) (hp : 2≤p) (g : Nat → K) (b : K) (hb : missing p b) :
    multiplier p g ↔ sparse p g ∨ geometricPeriodic p g := by
  constructor
  · intro hm
    by_cases hg : full g
    · exact Or.inr (full_necessary p hp g hg hm b hb)
    · apply Or.inl
      intro i j hi hj hmod
      by_cases he : i=j
      · exact he
      · exact False.elim (hg (repeated_implies_full p hp g hm b hb i j he hmod hi hj))
  · rintro (hs|hg)
    · exact sparse_sufficient p hp g hs
    · exact geometric_periodic_sufficient p g hg

-- The nonzero class has a literal formula indexed by the residue.
theorem geometric_formula (p : Nat) (g : Nat → K) (u : K)
    (hs : ∀ i, g (i+p)=u^p*g i) (i : Nat) :
    g i=u^(p*(i/p))*g (i%p) := by
  have he : i=i%p+p*(i/p) := (Nat.mod_add_div i p).symm
  calc
    g i = g (i%p+p*(i/p)) := congrArg g he
    _ = _ := step_iterate p g u hs (i%p) (i/p)

-- The normalized group has one parameter u^p and p-2 free initial
-- coefficients; in characteristic 2 the free initial list is empty,
-- but u^p still gives nontrivial units. Here is a literal witness.
def blockWitness (p : Nat) (u : K) (i : Nat) : K := u^(p*(i/p))

theorem block_witness_geometric (p : Nat) (hp : 2≤p) (u : K) (hu : u≠0) :
    geometricPeriodic p (blockWitness p u) := by
  refine ⟨fun i => pow_ne_zero hu _,u,hu,?_⟩
  intro i
  unfold blockWitness
  rw [Nat.add_div_right i (show 0<p by omega),Nat.mul_add,Nat.mul_one,Semiring.pow_add]
  grind

theorem block_witness_normalized (p : Nat) (hp : 2≤p) (u : K) (hu : u^p≠1) :
    blockWitness p u 0=1 ∧ blockWitness p u 1=1 ∧ blockWitness p u p≠1 := by
  have hp0 : 0<p := by omega
  simp [blockWitness,Nat.div_eq_of_lt (show 1<p by omega),Nat.div_self hp0,
    Semiring.pow_zero,hu]

theorem block_inverse (p : Nat) (u : K) (hu : u≠0) (i : Nat) :
    blockWitness p u i*blockWitness p u⁻¹ i=1 := by
  unfold blockWitness
  rw [←mul_pow,Field.mul_inv_cancel hu,one_pow]

#print axioms isolated_good
#print axioms sparse_sufficient
#print axioms repeated_forbids_other_zero
#print axioms repeated_implies_full
#print axioms adjacent_cross
#print axioms full_necessary
#print axioms geometric_periodic_sufficient
#print axioms classify
#print axioms geometric_formula
#print axioms block_witness_geometric
#print axioms block_witness_normalized
#print axioms block_inverse
end Agent111.Multiplier
