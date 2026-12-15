import Std

namespace LiCapTransfer17

-- Coefficient of a product of interval polynomials, with integer rank.
def win (f : Int -> Nat) : Nat -> Int -> Nat
  | 0, t => f t
  | n+1, t => win f n t + f (t - (n+1 : Nat))

theorem win_shift (f : Int -> Nat) (v : Nat) (t : Int) :
    win f (v+1) t = f t + win f v (t-1) := by
  induction v with
  | zero => simp [win]
  | succ v ih =>
    change win f (v+1) t + f (t - (↑(v+1+1) : Int)) = f t + (win f v (t-1) + f (t-1-(↑(v+1) : Int)))
    rw [ih]
    have he : t - (↑(v+1+1) : Int) = t-1-(↑(v+1) : Int) := by omega
    rw [he]
    omega

def Symm (f : Int -> Nat) (D : Int) : Prop :=
  forall t, f t = f (D-t)

def CenterMono (f : Int -> Nat) (D : Int) : Prop :=
  forall i j, i <= j -> i+j <= D -> f i <= f j

theorem win_symm {f : Int -> Nat} {D : Int} (hf : Symm f D) (v : Nat) :
    Symm (win f v) (D+v) := by
  induction v with
  | zero => simpa [win, Symm] using hf
  | succ v ih =>
    intro t
    rw [win, win_shift]
    have h1 : D - (t - (↑(v+1) : Int)) = D+↑(v+1)-t := by omega
    have h2 : D+↑(v+1)-t-1 = D+↑v-t := by omega
    rw [h2, <- ih t, <- h1, <- hf]
    omega

theorem win_diff (f : Int -> Nat) (v : Nat) (t : Int) :
    win f v t + f (t-v-1) = win f v (t-1) + f t := by
  cases v with
  | zero => simp [win, Nat.add_comm]
  | succ v =>
    rw [win_shift, win]
    have he : t - (↑(v+1) : Int) - 1 = t-1-(↑(v+1) : Int) := by omega
    rw [he]
    omega

theorem walk_nat {f : Int -> Nat} {D : Int}
    (ha : forall t, 2*t <= D+1 -> f (t-1) <= f t)
    (i : Int) (n : Nat) (hj : 2*(i+↑n) <= D+1) : f i <= f (i+↑n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h0 : 2*(i+↑n) <= D+1 := by omega
    have h1 : f i <= f (i+↑n) := ih h0
    have h2 := ha (i+↑(n+1)) hj
    have he : i + (↑(n+1) : Int) - 1 = i+↑n := by omega
    rw [he] at h2
    exact Nat.le_trans h1 h2

theorem walk_mono {f : Int -> Nat} {D : Int}
    (ha : forall t, 2*t <= D+1 -> f (t-1) <= f t)
    (i j : Int) (hij : i <= j) (hj : 2*j <= D+1) : f i <= f j := by
  let n := (j-i).toNat
  have h : j = i+↑n := by dsimp [n]; omega
  rw [h] at hj ⊢
  exact walk_nat ha i n hj

theorem center_of_adjacent {f : Int -> Nat} {D : Int}
    (hs : Symm f D) (ha : forall t, 2*t <= D+1 -> f (t-1) <= f t) :
    CenterMono f D := by
  intro i j hij hijD
  by_cases h : 2*j <= D+1
  · exact walk_mono ha i j hij h
  · rw [hs j]
    exact walk_mono ha i (D-j) (by omega) (by omega)

theorem win_center {f : Int -> Nat} {D : Int}
    (hs : Symm f D) (hm : CenterMono f D) (v : Nat) :
    CenterMono (win f v) (D+v) := by
  apply center_of_adjacent (win_symm hs v)
  intro t ht
  have h : f (t-v-1) <= f t := hm _ _ (by omega) (by omega)
  have he := win_diff f v t
  omega

theorem win_mono_f {f g : Int -> Nat} (h : forall t, f t <= g t) (v : Nat) (t : Int) :
    win f v t <= win g v t := by
  induction v with
  | zero => exact h t
  | succ v ih => simp only [win]; exact Nat.add_le_add ih (h _)

theorem win_mono_v (f : Int -> Nat) (u v : Nat) (h : u <= v) (t : Int) :
    win f u t <= win f v t := by
  induction v with
  | zero =>
    have hu : u=0 := by omega
    subst u
    exact Nat.le_refl _
  | succ v ih =>
    by_cases h2 : u <= v
    · have hp := ih h2
      simp only [win]
      omega
    · have hu : u=v+1 := by omega
      subst u; exact Nat.le_refl _

def coeff : List Nat -> Int -> Nat
  | [], t => if t=0 then 1 else 0
  | v::vs, t => win (coeff vs) v t

def degree : List Nat -> Int
  | [] => 0
  | v::vs => degree vs + v

theorem coeff_symm (ws : List Nat) : Symm (coeff ws) (degree ws) := by
  induction ws with
  | nil => intro t; simp [coeff, degree]
  | cons w ws ih => exact win_symm ih w

theorem coeff_center (ws : List Nat) : CenterMono (coeff ws) (degree ws) := by
  induction ws with
  | nil => intro i j hij h; simp only [coeff,degree] at *; split <;> split <;> omega
  | cons w ws ih => exact win_center (coeff_symm ws) ih w

inductive WidthLE : List Nat -> List Nat -> Prop
  | nil : WidthLE [] []
  | cons {a b : Nat} {as bs : List Nat} : a <= b -> WidthLE as bs -> WidthLE (a::as) (b::bs)

theorem coeff_mono {us vs : List Nat} (h : WidthLE us vs) (t : Int) :
    coeff us t <= coeff vs t := by
  induction h generalizing t with
  | nil => exact Nat.le_refl _
  | @cons a b as bs hab h ih =>
    exact Nat.le_trans (win_mono_f ih a t) (win_mono_v (coeff bs) a b hab t)

-- A bounded coordinatewise pair-sum fiber.
def low (q e : Int) : Int := max 0 (e-q)
def high (p e : Int) : Int := min e p

theorem interval_transfer (p q h e : Int)
    (hp : 0 <= p) (hh : 0 <= h) (he : 0 <= e) (hpq : p+h <= q) :
    let a := low (q-h) e - low q e
    let b := high (p+h) e - high p e
    0 <= a ∧ a <= b ∧ b <= h ∧ a <= e - low q e - high p e := by
  dsimp [low, high]
  omega

structure Coord where
  p : Int
  q : Int
  e : Int
  deriving Repr

def Good (h : Int) (c : Coord) : Prop :=
  0 <= c.p ∧ 0 <= c.e ∧ c.p+h <= c.q

def Nonempty (c : Coord) : Prop := low c.q c.e <= high c.p c.e

def transfer (h : Int) (c : Coord) : Coord := ⟨c.p+h,c.q-h,c.e⟩

def lows : List Coord -> Int
  | [] => 0
  | c::cs => low c.q c.e + lows cs

def highs : List Coord -> Int
  | [] => 0
  | c::cs => high c.p c.e + highs cs

def totals : List Coord -> Int
  | [] => 0
  | c::cs => c.e + totals cs

def widths : List Coord -> List Nat
  | [] => []
  | c::cs => (high c.p c.e - low c.q c.e).toNat :: widths cs

def fiber (cs : List Coord) (A : Int) : Nat :=
  if cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) then coeff (widths cs) (A-lows cs) else 0

theorem degree_widths (cs : List Coord) (hs : ∀ c ∈ cs, Nonempty c) :
    degree (widths cs) = highs cs - lows cs := by
  induction cs with
  | nil => simp [degree, widths, highs, lows]
  | cons c cs ih =>
    have hc : Nonempty c := hs c (by simp)
    have ht : ∀ d ∈ cs, Nonempty d := fun d hd => hs d (by simp [hd])
    simp only [degree, widths, highs, lows]
    rw [ih ht]
    unfold Nonempty at hc
    omega

theorem transfer_bounds (h : Int) (hh : 0 <= h) (cs : List Coord)
    (hg : ∀ c ∈ cs, Good h c) (hs : ∀ c ∈ cs, Nonempty c) :
    (∀ c ∈ cs.map (transfer h), Nonempty c) ∧
    WidthLE (widths cs) (widths (cs.map (transfer h))) ∧
    0 <= highs (cs.map (transfer h)) - highs cs ∧
    lows (cs.map (transfer h)) - lows cs <= totals cs - lows cs - highs cs := by
  induction cs with
  | nil => simp [widths, highs, lows, totals]; exact WidthLE.nil
  | cons c cs ih =>
    have hc := hg c (by simp)
    have hn := hs c (by simp)
    have ht : ∀ d ∈ cs, Good h d := fun d hd => hg d (by simp [hd])
    have hnt : ∀ d ∈ cs, Nonempty d := fun d hd => hs d (by simp [hd])
    obtain ⟨hn', hw', hb', ha'⟩ := ih ht hnt
    obtain ⟨hp,he,hpq⟩ := hc
    have hb := interval_transfer c.p c.q h c.e hp hh he hpq
    dsimp at hb
    unfold Nonempty at hn
    have hn0 : Nonempty (transfer h c) := by
      simp only [Nonempty, transfer]
      omega
    constructor
    · intro d hd
      simp only [List.map_cons, List.mem_cons] at hd
      rcases hd with hd | hd
      · rw [hd]; exact hn0
      · exact hn' d hd
    constructor
    · simp only [List.map_cons,widths]
      apply WidthLE.cons _ hw'
      simp only [transfer]
      omega
    simp only [List.map_cons, highs, lows, totals, transfer]
    constructor <;> omega

