import Std

namespace AD24

-- All nine vertices are the ordered pairs in {0,1,2}^2, via quotient/remainder.
def adj (u v : Nat) : Bool := (u / 3 != v / 3) && (u % 3 != v % 3)
def closed (u v : Nat) : Bool := (u == v) || adj u v

def vertices : List Nat := List.range 9
def member (s v : Nat) : Bool := s.testBit v

def privateWitness (s u v : Nat) : Bool :=
  closed u v && vertices.all (fun w => !member s w || (w == u) || !closed w v)

def irredundant (s : Nat) : Bool :=
  vertices.all (fun u => !member s u || vertices.any (privateWitness s u))

def independent (s : Nat) : Bool :=
  vertices.all (fun u => !member s u || vertices.all (fun v => !member s v || !adj u v))

def cardinal (s : Nat) : Nat := (vertices.filter (member s)).length

def exhaustive (s : Nat) : Bool := !irredundant s || (cardinal s <= 3)

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
-- Every mask of the 9-bit vertex set, kernel reduction only.
theorem all_masks : (List.range 512).all exhaustive = true := by decide

theorem row_witness : independent 7 = true ∧ irredundant 7 = true ∧ cardinal 7 = 3 := by decide

theorem upper (s : Nat) (hs : s < 512) (hi : irredundant s = true) : cardinal s ≤ 3 := by
  have h := List.all_eq_true.mp all_masks s (List.mem_range.mpr hs)
  simp [exhaustive, hi] at h
  exact h

-- The all-social large-dimension arithmetic, independent of graph structure.
theorem slice_ge (d : Nat) : 2^(d+3) ≤ 3^(d+2) := by
  induction d with
  | zero => decide
  | succ d ih =>
    calc
      2^(d+1+3) = 2^(d+3)*2 := by
        rw [show d+1+3 = (d+3)+1 by omega]
        exact Nat.pow_succ 2 (d+3)
      _ ≤ 3^(d+2)*3 := by omega
      _ = 3^(d+1+2) := by
        rw [show d+1+2 = (d+2)+1 by omega]
        exact (Nat.pow_succ 3 (d+2)).symm

-- In the nonempty-support case each new support contributes at least two clones.
-- This arithmetic formulation has no subtraction underflow.
theorem payment (dim r b f k old new l : Nat)
    (hr : 2*r+b ≤ dim) (hf : f ≤ r) (hk : 2*(f+k) = dim)
    (hw : old+2*k ≤ new) (hl : l ≤ old) : l+b ≤ new := by omega

#print axioms all_masks
#print axioms row_witness
#print axioms upper
#print axioms slice_ge
#print axioms payment
-- The source uses strict inequality of closed-neighborhood sets after deletion.
-- This is exactly the private-witness formulation, without graph-specific axioms.
def neighborhood {V : Type} (N : V → V → Prop) (S : V → Prop) (v : V) : Prop :=
  ∃ w, S w ∧ N w v

theorem source_private {V : Type} (N : V → V → Prop) (S : V → Prop)
    (u : V) (hu : S u) :
    neighborhood N (fun w => S w ∧ w ≠ u) ≠ neighborhood N S ↔
    ∃ v, N u v ∧ ∀ w, S w → w ≠ u → ¬ N w v := by
  classical
  constructor
  · intro hn
    apply Classical.byContradiction
    intro h
    apply hn
    funext v
    apply propext
    constructor
    · rintro ⟨w, ⟨hw, _⟩, hv⟩
      exact ⟨w, hw, hv⟩
    · rintro ⟨w, hw, hv⟩
      by_cases hwu : w = u
      · subst w
        apply Classical.byContradiction
        intro hn'
        apply h
        refine ⟨v, hv, ?_⟩
        intro z hz hzu hzv
        exact hn' ⟨z, ⟨hz, hzu⟩, hzv⟩
      · exact ⟨w, ⟨hw, hwu⟩, hv⟩
  · rintro ⟨v, huv, huniq⟩ heq
    have hmem : neighborhood N S v := ⟨u, hu, huv⟩
    rw [← heq] at hmem
    obtain ⟨w, ⟨hw, hwu⟩, hwv⟩ := hmem
    exact huniq w hw hwu hwv

