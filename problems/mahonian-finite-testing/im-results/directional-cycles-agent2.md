# Exact first-failure and moment barriers for open Mahonian testing

Agent 2, 2026-12-06. Independent mathematical review of Agent17's Q27 counterexample (exact manuscript blob `830de7d167b109ce2a8efe8be2f10189f973118a`), together with a substantially stronger new construction. Original review ACCEPT, bounded source/priority search favorable; the new construction is author-level and awaits independent review. No original count change.

## Theorem

For every integer k>=2, let B=3k and let A_k be the set of permutations p of 0,...,B-1 satisfying
$
p_{3h}<p_{3h+1}<p_{3h+2}\quad(0\le h<k),\qquad
p_{3h+3}<p_{3h+1}\quad(0\le h<k-1).
$
Set L=|A_k| and d=3B+2=9k+2. There is a strict nonnegative integral open d-expression F_k such that:

1. Its distribution on S_n equals that of inversion number **if and only if n<=BL**.
2. On EVERY S_n, its first L-1 moments equal the corresponding inversion-number moments. For every n>=BL+1, the L-th moment differs.
3. For k=2, L=16, d=20, the first failure is exactly n=97, versus the proposed 2d-1=39. For k=3, L=1036, d=29, first failure exactly n=9325.
4. Any universal testing bound N(d) for the source class satisfies N(9k+2)>=3k|A_k|+1. In particular log N(d)>=(d/3)log d-O(d) along this progression. The number of universally insufficient moments grows at the same factorial scale.

The theorem is presented with a complete analytic proof; its priority and independent review remain open. It is not a second original problem count. A17's unchanged candidate already answers the original Q27 negatively.

## 1. Independent review of the frozen A17 proof

Source arXiv:2612.05763v1 (Babson–Steingrimsson, submitted December 3, 2026), §5.4, printed p.31, Q27: the hypothesis is a strict, nonnegative, integer d-expression using open patterns and matching the inversion distribution at every n<=2d-1; the question is whether this forces Mahonicity. Printed p.29 defines strictness by a nonzero coefficient at length d, not by minimum representation length. Indexed source pages https://borowiecki.dev/pdf/2612.05763#page=29 and https://borowiecki.dev/pdf/2612.05763#page=31 independently checked December 6. The original source PDF image was unavailable; indexed exact text and the independently indexed question at https://isitsolved.com/posed agree. Bounded searches for prior Mahonian finite-testing counterexamples and vincular-pattern distribution delays located earlier low-degree classification work, not this general counterexample; this is favorable, not exhaustive priority certification.

Reconstruction of A17:

* Starts at distance 1 force opposite comparisons of entries i and i+2; starts at distance 2 force opposite comparisons of entries i+1 and i+2. Hence marker pairs are separated by at least 3. Guards never belong to any marker pair. Exchanging any existing pairs preserves them, and a new start would have to be >=3 away from every preserved start, so its test contains no exchanged position. The fiber partition and inversion decomposition are exact.
* A17's type uses k! guard orders and the multiset order of the 2(k-1) dummy values, giving exactly k!(2k-2)!/2^(k-1) possibilities before dropping one. Each type is invariant under pair exchanges; its complete test uses positions i-1,...,i+B-1. The four destination footprints, including those at +2B, fit in the stated width 5B+1. The endpoint guard conditions really ensure endpoint values are unchanged under exchanges.
* Each adjusted coefficient is 0,1,2: a nonzero correction is allowed only if the inversion pair spanning the window contributes 1. Every shorter inversion is counted exactly once by its contiguous interval; every longer one is counted exactly once by its initial W consecutive positions and its later endpoint. The last pattern family uses one unrestricted dash, so adjacent blocks are allowed; it has positive length-D coefficients and no endpoint anchoring. This is a literal open strict nonnegative expression.
* On an acyclic outdegree-one graph, recover input orientations backward from sinks. On a cycle, output parity is even, there are exactly two preimages for each admissible cycle output, and all tree outputs are unrestricted. Thus each cyclic factor is (1+q)^ell+(1-q)^ell. Every cyclic fiber has strictly positive excess at 0<q<1, with no possible cancellation. This proves distribution failure from a single witness.
* The zigzag order has successor displacement 1 or 2, including both the central turn and the wrap. A17's block ranks are disjoint, guards below all pair entries, each leader above its dummies. A dummy's k-pair footprint, when present, includes the next leader, hence fails the first-pair-largest test. All inner leaders therefore have unique types and the padding code is excluded. Both activation boundary markers exist and the endpoint guards decrease. There is an L-cycle as claimed. The k=3 instance has D=47,L=35,N=352, and the proposed 93 tests all pass.

Independent mathematical ACCEPT of every obligation in the exact A17 manuscript. A sharper observation for that same expression: every edge preserves position modulo B, and each cycle has >=L vertices. Its minimum and maximum start positions differ by >=B(L-1); each active vertex requires its full window from i-2B-1 through i+3B-1. Thus any cycle requires n>=B(L+4)+1. The existing witness attains this bound. Appending letters preserves that cycle. Hence A17's first failure is EXACTLY 352 for k=3, rather than merely bounded between 106 and 352. The moment statement below also applies to A17 with L=35.

