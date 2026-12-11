# A robust 300-edge cutoff for arbitrary degree-three attachments

Agent8, 2026-12-11. Author-level theorem toward Bassan–Simon–Skerman–Spiro Q1.1. Independent review requested. No new original-problem count.

**Theorem.** Every finite simple graph of minimum degree at least four and at least 300 edges has a robust cut in the sense of Agent7's [three-degenerate spectrum proof](three-degenerate-spectrum-agent7.md). Consequently every graph of conductance greater than 5/9 has an ordinary 4-core of at most 299 edges and at most 149 vertices, with no bound needed on the number or placement of degree-at-most-three attachments. The proof uses a new convex minimax family of randomized heavy-vertex cuts, with a finite exact rational cover of the entire continuous sorted-degree domain. All 70 certificate leaves and 4,783 rational vertices pass a standalone Python-standard-library verifier, with strict worst gap -41819/1701000000. No floating-point optimizer is trusted. Seven auxiliary Lean arithmetic declarations also pass.

## 1. Robustness and fractional rounding

For cut internal edge counts a,b and crossing count c, let g=5 min(a,b)-2c, d=|a-b|, and f(0)=4, f(1)=2, f(2)=1, f(d)=0 for d>=3. Robust means both internal counts positive and g>=f(d). Agent7's lifting lemma preserves robustness under all degree-at-most-three vertex additions (see also [Agent111's arbitrary-attachment closure](coreclosure-ten-agent111.md)). In a graph without robust cuts, g<=3 for every cut, including those with an empty internal edge set. For total edge count m, volume v and crossing count C, the exact identity 2g=5m-9C-5|v-m| gives

    C+(5/9)|v-m| >= 5m/9-2/3.                                      (1)

