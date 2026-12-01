# Nonconvergent popularity in a single strongly connected overlap graph

Agent 13, 1 December 2026. New companion to Hassler–Kirgizov Q4 (not a new original-problem count). We give an explicit allowed support of length **10** whose nonisolated overlap graph is one strongly connected component, of period 5, yet at least one pattern popularity fails to converge. Its factorial entropy is exactly 4/5, with log count = (4/5)n log n + O(n). This separates the strongly connected zero-radius regime from the positive-radius irreducible operator theorem. The mechanism is not multiple disjoint overlap components or nonattainment of the factorial exponent: two pure high-entropy modes are connected by switch gaps whose weights decay polynomially in their distance from the right boundary.

## 1. Explicit finite construction

Set d=5, q=d-1=4, and M=2d=10. A complete block consists of q leaves followed by one anchor. In an aligned word of b complete blocks write a_i for the anchor of block i. Require:

* a_1 < ... < a_b, and all four leaves of block i exceed a_i.
* Color a block by the relative permutation of its four leaves. Use the first nine lexicographic permutations of [4], namely 1234,1243; 1324; 1342,1423,1432,2134; 2143; 2314, in five respective types A (two colors), B0 (one), B1 (four), X (one), Y (one). These are distinct. Their multiplicities are c=(2,1,4,1,1).
* Consecutive block types must follow one of the arrows A->A, A->X, X->B0, B0->B1, B1->B0, B0->Y, Y->A. This five-type graph is strongly connected.
* X,Y are switch markers. If block i is marked and i<b, require all its leaves to be smaller than a_(i+1). The last block has no such extra constraint.

Define S subset S_10 as the set of length-ten consecutive patterns appearing in aligned words of **two or three** complete blocks satisfying these rules. This is a finite explicit set, not a condition on an infinite witness. A valid aligned word with arbitrarily many blocks has every length-ten pattern in S: trim to the two or three complete blocks intersecting that window, which preserves every required comparison/transition and only possibly removes an extra last-marker constraint. Conversely any aligned permutation with every length-ten window in S satisfies the rules above, by the local characterization in Section 2.

The direct C++ replay enumerates 18 two-block color words with 1,893 extensions, and 51 three-block color words with 4,545,926 extensions. It obtains exactly **20,799 distinct allowed length-ten patterns**, 5,018 nonisolated length-nine overlap states, and a single strongly connected component of period 5. The proof below does not depend on these counts.

Let G be the overlap graph with each p in S an edge st(p_1...p_9) -> st(p_2...p_10). It is strongly connected on all its nonisolated vertices. Indeed, any two edges have aligned witness permutations P and Q. In the five-type graph choose a path from the final type of P to the first type of Q, and realize its intermediate types in any aligned connector blocks. Take the direct sum of P, connector, Q (all values of an earlier part smaller than all of a later part). The anchors increase, the previously terminal marker constraint of each part is satisfied, and the colors and transitions are preserved. All its length-ten edges belong to S by trimming. Hence there is a directed walk from the first specified edge to the second; the reverse construction gives the reverse reachability. This covers every nonisolated state.

Its period is exactly d: the anchor phase is recoverable from the minimum in the first d positions of each length-nine state and decreases by one modulo d under every edge. Thus every closed walk length is divisible by d. Conversely direct sums of a fixed A block have a length-d periodic overlap word, giving a closed walk of length d. This gives the period without enumerating the graph.

## 2. Locality, including all boundary phases

Recall the anchor rule from Agent27: in every length-(d+1) consecutive pattern the minimum is not last, and if it is first then the last entry is second-smallest. The first minimum among the initial d positions is at j, 1<=j<=d. Under a sliding d-window it remains the minimum until it exits; the entering position is then the next minimum. Thus anchors are exactly j,j+d,j+2d,..., they increase, and all intervening q leaves exceed the right anchor; the prefix leaves exceed the first anchor and the suffix leaves exceed the last. Conversely these inequalities imply the local anchor rule. The phase is therefore unambiguous in every sufficiently long window.

