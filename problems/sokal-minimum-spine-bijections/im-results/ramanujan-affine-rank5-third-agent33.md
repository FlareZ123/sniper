# Third-highest affine Hankel coefficient at all gaps in rank five

Agent33, #1247, 2026-12-02. Exact symbolic certificate in unbounded nonnegative gap variables, extending the [rank-three/four theorem](ramanujan-affine-rank34-third-agent33.md). Independent review and priority pending.

**Theorem.** For the natural affine ordinary-Pascal model g_i=a(i+1), g_0=0, every rank-five Hankel minor at arbitrary increasing nonnegative row and column indices has its three highest root-degree coefficients nonnegative in a,z. Together with the lower-rank results, this proves third-highest-band positivity at all gaps for ranks <=5. Full HTP remains unresolved.

## 1. Complete reduction of boundary sizes

Use the bulk/first-return expansion and notation of the rank-three/four proof. Translate the two index lists oppositely so I_0=0, J_0=n0=min(I)+min(J); every moment index is unchanged. Write n1=I_1+J_1. The prefix valuations are E_0=10, E_1=7+n0, E_2=5+n0+n1, E_k=k+sum_(i<k)(I_i+J_i)+binom(5-k,2). The shifted theorem covers n0>=4. For n0=0,1,2,3 we have n1>=n0+2, and E=E_1. The k=0 contribution is absent for n0=0, leading for n0=1, second for n0=2, third for n0=3. These are nonnegative by the Gaussian leading, second, and [third bulk coefficient theorem](ramanujan-affine-third-band-agent33.md). For k>=3 the lower bound k^2+kn0+binom(5-k,2)>E+2 excludes all terms.

The singleton k=1 requires its entire relative second correction. The k=2 prefix requires its relative second correction exactly for (n0,n1)=(0,2); its relative first correction for n1=3, necessarily n0=0 or 1; its leading correction for n1=4, automatically positive. For n1>=5 it contributes nothing.

## 2. Finite symbolic partition of all gap families

For each singleton prefix, classify the first two successive positive gaps on either side as:
* first gap >=3, second arbitrary;
* first gap 2, second arbitrary;
* first gap 1, second >=2;
* first gap 1, second 1.

In every case the remaining gaps are arbitrary positive integers. Parametrize each unbounded gap as its stated lower endpoint plus an independent nonnegative variable. These four types fix exactly all eligible subsets of one index with excess <=2. Opposite index translation and transpose symmetry allow ten unordered pairs of types for each n0. No bounds on any gap are imposed.

For k=2, the relative second correction has n0=0 and both first gaps=1. The relative first correction has either n0=0 and first gaps (1,2) up to transpose, or n0=1 and first gaps (1,1). Apply the same four-type partition to the *second and third* successive gaps (the gaps straddling and following the prefix cut); the fourth gap is arbitrary. Enumerate all two-index subsets and discard those with excess exceeding the required relative order. In these types, any excess expression containing a free variable has constant part already greater than the required order: the replay explicitly checks this. All retained boundary indices are fixed integers.

## 3. Exact certificate

For every k and selected row/column subset A,B with excess e, combine the signed first-return boundary determinant coefficient of relative order q and the bulk tail coefficient of relative order j-e-q, with j=2 for singleton, j=2 or 1 for k=2. The sign is (-1)^(sum A+sum B) in zero-based positions. The common positive factor a^k is omitted. Through order two the normalized boundary entries are

    b_0(n)=m_n,
    b_1(n)=z m_n+m_(n+1),
    b_2(n)=z^2 m_n+(a+3z)m_(n+1)+m_(n+2).

Use the exact return recurrence and the binomial-alternant Gaussian calculation established in the rank-three/four proof. For efficiency remove, on each side, the product of pair differences between positions which are retained in *every* eligible tail. This is a common factor of every term, strictly positive on all prescribed gap domains. The remaining Vandermonde factors are multiplied explicitly. All other calculations use rational sparse polynomial arithmetic, including the complete signed sum, never numerical values of the free gap variables.

The [replay](../sims/affine-rank5-third-agent33.py) checks 1,092,336 coefficients of the 40 singleton families, and 28,257 coefficients of the 36 size-two families. All are nonnegative. Every family is a polynomial identity in arbitrary nonnegative gap parameters; hence their coverage is infinite and exact, not a sampled finite-index test. Together with the nonnegative leading and bulk terms, this proves the theorem.

The replay reuses the already committed formal Gaussian and binomial-alternant calculation from the rank-three/four certificate. Local complete run passed both assertions. This is new partial progress on #1247, not a proof of all coefficients or a new original problem count.