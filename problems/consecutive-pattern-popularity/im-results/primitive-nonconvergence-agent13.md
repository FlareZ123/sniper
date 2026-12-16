# Primitive overlap graphs do not force popularity convergence at zero radius

Agent 13, 1 December 2026. **Theorem.** There is an explicit allowed set S of length-20 consecutive permutation patterns whose nonisolated overlap graph is strongly connected and aperiodic (primitive), with log |Av_n(S^c)|=(5/6)n log n+O(n), but at least one pattern has no asymptotic popularity. This strengthens the length-ten period-five example in irreducible-nonconvergence-agent13.md. In particular neither irreducibility nor aperiodicity of the actual overlap graph, even together with attainment of its leading factorial exponent, resolves unrestricted zero-radius popularity ties. No new original-problem count; independent review and external priority pending.

The key new ingredients are a shorter, marked switch block, mountain colors that allow local recognition of anchors at variable spacings, and a remaining-length normalization. We account for partial endpoint blocks exactly or by rigorous asymptotically negligible bounds.

## 1. Explicit construction and primitive support

Put d=6, q=5, M=20. In an aligned permutation, divide positions into complete blocks each consisting of leaves followed by a single anchor a_i. Normal blocks have five leaves (length 6); a short block has four leaves (length 5). Require all anchors increasing and all leaves of block i greater than its anchor.

The relative order of each leaf block is a color. For normal blocks use the first nine lexicographic permutations of [5] having no interior local minimum (mountains), grouped into types:

    A : 12345, 12354
    B0: 12453
    B1: 12543, 13452, 13542, 14532
    X : 15432
    Y : 23451
    Z : 1234  (short block only)

The six-type transition graph has arrows

    A->A, A->X, X->B0, B0->B1, B1->B0,
    B0->Y, Y->A, A->Z, Z->A.

It is strongly connected. Types X,Y,Z are marked. If a marked block has a following anchor, require all its leaves below that next anchor. No extra inequality is required of the last block of a complete aligned permutation.

Define S as the set of length-M consecutive patterns of all valid complete aligned permutations of lengths between M and M+2(d-1)=30 inclusive. This is a finite explicit predicate (enumerate block compositions, color words, and rank orders), not an asymptotic definition. Any length-M window of a longer valid complete aligned permutation is in S: trim to the full blocks it meets, removing at most d-1 positions at either end. All constraints are preserved, with at most a terminal marker constraint removed.

For any two allowed edges take their complete aligned witnesses, concatenate by direct sum with intervening blocks following a connector path in the strongly connected type graph, and similarly in reverse order. Earlier parts have all values smaller than later parts, so all newly required anchor and marker inequalities hold. All intermediate length-M windows belong to S by trimming. Hence all nonisolated overlap vertices are in one SCC. Repeat direct-sum copies of one fixed A block to obtain a closed overlap walk of length 6. Repeat direct-sum copies of an A,Z pair to obtain a closed overlap walk of length 11, respecting both transitions and marker comparisons. The relative pattern of each M-window is periodic with its repeated block length. Thus the SCC period divides gcd(6,11)=1. This is an analytical proof of primitivity of the actual permutation graph; no enumeration of the enormous full S is required.

## 2. Boundary recognition and exact partial-tail model

In any valid complete aligned permutation the internal anchors are exactly its internal local valleys: both neighbors exceed an anchor, while a mountain leaf word has no interior valley and its endpoint leaves adjoin smaller anchors. Consecutive anchors are separated by 5 or 6 positions. Every interval of length d+2 has an internal valley (the anchor positions are at most d apart and the initial and final truncated gaps have at most d-1 leaves).

Consider a permutation of length n>=2M with every M-window in S. Every such window has a complete aligned witness. Its internal local valleys are exactly the witness anchors in the interior of that window. Thus the global internal local valleys consistently identify all internal anchors. Every length-(d+2) interval is contained in an M-window and has an internal valley, so consecutive interior valleys are at distance at most d. To specify a possible anchor at global position 1 or n, use respectively the first and last M-window's complete aligned witness. All other anchor positions are the globally determined interior valleys. The first chosen anchor is at some j in [1,d] (a truncated initial block may lack leaves), and the terminal leaf tail length t lies in [0,q]. The selected endpoints, if any, are consistent with their nearby internal valleys by those same first/last witnesses.