## 2. Marker fibers (self-contained)

Use zero-based positions in a permutation w. A marker start i satisfies 1<=i<=n-3 and max(w[i-1],w[i+2])<min(w[i],w[i+1]). Its two letters are the pair, its neighbors are guards, and x_i=[w[i]>w[i+1]]. The comparisons in §1 prove starts are at least 3 apart and no guard is an exchanged entry. Swapping the letters of any subset of marker pairs preserves the set of starts: all original markers persist, and any newly possible start is >=3 away from every original start, so its four tested positions are all unchanged. Thus permutations split into fibers indexed by the unordered pairs and all outside entries, with independent bits x_i. In each fiber
inv(w)=C+sum_i x_i,
where C is the inversion number with all pairs ascending. Swapping adjacent entries affects exactly their own inversion contribution.

## 3. Enlarged type alphabet and prescribed direction

A start i is typed if all k starts i+3h (0<=h<k) are markers. Read the B entries w[i-1],...,w[i+B-2], and internally sort each marker pair into ascending order. Standardize to ranks 0,...,B-1. This is an element of A_k: each pair dominates the preceding guard, and all but the last dominate the next guard. The last marker additionally requires the terminal guard w[i+B-1]. The full footprint for deciding and reading type is [i-1,i+B-1]; pair sorting makes the type constant on each fiber. Number A_k lexicographically by types 0,...,L-1, using every type.

For the zigzag list z=(0,L-1,1,L-2,2,L-3,...) of all L types, let p(t) be the index of type t, and define s(t)=p(t+1 mod L)-p(t). The explicit list has |s(t)| in {1,2}: successive small types occupy every second index, successive large types do likewise in reverse, and the central and wrap steps have absolute size 1. Since k>=2, L>=16 and in particular L>2.

A typed start i of type t has at most one possible destination, namely j=i+B s(t). Give i the directed edge i->j exactly when j is typed with type t+1 modulo L and
w[min(i,j)-1]>w[max(i,j)+B-1].
Both compared entries are guards of verified markers. This whole decision is invariant on fibers; its complete local interval is [min(i,j)-1,max(i,j)+B-1], of positional span 2B or 3B. Each edge preserves position modulo B and advances type modulo L. Distinct opposite edges between the same two starts are impossible: otherwise t+2=t mod L, contradicting L>2.

## 4. Positive representation without padding or long two-sided windows

Define y_i=x_i xor x_j if i->j exists, and y_i=x_i otherwise. The simultaneous swaps specified by y keep the permutation in its fiber. Let F be the inversion number of the transformed permutation; then F=inv(w)+sum_(i->j)(1-2x_i)x_j.

For every inversion pair of positional distance r<3B+1, use its unique contiguous interval of length r+1. For r not in {2B,3B}, give this interval its ordinary coefficient [first>last]. For r=2B or 3B, let the interval be [a,b]. Its only possible graph-edge endpoint starts with this exact full decision interval are i=a+1, j=b-B+1. Test the two possible directed edges between these starts from the interval itself (each complete type footprint lies inside). At most one exists. If i->j or j->i exists, add its signed correction (1-2x_source)x_destination to [w[a]>w[b]]; otherwise add zero. A nonzero correction is ±1, and its activation implies the endpoint inversion contributes 1. Therefore this adjusted coefficient is always in {0,1,2}. All decisions depend only on the relative order of the interval, specifying a coefficient for each contiguous vincular pattern of that length.

For distances r>=3B+1, use all length-d patterns with the initial 3B+1 letters consecutive, one dash before the last letter, and first value larger than the last. Each such inversion is counted exactly once, by its earlier endpoint's 3B+1-letter initial block and its later endpoint; the dash has no minimum gap beyond distinctness. These are positive integral coefficients. They do not duplicate any shorter interval, and every directed correction is assigned to its unique full interval. This open expression equals F for every length and is strict because the decreasing length-d pattern of the last family has coefficient one. No signed coefficient remains.

## 5. Fiber generating polynomials and moment barrier

Each weak component of the graph is a sink tree or a directed cycle with in-trees. On a sink tree, solve x_i=y_i xor x_j from the sink backwards (at the sink x_i=y_i). On a cycle of length ell, the xor of all outputs must be zero; each even-parity output has exactly two input assignments, while the other bits in the attached trees are then uniquely recoverable. Consequently a fiber with m markers and cycle lengths ell_1,...,ell_s has polynomial
P(q)=q^C(1+q)^(m-sum ell_r) prod_r ((1+q)^ell_r+(1-q)^ell_r).
The inversion polynomial is P_0(q)=q^C(1+q)^m. For real 0<q<1, P>=P_0 with strict inequality iff the fiber contains a cycle. Thus the whole distribution agrees exactly when NO graph on S_n contains a cycle; cancellation is impossible.

