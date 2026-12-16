import Std

/-! Connected bipartite graph: k rooted copies of P4, with a apex vertices
adjacent exactly to the k roots. This checks the literal local matching
classification, apex gate, and the exact compressed coefficient certificate.
The cardinality argument for the labelled choices is in the manuscript. -/
namespace RootedPaths62

inductive Vertex (a k : Nat) where
  | apex : Fin a -> Vertex a k
  | root : Fin k -> Vertex a k
  | u : Fin k -> Vertex a k
  | v : Fin k -> Vertex a k
  | w : Fin k -> Vertex a k
  deriving DecidableEq

open Vertex

def Adj {a k : Nat} : Vertex a k -> Vertex a k -> Prop
  | apex _, root _ => True
  | root _, apex _ => True
  | root i, u j => i = j
  | u i, root j => i = j
  | u i, v j => i = j
  | v i, u j => i = j
  | v i, w j => i = j
  | w i, v j => i = j
  | _, _ => False

abbrev Partner (a k : Nat) := Vertex a k -> Option (Vertex a k)

def Valid {a k : Nat} (p : Partner a k) : Prop :=
  forall x y, p x = some y -> Adj x y /\ p y = some x

def Maximal {a k : Nat} (p : Partner a k) : Prop :=
  forall x y, Adj x y -> p x = none -> p y ≠ none

theorem adj_sym {a k : Nat} (x y : Vertex a k) : Adj x y -> Adj y x := by
  cases x <;> cases y <;> simp [Adj, eq_comm]

theorem adj_irrefl {a k : Nat} (x : Vertex a k) : Not (Adj x x) := by
  cases x <;> simp [Adj]

def color {a k : Nat} : Vertex a k -> Bool
  | apex _ => false
  | root _ => true
  | u _ => false
  | v _ => true
  | w _ => false

theorem bipartite {a k : Nat} (x y : Vertex a k) : Adj x y -> color x ≠ color y := by
  cases x <;> cases y <;> simp [Adj, color]

theorem root_cases {a k : Nat} {i : Fin k} {z : Vertex a k} (h : Adj (root i) z) :
    (exists x, z = apex x) \/ z = u i := by
  cases z <;> simp_all [Adj]

theorem u_cases {a k : Nat} {i : Fin k} {z : Vertex a k} (h : Adj (u i) z) :
    z = root i \/ z = v i := by
  cases z <;> simp_all [Adj]

theorem v_cases {a k : Nat} {i : Fin k} {z : Vertex a k} (h : Adj (v i) z) :
    z = u i \/ z = w i := by
  cases z <;> simp_all [Adj]

theorem w_cases {a k : Nat} {i : Fin k} {z : Vertex a k} (h : Adj (w i) z) :
    z = v i := by
  cases z <;> simp_all [Adj]

def Full {a k : Nat} (p : Partner a k) (i : Fin k) : Prop :=
  p (root i) = some (u i) /\ p (u i) = some (root i) /\
  p (v i) = some (w i) /\ p (w i) = some (v i)

def Middle {a k : Nat} (p : Partner a k) (i : Fin k) : Prop :=
  p (root i) = none /\ p (u i) = some (v i) /\
  p (v i) = some (u i) /\ p (w i) = none

def CrossLeft {a k : Nat} (p : Partner a k) (i : Fin k) (x : Fin a) : Prop :=
  p (root i) = some (apex x) /\ p (apex x) = some (root i) /\
  p (u i) = some (v i) /\ p (v i) = some (u i) /\ p (w i) = none

def CrossRight {a k : Nat} (p : Partner a k) (i : Fin k) (x : Fin a) : Prop :=
  p (root i) = some (apex x) /\ p (apex x) = some (root i) /\
  p (u i) = none /\ p (v i) = some (w i) /\ p (w i) = some (v i)

theorem occupied {a k : Nat} {p : Partner a k} {x y : Vertex a k}
    (hm : Maximal p) (h : Adj x y) (hx : p x = none) : exists z, p y = some z := by
  cases hy : p y with
  | none => exact False.elim (hm x y h hx hy)
  | some z => exact Exists.intro z rfl

theorem w_unmatched {a k : Nat} {p : Partner a k} {i : Fin k}
    (hv : Valid p) (h : p (v i) = some (u i)) : p (w i) = none := by
  cases hw : p (w i) with
  | none => rfl
  | some z =>
    have hz := w_cases (hv _ _ hw).1
    subst z
    have h' := (hv _ _ hw).2
    simp_all

