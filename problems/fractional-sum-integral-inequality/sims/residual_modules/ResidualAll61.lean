import ResidualRowsA61
import ResidualRowsB61
import ResidualRowsC61
import ResidualRowsD61
import ResidualRowsE61
import ResidualRowsF61

namespace ResidualCertificate61

theorem all_rows : rowsCertified separators :=
  And.intro row_2 (And.intro row_3 (And.intro row_4 (And.intro row_5 (And.intro row_6 (And.intro row_7 (And.intro row_8 (And.intro row_9 (And.intro row_10 (And.intro row_11 (And.intro row_12 (And.intro row_13 (And.intro row_14 (And.intro row_15 (And.intro row_16 (And.intro row_17 (And.intro row_18 (And.intro row_19 (And.intro row_20 (And.intro row_21 (And.intro row_22 (And.intro row_23 (And.intro row_24 (And.intro row_25 (And.intro row_26 (And.intro row_27 (And.intro row_28 (And.intro row_29 (And.intro row_30 (And.intro row_31 (And.intro row_32 (And.intro row_33 (And.intro row_34 (And.intro row_35 (And.intro row_36 (And.intro row_37 (And.intro row_38 (And.intro row_39 (And.intro row_40 (And.intro row_41 (And.intro row_42 (And.intro row_43 (And.intro row_44 (And.intro row_45 (And.intro row_46 (And.intro row_47 (And.intro row_48 (And.intro row_49 (And.intro row_50 (And.intro row_51 (And.intro row_52 (And.intro row_53 (And.intro row_54 (And.intro row_55 (And.intro row_56 (And.intro row_57 (And.intro row_58 (And.intro row_59 (True.intro))))))))))))))))))))))))))))))))))))))))))))))))))))))))))

theorem residual_indices : separators.map Row.n = (List.range 58).map (fun n => n + 2) := by decide

theorem parameters : scale = 2^64 ∧ powerTerms = 48 ∧ integralTerms = 48 ∧ binomialTail = (2^64 : Int) / 2^49 := by decide

end ResidualCertificate61
