import Std

/-! A constructive definition-level proof of Wang--Yang--Lu Conjecture 1.12.
    Only Lean Std is used.  No finite search, native_decide, or extra axioms. -/
namespace StrictDijoin

inductive V : Nat → Type where
  | nil : V 0
  | cons {n : Nat} : Bool → V n → V (n+1)
deriving DecidableEq

open V

def dot : {n : Nat} → V n → V n → Bool
  | _, nil, nil => false
  | _, cons a x, cons b y => (a && b) ^^ dot x y

def add : {n : Nat} → V n → V n → V n
  | _, nil, nil => nil
  | _, cons a x, cons b y => cons (a ^^ b) (add x y)

def zero : (n : Nat) → V n
  | 0 => nil
  | n+1 => cons false (zero n)

def ones : (n : Nat) → V n
  | 0 => nil
  | n+1 => cons true (ones n)

def scale {n : Nat} (b : Bool) (x : V n) : V n := if b then x else zero n

def weight : {n : Nat} → V n → Nat
  | _, nil => 0
  | _, cons b x => (if b then 1 else 0) + weight x

def head {n : Nat} : V (n+1) → Bool
  | cons b _ => b

def tail {n : Nat} : V (n+1) → V n
  | cons _ x => x

@[simp] theorem dot_zero {n} (x : V n) : dot x (zero n) = false := by
  induction x with
  | nil => rfl
  | cons b x ih => simp [dot, zero, ih]

theorem dot_comm {n} (x y : V n) : dot x y = dot y x := by
  induction x with
  | nil => cases y; rfl
  | cons a x ih => cases y with | cons b y => simp [dot, ih, Bool.and_comm]

@[simp] theorem zero_dot {n} (x : V n) : dot (zero n) x = false := by rw [dot_comm, dot_zero]

theorem dot_add {n} (x y z : V n) : dot (add x y) z = (dot x z ^^ dot y z) := by
  induction x with
  | nil => cases y; cases z; rfl
  | cons a x ih =>
    cases y with | cons b y =>
      cases z with | cons c z =>
        simp only [add, dot, ih]
        generalize dot x z = u
        generalize dot y z = v
        cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> rfl

theorem add_dot {n} (x y z : V n) : dot x (add y z) = (dot x y ^^ dot x z) := by
  rw [dot_comm x (add y z), dot_add, dot_comm y x, dot_comm z x]

theorem dot_scale {n} (a : Bool) (x y : V n) : dot (scale a x) y = (a && dot x y) := by
  cases a <;> simp [scale]

theorem scale_dot {n} (a : Bool) (x y : V n) : dot x (scale a y) = (a && dot x y) := by
  rw [dot_comm x (scale a y), dot_scale, dot_comm y x]

theorem dot_ones {n} (x : V n) : dot (ones n) x = dot x x := by
  induction x with
  | nil => rfl
  | cons b x ih => simp [dot, ones, ih]

theorem self_add {n} (x y : V n) : dot (add x y) (add x y) = (dot x x ^^ dot y y) := by
  rw [dot_add, add_dot, add_dot, dot_comm y x]
  generalize dot x x = a
  generalize dot x y = b
  generalize dot y y = c
  cases a <;> cases b <;> cases c <;> rfl

theorem weight_le {n} (x : V n) : weight x ≤ n := by
  induction x with
  | nil => simp [weight]
  | cons b x ih => cases b <;> simp [weight] <;> omega

theorem weight_zero {n} (x : V n) (h : weight x = 0) : x = zero n := by
  induction x with
  | nil => rfl
  | cons b x ih =>
    cases b with
    | false => simp [weight] at h; simp [zero, ih h]
    | true => simp [weight] at h

theorem weight_full {n} (x : V n) (h : weight x = n) : x = ones n := by
  induction x with
  | nil => rfl
  | @cons n b x ih =>
    cases b with
    | false =>
      simp [weight] at h
      have := weight_le x
      omega
    | true =>
      have ht : weight x = n := by simp [weight] at h; omega
      simp [ones, ih ht]

theorem weight_ones (n : Nat) : weight (ones n) = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [ones, weight, ih]; omega

