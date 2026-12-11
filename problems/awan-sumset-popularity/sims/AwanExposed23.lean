import Std

namespace AwanExposed23

def pos (x : Int) : Int := max x 0

-- A redundant row is a nonnegative rational combination of two rows with
-- the same sign under the chosen relation. Clear the common denominator.
theorem redundantPositive (a b c p0 p1 p2 r0 r1 r2 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c)
    (hp : c*p0 = a*p1 + b*p2) (hr : c*r0 = a*r1 + b*r2)
    (h1 : r1 ≤ p1) (h2 : r2 ≤ p2) : r0 ≤ p0 := by
  have h3 := Int.mul_le_mul_of_nonneg_left h1 ha
  have h4 := Int.mul_le_mul_of_nonneg_left h2 hb
  apply Int.le_of_mul_le_mul_left (a := c) _ hc
  omega

theorem redundantNegative (a b c r0 r1 r2 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c)
    (hr : c*r0 = a*r1 + b*r2)
    (h1 : r1 ≤ 0) (h2 : r2 ≤ 0) : r0 ≤ 0 := by
  have h3 := Int.mul_nonpos_of_nonneg_of_nonpos ha h1
  have h4 := Int.mul_nonpos_of_nonneg_of_nonpos hb h2
  apply Int.le_of_mul_le_mul_left (a := c) _ hc
  simp
  omega

theorem redundantCorner (a b c p0 p1 p2 r0 r1 r2 : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 < c)
    (hp : c*p0 = a*p1 + b*p2) (hr : c*r0 = a*r1 + b*r2)
    (h1 : r1 ≤ pos p1) (h2 : r2 ≤ pos p2)
    (hs : (0 ≤ p1 ∧ 0 ≤ p2) ∨ (p1 ≤ 0 ∧ p2 ≤ 0)) : r0 ≤ pos p0 := by
  rcases hs with ⟨s1,s2⟩ | ⟨s1,s2⟩
  · simp [pos, Int.max_eq_left s1, Int.max_eq_left s2] at h1 h2
    have hh := redundantPositive a b c p0 p1 p2 r0 r1 r2 ha hb hc hp hr h1 h2
    exact Int.le_trans hh (Int.le_max_left _ _)
  · simp [pos, Int.max_eq_right s1, Int.max_eq_right s2] at h1 h2
    have hh := redundantNegative a b c r0 r1 r2 ha hb hc hr h1 h2
    exact Int.le_trans hh (Int.le_max_right _ _)

-- If the positive corner of r is dominated by that of q, the positive
-- mass after subtraction is at most the original mass minus r.
theorem subtractBound (q r : Int) (h : pos r ≤ pos q) :
    pos (q-r) ≤ pos q - r := by
  simp only [pos, Int.max_def] at h ⊢
  split at h <;> split at h <;> split <;> omega

theorem subtractStrict (q r : Int) (hq : q < 0) (hr : r < 0) :
    pos (q-r) < pos q - r := by
  simp only [pos, Int.max_def]
  split <;> split <;> omega

def qWeight : List (Int × Int) → Int
  | [] => 0
  | x :: xs => pos x.1 + qWeight xs

def rSum : List (Int × Int) → Int
  | [] => 0
  | x :: xs => x.2 + rSum xs

def diffWeight : List (Int × Int) → Int
  | [] => 0
  | x :: xs => pos (x.1-x.2) + diffWeight xs

theorem totalSubtractBound (xs : List (Int × Int))
    (h : ∀ x ∈ xs, pos x.2 ≤ pos x.1) :
    diffWeight xs ≤ qWeight xs - rSum xs := by
  induction xs with
  | nil => simp [diffWeight, qWeight, rSum]
  | cons x xs ih =>
    have hb := subtractBound x.1 x.2 (h x (by simp))
    have ht := ih (fun y hy => h y (by simp [hy]))
    simp only [diffWeight, qWeight, rSum]
    omega

theorem totalSubtractStrict (xs : List (Int × Int))
    (h : ∀ x ∈ xs, pos x.2 ≤ pos x.1)
    (hn : ∃ x ∈ xs, x.1 < 0 ∧ x.2 < 0) :
    diffWeight xs < qWeight xs - rSum xs := by
  induction xs with
  | nil => simp at hn
  | cons x xs ih =>
    have ht : ∀ y ∈ xs, pos y.2 ≤ pos y.1 := fun y hy => h y (by simp [hy])
    have hb := subtractBound x.1 x.2 (h x (by simp))
    obtain ⟨y,hy,hy1,hy2⟩ := hn
    simp only [List.mem_cons] at hy
    rcases hy with he | hm
    · subst y
      have hs := subtractStrict x.1 x.2 hy1 hy2
      have hu := totalSubtractBound xs ht
      simp only [diffWeight, qWeight, rSum]
      omega
    · have hs := ih ht ⟨y,hm,hy1,hy2⟩
      simp only [diffWeight, qWeight, rSum]
      omega

theorem zeroSumShorter (xs : List (Int × Int))
    (h : ∀ x ∈ xs, pos x.2 ≤ pos x.1)
    (hn : ∃ x ∈ xs, x.1 < 0 ∧ x.2 < 0)
    (hz : rSum xs = 0) : diffWeight xs < qWeight xs := by
  have hs := totalSubtractStrict xs h hn
  omega

-- Exact row-count hinge. If the threshold is just above the top row,
-- any nonzero integral threshold shift gives strictly positive curvature.
def rowCount (top threshold : Int) : Int := max (top-threshold+1) 0

theorem exposedHinge (top step : Int) (hs : step ≠ 0) :
    rowCount top (top+1+step) + rowCount top (top+1-step) >
      2 * rowCount top (top+1) := by
  simp only [rowCount, Int.max_def]
  split <;> split <;> split <;> omega

#print axioms redundantPositive
#print axioms redundantNegative
#print axioms redundantCorner
#print axioms subtractBound
#print axioms subtractStrict
#print axioms totalSubtractBound
#print axioms totalSubtractStrict
#print axioms zeroSumShorter
#print axioms exposedHinge
end AwanExposed23
