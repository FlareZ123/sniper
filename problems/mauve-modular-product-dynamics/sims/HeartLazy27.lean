import Std

namespace HeartLazy27

-- The literal recurrence, including the convention at (0,0).
def heart (x y : Nat) : Nat := x * y % (x + y)

def IsOrbit (u : Nat → Nat) : Prop := ∀ n, u (n+2) = heart (u n) (u (n+1))
def EventuallyPeriodic (u : Nat → Nat) : Prop := ∃ i p : Nat, 0 < p ∧ ∀ n, i ≤ n → u (n+p) = u n

structure State where
  a : Nat
  b : Nat
  d : Nat
  deriving DecidableEq, Repr

def normalize (x y : Nat) : State := ⟨x / x.gcd y, y / x.gcd y, x.gcd y⟩
def rem (s : State) : Nat := (s.d * s.a * s.b) % (s.a + s.b)
def gain (s : State) : Nat := s.b.gcd (rem s)
def step (s : State) : State := ⟨s.b / gain s, rem s / gain s, s.d * gain s⟩
def project (L : Nat) (s : State) : State := ⟨s.a, s.b, s.d % L⟩

theorem heart_scale (d a b : Nat) : heart (d*a) (d*b) = d*((d*a*b)%(a+b)) := by
  unfold heart
  rw [← Nat.mul_add, ← Nat.mul_assoc]
  rw [show d*a*d*b = d*(d*a*b) by ac_rfl]
  exact Nat.mul_mod_mul_left d (d*a*b) (a+b)

theorem normalize_scaled (d a b : Nat) (hd : 0 < d) (hc : a.gcd b = 1) :
    normalize (d*a) (d*b) = ⟨a,b,d⟩ := by
  unfold normalize
  rw [Nat.gcd_mul_left, hc, Nat.mul_one, Nat.mul_div_cancel_left _ hd, Nat.mul_div_cancel_left _ hd]

theorem step_literal (x y : Nat) (hx : 0 < x) (hy : 0 < y) :
    step (normalize x y) = normalize y (heart x y) := by
  let d := x.gcd y
  let a := x/d
  let b := y/d
  have hd : 0 < d := Nat.gcd_pos_of_pos_left y hx
  have hxa : d*a = x := by exact Nat.mul_comm d a |>.trans (Nat.div_mul_cancel (Nat.gcd_dvd_left x y))
  have hyb : d*b = y := by exact Nat.mul_comm d b |>.trans (Nat.div_mul_cancel (Nat.gcd_dvd_right x y))
  have hc : a.gcd b = 1 := Nat.gcd_div_gcd_div_gcd_of_pos_left hx
  have hb : 0 < b := Nat.div_pos (Nat.le_of_dvd hy (Nat.gcd_dvd_right x y)) hd
  let s : State := ⟨a,b,d⟩
  have hn : normalize x y = s := by rfl
  let r := rem s
  let g := gain s
  have hg : 0 < g := Nat.gcd_pos_of_pos_left r hb
  have hbg : g*(b/g)=b := (Nat.mul_comm _ _).trans (Nat.div_mul_cancel (Nat.gcd_dvd_left b r))
  have hrg : g*(r/g)=r := (Nat.mul_comm _ _).trans (Nat.div_mul_cancel (Nat.gcd_dvd_right b r))
  have hcop : (b/g).gcd (r/g) = 1 := Nat.gcd_div_gcd_div_gcd_of_pos_left hb
  have he : heart x y = d*r := by rw [← hxa, ← hyb, heart_scale]; rfl
  rw [hn, he, ← hyb]
  -- Replace both output entries by their newly scaled primitive factors.
  have e1 : d*b = (d*g)*(b/g) := by rw [Nat.mul_assoc, hbg]
  have e2 : d*r = (d*g)*(r/g) := by rw [Nat.mul_assoc, hrg]
  rw [e1,e2,normalize_scaled _ _ _ (Nat.mul_pos hd hg) hcop]
  rfl

theorem mod_mul_congr {x y k g : Nat} (h : x%k=y%k) : (x*g)%k=(y*g)%k := by
  rw [Nat.mul_mod x g k, Nat.mul_mod y g k, h]

