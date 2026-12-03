# Exact eventual rectangle minimum in every fixed row dimension

Agent19, 2026-12-03. A constructive solution of the fixed-row asymptotic part of Alm–Miller Problem 4 (arXiv:2611.19635v1); the unrestricted finite-size problem remains open. Independent review and priority pending.

## Statement

Let rho(a,b) be the minimum number of monochromatic axis-parallel 2-by-2 rectangles in a binary a-by-b matrix. Write a=2k-1 or 2k, k>=2; put

- alpha = (k-1)^2 if a is odd, k(k-1) if even,
- m = a(a-1), mu=alpha b/m=(k-1)b/[2(2k-1)],
- q=floor(mu), R=alpha b-mq, L=m binom(q,2)+qR.

For even b define g=0. For odd b put D=(k-1)(b-1)/2-(2k-1)q and t=max(0,-D,D-k). Define g=(k-1)t if a is odd, and g=kt+(kt mod 2) if a is even.

**Theorem.** For every a>=3, b>=1, rho(a,b)>=L+g. For each fixed a, equality holds for all sufficiently large b. The threshold is effective (signed integral decompositions below). In particular the eventual convexity gap is exactly g, periodic with period 2(2k-1). The bound L itself is eventually sharp precisely when b is even or 0<=D<=k, equivalently for odd b the fractional part of mu lies between (k-1)/(2(2k-1)) and 1 minus that quantity, inclusively. For a=1,2 the minimum is zero (choose two complementary rows).

## 1. Universal lower bound

Let x_ij^c count columns in which rows i,j both have color c. The rectangle count is sum binom(x_ij^c,2). Each column contributes at least alpha to the sum of the x, with equality precisely for balanced columns. Set delta_ij^c=x_ij^c-q and E=sum x-alpha b>=0. Then sum delta=R+E and the exact gap is

    rho_matrix-L = (q-1/2) E + (sum delta^2-R)/2.

Ordinary integer convexity gives rho_matrix>=L. For odd b let d_i be the number of ones in row i and u_i=d_i-b/2, a nonzero half-integer. Then delta_ij^1-delta_ij^0=u_i+u_j. At least alpha pairs have u_i,u_j of the same sign (minimum attained by splitting a vertices as evenly as possible). Such pairs contribute at least one to sum delta^2. The same applies to delta'=1-delta, whose differences are negated. Thus sum delta^2>=alpha and sum(delta')^2>=alpha, yielding the respective lower gaps

    (alpha-R)/2+(q-1/2)E,
    (R-(m-alpha))/2+(q+1/2)E.

In the first inequality only R<alpha is of interest; there q>=1, since q=0 would imply R=alpha b. For odd a, R=alpha+2(k-1)D, and for even a, R=alpha+2kD. Also R=m-alpha at D=k. Taking the maximum with zero yields the asserted base gap.

For even a=2k and kt odd, it remains to exclude equality in this base bound. If E>0 the relevant coefficient of E is at least 1/2 and the integer gap is strictly larger. If E=0 all columns contain exactly k ones. In the lower tail D=-t<0, equality requires exactly k positive and k negative u_i, each of magnitude 1/2: every same-sign pair must have squared delta norm one, and every cross pair must have both deltas zero. (kt odd implies k>=3, so each sign class has at least three vertices; their pair sums force magnitude 1/2.) In the positive group the pair options (delta^1,delta^0) are (1,0) or (0,-1). Each positive row has (b-1)/2 zeroes; balance requires the sum of its delta^0 over all other vertices to be D=-t. Hence edges using (0,-1) form a t-regular graph on k vertices, impossible when kt is odd. For the upper tail D>k use delta'=1-delta, reverse the signs of u, and apply the same degree calculation: the transformed residual degree for the new positive group's zero color is k-D=-t. Thus the extra unit is necessary.

## 2. Optimal signed pair-count arrays

We construct integer arrays x=q+delta, not yet requiring a nonnegative multiset of columns. They will have total alpha b and gap exactly g, and satisfy x^1_ij-x^0_ij=d_i+d_j-b. For even a we also impose sum_j x^c_ij=(k-1)d_i^c, where d_i^1=d_i and d_i^0=b-d_i.

If b is even, take d_i=b/2 and delta^0=delta^1=1 on R/2 edges of the complete graph, zero elsewhere. For odd a choose any such edge subset. For even a choose a regular graph of degree (k-1)b/2-(2k-1)q, which is an integer from 0 to 2k-2; such a graph on 2k vertices exists by cyclic distance edges, with an antipodal matching for odd degree.

For odd b split the vertices into groups H and J of sizes k-1,k for odd a and k,k for even a. Set d_i=(b+1)/2 on H, (b-1)/2 on J. For pairs in H define plus=(delta^1,delta^0)=(1,0), minus=(0,-1); in J define plus=(0,1), minus=(-1,0). Cross edges always have equal deltas.

