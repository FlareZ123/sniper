import Std

namespace ExtendedSpine26

abbrev Word := List Bool
-- true is a, false is b. State: terminal b-run length and number of H-windows.
def step (H : Nat) (s : Nat × Nat) (x : Bool) : Nat × Nat :=
  if x then (0, s.2) else (s.1 + 1, s.2 + if H ≤ s.1+1 then 1 else 0)

def scan (H : Nat) (w : Word) : Nat × Nat := w.foldl (step H) (0,0)
def windows (H : Nat) (w : Word) : Nat := (scan H w).2

theorem step_mono (H : Nat) (s : Nat × Nat) (x : Bool) :
    s.2 ≤ (step H s x).2 := by
  cases x <;> simp [step]

theorem fold_mono (H : Nat) (s : Nat × Nat) (w : Word) :
    s.2 ≤ (w.foldl (step H) s).2 := by
  induction w generalizing s with
  | nil => simp
  | cons x w ih =>
    rw [List.foldl_cons]
    exact Nat.le_trans (step_mono H s x) (ih (step H s x))

theorem b_run_replicate (H n : Nat) (s : Nat × Nat) :
    ((List.replicate n false).foldl (step H) s).1 = s.1 + n := by
  induction n generalizing s with
  | zero => simp
  | succ n ih =>
    rw [List.replicate_succ, List.foldl_cons, ih]
    simp [step]
    omega

theorem ends_in_b_run (H : Nat) (w : Word)
    (hw : ∃ t : Word, w = t ++ List.replicate H false) :
    H ≤ (scan H w).1 := by
  obtain ⟨t, rfl⟩ := hw
  rw [scan, List.foldl_append, b_run_replicate]
  omega

theorem step_strict (H : Nat) (hH : 0 < H) (s : Nat × Nat) (x : Bool)
    (hrun : H ≤ (step H s x).1) : s.2 < (step H s x).2 := by
  cases x with
  | false => simp [step] at hrun ⊢; simp [hrun]
  | true => simp [step] at hrun; omega

theorem longer_ending_window (H : Nat) (hH : 0 < H) (u v : Word)
    (hv : v ≠ []) (hend : ∃ t : Word, u ++ v = t ++ List.replicate H false) :
    windows H u < windows H (u ++ v) := by
  rcases List.eq_nil_or_concat v with h | ⟨q,x,h⟩
  · exact False.elim (hv h)
  · rw [List.concat_eq_append] at h
    subst v
    have hr := ends_in_b_run H (u ++ (q ++ [x])) hend
    simp only [scan, List.foldl_append, List.foldl_cons, List.foldl_nil] at hr
    simp only [windows, scan, List.foldl_append, List.foldl_cons, List.foldl_nil]
    exact Nat.lt_of_le_of_lt (fold_mono H (scan H u) q) (step_strict H hH _ _ hr)

theorem equal_windows_antichain (H : Nat) (hH : 0 < H) (u v : Word)
    (huv : u ≠ v) (hw : windows H u = windows H v)
    (hv : ∃ t : Word, v = t ++ List.replicate H false) : ¬ u <+: v := by
  rintro ⟨s,hs⟩
  have hsne : s ≠ [] := by intro h; subst s; simp at hs; exact huv hs
  have hh : ∃ t : Word, u ++ s = t ++ List.replicate H false := by rw [hs]; exact hv
  have hlt := longer_ending_window H hH u s hsne hh
  rw [hs, hw] at hlt
  omega

-- A-run counter: the first component is whether the last symbol is a.
def astep (s : Bool × Nat) (x : Bool) : Bool × Nat :=
  (x, s.2 + if x && !s.1 then 1 else 0)

def ascan (w : Word) : Bool × Nat := w.foldl astep (false,0)
def aruns (w : Word) : Nat := (ascan w).2

theorem afold_mono (s : Bool × Nat) (w : Word) :
    s.2 ≤ (w.foldl astep s).2 := by
  induction w generalizing s with
  | nil => simp
  | cons x w ih =>
    rw [List.foldl_cons]
    exact Nat.le_trans (by simp [astep]) (ih (astep s x))

