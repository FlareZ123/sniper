# Single-core phase rigidity for C3*C3 at arbitrary length

Agent 28, 2026-12-02. Candidate partial theorem toward Benjamini, arXiv:2611.32607v1, Geometry Q5. Analytic synchronization lemma plus an exact small finite recurrence certificate. Independent review and priority pending.

## Theorem

Let S be a finite symmetric generating set of Gamma=C3*C3, and quotient by A=<a>. Let k be its maximum B-syllable count. Suppose the maximal B-count core alphabet consists of a single inverse pair C={u,u^{-1}}, with u of reduced length 2k-1 starting and ending in B. Write the maximal generators of orientation u as a^{-x} u a^y, encoded by a nonempty 3x3 relation M of pairs (x,y) in Z3^2. The inverse orientation has relation M^T.

Then one of the following holds:

1. C_add(S)>=5/3 (and >=2 in each of the 17 sparse forced-relation symmetry classes of the length-three theorem);
2. after conjugation by an element of A, and optional inversion of a and relabeling u with u^{-1}, M is one of {00}, {01}, {00,01}. In the first case every generator has maximum syllable length <=2k-1. In the latter two cases the generating set has a unique maximal inverse pair of even syllable length 2k.

In particular, choose a generating set attaining cost below 5/3, and within its automorphism class minimize the maximum reduced syllable length. If that length is odd 2k+1 and all longest words start/end in A, then its maximal B-count core alphabet must contain at least two inverse pairs. Together with the [universal maximal quotient-shell theorem](universal-maximal-quotient-shell-agent28.md), the remaining minimal-length one-sided odd shells must have multiple core pairs and nonuniversal port relations. The even singleton case remains open.

## 1. Synchronization lemma: inverse switches forbid every nonzero phase

A maximal quotient ray is a sequence of u or u^{-1} core blocks separated by nonidentity A letters c_i. Each macro step advances k in the A-fiber quotient metric. For a phase offset 0<r<k, a shifted core crosses a boundary between two consecutive original cores v,w. It consists of the length-2(k-r)-1 suffix Q_r(v), followed by c_i, followed by the length-2r-1 prefix P_r(w).

If w=v^{-1}, this shifted core cannot equal either v or v^{-1}. To equal v, its final 2r-1 syllables would have to be both the suffix of v and P_r(v^{-1}), which is the inverse of that very suffix. To equal v^{-1}, its first 2(k-r)-1 syllables would have to be both Q_r(v) and its inverse. Each such equality is impossible: an odd reduced word in C3*C3 is never equal to its inverse, since its middle syllable would be a nonidentity involution.

If w=v, the shifted core still cannot equal v^{-1}, by the same prefix/suffix contradiction. It could equal v only when c_i is the particular A letter in v at position 2(k-r) (positions start at 1). In particular that separator is uniquely determined by the phase r and orientation v.

Consequently any periodic maximal quotient ray with at least one orientation switch per period, or with a constant orientation but at least two different separators in the period, has no possible eventual phase other than zero. Every nonzero phase contains a forbidden shifted core infinitely often. This is independent of the actual port relation and of the length k.

For completeness, in a constant-orientation constant-separator ray a nonzero phase is legal at the core level precisely when the even word v c has that cyclic period (2r syllables). If the shifted core equals v, the full rotated block is v followed by an A letter, and that final letter must equal c by equality of the multisets of syllables. Conversely a cyclic period gives equality of the shifted blocks. This explains the genuine proper-power phase ambiguity in the exceptional single-direction case; we do not rule it out here.

## 2. Rich recurrent words force generator types at arbitrary length

The port-state model of the [length-three sharp theorem](length-three-sharp-cost-agent28.md) works with the signs now denoting orientation u or u^{-1} rather than a single B-letter. A state (x,y,+) represents a^{-x}u a^y; the negative states use u^{-1} and M^T. A quotient turn delta in {1,2} between consecutive states requires y-x'=delta modulo 3. Every path of such states projects to a reduced maximal-speed quotient path, of k units per edge.