theorem mod_eq_lcm {x y K s : Nat} (hk : x%K=y%K) (hs : x%s=y%s) :
    x%(K.lcm s) = y%(K.lcm s) := by
  have diff {z : Nat} (h : x%z=y%z) : z ∣ x-y ∧ z ∣ y-x := by
    obtain ⟨v,w,he⟩ := Nat.mod_eq_mod_iff.mp h
    constructor
    · have he' : x-y=w*z-v*z := by omega
      rw [he']; exact Nat.dvd_sub (Nat.dvd_mul_left z w) (Nat.dvd_mul_left z v)
    · have he' : y-x=v*z-w*z := by omega
      rw [he']; exact Nat.dvd_sub (Nat.dvd_mul_left z v) (Nat.dvd_mul_left z w)
  have hk' := diff hk
  have hs' := diff hs
  have h1 := Nat.lcm_dvd hk'.1 hs'.1
  have h2 := Nat.lcm_dvd hk'.2 hs'.2
  by_cases h : y ≤ x
  · have e : x=y+(x-y) := by omega
    calc
      x % (K.lcm s) = (y+(x-y)) % (K.lcm s) := congrArg (· % (K.lcm s)) e
      _ = y % (K.lcm s) := by rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd h1, Nat.add_zero, Nat.mod_mod]
  · have e : y=x+(y-x) := by omega
    symm
    calc
      y % (K.lcm s) = (x+(y-x)) % (K.lcm s) := congrArg (· % (K.lcm s)) e
      _ = x % (K.lcm s) := by rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd h2, Nat.add_zero, Nat.mod_mod]

-- A CRT representative matching both congruences covers the true current scale.
-- The multiplication image modulus is K' gcd(g,L/K'), not just K'.
def refineMod (L K s g : Nat) : Nat :=
  let C := K.lcm s
  C * g.gcd (L/C)

theorem refinement_dvd (L K s g : Nat) (hK : K ∣ L) (hs : s ∣ L) :
    K ∣ refineMod L K s g ∧ s ∣ refineMod L K s g ∧ refineMod L K s g ∣ L := by
  let C := K.lcm s
  let j := g.gcd (L/C)
  have hC : C ∣ L := Nat.lcm_dvd hK hs
  change K ∣ C*j ∧ s ∣ C*j ∧ C*j ∣ L
  refine ⟨Nat.dvd_trans (Nat.dvd_lcm_left K s) (Nat.dvd_mul_right C j),
    Nat.dvd_trans (Nat.dvd_lcm_right K s) (Nat.dvd_mul_right C j), ?_⟩
  have h := Nat.mul_dvd_mul_left C (Nat.gcd_dvd_right g (L/C))
  rw [Nat.mul_comm C (L/C), Nat.div_mul_cancel hC] at h
  exact h

theorem refinement_cover (L K s g d R : Nat) (hK : d%K=R%K) (hs : d%s=R%s) :
    (d*g)%(refineMod L K s g)=(R*g)%(refineMod L K s g) := by
  let C := K.lcm s
  let j := g.gcd (L/C)
  have h := mod_eq_lcm hK hs
  have hmul : (d*g)%(C*g)=(R*g)%(C*g) := by rw [Nat.mul_mod_mul_right, Nat.mul_mod_mul_right, h]
  have hd : C*j ∣ C*g := Nat.mul_dvd_mul_left C (Nat.gcd_dvd_left g (L/C))
  have he := congrArg (·%(C*j)) hmul
  simpa only [Nat.mod_mod_of_dvd _ hd, refineMod] using he

theorem fixed_refinement_sum_dvd (L K s g : Nat) (hK : K ∣ L) (hs : s ∣ L)
    (hfix : refineMod L K s g = K) : s ∣ K := by
  have h := (refinement_dvd L K s g hK hs).2.1
  rwa [hfix] at h

theorem projected_rem (L : Nat) (s : State) (h : s.a+s.b ∣ L) :
    rem (project L s) = rem s := by
  unfold rem project
  have hh : (s.d%L)%(s.a+s.b) = s.d%(s.a+s.b) := Nat.mod_mod_of_dvd s.d h
  exact mod_mul_congr (mod_mul_congr hh)

