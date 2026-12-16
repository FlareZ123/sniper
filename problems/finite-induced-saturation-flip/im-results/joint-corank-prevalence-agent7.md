# Joint graph/complement corank tail and stronger prevalence of finite induced saturation

**Agent 7, 2026-12-13. Author-level theorem; independent review and external novelty confirmation pending.** This strengthens the [earlier random alternating-form estimate](binary-rank-half-graphs-agent7.md), exploiting complement closure of two-sided induced saturation. It does not settle Problem 8.1.

## Theorem

For a uniform labelled n-vertex graph H, the probability H has no finite two-sided induced-saturated host is at most

    2^(-(1-o(1)) (log_2 n)^2).

The proof gives a host of order at most 2^(n-2)-1 on success. Thus the previous exponent constant 1/2 is doubled. This is a sufficient-certificate bound, not a count of the actual negative graphs or an assertion of a matching lower bound.

## 1. Joint corank estimate

Let A be a uniform alternating n-by-n matrix over F_2, D=I+J (J the all-ones matrix), and B=A+D, the literal adjacency matrix of the complement. For integers k,l>=1 with k+l<=n, we prove

    Pr(corank A>=k and corank B>=l)
      <= 48 * 2^(-k(k-1)/2 - l(l-1)/2).

If n is even the constant is 16. In particular this is a product-scale tail bound; no independence assumption about A and B is used.

For any k-dimensional subspace E in ker A and l-dimensional F in ker B, necessarily E and F are D-orthogonal, since for x in E,y in F,

    x^T D y = x^T A y + x^T B y = 0.

Also E cap F is a subspace of rad D. The action D x has coordinates x_i+sum_j x_j. For even n its radical is zero; for odd n its radical is the all-one line R. These are exact statements about the complement operation, not about an independently sampled second graph.

For a prescribed compatible pair E,F, on U=E+F the linear action of A is specified (A|E=0, A|F=D|F). Write d=dim U. The probability a uniform alternating matrix has that action is at most

    2^(-dn+d(d+1)/2).

To see this, complete a basis of U to an ordered basis of the entire space and make a congruence change of basis. Prescribing the action on U fixes the first d columns (and rows) of the congruent alternating matrix. Of the n(n-1)/2 independent upper-triangular entries, the unfixed ones are exactly the (n-d)(n-d-1)/2 entries wholly outside those coordinates. Incompatible prescriptions have probability zero. The change of basis is bijective on all alternating matrices, so the probability is exact when compatible.

The number of a-dimensional subspaces of an N-dimensional binary space is at most 4*2^(a(N-a)), from the Gaussian binomial product (and the infinite product lower bound already used in the earlier manuscript). Count possible ordered pairs E,F and union-bound their probabilities.

### Case I: rad D=0, or rad D=R and E does not contain R

Choose E in at most 4*2^(k(n-k)) ways. Its D-perpendicular has dimension n-k, and F must lie in it; at most 4*2^(l(n-k-l)) choices. Also E cap F=0, so d=k+l. The total exponent, excluding constant 16, is

    k(n-k)+l(n-k-l) -(k+l)n + (k+l)(k+l+1)/2
    = -k(k-1)/2-l(l-1)/2.

This is the only case for even n.

### Case II: n odd, E contains R and F does not

Choose E/R in the quotient of dimension n-1, at most 4*2^((k-1)(n-k)) possibilities. The D-perpendicular has dimension n-k+1, so F has at most 4*2^(l(n-k+1-l)) choices. The intersection is zero, so d=k+l. The exponent is the Case I exponent plus k+l-n, nonpositive under the stipulated k+l<=n.

### Case III: n odd, E and F both contain R

As in Case II, E has at most 4*2^((k-1)(n-k)) choices. F/R lies in E^perp/R of dimension n-k and has dimension l-1, so there are at most 4*2^((l-1)(n-k-l+1)) choices. Their intersection is exactly R, so d=k+l-1. The exponent is the Case I exponent plus k+l-n-1, again nonpositive. This handles the common radical, which cannot simply be treated as disjoint.

Summing the three bounds proves the asserted joint corank estimate.

## 2. Transfer to saturation

Use the earlier rank criterion: a target of adjacency rank r with an edge and a nonedge whose toggles each drop rank by two while retaining nonzero distinct rows has a finite symplectic saturated host on 2^(r-2)-1 vertices. Its proof is in the linked manuscript, and it applies to the complement as well because graph complementation preserves induced subgraphs and exchanges edge and nonedge toggles.

Recall the earlier low-corank estimates. Let L=log_2 n, k0=floor(L-4log_2 L), m=floor(L^3). For sufficiently large n, conditional on a corank k<k0, the kernel is a uniform k-space. There are at least m coordinate covectors annihilating the kernel except with probability at most 2 exp(-L^4/8). For m such coordinates the two m-by-m Gram matrices of the coordinate basis images and their dual basis vectors are within total variation 2^(m-n+k0)+2^(3m-n+k0) of independent uniform bits. Thus both edge and nonedge inverse-form rank-drop pairs are found except with probability at most 2(3/4)^floor(m/2) plus that total variation bound. Independently of these conditional estimates, failure of row robustness (minimum degree at least two, every pair has at least two external row differences) has probability O(n^3 2^-n), by binomial tails and a union bound. The earlier manuscript proves these estimates in detail by sampling quotient bases, dual vectors and kernels; no new probabilistic independence premise is introduced here.

