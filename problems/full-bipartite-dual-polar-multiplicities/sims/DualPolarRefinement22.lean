import Std

/-! Independent arithmetic and trace lemmas for the dual-polar refinement.
The geometric graph-to-module reduction is analytic; no graph-theoretic
hypotheses are asserted as axioms. The Newton product uses integer factors.
-/
namespace DualPolarRefinement22

abbrev Seq := Nat → Int
abbrev Linear := Int × Int

def qp (q n : Nat) : Int := Int.ofNat (q^n)

theorem qp_pos (q n : Nat) (hq : 1 < q) : 0 < qp q n := by
  have h : 0 < q^n := Nat.pow_pos (by omega)
  change (0 : Int) < (↑(q^n : Nat) : Int)
  omega

theorem qp_lt (q i j : Nat) (hq : 1 < q) (hij : i < j) : qp q i < qp q j := by
  have h := Nat.pow_lt_pow_right hq hij
  change (↑(q^i : Nat) : Int) < (↑(q^j : Nat) : Int)
  omega

theorem qp_add (q i j : Nat) : qp q (i+j) = qp q i * qp q j := by
  simp [qp, Nat.pow_add, Int.natCast_mul]

def delta : Seq | 0 => 1 | _+1 => 0

def shift (f : Seq) : Seq | 0 => 0 | n+1 => f n

def step (q : Nat) (l : Linear) (f : Seq) (v : Nat) : Int :=
  (l.1*qp q v+l.2)*f v+l.1*shift f v

def fold (q : Nat) (ls : List Linear) (f : Seq) : Seq :=
  ls.foldl (fun g l => step q l g) f

def Band (f : Seq) (lo hi : Nat) : Prop :=
  (∀ v, v < lo ∨ hi < v → f v = 0) ∧
  (∀ v, lo ≤ v → v ≤ hi → 0 < f v)

theorem band_nonneg {f : Seq} {lo hi : Nat} (h : Band f lo hi) (v : Nat) : 0 ≤ f v := by
  by_cases hv : lo ≤ v ∧ v ≤ hi
  · exact Int.le_of_lt (h.2 v hv.1 hv.2)
  · have hh : v < lo ∨ hi < v := by omega
    rw [h.1 v hh]
    decide

theorem delta_band : Band delta 0 0 := by
  constructor
  · intro v hv; cases v <;> simp [delta] at * <;> omega
  · intro v h1 h2
    have hv : v = 0 := by omega
    subst v
    decide

theorem step_band {q : Nat} {f : Seq} {l : Linear} {lo hi : Nat}
    (hle : lo ≤ hi) (hf : Band f lo hi) (hA : 0 < l.1)
    (hval : ∀ v, lo ≤ v → 0 < l.1*qp q v+l.2) :
    Band (step q l f) lo (hi+1) := by
  constructor
  · intro v hv
    have hz : f v = 0 := hf.1 v (by omega)
    cases v with
    | zero => simp [step, shift, hz]
    | succ w =>
      have hw : f w = 0 := hf.1 w (by omega)
      simp [step, shift, hz, hw]
  · intro v hlo hhi
    by_cases h : v ≤ hi
    · have hpos := Int.mul_pos (hval v hlo) (hf.2 v hlo h)
      have hs : 0 ≤ shift f v := by cases v <;> simp [shift, band_nonneg hf]
      have hnon := Int.mul_nonneg (Int.le_of_lt hA) hs
      exact Int.add_pos_of_pos_of_nonneg hpos hnon
    · have hv : v = hi+1 := by omega
      subst v
      have hz := hf.1 (hi+1) (by omega)
      simp [step, shift, hz]
      exact Int.mul_pos hA (hf.2 hi hle (by omega))

theorem step_root {q : Nat} {f : Seq} {l : Linear} {lo : Nat}
    (hf : Band f lo lo) (hA : 0 < l.1)
    (hval : l.1*qp q lo+l.2 = 0) : Band (step q l f) (lo+1) (lo+1) := by
  constructor
  · intro v hv
    by_cases he : v = lo
    · subst v
      have hs : shift f lo = 0 := by
        cases lo with
        | zero => rfl
        | succ w => exact hf.1 w (by omega)
      simp [step, hval, hs]
    · have hz := hf.1 v (by omega)
      cases v with
      | zero => simp [step, shift, hz]
      | succ w =>
        have hw := hf.1 w (by omega)
        simp [step, shift, hz, hw]
  · intro v h1 h2
    have he : v = lo+1 := by omega
    subst v
    have hz := hf.1 (lo+1) (by omega)
    simp [step, shift, hz]
    exact Int.mul_pos hA (hf.2 lo (by omega) (by omega))

