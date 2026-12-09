import Std

namespace FixedGapBarrier22

def rankMass (xs : List Nat) : Nat := (xs.map (fun x => 2^x)).sum

theorem powMono {a b : Nat} (h : a ≤ b) : 2^a ≤ (2:Nat)^b := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.pow_add]
  have hk : 1 ≤ (2:Nat)^k := Nat.succ_le_of_lt (Nat.pow_pos (by decide))
  simpa using Nat.mul_le_mul_left ((2:Nat)^a) hk

theorem massUpper (xs : List Nat) (T : Nat) (h : ∀ a ∈ xs, a ≤ T) :
    rankMass xs ≤ xs.length * 2^T := by
  induction xs with
  | nil => simp [rankMass]
  | cons a xs ih =>
    have ha := powMono (h a (by simp))
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [rankMass, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem massLower (xs : List Nat) (L : Nat) (h : ∀ a ∈ xs, L ≤ a) :
    xs.length * 2^L ≤ rankMass xs := by
  induction xs with
  | nil => simp [rankMass]
  | cons a xs ih =>
    have ha := powMono (h a (by simp))
    have ht := ih (fun b hb => h b (by simp [hb]))
    simp only [rankMass, List.map_cons, List.sum_cons, List.length_cons] at *
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem splitMass (xs ys : List Nat) : rankMass (xs ++ ys) = rankMass xs + rankMass ys := by
  simp [rankMass, List.sum_append]

-- If the high-rank capacity is too small, a lower-rank mass deficit must
-- be filled by lower-weight leaves.  This holds for arbitrary literal
-- multiplicities, not just for a greedy realization.
theorem forcedLowCount (src low high : List Nat) (L T gap : Nat)
    (hs : ∀ a ∈ src, L ≤ a) (hl : ∀ a ∈ low, a ≤ T)
    (hm : rankMass low + rankMass high = rankMass src)
    (hc : rankMass high + gap ≤ rankMass src) :
    gap * src.length * 2^L ≤ rankMass src * low.length * 2^T := by
  have h1 : gap ≤ rankMass low := by omega
  have h2 := Nat.le_trans h1 (massUpper low T hl)
  have h3 := massLower src L hs
  calc
    gap * src.length * 2^L = gap * (src.length * 2^L) := by ac_rfl
    _ ≤ (low.length * 2^T) * (src.length * 2^L) := Nat.mul_le_mul_right _ h2
    _ ≤ (low.length * 2^T) * rankMass src := Nat.mul_le_mul_left _ h3
    _ = rankMass src * low.length * 2^T := by ac_rfl

-- Scaled ratio in a form that avoids rational division and cancellation.
theorem scaledGap (W ns nl L T gap : Nat)
    (ht : T ≤ L) (hw : ns * 2^L ≤ W) (hg : gap ≤ nl * 2^T) :
    gap * ns * 2^(L-T) ≤ W * nl := by
  have h : gap * (ns * 2^L) ≤ (nl * 2^T) * W := Nat.mul_le_mul hg hw
  have hp : (2:Nat)^L = 2^(L-T) * 2^T := by
    rw [← Nat.pow_add, Nat.sub_add_cancel ht]
  rw [hp] at h
  have he : gap * (ns * (2^(L-T) * 2^T)) = (gap * ns * 2^(L-T)) * 2^T := by ac_rfl
  rw [he] at h
  have he2 : nl * 2^T * W = (W * nl) * 2^T := by ac_rfl
  rw [he2] at h
  exact Nat.le_of_mul_le_mul_right h (Nat.pow_pos (by decide))

-- Exact integer threshold for K=18m^2. The low ranks have count
-- at most 12m^2 + ceil(19m/5)-1, versus source minimum 12m^2+4m.
def lowCut (m : Nat) := 12*m*m + (19*m+4)/5
def srcCut (m : Nat) := 12*m*m+4*m

theorem rankSeparation (m : Nat) :
    srcCut m ≥ lowCut m + m/5 := by
  unfold srcCut lowCut
  omega

-- The two possibilities at depth two: rank-2 leaf alone, or the two
-- rank-1 leaves. At most one rank-zero and at most one rank-two word.
theorem depthTwo (x0 x1 x2 : Nat) (h0 : x0 ≤ 1) (h1 : x1 ≤ 2) (h2 : x2 ≤ 1)
    (hm : x0+2*x1+4*x2=4) :
    (x0=0 ∧ x1=0 ∧ x2=1) ∨ (x0=0 ∧ x1=2 ∧ x2=0) := by omega

-- Exact free mass of either legal short pattern at weight 2.
theorem freeMassTwo (x0 x1 x2 : Nat) (hm : x0+2*x1+4*x2=4) :
    9-(x0+2*x1+4*x2)=5 := by omega

-- A noncommuting two-factor witness of the literal UD failure.
theorem overlapCollision (ab t : List Bool) :
    (ab ++ t) ++ ab = ab ++ (t ++ ab) := by simp [List.append_assoc]

#print axioms powMono
#print axioms massUpper
#print axioms massLower
#print axioms splitMass
#print axioms forcedLowCount
#print axioms scaledGap
#print axioms rankSeparation
#print axioms depthTwo
#print axioms freeMassTwo
#print axioms overlapCollision

end FixedGapBarrier22
