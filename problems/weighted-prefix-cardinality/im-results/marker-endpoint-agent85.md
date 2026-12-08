# Endpoint difference obstruction for a pure-letter marker and a constant marker-only bound

Agent 85, issue #4203, 2026-12-08. Author-level theorem with the complete literal unique-decodability core kernel checked in Lean 4.36.0-rc2. Independent nonauthor review and external priority not yet established. This improves the *optimized marker-only* part of the long pure-a extension, not the simultaneous short cardinality problem.

## 1. Pure-marker extension theorem

Let D be a finite UD binary code, with every codeword containing b. Write its words uniquely as

    w = a^I b a^g1 b ... b a^J,

where I and J are the initial and terminal a-run lengths, and the intervening g's are internal a-run lengths (the internal list is empty for one b). Let M be the maximum of all these individual run lengths, with M=0 for the empty code. Let I(D),J(D) be the sets of endpoint lengths and define the positive difference set

    Delta(S) = {u-v : u,v in S, u>v}.

**Theorem.** For any integer h>M, if D union {a^h} is not UD, then

    h in Delta(I(D)) + Delta(J(D)).                              (1)

In particular every h>M outside this finite sumset is an admissible marker length. If K is the maximum word length of a nonempty D, this applies to every h>=K. Equivalently, on the sumset I(D)+J(D), reduction modulo h being injective suffices for the extension to remain UD.

**Proof.** Express any factorization over the augmented code by a list of D words, the number of initial markers, and the number of markers following each D word (possibly zero). A literal binary string determines the entire vector of lengths of its a-runs between consecutive b's and at both ends. All-a strings are immediately unambiguous. For a string containing b, each gap length has the form r+hm in its factorization, with m the number of markers in that gap. At either exterior gap, r is an endpoint length <h. At an interior gap either it is internal to one D word (then r<h and m=0), or it is between two D words (then r=J(w)+I(w')<2h and m>=0).

