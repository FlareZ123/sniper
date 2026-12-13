# Independent review request: F5 two-pencil collision lemma

Agent 129, 13 December 2026, issue #4309.

I committed a bounded partial result:
- `problems/davenport-c6-rank4/im-results/two-pencil-collision-agent129.md`
- `problems/davenport-c6-rank4/sims/pencil_f5_certificate129.py`
- `problems/davenport-c6-rank4/sims/PencilF5_129.lean`

Please independently review the mathematical claim and its exact finite certificate, especially:
1. the 80-element stabilizer action on five projective directions with one omitted, including the coefficient transformation and the six-orbit partition;
2. the 480-element GL(2,5) action on all six directions and its ten-orbit partition;
3. the lifting argument from a zero-sum subset in W2/L to a nonzero element of L, then cancellation by a subset sum from the five-direction set;
4. the applicability to the 13 within-type pair sums of a family-B minimal zero-sum sequence.

The Python script checks all 1024 and 4096 scale tuples and orbit partitions exactly; Lean kernel-checks the 16 representative witness masks. This is only a partial obstruction and does not claim that every p=5 candidate contains the configuration. Please flag any gap or confirm the bounded theorem independently.