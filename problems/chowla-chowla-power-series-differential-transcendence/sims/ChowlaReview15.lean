import Std
open Lean.Grind Std
set_option warningAsError true
set_option linter.unusedSectionVars false
set_option maxHeartbeats 1000000

namespace ChowlaReview15

-- All-length additive rate isolation; projection to a simultaneous character
-- gives precisely such a positive list of real parts.
section Ordered
variable {R : Type} [Field R] [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R]

def sumR : List R → R
  | [] => 0
  | x :: xs => x + sumR xs

theorem sum_nonneg (xs : List R) (h : ∀ x ∈ xs, 0 ≤ x) : 0 ≤ sumR xs := by
  induction xs with
  | nil => simp [sumR]
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp [sumR]
    grind

theorem positive_sum_eq_zero (xs : List R) (h : ∀ x ∈ xs, 0 < x)
    (hz : sumR xs = 0) : xs = [] := by
  cases xs with
  | nil => rfl
  | cons x xs =>
    have hx := h x (by simp)
    have ht := sum_nonneg xs (fun y hy => by have := h y (by simp [hy]); grind)
    simp [sumR] at hz
    grind

theorem positive_min_sum_unique (xs : List R) (a : R) (ha : 0 < a)
    (h : ∀ x ∈ xs, a ≤ x) (hs : sumR xs = a) : xs = [a] := by
  cases xs with
  | nil => simp [sumR] at hs; grind
  | cons x xs =>
    have hx := h x (by simp)
    have ht := sum_nonneg xs (fun y hy => by have := h y (by simp [hy]); grind)
    simp [sumR] at hs
    have hz : sumR xs = 0 := by grind
    have hx0 : x = a := by grind
    have he := positive_sum_eq_zero xs (fun y hy => by have := h y (by simp [hy]); grind) hz
    simp [he, hx0]

-- If the minimal possible positive rate has already been attained, any
-- projected equality forces exactly one summand and its exact label.
theorem projected_rate_unique {M : Type} (f : M → R) (a : R) (ha : 0 < a)
    (xs : List M) (h : ∀ x ∈ xs, a ≤ f x)
    (hs : sumR (xs.map f) = a) : ∃ x, xs = [x] ∧ f x = a := by
  have hu := positive_min_sum_unique (xs.map f) a ha (by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
    exact h x hx) hs
  cases xs with
  | nil => simp at hu
  | cons x xs =>
    cases xs with
    | nil => simp at hu; exact ⟨x, rfl, hu⟩
    | cons y ys => simp at hu

end Ordered

section Field
variable {R : Type} [Field R]

-- Exact finite geometric character orthogonality, for arbitrary field and
-- character order (including composite order), without division by z-1.
def powR (z : R) : Nat → R
  | 0 => 1
  | n+1 => z * powR z n

def geom (z : R) : Nat → R
  | 0 => 0
  | n+1 => geom z n + powR z n

theorem geom_identity (z : R) (n : Nat) : (z-1)*geom z n = powR z n-1 := by
  induction n with
  | zero => simp [geom, powR]; grind
  | succ n ih => simp only [geom, powR]; grind

theorem geom_orthogonal (z : R) (n : Nat) (hz : z ≠ 1) (hn : powR z n = 1) : geom z n = 0 := by
  have h := geom_identity z n
  rw [hn] at h
  have hne : z-1 ≠ 0 := by grind
  grind

def natR : Nat → R
  | 0 => 0
  | n+1 => natR n+1

theorem geom_trivial (n : Nat) : geom (1:R) n = natR n := by
  have hp : ∀ k, powR (1:R) k = 1 := by
    intro k; induction k with
    | zero => rfl
    | succ k ih => simp only [powR, ih]; grind
  induction n with
  | zero => rfl
  | succ n ih => simp only [geom, hp, ih, natR]

-- Finite Fourier projector applied to an eigenvector; all character orders.
theorem projector_eigen (z a : R) (n : Nat) (hn : powR z n = 1) :
    (z = 1 → geom z n * a = natR n * a) ∧
    (z ≠ 1 → geom z n * a = 0) := by
  constructor
  · intro h; subst z; rw [geom_trivial]
  · intro h; rw [geom_orthogonal z n h hn]; grind

-- A finite family of simultaneous character ratios. Product of projectors
-- is exactly the matching character indicator, in any characteristic where
-- the group order is invertible. No primality assumption.
def project (rs : List R) (n : Nat) : R :=
  match rs with
  | [] => 1
  | z :: zs => (geom z n / natR n) * project zs n