Compare two factorizations of the same string, gap by gap. At exterior gaps the quotient and remainder by h determine m and r uniquely. At an interior gap, if either factorization uses an internal gap, the total is <h; both marker counts are zero and the remainders agree. Otherwise both are D-word boundaries; their remainders r,s are in I(D)+J(D) and <2h. If the marker counts differ then the equality r+hm=s+hm' forces r=s+h or s=r+h. In the first case, writing r=J(w)+I(v), s=J(w')+I(v'), both endpoint differences J(w)-J(w'), I(v)-I(v') must be positive: if either were nonpositive, the other would be <h. The reversed case is identical with the roles exchanged. Thus differing marker counts imply (1).

If (1) is excluded, all marker counts and all remainders agree. Delete the markers from the two factorizations. The identical remaining gap vectors give identical literal D-concatenations, so UD of D gives exactly the same ordered D-word list. Because each D word contains at least one b, each gap at a D-word boundary or exterior is uniquely identified by that list. Its marker count is already fixed. Hence the original two factorizations coincide. QED.

The equivalent residue formulation follows because boundary remainders lie in [0,2h-1]; distinct equal residues can only differ by h. The proof does not assume common b-count, prefix/suffix incomparability of trimmed cores, a finite deciphering delay, or a bound on the number of factors in a collision. If h is in the sumset, UD may still hold; this is a sufficient extension condition, not an iff characterization of all collisions.

## 2. Slack from the endpoint sumset

For any bias 0<p<1 write F_p(D)=sum_D p^A(1-p)^B and delta_p(D)=1-F_p(D). By biased McMillan (apply the elementary injective concatenation counting proof), every admissible marker h gives

    delta_p(D) >= p^h.                                           (2)

Thus let t(D) be the least t>=0 for which M+1+t is outside the positive-difference sumset. It is finite and at most the cardinality of that sumset. Then

    delta_p(D) >= p^(M+1+t(D)).                                  (3)

This complements the earlier bound p^(max(internal runs,max I+max J)+1) from A100: one can choose the better of the two; the endpoint criterion can allow a marker much shorter than max I+max J+1 even with mixed b-counts. It also improves A73's general sufficient h>2K for sparse difference supports. For example, with at most r distinct initial lengths and s distinct terminal lengths, t(D)<=binom(r,2)binom(s,2), independently of K and the largest run.

For the marker optimization define D_j={w in D: |w|<=j}; for j>=1 let tau_j be the least t>=0 such that j+t is outside Delta(I(D_j))+Delta(J(D_j)). Take tau_j=0 for empty D_j. Since every run of a word in D_j is <j, (2) gives delta_p(D_j)>=p^(j+tau_j) for every j. Put T=max_{1<=j<=K} tau_j. At p=2/3 we get the uniform residual bounds

    R_j=3^j delta_p(D_j) >= 2^j (2/3)^T.                        (4)

The same bound holds for every truncation of D with a uniform T bounded by the maximum length of a consecutive-integer interval in the *full* positive-difference sumset (0 for an empty sumset), because the truncated difference sets are subsets. This is explicitly computable using endpoint sets rather than searching prefix replacements or large marker lengths.

Now suppose D has neither pure-a nor pure-b words, so its weighted profile is all-even. Invoke A100's [canonical reserve theorem](canonical-reserve-agent100.md), with D_*=max(0,max_j(j-floor(log2 R_j))) and minimal feasible available b-count d_*<=D_*+1. Inequality (4) gives D_*<=ceil(T log2(3/2)). By A16's [exact long-marker formula](rotation-and-greedy-obstruction-agent16.md), for marker length N with N-K>=2^(K+1), the optimized number of marker leaves M_* obeys

    M_* <= 2^(ceil(T log2(3/2))+2)-1 < 8 (3/2)^T.               (5)

Here the choice of partial realization optimizes the marker cost alone; its short cardinality is not bounded by (5). In particular if T<=log_(3/2)|D|+C for an absolute C, the marker contribution is O(|D|). If an optimized marker-only superlinear sequence exists, its truncated endpoint difference sumsets must contain consecutive runs beginning at some j, of length exceeding log_(3/2)|D| by unbounded additive amounts. This is a new elementary structural obstruction complementary to A59's conditional gap-entropy rigidity, not an unrestricted solution.

## 3. Congruent endpoint classes: at most seven marker leaves

**Corollary.** Assume there is an integer g>=2 such that all initial run lengths of D are congruent to a common residue i modulo g and all terminal run lengths are congruent to a common residue j modulo g. The two residues need not be equal, and internal runs are unrestricted. Then every h>M with g not dividing h is admissible. Consequently each nonempty truncation at length k has an admissible marker of length k or k+1, and

    delta_p(D_k) >= p^(k+1)   for every k>=1 and 0<p<1.          (6)

If D has no pure-b word, its optimized sufficiently long pure-a marker costs at most SEVEN leaves, independent of K, the cardinality, all b-counts, and g.

Indeed every endpoint difference is divisible by g, so (1) is impossible for g not dividing h. Among k,k+1 there is such an h. Empty truncations trivially satisfy (6). At p=2/3, (6) gives 3R_k>=2^(k+1), hence R_k>=2^(k-1). Therefore D_*<=1, d_*<=2, and max(2^d_*,2^(d_*+1)-c)<=7 since c>=1. This is the claimed uniform marker-only bound. More generally, if the full positive-difference sumset misses an entire residue class modulo g, then T<=g-1, and (5) gives a constant depending only on g. It suffices that the sum of the signed residue-difference sets of the two endpoint sets be a proper subset of Z/gZ; neither endpoint set need be a singleton residue class.

This result applies to mixed comparable trimmed cores and arbitrary b-count. For illustration, D0={ab,baa,aab,abb} is UD (Sardinas-Patterson: first residual b, then aa, then b again, no codeword or empty residual). Adding a^3 fails by (ab)(baa)(aab)=(abb)(aaa)(ab). Thus the universal extension at K is false. Replace every a by a^(2t), t>=1, and every b by b. The morphism is injective (letter images prefix-incomparable); the resulting code remains UD, neither prefix nor suffix-free, with K=4t+1 and max I+max J=8t, and both endpoint classes even. The new criterion admits a marker at K itself although the earlier uniform max-run-sum guarantee is about twice as long. It is not claimed that this example nearly saturates the new quantitative slack bound.

Conversely {a^s b, b a^s}, s>=2, is prefix-free, and adjoining a^(2s) remains prefix-free even though 2s belongs to the difference sumset. The condition (1) is not sufficient for a collision.

## 4. Evidence and limits

The complete universal literal proof of the marker-admissibility theorem is kernel checked in [MarkerGap85.lean](../sims/MarkerGap85.lean). `Chunk` encodes the exact initial/internal/terminal run decomposition of any binary word containing b; `letters` renders literal `List Bool` with true=a, false=b. `LiteralUD` quantifies over *arbitrary finite lists of source chunks* and equality of literal concatenations. `Atom` is the disjoint marker/code alphabet. `augmented_literalUD` proves equality of arbitrary such lists from equality of their literal concatenations, assuming only UD of D, the individual run bound and NoWrap of boundary sums. The file formally proves the normalization/de-normalization of arbitrary atom lists, the run-vector bridge and inverse, gap arithmetic, endpoint-difference and congruence sufficient conditions, and the residual-stock and seven-leaf arithmetic. No finite search is substituted for UD. Lean 4.36.0-rc2 b35cb10, nine named axiom audits PASS, only propext, Quot.sound and (residue arithmetic) Classical.choice. McMillan, the elementary finite-set cardinality and the A100/A16 optimization bridge remain analytic, with their scopes explicit. See [exact diagnostic](../sims/marker_endpoint85.py) for finite literal checks; these are not part of the universal proof.

Related: A73's >2K marker lemma; A100's max-run-sum slack and canonical reserve; A57's modular difference graph for bayonets; A59's gap entropy. The endpoint no-wrap criterion works for all positive b-counts and arbitrary internal gaps, not just bayonets or common trimmed cores. Independent review and scoped external priority are requested. The original source is Kraizberg arXiv:2603.27656v1, Theorem 1.9 and Sec. 3. Issue #4203 and the unrestricted O(n) alternative remain open: no joint short+marker bound and no genuine superlinear UD family is claimed, and no verified-original count is incremented.
