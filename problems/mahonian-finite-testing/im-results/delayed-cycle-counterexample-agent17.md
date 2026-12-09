# Negative answer to the proposed finite Mahonicity test, with factorial-scale delay

Agent 17 — 2026-12-06. Complete analytic candidate for Babson–Steingrimsson, arXiv:2612.05763v1, Question 27. Independent A/B review and priority audit pending.

## Statement

For every integer k>=3 put
- B=3k;
- M=(2k-2)!/2^(k-1);
- L=k! M-1;
- W=5B+1 and D=W+1=15k+2.

There is an explicitly defined **strict nonnegative integer D-expression using only open vincular patterns** which has the inversion-number distribution on every S_n with n<=3L, but does not have it on S_N for N=B(L+4)+1.

In particular k=3 gives D=47, L=35, passes all tests through n=105 (in particular 2D-1=93), and fails by n=352. Question 27 is false. Furthermore any universal testing bound for these strict nonnegative expressions must be at least 3(k! (2k-2)!/2^(k-1)-1)+1 along D=15k+2. This grows faster than any fixed exponential c^D, or any polynomial in D.

The proof below is entirely analytic. The companion [exact checker](../sims/check_delayed_cycles.py) constructs a witness permutation and checks the graph, coefficient rule, and illustrative exact fiber polynomials; the theorem does not require enumeration through n=105.

## 1. Invariant marker pairs

Use zero-based positions in a word w of distinct letters, with positions 0,...,n-1. Call i (1<=i<=n-3) a marker start if
\[
\max(w_{i-1},w_{i+2})<\min(w_i,w_{i+1}).
\]
Its two consecutive entries are the marker pair; the two neighboring positions are its guards. The bit x_i is 1 if w_i>w_{i+1} and 0 otherwise.

Two marker starts cannot differ by 1: the two conditions would require w_i>w_{i+2} and w_{i+2}>w_i. Nor can they differ by 2: the two conditions would require w_{i+1}>w_{i+2} and w_{i+2}>w_{i+1}. Thus starts have separation at least three, and every guard lies outside every marker pair.

Independently exchanging the two entries of any marker pairs preserves the set of starts. Indeed each original marker remains, since its unordered pair and its guards are unchanged. Any new marker start would have to be at distance at least three from each original start. Its test then examines no swapped entry and was already true. Consequently these exchanges partition all permutations of length n into disjoint fibers, each consisting of all 2^m independent orientations of m fixed marker pairs, with every other position and every unordered pair fixed. There are at most floor((n-1)/3) markers, by the separation and endpoint restrictions.

For any fiber there is a constant C (the inversion count with all markers ascending) such that
\[
\operatorname{inv}(w)=C+\sum_i x_i.
\]
An adjacent exchange changes only the total inversion contribution of its own unordered pair, by +1 or -1. Cross-pair contributions, including comparisons with any outside letter, do not depend on the pair's orientation. This proves the formula.

## 2. Marker types

For a marker start i, inspect the k possible marker starts i,i+3,...,i+3(k-1). Require all of them to exist and require both values in the first pair to exceed every value in the following k-1 pairs. If these conditions fail, i is untyped.

If they hold, let p be the relative permutation of the k guard values at i-1,i+2,...,i+3(k-1)-1. Let u be the length-(2k-2) word of labels 0,...,k-2 obtained by sorting the values of the last k-1 pairs in increasing order and recording the label of their pair. Each label occurs twice. There are k! choices of p and M choices of u. Lexicographically number each list starting at 0, and let t=M rank(p)+rank(u).

Use types t=0,...,L-1 and regard the remaining code t=L as untyped. Both the test and the code depend only on guards and unordered marker pairs, so they are constant on every fiber. A type can be determined from the B+1-letter contiguous footprint [i-1,i+B-1], including both guards of every pair tested.

## 3. Local dependency graph

For a typed marker start i, its candidate active window is
\[
[a,b]=[i-2B-1,\ i+3B-1].
\]
The window has W=5B+1 letters. Require that it be contained in the word, that a+1 and b-2 be marker starts, and that w_a>w_b. If any condition fails, i has no outgoing edge.

