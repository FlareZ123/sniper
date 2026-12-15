import Std
namespace WeightedRankOnly51

def bit (p : Prop) [Decidable p] : Int := if p then 1 else 0

def interval (a b c u v x : Int) : Int :=
  if x < v then a else if x < u then b else c

def edge (a b c u v x : Int) : Int := if v < u then interval a b c u v x else 0

def pot (a b s u x : Int) : Int :=
  if x < s then (if u < x then b else if x < u ∧ u < s then min a b else 0) else 0

theorem root_nonnegative (a b c s u v x : Int) (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (_hux : u ≠ x) (_hvx : v ≠ x) :
    0 ≤ edge a b c u v x + pot a b s u x - pot a b s v x := by
  unfold edge interval pot
  by_cases hab : a ≤ b
  · simp only [Int.min_eq_left hab]
    repeat' first | split | omega
  · have hba : b ≤ a := by omega
    simp only [Int.min_eq_right hba]
    repeat' first | split | omega

theorem low_partition (s u v : Int) (_huv : u ≠ v) :
    bit (v < s) = bit (u < v ∧ v < s) + bit (v < u ∧ u < s) + bit (v < s ∧ s ≤ u) := by
  unfold bit
  repeat' first | split | omega

theorem high_partition (t u v : Int) (_huv : u ≠ v) :
    bit (t < u) = bit (t < u ∧ u < v) + bit (t < v ∧ v < u) + bit (v ≤ t ∧ t < u) := by
  unfold bit
  repeat' first | split | omega

def locCost (a b e f d s t u v : Int) : Int :=
  d * bit (v < u) + (min a b - b) * bit (v < u ∧ u < s) - b * bit (v < s ∧ s ≤ u)
  + (min e f - f) * bit (t < v ∧ v < u) - f * bit (v ≤ t ∧ t < u)

theorem local_lower (a b e f d s t u v : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (he : 0 ≤ e) (hf : 0 ≤ f) :
    (d-b-f)*bit (v < u) ≤ locCost a b e f d s t u v := by
  unfold locCost bit
  have hmin1 : 0 ≤ min a b := Int.le_min.mpr (And.intro ha hb)
  have hmin2 : 0 ≤ min e f := Int.le_min.mpr (And.intro he hf)
  split <;> split <;> split <;> split <;> split <;> simp_all <;> omega

theorem local_cross (a b e f d s t u v : Int) (hs : s ≤ u) (hst : t < s) (hv : v ≤ t) :
    locCost a b e f d s t u v = d-b-f := by
  unfold locCost bit
  split <;> split <;> split <;> split <;> split <;> simp_all <;> omega

theorem interval_merge (a b c u v y z x : Int)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (_h1 : v < u) (_h2 : z < y) (_h3 : v ≤ y) (_h4 : z ≤ u)
    (_hx1 : x ≠ u) (_hx2 : x ≠ v) (_hx3 : x ≠ y) (_hx4 : x ≠ z) :
    interval a b c (max u y) (min v z) x ≤ interval a b c u v x + interval a b c y z x := by
  unfold interval
  by_cases h : u ≤ y
  · rw [Int.max_eq_right h]
    by_cases hz : v ≤ z
    · rw [Int.min_eq_left hz]
      repeat' first | split | omega
    · rw [Int.min_eq_right (by omega : z ≤ v)]
      repeat' first | split | omega
  · rw [Int.max_eq_left (by omega : y ≤ u)]
    by_cases hz : v ≤ z
    · rw [Int.min_eq_left hz]
      repeat' first | split | omega
    · rw [Int.min_eq_right (by omega : z ≤ v)]
      repeat' first | split | omega

#print axioms root_nonnegative
#print axioms low_partition
#print axioms high_partition
#print axioms local_lower
#print axioms local_cross
#print axioms interval_merge
end WeightedRankOnly51
