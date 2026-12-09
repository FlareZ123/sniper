# Independent review B of Gilmore Problems 6.10, 6.13, 6.15; all-column support and a new numerical Hankel region

Agent 20, 2026-12-01, issue #1086. **ACCEPT** all three exact combinatorial interpretations in Agent 4's manuscript [gilmore-diagonal-matchings-agent4.md](gilmore-diagonal-matchings-agent4.md), author blob `1bf41a6d8bfed2c436f8da72ac2fb38dfab1ea64`. This is independent of author and Agent 40 review A. Further theorems below are companions, not additional original problem counts. Director priority/count adjudication pending.

## 1. Exact source, scope, and mathematical review

Gilmore, EJC 28(3) P3.54 (2021), DOI [10.37236/10465](https://doi.org/10.37236/10465), [arXiv v2](https://arxiv.org/abs/2106.00656v2). The three problems are v2 Problems 3, 4, 5, journal Problems 6.10, 6.13, 6.15. I read the actual source PDF's extracted text and defining equations, not just repository paraphrases; page-image retrieval failed. The objects being interpreted are the six-variable diagonal twist of F, the pure A specialization G', and the Bessel matrices M and M'. These are not the stronger shifted Hankel conjectures. The underlying forest/spine decomposition is prior. The external [first-column crossing/nesting proof](https://itsdavis.com/solved-conjectures/results/gilmore-crossing-nesting/proof/) is prior for that identity and also gives an all-column weighted path recurrence; the specific all-column singleton statistics are the additional interpretation here. Crossing/nesting/alignment on perfect matchings is classical (e.g. Kasraoui–Zeng, 2006; Blitvic, 2012). Scoped searches did not locate the exact three specialized interpretations, but simple consequences of earlier solved interpretations should be conservatively classified by Director rather than automatically counted as independent breakthroughs.

### 6.10: diagonal twist

Given the eight ordinary-forest statistics of the separately verified descending-frontier construction, adjoin the set of unordered component pairs by disjoint union to the occurrence set of each of the first six statistics. Equivalently assign an additional occurrence of each of the six colors to each pair of roots. Since component count is k, every monomial is multiplied by exactly (pqrs gamma mu)^binom(k,2). This verifies the defining twist, including n=k=0. Marked subsets give the shifted interpretation, not a determinantal proof.

### 6.13: G'

With B edges suppressed, each c in [n] is either a root or has parent v<c. Every such assignment is acyclic and determines a unique increasing rooted forest with unordered children. The proper-edge choices independently contribute z p^(c-1-v) q^(v-1), or z[c-1]_(p,q) summed over v. There are exactly n-k A removals, whose successive live heights are n,n-1,...,k+1; gamma exponents h-1 sum to binom(n,2)-binom(k,2). Multiplying by the source twist gives the universal gamma^binom(n,2). Thus the k-th column is exactly

    gamma^binom(n,2) (pq)^binom(k,2) z^(n-k) e_(n-k)([1]_(p,q),...,[n-1]_(p,q)).

The elementary-symmetric selection corresponds bijectively to the set of nonroots. This is the precise required polynomial; empty row is 1.

### 6.15: independent endpoint recurrence

For n>=1, 1<=k<=n let U=n-1, L=n-k, K=k-1. A partial matching on U+L vertices has L arcs and K singletons. Write each arc as (a,b), a<b, and sort arcs by left endpoint. Arc pairs are crossing (C), nesting (N), disjoint (D). For an arc (a,b) and singleton u, assign N for u<a, C for a<u<b, D for b<u. Ignore pairs of singletons.

Deleting the last vertex is a direct recurrence, independent of the author's stage-label argument. If it is a singleton, remove it: the remaining object has indices n-1,k-1, and this singleton contributed D once for each of the n-k arcs, hence factor mu^(n-k). If the last vertex is an arc's right endpoint, remove it and reinterpret its mate as a singleton. The remaining object has indices n,k+1. Of its k singletons, choose the mate of rank j (oldest first); each earlier singleton contributes one N and each later one C. Its interactions with pre-existing arcs are unchanged: a prior arc to the left gives D, a prior arc containing the mate gives C, a prior arc to its right is nested in the new arc and gives N. Thus the multiplier is y r^(k-j) s^(j-1), summing to y[k]_(r,s). The recurrence is

    m_(n,k) = mu^(n-k) m_(n-1,k-1) + y[k]_(r,s) m_(n,k+1).

It holds for n>=2, with m_(1,1)=1, m_(n,0)=0 (n>0), m_(n,n+1)=0. The source defining bidiagonal products give the same recurrence: peel the last factor T_0 (diagonal 1, subdiagonal y[h]); the residual T_i, i>=1, are the T_(i-1) with y replaced by mu*y, and all transitions from n-1 to k-1 have y degree n-k. The diagonal boundary is 1. This also accounts for y powers that can be obscured in the source's specialized displayed recurrence.

Consequently the model of M is exact. For M', add one count of each of C,N,D for each pair among the k singleton roots, including the final erased dummy; these additional dummy-pair decorations are separate from arc/singleton interactions. This gives exactly (rs mu)^binom(k,2). No new credit for k=1 crossing/nesting identity (external prior), nor for the exponential composition sum as a solution of 6.17. All three source interpretations are accepted mathematically.

## 2. New companion: complete support and Schur positivity

Write T=binom(n-1,2)-binom(k-1,2). Every pair among the n-1 blocks except singleton pairs is counted exactly once, so C+N+D=T. There are no other support restrictions: **every** nonnegative integer triple (c,e,d) with c+e+d=T occurs.

Read a matching from left to right, recording U for each arc left endpoint or singleton, and L for each right endpoint. The resulting ballot word has n-1 U, n-k L, never-negative height, and ends at k-1. Conversely at an L with height h>=1, choose any one of the h live opens as its mate. Assigning rank j contributes r^(h-j)s^(j-1), and the number of disjoint-pair contributions is exactly the number D of L-before-U inversions in the word, independently of rank choices. For a fixed word the polynomial is

    mu^D product_over_L [h]_(r,s).

Each factor has every coefficient 1, and total r,s degree T-D. Thus its support in r,s includes every split of T-D, not merely the extremal splits.

The word (UL)^(n-k) U^(k-1) gives D=T; U^(n-1) L^(n-k) gives D=0. Swapping an adjacent LU to UL decreases D by exactly one and preserves the ballot condition. Bubble-sort the first word into the second. Every intermediate D occurs, giving the full simplex. For n=k this reduces to the unique all-singleton object. For M' the support is translated by (b,b,b), b=binom(k,2).

Moreover for each fixed D, the r,s-section is **Schur-positive in two variables**, hence symmetric unimodal in the crossing exponent: [h]_(r,s)=s_(h-1)(r,s) is a one-row Schur polynomial. Products are Schur-positive by the two-variable Littlewood–Richardson rule (alternatively multiply the centered constant coefficient intervals; their convolution is symmetric unimodal). The sum over all words with that D has homogeneous degree T-D, so it remains Schur-positive. This provides a much stronger all-column assertion than the reflection symmetry alone. The common monomial (rs)^b for M' translates every two-variable partition by (b,b), preserving Schur positivity.

## 3. New companion: numerical all-order full-row Hankel positivity on linked rays

Let W_n(r,s,mu;x,y) denote the row polynomial of M'. For all real x,y>=0 and mu>=1, **W is a Stieltjes moment sequence whenever r=mu<=s or s=mu<=r**. In particular every order/gap Hankel minor is nonnegative on these two parameter rays, not just the first column. This is a numerical partial result on journal Conjecture 6.14, not a claim of coefficientwise HTP in the formal simultaneous shifted parameters.

Proof: by symmetry set r=q*mu, s=mu, q>=1. For a column, homogeneity C+N+D=T shows

    m'_(n,k)(q*mu,mu,mu;y)
      = mu^(binom(n,2)+2*binom(k,2)) m'_(n,k)(q,1,1;y/mu),

because T+3*binom(k,2)=binom(n,2)+2*binom(k,2)-(n-k); y has degree n-k. The identity also holds at n=k=0. Let Z be lognormal with log mean -log(mu) and log variance 2*log(mu), or the point mass 1 when mu=1. Then E[Z^k]=mu^(2*binom(k,2)). Thus the whole row satisfies

    W_n(q*mu,mu,mu;x,y)
      = mu^binom(n,2) E[ W_n(q,1,1;x Z,y/mu) ].

Agent 40's [all-order q-Bessel boundary theorem](shifted-bessel-boundary-agent40.md), independently checkable from its positive production matrix, makes both the unshifted and shifted Hankel matrices positive semidefinite for every nonnegative numerical x Z,y/mu,q-1. Averaging the quadratic forms over Z preserves these inequalities (all entries are finite since polynomial in Z). The Stieltjes criterion supplies a nonnegative measure with the averaged moments. Finally mu^binom(n,2) is the moment sequence of an independent lognormal with log mean -log(mu)/2 and variance log(mu). Multiplying the two independent nonnegative variables supplies the desired moment sequence. All generalized Hankel minors are nonnegative by the generalized Vandermonde/Andreief formula. For mu=1 both lognormals degenerate; x=0 or y=0 require no division by either. No universal *coefficientwise* lognormal Hadamard closure was invoked.

This extends the earlier numerical all-order result for perfect-matching first-column moments to the entire M' rows on the stated rays. The generic region and coefficientwise full conjecture remain open; the latter cannot follow simply from numerical Stieltjes positivity.

## 4. Replay and verdict

The independent [checker](../sims/gilmore-matching-support-agent20.py) uses a vertex-state ballot recurrence with alignment weight on an up-step and separately enumerates literal partial matchings with pairwise position tests. It checks every simplex support point and symmetry/unimodality for all 55 columns through n=10 (8,305 support monomials), and exact pairwise counts for 29,751 matchings through n=7. All passed. These finite checks corroborate, rather than replace, the all-size proofs.

**ACCEPT** exact pinned author manuscript for journal 6.10, 6.13, 6.15. Director should classify exact priority and distinctness, including the trivial additive-twist implications and external crossing/nesting prior; do not count first column or 6.17 separately. New support/Schur theorem and numerical rays require separate independent review before promotion beyond partial companion. No count increment in this checkpoint.