theorem fold_append (q : Nat) (ls ms : List Linear) (f : Seq) :
    fold q (ls++ms) f = fold q ms (fold q ls f) := by
  simp [fold, List.foldl_append]

theorem fold_positive {q : Nat} {ls : List Linear} {f : Seq} {lo hi : Nat}
    (hle : lo ≤ hi) (hf : Band f lo hi)
    (hp : ∀ l ∈ ls, 0 < l.1 ∧ ∀ v, lo ≤ v → 0 < l.1*qp q v+l.2) :
    Band (fold q ls f) lo (hi+ls.length) := by
  induction ls generalizing f hi with
  | nil => simpa [fold] using hf
  | cons l ls ih =>
    have hp0 := hp l (by simp)
    have hnext := step_band hle hf hp0.1 hp0.2
    have ht := ih (hi := hi+1) (f := step q l f) (by omega) hnext
      (fun a ha => hp a (by simp [ha]))
    simpa [fold, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm] using ht

def roots (q s L : Nat) : List Linear :=
  (List.range L).map (fun j => (qp q s, -qp q (s+j)))

theorem roots_band (q s L : Nat) (hq : 1 < q) : Band (fold q (roots q s L) delta) L L := by
  induction L with
  | zero => simpa [roots, fold] using delta_band
  | succ L ih =>
    have hr : roots q s (L+1) = roots q s L ++ [(qp q s,-qp q (s+L))] := by
      simp [roots, List.range_succ]
    rw [hr, fold_append]
    have hs : 0 < qp q s := qp_pos q s hq
    have hh : qp q s*qp q L + -qp q (s+L) = 0 := by rw [qp_add]; omega
    exact step_root ih hs hh

