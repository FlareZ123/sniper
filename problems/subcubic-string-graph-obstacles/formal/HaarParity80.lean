import Std
set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.constructorNameAsVariable false
namespace Haar80

variable {α : Type}

def px : List α → (α → Bool) → Bool
  | [], _ => false
  | x :: xs, f => f x ^^ px xs f

theorem px_ext (l : List α) (f g : α → Bool) (h : ∀ x, f x = g x) :
    px l f = px l g := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [px, h, ih]

theorem px_ext_mem (l : List α) (f g : α → Bool) (h : ∀ x, x ∈ l → f x = g x) :
    px l f = px l g := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have h1 := h a (by simp)
    have h2 : ∀ x, x ∈ l → f x = g x := fun x hx => h x (by simp [hx])
    simp [px, h1, ih h2]

theorem px_perm {l k : List α} (h : l.Perm k) (f : α → Bool) :
    px l f = px k f := by
  induction h with
  | nil => rfl
  | cons a h ih => simp [px, ih]
  | swap a b l => simp only [px, ← Bool.xor_assoc, Bool.xor_comm (f a) (f b)]
  | trans h1 h2 ih1 ih2 => exact ih1.trans ih2

theorem px_map (l : List α) (t : α → α) (f : α → Bool) :
    px (l.map t) f = px l (fun x => f (t x)) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [px, ih]

theorem px_reindex (l : List α) (t : α → α) (f : α → Bool)
    (ht : (l.map t).Perm l) :
    px l (fun x => f (t x)) = px l f := by
  rw [← px_map]
  exact px_perm ht f

theorem px_xor (l : List α) (f g : α → Bool) :
    px l (fun x => f x ^^ g x) = (px l f ^^ px l g) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp only [px, ih]
    cases f a <;> cases g a <;> cases px l f <;> cases px l g <;> decide

theorem px_false (l : List α) : px l (fun _ => false) = false := by
  induction l with
  | nil => rfl
  | cons a l ih => simp [px, ih]

theorem px_true (l : List α) :
    px l (fun _ => true) = decide (l.length % 2 = 1) := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    simp [px, ih]
    by_cases h : l.length % 2 = 1 <;> simp [h] <;> omega

def lt (r : α → Nat) (x y : α) : Bool := decide (r x < r y)
def le (r : α → Nat) (x y : α) : Bool := decide (r x ≤ r y)

theorem le_lt_eq (r : α → Nat) (x y : α) (h : r x ≠ r y) :
    le r x y = lt r x y := by
  unfold le lt
  have he : r x ≤ r y ↔ r x < r y := by omega
  simp [he]