-- The central comparison of the proof, with exact finite interval coefficients.
theorem fiber_transfer_nonempty (cs : List Coord) (A B h : Int)
    (hh : 0 <= h) (hd : h <= A-B) (ht : totals cs = A+B)
    (hg : ∀ c ∈ cs, Good h c) (hs : ∀ c ∈ cs, Nonempty c) :
    coeff (widths cs) (A-lows cs) <=
      coeff (widths (cs.map (transfer h))) (A-h-lows (cs.map (transfer h))) := by
  obtain ⟨hs',hw,hb,ha⟩ := transfer_bounds h hh cs hg hs
  have hd0 := degree_widths cs hs
  have hd1 := degree_widths (cs.map (transfer h)) hs'
  have he : degree (widths cs) - (A-lows cs) = highs cs - A := by omega
  rw [coeff_symm (widths cs) (A-lows cs), he]
  apply Nat.le_trans (coeff_mono hw (highs cs-A))
  apply coeff_center
  · omega
  · omega

theorem fiber_transfer (cs : List Coord) (A B h : Int)
    (hh : 0 <= h) (hd : h <= A-B) (ht : totals cs = A+B)
    (hg : ∀ c ∈ cs, Good h c) :
    fiber cs A <= fiber (cs.map (transfer h)) (A-h) := by
  by_cases hs : ∀ c ∈ cs, Nonempty c
  · have hs' := (transfer_bounds h hh cs hg hs).1
    have hb : cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) = true := by
      simp [List.all_eq_true, Nonempty] at hs ⊢; exact hs
    have hb' : (cs.map (transfer h)).all (fun c => decide (low c.q c.e <= high c.p c.e)) = true := by
      simp [List.all_eq_true, Nonempty] at hs' ⊢; exact hs'
    simp only [fiber, hb, hb', ite_true]
    exact fiber_transfer_nonempty cs A B h hh hd ht hg hs
  · have hb : cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) = false := by
      rw [Bool.eq_false_iff]
      simpa [List.all_eq_true, Nonempty] using hs
    simp [fiber,hb]

-- Finite sums, defined through lists so the proof requires Lean core only.
def sumF (xs : List α) (f : α -> Nat) : Nat := (xs.map f).sum

@[simp] theorem sumF_nil (f : α -> Nat) : sumF [] f = 0 := rfl
@[simp] theorem sumF_cons (a : α) (xs : List α) (f : α -> Nat) :
    sumF (a::xs) f = f a + sumF xs f := rfl

theorem sumF_congr (xs : List α) (f g : α -> Nat) (h : ∀ x ∈ xs, f x = g x) :
    sumF xs f = sumF xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih =>
    simp only [sumF_cons]
    rw [h a (by simp), ih (fun x hx => h x (by simp [hx]))]

theorem sumF_mono (xs : List α) (f g : α -> Nat) (h : ∀ x ∈ xs, f x <= g x) :
    sumF xs f <= sumF xs g := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons a xs ih =>
    simp only [sumF_cons]
    exact Nat.add_le_add (h a (by simp)) (ih (fun x hx => h x (by simp [hx])))

@[simp] theorem sumF_zero (xs : List α) : sumF xs (fun _ => 0) = 0 := by
  induction xs <;> simp [*]

theorem sumF_add (xs : List α) (f g : α -> Nat) :
    sumF xs (fun x => f x + g x) = sumF xs f + sumF xs g := by
  induction xs with
  | nil => rfl
  | cons a xs ih => simp only [sumF_cons, ih]; omega

theorem sumF_mul_left (xs : List α) (f : α -> Nat) (a : Nat) :
    sumF xs (fun x => a * f x) = a * sumF xs f := by
  induction xs <;> simp [*, Nat.mul_add]

theorem sumF_mul_right (xs : List α) (f : α -> Nat) (a : Nat) :
    sumF xs (fun x => f x * a) = sumF xs f * a := by
  induction xs <;> simp [*, Nat.add_mul]

@[simp] theorem sumF_append (xs ys : List α) (f : α -> Nat) :
    sumF (xs++ys) f = sumF xs f + sumF ys f := by
  simp [sumF, List.sum_append]

@[simp] theorem sumF_map (xs : List α) (f : α -> β) (g : β -> Nat) :
    sumF (xs.map f) g = sumF xs (fun x => g (f x)) := by
  simp [sumF, Function.comp_def]

@[simp] theorem sumF_flatMap (xs : List α) (f : α -> List β) (g : β -> Nat) :
    sumF (xs.flatMap f) g = sumF xs (fun x => sumF (f x) g) := by
  induction xs <;> simp [*]

theorem sumF_swap (xs : List α) (ys : List β) (f : α -> β -> Nat) :
    sumF xs (fun x => sumF ys (f x)) = sumF ys (fun y => sumF xs (fun x => f x y)) := by
  induction xs with
  | nil => simp
  | cons a xs ih => simp only [sumF_cons]; rw [ih, sumF_add]

theorem sumF_perm {xs ys : List α} (hp : xs.Perm ys) (f : α -> Nat) :
    sumF xs f = sumF ys f := (hp.map f).sum_nat

theorem win_sum (f : Int -> Nat) (v : Nat) (t : Int) :
    win f v t = sumF (List.range (v+1)) (fun i => f (t-↑i)) := by
  induction v with
  | zero => simp [win,sumF]
  | succ v ih =>
    rw [win,List.range_succ,sumF_append,ih]
    simp

def interval (lo hi : Int) : List Int :=
  if lo <= hi then (List.range ((hi-lo).toNat+1)).map (fun i => lo+↑i) else []

theorem mem_interval (lo hi x : Int) : x ∈ interval lo hi ↔ lo <= x ∧ x <= hi := by
  unfold interval
  split
  · rename_i h
    simp only [List.mem_map, List.mem_range]
    constructor
    · rintro ⟨i,hi0,hi1⟩
      omega
    · rintro ⟨hl,hu⟩
      exact ⟨(x-lo).toNat, by omega, by omega⟩
  · simp; omega

theorem nodup_map_inj (xs : List α) (f : α -> β) (h : ∀ a b, f a = f b -> a = b)
    (nd : xs.Nodup) : (xs.map f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.map_cons, List.nodup_cons] at nd ⊢
    constructor
    · intro hm
      obtain ⟨b,hb,he⟩ := List.mem_map.mp hm
      have hb0 := h b a he
      exact nd.1 (hb0 ▸ hb)
    · exact ih nd.2

theorem nodup_flatMap_disjoint (xs : List α) (f : α -> List β)
    (nd : xs.Nodup) (hn : ∀ x ∈ xs, (f x).Nodup)
    (hd : ∀ x ∈ xs, ∀ y ∈ xs, x ≠ y -> ∀ z ∈ f x, z ∉ f y) :
    (xs.flatMap f).Nodup := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    simp only [List.nodup_cons] at nd
    simp only [List.flatMap_cons, List.nodup_append]
    refine ⟨hn a (by simp), ih nd.2 (fun x hx => hn x (by simp [hx]))
      (fun x hx y hy => hd x (by simp [hx]) y (by simp [hy])), ?_⟩
    intro u hu v hv he
    obtain ⟨y,hy,hvy⟩ := List.mem_flatMap.mp hv
    have hne : a ≠ y := by intro h; exact nd.1 (h ▸ hy)
    exact hd a (by simp) y (by simp [hy]) hne u hu (he ▸ hvy)

theorem nodup_interval (lo hi : Int) : (interval lo hi).Nodup := by
  unfold interval
  split
  · apply nodup_map_inj _ _ (by intro a b h; omega) List.nodup_range
  · simp

-- A rectangular grid and its diagonal (fixed-sum) enumeration.
def rect (p q : Nat) : List (Int × Int) :=
  (interval 0 p).flatMap (fun x => (interval 0 q).map (fun y => (x,y)))

def diag (p q : Nat) : List (Int × Int) :=
  (interval 0 (↑p+↑q)).flatMap (fun e =>
    (interval (low q e) (high p e)).map (fun x => (x,e-x)))

theorem mem_rect (p q : Nat) (z : Int × Int) :
    z ∈ rect p q ↔ 0 <= z.1 ∧ z.1 <= p ∧ 0 <= z.2 ∧ z.2 <= q := by
  rcases z with ⟨x,y⟩
  simp only [rect,List.mem_flatMap,List.mem_map,mem_interval,Prod.mk.injEq]
  constructor
  · rintro ⟨a,ha,b,hb,h0,h1⟩
    omega
  · rintro ⟨hx,hx',hy,hy'⟩
    exact ⟨x,⟨hx,hx'⟩,y,⟨hy,hy'⟩,rfl,rfl⟩

theorem mem_diag (p q : Nat) (z : Int × Int) :
    z ∈ diag p q ↔ 0 <= z.1 ∧ z.1 <= p ∧ 0 <= z.2 ∧ z.2 <= q := by
  rcases z with ⟨x,y⟩
  simp only [diag,List.mem_flatMap,List.mem_map,mem_interval,Prod.mk.injEq]
  unfold low high
  constructor
  · rintro ⟨e,he,a,ha,h0,h1⟩
    omega
  · rintro ⟨hx,hxp,hy,hyq⟩
    exact ⟨x+y,⟨by omega,by omega⟩,x,⟨by omega,by omega⟩,rfl,by omega⟩

theorem nodup_rect (p q : Nat) : (rect p q).Nodup := by
  unfold rect
  apply nodup_flatMap_disjoint _ _ (nodup_interval _ _)
  · intro x _
    apply nodup_map_inj _ _ (by intro a b h; exact (Prod.mk.inj h).2) (nodup_interval _ _)
  · intro x _ y _ hne z hz hzy
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hz
    obtain ⟨b,hb,hf⟩ := List.mem_map.mp hzy
    exact hne (Prod.mk.inj (he.trans hf.symm)).1