def smallFactors (q s n : Nat) : List Linear :=
  (List.range' 1 n).map (fun j => (qp q s, -qp q j))

def lastFactor (q E u : Nat) : Linear :=
  ((E : Int)^2, ((E : Int)-1)*qp q u-(E : Int))

-- All input factors in G_u(Y) are ordered by moving the roots 1,q,... first.
def factors (q E s u : Nat) : List Linear :=
  roots q s (u-s) ++ smallFactors q s (min (u-1) (s-1)) ++ [lastFactor q E u]

theorem small_positive (q s n : Nat) (hq : 1 < q) (hn : n < s) :
    ∀ l ∈ smallFactors q s n, 0 < l.1 ∧ ∀ v : Nat, 0 < l.1*qp q v+l.2 := by
  intro l hl
  simp [smallFactors, List.mem_map, List.mem_range'] at hl
  obtain ⟨j, ⟨i, hi, rfl⟩, rfl⟩ := hl
  refine ⟨qp_pos q s hq, ?_⟩
  intro v
  have hlt : 1+i < s+v := by omega
  have hh := qp_lt q (1+i) (s+v) hq hlt
  rw [← qp_add]
  omega

theorem last_positive (q E u : Nat) (hq : 1 < q) (hE : 1 < E) (hu : 0 < u) :
    0 < (lastFactor q E u).1 ∧ ∀ v : Nat,
      0 < (lastFactor q E u).1*qp q v+(lastFactor q E u).2 := by
  have he : (0 : Int) < (E : Int) := by omega
  have hp := Int.pow_pos (m := 2) he
  refine ⟨hp, ?_⟩
  intro v
  have hv := Int.mul_pos hp (qp_pos q v hq)
  have hq1 := qp_lt q 0 u hq hu
  have hzero : qp q 0 = 1 := rfl
  have hx : 0 ≤ qp q u-2 := by omega
  have hy : 0 ≤ (E : Int)-2 := by omega
  have hxy := Int.mul_nonneg hy (show 0 ≤ qp q u-1 by omega)
  have hb : 0 ≤ ((E : Int)-1)*qp q u-(E : Int) := by grind
  exact Int.add_pos_of_pos_of_nonneg hv hb

/-- Universal exact support, for every nonbipartite family, of the numerator
of the normalized double-Gaussian coefficient C_{u,v}.
The equality E^2=q^s ensures these are the factors of the manuscript's G_u. -/
theorem newton_band (q E s u : Nat) (hq : 1 < q) (hE : 1 < E)
    (hs : 0 < s) (hu : 0 < u) (_hparam : E^2 = q^s) :
    Band (fold q (factors q E s u) delta) (u-s) u := by
  let L := u-s
  let m := min (u-1) (s-1)
  have hm : m < s := by dsimp [m]; omega
  have hlen : L+m+1 = u := by dsimp [L,m]; omega
  have hr := roots_band q s L hq
  have hsmall := fold_positive (ls := smallFactors q s m) (lo := L) (hi := L)
    (by omega) hr (fun l hl => ⟨(small_positive q s m hq hm l hl).1,
      fun v _ => (small_positive q s m hq hm l hl).2 v⟩)
  have hmlen : (smallFactors q s m).length = m := by simp [smallFactors]
  rw [hmlen] at hsmall
  have hp := last_positive q E u hq hE hu
  have hfinal := step_band (lo := L) (hi := L+m) (by omega) hsmall hp.1 (fun v _ => hp.2 v)
  rw [hlen] at hfinal
  unfold factors
  rw [fold_append, fold_append]
  exact hfinal

-- Algebraic fidelity of the coefficient recurrence.
def basis (q : Nat) (y : Int) : Nat → Int
  | 0 => 1
  | n+1 => basis q y n * (y-qp q n)

def sumN (f : Nat → Int) : Nat → Int
  | 0 => 0
  | n+1 => sumN f n + f n

theorem sumN_congr (f g : Nat → Int) (n : Nat)
    (h : ∀ v, v<n → f v=g v) : sumN f n = sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [sumN, sumN, ih (fun v hv => h v (by omega)), h n (by omega)]

theorem sumN_add (f g : Nat → Int) (n : Nat) :
    sumN (fun v => f v+g v) n = sumN f n + sumN g n := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [sumN, ih]; omega

theorem sumN_mul (a : Int) (f : Nat → Int) (n : Nat) :
    sumN (fun v => a*f v) n = a*sumN f n := by
  induction n with
  | zero => simp [sumN]
  | succ n ih => simp only [sumN, ih]; grind

theorem sumN_shift (q : Nat) (y A : Int) (f : Seq) (n : Nat) :
    sumN (fun v => A*shift f v*basis q y v) (n+1) =
      sumN (fun v => A*f v*basis q y (v+1)) n := by
  induction n with
  | zero => simp [sumN, shift]
  | succ n ih =>
    change sumN (fun v => A*shift f v*basis q y v) (n+1) + A*f n*basis q y (n+1) =
      sumN (fun v => A*f v*basis q y (v+1)) n + A*f n*basis q y (n+1)
    rw [ih]

def eval (q : Nat) (f : Seq) (n : Nat) (y : Int) : Int :=
  sumN (fun v => f v*basis q y v) n

theorem step_eval (q : Nat) (l : Linear) (f : Seq) (n : Nat) (y : Int)
    (hn : f n = 0) : eval q (step q l f) (n+1) y = (l.1*y+l.2)*eval q f n y := by
  unfold eval
  calc
    sumN (fun v => step q l f v*basis q y v) (n+1) =
      sumN (fun v => ((l.1*qp q v+l.2)*f v)*basis q y v) (n+1) +
      sumN (fun v => l.1*shift f v*basis q y v) (n+1) := by
        rw [← sumN_add]
        apply sumN_congr
        intro v _
        unfold step
        grind
    _ = sumN (fun v => ((l.1*qp q v+l.2)*f v)*basis q y v) n +
      sumN (fun v => l.1*f v*basis q y (v+1)) n := by
        rw [sumN_shift, sumN]
        simp [hn]
    _ = sumN (fun v => (l.1*y+l.2)*(f v*basis q y v)) n := by
        rw [← sumN_add]
        apply sumN_congr
        intro v _
        simp only [basis]
        grind
    _ = _ := sumN_mul _ _ _

theorem step_degree (q : Nat) (l : Linear) (f : Seq) (n : Nat)
    (h : ∀ v, n ≤ v → f v=0) : ∀ v, n+1 ≤ v → step q l f v=0 := by
  intro v hv
  cases v with
  | zero => omega
  | succ v => simp [step, shift, h (v+1) (by omega), h v (by omega)]

theorem fold_eval (q : Nat) (ls : List Linear) (f : Seq) (n : Nat) (y : Int)
    (h : ∀ v, n ≤ v → f v=0) :
    eval q (fold q ls f) (n+ls.length) y =
      (ls.map (fun l => l.1*y+l.2)).prod*eval q f n y := by
  induction ls generalizing f n with
  | nil => simp [fold]
  | cons l ls ih =>
    have hr := ih (step q l f) (n+1) (step_degree q l f n h)
    rw [step_eval q l f n y (h n (by omega))] at hr
    simp only [fold, List.foldl_cons, List.length_cons, List.map_cons, List.prod_cons]
    simp only [fold] at hr
    have hsum : n+(ls.length+1) = n+1+ls.length := by omega
    rw [hsum, hr]
    grind

theorem product_eval (q : Nat) (ls : List Linear) (y : Int) :
    eval q (fold q ls delta) (1+ls.length) y = (ls.map (fun l => l.1*y+l.2)).prod := by
  rw [fold_eval q ls delta 1 y (by intro v hv; cases v <;> simp [delta] at * <;> omega)]
  simp [eval, sumN, delta, basis]


def literalFactors (q E u : Nat) : List Linear :=
  ((List.range' 1 (u-1)).map (fun j => ((E : Int)^2, -qp q j))) ++ [lastFactor q E u]

theorem factors_length (q E s u : Nat) (hs : 0 < s) (hu : 0 < u) :
    (factors q E s u).length = u := by
  simp [factors, roots, smallFactors]
  omega

theorem factors_literal (q E s u : Nat) (hs : 0 < s) (hu : 0 < u)
    (hparam : E^2=q^s) (y : Int) :
    ((factors q E s u).map (fun l => l.1*y+l.2)).prod =
      ((literalFactors q E u).map (fun l => l.1*y+l.2)).prod := by
  have hQ : (E : Int)^2=qp q s := by
    change (↑E : Int)^2 = (↑(q^s : Nat) : Int)
    rw [← Int.natCast_pow, hparam]
  have hr : roots q s (u-s) = (List.range' s (u-s)).map (fun j => (qp q s,-qp q j)) := by
    rw [List.range'_eq_map_range]
    simp [roots, List.map_map, Function.comp_def]
  have hp : List.range' 1 (min (u-1) (s-1)) ++ List.range' s (u-s) = List.range' 1 (u-1) := by
    by_cases h : s ≤ u
    · have hmin : min (u-1) (s-1) = s-1 := by omega
      have hs' : 1+1*(s-1) = s := by omega
      have hlen : s-1+(u-s)=u-1 := by omega
      rw [hmin]
      have happ := @List.range'_append 1 (s-1) (u-s) 1
      rw [hs', hlen] at happ
      exact happ
    · have hmin : min (u-1) (s-1) = u-1 := by omega
      have hz : u-s=0 := by omega
      simp [hmin, hz]
  let f := fun j : Nat => qp q s*y-qp q j
  have hprod := congrArg (fun l : List Nat => (l.map f).prod) hp
  simp only [List.map_append, List.prod_append] at hprod
  unfold factors literalFactors
  rw [hr, hQ]
  simp only [smallFactors, List.map_append, List.prod_append, List.map_map, Function.comp_def]
  have hswap : ((List.range' s (u-s)).map f).prod *
      ((List.range' 1 (min (u-1) (s-1))).map f).prod = ((List.range' 1 (u-1)).map f).prod := by
    rw [Int.mul_comm, hprod]
  simpa [f, Int.sub_eq_add_neg, Int.mul_assoc] using congrArg (fun z : Int => z * ((lastFactor q E u).1*y+(lastFactor q E u).2)) hswap

/-- The literal integer polynomial in the coefficient formula. -/
theorem literal_eval (q E s u : Nat) (hs : 0 < s) (hu : 0 < u)
    (hparam : E^2=q^s) (y : Int) :
    eval q (fold q (factors q E s u) delta) (u+1) y =
      ((literalFactors q E u).map (fun l => l.1*y+l.2)).prod := by
  have h := product_eval q (factors q E s u) y
  rw [factors_length q E s u hs hu, factors_literal q E s u hs hu hparam y] at h
  simpa [Nat.add_comm] using h

-- A second, independent kernel-checked bridge used by the spectral refinement:
-- diagonal Gram blocks times a fiber-block-diagonal matrix have scalar trace.
theorem sumN_zero (n : Nat) : sumN (fun _=>0) n=0 := by
  induction n with
  | zero => rfl
  | succ k ih => simp [sumN, ih]

theorem sumN_single (f : Seq) (n j : Nat) (hj : j<n)
    (h : ∀ i, i<n → i≠j → f i=0) : sumN f n = f j := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : j=n
    · subst j
      have hz : sumN f n=0 := by
        rw [sumN_congr f (fun _=>0) n (fun v hv=>h v (by omega) (by omega))]
        exact sumN_zero n
      simp [sumN, hz]
    · have hj' : j<n := by omega
      rw [sumN, ih hj' (fun i hi hne=>h i (by omega) hne), h n (by omega) (by omega)]
      omega

theorem trace_refinement (n : Nat) (fiber : Nat → Nat) (P G : Nat → Nat → Int) (c : Int)
    (hP : ∀ x y, x<n → y<n → fiber x≠fiber y → P x y=0)
    (hG : ∀ x y, x<n → y<n → x≠y → fiber x=fiber y → G y x=0)
    (hdiag : ∀ x, x<n → G x x=c) :
    sumN (fun x => sumN (fun y => P x y*G y x) n) n = c*sumN (fun x => P x x) n := by
  rw [← sumN_mul]
  apply sumN_congr
  intro x hx
  rw [sumN_single (fun y=>P x y*G y x) n x hx]
  · rw [hdiag x hx, Int.mul_comm]
  · intro y hy hne
    by_cases h : fiber x=fiber y
    · rw [hG x y hx hy (by omega) h]; simp
    · rw [hP x y hx hy h]; simp

theorem basis_zero (q i v : Nat) (h : i<v) : basis q (qp q i) v=0 := by
  induction v with
  | zero => omega
  | succ v ih =>
    by_cases he : i=v
    · subst i; simp [basis]
    · simp [basis, ih (by omega)]

theorem basis_positive (q i v : Nat) (hq : 1<q) (h : v≤i) : 0<basis q (qp q i) v := by
  induction v with
  | zero => simp [basis]
  | succ v ih =>
    have hp := ih (by omega)
    have hlt := qp_lt q v i hq (by omega)
    exact Int.mul_pos hp (by omega)

theorem eval_trim (q i n : Nat) (f : Seq) (h : i+1≤n) :
    eval q f n (qp q i) = eval q f (i+1) (qp q i) := by
  induction n with
  | zero => omega
  | succ n ih =>
    by_cases he : n=i
    · subst n; rfl
    · have hn : i+1≤n := by omega
      unfold eval at *
      rw [sumN, basis_zero q i n (by omega), ih hn]
      simp

theorem newton_unique (q n : Nat) (hq : 1<q) (f g : Seq)
    (he : ∀ i, i<n → eval q f n (qp q i)=eval q g n (qp q i)) :
    ∀ i, i<n → f i=g i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    have hv := he i hi
    rw [eval_trim q i n f (by omega), eval_trim q i n g (by omega)] at hv
    unfold eval at hv
    have heq : sumN (fun v=>f v*basis q (qp q i) v) i =
        sumN (fun v=>g v*basis q (qp q i) v) i := by
      apply sumN_congr
      intro v hv
      rw [ih v hv (by omega)]
    simp only [sumN] at hv
    rw [heq] at hv
    have hm : f i*basis q (qp q i) i=g i*basis q (qp q i) i := by omega
    exact Int.eq_of_mul_eq_mul_right (by have hp:=basis_positive q i i hq (by omega);omega) hm

-- Literal interval coordinates and endpoint condition.
theorem feasible_coordinates (D r t d : Nat) (hrs : r+d≤D)
    (hrt : t≤r) (hdisp : D≤2*t+d) :
    let h := D-r-d
    let a := t-h
    let b := r-t
    a+b+h=r ∧ a+h=t ∧ a+b+2*h+d=D ∧ b≤a ∧ a-b=2*t+d-D := by
  dsimp
  omega

#print axioms newton_band
#print axioms literal_eval
#print axioms trace_refinement
#print axioms newton_unique
#print axioms feasible_coordinates
end DualPolarRefinement22
