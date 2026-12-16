import Std

/-! Arbitrary-size algebraic kernel of the first-defect lower construction.
The counting and typical-array lemmas are external mathematics. No finite
size assumption is used in this file. The operation is on natural ranks
0,...,g+p+2, with a square of low-low cells mapped to the first high rank. -/
namespace FirstDefectAgent22

structure Params where
  g : Nat
  a : Nat
  p : Nat
  c : Nat
  W : Nat → Nat → Nat
  a_pos : 0 < a
  a_le_g : a ≤ g
  c_lo : g + 2 ≤ c
  c_hi : c < g + p + 2
  W_sym : ∀ x y, W x y = W y x
  W_mono : ∀ x x' y y', x ≤ x' → y ≤ y' → W x y ≤ W x' y'
  W_bound : ∀ x y, 0 < x → 0 < y → x ≤ g → y ≤ g → W x y ≤ p
  W_c : g + 2 + W a g ≤ c

variable (P : Params)
def top : Nat := P.g + P.p + 2
def r : Nat := P.g + 1

def op (x y : Nat) : Nat :=
  if x = 0 then y else if y = 0 then x else
  if x ≤ P.g ∧ y ≤ P.g then
    if x ≤ P.a ∧ y ≤ P.a then r P else P.g + 2 + P.W x y
  else if (x = r P ∧ y ≤ P.a) ∨ (y = r P ∧ x ≤ P.a) then P.c else top P

@[simp] theorem op_zero_left (x : Nat) : op P 0 x = x := by simp [op]
@[simp] theorem op_zero_right (x : Nat) : op P x 0 = x := by
  by_cases hx : x = 0 <;> simp [op, hx]

theorem comm (x y : Nat) : op P x y = op P y x := by
  by_cases hx : x = 0
  · subst x; simp
  by_cases hy : y = 0
  · subst y; simp
  simp only [op, hx, hy, ite_false]
  rw [P.W_sym x y]
  by_cases hg : x ≤ P.g ∧ y ≤ P.g
  · have hg' : y ≤ P.g ∧ x ≤ P.g := ⟨hg.2,hg.1⟩
    by_cases ha : x ≤ P.a ∧ y ≤ P.a
    · have ha' : y ≤ P.a ∧ x ≤ P.a := ⟨ha.2,ha.1⟩
      simp [hg,hg',ha,ha']
    · have ha' : ¬ (y ≤ P.a ∧ x ≤ P.a) := fun h => ha ⟨h.2,h.1⟩
      simp [hg,hg',ha,ha']
  · have hg' : ¬ (y ≤ P.g ∧ x ≤ P.g) := fun h => hg ⟨h.2,h.1⟩
    by_cases hs : (x = r P ∧ y ≤ P.a) ∨ (y = r P ∧ x ≤ P.a)
    · have hs' : (y = r P ∧ x ≤ P.a) ∨ (x = r P ∧ y ≤ P.a) := hs.elim Or.inr Or.inl
      simp [hg,hg',hs,hs']
    · have hs' : ¬ ((y = r P ∧ x ≤ P.a) ∨ (x = r P ∧ y ≤ P.a)) := fun h => hs (h.elim Or.inr Or.inl)
      simp [hg,hg',hs,hs']

theorem bounded (x y : Nat) (hx : x ≤ top P) (hy : y ≤ top P) :
    op P x y ≤ top P := by
  unfold op
  split
  · exact hy
  split
  · exact hx
  split
  next h =>
    split
    · unfold r top; omega
    · have hW := P.W_bound x y (by omega) (by omega) h.1 h.2
      unfold top; omega
  split
  · exact Nat.le_of_lt P.c_hi
  · exact Nat.le_refl _

theorem inflation_right (x y : Nat) (hx : x ≤ top P) (hy : y ≤ top P) :
    y ≤ op P x y := by
  unfold op
  split
  · exact Nat.le_refl _
  split
  · omega
  split
  next h =>
    split
    · unfold r; omega
    · omega
  split
  next h =>
    have ha := P.a_le_g
    have hc := P.c_lo
    rcases h with h | h <;> rcases h with ⟨h1,h2⟩ <;> unfold r at * <;> omega
  · exact hy

theorem pair_high (x y : Nat) (hx : 0 < x) (hy : 0 < y) :
    r P ≤ op P x y := by
  have hc := P.c_lo
  simp only [op, Nat.ne_of_gt hx, Nat.ne_of_gt hy, ite_false]
  split
  · split <;> unfold r <;> omega
  · split <;> simp only [r,top] <;> omega