theorem nodup_diag (p q : Nat) : (diag p q).Nodup := by
  unfold diag
  apply nodup_flatMap_disjoint _ _ (nodup_interval _ _)
  · intro e _
    apply nodup_map_inj _ _ (by intro a b h; exact (Prod.mk.inj h).1) (nodup_interval _ _)
  · intro e _ f _ hne z hz hzf
    obtain ⟨a,ha,he⟩ := List.mem_map.mp hz
    obtain ⟨b,hb,hf⟩ := List.mem_map.mp hzf
    obtain ⟨h0,h1⟩ := Prod.mk.inj (he.trans hf.symm)
    exact hne (by omega)

theorem diag_perm_rect (p q : Nat) : (diag p q).Perm (rect p q) :=
  (List.perm_ext_iff_of_nodup (nodup_diag p q) (nodup_rect p q)).2
    (fun z => (mem_diag p q z).trans (mem_rect p q z).symm)

theorem interval_sum_win (f : Int -> Nat) (lo hi t : Int) (h : lo <= hi) :
    sumF (interval lo hi) (fun x => f (t-x)) = win f (hi-lo).toNat (t-lo) := by
  rw [win_sum]
  simp only [interval,h,ite_true,sumF_map]
  apply sumF_congr
  intro i _
  congr 1
  omega

theorem sum_interval_zero (f : Int -> Nat) (p : Nat) (A : Int) :
    sumF (interval 0 p) (fun x => f (A-x)) = win f p A := by
  have h := interval_sum_win f 0 p A (by omega)
  simpa using h

theorem fiber_cons (c : Coord) (cs : List Coord) (A : Int) :
    fiber (c::cs) A =
      sumF (interval (low c.q c.e) (high c.p c.e)) (fun x => fiber cs (A-x)) := by
  by_cases hc : low c.q c.e <= high c.p c.e
  · by_cases hs : cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) = true
    · simp only [fiber,List.all_cons,hc,decide_true,hs,Bool.true_and,ite_true,widths,lows,coeff]
      rw [interval_sum_win (fun t => coeff (widths cs) (t-lows cs)) _ _ A hc]
      have he : A-(low c.q c.e+lows cs) = A-low c.q c.e-lows cs := by omega
      rw [he]
      -- Shifting the coefficient argument can be performed inside the window.
      rw [win_sum,win_sum]
      apply sumF_congr
      intro i _
      congr 1
      omega
    · have hsf : cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) = false := Bool.eq_false_iff.mpr hs
      simp [fiber,hsf]
  · simp [fiber,interval,hc]

def coordLists : List (Nat × Nat) -> List (List Coord)
  | [] => [[]]
  | (p,q)::ps => (interval 0 (↑p+↑q)).flatMap (fun e =>
      (coordLists ps).map (fun cs => (⟨↑p,↑q,e⟩ : Coord)::cs))

def agg (ps : List (Nat × Nat)) (A B : Int) : Nat :=
  sumF (coordLists ps) (fun cs => if totals cs = A+B then fiber cs A else 0)

-- Grouping by the coordinatewise sums is exactly the original rectangular pair count.
theorem agg_cons (p q : Nat) (ps : List (Nat × Nat)) (A B : Int) :
    agg ((p,q)::ps) A B =
      sumF (rect p q) (fun z => agg ps (A-z.1) (B-z.2)) := by
  simp only [agg,coordLists,sumF_flatMap,sumF_map,totals,fiber_cons]
  -- Replace the sum over the rectangle by the diagonal enumeration.
  rw [← sumF_perm (diag_perm_rect p q)]
  simp only [diag,sumF_flatMap,sumF_map]
  apply sumF_congr
  intro e _
  let is := interval (low q e) (high p e)
  change sumF (coordLists ps) (fun cs => if e + totals cs = A+B then sumF is (fun x => fiber cs (A-x)) else 0) = _
  calc
    _ = sumF (coordLists ps) (fun cs => sumF is (fun x => if e+totals cs=A+B then fiber cs (A-x) else 0)) := by
      apply sumF_congr
      intro cs _
      split <;> simp [*]
    _ = sumF is (fun x => sumF (coordLists ps) (fun cs => if e+totals cs=A+B then fiber cs (A-x) else 0)) := sumF_swap _ _ _
    _ = _ := by
      apply sumF_congr
      intro x _
      apply sumF_congr
      intro cs _
      have he : (e+totals cs=A+B) ↔ (totals cs=(A-x)+(B-(e-x))) := by omega
      simp only [he]

theorem agg_eq_product (ps : List (Nat × Nat)) (A B : Int) :
    agg ps A B = coeff (ps.map Prod.fst) A * coeff (ps.map Prod.snd) B := by
  induction ps generalizing A B with
  | nil =>
    simp only [agg,coordLists,sumF_cons,sumF_nil,Nat.add_zero,totals,fiber,List.all_nil,ite_true,widths,lows,Int.sub_zero,List.map_nil,coeff]
    by_cases hA : A=0 <;> by_cases hB : B=0 <;> simp [hA,hB] <;> omega
  | cons pq ps ih =>
    rcases pq with ⟨p,q⟩
    rw [agg_cons]
    simp only [rect,sumF_flatMap,sumF_map,List.map_cons,coeff]
    calc
      _ = sumF (interval 0 p) (fun x => sumF (interval 0 q) (fun y => coeff (ps.map Prod.fst) (A-x) * coeff (ps.map Prod.snd) (B-y))) := by
        apply sumF_congr
        intro x _
        apply sumF_congr
        intro y _
        exact ih _ _
      _ = sumF (interval 0 p) (fun x => coeff (ps.map Prod.fst) (A-x) * win (coeff (ps.map Prod.snd)) q B) := by
        apply sumF_congr
        intro x _
        rw [sumF_mul_left,sum_interval_zero]
      _ = _ := by rw [sumF_mul_right,sum_interval_zero]

def transferCaps (h : Nat) (pq : Nat × Nat) : Nat × Nat := (pq.1+h,pq.2-h)

theorem coordLists_transfer (ps : List (Nat × Nat)) (h : Nat)
    (hg : ∀ pq ∈ ps, pq.1+h <= pq.2) :
    coordLists (ps.map (transferCaps h)) = (coordLists ps).map (fun cs => cs.map (transfer h)) := by
  induction ps with
  | nil => rfl
  | cons pq ps ih =>
    rcases pq with ⟨p,q⟩
    have hpq := hg (p,q) (by simp)
    have htail : ∀ pq ∈ ps, pq.1+h <= pq.2 := fun pq hp => hg pq (by simp [hp])
    simp only [List.map_cons,transferCaps,coordLists,List.map_flatMap,List.map_map,Function.comp_def]
    rw [ih htail]
    have he : (↑(p+h) : Int) + ↑(q-h) = ↑p+↑q := by omega
    rw [he]
    congr 1
    funext e
    simp only [List.map_map,Function.comp_def,List.map_cons,transfer]
    congr 1
    funext cs
    have h1 : (↑(p+h) : Int) = ↑p+↑h := by omega
    have h2 : (↑(q-h) : Int) = ↑q-↑h := by omega
    simp [h1,h2]

theorem coordLists_good (ps : List (Nat × Nat)) (h : Nat)
    (hg : ∀ pq ∈ ps, pq.1+h <= pq.2) :
    ∀ cs ∈ coordLists ps, ∀ c ∈ cs, Good h c := by
  induction ps with
  | nil => intro cs hc; simp [coordLists] at hc; subst cs; simp
  | cons pq ps ih =>
    rcases pq with ⟨p,q⟩
    intro cs hcs c hc
    simp only [coordLists,List.mem_flatMap,List.mem_map] at hcs
    obtain ⟨e,he,ds,hd,heq⟩ := hcs
    rw [← heq] at hc
    simp only [List.mem_cons] at hc
    rcases hc with rfl | hc
    · have hpq := hg (p,q) (by simp)
      have he0 := (mem_interval 0 (↑p+↑q) e).1 he
      simp only [Good]
      omega
    · exact ih (fun pq hp => hg pq (by simp [hp])) ds hd c hc

theorem totals_transfer (cs : List Coord) (h : Int) : totals (cs.map (transfer h)) = totals cs := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [totals,transfer,ih]

-- Fully aggregated cap transfer: the product of two coefficient counts.
theorem cap_transfer (ps : List (Nat × Nat)) (h : Nat) (A B : Int)
    (hg : ∀ pq ∈ ps, pq.1+h <= pq.2) (hd : (↑h : Int) <= A-B) :
    coeff (ps.map Prod.fst) A * coeff (ps.map Prod.snd) B <=
      coeff ((ps.map (transferCaps h)).map Prod.fst) (A-h) *
      coeff ((ps.map (transferCaps h)).map Prod.snd) (B+h) := by
  rw [← agg_eq_product, ← agg_eq_product]
  simp only [agg,coordLists_transfer ps h hg,sumF_map,totals_transfer]
  apply sumF_mono
  intro cs hc
  have he : A-↑h+(B+↑h) = A+B := by omega
  rw [he]
  split
  · rename_i ht
    exact fiber_transfer cs A B h (by omega) hd ht (coordLists_good ps h hg cs hc)
  · exact Nat.le_refl _

-- Partition by the first occurrence of the maximum.
def firstCaps (m t k : Nat) : List Nat :=
  (List.range m).map (fun i => if i<t then k-1 else k)

def firstCount (m k : Nat) (S : Int) : Nat :=
  sumF (List.range (m+1)) (fun t => coeff (firstCaps m t k) (S-↑k))

def pairedCaps (m t u k : Nat) : List (Nat × Nat) :=
  (List.range m).map (fun i =>
    (if i<t then (k-1)-1 else k-1, if i<u then (k+1)-1 else k+1))

