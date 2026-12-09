import Std

set_option linter.unusedSimpArgs false

namespace ForcedDeficit7

structure Arc (V : Type) where
  tail : V
  head : V
  weight : Int

variable {V : Type} [DecidableEq V]

def isum (xs : List V) (f : V → Int) : Int := (xs.map f).sum

private theorem isum_zero {α : Type} (xs : List α) : isum xs (fun _ => 0) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [isum] at ih ⊢; exact ih

private theorem isum_neg {α : Type} (xs : List α) (f : α → Int) :
    isum xs (fun x => -f x) = -isum xs f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [isum, List.map_cons, List.sum_cons] at ih ⊢; omega

private theorem isum_add {α : Type} (xs : List α) (f g : α → Int) :
    isum xs (fun x => f x + g x) = isum xs f + isum xs g := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp only [isum, List.map_cons, List.sum_cons] at ih ⊢; omega

private theorem isum_mono {α : Type} (xs : List α) (f g : α → Int)
    (h : ∀ x ∈ xs, f x ≤ g x) : isum xs f ≤ isum xs g := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hrest := ih (fun y hy => h y (by simp [hy]))
    simp only [isum, List.map_cons, List.sum_cons] at hrest ⊢
    omega

private theorem isum_swap {α β : Type} (xs : List α) (ys : List β)
    (f : α → β → Int) :
    isum xs (fun x => isum ys (f x)) = isum ys (fun y => isum xs (fun x => f x y)) := by
  induction xs with
  | nil => change 0 = isum ys (fun _ => 0); rw [isum_zero]
  | cons x xs ih =>
    change isum ys (f x) + isum xs (fun x => isum ys (f x)) =
      isum ys (fun y => f x y + isum xs (fun x => f x y))
    rw [isum_add, ih]