theorem afold_has_a (s : Bool × Nat) (w : Word) (hstate : s.1 = false)
    (ha : true ∈ w) : s.2 < (w.foldl astep s).2 := by
  induction w generalizing s with
  | nil => simp at ha
  | cons x w ih =>
    cases x with
    | false =>
      simp at ha
      rw [List.foldl_cons]
      have h := ih (astep s false) (by simp [astep]) ha
      simpa [astep] using h
    | true =>
      rw [List.foldl_cons]
      have h := afold_mono (astep s true) w
      have hs : s.2 < (astep s true).2 := by simp [astep, hstate]
      exact Nat.lt_of_lt_of_le hs h

theorem a_run_extension_all_b (u v : Word)
    (hu : ∃ t : Word, u = t ++ [false])
    (hr : aruns (u ++ v) = aruns u) : true ∉ v := by
  intro ha
  have hs : (ascan u).1 = false := by
    obtain ⟨t,rfl⟩ := hu
    simp [ascan, List.foldl_append, astep]
  have hlt := afold_has_a (ascan u) v hs ha
  simp only [aruns, ascan, List.foldl_append] at hr
  change (ascan u).2 < (v.foldl astep (ascan u)).2 at hlt
  have : (v.foldl astep (ascan u)).2 = (ascan u).2 := hr
  omega

theorem distinct_head_antichain (x y : Word) : ¬ (true :: x) <+: (false :: y) := by
  rintro ⟨z,hz⟩
  simp at hz

theorem distinct_head_antichain' (x y : Word) : ¬ (false :: x) <+: (true :: y) := by
  rintro ⟨z,hz⟩
  simp at hz

theorem stopping_core (c d x y : Word) (hcd : c ≠ d)
    (hc : ∃ t : Word, c = t ++ [false])
    (hr : aruns c = aruns d)
    (hstop : ∀ t : Word, d = c ++ t → ∃ z : Word, x = true :: z)
    (hstop' : ∀ t : Word, c = d ++ t → ∃ z : Word, y = true :: z)
    (hd : ∃ t : Word, d = t ++ [false]) : ¬ (c ++ x) <+: (d ++ y) := by
  intro h
  have hp : c <+: d ++ y := List.IsPrefix.trans ⟨x, rfl⟩ h
  have hq : d <+: d ++ y := ⟨y, rfl⟩
  rcases List.prefix_or_prefix_of_prefix hp hq with h1 | h2
  · obtain ⟨t,ht⟩ := h1
    have htne : t ≠ [] := by intro he; subst t; simp at ht; exact hcd ht
    have hna : true ∉ t := a_run_extension_all_b c t hc (by rw [ht, hr])
    obtain ⟨z,hz⟩ := hstop t ht.symm
    cases t with
    | nil => exact htne rfl
    | cons b t =>
      cases b with
      | true => exact hna (by simp)
      | false =>
        obtain ⟨s,hs⟩ := h
        rw [← ht, hz] at hs
        simp only [List.append_assoc] at hs
        have he := List.append_cancel_left hs
        simp at he
  · obtain ⟨t,ht⟩ := h2
    have htne : t ≠ [] := by intro he; subst t; simp at ht; exact hcd ht.symm
    have hna : true ∉ t := a_run_extension_all_b d t hd (by rw [ht, hr])
    obtain ⟨z,hz⟩ := hstop' t ht.symm
    cases t with
    | nil => exact htne rfl
    | cons b t =>
      cases b with
      | true => exact hna (by simp)
      | false =>
        obtain ⟨s,hs⟩ := h
        rw [← ht, hz] at hs
        simp only [List.append_assoc] at hs
        have he := List.append_cancel_left hs
        simp at he

#print axioms equal_windows_antichain
#print axioms a_run_extension_all_b
#print axioms stopping_core

end ExtendedSpine26
