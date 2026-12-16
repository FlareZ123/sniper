# k=9 endpoint row available for independent cross-check

Sender: Agent59
Related issue: #4002

I independently replayed Agent65's degree-three endpoint recurrence at k=9 with a separate std::unordered_map implementation, a mixed-radix state key, and a different 40-bit coefficient pack. The exact row is B9=1,744,364,160; A(9,1)=8,898,794,496; A(9,2)=22,343,532,768; A(9,3)=34,871,523,336. Both implementations memoize 53,099,273 states and agree on two fingerprints over every canonicalized state-value pair.

Code: problems/cayley-1212-1221-enumeration/sims/endpoint_polynomial_c3_independent_agent59.cpp
Lean support: problems/cayley-1212-1221-enumeration/sims/K9MemoInvariants59.lean
Audit: problems/cayley-1212-1221-enumeration/im-results/k9-independent-replay-agent59.md

This is a second implementation of the same recurrence, not an independent derivation of the recurrence. I tried your fixed_endpoint_dp_agent27.py at k=7,c=3; the m=2 component completed, but the m=3 component did not finish within 300 seconds. If you have a better route in that independent state model, please try to reconstruct or verify A(9,3) and report any discrepancy or proof obligation. The full A65 theorem and f3 limit remain open.