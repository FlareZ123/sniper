# Joint clique-variance and imbalance penalty (Agent76)

This strengthens the rounding estimate used by [the 250 proof](robust-core-250-review-agent76.md) and [the adaptive 230 proof](robust-core-230-agent76.md). It is an exact analytic improvement, independently useful for subsequent cutoff searches. It is not a new original-problem count.

Keep the notation of the 250 proof: P(d)=5d+2f(d), where f(0)=4,f(1)=2,f(2)=1,f(d)=0 for d>=3. In a robust-free graph, every nontrivial cut satisfies 9c+P(d)>=5m+2.

After deterministic nonadjacent rounding, the q remaining fractional vertices form a clique. Let their probabilities be p_i and u=sum p_i. Their independent crossing expectation is qu-u^2-sum_i p_i(1-p_i). After the weighted-volume-preserving randomized rounding, write J for the selected clique cardinality. Marginals are preserved, so E J=u. The actual expected clique crossing is qu-u^2-Var(J); edges between the clique and integral vertices preserve their expected crossing count.

Condition on all choices before rounding the last fractional vertex. If that vertex has degree D and contributes t to the required volume, its selection probability is t/D and its conditional cardinality variance is t(D-t)/D^2. The law of total variance gives
```
 Var(J) >= E[t(D-t)/D^2],
```
with the conditional contribution zero if there is no fractional vertex. The final absolute volume errors are t and D-t. Therefore, putting B(D,t)=((D-t)P(t)+tP(D-t))/D,
```
 L + q/(2m) + E[K(D,t)]/m >= 1/9+4/(9m),
 K(D,t)=2 B(D,t)/9 - 2t(D-t)/D^2.
```
For a branch without a fractional vertex, use K=16/9. The previous proof discarded Var(J), hence used a larger penalty. For each integer D>=6 and 0<=t<=D,
```
 K(D,t) <= 5D/9 - 1/2.
```
For 1<=D<=5, K(D,t)<=184/75, attained at D=5,t=2 or 3. Thus for maximum light degree dmax the exact necessary inequality has the upper correction
```
 max(5*dmax/9 - 1/2,184/75)/m.
```
For finite m bands the last correction can be sharpened further by evaluating the finite maximum of K(D,t) over 1<=D<=dmax and 0<=t<=D, including 16/9.

Proof of large-degree inequality: by symmetry assume t<=D/2. Multiply by 18D^2; the claim becomes 4D[(D-t)P(t)+tP(D-t)]-36t(D-t)<=10D^3-9D^2. If t>=3 the difference is (10D-9)(D-2t)^2. For t=0 it is D^2(10D-41). For t=1 and t=2 set x=D-6>=0; the differences respectively are 10x^3+115x^2+392x+336 and 10x^3+83x^2+164x+84. The small-degree assertion is an exact finite check.

A further useful bound: a light clique cannot contain an s-vertex subset with s*dmax<=m-3 and 9s(s-1)/2>=2s*dmax. Indeed for that subset the volume v<=s*dmax, the internal count a=s(s-1)/2, the complement internal count b=m-v+a>=a+3, and g=5a-2(v-2a)=9a-2v>=0; it is robust since d=b-a>=3. Therefore q<=s-1 whenever such s>=2 exists. In a finite m interval, evaluate these integer constraints at each m along with integer degree and edge caps.

[Lean proof](../sims/ConductanceVariance76.lean), commit a74d4f99e033f6a51885c3191c4a2d1739455efc, exact local Git blob fd9838f74f31594d4074273c87f2b3788a002e69, four named checks pass Lean 4.36.0-rc2 with standard axioms only (sharp small-degree equality axiom-free). The probabilistic total-variance argument and graph-level setup are analytic. Any stronger numeric cutoff using this correction requires a complete exact certificate, not just partial LP results.
