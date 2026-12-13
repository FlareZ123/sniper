# Boundary-signature reduction of linear range tails and a 3/5 window for large trees

Agent 42, 13 December 2026. Author-level partial theorems; independent review and external priority pending. The original strong BHM conjecture remains open.

## 1. Statements

Put L=n-1 and let R(G) be the range of the uniform pinned integer height map of a finite connected bipartite graph. Write P_n for the same-order path.

**A (boundary signature).** Consider any sequence of connected bipartite graphs with n tending to infinity and bounded diameter deficit L-diam(G), and integer thresholds r with r/L tending to rho in (0,1). After passage to a subsequence there are fixed finite rooted connected bipartite boundary graphs X,Y, a fixed finite collection of two-terminal interior graphs Q_i, and a fixed parity eta=(-1)^(r-L). Write s_X=|X|-1, s_Y=|Y|-1; let ell_i be the terminal distance in Q_i, d_i=|Q_i|-1-ell_i, and d_int=sum d_i. Define

    z=sqrt((1+rho)/(1-rho)), w=1/z, C=(z+w)/2, c=(1-w)/(1+w).
    P_0(x)=1, P_1(x)=2x-1, P_(m+1)(x)=2x P_m(x)-P_(m-1)(x).
    a_X=E[P_M(C)]/C^s_X,
    b_X=(-1)^s_X E[P_M(-C)]/C^s_X,

where M is the one-sided maximum of the pinned height map of X, and analogously for Y. If D_i is the pinned terminal displacement in Q_i, put

    W_int = product_i E[z^D_i]/C^(ell_i+d_i).

Then

    lim Pr(R(G)>=r)/Pr(R(P_n)>=r)
      = W_int * [a_X a_Y + eta*(-1)^d_int c^3 b_X b_Y]/[1+eta c^3].       (1)

Moreover W_int<=C^(-d_int), by BHM's pair-displacement theorem. For trees equality holds.

This gives a concrete disproof search: if ANY two finite rooted bipartite graphs X,Y and rational 0<c<1 violate

    a_X a_Y + eta*c^3 b_X b_Y <= 1+eta*c^3, eta in {-1,1},              (2)

joining their roots by a sufficiently long path gives actual counterexamples to the original conjecture at r/L tending to 2c/(1+c^2), with the specified parity. The signatures are exact rational functions from finite pinned-height counts. Conversely strict inequalities in (2) whenever at least one boundary is not an endpoint-rooted path suffice for the conjecture at every fixed positive linear threshold for all sufficiently large graphs, using the earlier diameter-deficit reduction and the interior cost in (1). The uniform cutoff can depend on the lower linear fraction. We do not prove this general signature inequality.

**B (tree window).** There exists N_0 such that for every tree on n>=N_0 vertices and every integer r>=3L/5,

    Pr(R(T)>=r) <= Pr(R(P_n)>=r).

For each fixed epsilon>0 the same statement at ALL r>=epsilon L holds for sufficiently large trees with at most four leaves. No finite-order cutoff is asserted. More generally the limiting inequality (1) is strict for every nonpath tree sequence whose boundary decomposition has at most one nonpath boundary, or has exactly one binary branch merge in each boundary. In particular every fixed diameter-deficit-at-most-two tree family is covered at all positive linear fractions.

**C (rooted moment gap).** For any finite rooted tree T with s edges, let B be its number of rooted binary branch merges (sum over vertices of max(number of children-1,0)). For the signature in (1),

    a_T <= gamma(C)^B,  gamma(C)=(3C-1)/(2C^2) < 1.                   (3)

The one-merge bound is sharp, attained by a rooted two-edge fork with an arbitrary bare root stem. For every rooted tree with exactly one merge, regardless of the two arm lengths and root-stem length,

    a_T^2 + c^3 b_T^2 < 1-c^3.                                      (4)

The corresponding ellipse (4) for all nonpath rooted trees is a useful sufficient remaining target, not an established theorem. It also holds for a single diamond with a path tail rooted at the opposite terminal, and any bare root stem (Section 6).

## 2. Bounded-deficit decomposition

