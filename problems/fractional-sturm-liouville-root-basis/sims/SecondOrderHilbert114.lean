import Std
set_option warningAsError true
namespace SecondOrderHilbert114

/-- The selected and complementary frequencies in the dyadic band [2^k,2^(k+1)). -/
def picked (J : List Nat) (k : Nat) : List Nat :=
  ((List.range (2^k)).map (fun i => 2^k+i)).filter (fun n => J.contains n)
def missed (J : List Nat) (k : Nat) : List Nat :=
  ((List.range (2^k)).map (fun i => 2^k+i)).filter (fun n => !(J.contains n))

theorem filterPartitionLength {α : Type} (p : α → Bool) (l : List α) :
    (l.filter p).length + (l.filter (fun x => !(p x))).length = l.length := by
  induction l with
  | nil => simp
  | cons a l ih => cases h : p a <;> simp [h] at * <;> omega

theorem bandPartition (J : List Nat) (k : Nat) :
    (picked J k).length + (missed J k).length = 2^k := by
  unfold picked missed
  rw [filterPartitionLength, List.length_map, List.length_range]

theorem selectedFull (J : List Nat) (k : Nat)
    (h : ∀ i, i < 2^k → 2^k+i ∈ J) : (picked J k).length = 2^k := by
  unfold picked
  have he : (((List.range (2^k)).map (fun i => 2^k+i)).filter (fun n => J.contains n)) =
      (List.range (2^k)).map (fun i => 2^k+i) := by
    apply List.filter_eq_self.mpr
    intro a ha
    obtain ⟨i,hi,heq⟩ := List.mem_map.mp ha
    rw [← heq]
    exact List.contains_iff_mem.mpr (h i (List.mem_range.mp hi))
  rw [he, List.length_map, List.length_range]

theorem finiteBound (J : List Nat) : ∃ M, ∀ n, n ∈ J → n ≤ M := by
  induction J with
  | nil => exact ⟨0, by simp⟩
  | cons a J ih =>
    obtain ⟨M,hM⟩ := ih
    refine ⟨max a M, ?_⟩
    intro n hn
    rcases List.mem_cons.mp hn with he | hm
    · omega
    · have h := hM n hm
      omega

theorem powDominates (k : Nat) : k+1 ≤ 2^k := by
  induction k with
  | zero => decide
  | succ k ih => rw [Nat.pow_succ]; omega

theorem finiteSelectionEventuallyEmpty (J : List Nat) :
    ∃ B, ∀ k, B ≤ k → (picked J k).length = 0 := by
  obtain ⟨M,hM⟩ := finiteBound J
  refine ⟨M, ?_⟩
  intro k hk
  unfold picked
  have he : (((List.range (2^k)).map (fun i => 2^k+i)).filter (fun n => J.contains n)) = [] := by
    apply List.filter_eq_nil_iff.mpr
    intro a ha hn
    obtain ⟨i,hi,heq⟩ := List.mem_map.mp ha
    have hb := hM a (List.contains_iff_mem.mp hn)
    have hp := powDominates k
    omega
  rw [he]
  rfl

/-- Any finite union of brackets that includes at least half of one band has a
    later dense-to-nondense crossing. The complement is dense in the next band. -/
theorem denseCrossing (J : List Nat) (k0 : Nat)
    (h0 : 2^k0 ≤ 2*(picked J k0).length) :
    ∃ k, k0 ≤ k ∧ 2^k ≤ 2*(picked J k).length ∧
      2^(k+1) ≤ 2*(missed J (k+1)).length := by
  by_cases hx : ∃ k, k0 ≤ k ∧ 2^k ≤ 2*(picked J k).length ∧
      ¬ (2^(k+1) ≤ 2*(picked J (k+1)).length)
  · obtain ⟨k,hk,hyes,hno⟩ := hx
    have hpart := bandPartition J (k+1)
    exact ⟨k,hk,hyes,by omega⟩
  · exfalso
    have hs : ∀ k, k0 ≤ k → 2^k ≤ 2*(picked J k).length →
        2^(k+1) ≤ 2*(picked J (k+1)).length := by
      intro k hk hyes
      by_cases h : 2^(k+1) ≤ 2*(picked J (k+1)).length
      · exact h
      · exact False.elim (hx ⟨k,hk,hyes,h⟩)
    have hall : ∀ j, 2^(k0+j) ≤ 2*(picked J (k0+j)).length := by
      intro j
      induction j with
      | zero => simpa using h0
      | succ j ih => exact hs (k0+j) (by omega) ih
    obtain ⟨B,hB⟩ := finiteSelectionEventuallyEmpty J
    have h := hall B
    rw [hB (k0+B) (by omega)] at h
    have hp := Nat.two_pow_pos (k0+B)
    omega

