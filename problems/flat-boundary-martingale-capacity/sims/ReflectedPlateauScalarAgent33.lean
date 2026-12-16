import Std

-- Exact scalar clearing identities, not the analytic marginal proof.
theorem plateau_cubic_clearing (r h : Int) :
  2*r^3 + 12*r^2 + 3*r*(2*h-1) - 12*r*(2*r-1+h) - 1 + 3*h =
  2*r^3 - 12*r^2 + (9-6*h)*r + 3*h - 1 := by grind

theorem plateau_gap_expansion (r : Int) :
  4*(64*r^5-420*r^4+416*r^3-116*r^2-1) =
  8*(2*r-11)^5+335*(2*r-11)^4+5268*(2*r-11)^3+
  36998*(2*r-11)^2+99572*(2*r-11)+13911 := by grind

theorem plateau_r6 :
  ((6*6-3)*53 : Int) = 33*(2*6^3-12*6^2+9*6-1) ∧
  2*6*33-33+53=416 ∧
  3241*4*6*33=(2*6^2*33+4*6*33+2*53-33)*792 ∧
  3241*33*9984=3241*792*416 ∧
  449*9984=10776*416 ∧
  2*9984-3241=16727 ∧ 4*9984=39936 := by decide

theorem plateau_r25 :
  ((6*25-3*4)*4^2*2393 : Int) =
    1104*(2*25^3-12*25^2*4+9*25*4^2-4^3) ∧
  25*2*276-1104+2393=15089 ∧
  29383*8*27600=(33*27600+8*3682)*6900 ∧
  29383*1104*377225=117532*6900*15089 ∧
  16193*377225=404825*15089 ∧
  2*377225-117532=636918 ∧ 636918*754450=318459*4*377225 := by decide

#print axioms plateau_cubic_clearing
#print axioms plateau_gap_expansion
#print axioms plateau_r6
#print axioms plateau_r25
