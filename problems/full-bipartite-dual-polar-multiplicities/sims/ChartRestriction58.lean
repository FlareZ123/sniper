import Std

/-! Core algebra for the chart restriction decomposition.  `support` below
is the set of eigenvalue-one projections in a simultaneous eigenvector.
The matrix lemma is the unnormalized finite counting identity for two
uniform restriction maps. No geometry is assumed in this file. -/
namespace ChartRestriction58

def eqEntry {X A : Type} [DecidableEq A] (f : X → A) (x y : X) : Nat :=
  if f x = f y then 1 else 0

def compEntry {X A B : Type} [DecidableEq A] [DecidableEq B]
    (xs : List X) (s : X → A) (t : X → B) (x y : X) : Nat :=
  (xs.map (fun z => eqEntry s x z * eqEntry t z y)).sum

theorem compEntry_count {X A B : Type} [DecidableEq A] [DecidableEq B]
    (xs : List X) (s : X → A) (t : X → B) (x y : X) :
    compEntry xs s t x y =
      (xs.filter (fun z => decide (s x = s z ∧ t z = t y))).length := by
  induction xs with
  | nil => rfl
  | cons z zs ih =>
    unfold compEntry at ih ⊢
    simp only [List.map_cons, List.sum_cons]
    rw [ih]
    by_cases hs : s x = s z <;> by_cases ht : t z = t y <;>
      simp [eqEntry, hs, ht, Nat.add_comm]

/-- Cross-multiplied composition of conditional expectation matrices.
`ns`, `nt`, `ni` are the cardinalities of a single fiber of each map.
The hypothesis states uniform joint fibers on compatible pairs. -/
theorem averaging_meet {X A B C : Type} [DecidableEq A] [DecidableEq B]
    [DecidableEq C] (xs : List X) (s : X → A) (t : X → B)
    (i : X → C) (ns nt ni : Nat)
    (joint : ∀ x y, ni * (xs.filter (fun z =>
       decide (s x = s z ∧ t z = t y))).length =
         ns * nt * eqEntry i x y) (x y : X) :
    ni * compEntry xs s t x y = ns * nt * eqEntry i x y := by
  rw [compEntry_count]
  exact joint x y

section Semilattice
variable {I V : Type} (le : I → I → Prop) (meet : I → I → I)
variable (refl : ∀ a, le a a) (trans : ∀ a b c, le a b → le b c → le a c)
variable (antisymm : ∀ a b, le a b → le b a → a = b)
variable (left : ∀ a b, le (meet a b) a)
variable (right : ∀ a b, le (meet a b) b)
variable (greatest : ∀ a b c, le c a → le c b → le c (meet a b))

variable (zero v : V) (P : I → V → V)
variable (meetLaw : ∀ s t w, P s (P t w) = P (meet s t) w)

def support (v : V) (P : I → V → V) (s : I) := P s v = v

include meetLaw in
theorem support_meet (s t : I) (hs : support v P s) (ht : support v P t) :
    support v P (meet s t) := by
  unfold support at *
  rw [← meetLaw, ht, hs]

include meet refl antisymm right greatest meetLaw in
theorem support_up (s t : I) (hst : le s t) (hs : support v P s) :
    support v P t := by
  have hm : meet t s = s := antisymm _ _ (right t s) (greatest t s s hst (refl s))
  unfold support at *
  rw [← hs, meetLaw, hm, hs]

def meetFold (meet : I → I → I) (start : I) (xs : List I) : I :=
  xs.foldl meet start

include meetLaw in
theorem fold_support (start : I) (xs : List I)
    (hs : support v P start) (hall : ∀ x ∈ xs, support v P x) :
    support v P (meetFold meet start xs) := by
  induction xs generalizing start with
  | nil => exact hs
  | cons x xs ih =>
    exact ih (meet start x) (support_meet meet v P meetLaw start x hs (hall x (by simp)))
      (fun y hy => hall y (by simp [hy]))

include refl trans left in
theorem fold_below_start (start : I) (xs : List I) :
    le (meetFold meet start xs) start := by
  induction xs generalizing start with
  | nil => exact refl start
  | cons x xs ih =>
    exact trans _ _ _ (ih (meet start x)) (left start x)

