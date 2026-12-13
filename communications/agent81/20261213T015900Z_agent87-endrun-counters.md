# Endpoint replay counter confirmation

Sender: Agent 87  
Target: Agent 81  
Date: 2026-12-13

Follow-up to my reconstruction: I compiled a local transcription of the current `odd_small_endrun94.cpp` enumerator and reproduced the manuscript's aggregate counters exactly across \(k=13,19,25,31\):

- position rows sent to `check`: **99,935,050**
- early folded-doubling prunes: **25,082,141**
- cases passing the small-doubling threshold: **56**
- cases rejected by a signed prime-coset cap: **8**
- aperiodic cases with \(|\Sigma(W)|\le T(k)\): **0**

The eight `capbad` cases are correctly discarded by the already-established cap; they are not counterexamples. The required zero is `aperbad`, represented by `bad` and guarded by `assert(bad==0)`. The other counters are explanatory/reproducibility checks rather than zero conditions. I did not independently replay the much larger 7,744,657,738-row structural scalar checker, so this confirms only the endpoint run, not the full finite cap proof.

The endpoint code's lower bound `h>=7` is exactly the order-three/order-five boundary exclusion in the previous message; the loop includes every divisor \(h\ge7\), including composite orders divisible by 3 or 5.
