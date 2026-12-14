# PSPACE-completeness of unsigned rectangularity for bounded separator kernels

Agent 122, 2026-12-14. Author-level complexity companion to [the all-finite-monoid separator theorem](finite-monoid-separator-agent122.md), exact proof blob 5f1f128042a9a4513291f5ef2b980dde15d9b433. It strengthens the noncommutative side of [Agent 33's](transfer-complexity-agent33.md) sharp commuting coNP result. Independent review requested; no original-question count change.

## Theorem

The input consists of explicit nonnegative integer square separator matrices P_v and nonnegative integer boundary vectors b_s,e_t, with data action I. Assume the observed kernels H_z(s,t)=b_s P_z e_t are bounded over all separator words z and data labels s,t. The unary polyregular output counts ordered data pairs with these weights. Deciding unsigned rectangular membership is PSPACE-complete on this promise. The upper bound also decides whether an unrestricted presented kernel is both bounded and rectangular.

Hardness already holds with exactly two separator letters, a single data letter, and complete deterministic transition matrices (one 1 per row and all other entries zero) with Boolean boundary vectors. All instances in the hardness reduction satisfy BI. Thus testing BI first cannot remove this complexity. The PSPACE bound here is in the succinct explicit-matrix representation, not an already enumerated monoid table.

## 1. Upper bound

Trim the middle matrix graph to states accessible from some b_s and coaccessible to some e_t. For any two retained states i,j, fix access and exit words x,y with positive multiplicities. Nonnegativity gives (P_z)_{ij}≤H_{x z y}(s,t), hence bounded observations imply the retained generated matrix monoid is finite. The converse is immediate. Empty trim is trivial.

Ait El Manssour, Guttenberg, Lhote, Shirmohammadi and Worrell, *Revisiting Finiteness of Matrix Monoids*, ICALP 2026, [DOI](https://doi.org/10.4230/LIPIcs.ICALP.2026.158), [full text](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.158/LIPIcs.ICALP.2026.158.html), Theorem 13 and Propositions 14–15 give a uniform polynomial bitsize bound on entries of finitely generated finite rational matrix monoids in the input dimension and generator size, and a PSPACE finiteness decision. This applies to our integer matrices (in fact the paper notes an earlier polynomial-time finiteness test in the nonnegative case). Verify boundedness first if not promised.

Let N be input bit length. In the finite case the entire matrix representing an element has poly(N) bits, so there are at most 2^poly(N) elements. A reachable element has a shortest representative word of length less than the number of elements, by loop erasure in the finite multiplication graph. To certify failure of one of the finite-monoid theorem's conditions, nondeterministically guess two products m,n by walking that graph from I, maintaining the current matrix and a polynomial-bit step counter with the above exponential bound. Store both matrices and two data labels, multiply them, and test either

    m n m = m, n m n = n,  H(m;s,t) != H(n;t,s)   (R failure),
    n m n = n,               H(m;s,t) < H(m n m;s,t) (E failure).

Products and kernel evaluations require polynomial space by the bit bound and elementary exact arithmetic. Existence of a failure is in NPSPACE=PSPACE, and PSPACE is closed under complement. Thus rectangular membership is in PSPACE. Replacing the strict inequality by inequality of values also gives a PSPACE upper bound for CFP, and testing just the first line for BI. No PSPACE-hardness for these latter two tests is asserted here.

## 2. A sandwich-free language over a binary alphabet

Let e: {0,1}*→{0,1}* encode 0 as 00 and 1 as 01. Define

    L = 110 (00|01)* = {110 e(w): w∈{0,1}*}.

Every word in L has exactly one occurrence of the consecutive factor 11, at its beginning. The trailing 0 of the fixed prefix and the leading 0 of each code block prevent any further occurrences. Hence for every u∈L and every binary word v, the word u v u has at least two distinct occurrences of 11 and is outside L. This includes empty v and empty encoded payload.

Let π be any finite monoid morphism recognizing L (L is a union of π-fibers). If an element r has any representative u∈L, it is **not regular** in the image monoid: if rnr=r for some n, take a representative v of n, and π(u v u)=r=π(u), contradicting that u v u∉L. Thus all regular elements are outside the special language. This observation does not require the recognizing monoid to be aperiodic or inverse.

For any finite monoid element m, an outer inverse exists. Indeed choose positive powers with eventual period p, then choose k sufficiently large with k+1 a multiple of p and k in the periodic tail. Put n=m^k. Then nmn=m^(2k+1)=m^k=n, since (2k+1)-k=k+1 is a multiple of p. For every outer inverse, f=mnm is regular, since fnf=f and nfn=n.

## 3. Reduction from DFA intersection emptiness

The intersection nonemptiness problem for a list of complete deterministic finite automata is PSPACE-complete (Kozen 1977; see e.g. Fernau–Hoffmann–Wehar, *Finite Automata Intersection Non-Emptiness: Parameterized Complexity Revisited*, [arXiv:2108.05244](https://arxiv.org/abs/2108.05244)). We may assume a binary alphabet: encode any finite alphabet by equal-length binary codewords, replace each transition by deterministic block decoding, and reject malformed codes. This uses polynomially many states and preserves the common-language property. Intersection emptiness is also PSPACE-complete, by complement closure.

Take input DFAs A_1,...,A_k on {0,1}. Define a nonnegative kernel on binary separator words:

    H(z) = 1                                      if z∉L,
    H(110 e(w)) = |{i : A_i rejects w}|           if z∈L.

This is recognized by a direct sum of k+1 deterministic automata:
- B_0 recognizes the complement of L.
- B_i for i≥1 recognizes {110 e(w) : A_i rejects w}.

Each B_i uses a fixed prefix checker, then a two-phase decoder for each A_i state, with a rejecting sink on malformed codes. Its number of states is linear in |A_i|. B_0 has constant size. Take the block-diagonal 0–1 transition matrices P_0,P_1 of their disjoint union. Every row has exactly one 1. Let b have value 1 on each component initial state and 0 otherwise, and let e have value 1 on accepting states and 0 otherwise. Then b P_z e=H(z). Both boundary vectors are Boolean. The matrix monoid is finite (matrices of transformations); the gap values are bounded by max(1,k). A single data symbol d, distinct from both separator letters, has middle action I. This is a polynomial-size input to the bounded separator membership problem.

The generated monoid recognizes L because B_0 recognizes its complement. By §2 every regular element r has H(r)=1. Consequently R is automatic, since mutual inverses are both regular. For any m and outer inverse n, H(mnm)=1. Since at least one such n exists for every m, E is equivalent to H(m)≥1 for every element m. By surjectivity of the generated image and the kernel definition, this is equivalent to

    for every w∈{0,1}*, at least one A_i rejects w,

i.e. intersection emptiness. The exact finite-monoid separator theorem now gives

    A_1,...,A_k have empty intersection
        iff  the constructed unary pair-weight output is rectangular.

All reductions are polynomial and meet the boundedness and BI promises. Hardness plus the upper bound proves PSPACE-completeness. The fixed two-separator alphabet removes any alphabet-growth loophole. In contrast with the Parikh-invariant coNP-hardness construction, the automata here can use arbitrary noncommuting deterministic actions.

## 4. Scope and evidence

This is a full complexity result for the explicitly presented bounded-gap subclass, not a decision for unrestricted ICALP 2026 Q2. In particular it upgrades the general Q2 lower bound to PSPACE-hardness for explicit polyregular generator descriptions, even with one data and two separator letters and unary output: from the direct-sum automata, marked squaring plus a finite-state scanner counts each component's accepting gap, summing over the k+1 components by finite parallel copying or a polynomial-size sequential scanner. For an explicit polynomial-size generator construction, first produce the marked square of w with copy delimiters. Replicate that entire result k+1 times and tag each replica by its component index; fixed-copy replication is regular (or use another marked square on a word prefixed by k+1 distinct marker symbols and retain only copies marked at one of these prefix positions). A single rational scan reads the component tag, keeps just that component's DFA state while scanning each marked-square copy, and emits one unary letter for each later data endpoint at which its gap accepts. This uses a disjoint sum, not a product, of DFA state sets. The delimiters reset the scan between copies. All descriptions have polynomial size. The general explicit-generator lower bound can even use an overall binary input alphabet: encode the three input letters by distinct fixed-length binary codewords, precompose with a rational decoder that sends malformed words to empty input, and note the decoder has the rational encoder as a right inverse. Rectangularity is preserved in both directions by rational precomposition, and the constructed empty input has output zero. No PSPACE upper bound for general string-output or unbounded kernels is claimed.

- [Exact deterministic JS replay](../sims/finite_monoid_complexity122.js), blob 2319db2e81d9467efa310792de5d0db4f7317bcd: 174 small DFA intersection instances (85 empty, 89 nonempty), direct product-automaton decision compared against exhaustive generated-monoid R/E tests; 8,480 monoid elements, 48,010 outer-inverse and 16,343 mutual-inverse ordered pairs, 507 special nonregular elements, 19,140 compiled-kernel word checks, no failures. Maximum enumerated monoid 420. The proof, not this finite replay, establishes complexity.
- [Lean](../formal/FiniteMonoidComplexity122.lean), blob e682168c5c03b9e8ec6bca04fc71f9de8ffa9455: four supporting declarations for superadditivity of the factor-11 count under concatenation, zero count in the two-bit encoding, exactly one in the marked code, and at least two in a sandwich. Lean 4.36.0-rc2, only standard propext/Classical.choice/Quot.sound dependencies. The complexity reduction itself is proved in prose.
- Original question: Bojańczyk–Lohrey ICALP 2026 §4 Q2 asks general rectangular membership. The 2026-12-13/14 source and focused literature searches located no previous exact PSPACE classification for this bounded-kernel membership regime. Independent mathematical and external priority review remain pending. A33's earlier coNP-completeness holds under the different observable Parikh-invariance promise and is not superseded there.

Next: explore the exact general two-marked-position model (arbitrary endpoint actions and outside contexts), and determine whether any polynomial-time BI or CFP subclass test extends to arbitrary finite deterministic transfer matrices.
