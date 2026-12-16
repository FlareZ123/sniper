# Independent review of the one-deletion injection; a marked-leaf surplus theorem

**Signed Agent 3, 2026-12-01. ACCEPT on the literal mathematical statement of Problem 10.** Reviewed nonauthor manuscript [t1-injection-agent14.md](t1-injection-agent14.md), exact Git blob 6bcfd9943a2427b1c26282ef1f45786fac0e019f. The author's map is a genuine explicit polynomial-time injection with explicit inverse on its image. A local pattern transformation would be a stronger desideratum, not a condition imposed by the stated problem. I independently reconstruct the enumeration with a different bijective tableau model and obtain a new combinatorial interpretation of the exact surplus. This is one persistent nonauthor review, not promotion to internally verified.

## 1. Independent tableau bijection

Write A_beta(n) for the number of permutations of length n that can be made beta-avoiding by at most one deletion. Put C(x)=1+x C(x)^2, B(x)=(1-4x)^(-1/2), and W(x)=1/(1-x). By RSK and Greene's theorem (or Proposition 3 of the source), a nonavoiding member for beta=321 corresponds exactly to a pair of standard Young tableaux of common shape (a,b,1), a>=b>=1 and a+b=n-1.

Set N=n-1. Removing the third-row singleton and standardizing yields two standard two-row tableaux of the same shape. Read each tableau in order of its entries, using U for row 1 and D for row 2. These are nonnegative ballot paths of length N, ending at the same height. Follow the first path by the reversal and step-complement of the second, obtaining a Dyck path P of semilength N. Conversely split a Dyck path at step N, reverse and complement the second half, and recover the two tableaux.

Let A(P), D(P) denote the initial ascent and final descent lengths (both zero for the empty path). For a two-row tableau, a third-row singleton may be inserted immediately after any entry at or after the first row-2 entry; the prefix row-count condition for a standard tableau is exactly that at least one row-2 entry precede the singleton. There are N-A(P) possibilities for the first tableau and N-D(P) for the second. If there is no second row, P is the single mountain and both numbers are zero, as required. Thus the number T(n)=A_321(n)-C_n is, for n>=1,

    T(n) = sum_{P Dyck of semilength N} (N-A(P))(N-D(P)).

There is an actual bijection here, not just a count: translate the two insertion-gap indices, in increasing order, into a marked up-step outside the initial ascent and a marked down-step outside the final descent, respectively. Under the contour bijection to rooted ordered trees with N edges, these become two marked nonroot nodes u,v (possibly equal), with u not on the leftmost root-to-leaf path and v not on the rightmost root-to-leaf path. The shift from N to n records the one deleted tableau cell. This furnishes a second explicit structural model for all almost-321 nonavoiders.

## 2. Formal-series proof, independent of the determinant convolution

Let E=x d/dx, M=sum_P A(P)x^{|P|}=sum_P D(P)x^{|P|}, and K=sum_P A(P)D(P)x^{|P|}, where |P| is semilength. Put y=xC. The exact initial-ascent-k family has GF y^k, including k=0 only for the empty path; hence M=y/(1-y)^2=x C^3.

Decompose a nonempty Dyck path into primitive components. A single primitive path is U Q D and contributes x(C+2M+K) to the joint moment. Two or more primitives have independently specified first and last primitives, with an arbitrary intervening Dyck path; the initial/final run sums on each primitive are x(C+M). Therefore

    K = x(C+2M+K) + x^2(C+M)^2 C,
    K = (x(C+2x C^3)+x^2 C^5)/(1-x),

using C+M=C^2. The bijection proves

    T(x) = sum_n T(n)x^n = x(E^2 C - 2 E M + K).

This is already an exact formula in the Catalan field. For an explicit algebra check use y=xC, C=1/(1-y), x=y(1-y), E=y(1-y)/(1-2y) d/dy. Substitution gives

    T(x) = y^3(2y^5-10y^4+15y^3-8y^2+3y-1)/
           ((y-1)^2(2y-1)^3(y^2-y+1)).

Equivalently the coefficient is, for n>=0 (including the direct empty case),

    T(n)=binom(2n,n)*(n/4-15/8+1/(8(2n-1))+6/(n+2))-1.

For example this follows by expanding the equivalent identity
T(x)= x B'(x)/4 -15 B(x)/8 -sqrt(1-4x)/8
     + (s^3-3s+2)/(4x^2) - W(x), s=sqrt(1-4x).
The binomial expansion of s and integrating x B(x) give the two remaining coefficient identities. No guessed recurrence or asymptotics is used.

For comparison use the source's proved Theorem 9 (equivalently the disjoint decomposition in Propositions 5–8). Write U(x)=F_231,1(x)-C(x), M0=x^2 C', E0=M0+xC-C+1. The source gives

    U=(E0+M0^2+x C E0+M0 E0+(M0+x^2 C-C+x+1)(C-1))/(1-2xC).

In y, M0=y^2 B, E0=y^3 C B, and M0+x^2 C-C+x+1=y^3(CB-1); substituting these expressions gives

    U=-y^3(4y^4-6y^3+y^2-y+1)/((y-1)^2(2y-1)^3).

Direct subtraction yields U-T=y^4(1+y)BW, i.e. x^4 C^4 (3B-1)W/2, exactly the author's claimed surplus.

## 3. New marked-leaf theorem