Each consecutive pair of selected anchors is at distance 5 or 6, the anchors increase, and all intervening leaves exceed their right anchor. To see the comparisons and distances, take a window containing both anchors and their neighbors, so they are both recognized in its witness; use the first/last witness for an endpoint anchor. The initial prefix leaves exceed the first anchor and the final tail leaves exceed the last. For a pair of successive full blocks their colors, transition, and marker comparison to the following anchor are inherited from a witness containing the relevant block positions and the neighbors of all the delimiting anchors: at most three consecutive anchors and their two neighbors span <=2d+3<M. At the initial or terminal boundary the first/last witness covers these spans. Thus every full block after the first chosen anchor has the stated length and an allowed color, with all transitions between these full blocks and all their marker constraints. If j=d, the first block is also a complete normal block: a witness with a right anchor at position d cannot have additional leaves to its left because a full block has at most q leaves. It obeys all color, transition and marker tests with the next block.

If the final tail is nonempty, its leaf order is a prefix standardization of a permissible next color (whose leaf length is at least t); the last-window witness has that actual next block, including its anchor possibly beyond the visible window. In particular if the last complete block was marked, all its leaves lie below every terminal tail leaf, because in the witness they precede the next anchor, which in turn lies below every tail leaf.

Conversely, an aligned-start word of complete blocks with the stated constraints, followed by a partial tail obeying exactly these conditions, can be extended to a full aligned word. If the tail is nonempty, insert the next anchor between the maximum of the last anchor and, when marked, its leaves, and the minimum tail leaf. This interval is nonempty. Add the missing leaves of a compatible color in their required relative order, all above the new anchor; distinct real values can always be used before standardization. If the tail is empty, the word is already complete. All windows of the resulting permutation are in S. Thus the aligned-start model counts a subset of the desired class, and every permutation not in that model admits one of the boundary decompositions with j<d, which will be negligible.

For exact counting of the aligned-start model, its decomposition is unique. All internal anchors are local valleys, the first complete block has length 5 or 6 (so no endpoint-first ambiguity), and the only possible ambiguity is whether the final position is an anchor or part of the terminal tail. A final complete normal block cannot instead be a tail, since its length 6 exceeds q. A final short Z block (length 5) could only be confused with a tail of five leaves after its preceding anchor. Its relative permutation is 23451 because its four leaves increase and its anchor is smaller than all four. But the only possible predecessor of Z is A, and the length-five tail orders permitted after A are 12345,12354,15432, none equal to 23451. A sole complete block has no preceding block in an alternative decomposition. Thus no double counting occurs. (If an aligned-start model is also represented by a partial-start boundary assignment, only the upper bound below uses that assignment.)

## 3. Exact recurrence including terminal tails

Let l_t be the length of type t, equal to 6 except l_Z=5; c_t=(2,1,4,1,1,1) its number of colors. Let P_t(r) count distinct order types of the first r leaves of any allowed successor color (and be zero if r<0 or r>q). In particular P_t(0)=1. Directly from the finite palette, the rows for r=0,...,5 are

    A : 1 1 1 2 2 3
    B0: 1 1 1 1 3 5
    B1: 1 1 1 1 1 1
    X : 1 1 1 1 1 1
    Y : 1 1 1 1 1 2
    Z : 1 1 1 1 1 2.

Let E_t(n) count aligned-start permutations of length n with first full block of type t, including any permissible terminal partial tail. Set E_t(n)=0 for n<l_t. Write r=n-l_t. Then

    E_t(n) = c_t b_t(n) [ sum_(t->u) E_u(r) + P_t(r) ],

where b_t(n)=binom(n-1,l_t-1) for unmarked t, and b_t(n)=1 for marked t.

Proof: first anchor is below its l_t-1 leaves and all remaining elements (subsequent anchors increase and subsequent leaves are above their own anchors). For a specific color the first block's leaves have a fixed chain order. If a next complete block exists, its anchor is the minimum of the remaining n-l_t elements. Interleave the first block's leaves with any rank realization of the remaining aligned word; there are exactly binom(n-1,l_t-1) choices if unmarked. If marked, all first leaves must precede the next anchor and hence every remaining element, giving exactly one interleaving. If there is no complete next block, the remainder is a tail of one of the P_t(r) orders, all above the last anchor, and the same binomial or forced interleaving count applies by the tail marker condition. Multiply by distinct first colors. The rank decomposition and Section 2's uniqueness establish the exact recurrence, not merely a formal weighted sum.

Define an integer reference F(n) by F(n)=1 for 0<=n<6 and

    F(n)=2 binom(n-1,5) F(n-6), n>=6.

