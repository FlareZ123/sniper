import Lean

namespace PeakDiameter135

theorem positive_final_margin : 658523 > 0 := by decide

theorem final_margin_exact :
    98 * 144000 - 791381 * 17 = 658523 := by decide

theorem g_at_five_halves_bound :
    1000 * 400 < 961 * 441 := by decide

theorem g_at_four_bound :
    16 * 200 * 20 < 31 * 15 * 183 := by decide

theorem tangent_denominator_bound :
    31 * 49 > 3 * 20 * 25 := by decide

theorem small_x_bound :
    17 * 45 < 4 * 200 := by decide

theorem cosine_pi_twelve_radical_bound :
    3 * 625 * 625 > 1054 * 1054 := by decide

theorem cosine_pi_thirty_six_bound :
    100 * (2 * 126 * 126 - 11 * 11) >
      198 * 126 * 126 := by decide

theorem positive_chord_lower_bound_factor :
    400 - 7 * 17 * 2 > 0 := by decide

end PeakDiameter135