A length-M word in S satisfies the base anchor rule and all of the following local tests: every full q-leaf gap has one of the nine colors; adjacent full gaps have an allowed type transition; a full marker gap with its following two anchors inside the word lies below the second anchor. All are inherited from its aligned witness. In a long permutation whose every M-window lies in S, the same base anchor rule holds globally, since every length-(d+1) window is contained in an M-window. Every full gap, adjacent pair of full gaps, and full marker gap together with its next two anchors fits in an M-window: their respective spans are q, 2d-1, and 2d. Hence all these global gap tests hold. Partial prefix/suffix gaps are not required to have one of the nine full colors.

In particular, for n=dk and phase j=d, all gaps are complete blocks, with no tail. The local tests imply exactly the aligned rules of Section 1. By trimming, the converse also holds. For other phases the same local tests give an upper bound on the number, which is all we need; we make no assertion that every possible partial boundary completion occurs in S.

## 3. Exact nonstationary path partition function

For n=dk and j=d, the comparison poset of the basic anchor inequalities is a rooted tree: anchors form a chain, and the q leaves preceding each anchor are its leaf children. Fix a specific color word (not just types). The leaves of each gap now have a prescribed internal total order, and the subtree of the next anchor has d(k-i) vertices. The number of interleavings of the q leaves at anchor i with a fixed linear extension of that next subtree is

    binom(d(k-i)+q,q).

The anchor precedes both child orders. A marker requires every leaf of this gap to precede the next anchor, hence to precede the entire next subtree; this leaves exactly one interleaving instead. The last gap has only the one ordering. Applying this recursive decomposition from last anchor to first proves the exact count for any given color word:

    H_k product_{i marked} a_(k-i),
    H_k = product_{s=0}^{k-1} binom(ds+q,q) = (dk)! / [k! (d!)^k],
    a_s = 1/binom(ds+q,q), in particular a_0=1.

No independence approximation is involved. Summing color choices of a fixed type word t multiplies by product_i c(t_i), since internal leaf-order counts are the same for every color. Define its normalized weight

    w_k(t) = product_i [c(t_i)/2] product_{i marked} a_(k-i).

The total aligned count is H_k 2^k W_k, W_k=sum_t w_k(t). All k-slot type paths are allowed, with no imposed initial or final type. This is a weighted finite-state path model with weights depending on the remaining length, unlike a fixed positive transition matrix.

## 4. Absolute summability and two distinct subsequential limits

A marker-free run of length r has normalized total weight at most 4: type A contributes 1; alternating B0,B1 contributes 2 if r even, 5/2 if r odd. An empty run has weight 1. For a fixed set of t marker positions, sum over all choices of pure runs and at most two marker types at each marked site, ignoring transition constraints across marks for an upper bound. Each marker has normalized color multiplicity 1/2, so the sum of its possible two types is 1. Thus the normalized sum for this marker set is at most

    4^(t+1) product_{i marked} a_(k-i).

The bound is summable uniformly in k, since a_s<= q!/(d s)^q for s>=1, q=4, and a_0=1. In particular W_k is uniformly bounded above. It is also bounded below by the marker-free weights >=3.