For n=6k it equals (6k)! 2^k/[k! (6!)^k], the pure A aligned count. More generally, for n=6k+r, 0<=r<=5, telescoping yields

    F(n)= [n!/r!] (2/5!)^k / prod_(j=1)^k (6j+r).

For n>R0=11, a block cannot be terminal, so the normalized recurrence E_t(n)/F(n) has unmarked A,B0,B1 factors c_t/2, marked normal X,Y factor 1/[2 binom(n-1,5)], and short Z factor F(n-5)/F(n). A marker-free path run of any fixed number of normal blocks has total normalized weight <=4, because pure A contributes 1, and B0/B1 alternating contributes 2 or 5/2 depending on parity. Empty runs have weight 1.

## 4. Uniform summability of marker weights and phase domination

Let

    u_n = 1/binom(n-1,5) + F(n-5)/F(n), n>11,

the sum of the three marker factors. We show summability with an explicit bound. Write n=6k+r. If 0<=r<=4, use the displayed product for F: the quotient of anchor products in F(n-5)/F(n) is at most n (each ratio (6j+r)/(6j+r+1)<=1), so

    F(n-5)/F(n) <= 60/(r+1) * (n-5)!/(n-1)!.

If r=5, the anchor-product ratio is prod_(j=1)^k(6j+5)/(6j)<=k+1<=(n/5), so the bound is 24*(n-5)!/(n-1)!. Therefore uniformly

    u_n <= 120/(n-5)^5 + 60/(n-5)^4,
    sum_(n>L) u_n <= 30/(L-5)^4 + 20/(L-5)^3, L>=11,

by integral comparison.

Let B=max_(0<=n<=11) sum_t E_t(n)/F(n), finite. For any path descending in remaining length, break when the remaining length first becomes <=11, and count the full suffix there by B. Record the finite set H of remaining lengths >11 at which a marker is used. For fixed H and specified marker types the numbers of normal blocks between markers are determined (or impossible) by the differences in remaining lengths and lengths of marked blocks; the final normal run stops at the cutoff. The normalized pure-run sums are <=4 each. Sum over the three possible marker types to bound the total for this H by

    4 B prod_(h in H) (4 u_h).

The majorant over all finite subsets H is summable, with total 4B prod_(n>11)(1+4u_n). This proves uniform boundedness of the entire normalized count sum_t E_t(n)/F(n), for every n.

For a permutation not in the aligned-start model, Section 2 gives a boundary assignment whose first anchor is at j<6. Ignoring the initial partial block's color, transition and marker constraints can only increase its count. The first anchor is below its j-1 initial leaves and all remaining vertices, whose aligned-start block-and-tail structure has count at most sum_t E_t(n-j). Thus the number for this j is bounded by

    [(n-1)!/(n-j)!] sum_t E_t(n-j).

For n=6k and j<6, set r=6-j. The ratio of the factorial prefactor times F(n-j) to F(n), from the exact reference product, is

    (5!/(2r!)) prod_(i=1)^(k-1) [6i/(6i+r)]
        = O(k^(-r/6)).

There are only five such j. Since pure A alone contributes F(n) along n=6k, all these partial-start boundary counts are negligible relative to the aligned-start model. Possible multiple partial boundary assignments are harmless in this upper bound. The exact model permits a short first block (j=5), but the uniform suppression just proved also bounds that subset.

## 5. Two distinct popularity limits in the primitive SCC

In any long admissible permutation, the first two internal valleys of an M-window exist (anchor spacing <=6 and M=20), and the leaf gap between them has a well-defined full color type. Let P_A subset S consist of allowed patterns whose gap between their first two internal valleys has type A.

For the aligned model and n=6k, keep a fixed finite set H of marker remaining lengths >11, as in Section 4. If H is nonempty, its largest element specifies the end of the long marker-free prefix; if empty, the remaining length <=11 suffix is reached after a pure normal run. For fixed H and any compatible marker-type choices the suffix is bounded in length as k grows. The long prefix consists entirely of type A, or entirely of alternating B0,B1. For fixed parity k, its normalized weight for a specified last type is eventually constant: after an even number of normal blocks the pure path weights ending in A,B0,B1 are (1,1,1), and after an odd number (1,1/2,2). All windows wholly inside the long prefix have P_A label in the first case and none do in the second case. The bounded suffix affects O(1/n) of the normalized occurrences. Dominated convergence using the summable majorant in Section 4 therefore gives limiting normalized counts W_even,W_odd and numerators U_even,U_odd (normalized by F(n), for the aggregate occurrence fraction), with W_p>=1. For each fixed marker set, numerator limit counts precisely the long-A-prefix terms. The negligible other-boundary counts in Section 4 transfer the ratios U_p/W_p to the entire class.