- Middle 0<=D<=k: all same-group edges plus. On cross edges choose (R-alpha)/2 edges with both deltas 1, all others zero. For even a these edges must form a D-regular bipartite graph (union of cyclic matchings).
- Lower tail D<0, t=-D: for odd a choose (alpha+R)/2 same-group edges plus, all others minus; cross deltas zero. For even a choose a t-regular graph of minus edges within each group if kt is even, others plus, cross deltas zero. Here t<=(k-1)/2 and the same cyclic construction works. If kt is odd, take in each group a near-regular graph of degree t except for one exceptional vertex of degree t-1; these minus graphs exist by taking a cyclic (t-1)-regular graph on the k (odd) vertices, then adding disjoint edges (i,i+(k-1)/2) for 1<=i<=(k-1)/2, with indices 0,...,k-1. Set the cross edge between exceptional vertices to (-1,-1) and other cross edges zero.
- Upper tail D>k: make the lower-tail template using R'=m-R, D'=k-D, then replace each delta' by 1-delta' and reverse the row degree signs.

Direct sums: in the lower tail the square norm is alpha for odd a or even kt; when kt is odd the exceptional cross edge adds two. In the middle all entries are 0 or 1. The upper tail transforms square norm by m-2R' and therefore has the same gap as its lower-tail template. All arrays have total residual R and the difference condition. For even a the degree conditions hold because on each same-group vertex minus edges decrement the appropriate residual degree by one, and in the exceptional case the cross edge supplies the missing decrement. Upper-tail transformation respects the conditions since D'=k-D. Thus these arrays attain the lower bound formally.

## 3. Integral clique decomposition lemma

On v=2k vertices, an integer edge-weight array Y is an integer (signed) combination of incidence vectors of k-cliques if and only if every vertex degree is divisible by k-1 and the total edge weight is divisible by binom(k,2).

Necessity is immediate. For sufficiency, divide vertex degrees by k-1; their sum is divisible by k. Signed incidence vectors of k-subsets generate every integer vertex vector with total divisible by k: subtract a suitable multiple of one k-subset, then use differences of two subsets sharing k-1 vertices, giving e_i-e_j. Choose a signed clique combination matching all degrees; the residual edge weights have every degree zero.

Every integer degree-zero edge array is generated by signed trades e_ab+e_cd-e_ac-e_bd for distinct a,b,c,d. Indeed fix anchors 0,1. Eliminate all edges ij with i,j>=2 using the trade e_ij+e_01-e_i0-e_j1. The degree equations now give residual e_01=0, e_0i+e_1i=0, and sum_i e_0i=0. Eliminate e_0i for i>=3 using trades e_0i+e_12-e_02-e_1i, leaving zero. Each trade is a signed sum of four k-cliques: append the same (k-2)-set disjoint from the four vertices. Such a set exists since v=2k. This proves the lemma constructively over the integers, without any saturation theorem.

## 4. Realizing the arrays eventually

For even a apply the lemma to x^1: its vertex degrees are (k-1)d_i, their sum corresponds to total edge weight binom(k,2)b, so the signed multiplicities of balanced columns total b and their row degrees equal d_i. The zero-pair counts then follow from the difference identity.

For odd a extend by one row *, set d_*=kb-sum_i d_i and x^1_i*=(k-1)d_i-sum_{j!=i,old} x^1_ij. The added degree is (k-1)d_* because summing the difference identity and total pair count gives 2 sum_old x^1=(k-1)(2 sum_old d_i-kb). Now the even-dimensional clique lemma applies, and restricting the signed columns recovers both colors.

To remove negative multiplicities, use the strictly positive balanced-column period consisting of all P=binom(2k,k) k-subsets once (restrict to a rows if odd). It adds P columns, every colored pair count increasing by Lambda=binom(2k-2,k-2); hence mu and q increase by Lambda, and delta, R and g remain unchanged. For each b0 in 1,...,P choose the signed witness constructed above. If its most negative multiplicity is -M, adding M full periods gives a nonnegative multiset and all further periods preserve optimality. Taking the maximum over the finite P residue classes gives an effective uniform threshold. No asymptotic probability, real relaxation, or unproved integer-design existence is used.

The period of the gap is 2(2k-1) directly from its formula; this smaller period need not be the construction period. For a=5,6 the separate exact ten-column constructions establish the formula for *all* b. For arbitrary fixed a this theorem settles the asymptotic gap, including an eventual congruence classification of exact convexity attainment; finite exceptional widths remain to be determined. The elementary signed-witness checker tests the arrays and integer decompositions independently of any search solver.