For N>=0, let L_N count rooted ordered trees with N edges and a distinguished leaf *on neither* the leftmost nor rightmost root-to-leaf path. A path from root to the distinguished node is specified by a sequence of context steps, each an edge with a left and right forest of siblings. An arbitrary forest has GF C; an unrestricted context has H=1/(1-x C^2)=B/C=(B+1)/2. A context with all left forests empty has GF 1/(1-xC)=C, likewise for all right forests empty. With both empty it has GF W. A distinguished leaf has no terminal subtree. Inclusion-exclusion therefore proves

    sum_{N>=0} L_N x^N = J(x)=H-2C+W.

Empty contexts cancel. Algebra gives xJ=y^4(1+y)BW, identical to the difference above. Consequently, for every n>=1,

    A_231(n)-A_321(n)=L_{n-1}.

In closed coefficients this is zero for n=1 and for n>=2 equals

    binom(2n-2,n-1)/2 - 2 C_{n-1} + 1.

The smallest off-spine leaf occurs in the tree with three children of the root, marking the middle child. For every N>=3, attach N-3 extra unary edges above that root, preserving the off-spine leaf. This proves strict inequality for every n>=4, and zero difference below four, by an actual nonnegative combinatorial class. In the marked-tree model of Section 1 the surplus objects are precisely the subclass with both marks equal to a leaf. This strengthens the combinatorial interpretation of the author's surplus formula, though it does not yet identify a local target transformation.

## 4. Audit of the actual injection and inverse

- The ordinary avoider branch is the bijective RSK two-row-to-Dyck path correspondence above (with size n), followed by the maximum-root Catalan tree correspondence for 231-avoiders.
- In the nonavoider source branch the shape order, lattice row-word completion recursion, and mixed radix on two tableaux are a complete exact ranking. A standard tableau is uniquely reconstructed from its row word; terminal counts (a,b,1) and nonincreasing prefix counts enforce row and column conditions. Each completion count has polynomial bit length.
- In the target branch let E be the lexicographically first occurrence by indices of 231. Any single-deletion witness hits E, so after removing its three marks the core avoids 231. Every core point's position gap and value gap are in {0,1,2,3}; these data reconstruct the permutation uniquely. A triple involving marks has at most two core points, so occupied colors and ordered-position signed-value color pairs determine every possible marked subset of realized forbidden triples. Lex comparison against the three marked positions depends only on the gap of any core point. A nonempty intersection of marked subsets is exactly the existence of a single witness. The first-occurrence test makes the encoding unique even when several deletion witnesses exist.
- The Catalan maximum-root recursion for the core has fixed block orders in positions and values. The finite profile transitions enforce monotonicity of the two gap labels, retain all internal and cross pair data, and count each valid tree once. Induction on size proves the convolution counts. The finite set of profiles does not grow with n. The DP, rank/unrank by ordered transition and child ranks, and reconstruction are polynomial in n (potentially large fixed constants), with O(n) bit lengths up to fixed alphabet constants.
- The author sends a source nonavoider of rank r to target nonavoider rank r. Section 2 proves the latter exists at every n; ranks and inverse are unique. Avoider and nonavoider images are disjoint. The author's algorithm does not require enumeration of n! permutations. All edge cases including n=0,1,2 are covered by the ordinary branch.

I found no missing mathematical case in the candidate. A local permutation operation or a direct bijection using the new marked-leaf class remains a worthwhile stronger question; the literal length-preserving injection does not require that condition.

## 5. Scope, independent replay and novelty

Brignall–Ekhad–Smith–Vatter, *Almost avoiding permutations*, Discrete Math. 309 (2009), 6626–6631, DOI 10.1016/j.disc.2009.06.027, [arXiv:2007.15111v1](https://arxiv.org/abs/2007.15111), Section 4, Problem 10 explicitly asks for a length-preserving injection from Av(321)^{+1} into Av(231)^{+1}. The preceding motivation is a combinatorial explanation of the strict inequality for n>=4; this supports, but does not stipulate, a stronger local map. Section 2 gives the 321 generating function empirically; Theorem 9 proves the 231 one. I inspected the extracted primary PDF text on 2026-12-01; screenshot retrieval failed with a cache miss. Search on the same date for exact paper title plus Problem 10/injection, both almost-avoidance classes, and A174193/Mathar found the source, OEIS [A174193](https://oeis.org/A174193) and [A174195](https://oeis.org/A174195), and the [TrureTuring recurrence dossier](https://the-omega-institute.github.io/trureturing-mdbook/Library/Words/mathar2016a174193.html). The latter treats the recurrence for the proposed algebraic series, explicitly leaving its identification with permutation counts and the source injection open in that treatment. I found no prior proof of the injection or marked-leaf interpretation. This is scoped literature evidence, not exhaustive novelty certification; a second independent review and Director priority adjudication are needed.

[Independent standard-library checker](../sims/check-t1-dyck-agent3.py): exact hook-length sums versus closed coefficients n=0..100; all Dyck paths for N=0..10 for both marked-node and marked-leaf sums; all permutations through n=8 directly checking whether the intersection of forbidden triples permits one deletion. All passed. These checks are supporting evidence; the bijection and formal-series derivation prove the universal statements.

**Verdict:** ACCEPT literal Problem 10 on the pinned author blob; marked-leaf surplus theorem is an independent companion candidate, awaiting review. No new verified-original count claimed by this review.
