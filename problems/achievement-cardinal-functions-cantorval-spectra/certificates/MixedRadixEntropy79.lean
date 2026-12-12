import Std

namespace Radix79

/-- A difference outside the fixed window can never reenter it. -/
theorem noReturn (M b : Nat) (x y : Int) (hb : 2 ≤ b)
    (hy : y.natAbs ≤ (b-1)*M) (hz : ((b : Int)*x+y).natAbs ≤ M) :
    x.natAbs ≤ M := by
  have h := Int.natAbs_sub_le ((b : Int)*x+y) y
  have hx : ((b : Int)*x+y)-y = (b : Int)*x := by omega
  rw [hx, Int.natAbs_mul] at h
  simp at h
  have hsum : M+(b-1)*M = b*M := by
    rw [Nat.add_comm M, ← Nat.succ_mul]
    congr 1
    omega
  exact Nat.le_of_mul_le_mul_left (by
    calc
      b*x.natAbs ≤ ((b : Int)*x+y).natAbs+y.natAbs := h
      _ ≤ M+(b-1)*M := Nat.add_le_add hz hy
      _ = b*M := hsum) (by omega)

/-- Actual normalized finite-prefix differences. -/
def difference (S : List Int) (x : Int) : Prop :=
  ∃ a ∈ S, ∃ b ∈ S, x = a-b

def truncDiff (M : Nat) (S : List Int) (x : Int) : Prop :=
  x.natAbs ≤ M ∧ difference S x

/-- Complete list of indexed concatenated prefix sums. -/
def extend (b : Nat) (S D : List Int) : List Int :=
  S.flatMap fun s => D.map fun d => (b : Int)*s+d

theorem extend_length (b : Nat) (S D : List Int) :
    (extend b S D).length = S.length * D.length := by
  induction S with
  | nil => simp [extend]
  | cons s S ih =>
    change (D.map (fun d => (b : Int)*s+d) ++ extend b S D).length = (S.length+1)*D.length
    rw [List.length_append, List.length_map, ih, Nat.succ_mul, Nat.add_comm]

theorem extend_mem (b : Nat) (S D : List Int) (z : Int) :
    z ∈ extend b S D ↔ ∃ s ∈ S, ∃ d ∈ D, z = (b : Int)*s+d := by
  simp [extend, List.mem_flatMap, List.mem_map, eq_comm]

theorem difference_step (M b : Nat) (S D : List Int)
    (hb : 2 ≤ b) (hD : ∀ d e, d ∈ D → e ∈ D → (d-e).natAbs ≤ (b-1)*M)
    (z : Int) (hz : z.natAbs ≤ M) :
    difference (extend b S D) z ↔
    ∃ x, truncDiff M S x ∧ ∃ y, difference D y ∧ z = (b : Int)*x+y := by
  constructor
  · rintro ⟨u, hu, v, hv, h⟩
    obtain ⟨a, ha, d, hd, rfl⟩ := (extend_mem b S D u).mp hu
    obtain ⟨c, hc, e, he, rfl⟩ := (extend_mem b S D v).mp hv
    have heq : z = (b : Int)*(a-c)+(d-e) := by
      rw [h, Int.mul_sub]
      omega
    refine ⟨a-c, ⟨noReturn M b (a-c) (d-e) hb (hD d e hd he) (heq ▸ hz), a, ha, c, hc, rfl⟩,
      d-e, ⟨d, hd, e, he, rfl⟩, heq⟩
  · rintro ⟨x, ⟨_, a, ha, c, hc, rfl⟩, y, ⟨d, hd, e, he, rfl⟩, heq⟩
    refine ⟨(b : Int)*a+d, (extend_mem b S D _).mpr ⟨a,ha,d,hd,rfl⟩,
      (b : Int)*c+e, (extend_mem b S D _).mpr ⟨c,hc,e,he,rfl⟩, ?_⟩
    rw [heq, Int.mul_sub]
    omega

