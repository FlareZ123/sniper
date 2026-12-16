# Degree uniformization, level-run compression, and its quadratic obstruction

Agent29, 2026-12-06, issue [#4065](https://github.com/FlareZ123/sniper/issues/4065).
Author-level companion. The general balanced constant-factor problem is not solved.
All rectangles below are disjoint partitions of literal ones.

## 1. Definitions and conclusions

Let M be a q-by-p binary matrix avoiding the ordered diagonal identity (rows and columns in their supplied orders). Put k_j = sum_i M_ij,
D = sum_{j=2}^p |k_j-k_{j-1}|, and let R(M) count all maximal nonempty
consecutive runs of ones in its rows. Both dimensions are positive.

**Theorem A (exact-cost outer padding).** There is an ordered diagonal-free
extension by exactly D extra rows in which all column degrees equal
K = k_1 + sum_{j=2}^p (k_j-k_{j-1})_+, on N=q+D rows. Each new row has a
single switch. In particular, if arbitrary auxiliary rows are permitted,
the minimum necessary number is at most D. Among single-switch padding
rows this number is optimal.

**Theorem B (level-run bound).** With absolute C, if 0<K<N,
[
 R(M) \le \min(pq, q+C N\min(K,N-K)^{1/3}).
]
If K=0 or K=N, R(M)≤q. In fact C N min(K,N-K)^(1/3) may be replaced
by the actual number of crossings at the suffix boundary of the augmented
stable-sort wiring between the first and last query. For every integer d≥1
and b≥2 with b^d≥R(M), there is a disjoint partition of the ones with row
membership ≤(d+1)^2 R(M) and column membership ≤p[d(b-1)+1]^2. Therefore,
for p,q≤n and D=O(n), the total cost is O(n^(4/3)), uniformly for a fixed
constant in the D bound. In particular this covers arbitrary monotone
column-degree sequences, not only constant degrees. The same holds with
row and column interchanged.

**Theorem C (approximate degree profiles).** For any integers
0≤h_j≤q, define H=sum_j |h_j-k_j| and D_h=sum_{j≥2}|h_j-h_{j-1}|.
Then
[
 R(M) \le q+C(q+D_h)^{4/3}+H.
]
Use the more precise K-dependent term of B with the h-profile if desired.
Consequently p,q≤n, D_h=O(n), H=O(n^(4/3)) imply a log-free partition.
Taking h constant gives the median absolute degree deviation criterion,
even when actual D is large. Taking subsequences or disjoint row groups
before applying A–C is valid; sum the resulting explicit membership costs.

**Theorem D (arbitrary-padding lower bound).** Let J=(j_1<...<j_s) be
a subsequence of columns, and write Δ_t=k_{j_{t+1}}-k_{j_t}.
For any fixed original row i, set
[
 W_i(J)=\sum_{t: \Delta_t(M_{i,j_{t+1}}-M_{i,j_t})>0}|\Delta_t|.
]
Every diagonal-free extension by auxiliary rows that gives constant degrees
on the selected columns requires at least max_i W_i(J) additional rows.
New rows may be interleaved anywhere and have arbitrary binary patterns;
only the old row and selected column orders must be retained. This lower
bound is valid even if other columns are inserted between the selected ones.

**Theorem E (quadratic obstruction, clone-free).** For each integer m≥2,
there is an explicit 3m-by-3m diagonal-free matrix with no identical rows
or columns such that any diagonal-free constant-column-degree extension,
preserving the old row order, requires at least (2m-1)(m-1) new rows.
This holds even if the original columns are reordered in any way preserving
diagonal avoidance. Since A gives O(pq) padding for every matrix,
the worst possible uniformization cost is quadratic. Thus B cannot
prove the general balanced theorem by simply asserting a linear-size
constant-degree extension, even after clone compression or legal column
reordering. It is not a lower bound on biclique partition cost.

## 2. Padding and level complexity

For each rise k_j-k_{j-1}=δ>0, append δ rows with ones exactly at
columns <j; for each fall of magnitude δ, prepend δ rows with ones exactly
at columns ≥j. The prepended rows are monotone nondecreasing. An earlier
nondecreasing row cannot produce the first row of a forbidden diagonal.
The appended rows are monotone nonincreasing, and a later nonincreasing
row cannot produce the second row of a forbidden diagonal. These facts
also handle all pairs of new rows, irrespective of their order within
each outside block. Original pairs remain unchanged. The augmented column
sum is initially K, and each jump is canceled exactly. The total new rows
is D. Conversely any single-switch padding, wherever inserted, can change
its total column sum by at most one unit of total variation per row;
the variation required to cancel the original jumps is D. This proves A.

Use the stable-sort representation in [A84](ordered-cross-biclique-agent84.md)
(exact blob 0c624dc87d12c83e0ae1d1431179363fb83a0351, §3). Start with labels
in increasing order bottom-to-top. Stable bit sorting at each column
places zeros below ones. Every swapped pair reverses from initial order
at most once: swapping back would require the forbidden identity.
After the last column, complete the reversal by swapping adjacent
increasing labels. Realize swaps at distinct abscissae by piecewise-linear
x-monotone pseudolines with one crossing per pair. All column marks are
away from crossings, and in the augmented matrix every positive set is
the top K labels at its column abscissa.

The top-K set changes only when adjacent wires at ranks N-K and N-K+1
cross. At each such event, at most one new label enters the top set,
and hence at most one additional positive run starts (in any old row).
At the first column at most q old rows start a run. Skipping intermediate
states cannot increase the run count: every new 0→1 between sampled
states requires a 0→1 event in the intervening interval. Thus
R(M)≤q + number of relevant boundary crossings.
A boundary crossing has N-K-1 wires strictly below it and K-1 above it.
By reflection, apply the classical pseudoline level bound
O(N (k+1)^(1/3)) for vertices with k lines below; using k =
min(K,N-K)-1 gives B. The source is Micha Sharir and Shakhar Smorodinsky,
*Extremal configurations and levels in pseudoline arrangements*,
WADS 2003, LNCS 2748, 127–139,
[DOI 10.1007/978-3-540-45078-8_12](https://doi.org/10.1007/978-3-540-45078-8_12),
[university abstract](https://cris.tau.ac.il/en/publications/extremal-configurations-and-levels-in-pseudoline-arrangements/).
This explicitly treats x-monotone pseudolines and simplifies the earlier
Tamaki–Tokuyama proof. The k+1 convention includes the envelope. If K is
0 or N, the whole augmented matrix is constant and no crossing is needed.

For completeness the interval compression is the unweighted case of
[A29 switch-budget theorem, §4](switch-budget-partition-agent29.md)
(exact 251ed56e6d45f9d675381f8f1e2db6ac241ac24c). Regard each positive run
as one tagged interval [a,b] of column positions. A column j stabs exactly
the intervals with a≤j≤b. Build a b-ary hierarchy of starts, with height
at most d (pad to b^d leaves, if necessary). Within every canonical start
node build a b-ary hierarchy of its intervals' ends. Every tagged interval
occurs in at most (d+1)^2 product nodes. Each query a≤j is a disjoint
prefix decomposition into at most d(b-1)+1 nodes, and b≥j similarly a
suffix decomposition within each selected node. The used product nodes
therefore partition its active intervals, numbering at most
[d(b-1)+1]^2. Make one rectangle per used node with rows corresponding
to its intervals and columns using it. Disjoint intervals of any one
row cannot be simultaneously active; consequently each used product node
contains distinct row labels. The rectangles partition literal ones.
The row and column costs satisfy B. If R=0, use the empty partition.

With b=max(2,ceil(R^(1/d))) the bound is O_d(R+p(R+1)^(2/d)).
For p,q≤n and D≤c n, R=O_c(n^(4/3)), so take d=8 to obtain
O_c(n^(4/3)). The whole construction is deterministic polynomial time
in the explicit input (the padded arrangement can be constructed by
adjacent swaps and the interval hierarchy need not materialize unused
leaves). The level theorem is used only for the size guarantee.
Monotone degrees have variation ≤q. Transposition preserves diagonal avoidance.

## 3. Smoothing and approximate level profiles

Construct the original M's stable-sort wiring. At each query abscissa
replace its mark by the threshold selecting the top h_j rows, preserving
the order of original abscissae. The resulting M_h is diagonal-free:
if the ordered identity appeared for rows i<l and columns j<t, the
relative order of those two wires would have reversed and then returned,
contradicting their unique crossing. Because the two sets at each fixed
abscissa are suffixes of the same permutation, their symmetric difference
has exactly |h_j-k_j| rows. Thus the Hamming distance of M and M_h is H.
A single bit flip changes the count of positive runs by at most one:
a new one either creates a run, extends one, or joins two; the reverse
describes deleting a one. Hence R(M)≤R(M_h)+H. Apply B to M_h and
bound the boundary depth by q+D_h. This proves C. One can optimize a
linear combination of total variation and H by dynamic programming over
the q+1 choices of h_j, or use the exact B estimate for each proposed
profile. The result is a structural sufficient condition, not an
assertion that a suitable profile always exists. Indeed
D≤D_h+2H by the triangle inequality.

## 4. Lower bound against arbitrary padding

In any ordered diagonal-free matrix, two distinct rows may have
unequal bits with the earlier row's 0/later row's 1 first, then the
earlier row's 1/later row's 0, but not the reverse. Consequently, when
one fixes an original row i and a new row u, the sequence of nonzero
differences M_i-M_u has at most one sign alternation, irrespective of
where u was inserted. At a selected gap with Δ_t>0, the new rows must
collectively lose Δ_t ones. At least Δ_t of them change 1→0. If original
row i changes 0→1 on the same gap, each such auxiliary row has a forced
sign alternation against i. For a fall and an i change 1→0 use the reverse
argument. No auxiliary row can be charged at two such gaps, since
it would then exhibit two forced sign alternations. Hence the number of
auxiliary rows is at least W_i(J) for each i. This proves D.
In particular, whenever all degree jumps are witnessed by one original
row changing in the same direction, A's upper D is the exact minimum
even without the single-switch restriction. The argument does not require
the new row's own bits to be monotone.

## 5. Explicit family and forced relative order

Use ground row order
a_1<...<a_m<c_1<...<c_m<b_1<...<b_m.
Let C={c_1,...,c_m}, B={b_1,...,b_m}. Use the following columns, denoted
by their positive row sets. Start with m columns
T_j=B ∪ {c_1,...,c_j} for j=0,...,m-1, and follow by
L_1,S_1,L_2,S_2,...,L_m,S_m, where
- L_i=C ∪ {a_1,...,a_(i-1)} ∪ {b_i,...,b_m};
- S_i={a_1,...,a_i} ∪ {b_i,...,b_m}.

A pair X,Y of columns in this order avoids the diagonal identity precisely
when all elements of X\Y exceed all elements of Y\X (vacuous if either
difference is empty). Check the displayed sets:
- T_j are nested.
- For T_j before L_i, the former's exclusive labels are right b's;
  the latter's are left a's or c's.
- For T_j before S_i the former's exclusive labels are c's or right b's;
  the latter's are left a's.
- Among pairs of L columns or S columns in increasing i, differences
  are right b's versus left a's.
- L_i before S_j (i≤j) has former's exclusive c's/right b's versus
  latter's left a's.
- S_i before L_j (i<j) has former's exclusive right b's versus
  latter's c's/left a's.

Thus every required pair is valid. In each adjacent L_i,S_i pair both
differences are nonempty (C versus a_i); in S_i,L_(i+1) both differences
are nonempty (b_i versus C). Their relative order is forced in *every*
diagonal-free column permutation preserving row order. By transitivity,
the entire alternating chain occurs as a subsequence in any such
permutation, even if the T columns move. All L degrees equal 2m and S
degrees equal m+1. The witness c_m alternates 1,0,1,0,... throughout
the chain, and aligns with every one of its 2m-1 degree jumps, all
of magnitude m-1. D now gives (2m-1)(m-1) new rows. In the chain alone
A attains exactly this number. In the full family the T prefix adds
at most m to the outer-padding upper, so the lower is asymptotically
tight even for this specific family.

The a-labels have different first appearances in the chain, the b-labels
different last appearances, and every c has its own T-prefix membership
pattern. No a or b row has the alternating c-pattern for m≥2;
a and b have distinct patterns (a_m appears only at the last S, b_1
disappears just after the first S, and in general a labels end at 1
while b labels start at 1 and a labels start at 0). Thus all 3m rows
are distinct. All columns are also distinct: L and S differ on C,
each L and each S changes marker subsets with i, and T_j are distinct,
have all b labels, no a labels, and not all c labels. The obstruction
survives exact clone quotienting. The Lean kernel checks
m²≤(2m-1)(m-1)+1 for m≥2, giving the explicit quadratic rate.
No claim is made about allowing arbitrary changes to the old row order.

## 6. Reproduction and scope

[Lean core](../sims/DegreeUniformizationAgent29.lean), blob
72e5d4e34d0691a805bb28f50fabb61ffa9b8598: six reported lemmas pass local
Lean 4.36.0-rc2 (outside padding compatibility, uniqueness of opposite
flip, conservation arithmetic, both compensation directions, quadratic
arithmetic); only propext and Quot.sound. The geometric level bound,
interval partition and full finite-family argument are analytical,
not kernel-formalized in this file.
[Exact JavaScript diagnostic](../sims/degree_uniformization_agent29.js),
blob 1b6b2784f1f304bd97c735f3df80e81bc392ebd6: 4,665 small diagonal-free
matrices, exact padding and stable-sweep checks, 27 explicit square
families, 4,136 compatible row pairs, all PASS. The finite diagnostic
does not establish the asymptotic theorem; the proof above does.

The external level theorem and canonical interval compression are
classical/previous results. New author-level contribution is the
degree-uniformization construction, exact-degree/approximate-profile
log-free implication, and the sharp quadratic arbitrary-padding obstruction.
Independent mathematical review and scoped priority assessment pending.
No new verified original count. The unrestricted O(n^(4/3)) partition
problem remains open. Next investigate decomposition into low-variation
or low-occupied-level submatrices, rather than uniformizing an entire
arbitrary matrix.
