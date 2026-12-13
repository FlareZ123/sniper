import Std.Tactic

namespace DepthFiveAgent35
abbrev Word := List Nat

def UD (C : Word → Prop) : Prop :=
  ∀ xs ys : List Word, (∀ w ∈ xs, C w) → (∀ w ∈ ys, C w) →
    xs.flatten = ys.flatten → xs = ys

structure Closed (C R : Word → Prop) : Prop where
  cne : ¬ C []
  rne : ¬ R []
  disj : ∀ w, C w → ¬ R w
  cc : ∀ p q, q ≠ [] → C (p ++ q) → C p → R q
  cr : ∀ p q, q ≠ [] → C (p ++ q) → R p → R q
  rc : ∀ p q, q ≠ [] → R (p ++ q) → C p → R q

-- A residual can never be followed by one codeword sequence to give another.
theorem no_residual (C R : Word → Prop) (h : Closed C R)
    (r : Word) (xs ys : List Word) (hr : R r)
    (hx : ∀ w ∈ xs, C w) (hy : ∀ w ∈ ys, C w) :
    r ++ xs.flatten ≠ ys.flatten := by
  intro eq
  cases ys with
  | nil =>
    simp at eq
    exact h.rne (eq.1 ▸ hr)
  | cons y ys =>
    have cy := hy y (by simp)
    have hy' : ∀ w ∈ ys, C w := fun w hw => hy w (by simp [hw])
    simp only [List.flatten_cons] at eq
    rcases List.append_eq_append_iff.mp eq with ⟨q, ey, ex⟩ | ⟨q, er, ey⟩
    · by_cases he : q = []
      · subst q
        simp at ey
        exact h.disj y cy (ey.symm ▸ hr)
      · have hq : R q := h.cr r q he (ey ▸ cy) hr
        exact no_residual C R h q ys xs hq hy' hx ex.symm
    · by_cases he : q = []
      · subst q
        simp at er
        exact h.disj y cy (er ▸ hr)
      · have hq : R q := h.rc y q he (er ▸ hr) cy
        exact no_residual C R h q xs ys hq hx hy' ey.symm
termination_by xs.length + ys.length

 theorem closed_ud (C R : Word → Prop) (h : Closed C R) : UD C := by
  intro xs
  induction xs with
  | nil =>
    intro ys hx hy eq
    cases ys with
    | nil => rfl
    | cons y ys =>
      have cy := hy y (by simp)
      simp at eq
      exact False.elim (h.cne (eq.1 ▸ cy))
  | cons x xs ih =>
    intro ys hx hy eq
    have cx := hx x (by simp)
    have hx' : ∀ w ∈ xs, C w := fun w hw => hx w (by simp [hw])
    cases ys with
    | nil =>
      simp at eq
      exact False.elim (h.cne (eq.1 ▸ cx))
    | cons y ys =>
      have cy := hy y (by simp)
      have hy' : ∀ w ∈ ys, C w := fun w hw => hy w (by simp [hw])
      simp only [List.flatten_cons] at eq
      rcases List.append_eq_append_iff.mp eq with ⟨q, ey, ex⟩ | ⟨q, er, ey⟩
      · by_cases he : q = []
        · subst q
          simp at ey ex
          rw [ey, ih ys hx' hy' ex]
        · have hq : R q := h.cc x q he (ey ▸ cy) cx
          exact False.elim (no_residual C R h q ys xs hq hy' hx' ex.symm)
      · by_cases he : q = []
        · subst q
          simp at er ey
          rw [er, ih ys hx' hy' ey.symm]
        · have hq : R q := h.cc y q he (er ▸ cx) cy
          exact False.elim (no_residual C R h q xs ys hq hx' hy' ey.symm)

def splitCheck (C R : List Word) (allowR : Bool) (w : Word) : Bool :=
  (List.range w.length).all fun i =>
    (!(C.contains (w.take i) || (allowR && R.contains (w.take i)))) ||
      R.contains (w.drop i)

def closedCheck (C R : List Word) : Bool :=
  !C.contains [] && !R.contains [] &&
    C.all (fun w => !R.contains w && splitCheck C R true w) &&
    R.all (splitCheck C R false)

theorem splitCheck_sound (C R : List Word) (b : Bool) (p q : Word)
    (hq : q ≠ []) (h : splitCheck C R b (p ++ q) = true)
    (hp : p ∈ C ∨ (b = true ∧ p ∈ R)) : q ∈ R := by
  have hi : p.length ∈ List.range (p ++ q).length := by
    rw [List.mem_range, List.length_append]
    have hpos : 0 < q.length := List.length_pos_iff.mpr hq
    omega
  have hh := List.all_eq_true.mp h p.length hi
  have htake : (p ++ q).take p.length = p := by simp
  have hdrop : (p ++ q).drop p.length = q := by simp
  rw [htake, hdrop] at hh
  rcases hp with hp | ⟨hb,hp⟩
  · simp [hp] at hh
    exact hh
  · simp [hb,hp] at hh
    exact hh

theorem closedCheck_sound (C R : List Word) (h : closedCheck C R = true) :
    Closed (fun w => w ∈ C) (fun w => w ∈ R) := by
  simp only [closedCheck, Bool.and_eq_true, Bool.not_eq_true', List.contains_eq_mem,
    decide_eq_false_iff_not, List.all_eq_true] at h
  obtain ⟨⟨⟨hc,hr⟩,hC⟩,hR⟩ := h
  refine ⟨hc,hr,?_,?_,?_,?_⟩
  · intro w hw
    exact (hC w hw).1
  · intro p q hq hcp hp
    exact splitCheck_sound C R true p q hq (hC (p++q) hcp).2 (Or.inl hp)
  · intro p q hq hcp hp
    exact splitCheck_sound C R true p q hq (hC (p++q) hcp).2 (Or.inr ⟨rfl,hp⟩)
  · intro p q hq hrp hp
    exact splitCheck_sound C R false p q hq (hR (p++q) hrp) (Or.inl hp)



-- Degree-five squarefree stock is 120 minus the weighted arc count.
def fact : Nat → Nat
  | 0 => 1
  | n+1 => (n+1)*fact n

def score (C : List Word) : Nat := (C.map (fun w => fact (5-w.length))).sum

def injectiveWords (C : List Word) : Bool :=
  C.all (fun w => w.length > 0 && w.length <= 5 && w.all (fun x => x < 5) && w.Nodup)

set_option maxHeartbeats 0
set_option maxRecDepth 8192

end DepthFiveAgent35