theorem self_parity {n} (x : V n) : dot x x = decide (weight x % 2 = 1) := by
  induction x with
  | nil => rfl
  | cons b x ih =>
    simp only [dot, ih, Bool.and_self, weight]
    cases b with
    | false => simp
    | true =>
      rcases Nat.mod_two_eq_zero_or_one (weight x) with h | h
      · have h' : (1 + weight x) % 2 = 1 := by omega
        simp [h, h']
      · have h' : (1 + weight x) % 2 = 0 := by omega
        simp [h, h']

def Iso {n : Nat} (f : V n → V n) : Prop := ∀ x y, dot (f x) (f y) = dot x y

def WPres {n : Nat} (f : V n → V n) : Prop := ∀ x, weight (f x) = weight x

def lift {n : Nat} (f : V n → V n) : V (n+1) → V (n+1)
  | cons b x => cons b (f x)

theorem iso_lift {n} {f : V n → V n} (h : Iso f) : Iso (lift f) := by
  intro x y; cases x with | cons a x => cases y with | cons b y => simp [lift, dot, h x y]

theorem wp_lift {n} {f : V n → V n} (h : WPres f) : WPres (lift f) := by
  intro x; cases x with | cons a x => simp [lift, weight, h x]

theorem iso_comp {n} {f g : V n → V n} (hf : Iso f) (hg : Iso g) : Iso (g ∘ f) := by
  intro x y; exact (hg (f x) (f y)).trans (hf x y)

theorem wp_comp {n} {f g : V n → V n} (hf : WPres f) (hg : WPres g) : WPres (g ∘ f) := by
  intro x; exact (hg (f x)).trans (hf x)

def swap2 {n : Nat} : V (n+2) → V (n+2)
  | cons a (cons b x) => cons b (cons a x)

theorem swap2_iso (n : Nat) : Iso (@swap2 n) := by
  intro x y
  cases x with | cons a x => cases x with | cons b x =>
    cases y with | cons c y => cases y with | cons d y =>
      simp only [swap2, dot]
      generalize dot x y = z
      cases a <;> cases b <;> cases c <;> cases d <;> cases z <;> rfl

theorem swap2_wp (n : Nat) : WPres (@swap2 n) := by
  intro x
  cases x with | cons a x => cases x with | cons b x => simp [swap2, weight]; omega

/-- Bring an existing bit of a specified value to the front, applying the
    same coordinate permutation to every vector. -/
theorem pull (n : Nat) (p : V (n+1)) (b : Bool)
    (h : if b then 0 < weight p else weight p < n+1) :
    ∃ (f : V (n+1) → V (n+1)) (r : V n),
      f p = cons b r ∧ Iso f ∧ WPres f := by
  induction n generalizing b with
  | zero =>
    cases p with | cons a p =>
      cases p
      cases a <;> cases b <;> simp [weight] at h <;>
        exact ⟨id, nil, rfl, fun _ _ => rfl, fun _ => rfl⟩
  | succ n ih =>
    cases p with | cons a t =>
      by_cases hab : a = b
      · subst b; exact ⟨id, t, rfl, fun _ _ => rfl, fun _ => rfl⟩
      · have ht : if b then 0 < weight t else weight t < n+1 := by
          cases a <;> cases b <;> simp [weight] at h hab ⊢ <;> omega
        obtain ⟨f, r, hr, hf, hw⟩ := ih t b ht
        refine ⟨swap2 ∘ lift f, cons a r, ?_, iso_comp (iso_lift hf) (swap2_iso n), wp_comp (wp_lift hw) (swap2_wp n)⟩
        simp [lift, hr, swap2]

/-- Coordinate isometry bringing three ones and a zero to the front. -/
theorem pull1110 (n : Nat) (p : V (n+4)) (h : 3 ≤ weight p) (hz : weight p < n+4) :
    ∃ (f : V (n+4) → V (n+4)) (r : V n),
      f p = cons true (cons true (cons true (cons false r))) ∧ Iso f ∧ WPres f := by
  obtain ⟨f1,r1,e1,i1,w1⟩ := pull (n+3) p true (by simp; omega)
  have w1p := w1 p
  rw [e1] at w1p
  simp [weight] at w1p
  obtain ⟨f2,r2,e2,i2,w2⟩ := pull (n+2) r1 true (by simp; omega)
  have w2p := w2 r1
  rw [e2] at w2p
  simp [weight] at w2p
  obtain ⟨f3,r3,e3,i3,w3⟩ := pull (n+1) r2 true (by simp; omega)
  have w3p := w3 r2
  rw [e3] at w3p
  simp [weight] at w3p
  obtain ⟨f4,r4,e4,i4,w4⟩ := pull n r3 false (by simp; omega)
  refine ⟨lift (lift (lift f4)) ∘ lift (lift f3) ∘ lift f2 ∘ f1, r4, ?_, ?_, ?_⟩
  · simp [Function.comp_def, lift, e1, e2, e3, e4]
  · exact iso_comp (iso_comp (iso_comp i1 (iso_lift i2)) (iso_lift (iso_lift i3))) (iso_lift (iso_lift (iso_lift i4)))
  · exact wp_comp (wp_comp (wp_comp w1 (wp_lift w2)) (wp_lift (wp_lift w3))) (wp_lift (wp_lift (wp_lift w4)))

/-- Orthogonal transvection in four coordinates. -/
def flip4 {n : Nat} : V (n+4) → V (n+4)
  | cons a (cons b (cons c (cons d x))) =>
    let t := a ^^ b ^^ c ^^ d
    cons (a ^^ t) (cons (b ^^ t) (cons (c ^^ t) (cons (d ^^ t) x)))

theorem flip4_iso (n : Nat) : Iso (@flip4 n) := by
  intro x y
  cases x with | cons a x => cases x with | cons b x => cases x with | cons c x => cases x with | cons d x =>
    cases y with | cons e y => cases y with | cons f y => cases y with | cons g y => cases y with | cons h y =>
      simp only [flip4, dot]
      generalize dot x y = z
      cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> cases h <;> cases z <;> rfl

/-- A nonzero nonconstant-one vector can be reduced isometrically to
    weight one if odd, or weight two if even. -/
theorem normalize_aux (w : Nat) :
    ∀ (n : Nat) (p : V n), weight p = w → 0 < weight p → weight p < n →
      ∃ f : V n → V n, Iso f ∧ weight (f p) = (if dot p p then 1 else 2) := by
  induction w using Nat.strongRecOn with
  | ind w ih =>
    intro n p heq hp hz
    by_cases hs : weight p ≤ 2
    · refine ⟨id, fun _ _ => rfl, ?_⟩
      rw [self_parity]
      simp only [id_eq]
      have he : weight p = 1 ∨ weight p = 2 := by omega
      rcases he with he | he <;> simp [he]
    · have hn : 4 ≤ n := by omega
      obtain ⟨m, hm⟩ : ∃ m : Nat, n = m+4 := ⟨n-4, by omega⟩
      subst n
      obtain ⟨f,r,e,hf,hw⟩ := pull1110 m p (by omega) hz
      let g : V (m+4) → V (m+4) := flip4 ∘ f
      have hg : Iso g := iso_comp hf (flip4_iso m)
      have wfp := hw p
      rw [e] at wfp
      simp [weight] at wfp
      have wg : weight (g p) = weight p - 2 := by
        simp [g, Function.comp_def, e, flip4, weight]
        omega
      obtain ⟨F,hF,wF⟩ := ih (weight (g p)) (by omega) (m+4) (g p) rfl (by omega) (by omega)
      refine ⟨F ∘ g, iso_comp hg hF, ?_⟩
      simp only [Function.comp_def, wF, hg p p]

theorem normalize (n : Nat) (p : V n) (hp : 0 < weight p) (hz : weight p < n) :
    ∃ f : V n → V n, Iso f ∧ weight (f p) = (if dot p p then 1 else 2) :=
  normalize_aux (weight p) n p rfl hp hz

/-- Odd, non-characteristic prefix reversal can be represented in one fewer
    coordinate.  This is the rank-one argument in constructive form. -/
theorem oddCompression (n : Nat) (p : V (n+1))
    (hp : dot p p = true) (hc : p ≠ ones (n+1)) :
    ∃ f : V (n+1) → V n, ∀ x y,
      dot (f x) (f y) = (dot x y ^^ (dot p x && dot p y)) := by
  have hwpos : 0 < weight p := by
    rw [self_parity] at hp
    have : weight p % 2 = 1 := of_decide_eq_true hp
    omega
  have hwlt : weight p < n+1 := by
    have h := weight_le p
    by_cases hn : weight p < n+1
    · exact hn
    · exact False.elim (hc (weight_full p (by omega)))
  obtain ⟨g, hg, wg⟩ := normalize (n+1) p hwpos hwlt
  simp [hp] at wg
  obtain ⟨h,r,e,hh,wh⟩ := pull n (g p) true (by simp [wg])
  have w := wh (g p)
  rw [e,wg] at w
  have wr : weight r = 0 := by simp [weight] at w; omega
  have er : r = zero n := weight_zero r wr
  let T := h ∘ g
  have hT : Iso T := iso_comp hg hh
  have eT : T p = cons true (zero n) := by simp [T,e,er]
  refine ⟨tail ∘ T, ?_⟩
  intro x y
  simp only [Function.comp_def]
  rw [← hT x y, ← hT p x, ← hT p y, eT]
  generalize T x = X
  generalize T y = Y
  cases X with | cons a X => cases Y with | cons b Y =>
    simp [tail, dot]
    generalize dot X Y = d
    cases a <;> cases b <;> cases d <;> rfl

/-- Transform an even nonzero, non-characteristic vector to two unit bits. -/
theorem evenTwo (n : Nat) (p : V (n+2))
    (he : dot p p = false) (hp : 0 < weight p) (hz : weight p < n+2) :
    ∃ T : V (n+2) → V (n+2), Iso T ∧ T p = cons true (cons true (zero n)) := by
  obtain ⟨g,hg,wg⟩ := normalize (n+2) p hp hz
  simp [he] at wg
  obtain ⟨h,r,e,hh,wh⟩ := pull (n+1) (g p) true (by simp [wg])
  have w := wh (g p)
  rw [e,wg] at w
  have wr : weight r = 1 := by simp [weight] at w; omega
  obtain ⟨j,s,e2,hj,wj⟩ := pull n r true (by simp [wr])
  have ws := wj r
  rw [e2,wr] at ws
  have zs : weight s = 0 := by simp [weight] at ws; omega
  have es := weight_zero s zs
  refine ⟨lift j ∘ h ∘ g, iso_comp (iso_comp hg hh) (iso_lift hj), ?_⟩
  simp [Function.comp_def, e, lift, e2, es]

def proj {n} (p q x : V n) : V n := add x (scale (dot p x) q)

theorem proj_orth {n} (p q x : V n) (hpq : dot p q = true) :
    dot p (proj p q x) = false := by
  simp [proj, add_dot, scale_dot, hpq]

theorem proj_dot {n} (p q x y : V n) (hq : dot q q = false) :
    dot (proj p q x) (proj p q y) =
      (dot x y ^^ ((dot p x && dot q y) ^^ (dot q x && dot p y))) := by
  simp only [proj, dot_add, add_dot, dot_scale, scale_dot, hq, Bool.and_false, Bool.xor_false]
  rw [dot_comm x q]
  generalize dot x y = a
  generalize dot p x = b
  generalize dot p y = c
  generalize dot q x = d
  generalize dot q y = e
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> rfl

theorem tail2_dot (n : Nat) (x y : V (n+2))
    (hx : dot (cons true (cons true (zero n))) x = false)
    (hy : dot (cons true (cons true (zero n))) y = false) :
    dot (tail (tail x)) (tail (tail y)) = dot x y := by
  cases x with | cons a x => cases x with | cons b x =>
    cases y with | cons c y => cases y with | cons d y =>
      simp [dot] at hx hy
      simp only [tail, dot]
      generalize dot x y = z
      cases a <;> cases b <;> cases c <;> cases d <;> cases z <;> simp_all

/-- Swapping two adjacent intervals whose indicator vectors span a hyperbolic
    plane is represented in two fewer coordinates (and hence in one fewer). -/
theorem evenCompression (n : Nat) (p q : V (n+2))
    (hp : dot p p = false) (hq : dot q q = false) (hpq : dot p q = true) :
    ∃ f : V (n+2) → V (n+1), ∀ x y,
      dot (f x) (f y) =
        (dot x y ^^ ((dot p x && dot q y) ^^ (dot q x && dot p y))) := by
  have hpos : 0 < weight p := by
    by_cases hn : 0 < weight p
    · exact hn
    · have h0 := weight_zero p (by omega)
      rw [h0,zero_dot] at hpq
      contradiction
  have hlt : weight p < n+2 := by
    have hw := weight_le p
    by_cases hn : weight p < n+2
    · exact hn
    · have hc := weight_full p (by omega)
      rw [hc,dot_ones,hq] at hpq
      contradiction
  obtain ⟨T,hT,eT⟩ := evenTwo n p hp hpos hlt
  refine ⟨fun x => cons false (tail (tail (T (proj p q x)))), ?_⟩
  intro x y
  have hx : dot (cons true (cons true (zero n))) (T (proj p q x)) = false := by
    rw [← eT, hT p (proj p q x), proj_orth p q x hpq]
  have hy : dot (cons true (cons true (zero n))) (T (proj p q y)) = false := by
    rw [← eT, hT p (proj p q y), proj_orth p q y hpq]
  simp only [dot, Bool.false_and, Bool.false_xor, tail2_dot n _ _ hx hy,
    hT (proj p q x) (proj p q y), proj_dot p q x y hq]

/-! Order modifications.  The integer labels need not be consecutive:
    these maps are permutations of the whole natural-number order prefix. -/
def revPrefix (c t : Nat) : Nat := if t < c then c-1-t else t

theorem revPrefix_inj (c : Nat) : Function.Injective (revPrefix c) := by
  intro a b h
  unfold revPrefix at h
  split at h <;> split at h <;> omega

theorem revPrefix_cmp (c a b : Nat) (hne : a ≠ b) :
    decide (revPrefix c b < revPrefix c a) =
      (decide (b < a) ^^ (decide (a < c) && decide (b < c))) := by
  by_cases ha : a < c <;> by_cases hb : b < c <;> by_cases hba : b < a <;>
    simp [revPrefix, ha, hb, hba] <;> omega

def swapPrefix (a b t : Nat) : Nat :=
  if t < a then t+(b-a) else if t < b then t-a else t

theorem swapPrefix_inj (a b : Nat) (hab : a ≤ b) : Function.Injective (swapPrefix a b) := by
  intro x y h
  by_cases hx1 : x < a <;> by_cases hx2 : x < b <;>
    by_cases hy1 : y < a <;> by_cases hy2 : y < b <;>
    simp [swapPrefix,hx1,hx2,hy1,hy2] at h <;> omega

theorem diff_pref (a b t : Nat) (hab : a ≤ b) :
    (decide (t < a) ^^ decide (t < b)) = decide (a ≤ t ∧ t < b) := by
  by_cases h1 : t < a <;> by_cases h2 : t < b <;>
    simp [h1,h2] <;> omega

theorem swapPrefix_cmp (a b x y : Nat) (hab : a ≤ b) :
    decide (swapPrefix a b y < swapPrefix a b x) =
      (decide (y < x) ^^
        ((decide (x < a) && decide (a ≤ y ∧ y < b)) ^^
          (decide (a ≤ x ∧ x < b) && decide (y < a)))) := by
  by_cases hx1 : x < a <;> by_cases hx2 : x < b <;>
    by_cases hy1 : y < a <;> by_cases hy2 : y < b <;>
    by_cases hyx : y < x <;>
    simp [swapPrefix,hx1,hx2,hy1,hy2,hyx, Nat.le_of_not_gt] <;> omega

/-! Literal inversion-family semantics.  A vector is a list of membership
    bits in the successive inversion sets.  The two booleans are the two
    possible directed arcs between a vertex pair. -/
def invEdge : {n : Nat} → V n → V n → Bool → Bool → Bool
  | _, nil, nil, a, _ => a
  | _, cons i x, cons j y, a, b =>
      if i && j then invEdge x y b a else invEdge x y a b

theorem invEdge_eq {n} (x y : V n) (a b : Bool) :
    invEdge x y a b = (if dot x y then b else a) := by
  induction x generalizing a b with
  | nil => cases y; rfl
  | cons i x ih =>
    cases y with | cons j y =>
      simp only [invEdge, dot]
      generalize h : dot x y = d
      cases i <;> cases j <;> cases d <;> simp [ih,h]

/-- The original property: k successive vertex-set inversions admit an
    injectively numbered topological order.  For finite loopless oriented
    graphs this is exactly k-invertibility (empty sets allow padding). -/
def InvLE {α : Type} (A : α → α → Bool) (k : Nat) : Prop :=
    ∃ (label : α → V k) (ord : α → Nat), Function.Injective ord ∧
      ∀ x y, invEdge (label x) (label y) (A x y) (A y x) = true → ord x < ord y

/-- Equivalent reversal-bit property, retaining the nonloop condition. -/
def BitDec {α : Type} (A : α → α → Bool) (k : Nat) : Prop :=
    ∃ (label : α → V k) (ord : α → Nat), Function.Injective ord ∧
      ∀ x y, A x y = true → x ≠ y ∧ dot (label x) (label y) = decide (ord y < ord x)

theorem invLE_iff_bit {α : Type} (A : α → α → Bool) (k : Nat) : InvLE A k ↔ BitDec A k := by
  constructor
  · rintro ⟨label,ord,inj,h⟩
    refine ⟨label,ord,inj,?_⟩
    intro x y ha
    cases hd : dot (label x) (label y) with
    | false =>
      have ho : ord x < ord y := h x y (by simp [invEdge_eq,hd,ha])
      refine ⟨fun e => by subst y; omega, ?_⟩
      simp [show ¬ord y < ord x by omega]
    | true =>
      have ho : ord y < ord x := h y x (by simp [invEdge_eq,dot_comm (label y) (label x),hd,ha])
      refine ⟨fun e => by subst y; omega, ?_⟩
      simp [ho]
  · rintro ⟨label,ord,inj,h⟩
    refine ⟨label,ord,inj,?_⟩
    intro x y ha
    rw [invEdge_eq] at ha
    cases hd : dot (label x) (label y) with
    | false =>
      simp [hd] at ha
      obtain ⟨hne,hb⟩ := h x y ha
      rw [hd] at hb
      have hn : ord x ≠ ord y := fun e => hne (inj e)
      have hnot : ¬ord y < ord x := by
        intro ho; simp [ho] at hb
      omega
    | true =>
      simp [hd] at ha
      obtain ⟨_,hb⟩ := h y x ha
      rw [dot_comm (label y) (label x),hd] at hb
      exact of_decide_eq_true hb.symm

def Dijoin {α β : Type} (L : α → α → Bool) (R : β → β → Bool) : Sum α β → Sum α β → Bool
  | .inl x, .inl y => L x y
  | .inr x, .inr y => R x y
  | .inl _, .inr _ => true
  | .inr _, .inl _ => false

theorem restrict_left {α β : Type} (L : α → α → Bool) (R : β → β → Bool) (k : Nat)
    (h : InvLE (Dijoin L R) k) : InvLE L k := by
  obtain ⟨l,o,i,b⟩ := h
  exact ⟨fun x => l (.inl x),fun x => o (.inl x),fun _ _ h => Sum.inl.inj (i h),fun x y h => b (.inl x) (.inl y) h⟩

theorem restrict_right {α β : Type} (L : α → α → Bool) (R : β → β → Bool) (k : Nat)
    (h : InvLE (Dijoin L R) k) : InvLE R k := by
  obtain ⟨l,o,i,b⟩ := h
  exact ⟨fun x => l (.inr x),fun x => o (.inr x),fun _ _ h => Sum.inr.inj (i h),fun x y h => b (.inr x) (.inr y) h⟩

theorem pad {α : Type} (A : α → α → Bool) (k : Nat) (h : InvLE A k) : InvLE A (k+1) := by
  obtain ⟨l,o,i,b⟩ := (invLE_iff_bit A k).mp h
  apply (invLE_iff_bit A (k+1)).mpr
  refine ⟨fun x => cons false (l x),o,i,?_⟩
  intro x y ha
  simpa [dot] using b x y ha

/-- Strong equality rigidity: in *every* k-inversion joint decycling family
    for which R cannot be decycled in k-1 inversions, the left reversal
    parities factor through a single bit per left vertex. -/
theorem leftParityRigidity {α β : Type} (L : α → α → Bool) (R : β → β → Bool)
    (n : Nat) (lab : Sum α β → V (n+2)) (o : Sum α β → Nat)
    (inj : Function.Injective o)
    (bit : ∀ x y, Dijoin L R x y = true →
      x ≠ y ∧ dot (lab x) (lab y) = decide (o y < o x))
    (minimal : ¬ InvLE R (n+1)) :
    ∀ x y : α, dot (lab (.inl x)) (lab (.inl y)) =
      (dot (lab (.inl x)) (lab (.inl x)) && dot (lab (.inl y)) (lab (.inl y))) := by
  let u : α → V (n+2) := fun x => lab (.inl x)
  let v : β → V (n+2) := fun y => lab (.inr y)
  let a : α → Nat := fun x => o (.inl x)
  let b : β → Nat := fun y => o (.inr y)
  have ai : Function.Injective a := fun _ _ h => Sum.inl.inj (inj h)
  have bi : Function.Injective b := fun _ _ h => Sum.inr.inj (inj h)
  have pref (x : α) (y : β) : dot (u x) (v y) = decide (b y < a x) :=
    (bit (.inl x) (.inr y) rfl).2
  have rb (y z : β) (h : R y z = true) :
      y ≠ z ∧ dot (v y) (v z) = decide (b z < b y) := by
    obtain ⟨hne,hbit⟩ := bit (.inr y) (.inr z) h
    exact ⟨fun e => hne (congrArg Sum.inr e),hbit⟩
  -- An odd left vector different from ones would let us reverse the
  -- corresponding right prefix in one fewer coordinate.
  have oddForced (x : α) (hodd : dot (u x) (u x) = true) : u x = ones (n+2) := by
    by_cases hc : u x = ones (n+2)
    · exact hc
    · obtain ⟨f,hf⟩ := oddCompression (n+1) (u x) hodd hc
      apply False.elim
      apply minimal
      apply (invLE_iff_bit R (n+1)).mpr
      refine ⟨fun y => f (v y),fun y => revPrefix (a x) (b y),?_,?_⟩
      · exact fun _ _ h => bi (revPrefix_inj (a x) h)
      · intro y z h
        obtain ⟨hne,hbit⟩ := rb y z h
        have hne' : b y ≠ b z := fun e => hne (bi e)
        refine ⟨hne,?_⟩
        rw [hf,hbit,pref,pref,revPrefix_cmp (a x) (b y) (b z) hne']
  -- Two nonorthogonal even left labels would let us swap consecutive
  -- right prefix intervals and again use fewer inversion coordinates.
  have evenOrthOrdered (x y : α) (hx : dot (u x) (u x) = false)
      (hy : dot (u y) (u y) = false) (hord : a x < a y) :
      dot (u x) (u y) = false := by
    cases hxy : dot (u x) (u y) with
    | false => rfl
    | true =>
      let p := u x
      let q := add (u x) (u y)
      have hp : dot p p = false := hx
      have hq : dot q q = false := by simp [q,self_add,hx,hy]
      have hpq : dot p q = true := by simp [p,q,add_dot,hx,hxy]
      obtain ⟨f,hf⟩ := evenCompression n p q hp hq hpq
      have pp (z : β) : dot p (v z) = decide (b z < a x) := pref x z
      have qp (z : β) : dot q (v z) = decide (a x ≤ b z ∧ b z < a y) := by
        simp only [q,dot_add,pref]
        exact diff_pref (a x) (a y) (b z) (Nat.le_of_lt hord)
      apply False.elim
      apply minimal
      apply (invLE_iff_bit R (n+1)).mpr
      refine ⟨fun z => f (v z),fun z => swapPrefix (a x) (a y) (b z),?_,?_⟩
      · exact fun _ _ h => bi (swapPrefix_inj (a x) (a y) (Nat.le_of_lt hord) h)
      · intro z w h
        obtain ⟨hne,hbit⟩ := rb z w h
        refine ⟨hne,?_⟩
        rw [hf,hbit,pp,qp,qp,pp,swapPrefix_cmp (a x) (a y) (b z) (b w) (Nat.le_of_lt hord)]
  have evenOrth (x y : α) (hx : dot (u x) (u x) = false)
      (hy : dot (u y) (u y) = false) : dot (u x) (u y) = false := by
    by_cases h : a x < a y
    · exact evenOrthOrdered x y hx hy h
    · by_cases h' : a y < a x
      · rw [dot_comm]; exact evenOrthOrdered y x hy hx h'
      · have he : x = y := ai (by omega)
        subst y; exact hx
  intro x y
  change dot (u x) (u y) = (dot (u x) (u x) && dot (u y) (u y))
  cases hx : dot (u x) (u x) with
  | true =>
    have he := oddForced x hx
    rw [he,dot_ones]
    simp
  | false =>
    cases hy : dot (u y) (u y) with
    | true =>
      rw [dot_comm (u x) (u y),oddForced y hy,dot_ones,hx]
      rfl
    | false =>
      rw [evenOrth x y hx hy]
      rfl

/-- If the joint is (k+1)-invertible but R is not k-invertible, then
    L is 1-invertible.  This uses the literal successive-inversion predicate. -/
theorem equality_forces_one {α β : Type} (L : α → α → Bool) (R : β → β → Bool)
    (k : Nat) (h : InvLE (Dijoin L R) (k+1)) (hmin : ¬ InvLE R k) : InvLE L 1 := by
  cases k with
  | zero => exact restrict_left L R 1 h
  | succ n =>
    obtain ⟨lab,o,inj,bit⟩ := (invLE_iff_bit (Dijoin L R) (n+2)).mp h
    have rigid := leftParityRigidity L R n lab o inj bit hmin
    apply (invLE_iff_bit L 1).mpr
    refine ⟨fun x => cons (dot (lab (.inl x)) (lab (.inl x))) nil,
      fun x => o (.inl x),fun _ _ h => Sum.inl.inj (inj h),?_⟩
    intro x y ha
    obtain ⟨hne,hb⟩ := bit (.inl x) (.inl y) ha
    refine ⟨fun e => hne (congrArg Sum.inl e),?_⟩
    simp only [dot,Bool.xor_false]
    rw [← rigid x y,hb]

/-- Exact inversion number, expressed without any choice of minimizer. -/
def ExactInv {α : Type} (A : α → α → Bool) (k : Nat) : Prop :=
  InvLE A k ∧ ∀ j < k, ¬ InvLE A j

/-- Wang--Yang--Lu Conjecture 1.12 in its stronger oriented-graph scope.
    For finite tournaments, instantiate α and β with their vertex types.
    The hypothesis of exact inversion numbers uses the literal sequential
    inversions and topological order, not an unrestricted matrix rank. -/
theorem wangYangLu112 {α β : Type} (L : α → α → Bool) (R : β → β → Bool)
    (ell r d : Nat) (hL : ExactInv L ell) (hR : ExactInv R r)
    (hD : ExactInv (Dijoin L R) d) (h2 : 2 ≤ ell) : r < d := by
  have hrle : r ≤ d := by
    by_cases h : r ≤ d
    · exact h
    · exact False.elim (hR.2 d (by omega) (restrict_right L R d hD.1))
  by_cases hrd : r < d
  · exact hrd
  · have eq : d = r := by omega
    subst d
    have hL1 : InvLE L 1 := by
      cases r with
      | zero => exact pad L 0 (restrict_left L R 0 hD.1)
      | succ k => exact equality_forces_one L R k hD.1 (hR.2 k (by omega))
    exact False.elim (hL.2 1 (by omega) hL1)

#print axioms oddCompression
#print axioms evenCompression
#print axioms revPrefix_cmp
#print axioms swapPrefix_cmp
#print axioms invEdge_eq
#print axioms invLE_iff_bit
#print axioms leftParityRigidity
#print axioms equality_forces_one
#print axioms wangYangLu112

end StrictDijoin
