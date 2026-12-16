import Std

namespace Alternation40

-- Final group shapes for a target with eccentricity at most three.
inductive Shape (V : Type) where
  | single (u : V)
  | pair (u v : V)
  | star (u v w : V)
  | chain (u v w : V)

def Shape.labels {V : Type} : Shape V -> List V
  | .single u => [u]
  | .pair u v => [u,v]
  | .star u v w => [u,v,w]
  | .chain u v w => [u,v,w]

def Shape.legal {V : Type} (t : V) (E : V -> V -> Prop)
    (d : V -> V -> Nat) : Shape V -> Prop
  | .single u => d u t = 1
  | .pair u v => E u v ∧ d v t = 2
  | .star u v w => E u w ∧ E v w ∧ d w t = 3
  | .chain u v w => E u v ∧ d v w = 2 ∧ d w t = 3

-- All module vertices have target-distance two. Outside the attachment
-- vertex c, no edge crosses the module boundary. No distance-two jump
-- from a module vertex reaches a vertex at target-distance three.
-- Thus a final group avoiding c and meeting the module is an internal pair.
theorem isolated_pair {V : Type} (c t : V) (E : V -> V -> Prop)
    (d : V -> V -> Nat) (M : V -> Prop)
    (hd : forall u, M u -> d u t = 2)
    (he : forall u v, u ≠ c -> v ≠ c -> E u v -> (M u ↔ M v))
    (hj : forall u w, M u -> d u w = 2 -> d w t ≠ 3)
    (s : Shape V) (hl : s.legal t E d) (hc : c ∉ s.labels)
    (z : V) (hz : z ∈ s.labels) (hm : M z) :
    exists u v, s = .pair u v ∧ M u ∧ M v := by
  cases s with
  | single u =>
    simp [Shape.labels] at hz hc
    subst z
    have h := hd u hm
    change d u t = 1 at hl
    omega
  | pair u v =>
    simp [Shape.labels] at hz hc
    rcases hl with ⟨huv, _⟩
    have heq := he u v (Ne.symm hc.1) (Ne.symm hc.2) huv
    rcases hz with h | h
    · subst z; exact ⟨u,v,rfl,hm,heq.mp hm⟩
    · subst z; exact ⟨u,v,rfl,heq.mpr hm,hm⟩
  | star u v w =>
    simp [Shape.labels] at hz hc
    rcases hl with ⟨huw,hvw,hwt⟩
    have eu := he u w (Ne.symm hc.1) (Ne.symm hc.2.2) huw
    have ev := he v w (Ne.symm hc.2.1) (Ne.symm hc.2.2) hvw
    have hw : M w := by
      rcases hz with h | h | h
      · subst z; exact eu.mp hm
      · subst z; exact ev.mp hm
      · subst z; exact hm
    have hh := hd w hw
    omega
  | chain u v w =>
    simp [Shape.labels] at hz hc
    rcases hl with ⟨huv,hvw,hwt⟩
    have eu := he u v (Ne.symm hc.1) (Ne.symm hc.2.1) huv
    rcases hz with h | h | h
    · subst z; exact False.elim (hj v w (eu.mp hm) hvw hwt)
    · subst z; exact False.elim (hj v w hm hvw hwt)
    · subst z; have hh := hd w hm; omega

structure GCount where
  a : Nat
  b : Nat
  c : Nat

def sumA (xs : List GCount) : Nat := (xs.map GCount.a).sum
def sumB (xs : List GCount) : Nat := (xs.map GCount.b).sum
def sumC (xs : List GCount) : Nat := (xs.map GCount.c).sum

def Good (g : GCount) : Prop :=
  (g.c = 0 -> g.a % 2 = 0 ∧ g.b % 2 = 0) /\
  (0 < g.c -> g.a = 0 ∨ g.b = 0)

theorem zero_center_even (xs : List GCount)
    (h : forall g, g ∈ xs -> Good g) (hc : sumC xs = 0) :
    sumA xs % 2 = 0 ∧ sumB xs % 2 = 0 := by
  induction xs with
  | nil => simp [sumA,sumB]
  | cons g xs ih =>
    have hg := h g (by simp)
    have ht : forall q, q ∈ xs -> Good q := by
      intro q hq; exact h q (by simp [hq])
    simp only [sumC,List.map_cons,List.sum_cons] at hc
    have hgc : g.c = 0 := by omega
    have htc : sumC xs = 0 := by simpa [sumC] using (show (List.map GCount.c xs).sum = 0 by omega)
    have hge := hg.1 hgc
    have hte := ih ht htc
    simp only [sumA,sumB,List.map_cons,List.sum_cons] at *
    omega

theorem two_odd_modules_impossible (xs : List GCount)
    (h : forall g, g ∈ xs -> Good g) (hc : sumC xs ≤ 1)
    (ha : sumA xs % 2 = 1) (hb : sumB xs % 2 = 1) : False := by
  induction xs with
  | nil => simp [sumA] at ha
  | cons g xs ih =>
    have hg := h g (by simp)
    have ht : forall q, q ∈ xs -> Good q := by
      intro q hq; exact h q (by simp [hq])
    simp only [sumA,sumB,sumC,List.map_cons,List.sum_cons] at ha hb hc
    by_cases hgc : g.c = 0
    · have hge := hg.1 hgc
      apply ih ht
      · simp [sumC]; omega
      · simp [sumA]; omega
      · simp [sumB]; omega
    · have hpos : 0 < g.c := by omega
      have htc : sumC xs = 0 := by simp [sumC]; omega
      have he := zero_center_even xs ht htc
      rcases hg.2 hpos with hza | hzb
      · simp [sumA,sumB] at he; omega
      · simp [sumA,sumB] at he; omega

-- Residues for the only exceptional deep-target core cases.
theorem core_residue_two (f : Nat) (h : f % 3 = 2) :
    f + 1 = 3 * ((f+1)/3) := by omega

theorem core_residue_one (f : Nat) (h : f % 3 = 1) :
    f+1 = 2 + 3*((f-1)/3) := by omega

theorem core_residue_zero (f : Nat) (hf : 6 ≤ f) (h : f % 3 = 0) :
    f+1 = 4 + 3*((f-3)/3) := by omega

#print axioms isolated_pair
#print axioms zero_center_even
#print axioms two_odd_modules_impossible
#print axioms core_residue_two
#print axioms core_residue_one
#print axioms core_residue_zero
end Alternation40