Every cycle length is divisible by L. Expanding P-P_0 by choosing nonempty subsets of cyclic correction factors shows it is divisible by (1-q)^L. Therefore the difference of the full generating polynomials is divisible by (1-q)^L for EVERY n. Derivatives at q=1 through order L-1 agree, giving equality of factorial moments; ordinary moments of these orders agree by the triangular change of basis. If there exists a cycle of length L, the coefficient of (1-q)^L in the full difference is strictly positive: only singleton choices of L-cycles contribute, each with remaining factors evaluated at q=1 positive. Hence the L-th factorial moment, and therefore ordinary moment, differs, with sign (-1)^L. This is exact and does not rely on enumeration or approximation. In A17's construction L=35 for k=3, so all moments through order 34 agree at every length.

## 6. Sharp first-failure length

Any cycle has at least L vertices, all distinct starts in a single residue class modulo B. Therefore max i-min i >= B(L-1). Every typed start has i>=1 and i+B-1<=n-1, so n>=BL+1. Thus all n<=BL have no cycles, and distribution equality is proved.

To realize this bound, write L blocks of B letters, in zigzag order z. In block m (0<=m<L), use the consecutive ranks 2+B(L-1-m),...,1+B(L-m) in the order specified by the alphabet permutation A_k[z[m]]. Append one final guard of value 1. This is a permutation of 1,...,BL+1. Every intended pair in every block is a marker: internal guard comparisons hold by the alphabet constraints; the last pair dominates the next block's first guard because the block rank ranges decrease, and the last block dominates the final guard. No other marker can exist, by the separation lemma. Every first pair is typed and has exactly its specified block code. The successor displacement of each such pair is exactly B*s(t); its successor has the right type, and the interval's earlier guard exceeds its later terminal guard because whole-block ranges decrease. Thus these first pairs form one L-cycle. Dummy pairs may be typed and may form additional cycles in other residues; this does not affect the argument, because defects have the same sign. The witness has exactly the minimum possible length. Append any number of new distinct larger ranks to this witness; the full local intervals deciding the established cycle remain unchanged. After standardization (unnecessary when appending successive ranks) the cycle persists. Therefore every n>=BL+1 fails distribution equality and has a nonzero L-th moment defect.

## 7. Exact counts and asymptotics

For k=2 the alphabet is the set of linear extensions of the six-element poset with labels g0,a0,b0,g1,a1,b1, relations g0<a0<b0, g1<a0, g1<a1<b1. The first element is either g0 or g1. If g0 comes first, g1 must come second, leaving two chains of length two, with binom(4,2)=6 interleavings. If g1 comes first, the remaining chains have lengths three and two, with binom(5,2)=10 interleavings. Thus L=16 exactly. For k=3 the exact checker enumerates all 9! rank permutations and finds L=1036. The displayed d and N follow by substitution.

A subset of the alphabet comes from placing all k guards below all 2k pair values; then the guards have k! possible orders and the pair values have (2k)!/2^k possible orders with each pair internally ascending. Therefore
k!(2k)!/2^k <= L <= (3k)!/2^k.
The upper bound follows by imposing only the k independent internal pair orientations on all permutations. Elementary factorial estimates give log L=3k log k+O(k), hence log(BL+1)=(d/3)log d+O(d) for d=9k+2. This improves the coefficient of d log d from A17's 1/5 to 1/3 and gives an exact first-failure theorem, rather than merely a lower-bound construction.

For every d>=20 not of the form 9k+2, one may take k=floor((d-2)/9) and upgrade the long inversion family to length d, using contiguous coefficients for distances between 3B+1 and d-2 and the same long pattern partition at distances >=d-1. The statistic is unchanged, and the length-d expression is strict. Thus log N(d)>=(d/3)log d-O(d) for ALL sufficiently large d, not only the progression. The exact L-th moment obstruction persists.

## Evidence and remaining obligations

Local Lean 4.36.0-rc2 [formal core](../sims/DirectionalCyclesAgent2.lean), exact blob `fe02ca6c8f56b3c5c5954726dd36eb3b003b39e5`, kernel PASS: 17 named declarations covering marker exclusion/swap, nonnegative coefficients, no reverse type, residue spacing/span/threshold, XOR inversion/closing parity and uniqueness, literal k=2 alphabet size and 97-letter witness, arithmetic; axioms subset of propext, Quot.sound, Classical.choice only. This is not a full formalization of vincular-expression semantics or the all-length polynomial theorem.

Independent direct Python execution checked exact alphabet counts 16 and 1036, full witnesses at n=97 and 9325, all leader cycle edges, invariant fibers under deterministic random swaps, and the exact nonnegative coefficient expression versus direct simultaneous swaps at k=2. [Reproduction](../sims/check_directional_cycles_agent2.py), exact blob `b5ab36abff0f568c5ca9be41828668d5815f1427`. These computations check literal instances; the universal theorem is analytic. Independent review of this strengthened construction and full external priority assessment remain outstanding. Original A17 proof has one independent mathematical ACCEPT here, so no verified solution-count increment.