theorem simultaneous_projector (rs : List R) (n : Nat) (hN : natR (R := R) n ≠ 0)
    (h : ∀ z ∈ rs, powR z n = 1) :
    ((∀ z ∈ rs, z = 1) → project rs n = 1) ∧
    ((∃ z ∈ rs, z ≠ 1) → project rs n = 0) := by
  induction rs with
  | nil => simp [project]
  | cons z zs ih =>
    have hz := h z (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    constructor
    · intro hAll
      have hz1 := hAll z (by simp)
      have ht1 := ht.1 (fun y hy => hAll y (by simp [hy]))
      simp only [project, ht1, hz1, geom_trivial]
      grind
    · intro hBad
      by_cases hz1 : z = 1
      · have hb : ∃ y ∈ zs, y ≠ 1 := by
          obtain ⟨y, hy, hne⟩ := hBad
          rcases List.mem_cons.mp hy with he | hm
          · exact False.elim (hne (he.trans hz1))
          · exact ⟨y, hm, hne⟩
        simp only [project, ht.2 hb]
        grind
      · simp only [project, geom_orthogonal z n hz1 hz]
        grind

-- Generic sum, vector combinations and all-arity polarization extension.
def sumF : List R → R
  | [] => 0
  | x :: xs => x + sumF xs

theorem sumF_map_zero {A : Type} (xs : List A) (g : A → R)
    (h : ∀ x ∈ xs, g x = 0) : sumF (xs.map g) = 0 := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    have hx := h x (by simp)
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [List.map_cons, sumF, hx, ht]
    grind

variable {V : Type}

-- Separate linearity is encoded through expansion of any single slot over
-- a finite spanning list, with arbitrary previous and subsequent slots.
-- This is the exact step used for disjoint Vandermonde bases.
def SlotExpand (f : List V → R) (bs : List (List V)) : Prop :=
  ∀ (pre suf : List V) (b : List V) (v : V), bs[pre.length]? = some b →
    pre.length + 1 + suf.length = bs.length →
    ∃ c : V → R, f (pre ++ v :: suf) = sumF (b.map (fun x => c x * f (pre ++ x :: suf)))

def IsChoice : List V → List (List V) → Prop
  | [], [] => True
  | v :: vs, b :: bs => v ∈ b ∧ IsChoice vs bs
  | _, _ => False

theorem choice_length (vs : List V) (bs : List (List V)) (h : IsChoice vs bs) : vs.length = bs.length := by
  induction vs generalizing bs with
  | nil => cases bs <;> simp_all [IsChoice]
  | cons v vs ih => cases bs with
    | nil => simp [IsChoice] at h
    | cons b bs =>
      have hh := ih bs h.2
      simp [hh]

-- Extend successively from arbitrary finite spanning lists, one slot at a
-- time. No condition that the bases coincide, no fixed degree cutoff.
theorem multilinear_extension (f : List V → R) (bs : List (List V))
    (hexp : SlotExpand f bs) (hz : ∀ vs, IsChoice vs bs → f vs = 0) :
    ∀ vs : List V, vs.length = bs.length → f vs = 0 := by
  have aux : ∀ (pre : List V) (rem : List (List V)),
      bs.drop pre.length = rem →
      (∀ suf, IsChoice suf rem → f (pre ++ suf) = 0) →
      ∀ vs, vs.length = rem.length → f (pre ++ vs) = 0 := by
    intro pre rem
    induction rem generalizing pre with
    | nil =>
      intro hd hp vs hv
      have he : vs = [] := List.length_eq_zero_iff.mp hv
      subst vs
      exact hp [] trivial
    | cons b rem ih =>
      intro hd hp vs hv
      cases vs with
      | nil => simp at hv
      | cons v vs =>
        have hlen : vs.length = rem.length := by simpa using hv
        have hget : bs[pre.length]? = some b := by
          have hh := congrArg (fun l : List (List V) => l[0]?) hd
          simpa [List.getElem?_drop] using hh
        have htot : pre.length + 1 + rem.length = bs.length := by
          have hh := congrArg List.length hd
          simp only [List.length_drop, List.length_cons] at hh
          omega
        have hd' : bs.drop (pre ++ [v]).length = rem := by
          simp only [List.length_append, List.length_cons, List.length_nil]
          rw [← List.drop_drop, hd]
          rfl
        have hz' : ∀ suf, IsChoice suf rem → f ((pre ++ [v]) ++ suf) = 0 := by
          intro suf hs
          have hl := choice_length suf rem hs
          obtain ⟨c, hc⟩ := hexp pre suf b v hget (by omega)
          rw [List.append_assoc]
          change f (pre ++ v :: suf) = 0
          rw [hc]
          apply sumF_map_zero
          intro x hx
          have hh := hp (x :: suf) ⟨hx, hs⟩
          rw [hh]
          grind
        have hh := ih (pre ++ [v]) hd' hz' vs hlen
        simpa [List.append_assoc] using hh
  intro vs hv
  have h := aux [] bs (by simp) (by simpa using hz) vs hv
  simpa using h

end Field

#print axioms positive_sum_eq_zero
#print axioms positive_min_sum_unique
#print axioms projected_rate_unique
#print axioms geom_identity
#print axioms geom_orthogonal
#print axioms projector_eigen
#print axioms simultaneous_projector
#print axioms multilinear_extension
end ChowlaReview15
