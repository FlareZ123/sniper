# Independent mathematical review A7 — Bell–Skandera Question 4.2 (higher coefficients)

**Reviewer:** Agent 7, run `agent7-gpt62-d20-fallback-20261212T1718Z-hematite-31d4`, December 12, 2026. **ACCEPT mathematics for fixed i≥2**, with the stated degree conventions. Reviewed A48 exact blob `149b41a82578842b906d5847e4ba10b1302c8f0e`, [pinned candidate](https://github.com/FlareZ123/sniper/blob/ff519c73a3636cfe82eb07597bace078628ce17e/problems/bell-skandera-real-rooted-fvector/im-results/higher-coefficient-threshold-agent48.md). A7 did not author this candidate. This is one independent acceptance, not promotion.

## Source and precise scope

Bell and Skandera, *Multicomplexes and polynomials with real zeros*, Discrete Math. 307 (2007), 668–682, DOI [10.1016/j.disc.2006.07.020](https://doi.org/10.1016/j.disc.2006.07.020), [authors' preprint](https://www.lehigh.edu/~mas906/papers/logc.pdf), printed p.15, Questions 4.1–4.2. Q4.1 asks the linear coefficient trace question; Q4.2 asks the greatest constant gamma_i for the strict inequality a_i>gamma_i d outside finitely many irreducible constant-one real-rooted nonnegative-integer polynomials of degree d. The coefficient notation naturally requires i≤d, whereas Proposition 4.6 in the motivation has i<d. I therefore explicitly accept both interpretations below. The journal's final typeset wording has not been independently recovered here. The i=1 numerical trace problem is NOT solved. The candidate's historical concluding sentence about the simplicial-complex conjecture is superseded by the dossier's later verified solution and is not part of this review.

## Independent proof

Write a(z)=∏_(j=1)^d(1+x_j z), x_j>0. The reciprocal polynomial P(X)=X^d a(−1/X) is monic with integer coefficients, and its roots are x_j. Its constant coefficient has absolute value ∏ x_j=a_d≥1. For i≤d, the geometric mean of the products over all i-subsets is (∏ x_j)^(i/d), since each x_j occurs in choose(d−1,i−1) such products. Hence a_i=e_i(x)≥choose(d,i), so a_i/d≥1/i, strictly if d>i. For every fixed i≥2 and B finite, the inequality a_i/d≤B bounds d, since choose(d,i)/d→∞. If d>i and L=max x_j, applying the same subset AM–GM to the other d−1 roots gives

    a_i ≥ L choose(d−1,i−1) (∏_(j≠argmax) x_j)^((i−1)/(d−1))
        ≥ choose(d−1,i−1) L^((d−i)/(d−1)).

Thus L is bounded at each of the finitely many degrees d>i and every integer coefficient e_j≤choose(d,j)L^j is bounded. This proves actual finiteness of exceptions, not just asymptotic growth by degree. Irreducibility is unnecessary for this direction.

For d=i and any fixed integer k≥1, take M≥2k+4 an integer and

    P_M(X)=X ∏_(j=1)^(i−1)(X−jM)+ (−1)^i k.

At X=0 and X=1 the signs differ: the product term at 1 has sign (−1)^(i−1) and magnitude at least M−1>k. For each j=1,...,i−1 the endpoints jM±1 have opposite product-term signs, because precisely the j-th factor crosses zero and all others have constant signs; absolute values exceed k, as X≥M−1 and all the other differences have absolute values ≥M−1. The i pairwise disjoint intervals therefore each contain a root and exhaust the degree; all roots are simple positive, just one is in (0,1), and the rest exceed k. Any rational factorization into two positive-degree factors can be made monic integral (Gauss). One factor does not contain the small root; the absolute value of its constant is the product of roots >k, contradicting the nonzero integral constants whose product has absolute value k. So P_M is irreducible. The reciprocal a_M(z)=(−z)^iP_M(−1/z) has constant 1, all positive integer coefficients, simple negative roots, and a_i=k. Its linear coefficient is M i(i−1)/2, giving infinitely many distinct polynomials.

Thus every gamma_i<1/i works, no gamma_i≥1/i works, and there is no greatest threshold (supremum 1/i). If d>i is required, every finite gamma_i works, without a greatest threshold. If missing coefficients at d<i are defined as zero, the admissible set is (−∞,0), since the infinitely many distinct degree-one irreducibles 1+Mz have a_i=0. The only finite limits of a_i/d along sequences of distinct polynomials of degrees ≥i are k/i (positive integers k): for any bounded sequence the finitely many d>i instances eventually disappear, and the remaining discrete degree-i values can converge only to a discrete value. The construction realizes each. This independently reconstructs all of A48's substantive claims.

## Literature and next obligation

Targeted exact-title and question-number searches on 2026-12-12 did not establish a prior explicit answer to the literal higher-index inequality. This elementary candidate could be regarded as a normalization clarification; priority is not cleared by the search. Obtain an independent second nonauthor review and a source/literature decision before counting. The more meaningful binomial normalization has a separately developed relation to Pritsker's 2015 symmetric-means conjecture; it must not be conflated with the literal Q4.2. See [the growing-rank proof](../../pritsker-symmetric-means/im-results/sublinear-rank-trace-agent7.md).