theorem first_cross (m t u k : Nat) (S : Int) (hk : 2 <= k) :
    coeff (firstCaps m t (k-1)) (S-↑(k-1)) * coeff (firstCaps m u (k+1)) (S-↑(k+1)) <=
      coeff (firstCaps m t k) (S-↑k) * coeff (firstCaps m u k) (S-↑k) := by
  let ps := pairedCaps m t u k
  have hg : ∀ pq ∈ ps, pq.1+1 <= pq.2 := by
    intro pq hpq
    obtain ⟨i,hi,he⟩ := List.mem_map.mp hpq
    rw [← he]
    dsimp
    split <;> split <;> omega
  have h := cap_transfer ps 1 (S-↑(k-1)) (S-↑(k+1)) hg (by omega)
  have hp : ps.map Prod.fst = firstCaps m t (k-1) := by
    simp [ps,pairedCaps,firstCaps,Function.comp_def]
  have hq : ps.map Prod.snd = firstCaps m u (k+1) := by
    simp [ps,pairedCaps,firstCaps,Function.comp_def]
  have hp' : (ps.map (transferCaps 1)).map Prod.fst = firstCaps m t k := by
    simp only [ps,pairedCaps,firstCaps,List.map_map,Function.comp_def,transferCaps]
    apply List.map_congr_left
    intro i _
    split <;> omega
  have hq' : (ps.map (transferCaps 1)).map Prod.snd = firstCaps m u k := by
    simp only [ps,pairedCaps,firstCaps,List.map_map,Function.comp_def,transferCaps]
    apply List.map_congr_left
    intro i _
    split <;> omega
  rw [hp,hq,hp',hq'] at h
  have hA : S-(↑(k-1):Int)-↑(1:Nat) = S-↑k := by omega
  have hB : S-(↑(k+1):Int)+↑(1:Nat) = S-↑k := by omega
  rw [hA,hB] at h
  exact h

theorem sumF_product (xs : List α) (ys : List β) (f : α -> Nat) (g : β -> Nat) :
    sumF xs f * sumF ys g = sumF xs (fun x => sumF ys (fun y => f x * g y)) := by
  simp only [sumF_mul_left,sumF_mul_right]

theorem firstCount_lc (m k : Nat) (S : Int) (hk : 2 <= k) :
    firstCount m (k-1) S * firstCount m (k+1) S <= firstCount m k S * firstCount m k S := by
  simp only [firstCount,sumF_product]
  apply sumF_mono
  intro t _
  apply sumF_mono
  intro u _
  exact first_cross m t u k S hk

theorem firstCaps_zero (m k : Nat) : firstCaps m 0 k = List.replicate m k := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [firstCaps,List.range_succ_eq_map,List.map_cons,List.map_map,Function.comp_def,Nat.not_lt_zero,ite_false,List.replicate_succ]
    congr 1

theorem firstCaps_succ (m t k : Nat) :
    firstCaps (m+1) (t+1) k = (k-1)::firstCaps m t k := by
  simp [firstCaps,List.range_succ_eq_map,Function.comp_def]

theorem win_add (f g : Int -> Nat) (v : Nat) (S : Int) :
    win (fun t => f t + g t) v S = win f v S + win g v S := by
  simp only [win_sum,sumF_add]

theorem win_sumF (xs : List α) (f : α -> Int -> Nat) (v : Nat) (S : Int) :
    win (fun t => sumF xs (fun x => f x t)) v S = sumF xs (fun x => win (f x) v S) := by
  rw [win_sum]
  calc
    _ = sumF xs (fun x => sumF (List.range (v+1)) (fun i => f x (S-↑i))) := sumF_swap _ _ _
    _ = _ := by
      apply sumF_congr
      intro x _
      rw [win_sum]

theorem firstCount_zero (k : Nat) (S : Int) :
    firstCount 0 k S = coeff [] (S-↑k) := by simp [firstCount,firstCaps,sumF]

theorem firstCount_succ (m k : Nat) (S : Int) :
    firstCount (m+1) k S =
      coeff (List.replicate (m+1) k) (S-↑k) + win (firstCount m k) (k-1) S := by
  change sumF (List.range ((m+1)+1)) (fun t => coeff (firstCaps (m+1) t k) (S-↑k)) = _
  rw [@List.range_succ_eq_map (m+1),sumF_cons,sumF_map,firstCaps_zero]
  simp only [firstCaps_succ,coeff]
  congr 1
  have hw : win (firstCount m k) (k-1) S =
      sumF (List.range (m+1)) (fun t => win (fun s => coeff (firstCaps m t k) (s-↑k)) (k-1) S) := by
    unfold firstCount
    exact win_sumF _ _ _ _
  rw [hw]
  apply sumF_congr
  intro t _
  rw [win_sum,win_sum]
  apply sumF_congr
  intro i _
  congr 1
  omega

theorem win_last (f : Int -> Nat) (k : Nat) (S : Int) (hk : 1 <= k) :
    win f k S = win f (k-1) S + f (S-↑k) := by
  cases k with
  | zero => omega
  | succ k => simp [win]

-- Exact first-maximum count identity: upper capped count is lower plus shell.
theorem capped_decomposition (m k : Nat) (S : Int) (hk : 1 <= k) :
    coeff (List.replicate (m+1) k) S =
      coeff (List.replicate (m+1) (k-1)) S + firstCount m k S := by
  induction m generalizing S with
  | zero =>
    simp only [List.replicate_succ,List.replicate_zero,coeff]
    rw [firstCount_zero,win_last _ k S hk]
    rfl
  | succ m ih =>
    rw [firstCount_succ]
    simp only [List.replicate_succ,coeff]
    let f := coeff (List.replicate (m+1) k)
    let g := coeff (List.replicate (m+1) (k-1))
    change win f k S = win g (k-1) S + (f (S-↑k) + win (firstCount m k) (k-1) S)
    rw [win_last f k S hk]
    have he : f = (fun t => g t + firstCount m k t) := by
      funext t
      exact ih t
    have hw : win f (k-1) S = win g (k-1) S + win (firstCount m k) (k-1) S := by
      rw [he,win_add]
    rw [hw]
    omega

-- A literal difference of capped composition counts, including the zero maximum.
def maxCount (n k : Nat) (S : Int) : Nat :=
  if k=0 then coeff (List.replicate n 0) S
  else coeff (List.replicate n k) S - coeff (List.replicate n (k-1)) S

theorem maxCount_eq_first (m k : Nat) (S : Int) (hk : 1 <= k) :
    maxCount (m+1) k S = firstCount m k S := by
  have he := capped_decomposition m k S hk
  simp only [maxCount,show k≠0 by omega,ite_false]
  omega

theorem coeff_zero_caps (n : Nat) (S : Int) :
    coeff (List.replicate n 0) S = if S=0 then 1 else 0 := by
  induction n with
  | zero => rfl
  | succ n ih => exact ih

theorem coeff_at_zero (caps : List Nat) : coeff caps 0 = 1 := by
  -- Count of the all-zero vector. Establish the negative-support bound first.
  have hn : ∀ (cs : List Nat) (t : Int), t<0 -> coeff cs t=0 := by
    intro cs
    induction cs with
    | nil => intro t ht; simp [coeff,show t≠0 by omega]
    | cons c cs ih =>
      intro t ht
      simp only [coeff,win_sum]
      calc
        _ = sumF (List.range (c+1)) (fun _ => 0) := by
          apply sumF_congr
          intro i _
          exact ih _ (by omega)
        _ = 0 := sumF_zero _
  induction caps with
  | nil => simp [coeff]
  | cons c cs ih =>
    simp only [coeff]
    induction c with
    | zero => exact ih
    | succ c hc =>
      simp only [win,hc]
      rw [hn _ _ (by omega)]

theorem maxCount_lc (n k : Nat) (S : Int) (hn : 1 <= n) (hk : 1 <= k) :
    maxCount n (k-1) S * maxCount n (k+1) S <= maxCount n k S * maxCount n k S := by
  cases n with
  | zero => omega
  | succ m =>
    by_cases h : 2 <= k
    · rw [maxCount_eq_first _ _ _ (by omega),maxCount_eq_first _ _ _ (by omega),maxCount_eq_first _ _ _ hk]
      exact firstCount_lc m k S h
    · have h1 : k=1 := by omega
      subst k
      by_cases hS : S=0
      · subst S
        simp [maxCount,coeff_at_zero]
      · simp [maxCount,coeff_zero_caps,hS]

#print axioms maxCount_lc
#print axioms cap_transfer
#print axioms capped_decomposition

-- Explicit enumeration verifies that the coefficient recurrence is the literal count.
def boundedVectors : List Nat -> List (List Int)
  | [] => [[]]
  | c::cs => (interval 0 c).flatMap (fun x => (boundedVectors cs).map (fun xs => x::xs))

theorem boundedVectors_nodup (cs : List Nat) : (boundedVectors cs).Nodup := by
  induction cs with
  | nil => simp [boundedVectors]
  | cons c cs ih =>
    unfold boundedVectors
    apply nodup_flatMap_disjoint _ _ (nodup_interval _ _)
    · intro x _
      apply nodup_map_inj _ _ (by intro a b h; exact (List.cons.inj h).2) ih
    · intro x _ y _ hne z hz hzy
      obtain ⟨a,ha,he⟩ := List.mem_map.mp hz
      obtain ⟨b,hb,hf⟩ := List.mem_map.mp hzy
      exact hne (List.cons.inj (he.trans hf.symm)).1

def Bounded : List Nat -> List Int -> Prop
  | [], [] => True
  | c::cs, x::xs => 0 <= x ∧ x <= c ∧ Bounded cs xs
  | _, _ => False

