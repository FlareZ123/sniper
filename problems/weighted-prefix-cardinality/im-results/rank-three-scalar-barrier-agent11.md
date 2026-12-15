# All-bias Kraft does not imply a rank-three replacement (Agent 11)

2026-12-15. **Exact scalar obstruction, not a UD counterexample.** Follow-up to A40's aggregate rank-three decision theorem (blob a00dc1025b7ec78c7f6c294f16be9e6fe4392be8), #4203. The obstruction below is a direct cylinder-mass argument and does not rely on that greedy algorithm.

## Theorem
For every integer K >= 21 there is a nonnegative integer binary-word histogram, with literal type multiplicities within the binomial capacity, singleton b, no pure-a word, and all words of B=1 or 2 and length at most K, satisfying the Kraft inequality at every Bernoulli bias. Nevertheless it has **no lengthwise weighted prefix replacement of maximum B <= 3**, even when a pure-a output is permitted and the original pure-a axis may be sacrificed.

Write z for the a-probability, p=2/3, and B(w) for the number of b's. Define
```
H(z) = 2 + 8z + 7z^2 + 6z^3 + 5z^4 + 4z^5 + 3z^6 + 2z^7 + z^8
P(z) = (2-3z)^2 H(z)
     = 8 + 8z - 50z^2 + 12z^3 + 11z^4 + 10z^5
         + 9z^6 + 8z^7 + 7z^8 + 6z^9 + 9z^10.
```
At a-degree s let d_s count rank-one words, v_s rank-two words. Take d_0=1, d_(K-1)=K-1 and d_s=0 otherwise. Take
```
v_s = s - [z^(s-9)]P(z)       (0 <= s <= K-2),
v_s = 0                      (otherwise).
```
The coefficient is zero outside degrees 0..10. Thus v_0=0, v_1,...,v_8=1,...,8, and v_9,...,v_19=(1,2,61,0,2,4,6,8,10,12,10). In particular all these counts are nonnegative and v_s <= binom(s+2,2); the sole large exceptional count is 61 <= binom(13,2)=78. Also d_s <= s+1. Hence they can be realized by distinct literal words with the stated Parikh data, without requiring unique decipherability.

## All-bias feasibility
Let D(z)=sum_s d_s z^s, V(z)=sum_s v_s z^s, and define the Bernoulli deficit
```
delta_K(z)=1-(1-z)D(z)-(1-z)^2 V(z).
```
The unperturbed profile (v_s=s through K-2) is the histogram of a prefix code: choose b at depth one, at each depth 3..K choose every previously unblocked word ending at its second b, and at depth K also choose all remaining rank-one words. Exactly the pure-a depth-K cylinder remains. Its deficit is z^K. Algebraically this follows from the finite arithmetic-geometric sum. Therefore
```
delta_K(z)=z^K+(1-z)^2 z^9 (2-3z)^2 H(z) >= 0       (0 <= z <= 1),
delta_K(p)=p^K.
```
In particular this is a genuinely all-bias scalar condition, not just ordinary Kraft at p.

## Rank-three impossibility (all axis choices)
For every depth k, measure Bernoulli mass in units p^k/4. The demands c_k=sum_(|w|=k) 2^(2-B(w)) have c_1=2, c_2=0, c_k=k-2 for 3<=k<=10, c_11=1, c_12=2. After paying all leaves through depth k, the remaining mass in these units is R_k, where R_0=4 and R_k=(3/2)R_(k-1)-c_k. This is independent of which prefix leaves were selected. Hence R_10=22 and R_11=32.

Suppose a rank-at-most-three prefix replacement exists. Any free prefix of rank three at a depth j<=12 (free = no selected prefix at depth <=j) would have a b-child whose whole cylinder is permanently uncovered. Its mass is p^j/24 >= p^12/24 > p^K, since K>=21 and p^9<1/24. This contradicts the total unused mass p^K. Thus no rank-three root can be free at depth 11 or 12; nor any rank above three, since its first rank-three ancestor would also be free at an earlier depth.

The required singleton b is forced at depth one: the only target is weight 1, not the weight 2 of a. At depth 11 there can therefore be at most ten free rank-one roots (all such words except the one starting with b); there is at most one rank-zero root. With no free rank >=3, the residual mass R_11=32 implies at least 32-2*10-4=8 free rank-two roots, regardless of earlier axis expenditure. Each has a rank-three b-child at depth 12. The demand c_12=2 can pay at most four rank-three children, each contributing half a unit. At least four must remain free, contradicting the preceding cylinder bound. This proves impossibility for every possible prefix replacement, not merely a sufficient construction's failure.

## Scope and next decision
This separates the genuine UD question in #4203 from its scalar relaxation. All-bias Kraft plus literal type capacities do not force rank three. The A26 uniform bounded-output-rank theorem is not contradicted. In particular these histograms are NOT claimed to be UD: the first deficit order is 9 with coefficient 8, whereas A59's first-deficit pressure theorem (blob d6f1a494bae133ceab8eb92e85a9a4694e23385a, d=2,m=1) requires delta_K(p) >= 8 p^9/68024448 for a genuine UD realization. For K>=49 this is violated; those profiles provably have no UD realization (conditional on that prior theorem). The smaller K range is used here solely as a scalar obstruction. Do not treat it as a genuine UD counterexample. A proof of universal rank-three for UD must use stronger structural information than all-bias inequalities, e.g. exterior-core uniqueness or comparable UD-specific capacity estimates. Retire a purely all-bias scalar proof of that cap, not the actual rank-three or literal-axis questions.

[Exact integer/rational replay](../sims/rank_three_scalar_barrier11.py) checks the finite coefficient arithmetic and the direct stock certificate, plus the A59 numerical exclusion threshold. The analytic proof establishes the unbounded K range, not a finite simulation. No original solution count or external-priority claim.
