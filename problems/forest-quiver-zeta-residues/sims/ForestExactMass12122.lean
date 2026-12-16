import Std

/-! Scalar arithmetic kernels for the exact minimal suffix mass 121 exclusion.
    The graph-to-interval and fine-face hypotheses are proved in the manuscript. -/
namespace ForestExactMass12122

/-- A source block confined to the terminal arm cannot have stripped capacity 121
    when the full internal suffix mass is 121. `p` is its source-prefix mass. -/
theorem no_small_confined_source
    (p w : Int) (included : Bool)
    (hp : 0 < p) (hpa : p <= 121) (hw : 0 < w) (hwa : w <= 121)
    (hcap : p + (if included && w != 121 then w else 0) = 121)
    (hgood : ((p + (if included then w else 0)) +
      1089 * (1 - ((if p < 121 then 1 else 0) + (if included then 0 else 1)))) % 242 = 0) : False := by
  cases included <;> by_cases he : w = 121 <;> by_cases hlt : p < 121 <;>
    simp [he, hlt] at hcap hgood <;> omega

/-- The block cannot reach the attachment either: it would contain at least 122 units. -/
theorem no_small_attached_source (p extra : Int) (hp : p >= 121) (hx : extra > 0)
    (hcap : p + extra <= 121) : False := by omega

/-- A doubled source block cannot be confined to a suffix of mass 121,
    even including its light leaf (maximum leaves are stripped). -/
theorem doubled_reaches_attachment (p w : Int) (hp : p <= 121) (hw : w <= 119)
    (hcap : p + w = 242) : False := by omega

/-- In a fine face with I0=B, an entirely-zero light suffix of mass 121 is impossible. -/
theorem no_light_zero_equal_budget (I B w : Int) (hw : w > 0)
    (hI : I = B) (hB : B + w <= 121) (hz : I >= 121) : False := by omega

/-- In the all-121 five-block case, two zero light suffixes are impossible. -/
theorem no_two_light_zero_extra_budget (I B w1 w2 : Int) (hw1 : w1 > 0) (hw2 : w2 > 0)
    (hI : I = B + 121) (hB : B + w1 + w2 <= 121) (hz : I >= 242) : False := by omega

/-- A unique doubled block cannot contain both full suffixes and an attachment. -/
theorem no_double_source_pair (a b extra : Int) (ha : a >= 121) (hb : b >= 121)
    (hx : extra > 0) (hcap : a + b + extra <= 242) : False := by omega

/-- The only possible zero component in the P=6 maximum-suffix equality case is bad. -/
theorem zero_max_component_bad : (121 + 121 + 1089 : Int) % 242 = 121 := by decide

/-- Total original exponent is divisible by 242, so one bad zero component is impossible. -/
theorem no_one_bad_zero (sumGood z : Int) (hgood : sumGood % 242 = 0)
    (htotal : sumGood + z = 2 * 1089) (hbad : z % 242 ≠ 0) : False := by omega

#print axioms no_small_confined_source
#print axioms no_small_attached_source
#print axioms doubled_reaches_attachment
#print axioms no_light_zero_equal_budget
#print axioms no_two_light_zero_extra_budget
#print axioms no_double_source_pair
#print axioms zero_max_component_bad
#print axioms no_one_bad_zero
end ForestExactMass12122
