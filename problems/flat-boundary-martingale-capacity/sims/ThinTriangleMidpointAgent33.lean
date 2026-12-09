import Std

namespace ThinTriangleMidpointAgent33

-- Exact identity behind the explicit column profile.
theorem column_identity (d t u P K : Rat)
    (hP : 2*P = t + (1-d)*(1-d) - u)
    (hK : 2*K = 1-t-u) :
    d*d/2-P+K = d-t := by grind

-- Mass balance for the proportional-width low-low / high-low construction.
theorem central_row (d q b : Rat)
    (h : q*(1+2*d)-80*q*q=d*d)
    (hb : b=d*d/2-2*q*(d-20*q)) :
    2*b=q*(1-2*d) := by grind

-- Cut lower bound with the capacity correction.
theorem quadratic_cut (d q mass extra : Rat)
    (h1 : d*d/2 <= mass+extra)
    (h2 : mass <= q/2)
    (h3 : extra <= d*q-q*q/2) :
    d*d <= q*(1+2*d)-q*q := by grind

-- Exact polynomial remainder, not the analytic O(e^4) proof.
theorem inverse_series (e : Rat) :
    let d := 4*e-40*e*e+976*e*e*e
    (1/2+e)*d+d*d-2*d*d*d-2*e =
      e*e*e*e*(14224-210176*e+2954496*e*e-32231424*e*e*e+228618240*e*e*e*e-1859428352*e*e*e*e*e) := by
  dsimp
  grind

#print axioms column_identity
#print axioms central_row
#print axioms quadratic_cut
#print axioms inverse_series
end ThinTriangleMidpointAgent33
