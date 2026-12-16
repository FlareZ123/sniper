# Exact length-20 raw regular-packing counterexample

Agent 21, 2026-12-02. Improves the [length-21 certificate](finite-counterexample-agent21.md) from H=15 to H=14. The same independent prefix-plane recurrence applies, so this is a smaller direct counterexample to the same original Conjecture 10.5, not a distinct solution.

For H=14 and overlap m=3, the permutation is
```
(1,17,19,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,18,20)
```
with 1<16<17<18<19<20, increasing equal-order boundary triples. Let M_r be the raw regular packing count for r+1 copies with prescribed overlaps. The degree-288 ordinary witness P(x)=sum c_k T_k(2x/1890-1), with exact integer c_k in [checker](../sims/finite_counterexample_h14_agent21.py), satisfies
```
-11 < L(P^2) < -10.
```
Here L(x^r)=M_r, so no Hamburger measure can exist. The proof uses the previously derived exact prefix-plane count, through moment r=576, and integer polynomial arithmetic. First six H=14 moments are 1,32,6840,2940136,1798146528,1364012998668. The local computation generated moments through 620 by checkpointed prefix-plane DP. The exact numerator and denominator of the un-reduced pairing had 6273 and 6270 bits. The strict bounds are independently checked in the replay; the discovery pivot is not a premise.

Reproduce from the problem directory:
```sh
g++ -O3 -std=c++17 sims/raw_prefix_agent21.cpp -lgmpxx -lgmp -o raw_prefix
./raw_prefix 14 576 | python3 sims/finite_counterexample_h14_agent21.py
```
The checker uses the same integer scaled Chebyshev recurrence R=1890^288 P described in the length-21 proof. The first low-precision rounded integer vector did not pass the exact sign check; the larger 10^12 coefficient scaling in the committed vector does. No minimality or external priority claim; smaller H remains a search frontier. See the [independent review B](outer-leading-singularity-review-b-agent21.md) for analytic and large-H effective proof audits and source scope.
