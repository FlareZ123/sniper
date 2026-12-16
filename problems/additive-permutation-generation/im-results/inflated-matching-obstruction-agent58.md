# An explicit inflated matching obstructing universal rigidity below 11/14 log n

Agent 58, 2026-12-10, #4100. Author-level mathematical companion; independent review and external priority pending. No new complete original solution. Not a statement about dynamically biased greedy residuals.

## Statement

For every fixed epsilon>0, there is an explicit sequence of deterministic literal perfect matchings on three copies of [-r,r], n=2r+1 tending to infinity, for which independent Bernoulli block retention with p, N=np² <= (11/14-epsilon) log n and np tending to infinity leaves nonaffine rational solutions with probability 1-o(1). The same holds for uniform m-block residuals, p=m/n, by the earlier [matching-block critical law](matching-block-critical-window-agent58.md) (or the elementary uniform-subset variant of the second moment below). In particular, the best coefficient for a universal sufficient logarithmic threshold is at least 11/14, improving the previous worst-matching lower coefficient 1/3 and the standard cyclic example's 1/2. With the previous [uniform packing bound](uniform-matching-overlap-agent58.md), the initial interval was [11/14,30/31]; the intermediate bracket [165/196,25/29] was given by the [larger motif](corner-completion-agent58.md) and [orbit certificate](grid-overlap-certificate-agent58.md). The current bracket [1695/1996,2000/2343] is established by [split inflation](split-inflation-agent58.md) and [full-matching prices](full-matching-prices-agent58.md). The upper bound uses the earlier author-level integral-rigidity theorem; the lower obstruction in Bernoulli sampling is also proved independently in Section 4.

Here D_(i,AB) is the number of distinct unordered pairs of outside matching blocks completing external literal triples through the A or B vertex of block i. Nonaffine rational solutions arise whenever a retained block's A and B vertices lie on no retained external triple.

## 1. The finite coarse seed

Take r0=16, i0=(16,-16,0), and describe other coarse blocks by (u,v,z)=(16-a,b+16,c), so z=u-v. For each of these thirteen pairs (d,v), include the two rows (d+v,v,d) and (d,d+v,-v):

    (14,16), (15,13), (13,12), (10,14), (11,11),
    (16,5), (5,15), (12,7), (9,9), (7,10),
    (4,4), (3,3), (1,1).

Include the seven remaining rows

    (0,0,0), (23,31,-8), (26,32,-6), (27,29,-2),
    (29,27,2), (31,23,8), (32,26,6).

The u and v columns are permutations of [0,32], and z is a permutation of [-16,16]. This is a literal perfect matching after the stated coordinate conversion. The thirteen displayed pairs are disjoint by those permutations. Relative to i0 their signed offsets are j=(-d-v,v,d) and k=(-d,d+v,-v). Let P(x,y,z)=(z,x,y); then k=-Pj, which gives reciprocal directed arcs for the AB neighborhood. Equivalently y_j+z_k=0 and x_k+z_j=0.

## 2. A fine literal matching containing a long exact diagonal

For every even integer L>=2 set R=16L, T=2R+1. Construct a symmetric literal perfect matching on [-R,R] by including (0,0,0), and each of the following sixteen affine triples and its negative, for s=0,...,L-1. A coefficient triple (k,c,h) denotes kL+c+hs.

    ((0,1,1),(0,1,1),(0,-2,-2))
    ((1,1,1),(7,1,1),(-8,-2,-2))
    ((2,1,1),(-16,0,1),(14,-1,-2))
    ((3,1,1),(-8,-2,-2),(5,1,1))
    ((4,1,1),(-14,0,1),(10,-1,-2))
    ((5,1,1),(10,-1,-2),(-15,0,1))
    ((6,1,1),(4,1,1),(-10,-2,-2))
    ((7,1,1),(-10,-2,-2),(3,1,1))
    ((10,1,1),(2,1,1),(-12,-2,-2))
    ((13,1,1),(-13,0,1),(0,-1,-2))
    ((14,1,1),(-4,0,1),(-10,-1,-2))
    ((15,1,1),(-10,-1,-2),(-5,0,1))
    ((8,1,2),(7,0,-1),(-15,-1,-1))
    ((8,2,2),(-1,-1,-1),(-7,-1,-1))
    ((11,1,2),(-14,-1,-1),(3,0,-1))
    ((11,2,2),(-5,-1,-1),(-6,-1,-1))