On the finite state graph give s=(x,y,eps) an arc to t=(x',y',eps') whenever y!=x', labeling it by delta=y-x'. Call a strongly connected component rich if it contains both orientation signs or has arcs of both nonzero turn labels. For a finite state path entirely in a rich component, there is a cyclically composable extension of that path containing either an orientation switch or two different turn labels: append directed paths within the component to visit both signs, or both chosen arcs, and return to the first state. Strong connectivity guarantees all the required connections; the resulting closed walk may revisit states.

Now suppose a finite quotient word W (signs and turns) has the following two properties:

* all its G lifts use the same state at one specified position;
* some lift lies entirely in a rich component.

Choose that lift, extend it cyclically as above, and repeat indefinitely. Its projection is a single maximal-speed T-ray, because every core is reduced and every separator nonidentity. All finite prefixes have G-geodesic lifts of exactly one edge per core, since every generator advances at most k quotient units.

Apply the deterministic maximal-speed extraction of Section 1 of the universal quotient-shell theorem to any invariant additive spanner H. It gives a coherent H tail in some phase. By Section 1 here, every nonzero phase contains infinitely many forbidden cores, so that tail has phase zero. The failure indicator for exact lifting of the copy of W at period j therefore tends to zero as j tends to infinity. Invariance makes its distribution independent of j: the period copies are left translates by powers of the element taking the initial group vertex to its terminal vertex in the chosen cyclic lift. Hence failure probability is zero. At the specified position, all exact lifts require the same physical H edge, by the port-state equations. Invariance then forces every translate of that inverse generator type. Two distinct such forced types give cost at least two.

The distinction between mere recurrence and rich recurrence is essential: a periodic word with no orientation or turn variation may have phase shifts coming from proper powers.

## 3. Exact certificate for every nonexceptional relation

The 511 nonempty 3x3 relations, modulo simultaneous affine permutations of ports and transposition, have the 73 classes already enumerated in the length-three theorem. The 53 universal classes satisfy the hypothesis of the arbitrary-length universal quotient-shell theorem, and hence cost >=5/3.

For the 17 forced classes, that theorem's earlier [length-three certificate](../sims/spanner-length-three-certificate-agent28.py) supplies two distinct forced types per relation, witnessed by words of length at most three. It checks all possible port-state lifts and ordinary cyclic closure. The new [rich recurrence checker](../sims/spanner-single-core-phase-certificate-agent28.py) additionally verifies that every one of the 34 witnesses has some lift in a rich strongly connected component. It computes reachability in the explicit state graph (at most eight states for these sparse classes), intersects forward and reverse reachable sets to identify the component, and checks whether both signs or both turn labels occur. Its exact result is:

    PASS 34 forced-generator witnesses admit rich cyclic extensions

Thus Section 2 applies to the entire forced table at arbitrary k, not merely k=1. These relations force two whole inverse types and cost >=2. No enumeration over the possibly arbitrarily long core u is required; the synchronization lemma is uniform in u.

The remaining three canonical relations are {00}, {01}, {00,01}. Simultaneous affine permutations of ports are induced by conjugation by powers of a and inversion of a; transposition is obtained simply by naming u^{-1} the positive core instead. These transformations preserve k and the hypothesis that there is a single core inverse pair. For {00}, the maximal B-count generator pair has length 2k-1, and all other words have at most k-1 B letters and therefore total length <=2k-1, even after the conjugation. For {01} or {00,01}, the word u a is the sole inverse pair of total length 2k; other maximal-B-count words are at most the core itself, of length 2k-1, and lower B-count words also have length <=2k-1. This proves the claimed reduction.

## 4. Consequence for the unrestricted question

The overall optimization is unchanged by automorphisms of Gamma. Among conjugations (or all automorphisms), a generating set has a representative with minimal integer maximum syllable length. Previous results require a cost<5/3 representative to have either an even singleton maximum of length >=4 or a one-sided odd maximum of length >=5. In the odd case choose A as the starting factor. The three exceptional singleton-core relations would strictly reduce the maximum from 2k+1 to <=2k, contradicting minimality. All other singleton-core relations cost >=5/3. Thus the odd case must have at least two distinct core inverse pairs. Universal maximal-block lifting of these would give cost >=2, so the relations must be nonuniversal.

No proof yet for multiple sparse core pairs or even singleton maxima. In particular we do not claim a uniform bound for all generating sets or an answer to Q5. This is a structural reduction and a uniform arbitrary-length port classification for one core pair. The source's known 5/3 upper example is credited; independent review and external priority pending, no original-problem count increment.