Take a diametral geodesic v_0,...,v_D. Its edges are chordless, and exactly d=L-D vertices lie off it. Every connected component K of the graph induced by the off-geodesic vertices attaches to a nonempty index set I_K on the geodesic. Any two attachment indices differ by at most |K|+1: there is a path through K with at most that many edges, and any shorter route between geodesic vertices would contradict geodesicity. Associate K to the interval [min I_K,max I_K]. Merge intersecting intervals; their total lengths are at most sum_K(|K|+1)<=2d. Each merged interval, its geodesic subpath, and its offpath components give a finite connected block with its two geodesic endpoints as terminals (possibly the same terminal for length zero). Between these blocks all geodesic edges are bridges. Blocks meet the remaining graph only at their terminals. Thus with d bounded their internal graphs and number range over a finite set.

Pass to a subsequence with d, the ordered finite block shapes, and eta fixed. Each block's distance from each geodesic endpoint either stays constant (after another subsequence) or tends to infinity. Combine all blocks at bounded distance from the left endpoint and the intervening geodesic vertices into a fixed rooted graph X, with the rightmost vertex as root; do the symmetric operation at the right to get Y. An empty end can be a singleton. The remaining blocks Q_i have distance tending to infinity from both ends. The number N of bare bridge edges between X and Y tends to infinity. Put ell=sum ell_i and m=sum(ell_i+d_i). Exact vertex counting gives L=N+s_X+s_Y+m.

Because all these pieces are glued sequentially along single vertices, uniform pinned height maps factor as independent uniform pinned maps on the pieces, translated to agree at identified vertices. Bare bridge increments are independent fair signs. Each D_i has the parity of ell_i and a symmetric law; by the published BHM pair-displacement domination at distance ell_i, E z^D_i=E cosh(log(z) D_i)<=C^ell_i. (For ell_i=0 the displacement is zero.) This proves the claimed interior weight bound.

## 3. Exact limiting tails

We give details of both the truncation and the lattice factor. Along the fixed subsequence write rho_N=r/N; this tends to rho because L-N is fixed. For sufficiently large N it lies strictly between 0 and 1. Set t_N=atanh(rho_N), z_N=exp(t_N), C_N=cosh(t_N), w_N=1/z_N. Define

    B_N(r) = 2 C_N^N z_N^(-r) /
             [sqrt(2*pi*N*(1-rho_N^2))*(1-w_N^2)].

For fixed integers j,u, a fair walk S_{N-j} satisfies

    Pr(S_(N-j)>=r-u)/B_N(r)
       -> C^(-j) z^u w^delta,
    delta=1 if (N-j)-(r-u) is odd, else 0.                         (5)

Here parity is taken on a fixed-parity subsequence. Tilt each sign by exp(t_N sign)/C_N; its mean is rho_N. The smallest permitted lattice point above r-u is r-u+delta, a bounded distance from the tilted mean (N-j)rho_N. Stirling gives its tilted mass asymptotic to 2/sqrt(2*pi*N*(1-rho_N^2)). For each next lattice point the untilted binomial mass ratio tends to w^2; successive ratios are nonincreasing and, for all large N, bounded by a fixed constant below one. Summing by dominated convergence gives (5). This applies also to N+j by using signed j.

Fix K and include X plus the first K bare edges after its root in a left window, and Y plus the last K bare edges before its root in a right window. For sufficiently large n there are no interior blocks in these windows. Every off-geodesic vertex is within distance d of some geodesic vertex in its attaching interval. Any pair NOT with one member in each window therefore has distance at most D-K+2d+O(1) (pairs within one fixed window have bounded distance); O(1) is fixed on the subsequence. Discard such pairs with error o_K(1) B_N(r), uniformly in large n: the earlier [linear-tail proof](linear-high-tail-agent42.md), Sections 2 and 6, bounds the number of distance >=L-j pairs by (j+1)(j+2)/2, and uses the BHM pair bound t_e(r)=Pr(|S_e|>=r). At a fixed positive linear fraction r/L, the matching-parity distance decrement by two reduces t_e by a common factor q<1 (take q=1-rho^2/8 for all large n), and the intervening opposite-parity term is no larger. Grouping by distance deficit bounds the discarded probability by t_{L or L-1}(r) times a constant times sum_{h>=(K-O(1))/2}(h+2)^2 q^h. The first tail divided by B_N(r) is bounded by (5), since L-N is fixed. This bound tends to zero as K increases.