theorem pair_eq_r (x y : Nat) (hx : 0 < x) (hy : 0 < y) :
    op P x y = r P ↔ x ≤ P.a ∧ y ≤ P.a := by
  have ha := P.a_le_g
  have hc := P.c_lo
  simp only [op, Nat.ne_of_gt hx, Nat.ne_of_gt hy, ite_false]
  split
  · split
    · simp_all
    · unfold r; omega
  · split
    · unfold r; omega
    · unfold top r; omega

theorem high_left (u z : Nat) (hu : r P ≤ u) (hz : 0 < z) :
    op P u z = if u = r P ∧ z ≤ P.a then P.c else top P := by
  have ha := P.a_le_g
  have hr : r P = P.g + 1 := rfl
  have hu0 : u ≠ 0 := by omega
  have hug : ¬ u ≤ P.g := by omega
  have hua : ¬ u ≤ P.a := by omega
  simp [op, hu0, Nat.ne_of_gt hz, hug, hua]

theorem triple (x y z : Nat) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) :
    op P (op P x y) z =
      if x ≤ P.a ∧ y ≤ P.a ∧ z ≤ P.a then P.c else top P := by
  rw [high_left P _ _ (pair_high P x y hx hy) hz]
  simp only [pair_eq_r P x y hx hy, and_assoc]

theorem assoc (x y z : Nat) : op P (op P x y) z = op P x (op P y z) := by
  by_cases hx : x = 0
  · subst x; simp
  by_cases hy : y = 0
  · subst y; simp
  by_cases hz : z = 0
  · subst z; simp
  rw [triple P x y z (by omega) (by omega) (by omega), comm P x (op P y z),
    triple P y z x (by omega) (by omega) (by omega)]
  congr 1
  exact propext (by constructor <;> intro h <;> omega)

-- Monotonicity is checked by the four possible fixed-row types.
theorem row_active (x y : Nat) (hx : 0 < x) (hy : 0 < y) (hya : y ≤ P.a) :
    op P x y = if x ≤ P.a then r P else if x ≤ P.g then P.g + 2 + P.W x y
      else if x = r P then P.c else top P := by
  have hyg : y ≤ P.g := Nat.le_trans hya P.a_le_g
  have hyr : y ≠ r P := by unfold r; have := P.a_le_g; omega
  have ha := P.a_le_g
  simp only [op, Nat.ne_of_gt hx, Nat.ne_of_gt hy, ite_false, hyg, hya, and_true,
    hyr, false_and, or_false]
  by_cases hxa : x ≤ P.a
  · have hxg : x ≤ P.g := Nat.le_trans hxa ha
    simp [hxa, hxg]
  · simp [hxa]

theorem row_inactive_low (x y : Nat) (hx : 0 < x) (hy : P.a < y) (hyg : y ≤ P.g) :
    op P x y = if x ≤ P.g then P.g + 2 + P.W x y else top P := by
  have hy0 : y ≠ 0 := by omega
  have hyr : y ≠ r P := by unfold r; omega
  simp [op, Nat.ne_of_gt hx, hy0, hyg, Nat.not_le_of_lt hy, hyr]

theorem row_r (x : Nat) (hx : 0 < x) :
    op P x (r P) = if x ≤ P.a then P.c else top P := by
  rw [comm P x (r P), high_left P _ _ (Nat.le_refl _) hx]
  simp

theorem row_above (x y : Nat) (hx : 0 < x) (hy : r P < y) :
    op P x y = top P := by
  rw [comm P x y, high_left P y x (Nat.le_of_lt hy) hx]
  simp [Nat.ne_of_gt hy]

