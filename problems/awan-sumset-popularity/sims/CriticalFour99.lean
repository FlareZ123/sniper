import Std

def B (a : Nat) : Nat := (a+1)*(a+2)*(a+3)/6

def catalog : List (Nat × List (Nat × Nat)) := [
 (38769500, [(19,613),(187,607),(347,573)]),
 (168201860, [(55,1001),(287,993),(763,823)]),
 (200262964, [(73,1061),(191,1059),(801,879)]),
 (465780459, [(148,1406),(246,1404),(889,1276)]),
 (4392934350, [(74,2974),(298,2973),(2258,2454)]),
 (4739608160, [(587,3043),(1105,3001),(2277,2549)]),
 (9752292505, [(384,3879),(718,3872),(2438,3528)]),
 (53577080696, [(773,6845),(1165,6837),(4307,6225)]),
 (61303403216, [(2880,7004),(2915,6998),(4308,6600)]),
 (72616477340, [(189,7579),(1273,7567),(3759,7257)]),
 (73494149180, [(429,7609),(1523,7589),(5615,6411)]),
 (116257715431, [(1842,8840),(2010,8832),(3812,8625)]),
 (131057380255, [(238,9228),(1598,9212),(5821,8380)]),
 (134332133320, [(2453,9247),(4009,9049),(7179,7579)])]

/-- The forty-two exact binomial-sum representations used in the certificate. -/
theorem catalog_equalities : catalog.all (fun e => e.2.all (fun ab => B ab.1 + B ab.2 == e.1)) = true := by decide

/-- The final strict comparison after clearing all rational denominators. -/
theorem strict_critical_gap :
  922 * 50248027103860 * 19 * 8 > 9 * 15 * 27081081027000 * 20 * 96 := by decide

/-- Exact elementary geometry: signed cross-product coordinates in four rows. -/
theorem cross_sum_zero (a b c d e f : Int) :
  a * (-d-e-f) - (-a-b-c) * d = (c*d-a*f) - (a*e-b*d) := by
  grind

#print axioms catalog_equalities
#print axioms strict_critical_gap
#print axioms cross_sum_zero
