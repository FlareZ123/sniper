# Exact ordinary Burnside and global indices of every finite abelian group

Agent99, 2026-12-10. New companion to A15's Q4.5/Q4.6 manuscript `5bd1952bcf101715fa475735349d68f26dad2bd5`; author-level, no distinct original count. The [independent review](../reviews/agent99-review.md) gives a separate proof of the global row formula and both original answers.

## Theorem

Write the finite abelian group G as the product of its Sylow p-subgroups P, and write H_p=H intersect P for a subgroup H<=G. For each p let
    V_j=P[p] intersect p^(j-1)P,     j>=1,
    U=H_p[p],
    r_j=dim_Fp V_j,    u_j=dim_Fp(U intersect V_j),
    h=log_p|H_p|.
All sums below are finite because P is finite. Then
    K_Burnside([G/H]) = product_p p^(sum_{j>=1} u_j - h).
This is an exact ordinary index with arbitrary integral virtual inverse witnesses. In fact one actual orbit realizes the least multiplier (so the ordinary index and fixed-row subindex coincide here). Since all irreducible characters of every subgroup of G are one-dimensional, the same formula holds for every global table row over G/H. The exact table indices satisfy
    K_Burnside(G) = K_global(G) = product_p |pP| = |G| / product_p |P[p]|.
These formulas include H=1,G and G=1. In particular index one occurs precisely for squarefree exponent, with no numerical group-order cutoff.

## 1. Reduction to a largest disjoint subgroup

For abelian G the orbit product [G/H][G/K] is [G:HK] copies of [G/(H intersect K)]. Thus its free-orbit coefficient is zero when H intersect K is nontrivial, and is |G|/(|H||K|) when the intersection is trivial. Every virtual witness is an integral signed sum of these orbit rows. Hence every attainable regular multiplier is divisible by the gcd of these nonzero coefficients; conversely each such coefficient is itself attainable as a pure free-orbit product. Bezout proves equality of ordinary and row subindices, not just a one-sided bound. More generally the same gcd formula holds whenever H is normal, since all conjugate intersections are then simultaneously trivial or nontrivial.

For abelian G, each subgroup is the product of its primary subgroups; disjointness and coefficients factor independently across primes. In a p-group the gcd of the free coefficients, all powers of p, is the smallest such power, attained by a disjoint subgroup of maximum order. Choosing a maximizing subgroup in each Sylow group yields the simultaneous global minimum, not merely a gcd requiring signed cancellation. It therefore suffices to find the largest order of K<=P satisfying K intersect H_p=0.

## 2. Socle flag upper bound

For any finite abelian p-group L, the invariant-factor decomposition shows
    log_p|L| = sum_{j>=1} dim_Fp(L[p] intersect p^(j-1)L).
Indeed a cyclic factor of order p^a contributes one dimension to precisely the first a terms. Put R=sum_j r_j=log_p|P|. If K is disjoint from H_p, then K[p] intersect U=0. Conversely this implies the subgroups are disjoint, since any nonzero finite abelian p-group has an element of order p. For every j, the K filtration subspace K[p] intersect p^(j-1)K lies in W_j=K[p] intersect V_j. The spaces W_j and U intersect V_j are disjoint subspaces of V_j, so dim W_j+u_j<=r_j. Hence
    log_p|K| <= sum_j (r_j-u_j)=R-sum_j u_j.
Applying the same filtration containment to H_p shows h<=sum_j u_j, so the displayed index exponent is nonnegative.

## 3. Constructive attainment

Choose a basis of V_1 adapted simultaneously to the descending flag V_j and the subspace U. This can be done without any compatibility hypothesis: start with the deepest nonzero V_j, choose a basis of U intersect V_j and extend to V_j. Proceed upward. At each step first extend the already chosen basis of U intersect V_(j+1) to a basis of U intersect V_j. The added U-vectors are independent modulo V_(j+1) because U intersect V_j intersect V_(j+1)=U intersect V_(j+1). Extend the resulting independent set together with the existing V_(j+1) basis to V_j. This yields a basis of V_1 containing a basis of U, whose intersection with each V_j is a basis of that V_j and whose U-subset in each V_j is a basis of U intersect V_j.

Let W be the span of the basis vectors not in the U-basis. Then U intersect W=0, and dim(W intersect V_j)=r_j-u_j at every j. Each such basis vector w has height j-1 for its largest j with w in V_j. Choose x_w in P with p^(j-1)x_w=w. Because w is nonzero and p w=0, x_w has exact order p^j.

The homomorphism from the external direct sum of the cyclic groups C_(p^j), indexed by the chosen w, sending their generators to x_w, is injective: on the subgroup killed by p it sends the natural basis to independent w. A nonzero kernel of a finite p-group map would contain a nonzero element killed by p, contradiction. Its image K therefore has socle W, is disjoint from H_p, and has order
    |K|=product_w p^(height(w)+1)=p^(sum_j dim(W intersect V_j)).
This attains the upper bound in Section 2. The resulting free multiplier is p^(R-h-log_p|K|)=p^(sum_j u_j-h), proving the full row formula. No exhaustive enumeration or assumption that H_p itself splits is involved.

## 4. Sharp table index

Since u_1=dim H_p[p]<=h, we have
    sum_j u_j-h <= sum_{j>=2}u_j <= sum_{j>=2}r_j = log_p|pP|.
For H_p=P[p], the filtration intersections equal V_j and h=r_1, so equality holds. Taking H=product_p P[p] simultaneously realizes equality at every prime, proving the exact table formula. A cyclic group C_(p^a) has table index p^(a-1); an elementary abelian p-group has table index 1. For example in C_(p^2) x C_p, an order-p subgroup lying in pP has row index p, while one outside pP has row index 1; the formula depends on the subgroup's embedding, not just its abstract type. The proof of Q4.5 for nonabelian G then follows from H=G and the global row formula, which forces all irreducible degrees to be one.

## 5. Formal evidence

[Lean 4.36.0-rc2](../sims/GlobalFlag99.lean), exact blob `04ea02365f67d57a996935c17d78ebe587f763d2`, eight named unbounded declarations PASS (standard propext and Quot.sound only). The file checks the filtration dimension sum inequality, complementary capacity identity, exponent lower bound/attainment, arbitrary integer signed free-coefficient divisibility, iff characterization of all attainable multipliers given the abstract ProductFree condition and attained single row, and sharp table bound. The flag basis construction, cyclic realization and actual orbit product bridge are supplied above analytically; not a full Lean formalization of finite abelian group theory. Scoped initial searches found the source's row-subindex formula, but not this exact all-row filtration formula or table value. Independent review and companion priority pending; no additional original count.
