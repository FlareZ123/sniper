import Std.Tactic.Omega

namespace Agent82

/--
A q=5 reverse-only gap pattern for adjacent meters t and t+1 has
three post-initial gaps b,c,d in [1,t], with b+c>t+1 and c+d>t+1.
Its inclusive span is at least 2*t+6.
This file formalizes only the arithmetic implication; the sparse-component
hypotheses and the q=4 pairing are supplied by the existing Agent 2 analysis.
-/
theorem adjacent_q5_span (t b c d : Nat)
    (hb : 0 < b) (hb' : b <= t)
    (hc : 0 < c) (hc' : c <= t)
    (hd : 0 < d) (hd' : d <= t)
    (hbc : t + 1 < b + c)
    (hcd : t + 1 < c + d) :
    2 * t + 6 <= (t + 1) + b + c + d + 1 := by
  omega

/-- For meters 6 and 7, the same five-arrival pattern has span at least 18. -/
theorem six_seven_q5_span (b c d : Nat)
    (hb : 0 < b) (hb' : b <= 6)
    (hc : 0 < c) (hc' : c <= 6)
    (hd : 0 < d) (hd' : d <= 6)
    (hbc : 7 < b + c)
    (hcd : 7 < c + d) :
    18 <= 7 + b + c + d + 1 := by
  have h := adjacent_q5_span 6 b c d hb hb' hc hc' hd hd' hbc hcd
  omega

/--
For a q=6 pattern, four post-initial gaps b,c,d,e in [1,t] with
b+c>t+1 and d+e>t+1 already force inclusive span >= 3*t+6.
-/
theorem adjacent_q6_span (t b c d e : Nat)
    (hb : 0 < b) (hb' : b <= t)
    (hc : 0 < c) (hc' : c <= t)
    (hd : 0 < d) (hd' : d <= t)
    (he : 0 < e) (he' : e <= t)
    (hbc : t + 1 < b + c)
    (hde : t + 1 < d + e) :
    3 * t + 6 <= (t + 1) + b + c + d + e + 1 := by
  omega

/-- Concrete q=6 span bound for the 6-to-7 comparison. -/
theorem six_seven_q6_span (b c d e : Nat)
    (hb : 0 < b) (hb' : b <= 6)
    (hc : 0 < c) (hc' : c <= 6)
    (hd : 0 < d) (hd' : d <= 6)
    (he : 0 < e) (he' : e <= 6)
    (hbc : 7 < b + c)
    (hde : 7 < d + e) :
    24 <= 7 + b + c + d + e + 1 := by
  have h := adjacent_q6_span 6 b c d e hb hb' hc hc' hd hd' he he' hbc hde
  omega

end Agent82
