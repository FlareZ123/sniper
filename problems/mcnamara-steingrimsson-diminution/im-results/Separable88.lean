import Std

namespace Separable88

def SumCut (w : Nat → Int) (n k : Nat) : Prop :=
  ∀ i j, i < k → k ≤ j → j < n → w i < w j

/-- A sum-indecomposable permutation of size at least 3 has an inversion
    spanning at least three positions, hence contains 231, 312, or 321. -/
theorem long_inversion (w : Nat → Int) (n : Nat) (hn : 3 ≤ n)
    (distinct : ∀ i j, i < j → j < n → w i ≠ w j)
    (indec : ∀ k, 0 < k → k < n → ¬ SumCut w n k) :
    ∃ i j, i + 2 ≤ j ∧ j < n ∧ w j < w i := by
  apply Classical.byContradiction
  intro noInv
  have far : ∀ i j, i + 2 ≤ j → j < n → w i < w j := by
    intro i j hij hj
    have hne := distinct i j (by omega) hj
    have hnot : ¬ w j < w i := by
      intro h
      exact noInv ⟨i,j,hij,hj,h⟩
    omega
  by_cases h01 : w 0 < w 1
  · apply indec 1 (by omega) (by omega)
    intro i j hi hj hjn
    have iz : i = 0 := by omega
    subst i
    by_cases h : j = 1
    · simpa [h] using h01
    · exact far 0 j (by omega) hjn
  · apply indec 2 (by omega) (by omega)
    intro i j hi hj hjn
    have h0 := far 0 j (by omega) hjn
    by_cases h : i = 0
    · simpa [h] using h0
    · have h1 : i = 1 := by omega
      subst i
      omega

/-- A triple with first value greater than last is indecomposable at both
    possible proper sum cuts. -/
theorem inversion_triple (a b c : Int) (h : c < a) :
    ¬ (a < b ∧ a < c) ∧ ¬ (a < c ∧ b < c) := by omega

/-- Relative-order equality of finite words; raw labels need not coincide. -/
def SameOrder (a b : List Int) : Prop := a.length = b.length ∧
  ∀ i j, i < a.length → j < a.length → (a[i]! < a[j]! ↔ b[i]! < b[j]!)

/-- The two copies form a direct or skew sum according to `skew`. -/
def Separated (skew : Bool) (a b : List Int) : Prop :=
  ∀ x ∈ a, ∀ y ∈ b, if skew then y < x else x < y

/-- Every selected letter outside the block is below all of it or above all
    of it, i.e. its values become consecutive after standardization. -/
def ValueInterval (outside block : List Int) : Prop :=
  ∀ x ∈ outside, (∀ y ∈ block, x < y) ∨ (∀ y ∈ block, y < x)

def Indecomp (skew : Bool) (a : List Int) : Prop :=
  ∀ k, 0 < k → k < a.length → ¬ SumCut (fun i => if skew then -a[i]! else a[i]!) a.length k

/-- Exact raw-word version of the duplicated-block obstruction. -/
def Duplication (lo hi : List Int) : Prop :=
  ∃ (l a b r : List Int) (skew : Bool),
    lo = l ++ a ++ r ∧ hi = l ++ a ++ b ++ r ∧
    3 ≤ a.length ∧ SameOrder a b ∧ Separated skew a b ∧
    Indecomp skew a ∧ ValueInterval (l ++ r) (a ++ b)

/-- Fill two equal sibling blocks, keeping all other selected leaves. The
    second block was omitted and the gap has no selected leaves. This is the
    concrete normal-omission construction, not a component-count axiom. -/
theorem normal_omission_witness
    (l a gap b r ls kept rs : List Int) (skew : Bool)
    (hl : ls.Sublist l) (ha : kept.Sublist a) (hr : rs.Sublist r)
    (len : 3 ≤ a.length) (same : SameOrder a b)
    (sep : Separated skew a b) (indec : Indecomp skew a)
    (outside : ValueInterval (l ++ r) (a ++ b)) :
    ∃ lo hi : List Int,
      (ls ++ kept ++ rs).Sublist lo ∧ lo.Sublist hi ∧
      hi.Sublist (l ++ a ++ gap ++ b ++ r) ∧
      hi.length = lo.length + a.length ∧ Duplication lo hi := by
  let lo := ls ++ a ++ rs
  let hi := ls ++ a ++ b ++ rs
  refine ⟨lo, hi, ?_, ?_, ?_, ?_, ?_⟩
  · exact (List.Sublist.append (List.Sublist.refl ls) ha).append (List.Sublist.refl rs)
  · have h : (ls ++ a ++ []).Sublist (ls ++ a ++ b) :=
      (List.Sublist.refl (ls ++ a)).append (List.nil_sublist b)
    exact by simpa only [lo, hi, List.append_nil] using h.append (List.Sublist.refl rs)
  · have h : (ls ++ a ++ []).Sublist (l ++ a ++ gap) :=
      (hl.append (List.Sublist.refl a)).append (List.nil_sublist gap)
    simpa [hi] using (h.append (List.Sublist.refl b)).append hr
  · have h := same.1
    simp only [lo, hi, List.length_append]
    omega
  · refine ⟨ls,a,b,rs,skew,rfl,rfl,len,same,sep,indec,?_⟩
    intro x hx
    exact outside x ((hl.append hr).subset hx)

/-- Maximal omitted subtrees partition the omitted leaves. Once all internal
    omissions have size two, the defect and rank have identical parity. -/
theorem omitted_sum_even (sizes : List Nat) (h : ∀ s ∈ sizes, s = 2) :
    sizes.sum = 2 * sizes.length := by
  induction sizes with
  | nil => simp
  | cons s ss ih =>
    have hs : s = 2 := h s (by simp)
    have hh : ∀ x ∈ ss, x = 2 := by
      intro x hx
      exact h x (by simp [hx])
    simp [hs, ih hh]
    omega

theorem normal_defect_parity (rank defect : Nat) (sizes : List Nat)
    (partition : rank = defect + sizes.sum) (short : ∀ s ∈ sizes, s = 2) :
    rank % 2 = defect % 2 := by
  rw [omitted_sum_even sizes short] at partition
  omega

#print axioms long_inversion
#print axioms inversion_triple
#print axioms normal_omission_witness
#print axioms normal_defect_parity
end Separable88