theorem monotone_left (x x' y : Nat) (hxx : x ≤ x') (hx' : x' ≤ top P) (hy : y ≤ top P) :
    op P x y ≤ op P x' y := by
  by_cases hx0 : x = 0
  · subst x; simp only [op_zero_left]; exact inflation_right P x' y hx' hy
  by_cases hy0 : y = 0
  · subst y; simpa using hxx
  have hxpos : 0 < x := by omega
  have hx'pos : 0 < x' := by omega
  have hypos : 0 < y := by omega
  have ha := P.a_le_g
  have hc := P.c_lo
  have hct := P.c_hi
  have hr : r P = P.g + 1 := rfl
  have ht : top P = P.g + P.p + 2 := rfl
  by_cases hya : y ≤ P.a
  · rw [row_active P x y hxpos hypos hya, row_active P x' y hx'pos hypos hya]
    have hW := P.W_mono x x' y y hxx (Nat.le_refl _)
    have hWc : ∀ u, u ≤ P.g → P.g+2+P.W u y ≤ P.c := by
      intro u hug
      have hm := P.W_mono u P.g y P.a hug hya
      rw [P.W_sym P.g P.a] at hm
      have h := P.W_c
      omega
    by_cases hxa : x ≤ P.a
    · by_cases hx'a : x' ≤ P.a
      · simp [hxa,hx'a]
      · by_cases hx'g : x' ≤ P.g
        · rw [if_pos hxa, if_neg hx'a, if_pos hx'g]; omega
        · by_cases hx'r : x' = r P
          · rw [if_pos hxa, if_neg hx'a, if_neg hx'g, if_pos hx'r]; omega
          · rw [if_pos hxa, if_neg hx'a, if_neg hx'g, if_neg hx'r]; omega
    · have hx'a : ¬ x' ≤ P.a := by omega
      by_cases hxg : x ≤ P.g
      · by_cases hx'g : x' ≤ P.g
        · simp [hxa,hx'a,hxg,hx'g]; omega
        · have hb := hWc x hxg
          by_cases hx'r : x' = r P
          · rw [if_neg hxa, if_pos hxg, if_neg hx'a, if_neg hx'g, if_pos hx'r]; omega
          · rw [if_neg hxa, if_pos hxg, if_neg hx'a, if_neg hx'g, if_neg hx'r]; omega
      · have hx'g : ¬ x' ≤ P.g := by omega
        by_cases hxr : x = r P
        · by_cases hx'r : x' = r P
          · rw [if_neg hxa, if_neg hxg, if_pos hxr, if_neg hx'a, if_neg hx'g, if_pos hx'r]; omega
          · rw [if_neg hxa, if_neg hxg, if_pos hxr, if_neg hx'a, if_neg hx'g, if_neg hx'r]; omega
        · have hx'r : x' ≠ r P := by omega
          rw [if_neg hxa, if_neg hxg, if_neg hxr, if_neg hx'a, if_neg hx'g, if_neg hx'r]; omega
  · by_cases hyg : y ≤ P.g
    · rw [row_inactive_low P x y hxpos (by omega) hyg, row_inactive_low P x' y hx'pos (by omega) hyg]
      have hW := P.W_mono x x' y y hxx (Nat.le_refl _)
      split <;> split <;> try omega
      have h := P.W_bound x y hxpos hypos (by omega) hyg
      omega
    · by_cases hyr : y = r P
      · subst y; rw [row_r P x hxpos, row_r P x' hx'pos]
        split <;> split <;> omega
      · have hya' : r P < y := by omega
        simp only [row_above P x y hxpos hya', row_above P x' y hx'pos hya', Nat.le_refl]

theorem monotone (x x' y y' : Nat) (hxx : x ≤ x') (hyy : y ≤ y')
    (hx' : x' ≤ top P) (hy' : y' ≤ top P) : op P x y ≤ op P x' y' := by
  calc
    op P x y ≤ op P x' y := monotone_left P x x' y hxx hx' (Nat.le_trans hyy hy')
    _ = op P y x' := comm P x' y
    _ ≤ op P y' x' := monotone_left P y y' x' hyy hy' hx'
    _ = op P x' y' := comm P y' x'

-- All positive quadruples saturate; the triple of ones is strictly below top.
theorem quadruple (x y z w : Nat) (hx : 0 < x) (hy : 0 < y) (hz : 0 < z) (hw : 0 < w) :
    op P (op P (op P x y) z) w = top P := by
  rw [triple P x y z hx hy hz]
  have hc : r P < P.c := by unfold r; have := P.c_lo; omega
  have ht : r P < top P := by unfold r top; omega
  split
  · rw [high_left P _ _ (Nat.le_of_lt hc) hw]; simp [Nat.ne_of_gt hc]
  · rw [high_left P _ _ (Nat.le_of_lt ht) hw]; simp [Nat.ne_of_gt ht]

theorem triple_one_nontrivial : op P (op P 1 1) 1 < top P := by
  rw [triple P 1 1 1 (by decide) (by decide) (by decide)]
  have ha : 1 ≤ P.a := P.a_pos
  simpa [ha,top] using P.c_hi

#print axioms comm
#print axioms assoc
#print axioms monotone
#print axioms bounded
#print axioms quadruple
#print axioms triple_one_nontrivial

end FirstDefectAgent22
