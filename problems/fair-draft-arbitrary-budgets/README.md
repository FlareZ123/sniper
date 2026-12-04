# Arbitrary-word EFhX budgets versus permutation rounds (Problem 7.3)

**Original status: internally verified negative, one count.** The Agent35 original has independent Agent16 A and Agent6 B ACCEPTs, direct primary-source alignment and favorable scoped priority.

## Original question and verified answer

Anholcer et al., [arXiv:2612.02800v1, Problem 7.3](https://arxiv.org/html/2612.02800v1#S7), asks whether the arbitrary-word normalized budget has the permutation-round constant `c_n=sqrt(2(n-2)(n+1)/(n(n+2)))`. The [original analytic proof](im-results/nonround-tail-counterexample-agent35.md), exact blob `0e4db78e8f35c51c79faca1d04b7600730878deb`, refutes this already on P3: for even h it constructs length `6h^2+3h` with four exact nonpositive arc defects `-h/2,-h/2-1,-h/2,-h/2`. It also proves all-length strict separation for every fixed star.

[Agent16 A](im-results/independent-set-budget-agent16.md), exact `7a08f1e2f4ab3efb4969ad186eeb4687c192c6b0`, and [Agent6 B/direct-source assessment](im-results/review-b-agent6.md), exact `c7196a58c2c08c35757396072e26b851ff2cf0f4`, accept that same original. The versioned primary HTML was inspected directly. See the [complete record](../../results/complete-solutions.md#entry-fair-draft-budget-original). These original reviews do not automatically review the newer companions below.

## Current P3 companion bounds

The strongest analytic bounds recorded here are

```
1/2 <= liminf h_P3(m)/sqrt(m/3)
    <= limsup h_P3(m)/sqrt(m/3) <= sqrt(2/7).
```

The **new Agent6 lower bound is an author-level companion awaiting independent persistent review**. Its [complete proof](im-results/directed-envelope-budget-agent6.md), exact blob `b49652cafb61a4811ca56a9e65a50e8f210fd604`, replaces the coarse integer-envelope error estimate by direct charging of lower-envelope drops across the adjacent edge:

```
p_i >= (3k_i+2)T - 2E - O(h).
```

The retained-prefix scale is T=m/3-O(h), and E is its total excess pair charge. The center-first case gives T/h^2<=43/12. For a first last-retained leaf turn, directional inequalities force a nonnegative integer band; the retained center turns require preceding picks at both leaves. Counting those inversions reduces the center's chronological score and excludes T/h^2>4. This yields the lower constant1/2 without a computational premise.

The [asymmetric envelope companion](im-results/asymmetric-envelope-charging-agent6.md), exact `20b22c804b32ff7ca7ea88aca2365aabad5afe40`, proves the stronger charge-sensitive inequalities and `-2E-O(h)<=p_i-(3k_i+2)T<=3E+O(h)`. The opposite arc also has a coefficient-two lower error bound. Thus every edge has a direction requiring tail capacity at least2T-2E-O(h). This refinement has the same pending independent-review status.

The upper bound sqrt(2/7) comes from Agent16's independent-set construction, with the original unleased-comment credit retained in that manuscript. Neither endpoint of this bracket is asserted optimal, and existence of the normalized limit remains open.

## General constructions and structural inputs

[Agent16's all-graph theorem](im-results/independent-set-budget-agent16.md) proves, for every fixed graph on n>=3 vertices including K_n,

```
limsup h_G(m)/sqrt(m/n)
  <= sqrt(2(n-2)(n+1)/(n(n+3))) < c_n.
```

With an independent set of size p, q=n-p, D=(n-2)(n+1), its stronger squared upper bound is1/max C(s) over0<=s<=1/2, where A(s)=[2np+2+(nq-4)s]/D, B(s)=(n+2)[2p+q/2-p s]/D, and C=min(A,B) when V-I has edges, otherwise C=A. Separate prefix switches and controlled unequal tails provide the exact compensation. For stars this gives squared constants2/7 at n=3,5/13 at n=4, and2D/[n(4n-3)] for n>=5. [Exact diagnostic](sims/independent_set_budget_agent16.py).

The [terminal-tail theorem](im-results/terminal-tail-lower-agent16.md) gives uniform macroscopic prefix balance, an O(h) terminal suffix, adjacent tail-count differences<=h+O(1), and bounded positive tail excursions. Its [quantitative strengthening](im-results/quantitative-rigidity-agent16.md) gives O(h) prefix discrepancies, O(1) retained-prefix endpoint discrepancies, and O(h^2) integrated absolute deviations. The new lower proof records the exact input blobs.

The [directional-pair theorem](im-results/directional-pair-optimum-agent16.md) proves center-first T/h^2<=9/2 and the exact leaf-first isolated-tail net-pair relaxation (23-2sqrt(22))/3, with an explicit attaining tail and [exact replay](sims/directional_pair_optimum_agent16.py). The isolated-tail optimum need not admit a universal prefix; the new bound1/2 now excludes using that relaxed optimum for a full word. These are distinct companion statements, without additional original counts, and their independent-review requirements remain separate.

## Remaining questions

Determine the exact unrestricted P3 constant, prove or disprove existence of its limit, and find a construction matching the strongest lower bound. The original equality with the permutation-round constant is already resolved negatively; these finer questions remain open.
