import Std

namespace BoundaryRigidity54

/-- At complementary base cost at least six, a complete weight-two component
can tie the empty choice only at cost six, one edge, and no higher contacts.
Use nonnegative shifted cost to avoid truncated subtraction. -/
theorem empty_tie (P z r : Nat) (hP : 6 ≤ P) (hz : 1 ≤ z) :
    2 ≤ (P-4)*z+r ∧
    ((P-4)*z+r = 2 ↔ P=6 ∧ z=1 ∧ r=0) := by
  have h : 2 ≤ P-4 := by omega
  have hmul := Nat.mul_le_mul h hz
  have hp := Nat.mul_le_mul_left (P-4) hz
  have hz' := Nat.mul_le_mul_right z h
  constructor
  · omega
  · constructor
    · intro heq
      omega
    · rintro ⟨rfl,rfl,rfl⟩
      decide

/-- Cost comparison of a nonempty selected subset (z' edges, s components,
r' higher contacts) with the full connected component (z edges, r contacts).
Positive difference is forced by any proper edge subset. -/
theorem nonempty_gap (P z z' s r r' : Nat)
    (hP : 6 ≤ P) (hzz : z' ≤ z) (hs : 1 ≤ s) (hrr : r' ≤ r) :
    (P-4)*z' + 2 + r' ≤ (P-4)*z + 2*s + r ∧
    ((P-4)*z' + 2 + r' = (P-4)*z + 2*s + r ↔
      z'=z ∧ s=1 ∧ r'=r) := by
  have hmul := Nat.mul_le_mul_left (P-4) hzz
  have hpos : 0 < P-4 := by omega
  constructor
  · omega
  · constructor
    · intro heq
      have hm : (P-4)*z' = (P-4)*z := by omega
      have hz : z'=z := (Nat.eq_of_mul_eq_mul_left hpos hm)
      omega
    · rintro ⟨rfl,rfl,rfl⟩
      omega

/-- For P≥6, any positive higher-weight surplus exceeds its virtual tag cost. -/
theorem higher_surplus (P x : Nat) (hP : 6 ≤ P) :
    3*min x 2 ≤ P*x ∧ (3*min x 2 = P*x ↔ x=0) := by
  have h := Nat.mul_le_mul_right x hP
  have hm := Nat.mul_le_mul_left 3 (Nat.min_le_left x 2)
  constructor
  · omega
  · constructor
    · intro heq; omega
    · rintro rfl; simp

/-- Extra base vertices have strictly positive net cost. -/
theorem mixed_surplus (P X : Nat) (hP : 6 ≤ P) :
    ((P-1)*X = 0 ↔ X=0) := by
  have hp : P-1 ≠ 0 := by omega
  simp [Nat.mul_eq_zero, hp]

/-- At an inactive edge, saturated rank-plus-tag cost forces both endpoint
crossings and exactly rank-one occurrences. -/
theorem inactive_saturation (f n u v : Nat) (hn : n ≤ f)
    (hu : u ≤ n) (hv : v ≤ n) (heq : f+n = u+v) :
    f=n ∧ u=n ∧ v=n := by omega

/-- Zero maximum junction cap forces no crossing labels. -/
theorem zero_cap (k t rest cap : Nat) (hc : cap=0) (_ht : t ≤ k)
    (hr : rest ≤ cap) (heq : min t cap + rest = k+cap) : k=0 := by omega

/-- The nonnegative product expansion, tracking only terms of degree 0 and 1
in the excesses. The linear part is the sum of each excess times its
complementary base product. -/
def base : List (Nat × Nat) → Nat
  | [] => 1
  | (b,_)::xs => b * base xs

def total : List (Nat × Nat) → Nat
  | [] => 1
  | (b,d)::xs => (b+d) * total xs

def linear : List (Nat × Nat) → Nat
  | [] => 0
  | (b,d)::xs => b * linear xs + d * base xs

def positives : List (Nat × Nat) → Nat
  | [] => 0
  | (_,d)::xs => (if d=0 then 0 else 1) + positives xs

def basesPos (xs : List (Nat × Nat)) : Prop := ∀ p ∈ xs, 0 < p.1

theorem base_pos (xs : List (Nat × Nat)) (hp : basesPos xs) : 0 < base xs := by
  induction xs with
  | nil => decide
  | cons p xs ih =>
    have hb : 0 < p.1 := hp p (by simp)
    have ht : basesPos xs := fun q hq => hp q (by simp [hq])
    cases p with | mk b d => exact Nat.mul_pos hb (ih ht)

theorem linear_pos (xs : List (Nat × Nat)) (hp : basesPos xs)
    (hn : 0 < positives xs) : 0 < linear xs := by
  induction xs with
  | nil => simp [positives] at hn
  | cons p xs ih =>
    have hb : 0 < p.1 := hp p (by simp)
    have ht : basesPos xs := fun q hq => hp q (by simp [hq])
    obtain ⟨b,d⟩ := p
    by_cases hd : d=0
    · subst d
      simp [positives] at hn
      have hl := Nat.mul_pos hb (ih ht hn)
      simpa [linear] using hl
    · have hdb := Nat.mul_pos (Nat.pos_of_ne_zero hd) (base_pos xs ht)
      simp only [linear]
      omega

theorem expansion_bound (xs : List (Nat × Nat)) : base xs + linear xs ≤ total xs := by
  induction xs with
  | nil => decide
  | cons p xs ih =>
    obtain ⟨b,d⟩ := p
    have hb := Nat.mul_le_mul_left b ih
    have hd := Nat.mul_le_mul_left d ih
    simp only [Nat.mul_add] at hb hd
    simp only [base, linear, total, Nat.add_mul]
    omega

theorem expansion_strict (xs : List (Nat × Nat)) (hp : basesPos xs)
    (hn : 2 ≤ positives xs) : base xs + linear xs < total xs := by
  induction xs with
  | nil => simp [positives] at hn
  | cons p xs ih =>
    have hb : 0 < p.1 := hp p (by simp)
    have ht : basesPos xs := fun q hq => hp q (by simp [hq])
    obtain ⟨b,d⟩ := p
    by_cases hd : d=0
    · subst d
      simp [positives] at hn
      have h := Nat.mul_lt_mul_of_pos_left (ih ht hn) hb
      simp only [Nat.mul_add] at h
      simp only [base, linear, total, Nat.add_zero, Nat.zero_mul]
      omega
    · have hnt : 0 < positives xs := by simp [positives, hd] at hn; omega
      have hlin := linear_pos xs ht hnt
      have hdl := Nat.mul_pos (Nat.pos_of_ne_zero hd) hlin
      have hbound := expansion_bound xs
      have h1 := Nat.mul_le_mul_left b hbound
      have h2 := Nat.mul_le_mul_left d hbound
      simp only [Nat.mul_add] at h1 h2
      simp only [base, linear, total, Nat.add_mul]
      omega

theorem at_most_one_excess (xs : List (Nat × Nat)) (hp : basesPos xs)
    (heq : total xs = base xs + linear xs) : positives xs ≤ 1 := by
  by_cases h : positives xs ≤ 1
  · exact h
  · have h' : 2 ≤ positives xs := by omega
    have hs := expansion_strict xs hp h'
    omega

/-- P=3: every nonempty selected component has strictly positive cost,
using the tree contact bound r <= z+1. -/
theorem cost_three_empty (z r : Nat) (hz : 1 ≤ z) (hr : r ≤ z+1) :
    r < z+2 := by omega

/-- P=4: equality of a nonempty selected forest with its whole component
requires connectedness and every higher-weight contact, not every edge. -/
theorem cost_four_nonempty (s r r' : Nat) (hs : 1 ≤ s) (hr : r' ≤ r) :
    2+r' ≤ 2*s+r ∧ (2+r'=2*s+r ↔ s=1 ∧ r'=r) := by omega

/-- P=5: strict edge omission; empty and full tie at z+r=2. -/
theorem cost_five_nonempty (z z' s r r' : Nat)
    (hz : z' ≤ z) (hs : 1 ≤ s) (hr : r' ≤ r) :
    z'+2+r' ≤ z+2*s+r ∧
    (z'+2+r'=z+2*s+r ↔ z'=z ∧ s=1 ∧ r'=r) := by omega

/-- At P=3 the dummy credit saturates exactly for x<=2. -/
theorem virtual_exact_three (x : Nat) : 3*x = 3*min x 2 ↔ x ≤ 2 := by omega

/-- With cap-one junctions, the saturated per-edge charge forces exactly
all selected real spans two, and no extra active tag. Here s counts actual
selected tags, v dummies, n total actual tags, f actual total span. -/
theorem cost_three_occurrences (s v n f : Nat)
    (hsv : s+v=2) (hsn : s ≤ n) (hf : 2*s+(n-s) ≤ f)
    (heq : f+n+3*v=6) : n=s ∧ f=2*s := by omega

/-- A rank-two inactive block cannot carry a tag: every occurrence would
have span one by charge saturation, but crossing both ends requires span two. -/
theorem inactive_no_cross (f n u v : Nat) (hn : n ≤ f)
    (hu : u ≤ n) (hv : v ≤ n) (heq : f+n=u+v)
    (hspan : u=n → v=n → 2*n ≤ f) : n=0 := by
  obtain ⟨hfn, hun, hvn⟩ := inactive_saturation f n u v hn hu hv heq
  have h := hspan hun hvn
  omega

/-- A small reachability kernel for the one-thick-square classification.
A proper nonempty predecessor-closed set can cease to be closed under a
single new arrow only if the arrow enters the set; the dual holds for a
successor-closed set. Thus a single added arrow can make a condensation
strongly connected only from its sole sink to its sole source. -/
inductive Reach {α : Type} (R : α → α → Prop) : α → α → Prop where
  | refl (a : α) : Reach R a a
  | cons {a b c : α} : R a b → Reach R b c → Reach R a c

def Added {α : Type} (R : α → α → Prop) (g d : α) (a b : α) : Prop :=
  R a b ∨ (a=g ∧ b=d)

theorem reach_backward {α : Type} {R : α → α → Prop} {S : α → Prop}
    (hS : ∀ a b, R a b → S b → S a) {a b : α}
    (h : Reach R a b) : S b → S a := by
  induction h with
  | refl => exact id
  | cons e _ ih => exact fun hs => hS _ _ e (ih hs)

theorem reach_forward {α : Type} {R : α → α → Prop} {S : α → Prop}
    (hS : ∀ a b, R a b → S a → S b) {a b : α}
    (h : Reach R a b) : S a → S b := by
  induction h with
  | refl => exact id
  | cons e _ ih => exact fun hs => ih (hS _ _ e hs)

theorem arrow_enters_source {α : Type} (R : α → α → Prop) (S : α → Prop)
    (g d inside outside : α) (hi : S inside) (ho : ¬ S outside)
    (hS : ∀ a b, R a b → S b → S a)
    (hconn : ∀ a b, Reach (Added R g d) a b) : S d := by
  by_cases hd : S d
  · exact hd
  · have hc : ∀ a b, Added R g d a b → S b → S a := by
      intro a b h hs
      rcases h with e | ⟨_, rfl⟩
      · exact hS a b e hs
      · exact False.elim (hd hs)
    exact False.elim (ho (reach_backward hc (hconn outside inside) hi))

theorem arrow_leaves_sink {α : Type} (R : α → α → Prop) (S : α → Prop)
    (g d inside outside : α) (hi : S inside) (ho : ¬ S outside)
    (hS : ∀ a b, R a b → S a → S b)
    (hconn : ∀ a b, Reach (Added R g d) a b) : S g := by
  by_cases hg : S g
  · exact hg
  · have hc : ∀ a b, Added R g d a b → S a → S b := by
      intro a b h hs
      rcases h with e | ⟨rfl, _⟩
      · exact hS a b e hs
      · exact False.elim (hg hs)
    exact False.elim (ho (reach_forward hc (hconn inside outside) hi))

#print axioms empty_tie
#print axioms nonempty_gap
#print axioms higher_surplus
#print axioms mixed_surplus
#print axioms inactive_saturation
#print axioms zero_cap
#print axioms base_pos
#print axioms linear_pos
#print axioms expansion_bound
#print axioms expansion_strict
#print axioms at_most_one_excess
#print axioms cost_three_empty
#print axioms cost_four_nonempty
#print axioms cost_five_nonempty
#print axioms virtual_exact_three
#print axioms cost_three_occurrences
#print axioms inactive_no_cross
#print axioms reach_backward
#print axioms reach_forward
#print axioms arrow_enters_source
#print axioms arrow_leaves_sink
end BoundaryRigidity54
