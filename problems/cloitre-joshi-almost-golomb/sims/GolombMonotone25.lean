import Std

namespace GolombMonotone25

/-- A local length increment between two consecutive orders is either 0 or 1. -/
def LocalExpansion (B0 B1 : Int → Int) (K : Nat) : Prop :=
  ∀ q : Int, -(K : Int) ≤ q → q < K →
    B0 (q+1)-B0 q ≤ B1 (q+1)-B1 q ∧
    B1 (q+1)-B1 q ≤ B0 (q+1)-B0 q+1

/-- Positive run-start offsets move right by at most the label. -/
theorem positiveOffsets (B0 B1 : Int → Int) (K k : Nat)
    (h0 : B0 0 = 0) (h1 : B1 0 = 0)
    (hex : LocalExpansion B0 B1 K) (hk : k ≤ K) :
    B0 k ≤ B1 k ∧ B1 k ≤ B0 k+k := by
  induction k with
  | zero => simp [h0,h1]
  | succ k ih =>
    have hp := ih (by omega)
    have h := hex k (by omega) (by omega)
    simp only [Int.natCast_succ]
    omega

/-- Negative run-start offsets move left by at most the absolute label. -/
theorem negativeOffsets (B0 B1 : Int → Int) (K k : Nat)
    (h0 : B0 0 = 0) (h1 : B1 0 = 0)
    (hex : LocalExpansion B0 B1 K) (hk : k ≤ K) :
    B1 (-(k : Int)) ≤ B0 (-(k : Int)) ∧
    B0 (-(k : Int)) ≤ B1 (-(k : Int))+k := by
  induction k with
  | zero => simp [h0,h1]
  | succ k ih =>
    have hp := ih (by omega)
    have h := hex (-(k : Int)-1) (by omega) (by omega)
    have hidx : -(k : Int)-1+1 = -(k : Int) := by omega
    rw [hidx] at h
    simp only [Int.natCast_succ]
    have hidx2 : -((k : Int)+1) = -(k : Int)-1 := by omega
    rw [hidx2]
    omega

/-- For either orientation, local corresponding start offsets differ by at most K. -/
theorem boundaryCloseness (B0 B1 : Int → Int) (K : Nat) (q : Int)
    (h0 : B0 0 = 0) (h1 : B1 0 = 0)
    (hex : LocalExpansion B0 B1 K)
    (hq0 : -(K : Int) ≤ q) (hq1 : q ≤ K) :
    B0 q ≤ B1 q+K ∧ B1 q ≤ B0 q+K := by
  by_cases h : 0 ≤ q
  · let k := q.toNat
    have he : (k : Int)=q := by dsimp [k]; omega
    have hk : k ≤ K := by omega
    have hp := positiveOffsets B0 B1 K k h0 h1 hex hk
    rw [he] at hp
    omega
  · let k := (-q).toNat
    have he : -(k : Int)=q := by dsimp [k]; omega
    have hk : k ≤ K := by omega
    have hp := negativeOffsets B0 B1 K k h0 h1 hex hk
    rw [he] at hp
    omega

/-- The actual run-start characterization, in signed coordinates. -/
def InverseStarts (B h : Int → Int) (K : Nat) : Prop :=
  ∀ s q : Int, -(K : Int) ≤ q → q ≤ K → (q ≤ h s ↔ B q ≤ s)

/-- Shift the time coordinate by K to compare inverse run labels. -/
theorem shiftLabels (B0 B1 h0 h1 : Int → Int) (K : Nat) (s : Int)
    (hB0 : B0 0=0) (hB1 : B1 0=0)
    (hex : LocalExpansion B0 B1 K)
    (hinv0 : InverseStarts B0 h0 K) (hinv1 : InverseStarts B1 h1 K)
    (hlabel0 : -(K : Int) ≤ h0 s ∧ h0 s ≤ K)
    (hlabel1 : -(K : Int) ≤ h1 s ∧ h1 s ≤ K) :
    h0 s ≤ h1 (s+K) ∧ h1 s ≤ h0 (s+K) := by
  have hb0 := boundaryCloseness B0 B1 K (h0 s) hB0 hB1 hex hlabel0.1 hlabel0.2
  have hb1 := boundaryCloseness B0 B1 K (h1 s) hB0 hB1 hex hlabel1.1 hlabel1.2
  have hs0 := (hinv0 s (h0 s) hlabel0.1 hlabel0.2).mp (Int.le_refl _)
  have hs1 := (hinv1 s (h1 s) hlabel1.1 hlabel1.2).mp (Int.le_refl _)
  constructor
  · apply (hinv1 (s+K) (h0 s) hlabel0.1 hlabel0.2).mpr
    omega
  · apply (hinv0 (s+K) (h1 s) hlabel1.1 hlabel1.2).mpr
    omega