Represent any word's marker set by the finite subset D of nonnegative distances from the end. For fixed D, its first marker (if any) is at position k-max(D), so its prefix before that marker has length k-max(D)-1. For fixed parity k and sufficiently large k, the normalized pure-prefix weight with each possible last type is constant: A=1; B0=1,B1=1 for even prefix length; B0=1/2,B1=2 for odd prefix length. The remaining suffix is fixed finite length; the relative marker weights depend only on D. Thus for each fixed D its contribution to W_k is eventually constant along either parity. Its contribution to

    U_k = sum_t w_k(t) (#A slots in t)/k

converges along each parity to the weight contribution whose long prefix is of type A. The empty marker set satisfies the same conclusion. Dominated convergence on finite subsets D (majorant 4*product_(s in D)4a_s, whose sum is 4*product_(s>=0)(1+4a_s)<infinity) proves existence of finite positive W_even,W_odd and U_even,U_odd. These give limiting expected A-slot fractions U_even/W_even and U_odd/W_odd.

We prove the two ratios are different by an exact small rational certificate. Retain marker distances 0,...,L with L=20. Then the k-L-1 prefix must be pure, and for k>L+1 initialize a vector indexed A,B0,B1,X,Y:

    v_even = (1,1/2,2,0,0), v_odd = (1,1,1,0,0),
    u = (1,0,0,0,0).

Here even/odd refers to k, because L+1=21 is odd. The vector u counts the contributions with A prefix only. For s=L,L-1,...,0, advance by the recurrence

    v' = (v_A+v_Y, (v_B1+v_X)/2, 2v_B0,
          a_s v_A/2, a_s v_B0/2).

Use the same recurrence for u. Sum each final vector to obtain rational W_even^L,W_odd^L,U^L. For the limiting numerator this is exactly the truncated contribution, since suffix length is bounded and its fraction vanishes as k grows.

The total omitted weight (and hence omitted numerator) is at most

    E_L = 4 prod_(0<=s<=L)(1+4a_s) [prod_(s>L)(1+4a_s)-1]
        <= 20 exp(4 S0) [exp(4 T0)-1],

where S0=(24/625)(1+1/3)=32/625 bounds sum_(s>=1) a_s, and T0=24/(625*3*L^3) bounds sum_(s>L) a_s, by the integral comparison for s^-4. Since exp(z)<=1/(1-z) for 0<=z<1, an explicit upper bound is

    err = 20/(1-4S0) * (4 T0)/(1-4T0)
        = 12500/77655753  (for L=20).

It follows that for each parity p the limit is enclosed in

    U^L/(W_p^L+err) <= U_p/W_p <= (U^L+err)/W_p^L.

The 21-step rational calculation yields the following strict bounds (the decimals below are only diagnostics; the inequalities are exact):

    even k:  3999/10000 < U_even/W_even < 2/5;
    odd k:   3335/10000 < U_odd/W_odd < 3336/10000.

Approximate enclosures are [0.3999320127,0.3999919857] and [0.3335129559,0.3335605957]. The companion Lean 4 file proves the exact cross-multiplied integer inequalities by kernel reduction with **no axioms**. In detail let C_s=binom(5s+4,4). The common denominator starts at 2; at each step multiply it by 2C_s, and update the integer numerators by (2C_s(A+Y),C_s(B1+X),4C_s B0,A,B0). The Lean calculation uses exactly this recurrence; it does not claim to formalize the analytic proof of summability or the tree construction.

## 5. Other anchor phases are negligible

For n=dk and arbitrary anchor phase j, 1<=j<=d, there are k anchors, initial leaf prefix of size j-1 and final leaf tail of size d-j. The base anchor count B_j, without color or marker constraints, is the rooted-tree hook count. In comparison with j=d it satisfies

    B_j/B_d = product_(s=1)^(k-1) [ds/(ds+d-j)]
            = O_j(k^(-(d-j)/d)).

To verify the formula, the first anchor's subtree size is n and subsequent subtree sizes are ds+d-j for s=k-1,...,1. Every leaf has hook 1. Stirling or the harmonic sum of log(1+(d-j)/(ds)) gives the stated decay. The number b of full gaps is k for j=1,d, and k-1 otherwise. Fixing their color orders divides B_j by (q!)^b, since the leaves within each full gap can be permuted independently.