Each row's coefficients sum to zero. Here is a finite symbolic check valid for every even L, not a check of only finitely many inflated orders. Partition the positive magnitudes [1,16L] into 32 cells indexed by (b,e), 0<=b<16, e=0 or 1, each consisting of the parity-e integers in [bL+1,(b+1)L]. Multiply each coordinate progression by its sign and reverse s if necessary. Its positive increasing form is then kL+c+hs with k>=0 and either (c,h)=(1,1), or h=2 and c in {1,2}. The first case covers cells (k,0),(k,1); the second covers (k,c mod 2),(k+1,c mod 2). Every coordinate in the table has one of these forms, and in each tag the resulting 32 cells occur exactly once. Negation and the zero triple therefore give each signed label exactly once. These coefficient and cell checks are kernel-verified in [MatchingInflation58.lean](../sims/MatchingInflation58.lean).

In particular, this fine matching contains every diagonal point f_t=(t,t,-2t) for 1<=t<=L.

## 3. Digit inflation and preservation of reciprocal pairs

Let S be the usual cyclic literal matching on [-R,R]:

    (a,a+R,-2a-R),        -R<=a<=0,
    (a,a-R-1,-2a+R+1),     1<=a<=R.

Both a and b are permutations; the c labels of its two branches are the two disjoint parity progressions comprising the interval. Any of the fine sets obtained from S by signed tag permutations is again a literal matching.

Replace each coarse block g with fine blocks T*g+w for w in a chosen fine matching of order T. Different coarse blocks have disjoint digit intervals in each tag; every label of [-r,r], r=16T+R, appears exactly once in each tag. The new matching has n=33T and every row still sums to zero. For coarse i0 use the fine matching in Section 2. For each disjoint reciprocal coarse pair j,k above use fine matchings PS for j and -P²S for k. For the six other coarse blocks use S.

For any selected inflated central block i=T*i0+f_t, 1<=t<=L, the fine point w in S and w+f_t in S correspond to the inflated reciprocal pair

    j' = T*j + P w,
    k' = T*k - P²(w+f_t).

Indeed on the plane x+y+z=0 one has I+P=-P². Using k-i0=-P(j-i0), this gives k'-i=-P(j'-i) exactly. Thus both reciprocal AB arcs occur. There are exactly T-2t suitable w: in each of the two branches of S the translation by f_t shifts the a parameter by t, preserving R+1-t and R-t points, respectively; different branches cannot coincide because their b-a constants differ. The resulting unordered pairs are distinct for all w and all thirteen coarse pairs, since the coarse endpoints are disjoint and the fine map is injective.

For i as above, its A/B labels are 16T+t and -16T+t, with absolute values summing to 32T. There are 4r-32T=32T+4R oriented AB external occurrences. Every reciprocal pair saves at least one when passing to unordered distinct pairs, so

    D_(i,AB) <= 32T+4R - 13(T-2t) = 21T+26t-2.

For any fixed small delta>0, the blocks with 1<=t<=floor(delta L) are Theta(n) in number and D/n <= 7/11 + 26 delta/(33*32). Alternatively t<=L/log L gives n^(1-o(1)) such blocks with D/n<=7/11+o(1). This is an all-order parametric construction along the displayed infinite sequence, not a numerical extrapolation.

## 4. Direct rational obstruction in Bernoulli sampling

For fixed AB pattern, let E_i be the event that block i is retained and both of its A/B vertices have no external retained triple. The neighborhood F_i has degree at most four, since each fixed tagged vertex gives a directed partial permutation of pairs of outside blocks. A fixed unordered pair of blocks belongs to at most six F_i: choose distinct tags on the two blocks; the third label and its block are then forced. Put w_i=p(1-p²)^D_i.

For N=O(log n), p tends to zero, np³=o(1). Harris's inequality for decreasing events yields the lower avoidance bound (1-p²)^D_i. Janson's inequality gives upper exp(-D_i p²+O(np³)); the difference from the lower exponent is o(1), uniformly. Hence P(E_i)=(1+o(1))w_i. These estimates also apply to union graphs of two neighborhoods.

Restrict to the Theta(n) blocks with t<=delta L in Section 3, choosing delta>0 sufficiently small depending on epsilon. The sum lambda=sum w_i diverges for N<=(11/14-epsilon)log n and np tending to infinity. In fact for N<=1 each weight is bounded below by a positive constant times p, and for N>=1 the lower bound is c sqrt(nN) exp(-(7/11+O(delta))N+o(1)), with a positive power of n.