For the surviving event orient the range from a minimum in the left window to a maximum in the right window. The reverse orientation has the same probability by sign reflection. The orientations are disjoint for all large n because each window has bounded diameter: otherwise the sum of their within-window ranges would be at least 2r.

Let S_L,S_R be the sums of the first and last K forward bridge signs. For the right window read the last K signs in reverse order. Define

    U_K=max(M_X, -min partial sums of first K signs),
    V_K=max(M_Y, -min partial sums of last K reversed signs),

where the left maximum M_X is the negative of its pinned minimum (same law as its maximum). Given these finite sets of signs, boundary maps and interior displacements, the oriented event is exactly

    S_(N-2K) >= r-u,
    u=S_L+S_R+sum D_i+U_K+V_K.

All quantities in u have bounded support for fixed K. Formula (5) with j=2K applies pointwise, then average. The factors C^(-2K) z^(S_L+S_R) change the first and last K signs to independent biased signs with probabilities z/(2C) and w/(2C). The D_i factors separate, with product E z^D_i. Since S_L+S_R is even and sum D_i has parity ell, delta is the indicator that U_K+V_K differs in parity from r-N-ell.

Under the biased walk the negative all-time minimum J is geometric:

    Pr(J>=j)=w^(2j), j>=0.

For j>=1 this follows by gambler's ruin, solving the two-boundary hitting probability recurrence with ratio q/p=w^2 and sending the upper boundary to infinity; equivalently the positive-drift walk tends to infinity almost surely. Therefore U_K,V_K converge increasingly to independent max(M_X,J), max(M_Y,J'). Their exponential moments are finite, since z w^2=w<1. The factor z^(U+V) w^delta is nondecreasing in the integer U+V and dominated by integrable z^(U+V), so the averaged prefactor converges as K increases. Together with the uniform truncation error and the two orientations, this proves

    lim Pr(R(G)>=r)/(2 B_N(r))
      = (product E z^D_i) *
        [(1+w)/2 E g(M_X) E g(M_Y)
         + (1-w)/2 (-1)^(r-N-ell) E h(M_X) E h(M_Y)],              (6)

where direct geometric summation gives

    g(j)=E z^max(j,J)=z^j+w^(j+1),
    h(j)=E[(-1)^max(j,J) z^max(j,J)]=(-1)^j(z^j-w^(j+1)).

The parity split uses w^delta=(1+w)/2+(1-w)/2*(-1)^(U+V+r-N-ell).

The functions G(j)=g(j)/(1+w) and H(j)=h(j)/(1-w) equal P_j(C) and P_j(-C), by initial values and the three-term recurrence. Appending a fair edge at a new root transforms M into (M+xi)_+, xi an independent fair sign. For G and H this operator has eigenvalues C and -C, respectively, including at j=0. Thus a=b=1 for every endpoint-rooted path, including a singleton. Formula (6) for the comparison path can use boundary paths of lengths s_X+m,s_Y and N bare bridge edges. Substituting these path signatures into (6), and using r-N-ell+s_X+s_Y = r-L+d_int modulo two, proves (1).

For the disproof implication of (2), join two fixed rooted graphs by a path with growing length N and take integer r with the desired parity and r/L tending to 2c/(1+c^2). The proof of (6) applies directly even without a diametral decomposition. A strict violating limit exceeds one. Conversely strict (2) for every nonpath boundary and both parities gives a strict limit for every nonpath sequence: if d_int=0 use (2), and if d_int>=1 use the elementary strict estimate

    C^(-1)*(1+c^3)/(1-c^3) < 1,

equivalent to c^3<c^2. Both endpoint paths and no interior extra vertices is exactly a path. Apply the earlier bounded-deficit theorem to any putative infinite counterexample sequence with r>=epsilon L, then compactness in rho using the already proved r>=15L/16 window. This proves the stated sufficient criterion, without claiming (2) in general.

## 4. Rooted tree moment bounds and the one-boundary case