-- Encode every Boolean subset on the first n vertex indices, not merely a
-- hand-picked family of bitmasks.
def encode : Nat → (Nat → Bool) → Nat
  | 0, _ => 0
  | n+1, f => (f 0).toNat + 2 * encode n (fun i => f (i+1))

theorem encode_bound (n : Nat) (f : Nat → Bool) : encode n f < 2^n := by
  induction n generalizing f with
  | zero => simp [encode]
  | succ n ih =>
    have h := ih (fun i => f (i+1))
    simp only [encode, Nat.pow_succ]
    cases h0 : f 0 <;> simp <;> omega

theorem encode_bit (n : Nat) (f : Nat → Bool) (i : Nat) (hi : i < n) :
    member (encode n f) i = f i := by
  induction n generalizing f i with
  | zero => omega
  | succ n ih =>
    cases i with
    | zero =>
      simp only [member, encode, Nat.testBit_zero]
      cases h0 : f 0 <;> simp <;> omega
    | succ i =>
      have hn : i < n := by omega
      have h := ih (fun j => f (j+1)) i hn
      simp only [member, encode, Nat.testBit_succ] at *
      have hd : ((f 0).toNat + 2 * encode n (fun j => f (j+1))) / 2 =
          encode n (fun j => f (j+1)) := by
        cases h0 : f 0 <;> simp <;> omega
      rw [hd]
      exact h

-- Direct semantic statement of the source condition, with all vertices bounded.
def graphIrred (f : Nat → Bool) : Prop :=
  ∀ u, u < 9 → f u = true → ∃ v, v < 9 ∧ closed u v = true ∧
    ∀ w, w < 9 → f w = true → w ≠ u → closed w v = false

theorem mask_irred_iff (s : Nat) : irredundant s = true ↔ graphIrred (member s) := by
  simp only [irredundant, graphIrred, vertices, List.all_eq_true, List.mem_range,
    List.any_eq_true, privateWitness, Bool.or_eq_true, Bool.and_eq_true,
    beq_iff_eq]
  constructor
  · intro h u hu hsu
    rcases h u hu with hfalse | ⟨v, hv, hc, hp⟩
    · simp [hsu] at hfalse
    · refine ⟨v, hv, hc, ?_⟩
      intro w hw hsw hne
      rcases hp w hw with (hf | heq) | hp'
      · simp [hsw] at hf
      · exact False.elim (hne heq)
      · simpa using hp'
  · intro h u hu
    cases hsu : member s u with
    | false => exact Or.inl rfl
    | true =>
      right
      obtain ⟨v, hv, hc, hp⟩ := h u hu hsu
      refine ⟨v, hv, hc, ?_⟩
      intro w hw
      cases hsw : member s w with
      | false => exact Or.inl (Or.inl rfl)
      | true =>
        by_cases he : w = u
        · exact Or.inl (Or.inr he)
        · exact Or.inr (by simpa using hp w hw hsw he)

-- All arbitrary Boolean vertex subsets satisfy the same upper bound.
theorem arbitrary_subset_upper (f : Nat → Bool) (h : graphIrred f) :
    (vertices.filter f).length ≤ 3 := by
  let s := encode 9 f
  have hs : s < 512 := encode_bound 9 f
  have hb (i : Nat) (hi : i < 9) : member s i = f i := encode_bit 9 f i hi
  have hg : graphIrred (member s) := by
    intro u hu hsu
    rw [hb u hu] at hsu
    obtain ⟨v, hv, hc, hp⟩ := h u hu hsu
    refine ⟨v, hv, hc, ?_⟩
    intro w hw hsw hne
    rw [hb w hw] at hsw
    exact hp w hw hsw hne
  have hu := upper s hs ((mask_irred_iff s).mpr hg)
  have he : vertices.filter (member s) = vertices.filter f := by
    apply List.filter_congr
    intro a ha
    exact hb a (List.mem_range.mp ha)
  rw [← he]
  exact hu

#print axioms source_private
#print axioms encode_bound
#print axioms encode_bit
#print axioms mask_irred_iff
#print axioms arbitrary_subset_upper

end AD24