theorem mem_boundedVectors (cs : List Nat) (xs : List Int) :
    xs ∈ boundedVectors cs ↔ Bounded cs xs := by
  induction cs generalizing xs with
  | nil => cases xs <;> simp [boundedVectors,Bounded]
  | cons c cs ih =>
    cases xs with
    | nil => simp [boundedVectors,Bounded]
    | cons x xs =>
      simp only [boundedVectors,List.mem_flatMap,List.mem_map,mem_interval,List.cons.injEq,Bounded]
      constructor
      · rintro ⟨y,hy,ys,hys,he,hes⟩
        subst y; subst ys
        exact ⟨hy.1,hy.2,(ih xs).1 hys⟩
      · rintro ⟨h0,h1,hs⟩
        exact ⟨x,⟨h0,h1⟩,xs,(ih xs).2 hs,rfl,rfl⟩

theorem sumF_indicator (xs : List α) (p : α -> Bool) :
    sumF xs (fun x => if p x then 1 else 0) = xs.countP p := by
  induction xs with
  | nil => simp
  | cons x xs ih => simp only [sumF_cons,List.countP_cons,ih]; omega

theorem coeff_literal (cs : List Nat) (S : Int) :
    coeff cs S = (boundedVectors cs).countP (fun xs => xs.sum == S) := by
  induction cs generalizing S with
  | nil => simp [coeff,boundedVectors,List.countP_cons]; split <;> simp_all <;> omega
  | cons c cs ih =>
    simp only [coeff,boundedVectors,List.countP_flatMap]
    rw [← sum_interval_zero]
    change sumF (interval 0 c) (fun x => coeff cs (S-x)) = sumF (interval 0 c) _
    apply sumF_congr
    intro x _
    rw [ih]
    simp only [Function.comp_apply,List.countP_map,List.sum_cons]
    apply List.countP_congr
    intro ys _
    simp
    omega

theorem coeff_support (cs : List Nat) (S : Int) (hp : 0 < coeff cs S) :
    0 <= S ∧ S <= degree cs := by
  induction cs generalizing S with
  | nil => simp only [coeff,degree] at hp ⊢; split at hp <;> omega
  | cons c cs ih =>
    simp only [coeff,win_sum] at hp
    have hx : ∃ x ∈ List.range (c+1), 0 < coeff cs (S-↑x) := by
      by_cases hn : ∃ x ∈ List.range (c+1), 0 < coeff cs (S-↑x)
      · exact hn
      exfalso
      have he : sumF (List.range (c+1)) (fun x => coeff cs (S-↑x)) = 0 := by
        calc
          _ = sumF (List.range (c+1)) (fun _ => 0) := by
            apply sumF_congr
            intro x hx
            by_cases hz : coeff cs (S-↑x)=0
            · exact hz
            · exact False.elim (hn ⟨x,hx,by omega⟩)
          _ = 0 := sumF_zero _
      omega
    obtain ⟨x,hx,hx0⟩ := hx
    have hh := ih (S-↑x) hx0
    have hx1 := List.mem_range.mp hx
    simp only [degree]
    omega

theorem coeff_negative (cs : List Nat) (S : Int) (h : S<0) : coeff cs S=0 := by
  by_cases hn : coeff cs S=0
  · exact hn
  have hp := coeff_support cs S (by omega)
  omega

theorem degree_replicate (n k : Nat) : degree (List.replicate n k) = (↑n : Int)*↑k := by
  induction n with
  | zero => simp [degree]
  | succ n ih =>
    simp only [List.replicate_succ,degree,ih,Int.natCast_succ]
    rw [Int.add_mul,Int.one_mul]

-- If one summand improves strictly and all others weakly, the total improves strictly.
theorem sumF_strict (xs : List α) (f g : α -> Nat) (h : ∀ x ∈ xs, f x <= g x)
    (w : α) (hw : w∈xs) (hs : f w < g w) : sumF xs f < sumF xs g := by
  induction xs with
  | nil => simp at hw
  | cons a xs ih =>
    simp only [sumF_cons]
    have ht : ∀ x ∈ xs, f x <= g x := fun x hx => h x (by simp [hx])
    simp only [List.mem_cons] at hw
    rcases hw with rfl | hw
    · have htail := sumF_mono xs f g ht
      omega
    · have htail := ih ht hw
      have ha := h a (by simp)
      omega

theorem bounded_replicate (n k : Nat) (xs : List Int) :
    Bounded (List.replicate n k) xs ↔ xs.length=n ∧ ∀ x∈xs, 0<=x ∧ x<=k := by
  induction n generalizing xs with
  | zero => cases xs <;> simp [Bounded]
  | succ n ih =>
    cases xs with
    | nil => simp [Bounded]
    | cons x xs =>
      simp only [List.replicate_succ,Bounded,ih,List.length_cons,Nat.add_right_cancel_iff,List.mem_cons]
      constructor
      · rintro ⟨h0,h1,hlen,ht⟩
        refine ⟨hlen,?_⟩
        intro y hy
        rcases hy with rfl | hy
        · exact ⟨h0,h1⟩
        · exact ht y hy
      · rintro ⟨hlen,ht⟩
        have hx := ht x (Or.inl rfl)
        exact ⟨hx.1,hx.2,hlen,fun y hy => ht y (Or.inr hy)⟩

def hasMax (k : Nat) (xs : List Int) : Bool := xs.any (fun x => x == ↑k)

def literalMax (n k : Nat) (S : Int) : Nat :=
  (boundedVectors (List.replicate n k)).countP (fun xs => (xs.sum == S) && hasMax k xs)

