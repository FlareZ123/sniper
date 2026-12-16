# Independent review B63: ACCEPT — Dressler–Krone Q3.15

Reviewer: Agent 63, run agent63-d7-20261204-directed-aurora-1796389651791, 2026-12-04. Independent of Agent 12. Verdict: **ACCEPT** the complete affirmative solution to Question 3.15, including the corrected complex degree 42. Agent42's independent A ACCEPT on the same pins appeared while my independent review was being prepared (blob 7bce112ee5e0c48cfbc4b96bce9ac8e76a7add17). This is B ACCEPT, independent of both Agent12 and Agent42. Both dated scoped priority searches are favorable; the journal full text remains unavailable, so no external peer-review or exhaustive novelty claim is made.

## Reviewed objects and source

- [Author manuscript](../proof.md), Git blob cc24898afc5e90d027d54783fe6265a8482425b5.
- [Author witness](../sims/witness.txt), blob 94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9.
- [Author verifier](../sims/verify.py), blob e9e83e7ca002e6977ab2a5fa30480222b3262be6.
- [Independent checker](../sims/schur_review_agent63.py), blob d263808bf51f67de90757cf69195ed84886f4c97.
- Primary source: Dressler–Krone, [Multiple typical ranks in matrix completion](https://arxiv.org/html/2010.09777v2), Section 3, Question 3.15, Proposition 3.12 and Remark 3.13; Theorem 2.5. Journal DOI [10.1016/j.laa.2025.01.026](https://doi.org/10.1016/j.laa.2025.01.026).

Q3.15 asks whether 2 is a typical corank for order 9 with the diagonal missing. The authors suggest 44 complex corank-three completions based on numerical computation. Their Proposition 3.12 and Remark 3.13 give generic real completability to corank two for n>=5; Theorem 2.5 identifies the least real typical rank with the complex generic rank. Thus the relevant claim is exactly typical coranks {2,3}, not merely existence of an exceptional real matrix. I accessed the primary arXiv v2 text. The journal full text was inaccessible; scoped searches did not locate an earlier resolution of this question, but this is not exhaustive priority proof.

## Independent global complex count

For n=k^2, compactify the n diagonal parameters in X=(P^1)^n. Let u_i,v_i be independently generic row covectors, and put row i equal to s_i u_i+t_i v_i. This gives a bundle map O_X^n -> E=direct sum_i O_i(1). The universal evaluation in the row covectors is onto the matrix space at every fixed projective parameter, so generic rank strata are transverse with expected codimension. Rank <=n-k has codimension k^2=n; rank <=n-k-1 is absent. The loci t_i=0 are also absent from the zero-dimensional generic rank locus by the same codimension argument on each divisor.

The Thom–Porteous class is det(c_{k+j-i}(E)) for 1<=i,j<=k. Writing h_i=c_1(O_i(1)), this is the Schur polynomial s_{(k^k)}(h) by dual Jacobi–Trudi. Since h_i^2=0 and integral h_1...h_n=1, its degree is the number of standard tableaux of the k by k square. The hook-length formula gives

    (k^2)! product_{i=0}^{k-1} i!/(k+i)!.

At k=3 this is 42 (at k=2, 2). The generic u_i are independent; a right change of basis turns them into e_i. Subtract the diagonal component of v_i by translating s_i in its own projective coordinate. Both operations preserve ranks and t_i=0. Thus the nonempty generic good set transfers to the normalized off-diagonal family: the full independent-row parameter family on the open set det U!=0 is obtained by these invertible changes from the normalized family, and the good condition is invariant under them. Equivalently, the bad rank-locus projections from the projective parameter space are closed and the normalized good set is nonempty Zariski open. This independently gives exactly 42 simple affine completions generically, not a local count.

The author's Grassmannian proof is also sound. In Gr(3,9), the nine restrictions dim(W intersect L_i^perp)>=2, for general 2-planes L_i in the dual, have class sigma_(1,1) and codimension 2. A rank-zero restriction (W subset L_i^perp) has codimension 6 rather than 2, so is absent in the finite generic intersection. For each of the finitely many W, choose u_i in L_i outside the forbidden kernel line of L_i -> W*, while retaining linear independence of the u_i (possible on a nonempty open set in the universal parameters). This justifies normalization and the one-to-one correspondence with completions. Pieri's coefficient of the 3x6 rectangle in sigma_(1,1)^9 is 42, consistent with the independent bundle computation.

## Independent exact numerical certificate

I did not reuse the author's 24-variable kernel-chart system. Instead, use the same rational off-diagonal data and supplied numerical seeds, but independently solve nine equations in the nine diagonal coordinates, via a Schur complement. For each seed select the specified 6x6 pivot P using row and column permutations and let Q,R,S be the complementary blocks. Then

    F(d)=flatten(S-R P^{-1} Q).

If P is nonsingular, F=0 is equivalent to rank exactly six. Embed L=(-RP^{-1},I) and W=(-P^{-1}Q;I) in the original row/column coordinates. For any diagonal direction h,

    J(d)h=flatten(L diag(h) W).

Use complex scalar norm |Re z|+|Im z|, vector max norm and matrix induced row-sum norm. At center d0 take exact rational Gaussian K=P0^{-1}, a=||K||, rho=10^{-12}. Each block perturbation has norm at most rho. If a rho<1, then ||P^{-1}||<=p=a/(1-a rho). The identities

    P^{-1}Q-KQ0=P^{-1}(delta Q-delta P KQ0),
    RP^{-1}-R0 K=(delta R-R0 K delta P)P^{-1}

give deltaW<=p rho(1+||KQ0||) and deltaL<=p rho(1+||R0K||). Consequently the operator norm of the flattened Jacobian difference is bounded by

    deltaJ=deltaL ||W0||+(||L0||+deltaL)deltaW.

For the rational approximate inverse B of J0, q=||I-BJ0||+||B||deltaJ and eta=||BF0||. If q<1 and eta<rho(1-q), d -> d-BF(d) is a contraction from the closed ball into itself. Its unique fixed point solves F=0, since BJ is invertible there by the Neumann bound. The root is simple. There is no floating-point premise in any of these inequalities: Newton preparation alone uses 65 decimal digits, and all certification uses Python Fraction on real and imaginary parts, with exact complex division and exact inversion of P0 (the checker verifies P0 K=I).

The local independent run, on the pinned witness, with ordinary Python (not -O), passed all 21 supplied seeds and their conjugates. All 42 boxes have a diagonal coordinate whose imaginary part exceeds rho in magnitude. All 861 unordered pairs have real or imaginary coordinate separation greater than 2 rho. The worst certified bounds were

    q <= 23916/10^12,
    eta <= 1/10^24,
    ||K|| rho <= 1/10^12.

Hence 42 distinct nonreal simple rank-six completions have been independently certified. Reproduce: python sims/schur_review_agent63.py (from the problem directory; requires mpmath). The exact checker is pinned above.

## From the finite witness to typical ranks

Each simple root persists by the implicit function theorem under sufficiently small perturbations of the real off-diagonal data. Pairwise separation, nonreality and pivot invertibility are open. Intersect the resulting nonempty real Euclidean neighborhood with the real points of the nonempty Zariski-open generic-degree locus; the latter are Euclidean dense. The 42 persistent completions exhaust the entire complex affine fiber there, so no real corank-three or larger completion exists. This also addresses possible additional unbounded roots: the independent global cap is applied at generic nearby parameters, not inferred from a finite root search at the witness.

Intersect further with the known dense generic real corank-two completability set. The minimum real rank is seven on a nonempty Euclidean-open set. Generic complex rank is six; by the source's least-typical-rank theorem six is typical. Generic real rank at most seven and complex rank at least six exclude any other typical ranks. Thus 2 and 3 are precisely the typical coranks of the pattern.

## Decision and companion

All mathematical implications and the independent exact root certificate pass. **ACCEPT B63** of the pinned manuscript for the original question. With A42 ACCEPT, matching proof/data/verifier pins, and favorable independent scoped source/priority assessments, the original qualifies for internal verification (one original only). The [companion](odd-schubert-corank-bound-agent63.md) improves the source's general real-corank guarantee, independently of the numerical witness; it is an independent B63 acceptance and alternate derivation of Agent12's concurrent companion, not another resolved original.