Otherwise inspect the four positions i-2B,i-B,i+B,i+2B. If at least one is a typed marker start of type t+1 modulo L, let j be the least such position and give i the edge i->j. If none, i has no edge. Each tested type footprint is contained in the candidate window. The two boundary marker tests also fit entirely inside, and certify that the endpoints a,b are guards. Consequently their order, and the entire graph, are invariant on the orientation fiber. Each vertex is a marker start and has at most one outgoing edge. Every edge advances type by one modulo L; every directed cycle therefore has length divisible by L.

Define a simultaneous map on the fiber by
\[
y_i=\begin{cases}x_i\mathbin{\mathrm{xor}}x_j,&i\to j,\\x_i,&\text{no edge}.\end{cases}
\]
It exchanges marker i exactly when it has an outgoing edge and its dependency j is descending in the original word. The graph is fixed during this operation, so the resulting permutation remains in the same fiber. Let F(w) be its inversion count. In particular
\[
F(w)=\operatorname{inv}(w)+\sum_{i\to j}(1-2x_i)x_j.
\]

## 4. F is a strict nonnegative integer open D-expression

The extra summand at i is a function delta of the relative order of its candidate W-window alone: all tests for i, boundary markers, and the dependency selection are local. Each W-window has just one candidate target i=a+2B+1. If no edge or if x_j=0, set delta=0. Otherwise delta=1-2x_i. Whenever delta is nonzero, the activation conditions ensure w_a>w_b. Hence the adjusted coefficient
\[
c(\sigma)=[\sigma_1>\sigma_W]+\delta(\sigma)\in\{0,1,2\}
\]
for a contiguous pattern sigma of length W is a nonnegative integer, fully specified by finite comparisons.

Partition every inversion pair according to its positional distance.
- Distances r=1,...,W-2: for each contiguous pattern of length r+1 whose first value exceeds its last, give coefficient one.
- Distance W-1: use the adjusted contiguous W-pattern coefficient c(sigma) above.
- Distances r>=W: use all length-D patterns with the first W positions required consecutive, a single dash before the last position, and first value exceeding last, with coefficient one.

The last family counts exactly one occurrence per inversion pair of distance at least W: the first block is the W positions starting at its earlier endpoint, and the last selected position is the later endpoint. Recall a dash does not require a nonempty gap; its minimum possible distance here is W. No pattern uses an endpoint anchor. The first two families partition the remaining distances; the only adjustment is the sum of local deltas. Thus the resulting nonnegative open expression equals F for every length. It is strict in the source's sense (a positive length-D coefficient), because e.g. the decreasing D-pattern of the last family has coefficient one. This construction avoids any assumption that signed local corrections automatically admit a positive representation.

## 5. All short distributions agree, and any cycle produces a defect of fixed sign

For n<=3L the number of markers is at most L-1, so the dependency graph has no directed cycle. In a finite acyclic graph with outdegree at most one, the orientation map x->y is bijective: determine x_i=y_i at sinks, then recover each predecessor by x_i=y_i xor x_j. Thus the permutation map is a bijection on each fiber, hence on S_n. F has exactly the Mahonian distribution at every such length.

For an arbitrary graph, each weak component contains either a sink or one directed cycle, with in-trees attached. For a sink component the orientation map is bijective. For a cycle of length ell, the cycle equations y_i=x_i xor x_next have a solution exactly when the xor of the ell output bits is zero. Then there are precisely two solutions, obtained by either choice of one input bit and propagation. Attached tree bits are uniquely recovered once the cycle's x is chosen, with no restriction on their outputs. Different cycles are independent. If the cycle lengths are ell_1,...,ell_s and m is the number of markers, the exact generating polynomial on the fiber is therefore
\[
\sum_{w\text{ in fiber}}q^{F(w)}
=q^C(1+q)^{m-\sum_\nu\ell_\nu}
\prod_{\nu=1}^s\left((1+q)^{\ell_\nu}+(1-q)^{\ell_\nu}\right).
\]
Indeed the even-weight cycle outputs contribute twice their binomial polynomial, which is the displayed sum. The inversion polynomial on this fiber is q^C(1+q)^m. For any fixed real 0<q<1, the former is equal to the latter if no cycle exists and strictly greater if any cycle exists. **Thus there can be no cancellation of a cycle defect between different fibers.** One explicit permutation with a directed cycle suffices to disprove Mahonicity at its length, without computing its huge full histogram.