/-- Sliding window of the signed run labels. -/
def window (h : Int → Int) (r : Nat) (j : Int) : Int :=
  ((List.range r).map (fun (t : Nat) => h (j-(t : Int)))).sum

/-- Pointwise shifted label inequalities sum without any loss. -/
theorem shiftedWindow (h0 h1 : Int → Int) (r : Nat) (j K : Int)
    (hle : ∀ t : Nat, t < r → h0 (j-t) ≤ h1 (j-t+K)) :
    window h0 r j ≤ window h1 r (j+K) := by
  have hs : ∀ l : List Nat, (∀ t ∈ l, t < r) →
      (l.map (fun (t : Nat) => h0 (j-(t : Int)))).sum ≤
      (l.map (fun (t : Nat) => h1 (j+K-(t : Int)))).sum := by
    intro l
    induction l with
    | nil => simp
    | cons t l ih =>
      intro hl
      have ht := hle t (hl t (by simp))
      have hi := ih (fun u hu => hl u (by simp [hu]))
      have he : j-(t : Int)+K=j+K-(t : Int) := by omega
      rw [he] at ht
      simp only [List.map_cons,List.sum_cons]
      omega
  exact hs (List.range r) (by simp)

/-- The additional term at a larger order can be isolated at either end. -/
theorem extraAtLeft (h : Int → Int) (r : Nat) (j : Int) :
    window h (r+1) j = window h r j+h (j-r) := by
  simp [window,List.range_succ]

theorem extraAtRight (h : Int → Int) (r : Nat) (j : Int) :
    window h (r+1) (j+1) = window h r j+h (j+1) := by
  induction r with
  | zero => simp [window]
  | succ r ih =>
    rw [extraAtLeft h (r+1) (j+1), ih, extraAtLeft h r j]
    simp only [Int.natCast_succ]
    have he : j+1-((r : Int)+1)=j-r := by omega
    rw [he]
    omega

/-- Forward comparison: the extra term on the right is nonnegative. -/
theorem forwardWindow (h0 h1 : Int → Int) (r : Nat) (j K : Int)
    (hle : ∀ t : Nat, t < r → h0 (j-t) ≤ h1 (j-t+K))
    (hplus : 0 ≤ h1 (j+K+1)) :
    window h0 r j ≤ window h1 (r+1) (j+K+1) := by
  rw [extraAtRight]
  have h := shiftedWindow h0 h1 r j K hle
  omega

/-- Reverse comparison: omitting one term costs at most K. -/
theorem reverseWindow (h0 h1 : Int → Int) (r : Nat) (j K : Int)
    (hle : ∀ t : Nat, t < r → h1 (j-t) ≤ h0 (j-t+K))
    (hminus : h1 (j-r) ≤ K) :
    window h1 (r+1) j ≤ window h0 r (j+K)+K := by
  rw [extraAtLeft]
  have h := shiftedWindow h1 h0 r j K hle
  omega

/-- Strict integer increase repays the omitted term in at most K steps. -/
theorem strictIterate (W : Int → Int) (j : Int) (K : Nat)
    (hj : 0 ≤ j) (hs : ∀ t : Int, 0 ≤ t → W t+1 ≤ W (t+1)) :
    W j+K ≤ W (j+K) := by
  induction K with
  | zero => simp
  | succ K ih =>
    have h := hs (j+K) (by omega)
    simp only [Int.natCast_succ]
    have he : j+((K : Int)+1)=j+K+1 := by omega
    rw [he]
    omega

/-- A threshold inverse turns a strict comparison into an upper bound. -/
theorem inverseBound (W J : Int → Int) (i j : Int)
    (hi : j ≤ J i ↔ W j ≤ i) (h : i < W j) : J i < j := by
  by_cases hle : j ≤ J i
  · have h' := hi.mp hle
    omega
  · omega

/-- The exact cross-order first-scale comparison, before division. -/
theorem crossDifference (r S old J0 J1 : Int) :
    (r+1)*(S+J0)-r*(S+old+J1) = S-r*old+J0+r*(J0-J1) := by
  simp only [Int.add_mul,Int.mul_add,Int.mul_sub,Int.one_mul]
  omega

#print axioms positiveOffsets
#print axioms negativeOffsets
#print axioms boundaryCloseness
#print axioms shiftLabels
#print axioms shiftedWindow
#print axioms extraAtLeft
#print axioms extraAtRight
#print axioms forwardWindow
#print axioms reverseWindow
#print axioms strictIterate
#print axioms inverseBound
#print axioms crossDifference

end GolombMonotone25