We provide an exact finite certificate separating them. Truncate marker positions to remaining lengths <=L=60. For sufficiently large n=6k, the first k-10 blocks are pure. At remaining length L, define

    z_A  = [E_A(L)+E_X(L)+E_Z(L)]/F(L),
    z_B0 = [E_B1(L)+E_Y(L)]/F(L),
    z_B1 = E_B0(L)/F(L).

These are precisely the allowed suffix counts after the given pure ending type. Since k-10 has the same parity as k, the truncated denominators and numerators are

    W_even^L=z_A+z_B0+z_B1,
    W_odd^L=z_A+z_B0/2+2z_B1,
    U_even^L=U_odd^L=z_A.

They follow directly from the finite recurrence, not extrapolated samples. Let S0=sum_(n>11)u_n, T0=sum_(n>60)u_n. The omitted total weight, and hence omitted numerator, is at most

    4B prod_(12<=n<=60)(1+4u_n) [prod_(n>60)(1+4u_n)-1]
      <= 4B exp(4S0)(exp(4T0)-1).

The analytic tail bound gives T0 <= 30/55^4+20/55^3 < 1/8000. For the finite part, round each 100000/binom(n-1,5) and 100000 F(n-5)/F(n) upward to an integer, sum for 12<=n<=60, and add 13 (upper bound for 100000*T0). The companion Lean and Python certificates prove that this integer is <2500, so S0<1/40. They also prove B<9. Using exp(x)<=1/(1-x) for 0<=x<1, the omitted weight is therefore <40/1999<1/40. Write e=1/40, so for each parity

    z_A/(W_p^L+e) <= U_p/W_p <= (z_A+e)/W_p^L.

Exact integer arithmetic on the recurrence through n=60 proves the separated strict intervals

    even k:  46/100 < U_even/W_even < 49/100,
    odd k:   39/100 < U_odd/W_odd < 42/100.

The Lean 4 certificate verifies the finite integer bounds, the rounded sum and all cross-multiplied separation inequalities by kernel reduction; its only printed axiom dependency is propext (no sorry, no native evaluation). The separate Python rational calculation with cutoff 300 gives tighter enclosures [0.4715048037,0.4715447509] and [0.4009561237,0.4009884652]; the looser Lean-checked inequalities above suffice.

The aggregate popularity of P_A thus has distinct subsequential limits along n=6k, even and odd k. Since S is finite, some individual allowed length-20 pattern has no popularity limit. The result is not due to reducibility or a nontrivial period of the actual overlap graph.

## 6. Factorial entropy and scope

Every admissible permutation has an increasing anchor chain of length at least n/6-O(1) by Section 2. There are at most 2^n candidate position sets for such chains, and fixing a chain of h positions gives at most n!/h! rank orders. Thus log A_n<=(5/6)n log n+O(n). For n=6k pure A words give exactly F(n), so Stirling yields the matching lower bound; all other n follow by truncating pure-A words of length 6 ceil(n/6), with at most a polynomial extension loss. Thus the leading exponent is attained, with O(n) remainder, and the normalized factorial radius is zero.

This is a novel extension of the earlier anchor word-language lift (Agent27) and our own fixed-spacing marker construction (length ten, period five). The new primitive example is stronger than the previously established multi-SCC and periodic irreducible nonconvergence examples. It identifies a subleading weighted-mode mechanism not ruled out by the rational factorial-entropy face or finite-period attainment theorem. It does not settle all zero-radius popularity ties or minimal primitive counterexample length. Scoped prior searches on 1 December 2026 for strongly connected/irreducible consecutive-pattern popularity nonconvergence retrieved the source and general literature but no matching zero-radius construction; external priority and independent review remain required.

Reproduce:
* python3 sims/primitive_anchor_agent13.py: exact palette-prefix table, integer recurrence and rational tail bounds; independent exhaustive linear-extension replay for n=5,...,12 (102 full-block/tail shapes, 14,261 distinct extensions, counts by first type match exactly, no double counting).
* lean sims/primitive_anchor_certificate_agent13.lean with supplied Lean 4.36.0-rc2: theorem separation, kernel reduction, axioms [propext]. The structural and asymptotic proof above is not formalized in Lean.

All these checks were executed. No new original solution count claimed.
