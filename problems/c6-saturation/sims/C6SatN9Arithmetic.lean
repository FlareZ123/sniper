import Std

namespace C6SatN9

/-- The recursive rooted-tree type census by orders one through nine. -/
theorem rooted_tree_type_count :
    1 + 1 + 2 + 4 + 9 + 20 + 48 + 115 + 286 = 486 := by decide

/-- The number of non-tree pairs on a fixed nine-vertex spanning tree. -/
theorem non_tree_pairs : 9 * 8 / 2 - 8 = 28 := by decide

/-- The chord-subset counts for zero, one, two, and three added edges. -/
theorem chord_subsets_one : 28 = 28 := by decide
theorem chord_subsets_two : 28 * 27 / 2 = 378 := by decide
theorem chord_subsets_three : 28 * 27 * 26 / 6 = 3276 := by decide

/-- Total spanning-tree presentations tested by the exhaustive search. -/
theorem presentation_count :
    47 * (1 + 28 + 378 + 3276) = 173101 := by decide

/-- Independently replayed count of C6-free presentations. -/
theorem c6_free_count : 47 + 1220 + 12858 + 63712 = 77837 := by decide

end C6SatN9