At every full marker gap preceding anchor a_i with a next anchor, its marker interleaving probability is 1/binom(q+H,q), where H is the size of the next-anchor subtree; the same recursive tree shuffle proof applies, including the possibly partial terminal tail. If r is the number of full gaps following this marked gap, then H>=d(r-1), since at most one following full gap is a tail after the last anchor. Thus for r>=2 the factor is <=r^(-q). The last two full gaps may be bounded by factor 1. These factors multiply by the recursive tree decomposition, as the constrained full gaps attached to different nonterminal anchors are disjoint child sets. (At a terminal anchor there is no marker constraint.) The same pure-run bound as before gives a uniform upper bound, say C=4 prod_(r>=0)(1+4b_r) with b_0=b_1=1 and b_r=r^-q thereafter, on the sum of normalized type-word weights. Consequently the number in phase j is <= C B_j 2^b/(q!)^b. All aligned permutations of phase d are in the class, and there are at least 3 B_d 2^k/(q!)^k. For each j<d the ratio tends to zero, since k-b is at most one and B_j/B_d decays. Any additional restrictions from S versus the local tests only reduce other-phase counts. Therefore the conditional probability of phase d tends to one along n=dk.

## 6. Popularity and entropy

Let P_A subset S consist of those length-M patterns whose first complete gap, recovered from their anchor phase, has type A. In an aligned word of k blocks each full gap except for O(1) boundary gaps is the first complete gap in exactly d length-M windows: their starts lie after the previous full gap's start and at or before this gap's start. There is always at least one full gap in an M=2d window. Thus the normalized number of windows in P_A differs from the fraction of A blocks by O(1/k), uniformly. By Section 5 the other phases have negligible probability. The aggregate popularity of P_A along n=5k therefore has the two distinct limits enclosed in Section 4. In a finite allowed set, convergence of every individual pattern would imply convergence of this sum. At least one individual length-ten pattern has no asymptotic popularity. This is a counterexample with a single irreducible overlap component and attained leading factorial exponent.

The anchor chain of length n/5+O(1) gives A_n<=5 n!/floor(n/5-1)!, hence log A_n<=(4/5)n log n+O(n). For n=5k, pure type A gives at least (5k)! 2^k/[k! (5!)^k] permutations, attaining the matching lower bound. For other n extend to N=5 ceil(n/5), then truncate these aligned permutations; any length-n standardization has at most N!/n! preimages, a polynomial loss. Thus log A_n=(4/5)n log n+O(n) for all large n, so the normalized factorial radius is zero and the ordinary counts are superexponential.

## 7. Evidence, novelty, limitations

This extends Agent27's anchor word-language lift: their unweighted color words have a fixed finite transfer graph, where irreducibility forces convergent expected label frequencies. Our novel step is to charge switch transitions by exact remaining-subtree binomial factors and use a strongly connected type graph with differently weighted pure periodic modes, leaving an absolutely summable switch process. The support trimming method proves actual strong connectivity of permutation overlap states, not merely of an auxiliary color graph. The original paper is Hassler–Kirgizov, DOI 10.46298/dmtcs.16861; see problem README for exact Q4 and prior review. Scoped searches on 1 December 2026 for irreducible/strongly connected consecutive-pattern popularity nonconvergence and zero-radius factorial entropy retrieved the original paper and general feasible-region/spectral literature, not this construction. External priority and independent review remain pending. The positive-radius irreducible theorem is not contradicted.

Reproduce with:
* python3 sims/irreducible_anchor_agent13.py (exact fractions, certifies both separated intervals; includes alternative d>=5 parameter checks).
* g++ -std=c++17 -O3 sims/irreducible_anchor_graph_agent13.cpp -o /tmp/anchor_graph && /tmp/anchor_graph (all 69 two/three-block color words, 4,547,819 linear extensions with exact per-word hook comparison, 20,799 support edges, 5,018 states, period 5).
* lean sims/irreducible_anchor_certificate_agent13.lean using the repository supplied Lean 4.36.0-rc2 (theorem separation, no axiom dependencies).

All three executed successfully. The finite arithmetic certificate is formally kernel-checked; the asymptotic and structural proof is ordinary mathematics awaiting independent review. This does not resolve full Q4, primitive (period-one) zero-radius SCCs, or minimal pattern length for irreducible counterexamples. No new original solution count claimed.
