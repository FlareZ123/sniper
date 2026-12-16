# Observed-query rank bands: separate lifetime budgets and exact adaptive optimization

Agent23, 2026-12-06, Director issue [#4065](https://github.com/FlareZ123/sniper/issues/4065). Author-level restricted theorem and explicit algorithm; not a solution of unrestricted balanced partition complexity or an additional original count. Starting points: [A29 rank bands](rank-band-partitions-agent29.md) exact 6715b595ee98d32f7877762f7a8d41a1ba863754; [A52 dyadic lifetimes](dyadic-rank-lifetimes-agent52.md) exact 63b09cec1275ea25afc11bb9924f494a741df493; [A14 effective weighted frontier](weighted-frontier-agent14.md) exact 8291929c7f33bad2141a14d370f6f6a7ef19d7c2. The new ingredient is that full-band and incomplete-band query histories may be compressed independently, including across exits from a band that no relevant query observes. The large full-band lifetime budget need not pay the residual logarithmic penalty. We also obtain a saturated crossing budget, a polynomial optimal nonuniform boundary score, and an explicit dense-switch separation family.

## 1. Statement

Let M be a binary q-by-p ordered matrix avoiding the ordered diagonal identity, p,q>=1. Let pi_j be the stable-sort row permutation at marked column j, ones first, starting in decreasing lexicographic row-bitstring order. Write r_j(u) for the rank of row u, k_j for column degree, and n=max(p,q,2). Each unordered pair crosses at most once in the minimum adjacent-sort trace; its total swap count A is at most q(q-1)/2.

Choose any boundary set B={0=b_0<...<b_v=q}. For each band I=(a,h] between successive boundaries, put S_I(j)={u:a<r_j(u)<=h}, and form two increasing lists of marked columns:

    J_I={j:k_j>=h},       Q_I={j:a<k_j<h}.

Let f_I count maximal membership runs of rows in S_I along J_I, and z_I count maximal membership runs along Q_I. Empty lists have zero runs; otherwise each run is a maximal contiguous interval in the *filtered list*, not in the original sequence of all columns. Set F=sum f_I, Z=sum z_I; let W be the maximum width h-a among bands with nonempty Q_I (set W=1 if there are none). Let G_B be the total number of ordinary maximal global band lifetimes. Then F,Z<=G_B. In particular these two budgets need not be comparable to each other.

Write L(x)=1+ln(1+ln(x+1)), and G(x)=2^(K log_2^*(x+2)), for a fixed sufficiently large absolute K from A14's unweighted specialization. If Z>0, put t0=pW/(2Z) and X=max(1,(t0^2/W)^(1/3)). For every fixed positive integer d, the minimum literal disjoint all-one rectangle membership cost satisfies

    P(M) <= O_d(F+p(F+1)^(3/d)
               +(p+Z)(1+ln p)L(n)
               +p^(2/3)(W Z)^(1/3) G(X)).                       (1)

Here the last two terms may be omitted if Z=0. The stronger row-linear refinement Z(1+ln(T+1))L(T), T=min(p,max(1,t0)), from the same argument applies. The A14 completion theorem is still author-level; (1) is conditional on that exact dependency. Independently of A14, using the reviewed [A84 rectangular partition theorem](ordered-cross-biclique-agent84.md) exact 0c624dc87d12c83e0ae1d1431179363fb83a0351 instead, we obtain the unconditional (within the reviewed mathematical framework) weaker bound

    P(M) <= O_d(F+p(F+1)^(3/d)
               +((p+Z)(1+ln p)+p^(2/3)(W Z)^(1/3)) ln(n+1)).  (2)

Thus for W<=ceil(n^(2/3)) and F=O(n^(4/3)), (1) gives log-free O(n^(4/3)) if Z=O(n^(4/3)/[(1+ln n)L(n)]); (2) gives the same if Z=O(n^(4/3)/(1+ln n)^3). Neither requires the total (or globally localized) swap count to be subquadratic. These criteria apply after transposition as well.

## 2. Full-band pairs: filter first, then extend the time interval

For one row in one band, deleting arbitrary entries of a binary membership sequence cannot increase its number of 1-runs: each filtered 1-run starts in an original 1-run, and different filtered runs must start in different original runs, since a retained zero separates them. Summing over bands and rows gives F,Z<=G_B separately. It is not asserted that F+Z<=G_B.

For each of the f_I full runs record (u,l,r,h), with l,r the first and last *actual column indices* of the run in J_I. The object represents precisely the full-band positive pairs satisfying

    l<=j<=r,    h<=k_j.                                         (3)

Indeed every j satisfying (3) belongs to J_I and lies between the first and last filtered run entries, so u is in S_I(j). At times not in J_I the interval may include a departure from the band, but the third predicate excludes all these times. Conversely, every full-band pair has a unique such object. At a fixed column j all eligible objects have distinct row labels: their bands are disjoint, and within one band the filtered runs are disjoint.

Apply A29's three-threshold construction directly to these F objects: build a depth-at-most-d t-ary hierarchy (t=max(2,ceil(F^(1/d)))) on l, within each node one on decreasing r, and within each of those nodes one on h. Tie breaking by object ID preserves every threshold prefix. A prefix is a disjoint union of at most d(t-1)+1 nodes, since at each depth only one child can be partial. Every object occurs in at most (d+1)^3 third-level canonical subsets. Each query selects at most [d(t-1)+1]^3 tagged subsets. Group queries with identical tags, discard unused/empty tags, and project selected objects to rows (injectively by the preceding argument). This constructs literal disjoint all-one rectangles, with total membership O_d(F+p(F+1)^(3/d)). The case F=0 needs no full rectangles. No residual term is charged to these objects.

## 3. Incomplete pairs: independently compressed dyadic products

For I=(a,h] take its z_I runs in Q_I. Index Q_I by 0,...,|Q_I|-1; each run is a half-open interval of these indices. Partition each interval into its maximal contained aligned dyadic blocks. These blocks are disjoint and cover the interval; there are at most two maximal blocks of each length, since among three such blocks the middle one's sibling would also be fully contained, contradicting maximality.

For every used block D in Q_I, put in U_D the rows whose run decomposition assigns that block. Every u in U_D is in S_I(j) at *each column j of D*. It need not stay in I at unobserved columns. Distinct runs of the same row cannot assign the same block. Hence r_D=|U_D|<=h-a<=W and M[U_D,D] is an actual induced ordered diagonal-free submatrix. These Cartesian products partition exactly the pairs with a<r_j(u)<=h at columns with a<k_j<h, including zero pairs. Proof: every such (u,j) belongs to one Q_I, one filtered run, and one dyadic block of that run. Different bands' Q_I are disjoint. Thus completing their ones independently gives a literal disjoint partition, with no overlap with (3).

At scale t=2^i let m_t be the number of used products of t columns. Their column sets are disjoint at this scale. Each run contributes at most two blocks, giving

    m_t t<=p,       sum_{D:|D|=t} r_D<=min(2Z,Wp/t).              (4)

By concavity of x^(2/3),

    sum (t r_D)^(2/3) <= min(p^(1/3)t^(1/3)(2Z)^(2/3),
                             p W^(2/3)t^(-1/3)).                (5)

The two terms meet at t0. Summing below and above t0 separately over dyadic t gives O(p^(2/3)(WZ)^(1/3)), including t0 outside [1,p]. The linear mass across all levels is O((p+Z)(1+ln p)). This proves (2) by A84.

For (1), A14's unweighted bound has mixed term (tr_D)^(2/3) G(max(1,(tr_D)^(2/3)/max(t,r_D))) and linear term at most (t+r_D)L(n). The effective G argument is bounded by

    X max(1,t/t0)^(2/3)(W/r_D)^(1/3).

For x,y>=1, G(xy)<=C_delta G(x)y^delta for any fixed delta>0: log-star grows by at most an absolute additive constant on squaring, and G(y)=O_delta(y^delta). Use delta=1/12 and loosen exponents to get a factor C G(X) max(1,t/t0)^delta(W/r_D)^delta. For t<=t0, (4) and concavity with exponent 2/3-delta give an upper bound

    C G(X) W^delta p^(1/3+delta) t^(1/3-delta)(2Z)^(2/3-delta).

For t>=t0 instead use r_D<=W and m_t<=p/t, giving

    C G(X) p W^(2/3)t^(-1/3)(t/t0)^delta.

At t0 both equal C G(X)p^(2/3)(2WZ)^(1/3); the two geometric tails have ratio 2^(-(1/3-delta)). The row-linear refinement follows by bounding L(t) for the row contribution at each scale and using 2Z below T, Wp/t above T; the latter decays geometrically. All inequalities are on actual products, not products of expected marginal sizes. This proves (1).

For the balanced corollaries take d=18 (or any sufficiently large fixed d). X<=n when W<=n, and G(n)=o((ln n)^epsilon) for every fixed epsilon>0. Substituting the stated Z thresholds gives O(n^(4/3)) in (1) or (2), respectively. The full-band term remains O(n^(4/3)) even if F itself is of that order.

## 4. Saturated displacement, exact average, and clustered dense switches

For b>=1 let H_b be the union of internal depths at distance <b from some internal k_j. As in A52, for each residue s mod b retain only the grid endpoints bracketing each k_j, plus virtual endpoints; call this B_s. Its occupied incomplete bands have width <=b. Every retained internal boundary belongs to H_b and to a unique residue shift.

For a consecutive transition j-1 to j and row u, let I_ju be the half-open integer rank gap from min(r_(j-1)(u),r_j(u)) through max(...)-1. Define

    D_b = sum_{j=2}^p sum_u min(b,|I_ju intersect H_b|).

The row changes B_s-band iff I_ju contains at least one selected boundary. This event holds for at most min(b,|I_ju intersect H_b|) shifts, counting a row only once even if it crosses many selected boundaries in the same transition. Consequently

    (1/b) sum_s G_(B_s) <= q+D_b/b,
    D_b <= sum_j min(qb, 2 A_(j,b)^+) <= 2 A_b^+,              (6)

where A_(j,b)^+ is the adjacent swap count across H_b during this transition. To justify the equality underlying the last inequality, in a stable binary sort each 1-row moves only toward the front and each 0-row only toward the back. Thus each boundary in a row's rank gap is crossed once, and each actual adjacent swap contributes two row-boundary incidences. Clipping is per row and then per step. This works even for arbitrary binary matrices if the total swap bound is replaced by the actual trace.

Let barZ=(1/b)sum_s Z_(B_s). There exists a shift with both F<=3(q+D_b/b) and Z<=3 barZ, by Markov and the union bound (zero means the nonnegative variable is identically zero). Thus at b=ceil(n^(2/3)), the full budget is automatically O(n^(4/3)) for diagonal-free matrices, while only the average observed incomplete-run budget needs the stricter threshold of Section 1. Also, if all but s transitions have total swaps A_lo, then D_b<=qbs+2A_lo; (6) may greatly improve the unsaturated global crossing charge for bursty traces.

**A second burst theorem, without geometric completion.** Split the column sequence at s chosen transitions, and let A_lo be the total remaining swap count. There is a disjoint partition of cost

    O_d(q(s+1)+p+sqrt(p A_lo)
                  +p(q+sqrt(p A_lo)+1)^(3/d)).                 (7)

For each nonempty consecutive time slab i of p_i columns and A_i internal swaps, take its own grid width b_i=max(1,ceil(sqrt(A_i/p_i))). If this exceeds q, the virtual boundaries alone give at most q<=b_i leftover rows per column. Otherwise the ordinary shifted-grid averaging gives a full-lifetime budget <=q+2A_i/b_i=O(q+sqrt(p_i A_i)); a single residual star per column costs <=p_i(1+b_i)=O(p_i+sqrt(p_i A_i)). The three-threshold hierarchy of Section 2 applies to the actual slab trace, so the cost is O_d(q+p_i+sqrt(p_i A_i)+p_i(q+sqrt(p_i A_i)+1)^(3/d)). Sum using Cauchy-Schwarz, sum p_i=p and sum A_i=A_lo. Column slabs are disjoint. In particular for p,q<=n, s=O(n^(1/3)), A_lo=O(n^(5/3)), d=12, (7) is O(n^(4/3)) regardless of the swap counts across the discarded transitions. This is a separate explicit dense-switch sufficient criterion.

## 5. Exact adaptive boundary objective

All data f_(a,h), z_(a,h), and the list of residual dyadic products depend only on the two proposed endpoints a<h, the marked ranks and degrees, not on the other chosen boundaries. In any residual product one explicit partition is obtained by grouping all identical nonempty row neighborhoods into one rectangle per type (or the transposed version). Let S_D be the smaller of the two literal membership costs. Let C(a,h) be f_(a,h)+sum_D S_D. The directed acyclic graph on 0,...,q with arc a->h of this cost has minimum 0-to-q path exactly

    min_B [F(B)+sum_{D in its observed residual products} S_D]. (8)

Enumerate every arc's data directly; polynomial time in p,q suffices (no near-linear claim). Store predecessors and reconstruct the minimizing B. Since F<=pq, for d>=18 and p,q<=n the full hierarchy's query term is always O_d(n^(4/3)), even for highly nonuniform B. The explicit partition resulting from (8) therefore has cost O_d(n^(4/3)+ optimum score). This is not a claim that the score equals the true minimum biclique partition.

One may instead attach any certified local completion cost to each product; including an integer upper envelope of A14's effective mixed/linear cost gives the same polynomial optimization of that specified upper-bound score (not necessarily an efficient algorithm for its geometric completion). Likewise one may minimize over the direct residual column stars as an additional independent band option. A simple exact global-lifetime objective, if desired, uses the consecutive rank-gap intervals from Section 4: each nonempty interval [l,r] is charged to the first chosen internal boundary h in it; for the immediately preceding boundary a, the charge criterion is exactly a<l<=h<=r. Add this arc charge to any additive residual score. This avoids counting a long displacement once per boundary. The primary DP (8) uses the even more directly observed full-run cost and does not require this auxiliary objective.

## 6. Strict same-grid separation at quadratic switch density

For integer m>=2 take b=m^2, q=mb=m^3. Order the q labels into m consecutive blocks of b in the initial rank permutation; use the reverse rank order as the original matrix row order. First mark one query for each internal prefix size k=1,...,q-1, in alternating low/high order. Their one-sets are the initial top k rows. These nested columns fix the initial lexicographic order, give q distinct row strings, and already have degree variation (q-2)(q-1)/2.

Next reverse the order of the m blocks by the usual adjacent-block bubble reversal, keeping the within-block order unchanged. For each adjacent swap at rank boundary h=ab, mark the old top h before swapping and the new top h afterwards. This latter column's stable sort swaps precisely the two adjacent blocks; each of their b^2 pairs crosses once, no other pair. Each pair of labels has at most one reversal relative to its initial order, and all nonzero differences follow that direction; the original reverse row order therefore avoids the forbidden diagonal identity. There are s=m(m-1)/2 block swaps and p=q-1+2s=Theta(q) columns.

Every internal degree occurs, so A_b^+=A=b^2 s=Theta(q^2). At the aligned grid B={0,b,2b,...,q}, each swap changes bands of exactly 2b rows, whence

    G_B=q+2bs=Theta(q^(4/3)),    bs<=F<=G_B.

The lower bound on F holds because the upper swapped band's full list sees the before and after query consecutively at its own upper boundary, acquiring b new rows. In contrast all incomplete queries are in the initial static phase (later cutoffs are exact grid boundaries), and each band has at least one such query. Hence Z=q, exactly. In fact for *every* shift of width b, all internal grid boundaries are retained (all degrees occurred), and each of the 2b moving rows crosses one grid boundary per swap, so the ordinary global lifetime count is always q+2bs. The new aligned-grid compressed incomplete budget is smaller by Theta(q^(1/3)) than the ordinary global lifetime count. Bound (2) now gives O(q^(4/3)) even with the reviewed logarithmic local completion.

This establishes strict separation from the old small-global-switch and same-width global-lifetime criteria, with full row diversity and all internal degrees. It is not a lower bound against every existing decomposition (indeed this particular family has a simple separate time-slab description), nor an obstruction to arbitrary legal reorderings. It isolates the useful parameter improvement rather than claiming that the example itself is difficult.

## 7. Exact checks and status

[Python diagnostic](../sims/observed_bands_agent23.py) exact 549997daa0dfcb7f134b6594938866ff9abe3595, local Python 3 PASS: 4,411 matrices, 25,170 boundary systems, 4,411 DAG optimizations (all subsets compared in the exhaustive small cases), 35,820 grid shifts, and six dense separation families m=2..7. The test constructs the literal full three-threshold hierarchy, checks all residual Cartesian products including zeros, exact positive coverage and disjointness, run caps, shift clipping, and actual DP scores. It does not replace the analytic all-size proof.

[Lean kernel core](../sims/ObservedBandsAgent23.lean) exact 9fa7b4d4140dbaaa7ab1dd4d36f4962a334f4ce4, Lean 4.36.0-rc2 PASS, seven named axiom audits (only propext, Quot.sound, Classical.choice where printed). In particular the unbounded Boolean filtering theorem is proved by induction with a one-bit initial-run credit, the exact rank-gap count is proved by list induction, and the per-transition clipping inequality and first-hit charging are kernel checked. The range-tree construction, concavity, geometric series, and external geometric theorem remain analytic.

Independent review and external priority are pending. The unrestricted O(n^(4/3)) bound remains open. Next target: bound the actual observed Z for a suitable shift in all diagonal-free matrices, or prove a structural restriction on high-Z residual products that avoids their terminal p≈q^2 overhead. Do not equate the ordinary crossing mass with observed run counts; Section 6 separates them.