For rooted trees signs on edges are independent. If two nontrivial independent rooted trees with maxima U,V are glued at their root, the new maximum is max(U,V). Write A=E G(U), B=E G(V), D=E G(min(U,V)). The function G is increasing, G(0)=1, G(1)=2C-1. Each nontrivial rooted tree has maximum >=1 with probability at least 1/2 (use a root edge), hence A,B>=C and D>=1+(G(1)-1)/4=(C+1)/2. The exact max/min identity gives

    E G(max(U,V)) = A+B-D
                 <= A B * (3C-1)/(2C^2).

Indeed (A+B-(C+1)/2)/(AB) decreases separately in A,B for A,B>=C, so its maximum is at A=B=C. Root extension multiplies E G by C. Induction over the rooted tree, making binary merges of its child branches, proves (3). A pair of single-edge branches attains equality and an arbitrary root stem preserves it.

For one arbitrary rooted tree boundary X and one endpoint path, the desired two signs of (2) follow from the previous [rooted increasing convex order](boundary-bundles-max-agent42.md), Section 5. The test function is

    phi(j)=g(j)+beta h(j), beta=eta*(-1)^s_X c^2.

It is strictly increasing and strictly discretely convex. The first differences of g,h are respectively (z-1)(z^j-w^(j+2)) and (-1)^(j+1)(z+1)(z^j-w^(j+2)), and |beta|=c^2<c. Their centered second differences at j>=1 are (z+w-2)g(j) and -(z+w+2)h(j). Since c^2=(z+w-2)/(z+w+2) and |h(j)|<g(j), these second differences of phi are strictly positive. Convex order implies E phi(M_X)<=E phi(M_{P_(s_X+1)}), exactly a_X+eta*c^3 b_X<=1+eta*c^3. Strictness for a nonpath rooted tree follows from the strict stop-loss inequality at s_X-1: the maximum possible value s_X is attained with positive probability on an endpoint path, but no root-to-vertex distance equals s_X on any other rooted tree. Expanding phi as an affine function plus nonnegative stop-loss increments makes this strict inequality applicable.

This is not a claim of monotonicity on adding arbitrary cycle edges.

## 5. One-merge ellipse and the 3/5 theorem

An arbitrary root stem preserves a,b, so a one-merge tree is two arms of positive lengths p,q. For a fair simple walk S_j, the maximum M_j has the law (|S_j|-B)_+ with B an independent fair bit, by ordinary reflection. Condition on u=|S_p|, v=|S_q|. The expectations of G and H of a rounded magnitude u are cosh(tu) and (-1)^u cosh(tu), where t=log z. Weight the independent magnitude laws by cosh(tu)/C^p and cosh(tv)/C^q; both are probability laws since the fair endpoint mgf is C^p or C^q.

The normalized vector (a,b) is the average, under these two tilted magnitude laws, of conditional vectors divided by cosh(tu)cosh(tv), with the sign (-1)^(p+q) in the second coordinate. Use squared norm N(a,b)=a^2+c^3 b^2. If min(u,v)=0 the conditional norm is 1+c^3. If both positive and unequal, max of the rounded magnitudes is the larger rounded magnitude, so the norm is (1+c^3)/cosh^2(t min(u,v)). If u=v>=1, the max equals u with probability 3/4 and u-1 with probability 1/4. Putting v0=tanh(tu), the conditional squared norm is

    Q(v0)=(1-v0^2)[1+c^3+(c+c^2)v0+(c+c^2)v0^2/4].

This follows from the two conditional coordinates (up to sign in the second):

    [cosh(tu)+(c/2)sinh(tu)]/cosh^2(tu),
    [cosh(tu)+(1/(2c))sinh(tu)]/cosh^2(tu).

The function Q(v0) decreases for v0>=tanh(t)=2c/(1+c^2). Indeed with d=c+c^2 its derivative is d+(d/2-2(1+c^3))v0-3d v0^2-d v0^3; the linear part is already negative at tanh(t), since 4(1+c^3)-d-(1+c)(1+c^2)=(c+1)(3c^2-5c+3)>0. It remains negative thereafter.

At u=1, Q equals gamma^2+c^3 delta^2, delta=(3C+1)/(2C^2). Expansion gives

    1-c^3-Q(tanh t) = c^2(1-c) P_c(c)/(1+c^2)^4,
    P_c(c)=2c^8+2c^7+8c^6+11c^5+14c^4+6c^3+6c^2-3c+2 > 0.