theorem lower_caps_perm (n k : Nat) (hk : 1 <= k) :
    (boundedVectors (List.replicate n (k-1))).Perm
      ((boundedVectors (List.replicate n k)).filter (fun xs => !hasMax k xs)) := by
  apply (List.perm_ext_iff_of_nodup (boundedVectors_nodup _) (List.Nodup.sublist List.filter_sublist (boundedVectors_nodup _))).2
  intro xs
  simp only [List.mem_filter,mem_boundedVectors,bounded_replicate,hasMax,Bool.not_eq_true',List.any_eq_false,beq_iff_eq]
  constructor
  · rintro ⟨hlen,hall⟩
    refine ⟨⟨hlen,?_⟩,?_⟩
    · intro x hx
      obtain ⟨h0,h1⟩ := hall x hx
      exact ⟨h0,by omega⟩
    · intro x hx
      obtain ⟨h0,h1⟩ := hall x hx
      omega
  · rintro ⟨⟨hlen,hall⟩,hn⟩
    refine ⟨hlen,?_⟩
    intro x hx
    obtain ⟨h0,h1⟩ := hall x hx
    have he := hn x hx
    exact ⟨h0,by omega⟩

theorem maxCount_literal (n k : Nat) (S : Int) (hn : 1 <= n) :
    maxCount n k S = literalMax n k S := by
  by_cases hk : k=0
  · subst k
    simp only [maxCount,ite_true,coeff_literal,literalMax]
    apply List.countP_congr
    intro xs hx
    have hb := (mem_boundedVectors _ _).1 hx
    obtain ⟨hlen,hall⟩ := (bounded_replicate n 0 xs).1 hb
    have hm : hasMax 0 xs = true := by
      cases xs with
      | nil => simp at hlen; omega
      | cons x xs =>
        have hx0 := hall x (by simp)
        have he : x=0 := by omega
        simp [hasMax,he]
    simp [hm]
  · have hk1 : 1<=k := by omega
    simp only [maxCount,hk,ite_false,coeff_literal,literalMax]
    let xs := boundedVectors (List.replicate n k)
    let p : List Int -> Bool := fun x => x.sum == S
    let q : List Int -> Bool := hasMax k
    have hsplit := List.countP_eq_countP_filter_add xs p q
    have hlow := (lower_caps_perm n k hk1).countP_eq p
    have hhigh : (xs.filter q).countP p = xs.countP (fun x => p x && q x) := by
      rw [List.countP_filter]
    change xs.countP p - (boundedVectors (List.replicate n (k-1))).countP p = xs.countP (fun x => p x && q x)
    rw [hlow]
    change xs.countP p - (xs.filter fun x => !q x).countP p = xs.countP (fun x => p x && q x)
    omega

-- The literal enumeration theorem has no hidden count or maximum axiom.
theorem literalMax_lc (n k : Nat) (S : Int) (hn : 1<=n) (hk : 1<=k) :
    literalMax n (k-1) S * literalMax n (k+1) S <= literalMax n k S * literalMax n k S := by
  simp only [← maxCount_literal n _ S hn]
  exact maxCount_lc n k S hn hk

#print axioms literalMax_lc

-- A two-coordinate strict witness, with the remaining coordinates at extremes.
theorem witness_params (m k T : Nat) (hm : 2<=m) (hk : 1<=k)
    (hT : 1<=T) (hTm : T<m*k) :
    ∃ s v : Nat, 1<=s ∧ s<2*k ∧ v<=m-2 ∧ T=s+v*k := by
  induction m generalizing T with
  | zero => omega
  | succ m ih =>
    by_cases h : T<2*k
    · exact ⟨T,0,hT,h,by omega,by simp⟩
    · have hm2 : 2<=m := by
        by_cases hm1 : m=1
        · subst m; simp [Nat.succ_mul] at hTm; omega
        · omega
      have hT1 : 1<=T-k := by omega
      have hTm1 : T-k<m*k := by rw [Nat.succ_mul] at hTm; omega
      obtain ⟨s,v,hs,hs',hv,he⟩ := ih (T-k) hm2 hT1 hTm1
      refine ⟨s,v+1,hs,hs',by omega,?_⟩
      rw [Nat.add_mul,Nat.one_mul]
      omega

theorem uniform_coords_mem (m p q : Nat) (cs : List Coord) :
    cs ∈ coordLists (List.replicate m (p,q)) ↔
    cs.length=m ∧ ∀ c∈cs, c.p=↑p ∧ c.q=↑q ∧ 0<=c.e ∧ c.e<=↑p+↑q := by
  induction m generalizing cs with
  | zero => cases cs <;> simp [coordLists]
  | succ m ih =>
    cases cs with
    | nil => simp [List.replicate_succ,coordLists,List.mem_flatMap,List.mem_map]
    | cons c cs =>
      simp only [List.replicate_succ,coordLists,List.mem_flatMap,List.mem_map,mem_interval,List.cons.injEq,ih,List.length_cons,Nat.add_right_cancel_iff,List.mem_cons]
      constructor
      · rintro ⟨e,he,ds,⟨hlen,hd⟩,h0,h1⟩
        subst ds
        refine ⟨hlen,?_⟩
        intro d hd0
        rcases hd0 with rfl | hd0
        · rw [← h0]; exact ⟨rfl,rfl,he.1,he.2⟩
        · exact hd d hd0
      · rintro ⟨hlen,hall⟩
        obtain ⟨hp,hq,he,he'⟩ := hall c (Or.inl rfl)
        refine ⟨c.e,⟨he,he'⟩,cs,⟨hlen,fun d hd => hall d (Or.inr hd)⟩,?_,rfl⟩
        cases c
        simp_all

def uc (k : Nat) (e : Int) : Coord := ⟨(↑k : Int)-1,↑k+1,e⟩
def ec (k : Nat) (e : Int) : Coord := ⟨↑k,↑k,e⟩

def witnessCoords (k s v z : Nat) : List Coord :=
  uc k s :: uc k s :: (List.replicate v (uc k (2*↑k)) ++ List.replicate z (uc k 0))

theorem totals_append (cs ds : List Coord) : totals (cs++ds) = totals cs + totals ds := by
  induction cs with
  | nil => simp [totals]
  | cons c cs ih => simp only [List.cons_append,totals,ih]; omega

theorem totals_replicate (n : Nat) (c : Coord) : totals (List.replicate n c) = (↑n : Int)*c.e := by
  induction n with
  | zero => simp [totals]
  | succ n ih => simp only [List.replicate_succ,totals,ih,Int.natCast_succ]; rw [Int.add_mul,Int.one_mul]; omega

theorem witness_totals (k s v z T : Nat) (he : T=s+v*k) :
    totals (witnessCoords k s v z) = 2*↑T := by
  simp only [witnessCoords,totals,totals_append,totals_replicate,uc,Int.mul_zero]
  rw [he,Int.natCast_add,Int.natCast_mul]
  rw [Int.mul_add,Int.mul_left_comm (↑v : Int) 2 ↑k]
  omega

theorem witness_mem (m k s v z : Nat) (hk : 1<=k) (hs : 1<=s) (hs' : s<2*k)
    (hm : m=2+v+z) : witnessCoords k s v z ∈ coordLists (List.replicate m (k-1,k+1)) := by
  apply (uniform_coords_mem m (k-1) (k+1) _).2
  constructor
  · simp [witnessCoords]; omega
  · intro c hc
    simp only [witnessCoords,List.mem_cons,List.mem_append,List.mem_replicate] at hc
    rcases hc with rfl | rfl | ⟨_,rfl⟩ | ⟨_,rfl⟩ <;> simp only [uc] <;> omega

theorem transfer_uc (k : Nat) (e : Int) : transfer 1 (uc k e) = ec k e := by
  simp [transfer,uc,ec]

theorem witness_transfer (k s v z : Nat) :
    (witnessCoords k s v z).map (transfer 1) =
      ec k s :: ec k s :: (List.replicate v (ec k (2*↑k)) ++ List.replicate z (ec k 0)) := by
  simp [witnessCoords,transfer_uc,List.map_replicate]

theorem equal_interval (k : Nat) (e : Int) (he : 0<=e) (he' : e<=2*↑k) :
    Nonempty (ec k e) ∧
      low (ec k e).q e + high (ec k e).p e = e ∧
      high (ec k e).p e - low (ec k e).q e = min e (2*↑k-e) := by
  simp only [Nonempty,ec,low,high]
  omega

theorem widths_append (cs ds : List Coord) : widths (cs++ds) = widths cs ++ widths ds := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [widths,ih]

theorem widths_replicate (n : Nat) (c : Coord) :
    widths (List.replicate n c) = List.replicate n (high c.p c.e-low c.q c.e).toNat := by
  induction n with
  | zero => rfl
  | succ n ih => simp only [List.replicate_succ,widths,ih]

theorem replicate_append (n m : Nat) (a : α) :
    List.replicate n a ++ List.replicate m a = List.replicate (n+m) a := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.replicate_succ,ih,Nat.succ_add]

def witnessWidth (k s : Nat) : Nat := (min (↑s : Int) (2*↑k-↑s)).toNat

theorem witness_widths (k s v z : Nat) (hs : s<2*k) :
    widths ((witnessCoords k s v z).map (transfer 1)) =
      witnessWidth k s :: witnessWidth k s :: List.replicate (v+z) 0 := by
  rw [witness_transfer]
  simp only [widths,widths_append,widths_replicate]
  have hs0 := (equal_interval k s (by omega) (by omega)).2.2
  have hz0 := (equal_interval k 0 (by omega) (by omega)).2.2
  have hf0 := (equal_interval k (2*↑k) (by omega) (by omega)).2.2
  simp only [ec] at hs0 hz0 hf0 ⊢
  rw [hs0,hz0,hf0]
  have hz : min (0:Int) (2*↑k-0) = 0 := by omega
  have hf : min (2*↑k:Int) (2*↑k-2*↑k) = 0 := by omega
  rw [hz,hf]
  simp [witnessWidth,replicate_append]

theorem equal_coords_center (cs : List Coord)
    (he : ∀ c∈cs, low c.q c.e + high c.p c.e = c.e) :
    lows cs + highs cs = totals cs := by
  induction cs with
  | nil => simp [lows,highs,totals]
  | cons c cs ih =>
    have h0 := he c (by simp)
    have ht := ih (fun d hd => he d (by simp [hd]))
    simp only [lows,highs,totals]
    omega

theorem witness_right_info (k s v z T : Nat) (hs : s<2*k) (he : T=s+v*k) :
    let cs := (witnessCoords k s v z).map (transfer 1)
    (∀ c∈cs, Nonempty c) ∧
    (↑T : Int)-lows cs = ↑(witnessWidth k s) := by
  dsimp
  have hboth : ∀ c∈(witnessCoords k s v z).map (transfer 1),
      Nonempty c ∧ low c.q c.e + high c.p c.e = c.e := by
    rw [witness_transfer]
    intro c hc
    simp only [List.mem_cons,List.mem_append,List.mem_replicate] at hc
    rcases hc with rfl | rfl | ⟨_,rfl⟩ | ⟨_,rfl⟩
    · exact ⟨(equal_interval k s (by omega) (by omega)).1,(equal_interval k s (by omega) (by omega)).2.1⟩
    · exact ⟨(equal_interval k s (by omega) (by omega)).1,(equal_interval k s (by omega) (by omega)).2.1⟩
    · exact ⟨(equal_interval k (2*↑k) (by omega) (by omega)).1,(equal_interval k (2*↑k) (by omega) (by omega)).2.1⟩
    · exact ⟨(equal_interval k 0 (by omega) (by omega)).1,(equal_interval k 0 (by omega) (by omega)).2.1⟩
  have hn : ∀ c∈(witnessCoords k s v z).map (transfer 1), Nonempty c := fun c hc => (hboth c hc).1
  refine ⟨hn,?_⟩
  have hc := equal_coords_center _ (fun c hc => (hboth c hc).2)
  have ht := totals_transfer (witnessCoords k s v z) 1
  rw [witness_totals k s v z T he] at ht
  have hd := degree_widths _ hn
  rw [witness_widths k s v z hs] at hd
  simp only [degree,degree_replicate,Int.mul_zero,Int.zero_add] at hd
  omega

theorem coeff_single (w : Nat) (t : Int) :
    coeff [w] t = if 0<=t ∧ t<=↑w then 1 else 0 := by
  induction w with
  | zero =>
    change (if t=0 then 1 else 0) = _
    split <;> split <;> omega
  | succ w ih =>
    change coeff [w] t + coeff [] (t-↑(w+1)) = _
    rw [ih]
    simp only [coeff]
    split <;> split <;> split <;> omega

theorem win_single_lower (w v : Nat) (j : Int) (hj : j<=↑w) :
    win (coeff [w]) v j = if j<0 then 0 else min v j.toNat + 1 := by
  induction v with
  | zero =>
    rw [win,coeff_single]
    split <;> split <;> omega
  | succ v ih =>
    rw [win,ih,coeff_single]
    split <;> split <;> omega

theorem coeff_two_lower (w z : Nat) (j : Int) (hj : j<=↑w) :
    coeff (w::w::List.replicate z 0) j = if j<0 then 0 else j.toNat+1 := by
  have he : coeff (List.replicate z 0) = coeff [] := by
    funext t
    rw [coeff_zero_caps]
    rfl
  change win (win (coeff (List.replicate z 0)) w) w j = _
  rw [he]
  change win (coeff [w]) w j = _
  rw [win_single_lower w w j hj]
  have hm : min w j.toNat = j.toNat := by omega
  rw [hm]

theorem witness_fiber_strict (k s v z T : Nat) (hs : s<2*k) (he : T=s+v*k)
    (hg : ∀ c∈witnessCoords k s v z, Good 1 c) :
    fiber (witnessCoords k s v z) (↑T+1) <
      fiber ((witnessCoords k s v z).map (transfer 1)) ↑T := by
  let cs := witnessCoords k s v z
  let ds := cs.map (transfer 1)
  let w := witnessWidth k s
  have ht : totals cs = 2*↑T := witness_totals k s v z T he
  have hw : widths ds = w::w::List.replicate (v+z) 0 := witness_widths k s v z hs
  have hr := witness_right_info k s v z T hs he
  change (∀ c∈ds, Nonempty c) ∧ (↑T : Int)-lows ds=↑w at hr
  have hdb : ds.all (fun c => decide (low c.q c.e <= high c.p c.e)) = true := by
    simpa [List.all_eq_true,Nonempty] using hr.1
  have hright : fiber ds ↑T = w+1 := by
    simp only [fiber,hdb,ite_true,hr.2,hw]
    rw [coeff_two_lower w (v+z) ↑w (by omega)]
    simp
  change fiber cs (↑T+1) < fiber ds ↑T
  rw [hright]
  by_cases hn : ∀ c∈cs, Nonempty c
  · have hb : cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) = true := by
      simpa [List.all_eq_true,Nonempty] using hn
    simp only [fiber,hb,ite_true]
    obtain ⟨_,hwidth,_,ha⟩ := transfer_bounds 1 (by omega) cs hg hn
    have hd := degree_widths cs hn
    have hj : highs cs-(↑T+1) < ↑w := by
      change lows ds - lows cs <= totals cs - lows cs - highs cs at ha
      omega
    have hj' : degree (widths cs) - (↑T+1-lows cs) = highs cs-(↑T+1) := by omega
    rw [coeff_symm (widths cs) (↑T+1-lows cs),hj']
    have hcomp := coeff_mono hwidth (highs cs-(↑T+1))
    change coeff (widths cs) (highs cs-(↑T+1)) <= coeff (widths ds) (highs cs-(↑T+1)) at hcomp
    rw [hw,coeff_two_lower w (v+z) _ (by omega)] at hcomp
    split at hcomp <;> omega
  · have hb : cs.all (fun c => decide (low c.q c.e <= high c.p c.e)) = false := by
      rw [Bool.eq_false_iff]
      simpa [List.all_eq_true,Nonempty] using hn
    simp [fiber,hb]

theorem cap_transfer_strict (ps : List (Nat × Nat)) (h : Nat) (A B : Int)
    (hg : ∀ pq∈ps, pq.1+h<=pq.2) (hd : (↑h : Int)<=A-B)
    (cs : List Coord) (hc : cs∈coordLists ps) (ht : totals cs=A+B)
    (hs : fiber cs A < fiber (cs.map (transfer h)) (A-h)) :
    coeff (ps.map Prod.fst) A * coeff (ps.map Prod.snd) B <
      coeff ((ps.map (transferCaps h)).map Prod.fst) (A-h) *
      coeff ((ps.map (transferCaps h)).map Prod.snd) (B+h) := by
  rw [← agg_eq_product,← agg_eq_product]
  simp only [agg,coordLists_transfer ps h hg,sumF_map,totals_transfer]
  have he : A-↑h+(B+↑h)=A+B := by omega
  rw [he]
  refine sumF_strict _ _ _ ?_ cs hc ?_
  · intro ds hds
    split
    · rename_i htot
      exact fiber_transfer ds A B h (by omega) hd htot (coordLists_good ps h hg ds hds)
    · exact Nat.le_refl _
  · simp [ht,hs]

theorem uniform_strict (m k T : Nat) (hm : 2<=m) (hk : 1<=k)
    (hT : 1<=T) (hTm : T<m*k) :
    coeff (List.replicate m (k-1)) (↑T+1) * coeff (List.replicate m (k+1)) (↑T-1) <
      coeff (List.replicate m k) ↑T * coeff (List.replicate m k) ↑T := by
  obtain ⟨s,v,hs,hs',hv,he⟩ := witness_params m k T hm hk hT hTm
  let z := m-2-v
  let ps := List.replicate m (k-1,k+1)
  let cs := witnessCoords k s v z
  have hg : ∀ pq∈ps, pq.1+1<=pq.2 := by
    intro pq hpq
    have hq := (List.mem_replicate.mp hpq).2
    rw [hq]
    omega
  have hc : cs∈coordLists ps := witness_mem m k s v z hk hs hs' (by dsimp [z]; omega)
  have ht : totals cs = (↑T : Int)+1+(↑T-1) := by
    have h := witness_totals k s v z T he
    change totals cs=2*↑T at h
    omega
  have hstrict := witness_fiber_strict k s v z T hs' he (coordLists_good ps 1 hg cs hc)
  have hA : (↑T : Int)+1-↑(1:Nat)=↑T := by omega
  have hB : (↑T : Int)-1+↑(1:Nat)=↑T := by omega
  have h := cap_transfer_strict ps 1 (↑T+1) (↑T-1) hg (by omega) cs hc ht (by rw [hA]; exact hstrict)
  rw [hA,hB] at h
  have h0 : k-1+1=k := by omega
  simpa [ps,transferCaps,List.map_replicate,h0] using h

#print axioms uniform_strict

theorem firstCount_strict (m k T : Nat) (S : Int) (hm : 2<=m) (hk : 2<=k)
    (hT : 1<=T) (hTm : T<m*k) (hS : S=↑T+↑k) :
    firstCount m (k-1) S * firstCount m (k+1) S < firstCount m k S * firstCount m k S := by
  simp only [firstCount,sumF_product]
  refine sumF_strict _ _ _ ?_ 0 (by simp) ?_
  · intro t _
    apply sumF_mono
    intro u _
    exact first_cross m t u k S hk
  · refine sumF_strict _ _ _ ?_ 0 (by simp) ?_
    · intro u _
      exact first_cross m 0 u k S hk
    · simp only [firstCaps_zero]
      have hA : S-(↑(k-1):Int)=↑T+1 := by omega
      have hB : S-(↑(k+1):Int)=↑T-1 := by omega
      have hC : S-(↑k:Int)=↑T := by omega
      rw [hA,hB,hC]
      exact uniform_strict m k T hm (by omega) hT hTm

theorem firstCount_below (m k : Nat) (S : Int) (h : S<↑k) : firstCount m k S=0 := by
  unfold firstCount
  calc
    _ = sumF (List.range (m+1)) (fun _ => 0) := by
      apply sumF_congr
      intro t _
      exact coeff_negative _ _ (by omega)
    _ = 0 := sumF_zero _

theorem maxCount_below (n k : Nat) (S : Int) (hn : 1<=n) (hk : 1<=k) (h : S<↑k) : maxCount n k S=0 := by
  cases n with
  | zero => omega
  | succ m => rw [maxCount_eq_first _ _ _ hk]; exact firstCount_below m k S h

theorem maxCount_le_cap (n k : Nat) (S : Int) : maxCount n k S <= coeff (List.replicate n k) S := by
  unfold maxCount
  split
  · rename_i h; subst k; exact Nat.le_refl _
  · exact Nat.sub_le _ _

-- Strict log-concavity on every positive entry (for k>=1; k=0 is an edge).
theorem maxCount_strict (n k : Nat) (S : Int) (hn : 3<=n) (hk : 1<=k)
    (hp : 0<maxCount n k S) :
    maxCount n (k-1) S * maxCount n (k+1) S < maxCount n k S * maxCount n k S := by
  by_cases hL : maxCount n (k-1) S=0
  · rw [hL,Nat.zero_mul]; exact Nat.mul_pos hp hp
  by_cases hR : maxCount n (k+1) S=0
  · rw [hR,Nat.mul_zero]; exact Nat.mul_pos hp hp
  have hk2 : 2<=k := by
    by_cases h : k=1
    · subst k
      have h0 : maxCount n 0 S = if S=0 then 1 else 0 := by simp [maxCount,coeff_zero_caps]
      change maxCount n 0 S≠0 at hL
      rw [h0] at hL
      have hS : S=0 := by split at hL <;> omega
      have he := maxCount_below n 2 S (by omega) (by omega) (by omega)
      exact False.elim (hR he)
    · omega
  cases n with
  | zero => omega
  | succ m =>
    have hSlo : ↑(k+1)<=S := by
      by_cases h : S<↑(k+1)
      · exact False.elim (hR (maxCount_below _ _ _ (by omega) (by omega) h))
      · omega
    have hcap : 0 < coeff (List.replicate (m+1) (k-1)) S := by
      have h := maxCount_le_cap (m+1) (k-1) S
      omega
    have hSupper := (coeff_support _ _ hcap).2
    rw [degree_replicate] at hSupper
    have hcast : (↑(k-1) : Int)=↑k-1 := by omega
    rw [hcast,Int.mul_sub,Int.mul_one,Int.natCast_succ,Int.add_mul,Int.one_mul] at hSupper
    let T := (S-↑k).toNat
    have hS : S=↑T+↑k := by dsimp [T]; omega
    have hT : 1<=T := by omega
    have hTm : T<m*k := by
      have hI : (↑T : Int)<(↑m : Int)*↑k := by omega
      rw [← Int.natCast_mul] at hI
      omega
    rw [maxCount_eq_first _ _ _ (by omega),maxCount_eq_first _ _ _ (by omega),maxCount_eq_first _ _ _ hk]
    exact firstCount_strict m k T S (by omega) hk2 hT hTm hS

theorem literalMax_strict (n k : Nat) (S : Int) (hn : 3<=n) (hk : 1<=k)
    (hp : 0<literalMax n k S) :
    literalMax n (k-1) S * literalMax n (k+1) S < literalMax n k S * literalMax n k S := by
  simp only [← maxCount_literal n _ S (by omega)] at hp ⊢
  exact maxCount_strict n k S hn hk hp

#print axioms maxCount_strict
#print axioms literalMax_strict

theorem sumF_pos_of_mem (xs : List α) (f : α->Nat) (x : α) (hx : x∈xs) (hp : 0<f x) :
    0 < sumF xs f := by
  induction xs with
  | nil => simp at hx
  | cons a xs ih =>
    simp only [List.mem_cons] at hx
    simp only [sumF_cons]
    rcases hx with rfl | hx
    · omega
    · have h := ih hx; omega

theorem degree_nonneg (cs : List Nat) : 0<=degree cs := by
  induction cs with
  | nil => simp [degree]
  | cons c cs ih => simp only [degree]; omega

theorem coeff_positive (cs : List Nat) (S : Int) (h0 : 0<=S) (h1 : S<=degree cs) : 0<coeff cs S := by
  induction cs generalizing S with
  | nil =>
    simp only [degree] at h1
    have h : S=0 := by omega
    subst S
    simp [coeff]
  | cons c cs ih =>
    simp only [degree] at h1
    let x := min c S.toNat
    have hx : x∈List.range (c+1) := by simp; dsimp [x]; omega
    have hS0 : 0<=S-↑x := by dsimp [x]; omega
    have hS1 : S-↑x<=degree cs := by
      have hd := degree_nonneg cs
      dsimp [x]
      omega
    simp only [coeff,win_sum]
    exact sumF_pos_of_mem _ _ x hx (ih _ hS0 hS1)

-- Exact support of the maximum counts, in a form that avoids ceiling division.
theorem maxCount_support (n k : Nat) (S : Int) (hn : 1<=n) :
    0 < maxCount n k S ↔ ↑k<=S ∧ S<=(↑n : Int)*↑k := by
  constructor
  · intro hp
    have hcap : 0<coeff (List.replicate n k) S := by
      have h := maxCount_le_cap n k S
      omega
    obtain ⟨h0,h1⟩ := coeff_support _ _ hcap
    rw [degree_replicate] at h1
    refine ⟨?_,h1⟩
    by_cases hk : k=0
    · subst k; exact h0
    · by_cases h : S<↑k
      · have hz := maxCount_below n k S hn (by omega) h
        omega
      · omega
  · rintro ⟨h0,h1⟩
    cases n with
    | zero => omega
    | succ m =>
      by_cases hk : k=0
      · subst k
        simp at h1
        have hs : S=0 := by omega
        simp [maxCount,coeff_zero_caps,hs]
      · rw [maxCount_eq_first _ _ _ (by omega)]
        unfold firstCount
        apply sumF_pos_of_mem _ _ 0 (by simp)
        rw [firstCaps_zero]
        apply coeff_positive
        · omega
        · rw [degree_replicate]
          rw [Int.natCast_succ,Int.add_mul,Int.one_mul] at h1
          omega

theorem maxCount_interval (n : Nat) (S : Int) (hn : 1<=n) (i j k : Nat)
    (hij : i<=j) (hjk : j<=k) (hi : 0<maxCount n i S) (hk : 0<maxCount n k S) :
    0<maxCount n j S := by
  obtain ⟨_,hi1⟩ := (maxCount_support n i S hn).1 hi
  obtain ⟨hk0,_⟩ := (maxCount_support n k S hn).1 hk
  apply (maxCount_support n j S hn).2
  constructor
  · omega
  · apply Int.le_trans hi1
    exact Int.mul_le_mul_of_nonneg_left (by omega) (by omega)

def Unimodal (f : Nat -> Nat) : Prop := ∃ m : Nat,
  (∀ i j, i<=j -> j<=m -> f i<=f j) ∧
  (∀ i j, m<=i -> i<=j -> f j<=f i)

def LC (f : Nat -> Nat) : Prop := ∀ k, 1<=k -> f (k-1)*f (k+1)<=f k*f k

def IntervalSupport (f : Nat -> Nat) : Prop := ∀ i j k, i<=j -> j<=k -> 0<f i -> 0<f k -> 0<f j

theorem decline_step (f : Nat -> Nat) (hlc : LC f) (k : Nat)
    (hd : f (k+1)<f k) (hp : 0<f (k+1)) : f (k+2)<f (k+1) := by
  have h := hlc (k+1) (by omega)
  simp only [Nat.add_sub_cancel] at h
  change f k * f (k+2) <= f (k+1) * f (k+1) at h
  by_cases hn : f (k+1)<=f (k+2)
  · have h0 := Nat.mul_lt_mul_of_pos_right hd hp
    have h1 := Nat.mul_le_mul_left (f k) hn
    omega
  · omega

theorem decline_chain (f : Nat -> Nat) (hlc : LC f) (k d : Nat)
    (hd : f (k+1)<f k) (hp : ∀ r, k+1<=r -> r<=k+d+1 -> 0<f r) :
    f (k+d+1)<f (k+d) := by
  induction d with
  | zero => simpa using hd
  | succ d ih =>
    have h0 := ih (fun r hr hr' => hp r hr (by omega))
    have h1 := decline_step f hlc (k+d) h0 (hp _ (by omega) (by omega))
    simpa [Nat.add_assoc] using h1

theorem descent_between (f : Nat -> Nat) (i d : Nat) (h : f (i+d)<f i) :
    ∃ k, i<=k ∧ k<i+d ∧ f (k+1)<f k := by
  induction d with
  | zero => simp at h
  | succ d ih =>
    change f (i+d+1)<f i at h
    by_cases h0 : f (i+d)<f i
    · obtain ⟨k,hk,hk',hd⟩ := ih h0
      exact ⟨k,hk,by omega,hd⟩
    · exact ⟨i+d,by omega,by omega,by omega⟩

theorem strict_chain_end (f : Nat -> Nat) (i d : Nat)
    (h : ∀ k, i<=k -> k<i+d -> f (k+1)<f k) : f (i+d)<=f i := by
  induction d with
  | zero => simp
  | succ d ih =>
    have h0 := ih (fun k hk hk' => h k hk (by omega))
    have h1 := h (i+d) (by omega) (by omega)
    change f (i+d+1)<=f i
    omega

theorem no_valley (f : Nat -> Nat) (hlc : LC f) (hs : IntervalSupport f)
    (i j k : Nat) (hij : i<=j) (hjk : j<=k) : min (f i) (f k)<=f j := by
  by_cases h : min (f i) (f k)<=f j
  · exact h
  have hfi : f j < f i := by omega
  have hfk : f j < f k := by omega
  have hp : ∀ r, i<=r -> r<=k -> 0<f r := fun r hr hr' => hs i r k hr hr' (by omega) (by omega)
  let d := j-i
  have hd : j=i+d := by dsimp [d]; omega
  obtain ⟨a,ha,ha',hdesc⟩ := descent_between f i d (by rw [← hd]; exact hfi)
  have hdescAll : ∀ b, j<=b -> b<k -> f (b+1)<f b := by
    intro b hb hb'
    let t := b-a
    have he : b=a+t := by dsimp [t]; omega
    rw [he]
    apply decline_chain f hlc a t hdesc
    intro r hr hr'
    exact hp r (by omega) (by omega)
  have he : k=j+(k-j) := by omega
  have hle := strict_chain_end f j (k-j) (fun b hb hb' => hdescAll b hb (by omega))
  rw [← he] at hle
  omega

theorem finite_max (f : Nat -> Nat) (N : Nat) : ∃ m, m<=N ∧ ∀ j, j<=N -> f j<=f m := by
  induction N with
  | zero =>
    refine ⟨0,by omega,?_⟩
    intro j hj
    have he : j=0 := by omega
    subst j
    exact Nat.le_refl _
  | succ N ih =>
    obtain ⟨m,hm,hmax⟩ := ih
    by_cases h : f (N+1)<=f m
    · refine ⟨m,by omega,?_⟩
      intro j hj
      by_cases hj' : j<=N
      · exact hmax j hj'
      · have he : j=N+1 := by omega
        rw [he]
        exact h
    · refine ⟨N+1,by omega,?_⟩
      intro j hj
      by_cases hj' : j<=N
      · have hh := hmax j hj'; omega
      · have he : j=N+1 := by omega
        rw [he]
        exact Nat.le_refl _

theorem lc_unimodal (f : Nat -> Nat) (hlc : LC f) (hs : IntervalSupport f)
    (N : Nat) (hz : ∀ j, N<j -> f j=0) : Unimodal f := by
  obtain ⟨m,hm,hmax⟩ := finite_max f N
  have hg : ∀ j, f j<=f m := by
    intro j
    by_cases hj : j<=N
    · exact hmax j hj
    · rw [hz j (by omega)]; exact Nat.zero_le _
  refine ⟨m,?_,?_⟩
  · intro i j hij hjm
    have h := no_valley f hlc hs i j m hij hjm
    have hi := hg i
    omega
  · intro i j hmi hij
    have h := no_valley f hlc hs m i j hmi hij
    have hj := hg j
    omega

theorem maxCount_unimodal (n : Nat) (S : Int) (hn : 1<=n) : Unimodal (fun k => maxCount n k S) := by
  apply lc_unimodal _ (fun k hk => maxCount_lc n k S hn hk) (maxCount_interval n S hn) S.toNat
  intro j hj
  exact maxCount_below n j S hn (by omega) (by omega)

theorem literalMax_unimodal (n : Nat) (S : Int) (hn : 1<=n) : Unimodal (fun k => literalMax n k S) := by
  have he : (fun k => literalMax n k S) = (fun k => maxCount n k S) := by
    funext k
    exact (maxCount_literal n k S hn).symm
  rw [he]
  exact maxCount_unimodal n S hn

#print axioms maxCount_support
#print axioms literalMax_unimodal

end LiCapTransfer17
