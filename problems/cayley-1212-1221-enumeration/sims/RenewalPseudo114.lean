import Std

namespace RenewalPseudo114

-- Only the integer scalar margins; not an end-to-end formalization.
theorem reserve : (200 : Nat) - 33*6 = 2 := by decide
-- 27/16 * (1/20000 + 1/10000) < 1/600.
theorem characteristic_loss : (27 : Nat)*3*600 < 16*20000 := by decide
-- 10000*100*3*(33/100)^2 < 400000.
theorem series_bound : (10000 : Nat)*100*3*33^2 < 400000*100^2 := by decide
-- Bernstein upper sum plus allowance 1/100 is negative.
theorem bernstein_margin : (100640306700221 : Nat)+10000000000000 < 136851671006944 := by decide
set_option maxRecDepth 10000 in
set_option maxHeartbeats 0 in
set_option exponentiation.threshold 1000 in
theorem curvature_tail : (45 : Nat)*400000*351^2*100*10^351 < 2*11^351 := by decide

#print axioms reserve
#print axioms characteristic_loss
#print axioms series_bound
#print axioms bernstein_margin
#print axioms curvature_tail

end RenewalPseudo114
