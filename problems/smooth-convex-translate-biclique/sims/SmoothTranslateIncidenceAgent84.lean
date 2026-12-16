import Std

namespace SmoothTranslateIncidence

abbrev Point := Int × Int
abbrev Line := Int × Int

def eval (l : Line) (x : Int) : Int := l.1*x+l.2
def below (p : Point) (l : Line) : Prop := p.2 ≤ eval l p.1
def inc (p : Point) (l : Line) : Bool := decide (p.2 = eval l p.1)
def prior (ls : List Line) (p : Point) (l : Line) : Bool :=
  ls.any (fun k => inc p k && decide (k.1 < l.1))
def lo (ls : List Line) (p : Point) (l : Line) : Bool := inc p l && !prior ls p l
def hi (ls : List Line) (p : Point) (l : Line) : Bool := inc p l && prior ls p l

theorem incident_same_slope {p : Point} {l k : Line}
    (hl : inc p l = true) (hk : inc p k = true) (ha : l.1 = k.1) : l = k := by
  have hl' : p.2 = eval l p.1 := of_decide_eq_true hl
  have hk' : p.2 = eval k p.1 := of_decide_eq_true hk
  apply Prod.ext
  · exact ha
  · unfold eval at hl' hk'
    rw [ha] at hl'
    omega

theorem no_right_incidence {p q : Point} {l k : Line}
    (hl : inc p l = true) (hk : inc p k = true)
    (hql : inc q l = true) (hqk : below q k) (ha : k.1 < l.1)
    (hx : p.1 ≤ q.1) : p = q := by
  have hl' : p.2 = eval l p.1 := of_decide_eq_true hl
  have hk' : p.2 = eval k p.1 := of_decide_eq_true hk
  have hq' : q.2 = eval l q.1 := of_decide_eq_true hql
  unfold eval at hl' hk' hq'
  unfold below eval at hqk
  have hmul : l.1*(q.1-p.1) ≤ k.1*(q.1-p.1) := by
    rw [Int.mul_sub, Int.mul_sub]
    omega
  have heq : p.1 = q.1 := by
    by_cases hn : p.1 = q.1
    · exact hn
    · exfalso
      have hpos : 0 < q.1-p.1 := by omega
      have hh := Int.mul_lt_mul_of_pos_right ha hpos
      omega
  apply Prod.ext
  · exact heq
  · rw [heq] at hl'
    omega

theorem lo_unique {ls : List Line} {p : Point} {l k : Line}
    (hlmem : l ∈ ls) (hkmem : k ∈ ls)
    (hl : lo ls p l = true) (hk : lo ls p k = true) : l = k := by
  have hl' := Bool.and_eq_true_iff.mp hl
  have hk' := Bool.and_eq_true_iff.mp hk
  rcases Int.lt_trichotomy l.1 k.1 with h | h | h
  · have hh : prior ls p k = true := by
      unfold prior
      exact List.any_eq_true.mpr ⟨l, hlmem, Bool.and_eq_true_iff.mpr ⟨hl'.1, decide_eq_true h⟩⟩
    rw [hh] at hk'
    simp at hk'
  · exact incident_same_slope hl'.1 hk'.1 h
  · have hh : prior ls p l = true := by
      unfold prior
      exact List.any_eq_true.mpr ⟨k, hkmem, Bool.and_eq_true_iff.mpr ⟨hk'.1, decide_eq_true h⟩⟩
    rw [hh] at hl'
    simp at hl'

theorem hi_unique {ps : List Point} {ls : List Line} {p q : Point} {l : Line}
    (hbelow : ∀ p ∈ ps, ∀ k ∈ ls, below p k)
    (hp : p ∈ ps) (hq : q ∈ ps)
    (h1 : hi ls p l = true) (h2 : hi ls q l = true) : p = q := by
  have h1' := Bool.and_eq_true_iff.mp h1
  have h2' := Bool.and_eq_true_iff.mp h2
  rcases Int.le_total p.1 q.1 with h | h
  · obtain ⟨k, hkmem, hkk⟩ := List.any_eq_true.mp h1'.2
    have hk := Bool.and_eq_true_iff.mp hkk
    exact no_right_incidence h1'.1 hk.1 h2'.1 (hbelow q hq k hkmem) (of_decide_eq_true hk.2) h
  · obtain ⟨k, hkmem, hkk⟩ := List.any_eq_true.mp h2'.2
    have hk := Bool.and_eq_true_iff.mp hkk
    exact (no_right_incidence h2'.1 hk.1 h1'.1 (hbelow p hp k hkmem) (of_decide_eq_true hk.2) h).symm