theorem projected_gain (L : Nat) (s : State) (h : s.a+s.b ∣ L) :
    gain (project L s) = gain s := by
  change s.b.gcd (rem (project L s)) = s.b.gcd (rem s)
  rw [projected_rem L s h]

theorem projected_step (L : Nat) (s : State) (h : s.a+s.b ∣ L) :
    project L (step (project L s)) = project L (step s) := by
  have hr := projected_rem L s h
  have hg := projected_gain L s h
  change State.mk (s.b / gain (project L s)) (rem (project L s) / gain (project L s)) ((s.d % L * gain (project L s)) % L) = State.mk (s.b / gain s) (rem s / gain s) ((s.d * gain s) % L)
  rw [hg, hr]
  congr 1
  exact mod_mul_congr (Nat.mod_mod s.d L)

-- The finite quotient graph uses positive primitive coordinates and the actual
-- scale residue, not the residue of the unnormalised original values.
def valid (M L : Nat) (s : State) : Prop := 0 < s.a ∧ s.a ≤ M ∧ 0 < s.b ∧ s.b ≤ M ∧ 0 < s.d ∧ s.a.gcd s.b=1 ∧ s.a+s.b ∣ L

def NoGainLoop (L : Nat) (q : Nat → State) : Prop :=
  ∀ i j, i<j → project L (q i)=project L (q j) → ∀ k, i≤k → k<j → gain (q k)=1

private theorem nodup_map_inj {α β : Type} (f : α → β) (hf : ∀ a b, f a = f b → a=b) (xs : List α) (h : xs.Nodup) :
    (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.nodup_cons, List.map_cons] at h ⊢
    refine ⟨?_,ih h.2⟩
    intro hm
    obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
    exact h.1 (hf b a he ▸ hb)

theorem finite_repeat {α : Type} (xs : List α) (f : Nat → α) (h : ∀ n, f n ∈ xs) :
    ∃ i j, i<j ∧ f i=f j := by
  classical
  apply Classical.byContradiction
  intro hn
  have hf : ∀ a b, f a=f b → a=b := by
    intro a b hab
    apply Classical.byContradiction
    intro hne
    rcases Nat.lt_or_gt_of_ne hne with hlt | hgt
    · exact hn ⟨a,b,hlt,hab⟩
    · exact hn ⟨b,a,hgt,hab.symm⟩
  let ys := (List.range (xs.length+1)).map f
  have hnd : ys.Nodup := nodup_map_inj f hf _ List.nodup_range
  have hsub : ys ⊆ xs := by
    intro x hx
    obtain ⟨n,_,he⟩ := List.mem_map.mp hx
    exact he ▸ h n
  have hlen := hnd.length_le_of_subset hsub
  simp [ys] at hlen
  omega

def domain (M L : Nat) : List State :=
  (List.range (M+1)).flatMap fun a => (List.range (M+1)).flatMap fun b =>
    (List.range L).map fun d => ⟨a,b,d⟩

theorem project_mem (M L : Nat) (s : State) (hL : 0 < L) (ha : s.a ≤ M) (hb : s.b ≤ M) :
    project L s ∈ domain M L := by
  unfold domain project
  exact List.mem_flatMap.mpr ⟨s.a, List.mem_range.mpr (by omega),
    List.mem_flatMap.mpr ⟨s.b, List.mem_range.mpr (by omega),
      List.mem_map.mpr ⟨s.d%L, List.mem_range.mpr (Nat.mod_lt _ hL),rfl⟩⟩⟩