private theorem indicator (vs : List V) (nd : vs.Nodup) (a : V) (w : Int) :
    isum vs (fun v => if v = a then w else 0) = if a ∈ vs then w else 0 := by
  induction vs with
  | nil => simp [isum]
  | cons v vs ih =>
    obtain ⟨hv, hn⟩ := List.nodup_cons.mp nd
    change (if v = a then w else 0) + isum vs (fun u => if u = a then w else 0) =
      if a ∈ v :: vs then w else 0
    rw [ih hn]
    by_cases h : v = a
    · subst a; simp [hv]
    · have h' : a ≠ v := Ne.symm h
      simp [h, h']

-- Signed divergence on the actual finite arc list.
def div (es : List (Arc V)) (v : V) : Int :=
  isum es (fun e => (if v = e.tail then e.weight else 0) +
                    (if v = e.head then -e.weight else 0))

def outgoing (es : List (Arc V)) (S : V → Bool) : Int :=
  isum es (fun e => if S e.tail && !S e.head then e.weight else 0)

def crossing (es : List (Arc V)) (S : V → Bool) : Int :=
  isum es (fun e => if S e.tail && !S e.head then 1 else 0)

private theorem signed_indicator (vs : List V) (nd : vs.Nodup) (S : V → Bool)
    (a : V) (ha : a ∈ vs) (w : Int) :
    isum vs (fun v => if S v then if v = a then w else 0 else 0) =
      if S a then w else 0 := by
  have h : ∀ v, (if S v then if v = a then w else 0 else 0) =
      (if v = a then (if S a then w else 0) else 0) := by
    intro v
    by_cases hv : v = a
    · subst v; simp
    · simp [hv]
  simp only [h, indicator vs nd a, ha, ite_true]

-- Both signed cut sums, with no-back-edge hypothesis. No generic
-- max-flow, graph connectivity or SCC theorem is assumed here.
theorem cut_balance (vs : List V) (nd : vs.Nodup) (es : List (Arc V))
    (endpoints : ∀ e ∈ es, e.tail ∈ vs ∧ e.head ∈ vs)
    (S : V → Bool) (noBack : ∀ e ∈ es, S e.head = true → S e.tail = true) :
    isum vs (fun v => if S v then div es v else 0) = outgoing es S ∧
    isum vs (fun v => if S v then 0 else -div es v) = outgoing es S := by
  have cutForm (b : V → Bool) :
      isum vs (fun v => if b v then div es v else 0) =
        isum es (fun e => (if b e.tail then e.weight else 0) +
                            (if b e.head then -e.weight else 0)) := by
    have hb (v : V) : (if b v then div es v else 0) =
      isum es (fun e => if b v then (if v = e.tail then e.weight else 0) +
        (if v = e.head then -e.weight else 0) else 0) := by
      cases h : b v with
      | true => simp [h, div]
      | false => change 0 = isum es (fun _ => 0); rw [isum_zero]
    simp only [hb]
    rw [isum_swap]
    unfold isum
    apply congrArg List.sum
    apply List.map_congr_left
    intro e he
    have ht (v : V) : (if b v then (if v = e.tail then e.weight else 0) +
      (if v = e.head then -e.weight else 0) else 0) =
      (if b v then if v = e.tail then e.weight else 0 else 0) +
      (if b v then if v = e.head then -e.weight else 0 else 0) := by
      cases b v <;> simp
    change isum vs _ = _
    simp only [ht, isum_add]
    rw [signed_indicator vs nd b e.tail (endpoints e he).1,
        signed_indicator vs nd b e.head (endpoints e he).2]
  constructor
  · rw [cutForm S]; unfold outgoing isum
    apply congrArg List.sum
    apply List.map_congr_left
    intro e he
    cases ht : S e.tail <;> cases hh : S e.head <;> simp [ht, hh]
    · exact False.elim (Bool.noConfusion (ht.symm.trans (noBack e he hh)))
    · omega
  · have hn (v : V) : (if S v then 0 else -div es v) =
        -(if !S v then div es v else 0) := by cases S v <;> simp
    simp only [hn, isum_neg]
    rw [cutForm (fun v => !S v), ← isum_neg]
    unfold outgoing isum
    apply congrArg List.sum
    apply List.map_congr_left
    intro e he
    cases ht : S e.tail <;> cases hh : S e.head <;> simp [ht, hh]
    · omega
    · exact False.elim (Bool.noConfusion (ht.symm.trans (noBack e he hh)))

-- d - deg(v) = delta(v), 2 - deg_M(v) = mu(v).
-- On the A shore divergence is d*mu - 2*delta; on B the negative.
-- An admissible cut includes all forced-zero vertices and excludes all
-- forced-one vertices, hence the hypotheses on mu on its two sides.
theorem forced_cut_budget (vs : List V) (nd : vs.Nodup) (es : List (Arc V))
    (endpoints : ∀ e ∈ es, e.tail ∈ vs ∧ e.head ∈ vs)
    (S A : V → Bool) (noBack : ∀ e ∈ es, S e.head = true → S e.tail = true)
    (d : Int) (delta mu : V → Int) (hd : 0 ≤ d)
    (hdelta : ∀ v ∈ vs, 0 ≤ delta v) (hmu : ∀ v ∈ vs, 0 ≤ mu v)
    (hdiv : ∀ v ∈ vs, div es v = if A v then d * mu v - 2 * delta v
                                           else 2 * delta v - d * mu v)
    (hA : ∀ v ∈ vs, A v = true → S v = true → mu v = 0)
    (hB : ∀ v ∈ vs, A v = false → S v = false → mu v = 0) :
    outgoing es S ≤ isum vs (fun v => if A v then 0 else 2 * delta v) ∧
    outgoing es S ≤ isum vs (fun v => if A v then 2 * delta v else 0) := by
  obtain ⟨hc, hc'⟩ := cut_balance vs nd es endpoints S noBack
  constructor
  · rw [← hc]
    apply isum_mono
    intro v hv
    have hn := hdelta v hv
    have hm := Int.mul_nonneg hd (hmu v hv)
    rw [hdiv v hv]
    cases ha : A v <;> cases hs : S v
    · simp [ha, hs]; omega
    · simp [ha, hs]; omega
    · simp [ha, hs]
    · have h0 := hA v hv ha hs
      simp [ha, hs, h0]; omega
  · rw [← hc']
    apply isum_mono
    intro v hv
    have hn := hdelta v hv
    have hm := Int.mul_nonneg hd (hmu v hv)
    rw [hdiv v hv]
    cases ha : A v <;> cases hs : S v
    · have h0 := hB v hv ha hs
      simp [ha, hs, h0]; omega
    · simp [ha, hs]
    · simp [ha, hs]; omega
    · simp [ha, hs]; omega

private theorem isum_mul {α : Type} (xs : List α) (w : Int) (f : α → Int) :
    isum xs (fun x => w * f x) = w * isum xs f := by
  induction xs with
  | nil => simp [isum]
  | cons x xs ih =>
    change w * f x + isum xs (fun x => w * f x) = w * (f x + isum xs f)
    rw [ih, Int.mul_add]

theorem crossing_le_weight (es : List (Arc V)) (S : V → Bool) (w : Int)
    (hw : ∀ e ∈ es, w ≤ e.weight) : w * crossing es S ≤ outgoing es S := by
  unfold crossing outgoing
  rw [← isum_mul]
  apply isum_mono
  intro e he
  cases ht : S e.tail <;> cases hh : S e.head <;> simp [ht, hh]
  exact hw e he

#print axioms cut_balance
#print axioms forced_cut_budget
#print axioms crossing_le_weight

end ForcedDeficit7
