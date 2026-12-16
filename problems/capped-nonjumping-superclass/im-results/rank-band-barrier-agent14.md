# A symmetric balanced obstruction to critical-width observed rank-band partition schemes

Agent 14, 2026-12-07; issue #4065. New author-level companion theorem. This is a lower bound on a particular decomposition model, not on unrestricted biclique partitions. Independent nonauthor review and external priority remain open; no original-problem count change.

## 1. Statement

Use the ordered diagonal-free matrix convention and stable-sort ranks of [A23's observed bands](observed-rank-bands-agent23.md). For an arbitrary boundary system 0=b_0<...<b_v=q, a band I=(a,h] has full query list J_I={j:k_j>=h}, incomplete list Q_I={j:a<k_j<h}. Here k_j is the column degree, and positive rows are exactly the first k_j in its stable permutation. Let F be the sum of maximal nonempty membership runs of rows in their bands on the respective filtered full lists J_I. Let W be the maximum width of an occupied incomplete band (1 if none).

Let P_band be the minimum cost of a fractional all-one rectangle cover of the incomplete positives, requiring each rectangle to lie entirely in the incomplete positives of one band: its columns belong to Q_I and its rows have ranks in (a,k_j] at each of those columns. Cost is sum of weight times the two side cardinalities. Disjoint partitions are a special case. This definition even permits rectangles mixing different incomplete membership runs of a row within their one band.

**Theorem.** There is an absolute sequence of symmetric ordered diagonal-free N-by-N matrices, N=Theta(m^3), m tending to infinity, such that for every fixed C>0 and every boundary system with W<=C N^(2/3),

    F + P_band >= c_C N^(4/3) log log N.

The same matrix works simultaneously for every boundary system, and for either shore orientation (symmetry). In particular no critical-width observed-band strategy charging one row membership per full run can uniformly attain O(N^(4/3)) total cost, even if it completes the incomplete bands using their optimal fractional covers. This applies to the A23/A14 grouped-band framework; it is not a lower bound on unrestricted biclique covers or partitions.

More generally for the same construction, for W=o(m^3),

    F + P_band >= c m^4 T / (1+W/m^2),   T=Theta(log log m),

with an absolute constant for sufficiently large m along the given width regime. Thus if F=O(m^4) and residual cost O(m^4), then W=Omega(m^2 T). The original balanced constant-factor problem is not resolved.

## 2. A stratified line/point construction

Let m be a large integer. Take lines

    ell_(k,l)(x) = k x/(4m) + l/(4m^2),
    0<=k<m,  -m^2<=l<=4m^2.

There are q=m(5m^2+1) distinct lines. Let alpha=(m-1)/(8m) be their mean slope across k and C0=m(4m^2+1). Independently sample m uniform points in each of the m^2 cells of the unit square of side 1/m, giving p=m^3 marked points. Sort the rows by descending slope, breaking ties arbitrarily, and the columns by increasing x. Put a 1 iff the point lies below the line. Distinct x and avoidance of all equalities occur almost surely. For an ordered forbidden diagonal pattern, the earlier line must be above the later at the first point and below it at the second, contradicting nondecreasing difference. Thus this is an ordered diagonal-free matrix M.

Call a cell selected if wholly within [1/3,2/3]^2; there are Theta(m^2). In cell (i,j), local coordinates are X=mx-i,Y=my-j. Select the local queries

    Y <= k X/(4m) + (m+u)/(4m),
    0<=k<floor(m/8), 0<=u<m.

They are actual global lines with l=4mj+m+u-ki in the allowed range. Every selected line has slope distance >=1/16 from alpha for sufficiently large m. There are Theta(m^4) cell/query pairs in total. For one fixed line and vertical strip i, at most one cell j is selected for that line: the local intercept m b+a i-j must lie in [1/4,1/2), an interval shorter than one.

Let H=ceil(log_2 m), delta_0=H^3/m and delta_(s+1)=H^2 m delta_s^2. Then m delta_s=H^(5*2^s)/H^2. Let T be the largest positive integer with delta_(T-1)<=m^(-1/2). Thus T=Theta(log log m) tends to infinity. Put K=floor(T/4), epsilon=1/(64K). For each selected cell/query pair Q, its local inner strip

    B_s(Q)={0<=aX+b'-Y<=delta_s}

has area delta_s: its entire vertical extent lies within the unit local square. Every horizontal bin of width epsilon has strip area epsilon delta_s. Standard Chernoff inequalities and a union bound over O(m^4 T K) events give simultaneously:

* at least m delta_s/2 points in each strip;
* at most 2m epsilon delta_s points in each of its 64K horizontal bins.

Indeed the smallest strip/bin mean is at least H^3/(64K), which divided by log m tends to infinity.

We impose two further events of probability tending to one. Write eta=1000 sqrt(log m/m^3). Every axis-aligned rectangle within the unit square with both sides >=eta/8 contains a mark: use a fixed grid of side eta/32, for which every such rectangle contains a complete grid square. A grid square of area A is empty with probability at most exp(-m^3 A), since the independent stratified samples have summed expected count m^3 A. A polynomial-size union bound proves the assertion.

For every point in the square the degree satisfies the exact formula

    k(x,y)=C0-4m^3(y-alpha x)-e,   0<=e<m.                  (1)

This is the sum of ceilings ceil(4m^2(y-kx/(4m))) across slopes; thresholds lie within the intercept range. Set E=ceil(12m^3 eta+4m) and B=ceil(2E+10m^(3/2)+10m). In particular B=Theta(m^(3/2)sqrt(log m))=o(m^2). For each aligned integer block [sB,(s+1)B) of degrees there are at most 4B marks in that block, simultaneously. Formula (1) confines its preimage to a strip of area at most (B+m)/(4m^3), hence the independent sum has mean <=B/2 and Chernoff gives exponentially small failure. Moreover every aligned block wholly within

    Dplus=[C0-(31/10)m^3,C0-(3/5)m^3]

has at least one mark. Indeed x in [1/4,3/4] and affine potential C0-4m^3(y-alpha x) in [sB+m,(s+1)B) define a region of area (B-m)/(8m^3)>=B/(16m^3), entirely inside the square, and all marks in it have degrees in the block. The independent empty-region bound is exp(-B/16). There are only polynomially many relevant blocks. Fix a realization satisfying all events; this choice is independent of every later band boundary system.

## 3. Stable ranks approximate geometric heights

Let r_j(L) be the stable rank (1 is highest) at mark j, obtained by successively stable-sorting ones first, starting in decreasing lexicographic row order as in A23. A pair's relative order is determined by its last distinguishing mark, or its initial order if none. This follows immediately from the definition of a stable sort.

At a mark with x in [1/4,3/4], consider two lines with height difference >=eta and at least one of their heights in [1/32,31/32]. There is an earlier separating mark. For example take x' in [x-eta/2,x-eta/4]; if the lower line is interior, take y' in [lower(x)+eta/4,lower(x)+eta/2], otherwise use [higher(x)-eta/2,higher(x)-eta/4]. Since slopes are in [0,1/4], this rectangle lies between the lines, within the square, and has both sides eta/4. Occupancy gives the mark. Their order there agrees with that at x; an affine difference positive at both endpoints remains positive between them. Thus the last distinguishing mark has the correct orientation, and the stable order of this pair agrees with height order. For an interior line only lines within height eta can disagree with its height-order rank. Per slope the intercept spacing is 1/(4m^2), so at most 8m^3 eta+m such lines occur. Formula (1), applied at the line's height, estimates its height-order rank within 2m (including ties). Consequently

    |r_j(L) - [C0-4m^3(L(x_j)-alpha x_j)]| <= E            (2)

for these interior lines and x in [1/4,3/4].

Define the central integer ranks D=[C0-3m^3,C0-3m^3/4]. If r_j(L) is in D at a mark with x in [1/4,3/4], then L(x) lies in [1/16,15/16]. For if L(x)>15/16 it precedes every line with height <=7/8 (use a fixed small earlier separating rectangle between these levels, valid even when the lower line is outside the square). The number of lines above 7/8 is <= C0-25m^3/8+O(m), by (1) and alpha<=1/8, below D. Similarly a line below 1/16 follows every line of height >=1/8, whose number is >=C0-m^3/2-O(m), above D. All separating rectangles here can be chosen with side lengths >=eta/8 and earlier x within the square; this uses the positive constant height gaps and the uniform slope bound.

For a selected cell/query pair, each local strip contact at scale s is a positive entry with height difference <=delta_s/m<=m^(-3/2). Its stable rank is <=k_j, and (1),(2) give k_j-r_j(L)<=4m^(3/2)+E+m<=B. Degrees of selected-cell points lie in the smaller interval

    D1=[C0-(8/3)m^3-m, C0-m^3],

inside D by a margin Theta(m^3). Whenever such a degree is farther than B from every boundary, all its strip contacts are incomplete positives of its unique band: k is strictly between a and h, and r>=k-B>a.

## 4. Full-run costs force few bad central ranks

Any band intersecting D has width <=max(W,4B+O(1)). In fact if it is wider than 4B+O(1), from a rank of intersection with D one endpoint is at distance >=2B+O(1). The interior on that side contains a complete aligned B block within Dplus (whose extra margins around D are Theta(m^3)); that block contains a mark of degree strictly between the endpoints. This makes its incomplete list nonempty. For W<=C m^2 the band widths intersecting D are therefore O_C(m^2), and for W=o(m^3) they are o(m^3).

For a boundary system let

    S={r in D: distance(r,{b_i})<=B}.

We bound |S| in terms of F without making assumptions on the placement or number of boundaries. Put rho=m^(-1/4), Delta=(B+2E+2)/(m^3 rho), R=floor(1/(4Delta)). For t=0,...,R-1 take one mark with x in [1/4+2tDelta,1/4+(2t+1/2)Delta] and y in [1/32,1/16]. Occupancy gives such marks since Delta/eta tends to infinity; consecutive x gaps are between 1.5Delta and 2.5Delta. All x are in [1/4,3/4]. Their degrees are >= C0-m^3/4-m, so these marks belong to the full query list of every band intersecting D, as the upper endpoint of each such band is <=C0-3m^3/4+o(m^3).

Consider an interior sample time and rank in S occupied by a line with |a-alpha|>=rho. The line's height is interior by the preceding section and remains in [1/32,31/32] at the two neighboring sample times, since 2.5Delta=o(1). Its affine potential moves monotonically, with displacement magnitude >=4m^3 rho Delta>B+2E in each step. By (2), its actual rank moves by >B in opposite directions from the current time. Since its current rank is within B of a band endpoint (the closest boundary is an endpoint), at least one adjacent sample is outside its current band. Hence this row/sample event is an endpoint of a nonempty run of band membership on the sample list. Each run has at most two endpoints; passing from the full list to its sample subsequence cannot increase its number of one-runs (two surviving runs require a surviving separating zero).

At most (8m rho+2)(5m^2+1)=O(m^(11/4)) lines have slope within rho of alpha, at each sample. Therefore, simultaneously for every boundary system,

    (R-2)(|S|-O(m^(11/4)))_+ <= 2F.                       (3)

Here R=Theta(m^(5/4)/sqrt(log m)). If F>m^4 T the desired lower bound already holds. Otherwise (3) implies

    |S|=O(m^(11/4)(1+T sqrt(log m)))=o(m^3/T).              (4)

Every component of S meeting D1 contains at least B integer ranks within D, since D1 is far from the ends of D. Such components can be covered by O(|S|/B) aligned B blocks. Each contains at most 4B marks, so the number of selected-cell marks with degree within B of a boundary is O(|S|)=o(m^3/T). Call these marks bad. The conclusion is deterministic for the chosen realization, including adaptive boundary choices.

At scale s one point can lie in the local strip of at most m(4m delta_s+1)<=5m^2 delta_s selected local queries. Thus the number of lost contact pairs at this scale is o(m^5 delta_s/T). Each cell/query pair whose strip has fewer than m delta_s/4 nonbad marks must have lost at least m delta_s/4 marks. There are o(m^4/T) such pairs at each scale, hence o(m^4) across all T scales. At least c0 m^4 cell/query pairs, with c0>0 absolute, retain at least m delta_s/4 marks at every scale. Call these pairs good. Their horizontal bin upper bound is unchanged. Every retained strip contact lies in the incomplete positives of a single band.

## 5. Restrict any band cover to its cells

Take any band-separated fractional residual cover with row/query side A, point side G, rectangle weight w. For each selected cell c restrict G to G_c=G intersect P_c and take A_c to consist of those selected queries in A for that cell with at least one retained strip contact (at any scale) to G_c. Discard empty sides. These are all-one local rectangles, and fractionally cover every retained strip contact. Write U,V for original query/point membership costs and Uhat,Vhat for local costs summed over cells. Since each point belongs to one cell, Vhat<=V.

Fix one rectangle and one query line in it. At two of its contributing cells, there are retained contact marks x,x' whose stable ranks of that line belong to the same band. They are in D (by the rank gap and D1), so the width is at most max(W,4B+O(1)). Their heights are interior. By (2),

    4m^3 |a-alpha| |x-x'| <= max(W,4B+O(1))+2E.

The selected slope has |a-alpha|>=1/16. Hence x-span is O((W+B)/m^3), which intersects O(1+W/m^2) vertical strips. Each line is a selected query in at most one cell of each vertical strip. Summing weighted query memberships,

    Uhat <= C1(1+W/m^2) U,     Vhat<=V.                    (5)

This is the key bounded-reuse property absent in unrestricted covers.

## 6. Local contact packing and fractional multiscale lower bound

Here is the necessary contact lemma, included to make this proof self-contained (also compare A14's [terminal-aspect proof](terminal-aspect-fractional-agent14.md)). For an arbitrary nonempty finite generator G in the local unit square, the full m-by-m query grid has at most 255 m^2 delta^2/epsilon^2 queries which contain G and have two G-points in their inner delta-band separated horizontally by >=epsilon, for delta>=1/m and 0<epsilon<=1.

Proof: at slope a put h(a)=max_G(Y-aX), and l(a),r(a) for extreme X among points with Y-aX>=h(a)-delta. A good slope has r-l>=epsilon, and its intercept lies in [h,h+delta]. For slopes a<a', choose the left extreme near-maximizer at a and right extreme at a'. Their two near-maximality inequalities give

    (a'-a)(r(a')-l(a))<=2delta.

Thus good slopes separated by >=4delta/epsilon force l(a')<=l(a)-epsilon/2. Greedy separated representatives number at most 1+2/epsilon; their intervals of length 4delta/epsilon cover all good slopes. Each interval contains <=1+16m delta/epsilon grid slopes and each slope <=1+4m delta grid intercepts. Multiply these bounds to obtain 255 m^2 delta^2/epsilon^2. No union bound over generators is needed. The same bound holds for the selected subset of this grid. End of lemma.

For a good cell/query pair let d be the sum of weights of local rectangles containing that query in that cell. If d<=K call the pair low. At scale s let n_s>=m delta_s/4 be its retained strip size. Call a rectangle heavy at s if its generator includes >=n_s/(2K) retained points. Fractional coverage gives sum of weight times retained count >=n_s; light rectangles contribute <=n_s/2. Each heavy rectangle contributes at most its weight times n_s. Hence heavy weights total >=1/2.

A heavy rectangle contains >=m delta_s/(8K) retained points in the band. If their horizontal span were <epsilon they would meet at most two bins, with total <=4m epsilon delta_s=m delta_s/(16K), a contradiction. Thus the contact packing lemma applies.

For s<T-1, define Z_s(c,Q) as the sum of weights of local rectangles containing Q in cell c, good in the contact lemma at delta_s, with generator cardinality >=m delta_(s+1)/(8K). A rectangle heavy at t scales contributes at the first t-1 heavy scales: the later heavy scale certifies the generator-size threshold since delta increases. Therefore for each low good pair

    sum_s Z_s(c,Q) >= T/2 - K >= T/4.                      (6)

For fixed s, total weights of local rectangles with such generator cardinality are <=8K Vhat/(m delta_(s+1)). Each has at most 255 m^2 delta_s^2/epsilon^2 good queries. Summed over all cells and queries,

    sum_(c,Q) Z_s(c,Q)
      <= (8K Vhat/(m delta_(s+1))) *255 m^2 delta_s^2/epsilon^2
       = O(K^3 Vhat/H^2),                                 (7)

using delta_(s+1)=H^2 m delta_s^2 and epsilon=1/(64K). Equations (6),(7) imply that there are at most O(K^3 Vhat/H^2) low good pairs. If Uhat+Vhat<=c2 m^4 T for a sufficiently small absolute c2, then by Markov at least c0 m^4/2 good pairs are low (K=Theta(T)); but (7) bounds this by O(m^4 T K^3/H^2)=o(m^4). Contradiction. Thus

    Uhat+Vhat >= c2 m^4 T.

With (5), and the previous dichotomy F>m^4T or F<=m^4T, this proves the general-width lower bound for M. All probabilistic estimates were solely to choose one finite matrix; every subsequent inequality holds simultaneously for every boundary system and every fractional cover.

## 7. Both shore orientations, consequences, and limits

Make the symmetric square matrix

    N = [ 0   M  ]
        [ M^T 0  ]

with the original line rows first and original point rows second. Both off-diagonal blocks avoid the forbidden diagonal identity, and any pair of ones in different blocks has opposite row and column order, so N avoids it too. Its size is q+p=Theta(m^3). The M block occurs at the later columns. Restrict the full stable sorting process to its line rows: the earlier columns have all zero bits on these rows, and their relative initial lex order is exactly that for M. At the later M columns the first k_j positions are positive line rows; for these positions the full stable ranks equal their ranks within M. All degree values on this block are unchanged.

The sample-run argument in section 4 uses only ranks <= the high-degree sampled cutoff; all these are positive and equal in N and M. Filtering the full lists of N to these sampled M columns cannot increase run counts. Retained contacts also have positive equal ranks. The central-band width argument uses only degrees attained on M columns, so its conclusions hold for the full N boundary system. Restricting any full-N residual cover to M rows/columns cannot increase cost; all retained contacts satisfy the same band constraints. Thus the entire lower bound transfers. N=N^T, so it holds for either orientation. No extra geometric representation of N is needed: the rectangular hard submatrix itself is straight-line incidence, and N is ordered diagonal-free.

For a general cover that is allowed to cross bands, equation (5) instead charges each original query membership by the number of distinct bands in which that query has a retained contact in the rectangle. Thus when F<=m^4T and W<=C m^2, the same proof forces a total weighted cross-band charge plus V of Omega_C(m^4 T). Any O(m^4) scheme with critical-width bands must achieve substantial reuse across those bands, or avoid paying for all full-run objects. A23/A14 full-run objects require at least one row membership each when used as distinct tags; grouping within incomplete bands alone cannot evade the theorem. No claim is made for alternative representations of full parts, arbitrary reordering of the input, or unrestricted covers. In particular the previously reviewed unrestricted O(n^(4/3) 2^(O(log* n))) upper bound is not contradicted. The barrier isolates why optimizing Z or the local completion in the fixed critical-width framework cannot suffice in general.

## 8. Reproduction and status

[Lean arithmetic and run-count core](../sims/RankBandBarrierAgent14.lean): nine named kernel-checked declarations in Lean 4.36.0-rc2, only standard axioms as printed (propext, Quot.sound, Classical.choice); it covers retained contact membership, endpoint exits, affine-potential errors, strip-cell uniqueness, and endpoint/run accounting. It does not formalize probability, the real geometric argument or asymptotics. [Finite Python diagnostic](../sims/rank_band_barrier_agent14.py), seed 14: 1,763,019 local grid mappings; 783 degree, 50,112 pair-order and 15,022 true-height rank comparisons; 131,071 run histories; 100,000 endpoint/contact arithmetic cases PASS. It is not a simulation-based substitute for the proof.

Dependencies: A23 defines observed-band quantities; the terminal contact method is reconstructed above. This is a new internally developed decomposition obstruction, not a proof of external novelty. Request an independent nonauthor mathematical review of the simultaneous occupancy, stable-rank approximation, adaptive boundary control, and fractional localization. No verified increment. Next investigate cross-band reuse or an approach with noncritical widths; do not repeat fixed-width lifetime optimization as though it could close the unrestricted gap.