/-- Eventual inclusion of each frequency implies eventual inclusion of any
    finite set of frequencies. No assumption on the ordering of brackets. -/
theorem finiteCoverage (J : Nat → List Nat)
    (h : ∀ n, ∃ j, ∀ m, j ≤ m → n ∈ J m) (l : List Nat) :
    ∃ j, ∀ m, j ≤ m → ∀ n, n ∈ l → n ∈ J m := by
  induction l with
  | nil => exact ⟨0,by simp⟩
  | cons a l ih =>
    obtain ⟨j,hj⟩ := h a
    obtain ⟨k,hk⟩ := ih
    refine ⟨max j k, ?_⟩
    intro m hm n hn
    rcases List.mem_cons.mp hn with he | hl
    · rw [he]
      exact hj m (by omega)
    · exact hk m (by omega) n hl

/-- The dense adjacent bands can be found arbitrarily late for partial-sum
    projections of any finite-bracket ordering exhausting the frequencies. -/
theorem arbitraryLateDenseBands (J : Nat → List Nat)
    (h : ∀ n, ∃ j, ∀ m, j ≤ m → n ∈ J m) (k0 j0 : Nat) :
    ∃ j k, j0 ≤ j ∧ k0 ≤ k ∧
      2^k ≤ 2*(picked (J j) k).length ∧
      2^(k+1) ≤ 2*(missed (J j) (k+1)).length := by
  obtain ⟨j,hj⟩ := finiteCoverage J h ((List.range (2^k0)).map (fun i => 2^k0+i))
  let m := max j j0
  have hfull : (picked (J m) k0).length = 2^k0 := by
    apply selectedFull
    intro i hi
    apply hj m (by dsimp [m]; omega)
    exact List.mem_map.mpr ⟨i,List.mem_range.mpr hi,rfl⟩
  obtain ⟨k,hk,hA,hB⟩ := denseCrossing (J m) k0 (by rw [hfull]; omega)
  exact ⟨m,k,by dsimp [m]; omega,hk,hA,hB⟩

/-- All the exponents entering the weighted Schur estimates lie on the
    appropriate strict sides of -1/2 in the positive Hilbert regime. -/
theorem schurExponents (gamma beta delta zeta : Rat)
    (hb : 0 ≤ beta) (hb' : beta < 3/2)
    (hg : 1/2 < gamma) (hg' : gamma < 5/2) (hgb : beta < gamma)
    (hd : delta = 2-beta) (hz : zeta = gamma-beta) :
    0 < zeta ∧ zeta < 3 ∧ 1/2 < delta ∧ delta < 5/2 ∧
    -1/2 < gamma-1 ∧ -1/2 < delta-1 ∧ gamma-3 < -1/2 ∧ delta-3 < -1/2 := by
  grind

/-- The common tail has coefficient N^(gamma-2), strictly dominating the
    Bessel error sqrt(N) above the endpoint, and the same power at equality. -/
theorem tailThreshold (gamma : Rat) (h : 5/2 ≤ gamma) (h' : gamma < 3) :
    0 < gamma-2 ∧ 1/2 ≤ gamma-2 ∧ gamma-3 < 0 ∧ gamma-5 < -2 ∧
    (gamma=5/2 ∧ gamma-2=1/2 ∨ 5/2<gamma ∧ 1/2<gamma-2) := by
  grind

/-- The zero-space threshold for general p, expressed in terms of u=1/p. -/
theorem zeroRootThreshold (gamma beta delta u : Rat)
    (hu : 0 < u) (hu' : u < 1) (hb : 0 ≤ beta)
    (hd : delta=2-beta) (hg : 3-u < gamma) :
    2 < gamma ∧ -u < gamma-3 ∧ delta-1 < 1+u := by
  grind

/-- The partial-sum projection bound from a pair of unit sums separated by it. -/
theorem quantitativeSeparation (normP distance lower : Rat)
    (hd : 0 < distance) (h1 : 1 ≤ normP*distance)
    (h2 : lower*distance ≤ 1) : lower ≤ normP :=
  Rat.le_of_mul_le_mul_right (Rat.le_trans h2 h1) hd

#print axioms filterPartitionLength
#print axioms bandPartition
#print axioms selectedFull
#print axioms finiteBound
#print axioms powDominates
#print axioms finiteSelectionEventuallyEmpty
#print axioms denseCrossing
#print axioms finiteCoverage
#print axioms arbitraryLateDenseBands
#print axioms schurExponents
#print axioms tailThreshold
#print axioms zeroRootThreshold
#print axioms quantitativeSeparation
end SecondOrderHilbert114