theorem count_le_one {α : Type} (xs : List α) (f : α → Bool)
    (hn : xs.Nodup)
    (h : ∀ a ∈ xs, ∀ b ∈ xs, f a = true → f b = true → a = b) : xs.countP f ≤ 1 := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    have hn' := List.nodup_cons.mp hn
    rw [List.countP_cons]
    cases ha : f a with
    | false =>
      have hh := ih hn'.2 (fun p hp q hq h1 h2 => h p (List.mem_cons_of_mem _ hp) q (List.mem_cons_of_mem _ hq) h1 h2)
      simp [hh]
    | true =>
      have hz : xs.countP f = 0 := List.countP_eq_zero.mpr (by
        intro b hb hfb
        have hab := h a (by simp) b (List.mem_cons_of_mem _ hb) ha hfb
        exact hn'.1 (hab ▸ hb))
      simp [hz]

def pairs {α β : Type} (xs : List α) (ys : List β) (f : α → β → Bool) : Nat :=
  match xs with
  | [] => 0
  | x :: xt => ys.countP (f x) + pairs xt ys f

theorem pairs_nil_right {α β : Type} (xs : List α) (f : α → β → Bool) : pairs xs [] f = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [pairs, ih]

theorem pairs_cons_right {α β : Type} (xs : List α) (y : β) (ys : List β) (f : α → β → Bool) :
    pairs xs (y::ys) f = xs.countP (fun x => f x y) + pairs xs ys f := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    simp only [pairs, List.countP_cons, ih]
    omega

theorem pairs_swap {α β : Type} (xs : List α) (ys : List β) (f : α → β → Bool) :
    pairs xs ys f = pairs ys xs (fun y x => f x y) := by
  induction xs with
  | nil => simp [pairs, pairs_nil_right]
  | cons x xs ih =>
    simp only [pairs, pairs_cons_right, ih]

theorem pairs_row_bound {α β : Type} (xs : List α) (ys : List β) (f : α → β → Bool)
    (h : ∀ x ∈ xs, ys.countP (f x) ≤ 1) : pairs xs ys f ≤ xs.length := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    have h1 := h x (by simp)
    have h2 := ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
    simp only [pairs, List.length_cons]
    omega

theorem count_split {β : Type} (ys : List β) (f g : β → Bool) :
    ys.countP f = ys.countP (fun y => f y && !g y) + ys.countP (fun y => f y && g y) := by
  induction ys with
  | nil => simp
  | cons y ys ih =>
    simp only [List.countP_cons]
    cases f y <;> cases g y <;> simp <;> omega

theorem pairs_split {α β : Type} (xs : List α) (ys : List β) (f g : α → β → Bool) :
    pairs xs ys f = pairs xs ys (fun x y => f x y && !g x y) + pairs xs ys (fun x y => f x y && g x y) := by
  induction xs with
  | nil => simp [pairs]
  | cons x xs ih =>
    simp only [pairs]
    rw [ih, count_split ys (f x) (g x)]
    omega

/-- Universal integer-coordinate weight-cap theorem for a complete lower-halfplane biclique. -/
theorem halfplane_biclique_weight_cap (ps : List Point) (ls : List Line)
    (hp : ps.Nodup) (hl : ls.Nodup)
    (hbelow : ∀ p ∈ ps, ∀ l ∈ ls, below p l) :
    pairs ps ls inc ≤ ps.length + ls.length := by
  have hlo : pairs ps ls (lo ls) ≤ ps.length := by
    apply pairs_row_bound
    intro p hp'
    exact count_le_one ls (lo ls p) hl (fun l h1 k h2 h3 h4 => lo_unique h1 h2 h3 h4)
  have hhi : pairs ps ls (hi ls) ≤ ls.length := by
    rw [pairs_swap]
    apply pairs_row_bound
    intro l hl'
    exact count_le_one ps (fun p => hi ls p l) hp (fun p h1 q h2 h3 h4 => hi_unique hbelow h1 h2 h3 h4)
  have hs : pairs ps ls inc = pairs ps ls (lo ls) + pairs ps ls (hi ls) := pairs_split ps ls inc (prior ls)
  omega

/-- The ST grid witness uses zero-based coordinates and m^4 distinct incidences. -/
def gridPair (m : Nat) (t : Fin m × Fin (m*m) × Fin m) : Point × Line :=
  let a := t.1.val
  let b := t.2.1.val
  let x := t.2.2.val
  ((Int.ofNat x, Int.ofNat (a*x+b)), (Int.ofNat a, Int.ofNat b))

theorem grid_point_bound (m : Nat) (t : Fin m × Fin (m*m) × Fin m) :
    t.1.val*t.2.2.val+t.2.1.val < 2*(m*m) := by
  have h := Nat.mul_le_mul (Nat.le_of_lt t.1.isLt) (Nat.le_of_lt t.2.2.isLt)
  have hb := t.2.1.isLt
  omega

theorem grid_pair_inc (m : Nat) (t : Fin m × Fin (m*m) × Fin m) :
    inc (gridPair m t).1 (gridPair m t).2 = true := by
  unfold inc gridPair eval
  simp

theorem grid_pair_injective (m : Nat) (s t : Fin m × Fin (m*m) × Fin m)
    (h : gridPair m s = gridPair m t) : s = t := by
  have ha := congrArg (fun z : Point × Line => z.2.1) h
  have hb := congrArg (fun z : Point × Line => z.2.2) h
  have hx := congrArg (fun z : Point × Line => z.1.1) h
  simp [gridPair] at ha hb hx
  apply Prod.ext
  · exact Fin.ext (by omega)
  · apply Prod.ext
    · exact Fin.ext (by omega)
    · exact Fin.ext (by omega)

#print axioms incident_same_slope
#print axioms no_right_incidence
#print axioms lo_unique
#print axioms hi_unique
#print axioms halfplane_biclique_weight_cap
#print axioms grid_point_bound
#print axioms grid_pair_inc
#print axioms grid_pair_injective

end SmoothTranslateIncidence