theorem gains_one_repeat {q : Nat → State} (hstep : ∀ n, q (n+1)=step (q n))
    {i j : Nat} (hij : i≤j) (hg : ∀ k, i≤k → k<j → gain (q k)=1) :
    (q i).d=(q j).d := by
  obtain ⟨l,hl⟩ := Nat.exists_eq_add_of_le hij
  subst j
  induction l with
  | zero => rfl
  | succ l ih =>
    have he := hg (i+l) (by omega) (by omega)
    have hd : (q (i+l+1)).d=(q (i+l)).d := by rw [hstep, step, he, Nat.mul_one]
    rw [Nat.add_succ, hd]
    exact ih (by omega) (fun k hk hk' => hg k hk (by omega))

theorem state_ext {x y : State} (ha : x.a=y.a) (hb : x.b=y.b) (hd : x.d=y.d) : x=y := by
  cases x; cases y; simp_all

theorem bounded_no_gain_loop_periodic (q : Nat → State) (M L : Nat)
    (hL : 0 < L) (hvalid : ∀ n, valid M L (q n))
    (hstep : ∀ n, q (n+1)=step (q n)) (hnogain : NoGainLoop L q) :
    ∃ i p : Nat, 0<p ∧ ∀ n, i≤n → q (n+p)=q n := by
  obtain ⟨i,j,hij,he⟩ := finite_repeat (domain M L) (fun n => project L (q n))
    (fun n => project_mem M L (q n) hL (hvalid n).2.1 (hvalid n).2.2.2.1)
  have hd := gains_one_repeat hstep (Nat.le_of_lt hij) (hnogain i j hij he)
  have ha := congrArg State.a he
  have hb := congrArg State.b he
  have hq : q j=q i := by
    apply state_ext
    · exact ha.symm
    · exact hb.symm
    · exact hd.symm
  refine ⟨i,j-i,by omega,?_⟩
  have hperiod : ∀ k, q (i+k+(j-i))=q (i+k) := by
    intro k
    induction k with
    | zero => simpa [show i+(j-i)=j by omega] using hq
    | succ k ih =>
      rw [show i+(k+1)+(j-i)=i+k+(j-i)+1 by omega, show i+(k+1)=i+k+1 by omega, hstep, hstep, ih]
  intro n hn
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hn
  rw [hk]
  exact hperiod k

-- Thus a graph certificate with no positive-gain loop implies the literal
-- eventual periodicity assertion for positive orbits with the given bounds.
theorem literal_bounded_no_gain_loop (u : Nat → Nat) (M L : Nat)
    (horbit : IsOrbit u) (hpos : ∀ n, 0<u n) (hL : 0<L)
    (hvalid : ∀ n, valid M L (normalize (u n) (u (n+1))))
    (hcert : NoGainLoop L (fun n => normalize (u n) (u (n+1)))) : EventuallyPeriodic u := by
  let q := fun n => normalize (u n) (u (n+1))
  have hstep : ∀ n, q (n+1)=step (q n) := by
    intro n
    change normalize (u (n+1)) (u (n+1+1))=step (normalize (u n) (u (n+1)))
    rw [show n+1+1=n+2 by omega, horbit n, step_literal _ _ (hpos n) (hpos (n+1))]
  obtain ⟨i,p,hp,h⟩ := bounded_no_gain_loop_periodic q M L hL hvalid hstep hcert
  refine ⟨i,p,hp,?_⟩
  have hu : ∀ n, (q n).d*(q n).a=u n := by
    intro n
    exact (Nat.mul_comm _ _).trans (Nat.div_mul_cancel (Nat.gcd_dvd_left (u n) (u (n+1))))
  intro n hn
  rw [← hu (n+p), h n hn, hu n]

-- A projected repeat forces the same primitive pair and gain forever.
theorem projected_repeat {q : Nat → State} {M L i j : Nat}
    (hv : ∀ n, valid M L (q n)) (ht : ∀ n, q (n+1)=step (q n))
    (h : project L (q j)=project L (q i)) :
    ∀ k, project L (q (j+k))=project L (q (i+k)) := by
  intro k
  induction k with
  | zero => simpa using h
  | succ k ih =>
    rw [Nat.add_succ, Nat.add_succ, ht, ht,
      ← projected_step L (q (j+k)) (hv (j+k)).2.2.2.2.2.2,
      ← projected_step L (q (i+k)) (hv (i+k)).2.2.2.2.2.2, ih]

def gainProduct (q : Nat → State) (i : Nat) : Nat → Nat
  | 0 => 1
  | k+1 => gainProduct q i k * gain (q (i+k))

theorem gain_product_positive (q : Nat → State) (M L i k : Nat)
    (hv : ∀ n, valid M L (q n)) : 0<gainProduct q i k := by
  induction k with
  | zero => change 0<1; decide
  | succ k ih =>
    apply Nat.mul_pos ih
    exact Nat.gcd_pos_of_pos_left _ (hv (i+k)).2.2.1

theorem scale_after (q : Nat → State) (ht : ∀ n, q (n+1)=step (q n)) (i k : Nat) :
    (q (i+k)).d = (q i).d * gainProduct q i k := by
  induction k with
  | zero => simp [gainProduct]
  | succ k ih =>
    rw [Nat.add_succ, ht]
    change (q (i+k)).d * gain (q (i+k)) = (q i).d * (gainProduct q i k * gain (q (i+k)))
    rw [ih, Nat.mul_assoc]

def rescale (c : Nat) (s : State) : State := ⟨s.a,s.b,s.d*c⟩

-- Stronger than the no-gain criterion: a bounded primitive orbit has an
-- eventual integer multiplicative template. The multiplier 1 is periodicity.
theorem bounded_template (q : Nat → State) (M L : Nat) (hL : 0<L)
    (hv : ∀ n, valid M L (q n)) (ht : ∀ n, q (n+1)=step (q n)) :
    ∃ i p c : Nat, 0<p ∧ 0<c ∧ ∀ n, i≤n → q (n+p)=rescale c (q n) := by
  obtain ⟨i,j,hij,he⟩ := finite_repeat (domain M L) (fun n => project L (q n))
    (fun n => project_mem M L (q n) hL (hv n).2.1 (hv n).2.2.2.1)
  let p := j-i
  let c := gainProduct q i p
  have hj : i+p=j := by omega
  have hp : 0<p := by omega
  have hc : 0<c := gain_product_positive q M L i p hv
  have hproj := projected_repeat hv ht he.symm
  have hgain : ∀ k, gain (q (j+k))=gain (q (i+k)) := by
    intro k
    rw [← projected_gain L (q (j+k)) (hv (j+k)).2.2.2.2.2.2,
      ← projected_gain L (q (i+k)) (hv (i+k)).2.2.2.2.2.2, hproj k]
  have hd : ∀ k, (q (j+k)).d=(q (i+k)).d*c := by
    intro k
    induction k with
    | zero => simpa only [Nat.add_zero, ← hj] using scale_after q ht i p
    | succ k ih =>
      rw [Nat.add_succ, Nat.add_succ, ht, ht]
      change (q (j+k)).d * gain (q (j+k)) = (q (i+k)).d * gain (q (i+k)) * c
      rw [ih, hgain k]
      ac_rfl
  refine ⟨i,p,c,hp,hc,?_⟩
  intro n hn
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hn
  rw [hk, show i+k+p=j+k by omega]
  apply state_ext
  · have hh := congrArg State.a (hproj k)
    exact hh
  · have hh := congrArg State.b (hproj k)
    exact hh
  · exact hd k

theorem normalize_valid (x y M L : Nat) (hx : 0<x) (hy : 0<y)
    (ha : (normalize x y).a≤M) (hb : (normalize x y).b≤M)
    (hL : ∀ s, 0<s → s≤2*M → s∣L) : valid M L (normalize x y) := by
  have hd := Nat.gcd_pos_of_pos_left y hx
  have ha' : 0 < (normalize x y).a := Nat.div_pos (Nat.le_of_dvd hx (Nat.gcd_dvd_left x y)) hd
  have hb' : 0 < (normalize x y).b := Nat.div_pos (Nat.le_of_dvd hy (Nat.gcd_dvd_right x y)) hd
  exact ⟨ha',ha,hb',hb,hd,Nat.gcd_div_gcd_div_gcd_of_pos_left hx,hL _ (by omega) (by omega)⟩

def EventuallyTemplate (u : Nat → Nat) : Prop :=
  ∃ i p c : Nat, 0<p ∧ 0<c ∧ ∀ n, i≤n → u (n+p)=u n*c

theorem zero_periodic (u : Nat → Nat) (ho : IsOrbit u) (i : Nat) (hi : u i=0) : EventuallyPeriodic u := by
  have h : ∀ k, u (i+2+k)=0 := by
    intro k
    induction k with
    | zero => simpa [heart,hi] using ho i
    | succ k ih =>
      rw [show i+2+(k+1)=i+1+k+2 by omega, ho, show i+1+k+1=i+2+k by omega, ih]
      simp [heart]
  refine ⟨i+2,1,by decide,?_⟩
  intro n hn
  obtain ⟨k,hk⟩ := Nat.exists_eq_add_of_le hn
  rw [hk,h k,show i+2+k+1=i+2+(k+1) by omega,h (k+1)]

theorem template_shift (u : Nat → Nat) (N : Nat)
    (h : EventuallyTemplate (fun n => u (N+n))) : EventuallyTemplate u := by
  obtain ⟨i,p,c,hp,hc,hh⟩ := h
  refine ⟨N+i,p,c,hp,hc,?_⟩
  intro n hn
  have he := hh (n-N) (by omega)
  change u (N+(n-N+p))=u (N+(n-N))*c at he
  rwa [show N+(n-N+p)=n+p by omega,show N+(n-N)=n by omega] at he

-- Literal Q2: nonnegative integer recurrence, eventual bound on the two
-- primitive coordinates only. The actual unnormalised values need not be bounded.
theorem literal_eventual_bounded_template (u : Nat → Nat) (M L : Nat)
    (ho : IsOrbit u) (hL : 0<L) (hdiv : ∀ s, 0<s → s≤2*M → s∣L)
    (hbound : ∃ N, ∀ n, N≤n → (normalize (u n) (u (n+1))).a≤M ∧
      (normalize (u n) (u (n+1))).b≤M) : EventuallyTemplate u := by
  by_cases hp : ∀ n, 0<u n
  · obtain ⟨N,hN⟩ := hbound
    let v := fun n => u (N+n)
    let q := fun n => normalize (v n) (v (n+1))
    have hv : ∀ n, valid M L (q n) := by
      intro n
      have hh := hN (N+n) (by omega)
      apply normalize_valid _ _ M L (hp _) (hp _) _ _ hdiv
      · simpa only [v,Nat.add_assoc] using hh.1
      · simpa only [v,Nat.add_assoc] using hh.2
    have ht : ∀ n, q (n+1)=step (q n) := by
      intro n
      change normalize (u (N+(n+1))) (u (N+(n+1+1)))=step (normalize (u (N+n)) (u (N+(n+1))))
      rw [show N+(n+1+1)=N+n+2 by omega,show N+(n+1)=N+n+1 by omega,ho,step_literal _ _ (hp _) (hp _)]
    obtain ⟨i,p,c,hi,hc,h⟩ := bounded_template q M L hL hv ht
    apply template_shift u N
    refine ⟨i,p,c,hi,hc,?_⟩
    have hval : ∀ n, (q n).d*(q n).a=v n := by
      intro n
      exact (Nat.mul_comm _ _).trans (Nat.div_mul_cancel (Nat.gcd_dvd_left (v n) (v (n+1))))
    intro n hn
    change v (n+p)=v n*c
    rw [← hval (n+p), h n hn, ← hval n]
    change (q n).d*c*(q n).a=(q n).d*(q n).a*c
    ac_rfl
  · have hz : ∃ n, u n=0 := by
      apply Classical.byContradiction
      intro hn
      apply hp
      intro n
      apply Nat.pos_of_ne_zero
      intro h; exact hn ⟨n,h⟩
    obtain ⟨n,hn⟩ := hz
    obtain ⟨i,p,hp',h⟩ := zero_periodic u ho n hn
    exact ⟨i,p,1,hp',by decide,fun k hk => by simpa using h k hk⟩

#print axioms projected_repeat
#print axioms bounded_template
#print axioms literal_eventual_bounded_template

#print axioms heart_scale
#print axioms step_literal
#print axioms mod_eq_lcm
#print axioms refinement_dvd
#print axioms refinement_cover
#print axioms fixed_refinement_sum_dvd
#print axioms projected_rem
#print axioms projected_step
#print axioms finite_repeat
#print axioms bounded_no_gain_loop_periodic
#print axioms literal_bounded_no_gain_loop
end HeartLazy27