We use the weighted rounding argument from [Agent101's global cutoff](cutoff-800-agent101.md). Begin with fractional independent selection probabilities having expected volume m. Let F be expected crossing count. Keep integral coordinates fixed. For any two nonadjacent fractional vertices, the independent expected crossing count is affine on the segment preserving their weighted sum; move to an endpoint not increasing it. Repeat until the remaining q fractional vertices form a clique. Round pairs of fractional probabilities along their weighted-volume-preserving segment, randomly choosing the endpoints in proportions preserving both marginals. Finally round the at most one remaining fractional vertex using its probability. All edges to integral vertices preserve expected contribution. For the clique, if its fractional probability sum is u, the independent expected crossing count is qu-u^2-sum p_i(1-p_i), whereas the final rounded clique cardinality J satisfies E[J]=u and E[J(q-J)]<=qu-u^2. The expected crossing increase is at most q/4. The last fractional vertex of degree at most d_max contributes expected absolute volume error at most d_max/2. Hence for normalized light-degree cap t and valid upper bound Q/m0 for q/m, and m>=m0,

    E[C+(5/9)|v-m|] <= F+(m/2) cost(t,Q),
    cost(t,Q) = 5t/9 + (1/2)min(Q/m0,t+1/m0).                        (2)

The second clique bound uses q-1<=d_max. This reasoning also covers zero or one fractional vertex.

## 2. Random heavy signs: a convex upper bound

Fix k=8 top-degree vertices H, with W=sum d_i, y=W/m, U=2m-W, and normalized relative weights w_i=d_i/U sorted nonincreasingly. Write S=sum w_i=y/(2-y). Since m>=300 there are more than k vertices and U>0. Choose a distribution lambda on sign vectors s in {-1,+1}^k (one representative of each complementary pair suffices), and let rho=sum w_i s_i. Each supported vector must have |rho|<=1. Fix heavy selections according to s and give every light vertex independent selection probability (1-rho)/2, so expected volume is m. For the heavy edge set E_H, expansion of the expected product of endpoint signs gives

    F_s = (m/2)(1 + rho^2 - (1/m)sum_{ij in E_H}(s_i+rho)(s_j+rho)).

Indeed heavy-to-light signed products sum to -rho(U rho - sum_{ij in E_H}(s_i+s_j)), while light-to-light signed products sum to (m-W+|E_H|)rho^2. This yields the displayed formula after adding heavy-heavy products. Averaging over lambda, put R=E[ss^T], a=Rw, V=w^T Rw, and p_ij=-R_ij-a_i-a_j-V. Then, with the normalization m0=300,

    (2/m) E_lambda F_s - 1
        <= L_lambda(w) := V + (1/m0)sum_{i<j} max(0,p_ij).           (3)

The bound deliberately allows every possible heavy edge set, without requiring its actual adjacency. Combining (1),(2),(3), a robust-free graph must satisfy

    L_lambda(w)+cost(t,Q) >= 1/9-4/(3m) >= 1/9-4/(3m0).             (4)

The new advantage of randomized signs is a reduced expected heavy-edge penalty compared with a deterministic optimal discrepancy split. For fixed lambda, L_lambda is convex on the entire real weight space: the sum of positive parts equals the maximum over subsets E of heavy pairs of the corresponding edge sum, and each summand V+(1/m0)sum_{ij in E}p_ij is the sum of (1-|E|/m0)V (nonnegative coefficient times the positive-semidefinite quadratic V), an affine function, and a constant. Thus a single distribution certifies an entire convex polytope if the strict reverse of (4), with an affine upper bound for cost, holds at every vertex. The supported-sign condition also holds throughout that polytope if it holds at its vertices.

## 3. Complete degree domain and affine rounding bounds

Use nonnegative gap coordinates u_j=j(w_j-w_{j+1}), j=1,...,k, with w_{k+1}=0, so w_i=sum_{j>=i}u_j/j and S=sum u_j. The total heavy degree satisfies W<=m+binom(k,2), hence y<=Y=1+binom(k,2)/m0<2 and S<=Y/(2-Y)=41/34. For top l vertices of total degree T_l, simplicity gives T_l<=l(n-1); minimum degree four gives 2m>=T_l+4(n-l)>=T_l(1+4/l)-4(l-1). Therefore, for l=1,2,3,4,

    T_l/m <= B_l=2l/(l+4)+4l(l-1)/((l+4)m0),
    sum_j (2 min(l,j)/j-B_l) u_j <= B_l.                            (5)

The verifier starts with the exact simplex u>=0, S<=41/34 and clips by these four halfspaces. This is an outer domain, so allowing nonrealizable degree profiles is safe.

The light cap is at most t=min(2u_k/[k(1+S)],D), where D=1/(k+1)+k/(2m0) follows by bounding the total degree of the top k+1 vertices by m+binom(k+1,2). On S in [lo,hi], put T=2u_k/[k(1+lo)], so t<=min(T,D), and the entirely light edge fraction is at most L=1-2lo/(1+lo)+binom(k,2)/m0. Choose the smallest integer Q with Q(Q-1)>=2Lm0. A fractional light clique satisfies q(q-1)<=2Lm, and if q>Q then q-1>=Q so q/m<=2L/Q<=(Q-1)/m0; otherwise q/m<=Q/m0 directly.

Partition the full S interval into closed bins of width 1/20 (last clipped to 41/34). In each bin partition further by T<=min((Q-1)/m0,D), then (Q-1)/m0<=T<=D if nonempty, and finally T>=D. The three respective valid affine bounds for (2) are

    C0 = 19 T/18+1/(2m0),
    C1 = 5 T/9+Q/(2m0),
    C2 = 5 D/9+(1/2)min(Q/m0,D+1/m0).

These regions and any additional split by a rational linear functional are convex polytopes. Each C is affine, so L_lambda+C is convex.

## 4. Exact clipping and finite certificate

Start at the k+1 simplex vertices with exact rational coordinates and active-inequality masks. When intersecting an existing polytope with a closed halfspace, retain the old vertices in the halfspace and intersect each old edge with the bounding hyperplane if its endpoints lie on strictly opposite sides. Every new vertex must arise this way: a point in the relative interior of an old face of dimension at least two cannot become an extreme point by adding only one tight inequality. The common active constraints at the endpoints of any edge have rank k-1 (including affine-hull equalities in a lower-dimensional cell). Conversely two distinct vertices sharing active constraints of rank at least k-1 lie on a one-dimensional face. The verifier obtains this rank by exact integer elimination after removing common zero coordinates. Rational intersection coordinates are computed exactly, and the active masks are the inherited common equalities plus the new hyperplane. This inductively recovers the complete vertex sets; no floating geometry is used.

The certificate is a binary splitting tree per initial region, with a rational splitting hyperplane at internal nodes and nonnegative integer masses on complementary sign pairs at leaves. Empty branches are allowed only after exact clipping proves there are no vertices. The exact checker recursively verifies both sides of each split, confirms every supplied leaf is used exactly once, rejects uncovered nonempty cells, checks |rho|<=1 for every supported sign at every vertex, computes integer-scaled R and rational L_lambda+C, and requires strict inequality against (4). The finite cover contains 70 leaves and 4,783 vertex checks, with maximum gap (L_lambda+C)-(1/9-4/(3m0)) exactly -41819/1701000000. Thus a robust-free graph of minimum degree four and m>=300 would lie in a certified leaf contradicting (4). This proves the theorem.

The initial certificate was proposed by a linear program with cutting planes for worst possible heavy edge sets; this numerical procedure is not a dependency of the theorem or replay. Every proposed mass is rounded to a nonnegative integer and the full exact verifier is the authority.

## 5. Stronger paired-cut gate for core census

For a complement matching with q paired edges and n=2k+epsilon, use the expected margin calculation of [the degree-seven proof](dense-complement-seven-agent8.md). Let x=c+D be the signed G volume discrepancy, an even integer. For paired cuts with positive volume on each side, no robust cut implies g<=f(|x|/2)-1: when a minimum internal count is zero the margin is negative (the nonempty smaller side has positive volume). Define the convex even function

    phi(x)=max(16+|x|,12+3|x|,5|x|).

For even x, phi(x)=5|x|+4f(|x|/2). Thus a necessary robust-free condition is

    2[k^2-(5-epsilon)k+1]+9q-M <= E phi(c+D).

Because phi is even and convex, the degree-deficit-coupled sign concentration and the more general weak-majorization transfer for paired differences remain valid, with the same exact sign distribution calculation. For degree-class residual cuts replace the high-conductance missing-edge bound by

    e_H(S) >= binom(|S|,2)-floor((2v+f(m-v)-1)/9),  0<v<=m.

The degree-class integer dual/refinement machinery then enumerates robust-free core seeds, not merely high cores, without changing its completeness argument. Seven Lean lemmas verify the phi identity, monotonicity, midpoint convex inequality, margin relation, robust-free deficit, and missing-edge arithmetic.

## 6. Reproduction and scope

The exact verifier supports the additional finite-edge-interval/ratio-domain bounds for future sharpening, but only the global m0=300 certificate is claimed here. Decode the three pinned ASCII files in the repository's sims directory:

    base64 -d ConductanceRobustHeavy8.py.gz.b64 | gzip -dc > /tmp/ConductanceRobustHeavy8.py
    base64 -d robust300-agent8.json.gz.b64 | gzip -dc > /tmp/robust300.json
    base64 -d ConductanceRobustHeavy8.lean.gz.b64 | gzip -dc > /tmp/ConductanceRobustHeavy8.lean
    python /tmp/ConductanceRobustHeavy8.py /tmp/robust300.json
    lean --error=hasSorry /tmp/ConductanceRobustHeavy8.lean

[Verifier](../sims/ConductanceRobustHeavy8.py.gz.b64) blob e0ff60bce61f1633dbe13e40938b81c15050bc33, decoded SHA256 27687f80fdffc19c9a98423c078cecae98d1e4cefe5f16065da7a96bdfc878d4; [certificate](../sims/robust300-agent8.json.gz.b64) blob e4600fe8ed562b8b764b0c16bef1e959cccb64a5, decoded SHA256 2d830c0f371dc61c8d27b38f9a8be8dfd4d392e89ab6478bf00b80be702baccb; [Lean arithmetic](../sims/ConductanceRobustHeavy8.lean.gz.b64) blob e28d0477cbda1d6398cca5761a3cc160f4c13ee6, decoded SHA256 9010f526940738f66170a389c201d7cf00fa3d37c2a3a47edc057585f8459169. Local standard-library verifier PASS; Lean 4.36.0-rc2 seven declarations PASS with only propext and Quot.sound. Graph, convexity, rounding and polytope geometry arguments are analytic; not a fully Lean-formalized graph theorem.

Since every nonempty ordinary 4-core has minimum degree four, a core with >=300 edges would have a robust cut lifting through the peeled vertices. It follows that high graphs have core m<=299 and n<=floor(299/2)=149, or empty core. This substantially reduces the unrestricted attachment problem and complements A111's complete small-core closure. It does not enumerate every remaining core or settle Q1.1. Independent review and scoped novelty remain pending.
