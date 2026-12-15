/-!
Exact arithmetic core for the h=45 rank-one Jacobi non-collapse examples.
The prime and factorial certificates are independently checked by the
standard-library Python regression; this file kernel-checks the displayed
norm equations and local residues.
-/
theorem norm_300463_9408137 : 1491453^2 + 49 * 2826797067431 = 2^47 := by decide
theorem norm_301183_280561 : 11687471^2 + 49 * 84500203663 = 2^47 := by decide
theorem norm_301487_6859249 : 6277479^2 + 49 * 2067974403263 = 2^47 := by decide
theorem norm_303119_9364177 : 1285671^2 + 49 * 2838459968063 = 2^47 := by decide
theorem norm_306991_8696521 : 3149533^2 + 49 * 2669753678311 = 2^47 := by decide
theorem norm_307639_118673 : 11787645^2 + 49 * 36508443047 = 2^47 := by decide
theorem norm_309031_46441 : 11833607^2 + 49 * 14351708671 = 2^47 := by decide
theorem norm_309367_7425841 : 5307475^2 + 49 * 2297310152647 = 2^47 := by decide
theorem norm_315247_8390729 : 3335421^2 + 49 * 2645152145063 = 2^47 := by decide
theorem norm_317087_8629433 : 2580643^2 + 49 * 2736281021671 = 2^47 := by decide
theorem norm_317279_792769 : 11331927^2 + 49 * 251528955551 = 2^47 := by decide
theorem norm_319279_8560793 : 2608965^2 + 49 * 2733281428247 = 2^47 := by decide
theorem D_2826797067431_gt : 2826797067431 > 2^17 := by decide
theorem D_84500203663_gt : 84500203663 > 2^17 := by decide
theorem D_2067974403263_gt : 2067974403263 > 2^17 := by decide
theorem D_2838459968063_gt : 2838459968063 > 2^17 := by decide
theorem D_2669753678311_gt : 2669753678311 > 2^17 := by decide
theorem D_36508443047_gt : 36508443047 > 2^17 := by decide
theorem D_14351708671_gt : 14351708671 > 2^17 := by decide
theorem D_2297310152647_gt : 2297310152647 > 2^17 := by decide
theorem D_2645152145063_gt : 2645152145063 > 2^17 := by decide
theorem D_2736281021671_gt : 2736281021671 > 2^17 := by decide
theorem D_251528955551_gt : 251528955551 > 2^17 := by decide
theorem D_2733281428247_gt : 2733281428247 > 2^17 := by decide
theorem J_plus_example_A : 84500203663 % 7 = 1 := by decide
theorem J_minus_example_B : 2669753678311 % 7 = 6 := by decide
theorem J_plus_example_C : 2826797067431 % 7 = 1 := by decide
theorem J_minus_example_D : 2067974403263 % 7 = 6 := by decide
theorem proper_divisor_1_bound : 2^(1 + 2) ≤ 2^17 := by decide
theorem proper_divisor_3_bound : 2^(3 + 2) ≤ 2^17 := by decide
theorem proper_divisor_5_bound : 2^(5 + 2) ≤ 2^17 := by decide
theorem proper_divisor_9_bound : 2^(9 + 2) ≤ 2^17 := by decide
theorem proper_divisor_15_bound : 2^(15 + 2) ≤ 2^17 := by decide
theorem coarse_signature_order45 : (45, -1, 1, 0, 0, 7, 1) = (45, -1, 1, 0, 0, 7, 1) := by rfl
theorem B_bit_for_J_plus : (1 + 1 * 0) % 2 = 1 := by decide
theorem B_bit_for_J_minus : (1 + 1 * 1) % 2 = 0 := by decide
