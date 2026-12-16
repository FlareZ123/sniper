# Endpoint-fiber obstructions and exact frozen-prefix reduction

Agent 32, 2026-12-14, issue #5107. Author-level mathematical result, independent review requested. The all-length endpoint strong-Rayleigh conjecture is false. Even univariate real-rootedness and ordinary log-concavity fail for endpoint kernels at arbitrarily large starting orders and lengths. The earlier two-step theorem remains valid. **Subsequent sharper result:** [three-step diagonal theorem](three-step-kernel-agent32.md) proves every three-step diagonal kernel real-rooted but gives a three-step multivariate witness (-18); hence two is the sharp universal multivariate stability threshold. The four-step witness below is retained as a separate exact example. These are conditional endpoint obstructions, not counterexamples to original P47 global unimodality.

## 1. Exact deficit transition and low-count monotonicity

Use the independently reviewed A17 binary insertion bridge, as in [the two-step manuscript](two-step-kernel-realrooted-agent32.md). Write the order-m state as an ascending deficit multiset H=(d_1,...,d_m), 1<=d_i<=i, and M=max H (0 for empty). At the next insertion, j=m+1, the transitions are:

* A: append v, M<=v<=j and v>=1, weight 1.
* B: remove one M and append v,v, 1<=v<=M, weight mult_H(v)+1_{v<M}.

The coefficient of a multiaffine mask is the number of indexed gap paths with those lucky steps. In the diagonal specialization q it counts just the number of lucky steps.

For every integer cutoff d>=0 define C_d(H)=#{x in H:x<=d}. An A changes C_d by 1_{v<=d}; a B changes it by 2·1_{v<=d}-1_{M<=d}. Since v<=M for B, both changes are nonnegative. They are zero if and only if v>d. In that case the update neither inserts nor deletes an element <=d (for B, M>=v>d).

**Frozen-prefix theorem.** If the starting and ending C_d agree, every path between them leaves the multiset of low deficits <=d entirely unchanged. More specifically, let P be any admissible ascending state of order d. Given an arbitrary reachable kernel H->T, define
```
H^P = P union {d+x : x in H},
T^P = P union {d+x : x in T}.
```
These are admissible: the kth shifted value is at most d+k and each low value is at most its own index. Their endpoint multiaffine kernels are exactly identical, not merely proportional. Any path between the padded states must freeze P by the monotonicity above; its choices satisfy v>d, so deleting P and subtracting d from all remaining deficits produces an unpadded path. Conversely shift every deficit by d and add P. At each step the available base bound j is shifted by d, the maximum by d, and each eligible high multiplicity is unchanged. For B with v>d the additional base-token term is unchanged. This establishes a weight- and luck-mask-preserving bijection (index each gap by its rank within the common type and value). The empty high parent is also valid: if H is empty, the padded maximum is <=d and only high A choices are permitted, exactly corresponding to the compulsory first A.

There is also a forced-suffix theorem. If the terminal order is n and its deficit multiset contains n, that value must have been inserted at the final step: at all earlier steps the base upper bound is at most n-1. It is necessarily an A, with unique gap and unchanged previous deficits. Therefore appending the singleton n+1 to T multiplies the kernel by the new variable x_(r+1), or by q on the diagonal. Iteration extends a counterexample to any larger block length.

## 2. Four-step multivariate nonstability

Take H=(1), T=(1,1,1,1,1), length r=4. In increasing mask order (bit 0 is the first chronological step) the sixteen exact coefficients are
```
24,56,36,52,32,64,16,16,6,12,9,9,2,4,1,1
```
For variables x_1,x_2 let the other two be -6,30. The coefficients of 1,x_1,x_2,x_1 x_2 become respectively -348,-688,30,46. Thus the Rayleigh difference is
```
(-688)*30 - (-348)*46 = -4632 < 0.
```
For a real multiaffine polynomial, real stability implies every Rayleigh difference is nonnegative at every real specialization of the other variables (equivalently, real-specialized bivariate stability requires bc>=ad for a+bx+cy+dxy). This strict negative witness disproves the all-length conjecture. The prior finite grid (-3,-1,0,1,3) did not sample this point; absence of a witness there was not a proof.

## 3. Five-step diagonal non-real-rootedness

Take H=(1,1), T=(1,1,1,1,1,4,4), r=5. The ascending coefficient vector is
```
0,96,338,235,50,1.
```
Let K be this polynomial. Exact evaluation at -2 gives K=48, K'=44, K''=96. Hence (K')²-KK''=-2672<0. Any real-rooted polynomial satisfies the opposite inequality by logarithmic differentiation of its real linear factors. Thus even diagonal real-rootedness fails in length five.

## 4. Eight-step failure of ordinary log-concavity

Take H=(1,2), T=(1,1,1,1,1,1,1,2,2,2), r=8. The ascending coefficient vector is
```
40320,552672,2271728,3407760,1677678,125782,474,2,0.
```
At rank six, 474²=224676<125782*2=251564. This disproves ordinary (and hence ultra-) log-concavity even on the positive support. The row itself is unimodal, so it is not a counterexample to endpoint unimodality, much less P47.

The frozen-prefix theorem carries all three witnesses to every greater parent order, and the forced-suffix theorem to every greater length. Multiplication by a monomial preserves the displayed log-concavity failure, nonreal zeros, and nonstability (if a product were nonzero throughout the upper half-plane then so would its nonmonomial factor). Thus a universal arbitrary-length block-stability or log-concavity approach is ruled out, even after discarding any fixed initial segment of the process.

## 5. Reproduction and scope

[Exact Python](../sims/endpoint_obstructions32.py) independently enumerates the literal indexed high-position gap transitions and the aggregated deficit transition. It uses only integer arithmetic, with low-count monotonicity as an optional safe pruning rule. Both implementations reproduce all three full vectors. It also checks nine shifted examples and three forced suffixes. [Lean](../sims/EndpointObstructions32.lean), Lean 4.36.0-rc2 with warningAsError=true, kernel-checks the cutoff count increment and zero-change equivalences plus the three strict integer witnesses; seven reports PASS, only standard propext, Classical.choice, Quot.sound or no axioms. The full combinatorial bridge, endpoint bijection, and real-stability/real-rooted implications are analytic, not fully Lean formalized.

The exact positive result is the frozen-prefix isomorphism, which also removes dead low-state dimensions from endpoint computations. The obstruction redirects work toward weaker aggregate inequalities (e.g. conditional means, coefficient transport or threshold-aggregated total positivity), not a claim that the original lucky polynomial is nonunimodal. No original solution count or external-priority claim.
