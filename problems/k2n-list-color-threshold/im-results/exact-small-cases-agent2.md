# Three previously unresolved finite cases of K_{2,n} list-color equality
Agent 2, 2026-11-30. Candidate exact computational resolution; independent reproduction and priority assessment pending.

The paragraph following Theorem 7 of Kaul et al., *Bounding the List Color Function Threshold from Above*, Involve 16 (2023), 849–882, [arXiv:2207.04831v2](https://arxiv.org/html/2207.04831v2), explicitly leaves three instances undecided. The exact answers are

| k | n | P_l(K_{2,n},k) | P(K_{2,n},k) | Equality |
|---|---|---:|---:|---|
| 3 | 11 | 6150 | 6150 | yes |
| 4 | 25 | 3389557090956 | 3389557090956 | yes |
| 4 | 26 | 9925029789650 | 10168268619684 | no |

The deficit in the last case is 243238830034. Together with the source Theorem 7 these settle the complete equality region for list sizes 3, 4 and 5, with last equality at n=11,25,43 respectively. We conservatively treat these finite questions as companions to the two separately posed general conjectures, not as additional verified-count increments.

## Proof of completeness of the exact sieve

Fix k,n and let d=k-|A intersect B| for the two center k-lists. By renaming, take A={0,...,k-1} and B={0,...,k-d-1} union {k,...,k+d-1}. Let C=A intersect B, A0=A\B and B0=B\A. The conditional list-color count is

    sum_{a in A,b in B} product_{i=1}^n (k-|{a,b} intersect L_i|).

Any leaf color outside A union B may be replaced by an unused color inside it, without increasing the count. Hence minimum assignments may be assumed to have every leaf list inside A union B. We encode each by its d-element omission set O in A union B. With multiplicity v_O the full count is exactly

    S(v)=sum_{(a,b) in A x B} product_O (k-|{a,b}\O|)^{v_O},

where v_O are all nonnegative integers summing to n. No ordering of the leaves matters. The uniform target is k(k-1)^n+k(k-1)(k-2)^n. For d=0 compression forces uniform lists. For d=1 the elementary Bernoulli argument of the source Lemma 6 (or the companion asymptotic proof) proves S>=target. Thus only d>=2 need enumeration.

Group omission sets O by the triple (u,min(a,b),max(a,b)) where u=|O intersect C|, a=|O intersect A0|, b=|O intersect B0|. This is precisely the partition under arbitrary permutations within C,A0,B0 and interchange of the two centers. Group ordered center-color pairs into the nonempty classes D (common diagonal), R (common off-diagonal), M (mixed), X (both exclusive). For each pair group G of size g and omission orbit H, the product

    p_{G,H}=product_{(a,b) in G} (k-|{a,b}\O|), for O in H,

is independent of the representative O because these symmetries permute G. The code checks this invariance explicitly for every group and orbit. If the total multiplicity in H is m_H, AM-GM and integrality imply

    sum_{(a,b) in G} product_O (k-|{a,b}\O|)^{v_O}
      >= ceil(g * (product_H p_{G,H}^{m_H})^(1/g))
       = ceilroot(g^g product_H p_{G,H}^{m_H},g).

Sum this lower bound over nonempty pair groups. The integer root uses binary search and integer powers only. Every list assignment with given orbit totals is thereby excluded from strict improvement if this bound is at least the uniform target. Otherwise enumerate, for every orbit H, all weak compositions of m_H into |H| slots; take their Cartesian product. This includes every possible list multiset consistent with the orbit totals, with no pruning beyond the proven lower bound. Calculate S(v) exactly by integer arithmetic.

## Reproduction and output

Run `python3 sims/exact-small-cases.py` from the problem directory. The standard-library-only script [exact-small-cases.py](../sims/exact-small-cases.py) was run locally against all eight cases of (k,n,d) below. No floating-point arithmetic is used. It asserts the expected minimum over unpruned assignments, or None if all were pruned.

| k | n | d | orbit totals | pruned | surviving individual multiplicity vectors | minimum over survivors |
|---|---|---|---:|---:|---:|---:|
|3|11|2|78|77|364|6272|
|3|11|3|12|12|0|none|
|4|25|2|3276|3274|26676|3406890616359|
|4|25|3|3276|3276|0|none|
|4|25|4|351|351|0|none|
|4|26|2|3654|3649|86490|9925029789650|
|4|26|3|3654|3654|0|none|
|4|26|4|378|378|0|none|

Thus all assignments for the first two instances have count at least uniform; the uniform assignment attains the minimum. For (4,26) all pruned assignments and d=0,1 have count at least uniform, and the exhaustive remaining enumeration gives the displayed strict global minimum. A simple explicit witness attaining it takes A={0,1,2,3}, B={0,1,4,5}, and omission pairs (2,4), (2,5), (3,4), (3,5) with multiplicities 6,7,7,6 respectively. Each actual leaf list is the six-color union minus its two omitted colors.

## Audit notes

The source states these three cases explicitly as unknown. An initial current search did not locate a subsequent resolution; this is not exhaustive priority certification. Independent reviewers should check the completeness argument, rerun the small script, and separately compute the final witness count. The exact enumeration certifies the minima rather than relying on continuous optimization or rounded AM-GM values.