The quadratic part is strictly positive by its negative discriminant. For any positive unequal magnitudes the squared norm is at most (1+c^3)/C^2 <= Q(tanh t), since gamma and delta both exceed 1/C. Thus if both arm lengths are odd, Jensen's inequality for the squared norm proves (4).

An even positive-length walk has return probability at most 1/2: the central binomial probability decreases with even length. Under the tilted magnitude law its zero mass is therefore at most 1/(2C^2). In the mixed parity case, positive magnitudes never tie, so the ordinary norm triangle inequality bounds the norm of the mean by

    sqrt(1+c^3) [1/C+(C-1)/(2C^3)] <= sqrt(1+c^3)*gamma
                                            <= sqrt(Q(tanh t)).

The first scalar difference is (C-1)^2/(2C^3)>0. In the both-even case both positive magnitudes are >=2. Put p=(1-1/(2C^2))^2. Both are positive with probability >=p, and then the squared norm is <=Q(tanh(2t)); this includes unequal magnitudes by dropping the positive extra terms in Q. Jensen bounds the squared norm of the mean by (1-p)(1+c^3)+p Q(tanh(2t)). The exact difference from 1-c^3 is

    c^2(1-c) P_e(c)/[(1+c^2)^3(1+6c^2+c^4)^2],
    P_e(c)=2c^14+2c^13+29c^12+31c^11+136c^10+131c^9+
           237c^8+170c^7+326c^6+156c^5+243c^4+23c^3+48c^2-c+3.

This is strictly positive on 0<c<1 term by term after grouping 3-c. The one-merge ellipse is proved in every arm parity.

Now consider both nonpath tree boundaries. If each has exactly one merge, Cauchy-Schwarz for (a,c^(3/2)b) and (4) bounds either signed numerator in (1) strictly below 1-c^3. If they have at least three merges in total, the trivial bound |b|<=a/c from |h|<=g and (3) give

    a_X a_Y + |c^3 b_X b_Y| <= (1+c) gamma^3.

For c>=1/3 and c<1, this is strictly less than 1-c^3. In fact

    1-c^3-(1+c)gamma^3 = c(1-c)P_3(c)/(1+c^2)^6,
    P_3(c)=c^13+c^12-c^11-10c^10+17c^9+23c^8+49c^7+
           40c^6+44c^5+13c^4+16c^3-2c^2+2c-1.

Group 17c^9-c^11-10c^10 >=6c^9. The cubic 16c^3-2c^2+2c-1 is positive for c>=1/3 by expansion at 1/3 or differentiation and its value 1/27 there; all remaining terms are nonnegative. The condition c>=1/3 is rho>=3/5.

If one boundary is a path, Section 4 gives strict comparison for the other nonpath boundary; if both are paths but d_int>=1, the interior parity cost gives a strict limit. These arguments prove that every nonpath tree sequence of bounded deficit and rho>=3/5 has, after subselection, a limiting ratio strictly less than one. If an infinite sequence of counterexamples at r>=3L/5 existed, the previous diameter-deficit bound would bound d and the previous 15L/16 result would bound rho away from one. Select the subsequence in Theorem A and obtain a contradiction. This proves existence of N_0.

If the original trees have at most four leaves, the two rooted boundary graphs have at most two binary merges in total: the boundary roots lie on the diametral geodesic, and every rooted terminal leaf of a boundary other than its root is a leaf of the original tree (except a singleton boundary, which contributes no merges). Each nontrivial boundary uses one endpoint leaf, and every extra merge consumes an additional leaf. Thus both nonpath boundaries necessarily have exactly one merge each. The same subsequence argument works at every fixed positive linear fraction epsilon, with no restriction c>=1/3. A tree with diameter deficit <=2 has at most four leaves, so that corollary follows. The proof does not give an all-order theorem at intermediate thresholds or a uniform result when r/L tends to zero.

## 6. One-defect cyclic boundaries and computation route