theorem lt_flip (r : α → Nat) (x y : α) (h : r x ≠ r y) :
    (lt r x y ^^ lt r y x) = true := by
  unfold lt
  by_cases hh : r x < r y
  · have hh' : ¬r y < r x := by omega
    simp [hh, hh']
  · have hh' : r y < r x := by omega
    simp [hh, hh']

theorem le_xor_lt (r : α → Nat) (x y : α) :
    (le r x y ^^ lt r x y) = decide (r x = r y) := by
  unfold le lt
  by_cases h : r x = r y
  · simp [h]
  · by_cases h' : r x < r y
    · have h'' : r x ≤ r y := by omega
      simp [h,h',h'']
    · have h'' : ¬r x ≤ r y := by omega
      simp [h,h',h'']

theorem px_eq_absent (l : List α) (r : α → Nat) (y : α)
    (hr : Function.Injective r) (hy : y ∉ l) :
    px l (fun x => decide (r x = r y)) = false := by
  rw [← px_false l]
  apply px_ext_mem
  intro x hx
  have hn : r x ≠ r y := by
    intro h
    exact hy (hr h ▸ hx)
  simp [hn]

theorem px_eq_present (l : List α) (r : α → Nat) (y : α)
    (hr : Function.Injective r) (hn : l.Nodup) (hy : y ∈ l) :
    px l (fun x => decide (r x = r y)) = true := by
  induction l with
  | nil => simp at hy
  | cons a l ih =>
    obtain ⟨ha, hl⟩ := List.nodup_cons.mp hn
    by_cases h : a = y
    · subst a
      simp [px, px_eq_absent l r y hr ha]
    · have h' : r a ≠ r y := fun he => h (hr he)
      have hy' : y ∈ l := by
        simpa [Ne.symm h] using hy
      simp [px, h', ih hl hy']


-- The pair e_x,o_(B x) occurs at positions 2*r x and 2*r(B x)+1.
-- This four-comparison formula agrees with strict interleaving when endpoints
-- are distinct; its extension to shared endpoints is used for cancellation.
def q (r : α → Nat) (B C : α → α) (x y : α) : Bool :=
  lt r y x ^^ le r y (B x) ^^ lt r (C y) x ^^ lt r (C y) (B x)

theorem xor_dup (a b : Bool) : (a ^^ (a ^^ b)) = b := by
  cases a <;> cases b <;> decide

theorem same_point (r : α → Nat) (B C : α → α) (x : α)
    (hbc : r (B x) ≠ r (C x))
    (hc : B (C x) = C (B x)) :
    (q r B B x (C x) ^^ q r C C x (B x)) =
      (true ^^ lt r (C x) x ^^ lt r (B x) x ^^
       lt r (C (B x)) (B x) ^^ lt r (B (C x)) (C x)) := by
  unfold q
  rw [le_lt_eq r (C x) (B x) (Ne.symm hbc),
      le_lt_eq r (B x) (C x) hbc, hc]
  have hf := lt_flip r (B x) (C x) hbc
  generalize lt r (C x) x = a
  generalize lt r (B x) x = b
  generalize lt r (C (B x)) x = c
  generalize lt r (C (B x)) (B x) = d
  generalize lt r (C (B x)) (C x) = e
  generalize lt r (B x) (C x) = f at *
  generalize lt r (C x) (B x) = g at *
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases g <;> simp_all

theorem same_total (l : List α) (r : α → Nat) (B C : α → α)
    (hB : (l.map B).Perm l) (hC : (l.map C).Perm l)
    (hbc : ∀ x, r (B x) ≠ r (C x))
    (hc : ∀ x, B (C x) = C (B x)) :
    px l (fun x => q r B B x (C x) ^^ q r C C x (B x)) =
      decide (l.length % 2 = 1) := by
  have hp := px_ext l _ _ (fun x => same_point r B C x (hbc x) (hc x))
  rw [hp]
  simp only [px_xor, px_true]
  have h1 := px_reindex l B (fun x => lt r (C x) x) hB
  have h2 := px_reindex l C (fun x => lt r (B x) x) hC
  rw [h1,h2]
  generalize decide (l.length % 2 = 1) = p
  generalize px l (fun x => lt r (C x) x) = a
  generalize px l (fun x => lt r (B x) x) = b
  cases p <;> cases a <;> cases b <;> decide

theorem mixed_row (l : List α) (r : α → Nat) (B C : α → α) (x : α)
    (hC : (l.map C).Perm l) (hr : Function.Injective r)
    (hn : l.Nodup) (hx : B x ∈ l) :
    px l (q r B C x) = true := by
  unfold q
  simp only [px_xor]
  have h1 := px_reindex l C (fun y => lt r y x) hC
  have h2 := px_reindex l C (fun y => lt r y (B x)) hC
  rw [h1,h2]
  have hh : (px l (fun y => le r y (B x)) ^^ px l (fun y => lt r y (B x))) = true := by
    rw [← px_xor]
    have h := px_ext l _ _ (fun y => le_xor_lt r y (B x))
    rw [h]
    exact px_eq_present l r (B x) hr hn hx
  generalize px l (fun y => lt r y x) = a
  generalize px l (fun y => le r y (B x)) = b at *
  generalize px l (fun y => lt r y (B x)) = c at *
  cases a <;> cases b <;> cases c <;> simp_all

theorem mixed_all (l : List α) (r : α → Nat) (B C : α → α)
    (hC : (l.map C).Perm l) (hr : Function.Injective r)
    (hn : l.Nodup) (hall : ∀ x, x ∈ l) :
    px l (fun x => px l (q r B C x)) = decide (l.length % 2 = 1) := by
  rw [← px_true]
  exact px_ext l _ _ (fun x => mixed_row l r B C x hC hr hn (hall (B x)))


local instance : Std.Associative Bool.xor := ⟨Bool.xor_assoc⟩
local instance : Std.Commutative Bool.xor := ⟨Bool.xor_comm⟩

def forbiddenQ (r : α → Nat) (B C CI : α → α) (x : α) : Bool :=
  q r B C x x ^^ q r B C x (CI (B x)) ^^
  q r B C x (CI x) ^^ q r B C x (B x)

theorem forbidden_point (r : α → Nat) (B C CI : α → α) (x : α)
    (hB : r x ≠ r (B x))
    (hU : r (CI (B x)) ≠ r (B x))
    (hV : r (CI x) ≠ r (B x))
    (hC1 : C (CI (B x)) = B x)
    (hC2 : C (CI x) = x) :
    forbiddenQ r B C CI x =
      (true ^^ lt r (C x) x ^^ lt r (C x) (B x) ^^
       lt r (CI (B x)) x ^^ lt r (CI (B x)) (B x) ^^
       lt r (CI x) x ^^ lt r (CI x) (B x) ^^
       lt r (C (B x)) x ^^ lt r (C (B x)) (B x)) := by
  unfold forbiddenQ q
  rw [hC1, hC2, le_lt_eq r x (B x) hB,
      le_lt_eq r (CI (B x)) (B x) hU, le_lt_eq r (CI x) (B x) hV]
  have hlt : ∀ a : α, lt r a a = false := by intro a; simp [lt]
  have hle : ∀ a : α, le r a a = true := by intro a; simp [le]
  simp only [hlt, hle, Bool.false_xor, Bool.xor_false]
  calc
    _ = ((lt r x (B x) ^^ lt r x (B x)) ^^
         (lt r (B x) x ^^ lt r (B x) x) ^^
         true ^^ lt r (C x) x ^^ lt r (C x) (B x) ^^
         lt r (CI (B x)) x ^^ lt r (CI (B x)) (B x) ^^
         lt r (CI x) x ^^ lt r (CI x) (B x) ^^
         lt r (C (B x)) x ^^ lt r (C (B x)) (B x)) := by ac_rfl
    _ = _ := by simp only [Bool.xor_self, Bool.false_xor]

theorem px_flip (l : List α) (r : α → Nat) (f g : α → α)
    (h : ∀ x, r (f x) ≠ r (g x)) :
    (px l (fun x => lt r (f x) (g x)) ^^
     px l (fun x => lt r (g x) (f x))) =
       decide (l.length % 2 = 1) := by
  rw [← px_xor]
  have he := px_ext l _ _ (fun x => lt_flip r (f x) (g x) (h x))
  rw [he,px_true]

theorem forbidden_total (l : List α) (r : α → Nat) (B C CI : α → α)
    (hBperm : (l.map B).Perm l) (hCperm : (l.map C).Perm l)
    (hB : ∀ x, r x ≠ r (B x))
    (hC : ∀ x, r (C x) ≠ r x)
    (hU : ∀ x, r (CI (B x)) ≠ r (B x))
    (hV : ∀ x, r (CI x) ≠ r (B x))
    (hBC : ∀ x, r (C x) ≠ r (B x))
    (hCB : ∀ x, r (C (B x)) ≠ r x)
    (hcomm : ∀ x, B (C x) = C (B x))
    (hCI : ∀ x, C (CI x) = x)
    (hIC : ∀ x, CI (C x) = x) :
    px l (forbiddenQ r B C CI) = decide (l.length % 2 = 1) := by
  have hp := px_ext l _ _ (fun x =>
    forbidden_point r B C CI x (hB x) (hU x) (hV x) (hCI (B x)) (hCI x))
  rw [hp]
  simp only [px_xor, px_true]
  -- Pair 1: the comparison with C and the comparison with its inverse.
  have h1r := px_reindex l C (fun x => lt r (CI x) x) hCperm
  simp only [hIC] at h1r
  have h1f := px_flip l r C id (fun x => hC x)
  simp only [id] at h1f
  have h1 : (px l (fun x => lt r (C x) x) ^^
      px l (fun x => lt r (CI x) x)) = decide (l.length % 2 = 1) := by
    rw [← h1r]
    exact h1f
  -- Pair 2: translate the CI(B x) comparison by C.
  have h2r := px_reindex l C (fun x => lt r (CI (B x)) x) hCperm
  simp only [hcomm, hIC] at h2r
  have h2 : (px l (fun x => lt r (C x) (B x)) ^^
      px l (fun x => lt r (CI (B x)) x)) = decide (l.length % 2 = 1) := by
    rw [← h2r]
    exact px_flip l r C B hBC
  -- Pair 3: reindex both sides by B, then use pair 1.
  have h3r := px_reindex l B (fun x => lt r (CI x) x) hBperm
  have h3s := px_reindex l B (fun x => lt r (C x) x) hBperm
  have h3 : (px l (fun x => lt r (CI (B x)) (B x)) ^^
      px l (fun x => lt r (C (B x)) (B x))) = decide (l.length % 2 = 1) := by
    rw [h3r,h3s, Bool.xor_comm]
    exact h1
  -- Pair 4: translate the CI x comparison by C.
  have h4r := px_reindex l C (fun x => lt r (CI x) (B x)) hCperm
  simp only [hIC, hcomm] at h4r
  have h4 : (px l (fun x => lt r (CI x) (B x)) ^^
      px l (fun x => lt r (C (B x)) x)) = decide (l.length % 2 = 1) := by
    rw [← h4r, Bool.xor_comm]
    exact px_flip l r (fun x => C (B x)) id hCB
  calc
    _ = (decide (l.length % 2 = 1) ^^
        (px l (fun x => lt r (C x) x) ^^ px l (fun x => lt r (CI x) x)) ^^
        (px l (fun x => lt r (C x) (B x)) ^^ px l (fun x => lt r (CI (B x)) x)) ^^
        (px l (fun x => lt r (CI (B x)) (B x)) ^^ px l (fun x => lt r (C (B x)) (B x))) ^^
        (px l (fun x => lt r (CI x) (B x)) ^^ px l (fun x => lt r (C (B x)) x))) := by ac_rfl
    _ = _ := by
      rw [h1,h2,h3,h4]
      generalize decide (l.length % 2 = 1) = p
      cases p <;> decide


def eqr (r : α → Nat) (x y : α) : Bool := decide (r x = r y)

theorem eqr_symm (r : α → Nat) (x y : α) : eqr r x y = eqr r y x := by
  simp [eqr, eq_comm]

def mask (r : α → Nat) (xs : List α) (y : α) : Bool :=
  px xs (fun x => eqr r x y)

theorem mask_membership (r : α → Nat) (xs : List α) (y : α)
    (hr : Function.Injective r) (hn : xs.Nodup) :
    mask r xs y = true ↔ y ∈ xs := by
  unfold mask eqr
  by_cases h : y ∈ xs
  · rw [px_eq_present xs r y hr hn h]
    simp [h]
  · rw [px_eq_absent xs r y hr h]
    simp [h]

theorem px_and (l : List α) (b : Bool) (f : α → Bool) :
    (b && px l f) = px l (fun x => b && f x) := by
  cases b
  · simp [px_false]
  · simp

theorem px_swap {β : Type} (l : List α) (k : List β) (f : α → β → Bool) :
    px l (fun x => px k (fun y => f x y)) =
    px k (fun y => px l (fun x => f x y)) := by
  induction l with
  | nil => simp [px, px_false]
  | cons a l ih =>
    simp only [px]
    rw [px_xor, ih]

theorem px_single (l : List α) (r : α → Nat) (z : α) (f : α → Bool)
    (hr : Function.Injective r) (hn : l.Nodup) (hz : z ∈ l) :
    px l (fun y => f y && eqr r z y) = f z := by
  have he : ∀ y, (f y && eqr r z y) = (f z && decide (r y = r z)) := by
    intro y
    by_cases h : y = z
    · subst y
      simp [eqr]
    · have h' : r y ≠ r z := fun e => h (hr e)
      simp [eqr, h', Ne.symm h']
  rw [px_ext l _ _ he, ← px_and, px_eq_present l r z hr hn hz]
  simp

theorem px_mask (l k : List α) (r : α → Nat) (f : α → Bool)
    (hr : Function.Injective r) (hn : l.Nodup) (hall : ∀ z, z ∈ l) :
    px l (fun y => f y && mask r k y) = px k f := by
  have he : ∀ y, (f y && mask r k y) =
      px k (fun z => f y && eqr r z y) := by
    intro y
    exact px_and k (f y) (fun z => eqr r z y)
  rw [px_ext l _ _ he, px_swap]
  exact px_ext k _ _ (fun z => px_single l r z f hr hn (hall z))

theorem split_bit (a b : Bool) : a = ((a && !b) ^^ (a && b)) := by
  cases a <;> cases b <;> decide

theorem px_complement_mask (l k : List α) (r : α → Nat) (f : α → Bool)
    (hr : Function.Injective r) (hn : l.Nodup) (hall : ∀ z, z ∈ l) :
    px l (fun y => f y && !mask r k y) = (px l f ^^ px k f) := by
  have he : px l f = (px l (fun y => f y && !mask r k y) ^^ px k f) := by
    calc
      _ = px l (fun y => (f y && !mask r k y) ^^ (f y && mask r k y)) :=
        px_ext l _ _ (fun y => split_bit (f y) (mask r k y))
      _ = _ := by rw [px_xor, px_mask l k r f hr hn hall]
  rw [he, Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

def forbiddenList (B CI : α → α) (x : α) : List α :=
  [x, CI (B x), CI x, B x]

theorem forbidden_list_nodup (B C CI : α → α) (x : α)
    (hB : x ≠ B x) (hC : C x ≠ x) (hBC : C x ≠ B x)
    (hU : CI (B x) ≠ B x) (hV : CI x ≠ B x)
    (hCI : ∀ y, C (CI y) = y) :
    (forbiddenList B CI x).Nodup := by
  have h1 : x ≠ CI (B x) := by
    intro h
    apply hBC
    calc
      C x = C (CI (B x)) := congrArg C h
      _ = B x := hCI _
  have h2 : x ≠ CI x := by
    intro h
    apply hC
    calc
      C x = C (CI x) := congrArg C h
      _ = x := hCI _
  have h3 : CI (B x) ≠ CI x := by
    intro h
    apply hB
    have hh := congrArg C h
    simpa only [hCI] using hh.symm
  simp [forbiddenList, h1,h2,h3,hB,hU,hV]

def remoteMixed (l : List α) (r : α → Nat) (B C CI : α → α) : Bool :=
  px l (fun x => px l (fun y => q r B C x y && !mask r (forbiddenList B CI x) y))

theorem mixed_remote_zero (l : List α) (r : α → Nat) (B C CI : α → α)
    (hr : Function.Injective r) (hn : l.Nodup) (hall : ∀ z, z ∈ l)
    (hBperm : (l.map B).Perm l) (hCperm : (l.map C).Perm l)
    (hB : ∀ x, r x ≠ r (B x))
    (hC : ∀ x, r (C x) ≠ r x)
    (hU : ∀ x, r (CI (B x)) ≠ r (B x))
    (hV : ∀ x, r (CI x) ≠ r (B x))
    (hBC : ∀ x, r (C x) ≠ r (B x))
    (hCB : ∀ x, r (C (B x)) ≠ r x)
    (hcomm : ∀ x, B (C x) = C (B x))
    (hCI : ∀ x, C (CI x) = x)
    (hIC : ∀ x, CI (C x) = x) :
    remoteMixed l r B C CI = false := by
  unfold remoteMixed
  have he : ∀ x, px l (fun y => q r B C x y && !mask r (forbiddenList B CI x) y) =
      (px l (q r B C x) ^^ forbiddenQ r B C CI x) := by
    intro x
    rw [px_complement_mask l (forbiddenList B CI x) r (q r B C x) hr hn hall]
    simp only [forbiddenList, forbiddenQ, px, Bool.xor_false, Bool.xor_assoc]
  rw [px_ext l _ _ he, px_xor,
      mixed_all l r B C hCperm hr hn hall,
      forbidden_total l r B C CI hBperm hCperm hB hC hU hV hBC hCB hcomm hCI hIC,
      Bool.xor_self]

theorem selected_crossing_parity (l : List α) (r : α → Nat) (B C CI : α → α)
    (hr : Function.Injective r) (hn : l.Nodup) (hall : ∀ z, z ∈ l)
    (hBperm : (l.map B).Perm l) (hCperm : (l.map C).Perm l)
    (hB : ∀ x, r x ≠ r (B x))
    (hC : ∀ x, r (C x) ≠ r x)
    (hU : ∀ x, r (CI (B x)) ≠ r (B x))
    (hV : ∀ x, r (CI x) ≠ r (B x))
    (hBC : ∀ x, r (C x) ≠ r (B x))
    (hCB : ∀ x, r (C (B x)) ≠ r x)
    (hcomm : ∀ x, B (C x) = C (B x))
    (hCI : ∀ x, C (CI x) = x)
    (hIC : ∀ x, CI (C x) = x) :
    (px l (fun x => q r B B x (C x) ^^ q r C C x (B x)) ^^
      remoteMixed l r B C CI) = decide (l.length % 2 = 1) := by
  rw [same_total l r B C hBperm hCperm (fun x => Ne.symm (hBC x)) hcomm,
      mixed_remote_zero l r B C CI hr hn hall hBperm hCperm hB hC hU hV hBC hCB hcomm hCI hIC,
      Bool.xor_false]


def between (u v w : Nat) : Bool :=
  decide ((u < w ∧ w < v) ∨ (v < w ∧ w < u))

theorem between_xor (u v w : Nat) (hu : w ≠ u) (hv : w ≠ v) :
    between u v w = (decide (w < u) ^^ decide (w < v)) := by
  unfold between
  by_cases h1 : w < u <;> by_cases h2 : w < v
  all_goals
    have hh : ((u < w ∧ w < v) ∨ (v < w ∧ w < u)) ↔
        ((w < u ∧ ¬w < v) ∨ (¬w < u ∧ w < v)) := by omega
    simp [h1,h2] <;> omega

def chordCross (r : α → Nat) (B C : α → α) (x y : α) : Bool :=
  between (2*r x) (2*r (B x)+1) (2*r y) ^^
  between (2*r x) (2*r (B x)+1) (2*r (C y)+1)

theorem chordCross_correct (r : α → Nat) (B C : α → α) (x y : α)
    (hx : r y ≠ r x) (hy : r (C y) ≠ r (B x)) :
    chordCross r B C x y = q r B C x y := by
  unfold chordCross q lt le
  rw [between_xor _ _ _ (by omega) (by omega),
      between_xor _ _ _ (by omega) (by omega)]
  have he1 : 2*r y < 2*r x ↔ r y < r x := by omega
  have he2 : 2*r y < 2*r (B x)+1 ↔ r y ≤ r (B x) := by omega
  have he3 : 2*r (C y)+1 < 2*r x ↔ r (C y) < r x := by omega
  have he4 : 2*r (C y)+1 < 2*r (B x)+1 ↔ r (C y) < r (B x) := by omega
  simp only [he1,he2,he3,he4]
  ac_rfl

inductive Offset where | z | b | bi | c | ci | bci | cbi
  deriving DecidableEq, Repr
open Offset

def shift7 (B C BI CI : α → α) (x : α) : Offset → α
  | z => x
  | b => B x
  | bi => BI x
  | c => C x
  | ci => CI x
  | bci => B (CI x)
  | cbi => C (BI x)

structure ShiftSystem (α : Type) where
  B : α → α
  C : α → α
  BI : α → α
  CI : α → α
  bbi : ∀ x, B (BI x) = x
  bib : ∀ x, BI (B x) = x
  cci : ∀ x, C (CI x) = x
  cic : ∀ x, CI (C x) = x
  bc : ∀ x, B (C x) = C (B x)
  bci_comm : ∀ x, B (CI x) = CI (B x)
  cbi_comm : ∀ x, C (BI x) = BI (C x)
  sep : ∀ x, Function.Injective (shift7 B C BI CI x)

def sh (S : ShiftSystem α) (x : α) (t : Offset) : α :=
  shift7 S.B S.C S.BI S.CI x t

theorem sh_inj (S : ShiftSystem α) (x : α) : Function.Injective (sh S x) :=
  S.sep x

theorem sh_ne (S : ShiftSystem α) (x : α) (t u : Offset) (h : t ≠ u) :
    sh S x t ≠ sh S x u := fun he => h (sh_inj S x he)

theorem sh_rank_ne (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (x : α) (t u : Offset) (h : t ≠ u) :
    r (sh S x t) ≠ r (sh S x u) := fun he => sh_ne S x t u h (hr he)

inductive Kind where | A | B | C
  deriving DecidableEq, Repr
open Kind

def O (S : ShiftSystem α) : Kind → α → α
  | A => id
  | B => S.B
  | C => S.C

def I (S : ShiftSystem α) : Kind → α → α
  | A => id
  | B => S.BI
  | C => S.CI

theorem OI (S : ShiftSystem α) (t : Kind) (x : α) :
    O S t (I S t x) = x := by cases t <;> simp [O,I,S.bbi,S.cci]

theorem IO (S : ShiftSystem α) (t : Kind) (x : α) :
    I S t (O S t x) = x := by cases t <;> simp [O,I,S.bib,S.cic]

theorem O_inj (S : ShiftSystem α) (t : Kind) : Function.Injective (O S t) := by
  intro x y he
  have h := congrArg (I S t) he
  simpa only [IO] using h

theorem eqr_move_O (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t : Kind) (x y : α) :
    eqr r (O S t x) y = eqr r x (I S t y) := by
  have he : r (O S t x) = r y ↔ r x = r (I S t y) := by
    constructor
    · intro h
      have hh := congrArg (I S t) (hr h)
      simpa only [IO] using congrArg r hh
    · intro h
      have hh := congrArg (O S t) (hr h)
      simpa only [OI] using congrArg r hh
  simp [eqr,he]

theorem eqr_move_I (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t : Kind) (x y : α) :
    eqr r x (I S t y) = eqr r (O S t x) y :=
  (eqr_move_O S r hr t x y).symm

-- A near pair shares an endpoint or has adjacent endpoints in the
-- literal bipartite graph whose three perfect matchings are O(A/B/C).
def near (S : ShiftSystem α) (r : α → Nat) (t u : Kind) (x y : α) : Bool :=
  eqr r x y || eqr r (O S t x) (O S u y) ||
  eqr r x (O S u y) || eqr r (S.B x) (O S u y) || eqr r (S.C x) (O S u y) ||
  eqr r (O S t x) y || eqr r (O S t x) (S.B y) || eqr r (O S t x) (S.C y)

-- For same-type pairs, 0 and four differences are near; for mixed
-- pairs, the four offsets in the complement mask are exactly near.
def nearOff : Kind → Kind → List Offset
  | A,A => [z,b,bi,c,ci]
  | B,B => [z,b,bi,bci,cbi]
  | C,C => [z,c,ci,bci,cbi]
  | A,B => [z,bi,cbi,ci]
  | A,C => [z,ci,bci,bi]
  | B,A => [z,b,bci,c]
  | B,C => [z,bci,ci,b]
  | C,A => [z,c,cbi,b]
  | C,B => [z,cbi,bi,c]

def nearList (S : ShiftSystem α) (t u : Kind) (x : α) : List α :=
  (nearOff t u).map (sh S x)

def sameOff : Kind → List Offset
  | A => [bci,cbi]
  | B => [c,ci]
  | C => [b,bi]

def sameList (S : ShiftSystem α) (t : Kind) (x : α) : List α :=
  (sameOff t).map (sh S x)

def orMask (r : α → Nat) : List α → α → Bool
  | [], _ => false
  | x :: xs, y => eqr r x y || orMask r xs y

def selected (S : ShiftSystem α) (r : α → Nat) (t u : Kind) (x y : α) : Bool :=
  if t = u then mask r (sameList S t x) y
  else true ^^ mask r (nearList S t u x) y

theorem mask_eq_orMask (r : α → Nat) (l : List α) (y : α)
    (hr : Function.Injective r) (hn : l.Nodup) :
    mask r l y = orMask r l y := by
  have hor : orMask r l y = true ↔ y ∈ l := by
    induction l with
    | nil => simp [orMask]
    | cons a l ih =>
      have he : r a = r y ↔ y = a := by
        constructor
        · intro h; exact (hr h).symm
        · intro h; rw [h]
      have hnd := (List.nodup_cons.mp hn).2
      simp only [orMask, Bool.or_eq_true, eqr, decide_eq_true_eq,
        List.mem_cons, he]
      rw [ih hnd]
  have hm := mask_membership r l y hr hn
  cases h1 : mask r l y <;> cases h2 : orMask r l y <;> simp_all


theorem eqr_move_O_right (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t : Kind) (x y : α) :
    eqr r x (O S t y) = eqr r (I S t x) y := by
  rw [eqr_symm r x (O S t y), eqr_move_O S r hr, eqr_symm]

theorem nearOff_nodup (t u : Kind) : (nearOff t u).Nodup := by
  cases t <;> cases u <;> decide

theorem sameOff_nodup (t : Kind) : (sameOff t).Nodup := by
  cases t <;> decide

theorem map_sh_nodup (S : ShiftSystem α) (x : α) (l : List Offset)
    (h : l.Nodup) : (l.map (sh S x)).Nodup := by
  rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
  exact (List.nodup_iff_pairwise_ne.mp h).imp (fun hn => fun he => hn (sh_inj S x he))

theorem nearList_nodup (S : ShiftSystem α) (t u : Kind) (x : α) :
    (nearList S t u x).Nodup := map_sh_nodup S x _ (nearOff_nodup t u)

theorem sameList_nodup (S : ShiftSystem α) (t : Kind) (x : α) :
    (sameList S t x).Nodup := map_sh_nodup S x _ (sameOff_nodup t)

theorem or_dup (a b : Bool) : (a || (a || b)) = (a || b) := by
  cases a <;> cases b <;> decide

theorem near_exact (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t u : Kind) (x y : α) :
    near S r t u x y = orMask r (nearList S t u x) y := by
  -- Express literal adjacency via all three endpoint shifts.
  change (eqr r x y || eqr r (O S t x) (O S u y) ||
    eqr r x (O S u y) || eqr r (O S B x) (O S u y) ||
    eqr r (O S C x) (O S u y) || eqr r (O S t x) y ||
    eqr r (O S t x) (O S B y) || eqr r (O S t x) (O S C y)) = _
  simp only [eqr_move_O_right S r hr]
  cases t <;> cases u <;>
    simp only [O,I,id, nearList,nearOff, List.map_cons,List.map_nil,
      orMask, sh,shift7, S.bib,S.cic, ← S.bci_comm, ← S.cbi_comm,
      Bool.or_false,Bool.false_or]
  all_goals simp only [Bool.or_assoc,Bool.or_comm,Bool.or_left_comm,Bool.or_self,or_dup]

theorem same_near_disjoint (t : Kind) (u : Offset) :
    ¬ (u ∈ sameOff t ∧ u ∈ nearOff t t) := by
  cases t <;> cases u <;> decide

theorem selected_remote (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t u : Kind) (x y : α) : (selected S r t u x y && near S r t u x y) = false := by
  rw [near_exact S r hr, ← mask_eq_orMask r _ y hr (nearList_nodup S t u x)]
  unfold selected
  split
  · rename_i h
    subst u
    cases h1 : mask r (sameList S t x) y <;> cases h2 : mask r (nearList S t t x) y <;> simp
    have hm1 := (mask_membership r _ y hr (sameList_nodup S t x)).mp h1
    have hm2 := (mask_membership r _ y hr (nearList_nodup S t t x)).mp h2
    obtain ⟨a,ha,ha'⟩ := List.mem_map.mp hm1
    obtain ⟨b,hb,hb'⟩ := List.mem_map.mp hm2
    have he : a=b := sh_inj S x (ha'.trans hb'.symm)
    subst b
    exact same_near_disjoint t a ⟨ha,hb⟩
  · cases mask r (nearList S t u x) y <;> decide

def eParity (S : ShiftSystem α) (r : α → Nat) (t : Kind) (x y : α) : Bool :=
  selected S r t A x y ^^ selected S r t B x y ^^ selected S r t C x y

def oParity (S : ShiftSystem α) (r : α → Nat) (t : Kind) (x y : α) : Bool :=
  selected S r t A x (I S A y) ^^ selected S r t B x (I S B y) ^^
  selected S r t C x (I S C y)

theorem partner_even_e (S : ShiftSystem α) (r : α → Nat) (t : Kind) (x y : α) :
    eParity S r t x y = false := by
  cases t <;> simp only [eParity,selected, show A ≠ B by decide, show A ≠ C by decide,
      show B ≠ A by decide, show B ≠ C by decide, show C ≠ A by decide, show C ≠ B by decide, ite_eq_left, ite_false,
      nearList,nearOff,sameList,sameOff,List.map_cons,List.map_nil,mask,px,
      sh,shift7,Bool.xor_false]
  all_goals simp only [Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm,Bool.xor_self,xor_dup,Bool.false_xor,Bool.xor_false]

theorem partner_even_o (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t : Kind) (x y : α) : oParity S r t x y = false := by
  cases t <;> simp only [oParity,selected,show A ≠ B by decide, show A ≠ C by decide,
      show B ≠ A by decide, show B ≠ C by decide, show C ≠ A by decide, show C ≠ B by decide, ite_eq_left, ite_false,
      nearList,nearOff,sameList,sameOff,List.map_cons,List.map_nil,mask,px,
      sh,shift7,Bool.xor_false,eqr_move_I S r hr]
  all_goals simp only [O,I,id,S.bbi,S.bib,S.cci,S.cic,S.bc,
      S.bci_comm,S.cbi_comm]
  all_goals simp only [Bool.xor_assoc,Bool.xor_comm,Bool.xor_left_comm,Bool.xor_self,xor_dup,Bool.false_xor,Bool.xor_false]


theorem near_symmetric (S : ShiftSystem α) (r : α → Nat) (t u : Kind) (x y : α) :
    near S r t u x y = near S r u t y x := by
  unfold near
  simp only [eqr_symm r x y, eqr_symm r (O S t x) (O S u y),
    eqr_symm r x (O S u y), eqr_symm r (S.B x) (O S u y),
    eqr_symm r (S.C x) (O S u y), eqr_symm r (O S t x) y,
    eqr_symm r (O S t x) (S.B y), eqr_symm r (O S t x) (S.C y)]
  simp only [Bool.or_assoc, Bool.or_comm, Bool.or_left_comm]

theorem eqr_move_I_left (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t : Kind) (x y : α) :
    eqr r (I S t x) y = eqr r x (O S t y) := by
  rw [eqr_symm r (I S t x) y, eqr_move_I S r hr, eqr_symm]

theorem same_symmetric (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t : Kind) (x y : α) :
    mask r (sameList S t x) y = mask r (sameList S t y) x := by
  cases t
  · change (eqr r (O S B (I S C x)) y ^^ (eqr r (O S C (I S B x)) y ^^ false)) =
      (eqr r (O S B (I S C y)) x ^^ (eqr r (O S C (I S B y)) x ^^ false))
    rw [eqr_move_O S r hr B (I S C x) y, eqr_move_O S r hr C (I S B x) y,
        eqr_move_I_left S r hr C, eqr_move_I_left S r hr B,
        eqr_symm r x (O S C (I S B y)), eqr_symm r x (O S B (I S C y))]
    simp only [Bool.xor_false, Bool.false_xor, Bool.xor_comm]
  · change (eqr r (O S C x) y ^^ (eqr r (I S C x) y ^^ false)) =
      (eqr r (O S C y) x ^^ (eqr r (I S C y) x ^^ false))
    rw [eqr_move_O S r hr C x y, eqr_move_I_left S r hr C x y,
      eqr_symm r x (I S C y),eqr_symm r x (O S C y)]
    simp only [Bool.xor_false, Bool.false_xor, Bool.xor_comm]
  · change (eqr r (O S B x) y ^^ (eqr r (I S B x) y ^^ false)) =
      (eqr r (O S B y) x ^^ (eqr r (I S B y) x ^^ false))
    rw [eqr_move_O S r hr B x y, eqr_move_I_left S r hr B x y,
      eqr_symm r x (I S B y),eqr_symm r x (O S B y)]
    simp only [Bool.xor_false, Bool.false_xor, Bool.xor_comm]

theorem selected_symmetric (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t u : Kind) (x y : α) :
    selected S r t u x y = selected S r u t y x := by
  by_cases h : t=u
  · subst u
    simp only [selected, ite_eq_left, same_symmetric S r hr]
  · simp only [selected, ite_eq_right h, ite_eq_right (Ne.symm h),
      mask_eq_orMask r _ y hr (nearList_nodup S t u x),
      mask_eq_orMask r _ x hr (nearList_nodup S u t y),
      ← near_exact S r hr, near_symmetric S r t u x y]

theorem no_two_cycle_B (S : ShiftSystem α) (x : α) : S.B (S.B x) ≠ x := by
  intro h
  have he := congrArg S.BI h
  rw [S.bib] at he
  exact sh_ne S x b bi (by decide) he

theorem no_two_cycle_C (S : ShiftSystem α) (x : α) : S.C (S.C x) ≠ x := by
  intro h
  have he := congrArg S.CI h
  rw [S.cic] at he
  exact sh_ne S x c ci (by decide) he

theorem pair_unique (T : α → α) (x y : α) (hT : ∀ z, T (T z) ≠ z)
    (h : (x=y ∧ T x=T y) ∨ (x=T y ∧ T x=y)) : x=y := by
  rcases h with h | h
  · exact h.1
  · exact False.elim (hT y (h.1 ▸ h.2))

theorem selected_endpoints (S : ShiftSystem α) (r : α → Nat) (hr : Function.Injective r)
    (t u : Kind) (x y : α) (hs : selected S r t u x y = true) :
    r y ≠ r x ∧ r (O S u y) ≠ r (O S t x) := by
  have h := selected_remote S r hr t u x y
  simp only [hs, Bool.true_and] at h
  constructor
  · intro he
    have hh : eqr r x y = true := by simp [eqr,he.symm]
    simp [near,hh] at h
  · intro he
    have hh : eqr r (O S t x) (O S u y) = true := by simp [eqr,he.symm]
    simp [near,hh] at h

theorem A_no_cross (r : α → Nat) (C : α → α) (x y : α) :
    chordCross r id C x y = false := by
  have h : ∀ w : Nat, between (2*r x) (2*r x+1) w = false := by
    intro w
    unfold between
    have hh : ¬((2*r x < w ∧ w < 2*r x+1) ∨
        (2*r x+1 < w ∧ w < 2*r x)) := by omega
    simp [hh]
  simp only [chordCross,id,h,Bool.xor_self]

theorem chordCross_symmetric (r : α → Nat) (B C : α → α) (x y : α)
    (hx : r y ≠ r x) (hy : r (C y) ≠ r (B x)) :
    chordCross r B C x y = chordCross r C B y x := by
  rw [chordCross_correct r B C x y hx hy, chordCross_correct r C B y x (Ne.symm hx) (Ne.symm hy)]
  unfold q
  have h1 := lt_flip r y x hx
  have h2 := lt_flip r (C y) (B x) hy
  have h3 : (le r y (B x) ^^ lt r (B x) y) = true := by
    unfold le lt
    by_cases h : r y ≤ r (B x)
    · have h' : ¬r (B x)<r y := by omega
      simp [h,h']
    · have h' : r (B x)<r y := by omega
      simp [h,h']
  have h4 : (lt r (C y) x ^^ le r x (C y)) = true := by
    unfold le lt
    by_cases h : r (C y)<r x
    · have h' : ¬r x ≤ r (C y) := by omega
      simp [h,h']
    · have h' : r x ≤ r (C y) := by omega
      simp [h,h']
  have hh :
      ((lt r y x ^^ le r y (B x) ^^ lt r (C y) x ^^ lt r (C y) (B x)) ^^
       (lt r x y ^^ le r x (C y) ^^ lt r (B x) y ^^ lt r (B x) (C y))) = false := by
    calc
      _ = ((lt r y x ^^ lt r x y) ^^
           (lt r (C y) (B x) ^^ lt r (B x) (C y)) ^^
           (le r y (B x) ^^ lt r (B x) y) ^^
           (lt r (C y) x ^^ le r x (C y))) := by ac_rfl
      _ = _ := by simp [h1,h2,h3,h4]
  generalize (lt r y x ^^ le r y (B x) ^^ lt r (C y) x ^^ lt r (C y) (B x)) = a at *
  generalize (lt r x y ^^ le r x (C y) ^^ lt r (B x) y ^^ lt r (B x) (C y)) = b at *
  cases a <;> cases b <;> simp_all

theorem full_enum_perm [DecidableEq α] (l : List α) (f g : α → α)
    (hn : l.Nodup) (hall : ∀ x, x ∈ l)
    (hf : ∀ x, g (f x)=x) (hg : ∀ x, f (g x)=x) :
    (l.map f).Perm l := by
  have hf' : Function.Injective f := by
    intro x y he
    have hh := congrArg g he
    simpa only [hf] using hh
  have hn' : (l.map f).Nodup := by
    rw [List.nodup_iff_pairwise_ne, List.pairwise_map]
    exact (List.nodup_iff_pairwise_ne.mp hn).imp (fun h => fun he => h (hf' he))
  have hall' : ∀ x, x ∈ l.map f := fun x => List.mem_map.mpr ⟨g x,hall (g x),hg x⟩
  apply List.perm_iff_count.mpr
  intro x
  rw [hn.count, hn'.count]
  simp [hall,hall']

def graphParity (S : ShiftSystem α) (r : α → Nat) (l : List α) : Bool :=
  px l (fun x => chordCross r S.B S.B x (S.C x) ^^
                 chordCross r S.C S.C x (S.B x)) ^^
  px l (fun x => px l (fun y => chordCross r S.B S.C x y &&
                               selected S r B C x y))

theorem graph_crossing_parity [DecidableEq α] (S : ShiftSystem α) (r : α → Nat)
    (l : List α) (hr : Function.Injective r) (hn : l.Nodup) (hall : ∀ x, x ∈ l) :
    graphParity S r l = decide (l.length % 2 = 1) := by
  have hb : ∀ x, r x ≠ r (S.B x) := fun x => sh_rank_ne S r hr x z b (by decide)
  have hc : ∀ x, r (S.C x) ≠ r x := fun x => sh_rank_ne S r hr x c z (by decide)
  have hbc : ∀ x, r (S.C x) ≠ r (S.B x) := fun x => sh_rank_ne S r hr x c b (by decide)
  have hu : ∀ x, r (S.CI (S.B x)) ≠ r (S.B x) := by
    intro x he
    have hh := congrArg S.C (hr he)
    rw [S.cci] at hh
    exact hc (S.B x) (congrArg r hh.symm)
  have hv : ∀ x, r (S.CI x) ≠ r (S.B x) := fun x => sh_rank_ne S r hr x ci b (by decide)
  have hcb : ∀ x, r (S.C (S.B x)) ≠ r x := by
    intro x he
    have hh := congrArg S.CI (hr he)
    rw [S.cic] at hh
    exact hv x (congrArg r hh.symm)
  have hBB : ∀ x, r (S.B (S.C x)) ≠ r (S.B x) := by
    intro x he
    exact hc x (congrArg r (O_inj S B (hr he)))
  have hCC : ∀ x, r (S.C (S.B x)) ≠ r (S.C x) := by
    intro x he
    exact hb x (congrArg r (O_inj S C (hr he)).symm)
  unfold graphParity
  have h1 : ∀ x,
      (chordCross r S.B S.B x (S.C x) ^^ chordCross r S.C S.C x (S.B x)) =
      (q r S.B S.B x (S.C x) ^^ q r S.C S.C x (S.B x)) := by
    intro x
    rw [chordCross_correct _ _ _ _ _ (hc x) (hBB x),
        chordCross_correct _ _ _ _ _ (Ne.symm (hb x)) (hCC x)]
  rw [px_ext l _ _ h1]
  have h2 : ∀ x y, (chordCross r S.B S.C x y && selected S r B C x y) =
      (q r S.B S.C x y && !mask r (forbiddenList S.B S.CI x) y) := by
    intro x y
    have hs : selected S r B C x y = !mask r (forbiddenList S.B S.CI x) y := by
      simp [selected, nearList,nearOff,sh,shift7,forbiddenList,S.bci_comm]
    rw [← hs]
    cases he : selected S r B C x y
    · simp
    · have hh := selected_endpoints S r hr B C x y he
      simp only [Bool.and_true]
      exact chordCross_correct _ _ _ _ _ hh.1 hh.2
  have h3 : ∀ x, px l (fun y => chordCross r S.B S.C x y && selected S r B C x y) =
      px l (fun y => q r S.B S.C x y && !mask r (forbiddenList S.B S.CI x) y) :=
    fun x => px_ext l _ _ (h2 x)
  rw [px_ext l _ _ h3]
  exact selected_crossing_parity l r S.B S.C S.CI hr hn hall
    (full_enum_perm l S.B S.BI hn hall S.bib S.bbi)
    (full_enum_perm l S.C S.CI hn hall S.cic S.cci)
    hb hc hu hv hbc hcb S.bc S.cci S.cic

end Haar80

#print axioms Haar80.px_reindex
#print axioms Haar80.px_xor
#print axioms Haar80.px_true
#print axioms Haar80.px_eq_present
#print axioms Haar80.same_total
#print axioms Haar80.mixed_all
#print axioms Haar80.forbidden_total
#print axioms Haar80.mask_membership
#print axioms Haar80.forbidden_list_nodup
#print axioms Haar80.mixed_remote_zero
#print axioms Haar80.selected_crossing_parity
#print axioms Haar80.chordCross_correct
#print axioms Haar80.near_exact
#print axioms Haar80.selected_remote
#print axioms Haar80.selected_symmetric
#print axioms Haar80.partner_even_e
#print axioms Haar80.partner_even_o
#print axioms Haar80.no_two_cycle_B
#print axioms Haar80.no_two_cycle_C
#print axioms Haar80.pair_unique
#print axioms Haar80.A_no_cross
#print axioms Haar80.chordCross_symmetric
#print axioms Haar80.full_enum_perm
#print axioms Haar80.graph_crossing_parity