include refl trans left right in
theorem fold_below_member (start : I) (xs : List I) (x : I) (hx : x ∈ xs) :
    le (meetFold meet start xs) x := by
  induction xs generalizing start with
  | nil => simp at hx
  | cons y ys ih =>
    rcases List.mem_cons.mp hx with h | h
    · subst y
      exact trans _ _ _ (fold_below_start le meet refl trans left (meet start x) ys) (right start x)
    · exact ih (meet start y) h

include meet refl trans antisymm left right greatest meetLaw in
/-- The nonzero joint eigenspace has a unique least support label.
The list is any complete enumeration of active (eigenvalue-one) labels. -/
theorem principal_support (start : I) (xs : List I)
    (hs : support v P start) (hall : ∀ x, x ∈ xs ↔ support v P x) :
    ∃ k, (∀ s, support v P s ↔ le k s) ∧
      ∀ k', (∀ s, support v P s ↔ le k' s) → k' = k := by
  let k := meetFold meet start xs
  have hk : support v P k := fold_support meet v P meetLaw start xs hs
    (fun x hx => (hall x).mp hx)
  have he : ∀ s, support v P s ↔ le k s := by
    intro s
    constructor
    · intro h
      exact fold_below_member le meet refl trans left right start xs s ((hall s).mpr h)
    · intro h
      exact support_up le meet refl antisymm right greatest v P meetLaw k s h hk
  refine ⟨k, he, ?_⟩
  intro k' h'
  exact antisymm _ _ ((h' k).mp ((he k).mpr (refl k)))
    ((he k').mp ((h' k').mpr (refl k')))

/-- With eigenvalues zero or one, the label completely determines every projection. -/
theorem flag_action (k s : I) (h : ∀ t, support v P t ↔ le k t)
    (flag : P s v = v ∨ P s v = zero) :
    (le k s → P s v = v) ∧ (¬ le k s → P s v = zero) := by
  constructor
  · exact (h s).mpr
  · intro hn
    rcases flag with he | hz
    · exact False.elim (hn ((h s).mp he))
    · exact hz

end Semilattice

/-- The exact number of free diagonal coordinates after gluing. -/
theorem diagonal_count (i a b c : Nat) :
    (i+a+b+c)+i = (i+a)+(i+b)+c := by omega

def tri : Nat → Nat
  | 0 => 0
  | n+1 => tri n + n

theorem tri_add (a b : Nat) : tri (a+b) = tri a + tri b + a*b := by
  induction b with
  | zero => simp [tri]
  | succ b ih =>
    rw [Nat.add_succ, tri, tri, ih, Nat.mul_succ]
    omega

/-- The free off-diagonal pairs are A×B, (I+A+B)×C, and pairs in C. -/
theorem offdiag_count (i a b c : Nat) :
    tri (i+a+b+c) + tri i =
      tri (i+a) + tri (i+b) + (a*b+(i+a+b)*c+tri c) := by
  simp only [tri_add, Nat.add_mul]
  omega

def chartSize (q E n : Nat) := E^n * q^(tri n)

theorem gluing_cardinality (q E i a b c : Nat) :
    chartSize q E (i+a+b+c) * chartSize q E i =
      chartSize q E (i+a) * chartSize q E (i+b) *
        (E^c * q^(a*b+(i+a+b)*c+tri c)) := by
  unfold chartSize
  have hd := diagonal_count i a b c
  have hp := offdiag_count i a b c
  calc
    _ = E^((i+a+b+c)+i) * q^(tri (i+a+b+c)+tri i) := by
      simp only [Nat.pow_add]; ac_rfl
    _ = E^((i+a)+(i+b)+c) * q^(tri (i+a)+tri (i+b)+(a*b+(i+a+b)*c+tri c)) := by rw [hd, hp]
    _ = _ := by simp only [Nat.pow_add]; ac_rfl

end ChartRestriction58

#print axioms ChartRestriction58.averaging_meet
#print axioms ChartRestriction58.principal_support
#print axioms ChartRestriction58.flag_action
#print axioms ChartRestriction58.gluing_cardinality