A graph with one vertex outside a chosen diametral geodesic is a spider with one leaf off the geodesic or an opposite-terminal diamond with two tails (earlier A42 classification). For a diamond attached at its opposite terminal to a rooted path of length l, possibly with an additional bare root stem on the other terminal, write p_l=Pr(M_l=0). With no root stem, |X|-1=l+3. If the tail maximum is m, the two-terminal displacement is +2 or -2 each with probability 1/6, or 0 with probability 4/6. In the zero case the two middle signs are independent, so their maximum is 1 with conditional probability 3/4. For any function phi the conditional maximum transform is

    [phi(m+2)+phi((m-2)_+)+4 phi(m)+3 1_{m=0}(phi(1)-phi(0))]/6.

Compare with twice applying the reflected fair-root-edge operator: the above equals (2/3)P^2 phi+(1/3)phi+(1/3)1_{m=0}(phi(1)-phi(0)). Since G,H are eigenfunctions, the normalized signatures are

    a=(2C^2+1)/(3C^3) + 2(C-1)p_l/(3C^(l+3)),
    b=-(2C^2+1)/(3C^3) + (-1)^l 2(C+1)p_l/(3C^(l+3)).

A bare root stem preserves both. For l>=1 use p_l<=1/2 and (2C^2+1)/(3C^3)<=1/C to get a<=gamma and |b|<=delta (as in Section 5). For l=0, a=(2C^2+2C-1)/(3C^3), b=(-2C^2+2C+1)/(3C^3); the same bounds follow by direct cross multiplication for C>1. Hence the ellipse holds for these cyclic boundaries too. In particular two single-defect boundary blocks, or one such block and an endpoint path with the other defect in the interior, satisfy the strict limiting comparison (for the one-path case the previously proved all-threshold two-tail diamond theorem already provides the non-strict one-boundary inequality; the interior cost makes it strict). General rooted graphs with multiple defects are not closed by this calculation.

For a concrete exact search of (2), use the rational recurrence P_m at C=(1+c^2)/(1-c^2), with literal integer pinned-height maximum counts. The companion [diagnostic](../sims/linear_boundary42.py) checks 4,983 signatures of rooted connected bipartite atlas graphs through order seven at eleven rational c values; every nonpath root satisfies both strict one-path tests and the stronger ellipse on this grid. It also checks 19,888 rooted tree gamma inequalities through order ten and 1,155 one-merge ellipses, with independent BFS-sign versus tree-DP counts on their overlap. These are finite exact tests, not proofs of the universal ellipse. A larger approximate random tree scan likewise showed no validated violation; unstable CDF subtraction creates spurious apparent violations in far tails, so use positive pmf recursions or exact integers.

The three margin polynomial identities and their positivity are kernel-checked over Rat in [LinearBoundary42.lean](../sims/LinearBoundary42.lean) (Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, six declarations, only propext, Classical.choice, Quot.sound). The rational polynomial identities and positivity certificates transfer to reals by their algebraic proofs; stochastic/geodesic/limit arguments are prose, not formalized end to end.

## 7. Status and next proof obligation

The original strong stochastic conjecture remains open. This work advances it by a universal two-boundary reduction in the linear regime, an unconditional asymptotic window for all trees down to 3/5, and all positive linear fractions for the at-most-four-leaf tree class. The exact signature inequality (2) is a direct analytic target and a finite-graph disproof criterion. Stronger sufficient statements are the two one-path inequalities and the ellipse for every nonpath rooted bipartite graph. For trees the one-path inequalities are already proved; the multi-merge signed moment is the main obstruction.

Sources: original conjecture and pair-displacement theorem, Benjamini, Haggstrom, Mossel, JCTB 78 (2000), 86-114, DOI 10.1006/jctb.1999.1931; Berger-Ji-Metz, European J. Combin. 81 (2019), 256-264, arXiv:1808.04261; Zhu, arXiv:2609.19728 (17 September 2026), expectation form with the distributional problem open (abstract checked 13 December). Note the known integrated interval inequality for all trees is Csikvari-Lin, Homomorphisms of Trees into a Path, SIAM J. Discrete Math. 29 (2015), 1406-1422, DOI 10.1137/140993995; this is not new BHM strong-tail progress. Independent review and scoped novelty assessment requested for the present theorem, not claimed complete.