theorem u_unmatched {a k : Nat} {p : Partner a k} {i : Fin k} {x : Fin a}
    (hv : Valid p) (hr : p (root i) = some (apex x))
    (h : p (v i) = some (w i)) : p (u i) = none := by
  cases hu : p (u i) with
  | none => rfl
  | some z =>
    rcases u_cases (hv _ _ hu).1 with hz | hz <;> subst z
    . have h' := (hv _ _ hu).2; simp_all
    . have h' := (hv _ _ hu).2; simp_all

theorem local_classification {a k : Nat} (p : Partner a k) (hv : Valid p)
    (hm : Maximal p) (i : Fin k) :
    Full p i \/ Middle p i \/ (exists x, CrossLeft p i x \/ CrossRight p i x) := by
  cases hr : p (root i) with
  | none =>
    obtain ⟨z, hu⟩ := occupied hm (x := root i) (y := u i) (by simp [Adj]) hr
    rcases u_cases (hv _ _ hu).1 with hz | hz <;> subst z
    . have h' := (hv _ _ hu).2; simp_all
    . have h' := (hv _ _ hu).2
      exact Or.inr (Or.inl ⟨hr, hu, h', w_unmatched hv h'⟩)
  | some z =>
    rcases root_cases (hv _ _ hr).1 with ha | hu
    . obtain ⟨x, hz⟩ := ha
      subst z
      have hx := (hv _ _ hr).2
      have hocc : exists z, p (v i) = some z := by
        cases hvi : p (v i) with
        | some z => exact Exists.intro z rfl
        | none =>
          obtain ⟨q, hq⟩ := occupied hm (x := v i) (y := u i) (by simp [Adj]) hvi
          rcases u_cases (hv _ _ hq).1 with hq' | hq' <;> subst q
          . have h' := (hv _ _ hq).2; simp_all
          . have h' := (hv _ _ hq).2; simp_all
      obtain ⟨q, hq⟩ := hocc
      rcases v_cases (hv _ _ hq).1 with hq' | hq' <;> subst q
      . exact Or.inr (Or.inr (Exists.intro x (Or.inl ⟨hr, hx, (hv _ _ hq).2, hq, w_unmatched hv hq⟩)))
      . exact Or.inr (Or.inr (Exists.intro x (Or.inr ⟨hr, hx, u_unmatched hv hr hq, hq, (hv _ _ hq).2⟩)))
    . subst z
      have hru := (hv _ _ hr).2
      have hocc : exists z, p (w i) = some z := by
        cases hw : p (w i) with
        | some z => exact Exists.intro z rfl
        | none =>
          obtain ⟨q, hq⟩ := occupied hm (x := w i) (y := v i) (by simp [Adj]) hw
          rcases v_cases (hv _ _ hq).1 with hq' | hq' <;> subst q
          . have h' := (hv _ _ hq).2; simp_all
          . have h' := (hv _ _ hq).2; simp_all
      obtain ⟨q, hq⟩ := hocc
      have hq' := w_cases (hv _ _ hq).1
      subst q
      exact Or.inl ⟨hr, hru, (hv _ _ hq).2, hq⟩

theorem middle_gate {a k : Nat} {p : Partner a k} {i : Fin k}
    (hm : Maximal p) (h : Middle p i) (x : Fin a) : p (apex x) ≠ none :=
  hm (root i) (apex x) (by simp [Adj]) h.1

theorem cross_injective {a k : Nat} {p : Partner a k} {i j : Fin k} {x : Fin a}
    (hv : Valid p) (hi : p (root i) = some (apex x)) (hj : p (root j) = some (apex x)) : i = j := by
  have h1 := (hv _ _ hi).2
  have h2 := (hv _ _ hj).2
  rw [h1] at h2
  simpa using h2

-- Converse classification: the four local patterns and the apex gate
-- describe exactly the valid maximal matchings, not merely necessary tests.
def LocalForm {a k : Nat} (p : Partner a k) (i : Fin k) : Prop :=
  Full p i \/ Middle p i \/ (exists x, CrossLeft p i x \/ CrossRight p i x)

def ApexForm {a k : Nat} (p : Partner a k) (x : Fin a) : Prop :=
  p (apex x) = none \/ exists i, p (apex x) = some (root i) /\ p (root i) = some (apex x)

theorem apex_cases {a k : Nat} {x : Fin a} {z : Vertex a k}
    (h : Adj (apex x) z) : exists i, z = root i := by
  cases z <;> simp_all [Adj]

