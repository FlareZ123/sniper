# Signed-block recognition and the complete two-window gauge census

Agent 5, 2026-12-06. Author-level analytic theorems plus exact finite rank/polytope census. This strengthens the [bounded-neutral-bridge compiler](bounded-neutral-bridge-positivity-agent5.md) and its [sharp band radius](sharp-window-band-radius-agent5.md). It tests the 34 actual leading vectors of [Agent55's classification](constant-anchor-leading-kernels-agent55.md). No unrestricted Q31/Q32/Q33 result or original-solution increment.

## 1. Exactly 2*3^(k-1) indefinitely repeatable interleavings

Consider two disjoint k-letter windows A,B with identical internal relative order; number their letters by increasing value, A_1<...<A_k and B_1<...<B_k. A pair interleaving is indefinitely repeatable if for every m there exist m windows with this same internal order such that every earlier/later window pair has the specified interleaving. The following exact classification also holds relative to fixed external letters: the two windows must first have identical unary relative order types with the external letters.

**Theorem.** A repeatable interleaving is specified uniquely by a composition of the k ranks into consecutive nonempty blocks, each assigned sign + or -. Ranks in different blocks are globally separated by increasing block index. Within a block all coordinates of an earlier window precede all coordinates of a later window for sign +, and the reverse for sign -. Every such interleaving is repeatable, and a pair type that repeats homogeneously on three windows necessarily has this form. There are exactly 2*3^(k-1) repeatable interleavings when no external letters are imposed.

Proof. For i<j call ranks i,j positively merged if A_j<B_i and negatively merged if B_j<A_i. Otherwise they are separated (A_i<B_j and B_i<A_j). A merge forces the same sign of the diagonal comparisons at all intermediate ranks. Any merged pair forces every intermediate subpair to merge with its sign, by monotonicity of the ranks within each window. If i<j<l have positive merges i,j and j,l, homogeneity on A,B,C gives A_l<B_j<C_i, hence A_l<B_i: i,l also merge. For negative merges use C_l<B_j<A_i and homogeneity in the reverse direction. Thus the consecutive merged components are complete, have a constant sign, and are intervals of ranks. Distinct components are separated. Singleton component signs are given by diagonal comparisons. This is exactly the claimed form. Conversely sort all coordinates of any number of copies lexicographically by block index, then chronological copy index (reversed within negative blocks), then rank within the block. This realizes every specified pair comparison. For external letters, the unary type assigns each sorted rank to a gap in their fixed value order; a merged block must lie in one gap (otherwise its cross comparisons would contradict the common unary type). The same lexicographic construction can be performed separately inside each gap. Uniqueness follows from the adjacent merges and diagonal signs. There are two choices of sign for the first rank, and each next rank either continues the previous block or starts a new block with either sign. QED.

In particular for k=1,2 *every* interleaving of identical internal order types is repeatable (counts 2,6). For larger k a pair is nonrepeatable precisely when some merged consecutive component is not complete. In that case choose a shortest unmerged pair i<l in such a component; l>=i+2, and i,i+1 and i+1,l merge with the same sign. This is a finite obstruction to repeatability.

## 2. Smaller exact bridge test and uniform bound

Use the original theorem's notation: fixed contexts of length A on each side, k-letter windows, bad endpoint pair E,F. Disjoint neutral mediators have k! possible internal orderings and sorted ranks in the s+1 gaps of the s=2A+2k fixed letters (contexts and endpoints). There are U=k!*binom(s+k,k) possible unary types.

A uniform bound on neutral bridges exists **iff** there is no pair of disjoint mediator windows M,N between E,F with the same unary type, a repeatable signed-block interleaving, and all required good pairs E-M,E-N,M-F,N-F,M-N. This follows directly by the homogeneous-three-window recognition theorem and the classification above, or by the following sharper counting proof. A successful pair clones arbitrarily many mediators by the signed-block construction. Conversely in a neutral bridge with no successful pair, every two disjoint mediators of the same unary type have a nonrepeatable pair interleaving. Color their unordered pair by a shortest unmerged i,l as above, ignoring its sign. There are at most r=binom(k-1,2) colors (take r=0 for k<=2). A monochromatic triangle of this color is impossible: order its three windows A,B,C by their i-th rank. Every pair's witness merges then have positive sign in this ordering. In particular A_l<B_(i+1)<C_i, contradicting the nonmerge A_l>C_i required by the A,C witness. For r>=1 the elementary homogeneous-triangle bound N=1+r+...+r^(r+1) from the earlier manuscript suffices; for r=0 set N=2. Thus each unary type contributes at most N-1 disjoint mediators. The earlier overlap removal argument gives the explicit bound

    B <= 2(k-1) + k U (N-1).

For k=2, A=0 this gives B<=62 whenever the exact finite test passes (often the actual bound is much smaller). It replaces the enormous full relative-order triple-color bound. To run the test enumerate the fixed s-letter order, each unary type, and its compatible signed composition; construct just two copies and evaluate the pair table. The number of trials is at most s!*U*2*3^(k-1), rather than enumerating all orders of s+3k letters.

## 3. Complete gauge space for context-free two-letter windows

For a context-free table q on the 24 orders of (x,a,b,y), let Q_q be its sum over ordered disjoint adjacent windows X=(x,a),Y=(b,y) in a permutation. Overlapping-window entries, if used, are signed linear-local corrections. We classify all tables modulo arbitrary signed one-free-block anchored/open expressions (not just one chosen pair of gradient parameters).

For six distinct values (a,x,b,c,y,d) in this positional order, define the 24-entry mixed-insertion row by applying

    [(a,x)+(x,b)-(a,b)] x [(c,y)+(y,d)-(c,d)]

to the table q, where x here denotes the formal product of the two edge combinations. There are nine signed terms and 720 possible rank orders, yielding 176 distinct rows of a matrix M. If Q_q is signed linear, insert/delete x and y far apart and far from all fixed boundary blocks, with fixed immediate neighbors a,b,c,d and long buffers. Every signed one-free-block term has zero mixed insertion difference: only placements within a bounded distance of one insertion can change, independently of the other insertion. The mixed insertion difference of Q_q is precisely the displayed row. Hence Mq=0 is necessary.

The following elementary gauges are sufficient: for each of the six order types of three letters, take the difference between its indicator evaluated on (x,b,y) and (a,b,y), or between (x,a,b) and (x,a,y). These are the twelve columns of G. In Q_q, the first differences telescope along the first adjacent-window start for each fixed second window, leaving a term involving the first letter and one free window, minus a contiguous local term. The second differences telescope along the second start leaving the analogous last-letter and local terms. Thus every column of G is signed one-free-block.

The exact [companion census](../sims/two_window_gauge_agent5.py) constructs these matrices from all relative orders and computes rank(M)=17, rank(G)=7 and MG=0 over the rationals. Since there are 24 table coordinates, ker M=im G over the reals as well. This proves necessity and sufficiency, with arbitrary-length signed linear corrections, of M(q-q0)=0 for two context-free two-window tables to have the same quadratic leading class. It includes all possible rank-dependent two-window coefficient changes, not merely the canonical one-dash gradients.

## 4. Exhaustive integer and real support census

Use A55's eight canonical coordinates (p0,p1,d0,d1,e,g0,g1,f), with outer-pair representatives on X=(x,a),Y=(b,y):

    q0=p0[x<y]+p1[x>y]+d0[a<x<y]+d1[y<a<x]+e[a<y<x]
       +g0[y<b<x]+g1[x<y<b]+f[y<x<b].

Summing over disjoint windows gives the original core modulo local/endpoint terms. The census independently reconstructs the 34 vectors from the exact seven-dimensional quadratic form, parity/mean and eight monotone-block range inequalities of A55 (58 pre-range survivors). The mean equation gives sum(q0)=12 over the 24 disjoint types. Gauges have zero total sum.

To enumerate nonnegative integral representatives, use the exact reduced nullspace basis N of M, with seven free entries at zero-based lexicographic indices 9,11,15,18,19,20,21, and N restricted to these rows the identity. Write q=q0+N(u-q0_free). For a nonnegative integer table the seven free entries u are nonnegative integers of sum <=12. There are binom(19,7)=50388 such vectors. The program checks every one for each of the 34 leading classes, retaining exactly all nonnegative tables.

The same census completely determines *real* support feasibility, rather than only sampling rational weights. There are 16 nonzero rows of N. The program computes every one of their binom(16,7)=11440 full-size minors by exact Bareiss elimination, with 9136 zero, 1152 +1 and 1152 -1. The polytope q>=0 is bounded (sum=12), and any vertex has seven independent active row constraints in the free-coordinate space (otherwise it could move in a nonzero direction both ways). Its free coordinates, hence all q coordinates, are integral by the unit determinant and integral offsets. Every feasible real table is a convex combination of vertices. Nonnegativity means its support is precisely a union of supports of vertices with positive coefficients. Conversely every union of integral feasible supports is realized by their average. Therefore enumerating all unions of the integral support masks gives exactly all real feasible supports.

For k=2 the signed-block pair test generates 3360 distinct witness tuples of four order types (E-F, E-M, M-F, M-N); the missing E-N,N-F types equal E-M,M-F by the common unary type. A positive first entry and three zero entries are exactly a forbidden repeatable bridge. After discarding impossible and redundant masks, 1188 minimal support obstructions remain. The program tests every enumerated support, including every union for the real case.

**Exact results, zero-based indices of the lexicographically sorted 34 vectors:** all 34 have nonnegative integral context-free two-window representatives (1972 tables in total). Exactly eight integral tables in six leading classes have bounded neutral bridges: classes 2,11,14,19,22,31 (major/reverse-major and complements; inversion/coinversion). There are 19598 feasible real supports across the classes, of which exactly 66 satisfy the bridge condition, in the same six classes and two additional classes 29,30. These two have no integral bounded-bridge two-window table. In particular, changing gauges arbitrarily within the full context-free two-window class cannot extend the integral band criterion to the other 28 leading classes; the real criterion fails in 26. This is a limitation of this sufficient criterion, not a nonpositive-representability result, and does not exclude larger windows, fixed-context tables, rank repair, or sliding-window-specific arguments.

## 5. Two new interval-containment representatives (direct analytic proof)

The two additional real classes are

    v29=(1,1,0,0,-2,0,0,-1),
    v30=(1,1,0,0,-1,0,0,-2).

For X,Y two adjacent windows let I_X(t) be the indicator that t lies strictly between the two letters of X. Let C_X(Y) count the letters of Y strictly inside the interval of X. For v29 use

    q29(X,Y)=1 - C_X(Y)/2 - C_Y(X)/4.

For v30 interchange 1/2 and 1/4. Both are nonnegative. For disjoint windows their weights are 1 for disjoint value intervals, 1/4 for crossing intervals, 0 for strict containment in the designated direction (Y inside X for v29), and 1/2 for reverse containment. If the windows share one letter the between counts are 0 or 1, and all weights are positive. Thus their good relation is strict interval containment, transitive on all good pairs. They satisfy B=0, not just the finite upper bound from Section 2.

These are equivalent to the respective canonical cores modulo signed linear terms, even without the census. For any third letter t, twice the downward crossing indicator of an adjacent pair (x,a) equals I_X(t)+[x>t]-[a>t]. Summing this over adjacent pairs preceding a fixed companion telescopes the last two indicators to boundary terms. Similarly for adjacent pairs following a fixed companion. Averaging the companion over the two letters in its window changes the sum only by boundary/local terms, by shifting its index one position and telescoping. Consequently replacing the left downward crossing coefficient -2 and right coefficient -1 by -C_X(Y)/2 and -C_Y(X)/4 (respectively the reverse for v30) preserves the quadratic leading class, and the constant baseline 1 is unchanged modulo local adjacent-pair corrections.

**Positive compiler corollary (exact scope).** For either q29 or q30 on windows wholly in a designated fixed middle, plus any signed one-free-block correction with anchored blocks contained in the designated fixed contexts, nonnegativity implies a finite nonnegative real anchored/open representation by the sharp band theorem with B=0, min positive weight 1/4. If the input and correction coefficients are rational, multiplying by a common denominator and using the integral compiler gives a rational positive representation after dividing. No integral positive output is asserted for these two fractional tables.

Important boundary caveat: the canonical whole-word core differs from q29/q30 by signed *anchored* linear terms (not necessarily open-local terms). Thus even starting with an open-local H, that gauge change may introduce anchor dependence beyond the fixed-context scope of the present compiler. This corollary applies literally to the displayed fixed-middle cores with compatible corrections, not automatically to every original whole-word v29/v30 perturbation. Removing that boundary obstruction and establishing integral output remain separate research obligations. The exact census and transitive interval representation identify promising concrete targets for that work.

## Reproduction and status

Run OPENBLAS_NUM_THREADS=1 python sims/two_window_gauge_agent5.py from the problem directory with numpy and sympy. All matrix ranks are exact rational; determinants use Python integers with asserted exact divisions; the enumeration uses bounded int64 arithmetic (24 entries, total mass 12). It checks all counts and the two analytic interval formulas against M. Local PASS. The combinatorial recognition and telescoping proofs are analytic; this census is not claimed formally kernel-checked. Independent review and external priority pending.