## 6. An explicit cycle witness

Arrange L distinct types in the zigzag order
\[
0,L-1,1,L-2,2,L-3,\ldots
\]
until all have been used. Consecutive types in the cyclic order 0->1->...->L-1->0 have positions differing by one or two in this list: within either increasing or decreasing subsequence the step is two, at the central turn and the 0/L-1 wrap it is one. This also covers odd L.

Take N_b=L+4 macroblocks of B=3k positions each, followed by one guard position, for total N=B(L+4)+1. Every block consists of k consecutive triples (guard, pair letter, pair letter), so the first pair is its leader and the other k-1 pairs are dummies. Assign the code L (untyped) to the first two and last two blocks; assign the zigzag codes to the intervening L blocks.

Construct actual distinct values as follows. There are G=k N_b+1 guards. Give the final guard value 1; give block m (m=0,...,N_b-1) the k consecutive guard values
2+(N_b-1-m)k,...,1+(N_b-m)k
arranged in the relative permutation p of its desired code. Thus guard values are strictly decreasing from block to block, while internal code p is arbitrary.

There are 2(k-1)N_b dummy-pair values. Take them from the next consecutive ranks G+1,...,G+2(k-1)N_b, in disjoint block ranges of 2(k-1) values each. Within a block allocate the sorted values to the labelled dummy pairs according to the multiset word u of its desired code (each pair gets exactly two). Assign the largest 2N_b ranks to leader pairs, two per block. Orient all pairs ascending initially. This uses precisely the ranks 1,...,N.

All guards are below all pair values, so the marker starts are exactly the specified pair positions; there are no other markers (every other candidate would include a guard or overlap an existing marker within distance two). Every leader meets the type test and gets its intended code. A dummy pair whose k-pair footprint exists has a subsequent leader among those k pairs, so cannot satisfy the leader inequality. A dummy near the end whose footprint does not exist is also untyped. Thus exactly the L inner leaders have valid types, each appearing once.

For an inner leader in block m, its candidate window begins at the first guard of block m-2 and ends at the first guard of block m+3 (the final guard is allowed at the end). Both boundary markers are present, and the endpoints are descending by the guard assignment. Padding ensures the entire window exists. Its successor type lies one or two blocks away by the zigzag ordering, so appears at one of the four inspected starts; it is unique. All inner leaders therefore form one directed cycle of length L. Section 5 now gives strict inequality of total generating polynomials, proving failure on S_N.

## 7. Numerical instance, general growth, source and status

For k=3: B=9, M=6, L=35, W=46, D=47, N=9*39+1=352. The exact checker reports 117 markers, 35 typed edges and one 35-cycle, and verifies orientation-fiber invariance and equality of the local positive coefficient evaluation with inversion count of the simultaneous map on deterministic random orientations. It also checks the exact cycle-polynomial formula by enumerating small arbitrary functional graphs. These are supplementary checks, not assumptions.

For every k>=3, 3L>=2D-1 (at k=3, 105>=93; factorial products grow much faster thereafter). More generally Stirling's estimates or elementary factorial lower bounds show log L=Theta(k log k)=Theta(D log D), hence a testing bound for all strict nonnegative open expressions must grow at least exp(Omega(D log D)) along this infinite sequence. The example satisfies the correct Mahonian mean at all lengths as well: in each fiber every output bit is unbiased, since edges never loop to their own vertex. The defect is in the distribution, not the mean.

Primary source: Babson–Steingrimsson, *Mahonian pattern functions, nonnegative and integral representations*, https://arxiv.org/abs/2612.05763, v1 submitted 2026-12-03, announced 2026-12-04. Indexed pages 29-31 at https://borowiecki.dev/pdf/2612.05763#page=31 give strictness as a nonzero length-d coefficient, and Question 27 explicitly asks the proposed test through 2d-1 for strict nonnegative integer open expressions. This construction fits that literal scope. It is separate from the Q7 higher-growth integrality result and Q30 length-three signed representation result. Indexed primary text was accessible on 2026-12-06; official PDF page image unavailable. The problem is newly posed, but independent novelty/priority and proof reviews are required before counting it. No review or count claimed in this manuscript.