theorem apex_form {a k : Nat} {p : Partner a k} (hv : Valid p) (x : Fin a) : ApexForm p x := by
  cases h : p (apex x) with
  | none => exact Or.inl h
  | some z =>
    obtain ⟨i, hi⟩ := apex_cases (hv _ _ h).1
    subst z
    exact Or.inr ⟨i, h, (hv _ _ h).2⟩

theorem converse_valid {a k : Nat} {p : Partner a k}
    (hl : forall i, LocalForm p i) (ha : forall x, ApexForm p x) : Valid p := by
  intro x y h
  cases x with
  | apex x =>
    rcases ha x with h0 | ⟨i, hi, hr⟩
    . simp_all
    . rw [hi] at h; simp at h; subst y; exact ⟨by simp [Adj], hr⟩
  | root i =>
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩ <;> simp_all [Full, Middle, CrossLeft, CrossRight, Adj]
  | u i =>
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩ <;> simp_all [Full, Middle, CrossLeft, CrossRight, Adj]
  | v i =>
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩ <;> simp_all [Full, Middle, CrossLeft, CrossRight, Adj]
  | w i =>
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩ <;> simp_all [Full, Middle, CrossLeft, CrossRight, Adj]

theorem converse_maximal {a k : Nat} {p : Partner a k}
    (hl : forall i, LocalForm p i)
    (hg : forall i, Middle p i -> forall x, p (apex x) ≠ none) : Maximal p := by
  intro x y hxy hx hy
  cases x <;> cases y <;> simp [Adj] at hxy
  case apex.root x i =>
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩
    . simp_all [Full]
    . exact hg i h1 x hx
    . simp_all [CrossLeft]
    . simp_all [CrossRight]
  case root.apex i x =>
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩
    . simp_all [Full]
    . exact hg i h1 x hy
    . simp_all [CrossLeft]
    . simp_all [CrossRight]
  all_goals
    subst_vars
    rename_i i
    rcases hl i with h0 | h1 | ⟨z, h2 | h3⟩ <;> simp_all [Full, Middle, CrossLeft, CrossRight]

theorem exact_forms {a k : Nat} (p : Partner a k) :
    Valid p /\ Maximal p <->
    (forall i, LocalForm p i) /\ (forall x, ApexForm p x) /\
    (forall i, Middle p i -> forall x, p (apex x) ≠ none) := by
  constructor
  . intro h
    exact ⟨fun i => local_classification p h.1 h.2 i, apex_form h.1,
      fun _ hi x => middle_gate h.2 hi x⟩
  . intro h
    exact ⟨converse_valid h.1 h.2.1, converse_maximal h.1 h.2.2⟩

-- Exact arithmetic with independent Pascal recurrence and falling factorial.
def choose : Nat -> Nat -> Nat
  | _, 0 => 1
  | 0, _+1 => 0
  | n+1, j+1 => choose n j + choose n (j+1)

def falling : Nat -> Nat -> Nat
  | _, 0 => 1
  | n, j+1 => (n-j) * falling n j

def weight (a k c : Nat) : Nat := choose k c * falling a c * 2^c

def top (a k : Nat) : Nat := ((List.range (a+1)).map (weight a k)).sum

def coeff (a k j : Nat) : Nat :=
  if j = 0 then top a k else weight a k a * choose (k-a) j

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem exact96 :
    coeff 16 20 2 = 39860666501966069760000 /\
    coeff 16 20 1 = 26573777667977379840000 /\
    coeff 16 20 0 = 26646545538461012312321 := by decide

set_option maxHeartbeats 0 in
set_option maxRecDepth 10000 in
theorem valley96 : coeff 16 20 1 < coeff 16 20 2 /\
    coeff 16 20 1 < coeff 16 20 0 := by decide

def Unimodal (f : Nat -> Nat) : Prop := exists m : Nat,
  (forall i j, i <= j -> j <= m -> f i <= f j) /\
  (forall i j, m <= i -> i <= j -> f j <= f i)

theorem strict_valley (f : Nat -> Nat) (i : Nat)
    (hl : f (i+1) < f i) (hr : f (i+1) < f (i+2)) : Not (Unimodal f) := by
  intro h
  obtain ⟨m, h1, h2⟩ := h
  by_cases hm : i+1 <= m
  . have := h1 i (i+1) (by omega) hm; omega
  . have := h2 (i+1) (i+2) (by omega) (by omega); omega

#print axioms adj_sym
#print axioms adj_irrefl
#print axioms bipartite
#print axioms local_classification
#print axioms middle_gate
#print axioms cross_injective
#print axioms exact_forms
#print axioms exact96
#print axioms valley96
#print axioms strict_valley
end RootedPaths62