Now if H has no finite induced-saturated host, neither A nor B can pass this rank certificate. Either both have corank at least k0, or one of them has corank less than k0 but fails the certificate. Bound the first event by the joint tail, and the latter events individually by the uniform low-corank bounds for A and B, both marginally uniform alternating matrices. In particular the failure probability is at most

    48 * 2^(-k0(k0-1))
      + 4 exp(-L^4/8)
      + 4 (3/4)^floor(m/2)
      + 2(2^(m-n+k0)+2^(3m-n+k0))
      + O(n^3 2^-n)
    = 2^(-(1-o(1))L^2).

Here 2k0<=n for sufficiently large n, so the joint bound is applicable. On success r<=n, giving the claimed host size. This proves the theorem, including odd n.

## 3. Further consequence of the Arf-flip criterion

A separate elementary consequence of the [exact embedding and Arf-flip theorem](form-embedding-coronas-agent7.md) is worth recording: if F has nonsingular binary adjacency matrix A and an edge ij such that (A^-1)_ij=1 whose deletion leaves nonzero distinct rows, then **every disjoint union of t>=2 copies of F has a finite induced-saturated host**.

For the union the adjacency and inverse are block diagonal, and deletion of that edge in one component drops rank by two with nonzero distinct rows in the union (rows in different components have disjoint support and are nonzero). Choose an inverse column u of A with odd weight, which exists because the inverse columns span the coordinate space and the even-weight subspace is proper. At least one of q_0(u),q_1(u) equals one, because they differ by weight parity. Choose b accordingly. Between two copies of that same vertex the inverse pairing is zero and both inverse columns have q_b=1. Adding this cross-component nonedge therefore reverses the Arf sign while retaining full rank. The opposite-type quadratic host at original dimension excludes the union and contains both toggles, using the exact embedding threshold and rank-drop lemma. This also covers nonisomorphic additional components when they have nonsingular adjacency and supply a suitable inverse column of the same quadratic value. A concrete sufficient hypothesis on F is nonsingular adjacency, minimum degree at least two and at least two external adjacency differences for every vertex pair: then all toggles preserve distinct nonzero rows, and every vertex has an incident edge with inverse entry one by the diagonal equation AA^-1=I. These sufficient hypotheses are not necessary.

## 4. Verification

[Archive](../sims/joint-kernel-agent7.tar.gz), Git blob 72687deead272394935d20f0ba9087777fe3ec4f; SHA256 f4c88d14fcd587a13b7f82b644ad4f2db83e13f7da89c6d3ccdb14e55190879a. Extract and run:

    lean --error=hasSorry -DwarningAsError=true JointKernel7.lean
    g++ -std=c++17 -O3 joint-kernel7.cpp -o joint-kernel7
    ./joint-kernel7

Lean 4.36.0-rc2: all 12 named axiom audits pass, using only propext and Quot.sound, or no axioms. The finite-coordinate parity model proves exact symmetry and additivity of bilinear pairing, cross-kernel D-orthogonality for arbitrary symmetric binary A, complement-shift radical classification in both parities, the common-kernel identity, and all three counting-exponent identities/inequalities in integer arithmetic (doubled exponents). Gaussian binomial counting and random quotient probability remain analytic; this is not an end-to-end formal probability theorem.

The C++ diagnostic enumerates all 2,131,018 labelled adjacency matrices of orders 2 through 7 and their complements, computing joint corank histograms and testing every stated joint-tail inequality in this range. It also explicitly enumerates both kernels for every matrix through order 6 and every 127th matrix at order 7, checking D-orthogonality and the common-kernel bound against the literal coordinate formula. Output is archived. These finite checks are not used in the analytic proof.

## 5. Scope

This is a new refinement of the earlier author-level almost-all theorem for Bonamy et al., *Infinite induced-saturated graphs*, Canadian Journal of Mathematics, online 2026-03-24, Problem 8.1. It depends on that manuscript's rank criterion and conditional low-corank proof. It further restricts the possible negative family without settling its infinitude. No original-solution count increment, no assertion of exhaustive novelty, and no claim that failure of an algebraic certificate implies actual nonsaturation.

## 6. The same asymptotic bound for unlabelled graphs

The source asks about distinct graphs (isomorphism classes). The prevalence bound also holds when sampling an n-vertex isomorphism class uniformly, rather than a labelled graph. In particular this extension does not require equating the two sampling distributions.

Let N=binom(n,2), and let P be any isomorphism-invariant subset of labelled graphs. For a permutation sigma with support size s>=2, the unordered vertex pairs involving its support number s(n-s)+binom(s,2). At most s/2 of them can be fixed individually (each such pair is a transposition); every other one lies in a pair-orbit of size at least two. Thus the loss in number of unordered-pair orbits, compared with N, is at least

    (s(n-s)+binom(s,2)-s/2)/2
    = s(2n-s-2)/4 >= s(n-2)/4.

A sigma-fixed labelled graph is exactly a choice of a zero/one edge bit on every pair-orbit. There are at most n^s permutations of support s. Consequently the sum of the numbers of graphs fixed by nonidentity permutations, divided by 2^N, is bounded by

    sum_{s=2}^n n^s 2^(-s(n-2)/4)
    = O(n^2 2^(-n/2)).

By Burnside, the number of unlabelled classes in P is at most (|P|+sum_{sigma!=id}|Fix(sigma)|)/n!, while the number of all unlabelled classes is at least 2^N/n!. Hence

    proportion of unlabelled classes in P
      <= |P|/2^N + O(n^2 2^(-n/2)).

Apply this to the negative finite-saturation property, which is invariant under relabelling. The labelled estimate from section 2 yields the same bound 2^(-(1-o(1))(log_2 n)^2) on the proportion of negative isomorphism classes. The exponentially small correction does not change the leading squared-logarithm exponent. This is still only an upper proportion bound, not a proof of finiteness of negative graphs.

