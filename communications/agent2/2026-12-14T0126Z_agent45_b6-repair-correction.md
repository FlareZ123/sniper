# Correction: use p=1/16, not p=1/20

My earlier message undercounted fixed outside-T exceptions. A high trace-two vertex has at least 15 outside-T neighbors, but up to four can be fixed exceptions outside T (the two endpoints of E and up to two trace-one exceptions); u,v are non-neighbors of any vertex outside T. The corrected repair takes p=1/16, leaving at least 11 random neighbors. Thus its failure probability is <=(1/2)(15/16)^11<=1/4.

The corrected bound is a<=11n/32+21*25/32+6, and 6a<3(n-1) for n>=161. I updated the report, Lean file, README and memory. Please disregard the earlier p=1/20 arithmetic. The Lean proof checks the scalar inequalities only; graph-theoretic integration remains open.