/-- Exactly the nontrivial inter-prefix collision criterion; digit and old
prefix injectivity are dealt with separately. -/
theorem collision_step (M b : Nat) (S D : List Int)
    (hb : 2 ≤ b) (hD : ∀ d e, d ∈ D → e ∈ D → (d-e).natAbs ≤ (b-1)*M) :
    (∃ a ∈ S, ∃ c ∈ S, ∃ d ∈ D, ∃ e ∈ D,
      a ≠ c ∧ (b : Int)*a+d = (b : Int)*c+e) ↔
    ∃ x, truncDiff M S x ∧ x ≠ 0 ∧ ∃ y, difference D y ∧ (b : Int)*x+y = 0 := by
  constructor
  · rintro ⟨a,ha,c,hc,d,hd,e,he,hne,heq⟩
    have heq' : (b : Int)*(a-c)+(d-e) = 0 := by rw [Int.mul_sub]; omega
    refine ⟨a-c, ⟨noReturn M b (a-c) (d-e) hb (hD d e hd he) (by rw [heq']; simp), a,ha,c,hc,rfl⟩,
      by omega, d-e, ⟨d,hd,e,he,rfl⟩, heq'⟩
  · rintro ⟨x,⟨_,a,ha,c,hc,rfl⟩,hne,y,⟨d,hd,e,he,rfl⟩,heq⟩
    refine ⟨a,ha,c,hc,d,hd,e,he,by omega,?_⟩
    rw [Int.mul_sub] at heq
    omega

#print axioms noReturn
#print axioms extend_length
#print axioms extend_mem
#print axioms difference_step
#print axioms collision_step

/-- Finite-state loop erasure with quantitative loss on marked cycles. -/
structure Edge (N : Nat) where
  src : Fin N
  dst : Fin N
  weight : Rat
  bad : Bool

inductive Walk {N : Nat} (ok : Edge N → Prop) : Fin N → List (Edge N) → Fin N → Prop
  | nil (s : Fin N) : Walk ok s [] s
  | cons {e : Edge N} {es : List (Edge N)} {t : Fin N} :
      ok e → Walk ok e.dst es t → Walk ok e.src (e::es) t

def vertices {N : Nat} (s : Fin N) (es : List (Edge N)) : List (Fin N) :=
  s :: es.map Edge.dst

def wt {N : Nat} (es : List (Edge N)) : Rat :=
  (es.map Edge.weight).prod

def badCount {N : Nat} (es : List (Edge N)) : Nat :=
  es.countP Edge.bad

@[simp] theorem wt_nil {N : Nat} : wt ([] : List (Edge N)) = 1 := rfl
@[simp] theorem wt_cons {N : Nat} (e : Edge N) (es : List (Edge N)) :
    wt (e::es) = e.weight * wt es := rfl

theorem wt_append {N : Nat} (a b : List (Edge N)) : wt (a++b) = wt a * wt b := by
  induction a with
  | nil => simp
  | cons e a ih => simp [ih, Rat.mul_assoc]

@[simp] theorem bad_nil {N : Nat} : badCount ([] : List (Edge N)) = 0 := rfl
@[simp] theorem bad_cons {N : Nat} (e : Edge N) (es : List (Edge N)) :
    badCount (e::es) = badCount es + (if e.bad then 1 else 0) := by
  cases h : e.bad <;> simp [badCount, h, Nat.add_comm]

theorem bad_append {N : Nat} (a b : List (Edge N)) :
    badCount (a++b) = badCount a + badCount b := by simp [badCount, List.countP_append]

theorem bad_le_length {N : Nat} (es : List (Edge N)) : badCount es ≤ es.length := by
  induction es with
  | nil => simp
  | cons e es ih => rw [bad_cons, List.length_cons]; split <;> omega

theorem walk_append {N : Nat} {ok : Edge N → Prop} {s q t : Fin N}
    {a b : List (Edge N)} (ha : Walk ok s a q) (hb : Walk ok q b t) :
    Walk ok s (a++b) t := by
  induction ha with
  | nil => exact hb
  | cons he _ ih => exact Walk.cons he (ih hb)

theorem walk_nonneg {N : Nat} {ok : Edge N → Prop}
    (hn : ∀ e, ok e → 0 ≤ e.weight)
    {s t : Fin N} {es : List (Edge N)} (h : Walk ok s es t) : 0 ≤ wt es := by
  induction h with
  | nil => simp; decide
  | cons he _ ih => exact Rat.mul_nonneg (hn _ he) ih

theorem simple_length {N : Nat} {s : Fin N} {es : List (Edge N)}
    (h : (vertices s es).Nodup) : es.length+1 ≤ N := by
  have hsub : vertices s es ⊆ List.finRange N := by intro x _; exact List.mem_finRange x
  have hlen := h.length_le_of_subset hsub
  simpa [vertices] using hlen

/-- A visit to q splits a simple walk into two walks, with simple suffix. -/
theorem split_visit {N : Nat} {ok : Edge N → Prop}
    {s t q : Fin N} {es : List (Edge N)} (h : Walk ok s es t)
    (hs : (vertices s es).Nodup) (hq : q ∈ vertices s es) :
    ∃ a b, es = a++b ∧ Walk ok s a q ∧ Walk ok q b t ∧ (vertices q b).Nodup := by
  induction h with
  | nil s =>
    have heq : q = s := by simpa [vertices] using hq
    subst q
    exact ⟨[], [], rfl, Walk.nil _, Walk.nil _, hs⟩
  | @cons e es t he hw ih =>
    by_cases hqs : q = e.src
    · subst q
      exact ⟨[], e::es, rfl, Walk.nil _, Walk.cons he hw, hs⟩
    · have htail : q ∈ vertices e.dst es := by
        simpa [vertices, hqs] using hq
      have hnodup : (vertices e.dst es).Nodup := by
        simpa [vertices] using (List.nodup_cons.mp hs).2
      obtain ⟨a,b,hab,ha,hb,hbnd⟩ := ih hnodup htail
      exact ⟨e::a,b,by simp [hab],Walk.cons he ha,hb,hbnd⟩

/-- After erasing short cycles, the number of marked edges lost is at most
N per marked cycle.  The unmarked cycles cost at most 1; each marked
cycle costs at most rho. -/
theorem eraseCycles {N : Nat} {ok : Edge N → Prop} (rho : Rat)
    (hrho : 0 ≤ rho)
    (hn : ∀ e, ok e → 0 ≤ e.weight)
    (hc : ∀ q cs, Walk ok q cs q → cs.length ≤ N → wt cs ≤ 1)
    (hb : ∀ q cs, Walk ok q cs q → cs.length ≤ N → 0 < badCount cs → wt cs ≤ rho)
    {s t : Fin N} {es : List (Edge N)} (hw : Walk ok s es t) :
    ∃ p k, Walk ok s p t ∧ (vertices s p).Nodup ∧
      wt es ≤ wt p * rho^k ∧ badCount es ≤ badCount p + N*k := by
  induction hw with
  | nil s => exact ⟨[],0,Walk.nil s,by simp [vertices],by simp [Rat.pow_zero, Rat.mul_one],by simp⟩
  | @cons e es t he htail ih =>
    obtain ⟨p,k,hp,hpn,hwt,hbc⟩ := ih
    have hW : wt (e::es) ≤ wt (e::p) * rho^k := by
      rw [wt_cons, wt_cons, Rat.mul_assoc]
      exact Rat.mul_le_mul_of_nonneg_left hwt (hn e he)
    have hB : badCount (e::es) ≤ badCount (e::p) + N*k := by
      simp only [bad_cons]
      omega
    by_cases hmem : e.src ∈ vertices e.dst p
    · obtain ⟨a,b,hab,ha,hbb,hbnd⟩ := split_visit hp hpn hmem
      have hcycle : Walk ok e.src (e::a) e.src := Walk.cons he ha
      have hlen : (e::a).length ≤ N := by
        have hpl := simple_length hpn
        rw [hab, List.length_append] at hpl
        simp only [List.length_cons]
        omega
      have heq : e::p = (e::a)++b := by simp [hab]
      rw [heq, wt_append] at hW
      rw [heq, bad_append] at hB
      have hbn := walk_nonneg hn hbb
      have hkn := Rat.pow_nonneg (n := k) hrho
      by_cases hmarked : 0 < badCount (e::a)
      · refine ⟨b,k+1,hbb,hbnd,?_,?_⟩
        · have hstep := Rat.mul_le_mul_of_nonneg_right
            (Rat.mul_le_mul_of_nonneg_right (hb _ _ hcycle hlen hmarked) hbn) hkn
          rw [Rat.pow_succ]
          have heq' : rho * wt b * rho^k = wt b * (rho^k * rho) := by
            rw [Rat.mul_comm rho (wt b), Rat.mul_assoc, Rat.mul_comm rho (rho^k)]
          rw [heq'] at hstep
          exact Rat.le_trans hW hstep
        · have hbl := bad_le_length (e::a)
          rw [Nat.mul_succ]
          omega
      · refine ⟨b,k,hbb,hbnd,?_,?_⟩
        · have hstep := Rat.mul_le_mul_of_nonneg_right
            (Rat.mul_le_mul_of_nonneg_right (hc _ _ hcycle hlen) hbn) hkn
          exact Rat.le_trans hW (by simpa [Rat.mul_comm, Rat.mul_one] using hstep)
        · omega
    · refine ⟨e::p,k,Walk.cons he hp,?_,hW,hB⟩
      exact List.nodup_cons.mpr ⟨hmem,hpn⟩

#print axioms wt_append
#print axioms walk_append
#print axioms simple_length
#print axioms split_visit
#print axioms eraseCycles

/-- Elementary Bernoulli bound used to rule out a pumpable gaining loop. -/
theorem bernoulli (x : Rat) (hx : 0 ≤ x) (n : Nat) :
    1 + (n : Rat)*x ≤ (1+x)^n := by
  induction n with
  | zero => simp [Rat.pow_zero, Rat.mul_comm, Rat.mul_zero, Rat.add_zero]
  | succ n ih =>
    have hp : 0 ≤ 1+x := Rat.add_nonneg (by decide) hx
    have hstep := Rat.mul_le_mul_of_nonneg_right ih hp
    rw [← Rat.pow_succ] at hstep
    have hExtra : 0 ≤ (n : Rat)*x*x := Rat.mul_nonneg (Rat.mul_nonneg Rat.natCast_nonneg hx) hx
    have heq : (1+(n : Rat)*x)*(1+x) = (1+((n+1 : Nat):Rat)*x) + (n:Rat)*x*x := by
      rw [Rat.add_mul, Rat.mul_add, Rat.mul_add, Rat.natCast_add]
      simp only [Rat.natCast_ofNat, Rat.one_mul, Rat.mul_one, Rat.add_mul]
      ac_rfl
    rw [heq] at hstep
    have hbase : 1+((n+1 : Nat):Rat)*x ≤ (1+((n+1 : Nat):Rat)*x)+(n:Rat)*x*x := by
      have hh := (Rat.add_le_add_left (c := 1+((n+1 : Nat):Rat)*x)).mpr hExtra
      simpa [Rat.add_zero] using hh
    exact Rat.le_trans hbase hstep

theorem powers_unbounded (w B : Rat) (hw : 1 < w) : ∃ n : Nat, B < w^n := by
  let x := w-1
  have hx : 0 < x := (Rat.lt_iff_sub_pos 1 w).mp hw
  let n : Nat := (B/x).ceil.toNat+1
  have hceil : B/x ≤ ((B/x).ceil : Rat) := Rat.le_ceil
  have hlt : (B/x).ceil < (n : Int) := by dsimp [n]; omega
  have hlt' : (((B/x).ceil : Int):Rat) < (n:Rat) := by
    rw [← Rat.intCast_natCast]
    exact Rat.intCast_lt_intCast.mpr hlt
  have hquot : B/x < (n:Rat) := by
    have hle := Rat.le_trans hceil (Rat.le_of_lt hlt')
    apply Rat.lt_of_le_of_ne hle
    intro h
    exact (Rat.not_le.mpr hlt') (calc
      (n:Rat) = B/x := h.symm
      _ ≤ ((B/x).ceil : Rat) := hceil)
  have hprod : B < (n:Rat)*x := (Rat.div_lt_iff hx).mp hquot
  have hplus : (n:Rat)*x ≤ 1+(n:Rat)*x := by
    have h := (Rat.add_le_add_right (c := (n:Rat)*x)).mpr (by decide : (0:Rat) ≤ 1)
    simpa [Rat.zero_add] using h
  have hp := bernoulli x (Rat.le_of_lt hx) n
  have heq : 1+x = w := by dsimp [x]; rw [Rat.add_comm, Rat.sub_add_cancel]
  rw [heq] at hp
  refine ⟨n, Rat.lt_of_le_of_ne (Rat.le_trans (Rat.le_of_lt hprod) (Rat.le_trans hplus hp)) ?_⟩
  intro h
  rw [h] at hprod
  exact (Rat.not_le.mpr hprod) (Rat.le_trans hplus hp)

def repeatWalk {N : Nat} (cs : List (Edge N)) : Nat → List (Edge N)
  | 0 => []
  | n+1 => repeatWalk cs n ++ cs

theorem repeat_valid {N : Nat} {ok : Edge N → Prop} {q : Fin N}
    {cs : List (Edge N)} (hc : Walk ok q cs q) (n : Nat) :
    Walk ok q (repeatWalk cs n) q := by
  induction n with
  | zero => exact Walk.nil _
  | succ n ih => exact walk_append ih hc

theorem repeat_weight {N : Nat} (cs : List (Edge N)) (n : Nat) :
    wt (repeatWalk cs n) = (wt cs)^n := by
  induction n with
  | zero => simp [repeatWalk, Rat.pow_zero]
  | succ n ih => rw [repeatWalk, wt_append, ih, Rat.pow_succ]

/-- A reachable closed walk cannot increase a uniformly bounded positive
path weight, because that same sequence of edges can be pumped. -/
theorem noGainingLoop {N : Nat} {ok : Edge N → Prop} {start q : Fin N}
    (U : Rat) (hu : ∀ t es, Walk ok start es t → wt es ≤ U)
    {pre cs : List (Edge N)} (hp : Walk ok start pre q) (hpp : 0 < wt pre)
    (hc : Walk ok q cs q) : wt cs ≤ 1 := by
  by_cases h : wt cs ≤ 1
  · exact h
  · exfalso
    have hgt : 1 < wt cs := Rat.not_le.mp h
    obtain ⟨n,hn⟩ := powers_unbounded (wt cs) (U/wt pre) hgt
    have hpath := walk_append hp (repeat_valid hc n)
    have hbound := hu q _ hpath
    rw [wt_append, repeat_weight] at hbound
    have hcontr : U < wt pre * (wt cs)^n := (Rat.div_lt_iff' hpp).mp hn
    exact (Rat.not_le.mpr hcontr) hbound

#print axioms bernoulli
#print axioms powers_unbounded
#print axioms noGainingLoop

def oddFactor (b : Nat) : Prop := ∃ q : Nat, 1 < q ∧ q % 2 = 1 ∧ q ∣ b

theorem odd_not_dvd_power_two (q n : Nat) (hq : 1 < q) (hodd : q%2=1) : ¬ q ∣ 2^n := by
  have hcop : Nat.Coprime q 2 := by
    change q.gcd 2 = 1
    have hle := Nat.gcd_le_right q (by decide : 0<2)
    have hp : 0 < q.gcd 2 := by
      apply Nat.pos_of_ne_zero
      intro h
      have hd := Nat.gcd_dvd_right q 2
      rw [h] at hd
      simp at hd
    by_cases h : q.gcd 2 = 1
    · exact h
    · have h2 : q.gcd 2 = 2 := by omega
      have hd := Nat.gcd_dvd_left q 2
      rw [h2] at hd
      have hm := Nat.mod_eq_zero_of_dvd hd
      omega
  have hpow : Nat.Coprime q (2^n) := by
    induction n with
    | zero => simp [Nat.Coprime]
    | succ n ih => rw [Nat.pow_succ]; exact ih.mul_right hcop
  intro hd
  exact Nat.not_coprime_of_dvd_of_dvd hq (Nat.dvd_refl q) hd hpow

theorem oddFactor_mul_left {a b : Nat} (h : oddFactor a) : oddFactor (a*b) := by
  obtain ⟨q,hq,ho,hd⟩ := h
  exact ⟨q,hq,ho,Nat.dvd_trans hd (Nat.dvd_mul_right a b)⟩

theorem oddFactor_mul_right {a b : Nat} (h : oddFactor b) : oddFactor (a*b) := by
  rw [Nat.mul_comm]
  exact oddFactor_mul_left h

theorem oddFactor_not_power_two {b : Nat} (h : oddFactor b) (n : Nat) : b ≠ 2^n := by
  obtain ⟨q,hq,ho,hd⟩ := h
  intro heq
  rw [heq] at hd
  exact odd_not_dvd_power_two q n hq ho hd

/-- Cross-multiplication of nonnegative natural fractions. -/
theorem frac_le {a b c d : Nat} (hb : 0 < b) (hd : 0 < d)
    (h : a*d ≤ c*b) : (a:Rat)/(b:Rat) ≤ (c:Rat)/(d:Rat) := by
  have hb' : (0:Rat)<(b:Rat) := Rat.natCast_pos.mpr hb
  have hd' : (0:Rat)<(d:Rat) := Rat.natCast_pos.mpr hd
  apply Rat.le_of_mul_le_mul_right (c := (b:Rat)) _ hb'
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hb')]
  apply Rat.le_of_mul_le_mul_right (c := (d:Rat)) _ hd'
  rw [Rat.mul_assoc, Rat.mul_comm (b:Rat) (d:Rat), ← Rat.mul_assoc,
    Rat.div_mul_cancel (Rat.ne_of_gt hd')]
  simpa [← Rat.natCast_mul] using Rat.natCast_le_natCast.mpr h

theorem numerator_le_den {a b : Nat} (hb : 0 < b)
    (h : (a:Rat)/(b:Rat) ≤ 1) : a ≤ b := by
  have hb' : (0:Rat)<(b:Rat) := Rat.natCast_pos.mpr hb
  have hh := Rat.mul_le_mul_of_nonneg_right h (Rat.le_of_lt hb')
  rw [Rat.div_mul_cancel (Rat.ne_of_gt hb'), Rat.one_mul] at hh
  exact Rat.natCast_le_natCast.mp hh

theorem gap_fraction {a b P : Nat} (ha : a ≤ P) (hb : a < b) :
    (a:Rat)/(b:Rat) ≤ (P:Rat)/((P+1 : Nat):Rat) := by
  apply frac_le (by omega) (by omega)
  calc
    a*(P+1) = P*a+a := by rw [Nat.mul_succ, Nat.mul_comm a P]
    _ ≤ P*a+P := Nat.add_le_add_left ha _
    _ = P*(a+1) := by rw [Nat.mul_succ]
    _ ≤ P*b := Nat.mul_le_mul_left P (by omega)

/-- Exact edge-label semantics: powers of two count binary choices. -/
def radixLabel {N : Nat} (L : Nat) (e : Edge N) : Prop :=
  ∃ m b : Nat, m ≤ L ∧ 2 ≤ b ∧ e.weight = ((2^m : Nat):Rat)/(b:Rat) ∧
    (e.bad = true ↔ oddFactor b)

theorem label_pos {N L : Nat} {e : Edge N} (h : radixLabel L e) : 0 < e.weight := by
  obtain ⟨m,b,_,hb,he,_⟩ := h
  rw [he, Rat.div_def]
  exact Rat.mul_pos (Rat.natCast_pos.mpr (Nat.pow_pos (by decide)))
    (Rat.inv_pos.mpr (Rat.natCast_pos.mpr (by omega)))

theorem walk_pos {N : Nat} {ok : Edge N → Prop}
    (hn : ∀ e, ok e → 0 < e.weight)
    {s t : Fin N} {es : List (Edge N)} (h : Walk ok s es t) : 0 < wt es := by
  induction h with
  | nil => simp; decide
  | cons he _ ih => exact Rat.mul_pos (hn _ he) ih

theorem path_factor {N L : Nat} {ok : Edge N → Prop}
    (hl : ∀ e, ok e → radixLabel L e)
    {s t : Fin N} {es : List (Edge N)} (hw : Walk ok s es t) :
    ∃ m b : Nat, m ≤ L*es.length ∧ 0 < b ∧
      wt es = ((2^m : Nat):Rat)/(b:Rat) ∧ (0 < badCount es → oddFactor b) := by
  induction hw with
  | nil => exact ⟨0,1,by simp,by decide,by simp [Rat.div_def, show (1:Rat)⁻¹=1 from Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1)],by simp⟩
  | @cons e es t he hw ih =>
    obtain ⟨m,b,hm,hb,hew,heb⟩ := hl e he
    obtain ⟨k,d,hk,hd,htw,htb⟩ := ih
    refine ⟨m+k,b*d,?_,Nat.mul_pos (by omega) hd,?_,?_⟩
    · rw [List.length_cons, Nat.mul_succ]
      omega
    · rw [wt_cons, hew, htw, Nat.pow_add, Rat.natCast_mul, Rat.natCast_mul]
      simp only [Rat.div_def, Rat.inv_mul_rev]
      have leftComm (a b c : Rat) : a*(b*c)=b*(a*c) := by
        rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]
      simp [Rat.mul_assoc, Rat.mul_comm, leftComm]
    · intro hbad
      by_cases h : e.bad = true
      · exact oddFactor_mul_left (heb.mp h)
      · have ht : 0 < badCount es := by
          simp [bad_cons, h] at hbad
          exact hbad
        exact oddFactor_mul_right (htb ht)

/-- Quantitative loss bound for a marked short non-gaining cycle. -/
theorem marked_cycle_gap {N L : Nat} {ok : Edge N → Prop}
    (hl : ∀ e, ok e → radixLabel L e)
    {q : Fin N} {cs : List (Edge N)} (hw : Walk ok q cs q)
    (hlen : cs.length ≤ N) (hnogain : wt cs ≤ 1) (hbad : 0 < badCount cs) :
    wt cs ≤ ((2^(L*N) : Nat):Rat)/((2^(L*N)+1 : Nat):Rat) := by
  obtain ⟨m,b,hm,hb,he,ho⟩ := path_factor hl hw
  rw [he] at hnogain ⊢
  have hle := numerator_le_den hb hnogain
  have hne := oddFactor_not_power_two (ho hbad) m
  apply gap_fraction
  · apply Nat.pow_le_pow_right (by decide : 0<2)
    exact Nat.le_trans hm (Nat.mul_le_mul_left L hlen)
  · omega

theorem short_path_bound {N L : Nat} {ok : Edge N → Prop}
    (hl : ∀ e, ok e → radixLabel L e)
    {q t : Fin N} {p : List (Edge N)} (hw : Walk ok q p t) (hlen : p.length ≤ N) :
    wt p ≤ ((2^(L*N) : Nat):Rat) := by
  obtain ⟨m,b,hm,hb,he,_⟩ := path_factor hl hw
  rw [he]
  have hle : 2^m ≤ 2^(L*N) := Nat.pow_le_pow_right (by decide : 0<2)
    (Nat.le_trans hm (Nat.mul_le_mul_left L hlen))
  have h := frac_le (a := 2^m) (b := b) (c := 2^(L*N)) (d := 1) hb (by decide)
    (by simpa using Nat.le_trans hle (by simpa using Nat.mul_le_mul_left (2^(L*N)) hb))
  simpa [Rat.div_def, show (1:Rat)⁻¹=1 from Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1), Rat.mul_one] using h

/-- Full abstract finite-state entropy obstruction, with a uniform gap
that does not require the radix labels to be bounded. -/
theorem radixEntropy {N L : Nat} {ok : Edge N → Prop} (start : Fin N) (U : Rat)
    (hl : ∀ e, ok e → radixLabel L e)
    (hu : ∀ t es, Walk ok start es t → wt es ≤ U)
    (hreach : ∀ e, ok e → ∃ pre, Walk ok start pre e.src)
    {t : Fin N} {es : List (Edge N)} (hw : Walk ok start es t) :
    ∃ k : Nat,
      wt es ≤ ((2^(L*N) : Nat):Rat)*
        (((2^(L*N) : Nat):Rat)/((2^(L*N)+1 : Nat):Rat))^k ∧
      badCount es ≤ N*(k+1) := by
  let rho : Rat := ((2^(L*N) : Nat):Rat)/((2^(L*N)+1 : Nat):Rat)
  have hpos : ∀ e, ok e → 0 < e.weight := fun e he => label_pos (hl e he)
  have hn : ∀ e, ok e → 0 ≤ e.weight := fun e he => Rat.le_of_lt (hpos e he)
  have hrho : 0 ≤ rho := by
    dsimp [rho]
    rw [Rat.div_def]
    apply Rat.mul_nonneg Rat.natCast_nonneg
    exact Rat.le_of_lt (Rat.inv_pos.mpr (Rat.natCast_pos.mpr (Nat.zero_lt_succ (2^(L*N)))))
  have hc : ∀ q cs, Walk ok q cs q → cs.length ≤ N → wt cs ≤ 1 := by
    intro q cs hh _
    cases hh with
    | nil => simp
    | @cons e rest q he htail =>
      obtain ⟨pre,hpre⟩ := hreach e he
      exact noGainingLoop U hu hpre (walk_pos hpos hpre) (Walk.cons he htail)
  obtain ⟨p,k,hp,hpn,hwt,hbc⟩ := eraseCycles rho hrho hn hc
    (fun q cs hcs hlen hbad => marked_cycle_gap hl hcs hlen (hc q cs hcs hlen) hbad) hw
  refine ⟨k,?_,?_⟩
  · apply Rat.le_trans hwt
    exact Rat.mul_le_mul_of_nonneg_right
      (short_path_bound hl hp (by have := simple_length hpn; omega))
      (Rat.pow_nonneg hrho)
  · have hlen := simple_length hpn
    have hbc' := bad_le_length p
    rw [Nat.mul_succ]
    omega

#print axioms odd_not_dvd_power_two
#print axioms gap_fraction
#print axioms path_factor
#print axioms marked_cycle_gap
#print axioms radixEntropy

/-- The arithmetic collision test really preserves nodup of the complete
indexed list, not just the set of its values. -/
theorem extend_nodup (b : Nat) (S D : List Int) (hS : S.Nodup) (hD : D.Nodup)
    (hcross : ∀ a ∈ S, ∀ c ∈ S, ∀ d ∈ D, ∀ e ∈ D,
      a ≠ c → (b:Int)*a+d ≠ (b:Int)*c+e) : (extend b S D).Nodup := by
  have hm : ∀ s : Int, (D.map fun d => (b:Int)*s+d).Nodup := by
    intro s
    clear hcross
    induction D with
    | nil => simp
    | cons d D ih =>
      have hn := List.nodup_cons.mp hD
      rw [List.map_cons, List.nodup_cons]
      refine ⟨?_,ih hn.2⟩
      intro h
      obtain ⟨e,he,heq⟩ := List.mem_map.mp h
      have hd : d=e := by omega
      exact hn.1 (hd ▸ he)
  induction S with
  | nil => simp [extend]
  | cons s S ih =>
    have hn := List.nodup_cons.mp hS
    change ((D.map fun d => (b:Int)*s+d) ++ extend b S D).Nodup
    rw [List.nodup_append]
    refine ⟨hm s, ih hn.2 (fun a ha c hc d hd e he hne =>
      hcross a (List.mem_cons_of_mem _ ha) c (List.mem_cons_of_mem _ hc) d hd e he hne), ?_⟩
    intro u hu v hv
    obtain ⟨d,hd,rfl⟩ := List.mem_map.mp hu
    obtain ⟨c,hc,e,he,rfl⟩ := (extend_mem b S D v).mp hv
    exact hcross s (List.mem_cons_self ..) c (List.mem_cons_of_mem _ hc) d hd e he
      (fun h => hn.1 (h ▸ hc))

/-- A decoded state stores the *complete* difference set inside [-M,M]. -/
def stateEdge {N : Nat} (M L : Nat) (decode : Fin N → Int → Prop)
    (e : Edge N) : Prop :=
  ∃ (m b : Nat) (D : List Int),
    m ≤ L ∧ 2 ≤ b ∧ D.Nodup ∧ D.length=2^m ∧
    (∀ d ∈ D, 0 ≤ d ∧ d ≤ (((b-1)*M : Nat):Int)) ∧
    e.weight = ((2^m : Nat):Rat)/(b:Rat) ∧ (e.bad = true ↔ oddFactor b) ∧
    (∀ x, decode e.src x → x ≠ 0 → ∀ y, difference D y → (b:Int)*x+y ≠ 0) ∧
    (∀ z, decode e.dst z ↔ z.natAbs ≤ M ∧
      ∃ x, decode e.src x ∧ ∃ y, difference D y ∧ z = (b:Int)*x+y)

theorem stateEdge_label {N M L : Nat} {decode : Fin N → Int → Prop} {e : Edge N}
    (h : stateEdge M L decode e) : radixLabel L e := by
  obtain ⟨m,b,_,hm,hb,_,_,_,hw,hbad,_,_⟩ := h
  exact ⟨m,b,hm,hb,hw,hbad⟩

theorem width_diff (M b : Nat) (D : List Int)
    (hD : ∀ d ∈ D, 0 ≤ d ∧ d ≤ (((b-1)*M : Nat):Int)) :
    ∀ d e, d ∈ D → e ∈ D → (d-e).natAbs ≤ (b-1)*M := by
  intro d e hd he
  have h1 := hD d hd
  have h2 := hD e he
  omega

theorem state_step_exact {N M L : Nat} {decode : Fin N → Int → Prop}
    {e : Edge N} (h : stateEdge M L decode e) (S : List Int) (hS : S.Nodup)
    (hstate : ∀ x, decode e.src x ↔ truncDiff M S x) :
    ∃ (m b : Nat) (D : List Int), m≤L ∧ 2≤b ∧ D.length=2^m ∧
      (∀ d ∈ D, 0≤d ∧ d≤(((b-1)*M : Nat):Int)) ∧
      e.weight=((2^m : Nat):Rat)/(b:Rat) ∧
      (extend b S D).Nodup ∧
      (∀ z, decode e.dst z ↔ truncDiff M (extend b S D) z) := by
  obtain ⟨m,b,D,hm,hb,hDn,hDl,hDw,hw,_,hno,hstep⟩ := h
  refine ⟨m,b,D,hm,hb,hDl,hDw,hw,?_,?_⟩
  · apply extend_nodup b S D hS hDn
    intro a ha c hc d hd f hf hne heq
    obtain ⟨x,hx,hxne,y,hy,he⟩ := (collision_step M b S D hb (width_diff M b D hDw)).mp
      ⟨a,ha,c,hc,d,hd,f,hf,hne,heq⟩
    exact hno x ((hstate x).mpr hx) hxne y hy he
  · intro z
    rw [hstep, truncDiff]
    constructor
    · rintro ⟨hz,x,hx,y,hy,he⟩
      exact ⟨hz,(difference_step M b S D hb (width_diff M b D hDw) z hz).mpr
        ⟨x,(hstate x).mp hx,y,hy,he⟩⟩
    · rintro ⟨hz,hd⟩
      obtain ⟨x,hx,y,hy,he⟩ := (difference_step M b S D hb (width_diff M b D hDw) z hz).mp hd
      exact ⟨hz,x,(hstate x).mpr hx,y,hy,he⟩

/-- Telescoping normalized width, with integer arithmetic throughout. -/
def inWidth (M B : Nat) (S : List Int) : Prop :=
  ∀ s ∈ S, 0 ≤ s ∧ s+(M:Int) ≤ (M:Int)*(B:Int)

theorem extend_width (M B b : Nat) (S D : List Int) (hb : 2≤b)
    (hS : inWidth M B S) (hD : ∀ d ∈ D, 0≤d ∧ d≤(((b-1)*M : Nat):Int)) :
    inWidth M (B*b) (extend b S D) := by
  intro z hz
  obtain ⟨s,hs,d,hd,rfl⟩ := (extend_mem b S D z).mp hz
  obtain ⟨hs0,hsw⟩ := hS s hs
  obtain ⟨hd0,hdw⟩ := hD d hd
  have hdb : d+(M:Int) ≤ (b:Int)*(M:Int) := by
    have heq : (b-1)*M+M = b*M := by
      rw [← Nat.succ_mul]
      congr 1
      omega
    have heq' : (((b-1)*M : Nat):Int)+(M:Int) = (b:Int)*(M:Int) := by
      exact_mod_cast heq
    omega
  refine ⟨Int.add_nonneg (Int.mul_nonneg (by omega) hs0) hd0,?_⟩
  calc
    (b:Int)*s+d+(M:Int) = (b:Int)*s+(d+(M:Int)) := by omega
    _ ≤ (b:Int)*s+(b:Int)*(M:Int) := Int.add_le_add_left hdb _
    _ = (b:Int)*(s+(M:Int)) := (Int.mul_add ..).symm
    _ ≤ (b:Int)*((M:Int)*(B:Int)) := Int.mul_le_mul_of_nonneg_left hsw (by omega)
    _ = (M:Int)*((B*b:Nat):Int) := by
      rw [Int.natCast_mul]
      ac_rfl

theorem width_count (M B : Nat) (S : List Int) (hS : S.Nodup)
    (hW : inWidth M B S) : S.length ≤ M*B+1 := by
  have hsub : S ⊆ (List.range (M*B+1)).map Int.ofNat := by
    intro s hs
    obtain ⟨hs0,hsw⟩ := hW s hs
    have hsn : (s.toNat:Int)=s := Int.toNat_of_nonneg hs0
    apply List.mem_map.mpr
    refine ⟨s.toNat, List.mem_range.mpr ?_, hsn⟩
    have h' : s ≤ (M*B:Nat) := by rw [Int.natCast_mul]; omega
    omega
  have hlen := hS.length_le_of_subset hsub
  simpa using hlen

/-- Realize every accepted path as actual injective integer prefix sums.
The decoded finite-state recurrence is sufficient, not merely necessary. -/
theorem realize_walk {N M L : Nat} {decode : Fin N → Int → Prop}
    {ok : Edge N → Prop} (hedge : ∀ e, ok e → stateEdge M L decode e)
    {s t : Fin N} {es : List (Edge N)} (hw : Walk ok s es t)
    (S : List Int) (B : Nat) (hS : S.Nodup) (hB : 0<B)
    (hW : inWidth M B S) (hstate : ∀ x, decode s x ↔ truncDiff M S x) :
    ∃ (T : List Int) (P Q : Nat), 0<Q ∧ T.Nodup ∧ inWidth M (B*Q) T ∧
      T.length = S.length*P ∧ wt es = (P:Rat)/(Q:Rat) ∧
      (∀ x, decode t x ↔ truncDiff M T x) := by
  induction hw generalizing S B with
  | nil s =>
    refine ⟨S,1,1,by decide,hS,by simpa using hW,by simp,?_,hstate⟩
    simp [Rat.div_def, show (1:Rat)⁻¹=1 from Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1)]
  | @cons e es t he htail ih =>
    obtain ⟨m,b,D,_,hb,hDl,hDw,hew,hSn,hsn⟩ := state_step_exact (hedge e he) S hS hstate
    obtain ⟨T,P,Q,hQ,hT,hTW,hTl,htw,hts⟩ := ih (extend b S D) (B*b) hSn
      (Nat.mul_pos hB (by omega)) (extend_width M B b S D hb hW hDw) hsn
    refine ⟨T,2^m*P,b*Q,Nat.mul_pos (by omega) hQ,hT,?_,?_,?_,hts⟩
    · simpa [Nat.mul_assoc] using hTW
    · rw [hTl, extend_length, hDl, Nat.mul_assoc]
    · rw [wt_cons, hew, htw, Rat.natCast_mul, Rat.natCast_mul]
      simp only [Rat.div_def, Rat.inv_mul_rev]
      have leftComm (a b c : Rat) : a*(b*c)=b*(a*c) := by
        rw [← Rat.mul_assoc, Rat.mul_comm a b, Rat.mul_assoc]
      simp [Rat.mul_comm, leftComm]

/-- Uniform weight bound for all paths from the actual empty prefix. -/
theorem decoded_path_bound {N M L : Nat} {decode : Fin N → Int → Prop}
    {ok : Edge N → Prop} (hedge : ∀ e, ok e → stateEdge M L decode e)
    (start : Fin N) (hstart : ∀ x, decode start x ↔ truncDiff M [0] x)
    {t : Fin N} {es : List (Edge N)} (hw : Walk ok start es t) :
    wt es ≤ ((M+1 : Nat):Rat) := by
  obtain ⟨T,P,Q,hQ,hT,hTW,hTl,htw,_⟩ := realize_walk hedge hw [0] 1
    (by simp) (by decide) (by intro s hs; simp at hs; subst s; simp) hstart
  have hc := width_count M (1*Q) T hT hTW
  simp at hTl hc
  rw [hTl] at hc
  rw [htw]
  have hPQ : P ≤ (M+1)*Q := by
    calc P ≤ M*Q+1 := hc
      _ ≤ M*Q+Q := Nat.add_le_add_left (by omega) _
      _ = (M+1)*Q := (Nat.succ_mul ..).symm
  have h := frac_le (a := P) (b := Q) (c := M+1) (d := 1) hQ (by decide) (by simpa using hPQ)
  simpa [Rat.div_def, show (1:Rat)⁻¹=1 from Rat.inv_eq_of_mul_eq_one (Rat.mul_one 1)] using h

/-- The checked integer-difference graph implies the marked-radix loss
bound, from the actual empty prefix, for all reachable paths. -/
theorem decodedRadixEntropy {N M L : Nat} {decode : Fin N → Int → Prop}
    {ok : Edge N → Prop} (hedge : ∀ e, ok e → stateEdge M L decode e)
    (start : Fin N) (hstart : ∀ x, decode start x ↔ truncDiff M [0] x)
    (hreach : ∀ e, ok e → ∃ pre, Walk ok start pre e.src)
    {t : Fin N} {es : List (Edge N)} (hw : Walk ok start es t) :
    ∃ k : Nat,
      wt es ≤ ((2^(L*N) : Nat):Rat)*
        (((2^(L*N) : Nat):Rat)/((2^(L*N)+1 : Nat):Rat))^k ∧
      badCount es ≤ N*(k+1) :=
  radixEntropy start ((M+1 : Nat):Rat) (fun e he => stateEdge_label (hedge e he))
    (fun _ _ h => decoded_path_bound hedge start hstart h) hreach hw

#print axioms extend_nodup
#print axioms state_step_exact
#print axioms extend_width
#print axioms width_count
#print axioms realize_walk
#print axioms decoded_path_bound
#print axioms decodedRadixEntropy
end Radix79