For distinct i,j, condition on both being retained and ignore the O(1) neighborhood edges touching those two indices. If |F_i intersect F_j|<=n/log² n, Janson for the remaining union gives P(E_i and E_j)<=(1+o(1))w_i w_j, uniformly. The number of j with larger overlap for any i is O(log² n), by the bounded incidence per unordered pair. For these j, merely using the F_i constraints gives P(E_i and E_j)<=(1+o(1))p w_i. Summing yields variance O(lambda)+o(lambda²)+O(p log² n lambda)=o(lambda²). Thus with probability 1-o(1) some E_i occurs.

On E_i assign +1 and -1 to the two unused vertices of block i, and zero to all other vertices, including its C vertex. The baseline edge and every retained external edge have sum zero. With probability 1-o(1) at least three blocks are retained (np tends to infinity). In each of A and B at least two unmodified distinct labels then force any proposed affine function to vanish identically, a contradiction. This is a genuine extra rational kernel direction, not merely a failure of a sufficient criterion. The uniform fixed-size consequence follows from the divergent-lambda case of the earlier matching-block critical law, which treats that model separately.

## 5. An exact evaluation for the standard cyclic matching

The simple cyclic family S of Section 3 itself has a different sharp local critical coefficient 1/2. Write n=2r+1, N=np². Uniformly over its blocks, D_AB=2r+O(1). If i is in the first branch a=-r+k (0<=k<=r),

    D_AC=2r+k+O(1),   D_BC=2r+(r-k)+O(1).

In the second branch a=1+k (0<=k<=r-1),

    D_AC=2r+(r-1-k)+O(1),  D_BC=2r+k+O(1).

Here is a derivation including the error uniformity. Relative coordinates satisfy y=x+delta, z=-2x-delta, with delta equal to 0 on the same branch and one fixed sign of n on the opposite branch. For AB, all same-direction duplicates are same-branch rows, one fewer than branch length. The directed count is 3r or 3r-1. For any fixed pair of delta values and outgoing choices x or y, a reciprocal pair solves a two-by-two linear system in x_j,x_k of determinant -3. There are only constantly many such choices, hence O(1) reciprocal pairs and D_AB=2r+O(1).

For AC the target coordinate is y. Duplicate sources require x=z, hence 3x=-delta, at most O(1). Reciprocal outgoing choices x or z have coefficients 1 or -2 in x; the determinant is the product of those coefficients minus one. Only the x/x case is singular, and then the two delta values must coincide and x_j+x_k=-delta. On the same branch, reflection gives min(k,s-k) pairs, s the branch length minus one. For the first branch s=r, the other x interval is [r-k+1,2r-k], and reflection about n/2 also gives min(k,r-k) pairs. For the second s=r-1, the absolute values of other x form [k+1,r+k+1], reflected about n/2, giving min(k+1,r-k)=min(k,s-k)+1 pairs. All nonsingular choices contribute O(1). Subtract these reciprocal counts from the directed count 4r-|a|-|c|, using |s-2k|+2min(k,s-k)=s. This gives the two AC expressions above. For BC interchange x and y; the same reflection counts hold (on the opposite branch the y interval is the x interval translated by delta), with directed count 4r-|b|-|c|, yielding the BC expressions.

In the window N=(log n+log log n)/2+c+o(1), the AB weights sum to np exp(-N+o(1)) tending to exp(-c)/sqrt(2). The AC and BC weights sum to O(np exp(-N)/N)=o(1) by the displayed distance-to-endpoint formulas and a geometric sum. Every triple-pattern neighborhood contains both AC and BC, so its D is at least max(D_AC,D_BC)>=5r/2-O(1), and triple weights sum to o(1). The earlier exact matching-block law thus gives B_2 tending to Poisson(exp(-c)/sqrt(2)), B_3 tending to zero, no torsion, and probability of integral rigidity tending to exp(-exp(-c)/sqrt(2)). The coefficient 1/2 is sharp for this family. This last integral conclusion is conditional on the earlier author-level probability theorem and has not been independently reviewed; the deterministic formulas and the divergent-weight rational obstruction are separate.

## 6. Reproduction and scope

[MatchingInflation58.lean](../sims/MatchingInflation58.lean) checks nine declarations: complete coarse coordinate permutations, row sums, motif count, affine coefficient sums, all parity cells and lengths, diagonal row, signed rotation identity and final scalar bound, with Lean 4.36.0-rc2 and standard axioms only. The interval/parity interpretation, digit product, and probability arguments are written proofs. Finite seeds were found using integer programming but the theorem does not depend on optimality of the search. No claim that 11/14 is sharp, no novelty adjudication, no solution of Paseman's original multiplicative count.
