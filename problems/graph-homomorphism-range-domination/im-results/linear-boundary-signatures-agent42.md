# All fixed positive linear range tails for sufficiently large connected bipartite graphs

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

joining their roots by a sufficiently long path gives actual counterexamples to the original conjecture at r/L tending to 2c/(1+c^2), with the specified parity. The signatures are exact rational functions from finite pinned-height counts. Conversely strict inequalities in (2) whenever at least one boundary is not an endpoint-rooted path suffice for the conjecture at every fixed positive linear threshold for all sufficiently large graphs, using the earlier diameter-deficit reduction and the interior cost in (1). The uniform cutoff can depend on the lower linear fraction. Sections 5 and 6 prove the strict signature inequalities for all nonpath rooted boundaries, both acyclic and cyclic.

**B (all fixed positive linear fractions, all graphs).** For every epsilon>0 there exists N_epsilon such that for every finite connected bipartite graph G on n>=N_epsilon vertices and every integer r>=epsilon L,

    Pr(R(G)>=r) <= Pr(R(P_n)>=r).

This supersedes the earlier 3/5 and at-most-four-leaf tree restrictions and the later all-tree-only linear-fraction theorem from this investigation. A later [finite moderate-deviation proof](moderate-tail-agent42.md) makes the cutoff effective and covers r^4>=2^40 L^3 log L; no all-threshold assertion is made. Every bounded-deficit nonpath graph sequence in A has a strictly smaller subsequential limiting tail ratio.

**C (rooted moment gap).** For any finite rooted tree T with s edges, let B be its number of rooted binary branch merges (sum over vertices of max(number of children-1,0)). For the signature in (1),

    a_T <= gamma(C)^B,  gamma(C)=(3C-1)/(2C^2) < 1.                   (3)

The one-merge bound is sharp, attained by a rooted two-edge fork with an arbitrary bare root stem. In fact every rooted connected bipartite graph X that is not an endpoint-rooted path satisfies the sharp support inequalities

    a_X <= gamma,   a_X+c^2 |b_X| <= gamma+c^2 delta,    delta=(3C+1)/(2C^2).    (4)

Both equalities are attained by the two-edge fork, with arbitrary bare root stem. Consequently every such rooted graph satisfies

    a_X+c^3 |b_X| <= gamma+c^3 delta < 1-c^3,
    a_X^2+c^3 b_X^2 <= gamma^2+c^3 delta^2 < 1-c^3.                    (4a)

These two estimates resolve the entire boundary problem, including arbitrary branching and cycles in both boundaries. The proof for trees is elementary; for cyclic graphs it uses a new root-conditioned affine-fiber extension of Agent129's half-square rank theorem and the FKG positive association of pinned height maps (Section 6).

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

## 5. Sharp signed support for arbitrary branching; all linear tree thresholds

This is a new elementary induction which supersedes the earlier one-merge case split. Put k=c^2=(C-1)/(C+1) and M0=1+k=2C/(C+1). Use the two tests F_+(j)=G(j)+k H(j) and F_-(j)=G(j)-k H(j), with G,H as in Section 3. Both are positive and nondecreasing. Indeed |H(j)|/G(j)<=1/c, and the ratio of successive differences of H to G is (-1)^(j+1)/c^2. More explicitly F_+ is constant on (0,1),(2,3),... and F_- on (1,2),(3,4),... . Bare root extension sends F_+ to C F_- and vice versa.

We prove simultaneously by induction on s=|T|-1, for each sign, that

    E F_±(M_T)/C^s <= M0,
    E F_±(M_T)/C^s <= F0=(3C^2-1)/(C^2(C+1)) = gamma+k delta

in the second line when T is not an endpoint-rooted path. Note F0<M0 since 2C^3-3C^2+1=(C-1)^2(2C+1)>0. On endpoint-rooted paths the first line follows from a=b=1. A unary root is immediate by the extension eigenrelations, preserving the nonpath condition. Otherwise split the root branches into two nonempty rooted trees with edge counts s1,s2>=1 and independent maxima U,V. Set x=C^s1,y=C^s2. By induction the two expectations are at most M0 x and M0 y. Use the exact identity

    E F_σ(max(U,V)) = E F_σ(U)+E F_σ(V)-E F_σ(min(U,V)).

Each branch has probability at least 1/2 of maximum >=1, by its first edge. Independence and monotonicity therefore give

    E F_+(min(U,V)) >= D_+=F_+(0)=M0,
    E F_-(min(U,V)) >= D_-=F_-(0)+(F_-(1)-F_-(0))/4
                                  =(C^2+1)/(C+1).

For the minus sign, x,y>=C. Clearing positive denominators, the desired bound is exactly

    C^2[2C(x+y)-(C^2+1)] <= (3C^2-1)xy.

The difference equals (C^3-C)(u+v)+(3C^2-1)uv with u=x-C,v=y-C nonnegative. For the plus sign and both s1,s2>=2, the bound is exactly

    2C^3(x+y-1) <= (3C^2-1)xy.

Writing u=x-C^2,v=y-C^2, the difference equals

    C^3(C-1)^2(3C+2)+C^2(C-1)(3C+1)(u+v)+(3C^2-1)uv >= 0.

If instead one branch consists of a single edge, say x=C, its exact F_+ expectation is C(1-k)=M0. This cancels D_+, leaving a normalized bound M0/C=2/(C+1)<F0. Thus the induction closes for both signs, with no restriction on the number, lengths or parity of the branches. Taking the maximum over signs proves the second inequality (4). The first is (3). The fork has a=gamma, |b|=delta, so both inequalities are sharp.

For every 0<=lambda<=k, interpolation of a<=gamma with a+k|b|<=gamma+k delta gives a+lambda|b|<=gamma+lambda delta. In particular with lambda=c^3,

    1-c^3-(gamma+c^3 delta) = c^2(1-c)^3/(1+c^2)^2 > 0.

For the ellipse put lambda=c^3|b|/a; a>0, |b|<=a/c by the pointwise |h|<=g, so lambda<=c^2=k. Multiplying the interpolated support bound by a gives

    a^2+c^3 b^2 <= a gamma+c^3 |b| delta
                       <= sqrt((a^2+c^3 b^2)(gamma^2+c^3 delta^2)).

Consequently a^2+c^3 b^2<=gamma^2+c^3 delta^2, and the exact margin is

    1-c^3-(gamma^2+c^3 delta^2) = c^2(1-c) P_c(c)/(1+c^2)^4,
    P_c(c)=2c^8+2c^7+8c^6+11c^5+14c^4+6c^3+6c^2-3c+2 > 0.

The quadratic part has negative discriminant and all remaining coefficients are positive. This proves both inequalities (4a). No continuous or discrete convex order theorem is needed for this stronger argument.

If at least one of two rooted tree boundaries is not an endpoint-rooted path, the numerator of (1) is strictly below 1-c^3 for either parity: use the first inequality (4a) when the other boundary is an endpoint-rooted path, and the second plus Cauchy-Schwarz when both are nonpath. When both are paths but d_int>=1, the interior cost C^(-d_int) defeats the possible parity reversal as in Section 3. When both are paths and d_int=0 the full tree is a path. Thus every bounded-deficit nonpath tree sequence has a subsequential strict limiting comparison at any rho in (0,1). The same compactness argument as for B gives the theorem for all sufficiently large trees at all fixed positive linear fractions. Section 6 removes the tree assumption.

The next section closes arbitrary cyclic boundaries by a different induction, using half-square contractions rather than decomposing at articulations.

## 6. All rooted connected bipartite graphs: half-square rank with a root-conditioned block

This is the cyclic-boundary extension. We use the central even-twist and half-square rank arguments of [Agent129](zero-rank-stochastic-agent129.md) and its [spanning-tree profile refinement](spanning-tree-profile-rank-agent129.md), with a new affine-fiber conditional rank lemma. Those manuscripts give self-contained proofs of the decreasing weight property used below. Their external priority and independent review remain separate from this new deduction.

### 6.1. Conditional rank lemma

Recall the setup. For connected bipartite G with parts A,B, choose one pinned vertex of B, and take the parity sigma of the integer half-heights on B. In the half-square on B, the zero components are determined by sigma: vertices sharing an A neighbor are equal in height precisely when their half-height parity agrees. Contract zero edges, obtaining a connected bipartite quotient Q_sigma, retaining one multiedge for each nonmono A vertex (its neighbors meet exactly two zero components). For mono A vertices all neighbors lie in one component. The number of original maps with given sigma is

    w(sigma)=2^z N(Q_sigma),

where z is the number of mono A vertices and N counts pinned maps. Conditional on sigma, the quotient pinned map is uniform and every mono A vertex has its own independent fair sign about its neighbor height. This is the literal bijection from A129.

Write V=F_2^(|B|-1) for the pinned parity space. The linear forms L are differences on all half-square edges, and support inclusion is their nonzero-set inclusion. Set U_x={y in V:supp(y) subset supp(x)} and rho(x)=dim U_x=K_B-1, where K_B is the number of zero components. The forms span V*, and w is nonincreasing under support inclusion, by the central even-twist and cut-contraction lemma of A129. In particular every positive superlevel set of w is a support ideal.

For any spanning tree T of G, choose for each a in A a star tree on its T-neighborhood in B, empty for degree one. Their union is a spanning tree on B, and its forms give a basis of V*, with a block J_a of size d_T(a)-1 for each a. On U_x the restrictions of the forms in each block have linear span of dimension at most one: the full G-neighborhood of a meets at most two x-zero components. This proves the unconditional rank bound of A129.

Now fix a root r in A and choose T containing its entire star, so d_T(r)=d_G(r)=d. Choose the root's star tree on its B neighbors centered at one fixed neighbor. Condition on the vector tau of root-block basis values. It is zero exactly when r is mono. We prove the stronger bound, for each nonempty conditional fiber separately,

    (K_B-1) - 1_{tau != 0}
           <=_st sum_{a in A, a!=r} Bernoulli(1-2^(1-d_T(a))),            (7)

with independent Bernoulli variables. For x in the affine fiber V_tau, the restriction map from U_x to the root block has rank zero if tau=0, since then every root-block form vanishes at x and hence on U_x; otherwise rank exactly one, since the rank is at most one and x itself lies in U_x. Thus U_x intersect V_tau is an affine space containing x, of dimension rho(x)-1_{tau!=0}.

For clarity, we reconstruct the polynomial-basis proof on this affine fiber, which is not the unconditional result. The weight restricted to V_tau is decreasing under the inherited support order. Decompose its superlevel sets into ideals J within the fiber. For x in J, the functional on F_2^J given by summing a function over U_x intersect V_tau is well-defined, since every point there is below x and in the fiber. These functionals are independent by unit triangularity in a linear extension of support inclusion. The basis forms outside the fixed root block are affine coordinates on V_tau, identifying it with a binary cube. For each squarefree monomial in these coordinates, define its cost to be the number of other blocks containing one or more factors. On U_x intersect V_tau each block's factors are affine functions of at most one linear coordinate; after multiplication and squarefree reduction their degree is at most one per occupied block. The restricted total degree is at most cost. If cost is less than rho(x)-1_{tau!=0}, the functional annihilates this monomial, by summing a lower-degree polynomial over an affine binary cube.

Greedily retain monomial evaluations on J in graded lex order, producing a basis indexed by a Boolean downset (dependence of a monomial on earlier ones propagates to all supersets after multiplication by missing variables and squarefree reduction). The independent functionals with adjusted rank at least k annihilate every retained monomial of cost less than k, so their count is at most the number of retained monomials of cost at least k. Uniform membership in a Boolean downset cannot increase the upper tail of the increasing cost function relative to the full binary cube, by negative association of a decreasing indicator and an increasing indicator on independent fair bits (elementary induction, or the product Harris inequality). On the full cube the cost has exactly the independent occupied-block law in (7). Mixture over weighted superlevel ideals gives (7) for the conditional distribution, with no independence assumption on the actual root-block bits. This affine argument is essential; unconditional rank domination alone does not permit conditioning on an arbitrary parity pattern.

### 6.2. Exact parity tests and root correction

Write t=log z, C=cosh t, c=tanh(t/2), C2=cosh(2t)=2C^2-1. Retain k=c^2, M0=1+k, and define

    f(d)=1+(1-2^(1-d))(2C^2-2),   q_d=f(d)/C^d,    d>=1.

For every connected rooted G with >=2 vertices and root r in A, use a height map pinned at r. Write m_A,m_B for the maximum heights on A,B. Their difference in absolute value is exactly one, since every vertex has a neighbor and the two colors have opposite parity. (m_B may be -1.) Using the explicit formulas for G(j),H(j) in Section 3, the two nondecreasing tests have the exact color identities

    F_+(M)=(1-c^2) cosh(t(m_A+1)),
    F_-(M)=(1-c^2) cosh(t(m_B+1)).                              (8)

Indeed G(j)=cosh(tj)+c sinh(tj), H(j)=(-1)^j[cosh(tj)+c^(-1)sinh(tj)]. The first test rounds the full maximum up to the odd height m_A+1, the second up to the even height m_B+1.

We induct on the number of vertices, simultaneously for every t>0, assuming for every smaller connected rooted bipartite graph that a<=1 (and the stronger nonpath bounds when appropriate). In the A-half-square contraction, the maximum m_A/2 is exactly the maximum of the pinned quotient on K_A vertices. Denote by G_{2t} the G test with parameter 2t. Then cosh(2t j+t)=C G_{2t}(j), and the quotient induction gives E G_{2t}(M_Q)<=C2^(K_A-1). The unconditional spanning-tree profile rank bound gives, for ANY spanning tree T,

    E F_+(M)/C^s <= M0 product_{b in B} q_{d_T(b)}.             (9)

Here the expectation of C2 to the rank of the independent Bernoulli profile is exactly product f(d), and sum_{b in B} d_T(b)=s.

For F_- contract on B, pinning any B vertex and repinning the original map at r after the quotient map and mono signs are chosen. The root r either is mono or nonmono according to tau in (7).

If r is mono, all its B neighbors have the same quotient height, so root height is the common doubled height plus an independent fair sign. Repin the quotient at that component. Given its maximum j, averaging the sign in (8) gives

    (1-c^2) [cosh(2tj)+cosh(2t(j+1))]/2
      =(1-c^2) C^2 G_{2t}(j).

Consequently conditional on the parity pattern sigma, its expectation is at most (1-c^2) C^2 C2^(K_B-1).

If r is nonmono, its B neighbors belong to two quotient components u,v with adjacent unit half-heights, and r is their forced midpoint in full heights. Let j be the quotient maximum measured from the higher of u,v, so the two pinned maxima are j and j+1 (the identity holds for either orientation). Formula (8) equals

    (1-c^2) cosh(2t(j+1))
      =(1-c^2) [G_{2t}(j)+G_{2t}(j+1)]/2.

Because the quotient law is uniform, repinning it separately at u and at v gives uniform pinned laws, so the conditional expectation is at most (1-c^2) C2^(K_B-1), with NO factor C^2. This is the required root-sensitive improvement over a separate color bound.

Apply (7) in the two cases. Put U=product_{a != r} f(d_T(a)). Conditional rank moments are at most U in the mono case and C2 U in the nonmono case. Therefore

    E F_-(M) <= (1-c^2) U [C^2 P(mono)+C2 P(nonmono)].           (10)

To bound the last two probabilities, pin the original graph at r. Its finite set of height maps is closed under coordinatewise minimum and maximum: these operations preserve the edge 1-Lipschitz condition, and the fixed opposite endpoint parities then force difference exactly one. Thus uniform pinned height maps are positively associated by the classical FKG inequality (uniform weight on a sublattice of a product of finite chains is log-supermodular). Each of the d neighbor signs is fair by height reflection, and the events of sign +1 are increasing. FKG applied successively gives Pr(all +1)>=2^(-d); by reflection Pr(all -1)>=2^(-d). Hence P(mono)>=2^(1-d). Since C2>C^2, (10) is bounded by

    (1-c^2) U [C^2 2^(1-d)+C2(1-2^(1-d))]
       =(1-c^2) U f(d+1).

The last equality is an exact scalar identity. Dividing by C^s proves the second profile inequality, for any T containing the whole root star:

    E F_-(M)/C^s <= M0 q_(d+1) product_{a in A, a!=r} q_{d_T(a)}. (11)

This degree-shifted bound is the new ingredient. Neither independence of the root signs nor independence of the block-occupancy variables in G is asserted.

### 6.3. Closing the induction

Let alpha=(3C^2-1)/(2C^3). Then

    q_1=1/C, q_2=1, q_3=alpha,  1/C<alpha<1,
    q_d<=alpha for all d>=3.

Indeed f(d+1)-f(d)=2^(1-d)(C^2-1), so C f(d)-f(d+1)=(C-1)[f(d)-2^(1-d)(C+1)]>=0 for d>=2, using f(d)>=C^2 and 2^(1-d)<=1/2. This proves the decreasing sequence q_d for d>=2. The strict bounds on alpha are elementary (2C^3-3C^2+1=(C-1)^2(2C+1)). Also M0 alpha=gamma+c^2 delta and M0(alpha+C^(-2))/2=gamma.

Trees, including endpoint-rooted paths, satisfy the induction by Sections 4-5. If G has a cycle and the root is a leaf, delete its incident bridge and root the smaller graph at its neighbor. The root extension eigenrelations preserve both a,b; the smaller graph is still cyclic, so induction applies. Otherwise d>=2.

The full-star spanning tree in (11) gives E F_-/C^s<=M0 alpha. For the other test, choose any vertex b in B on a cycle. If its graph degree is >=3, its entire star can be extended to a spanning tree, and its q factor in (9) is <=alpha. If its degree is two, it is noncut (the cycle gives a route between its two neighbors after deletion), and a spanning tree can be chosen leaving b as a leaf. Then q_1=1/C<alpha. All other q factors are <=1. Thus E F_+/C^s<=M0 alpha as well, even if a different spanning tree is used. This proves a+c^2|b|<=gamma+c^2 delta.

For a itself, select a full-root-star spanning tree T in (9)-(11); it has at least two leaves, none equal to r because d>=2. There are three possibilities for a pair of leaves.
* Both in B: (9) <=M0/C^2 and (11) <=M0 alpha.
* One in each color: (9) <=M0/C and (11) <=M0 alpha/C. Their sum is <=M0(alpha+1/C^2), since alpha+1/C^2-(1+alpha)/C=(1-1/C)(alpha-1/C)>=0.
* Both in A: (11) <=M0 alpha/C^2 <=M0/C^2, and use the separately established F_+ bound M0 alpha.

In every case, averaging the two expectations gives a<=M0(alpha+1/C^2)/2=gamma<1. This closes induction for all graphs and all positive t. Quotient multiedges do not affect pinned height maps, so simplification of parallel edges before applying induction is harmless. Singleton quotients have a=1; they have strictly fewer vertices than G because both color classes are nonempty. The induction therefore has no circular dependency on the strong range conjecture.

We have now proved (4) for all rooted connected bipartite graphs. Its sharpness remains the two-edge rooted fork; the same interpolation and ellipse proof of Section 5 establishes (4a) for every nonpath rooted graph. In particular if one boundary is nonpath and the other an endpoint-rooted path, the numerator for either sign of (2) is <1-c^3; if both nonpath the ellipse and Cauchy-Schwarz give the same strict bound. Hence in Section 3 the general sufficient condition is established. Every putative infinite sequence of nonpath counterexamples with r>=epsilon L has bounded diameter deficit by the prior theorem, and rho in a compact subinterval of (0,1) by the 15L/16 result. The subsequential formula (1) contradicts its counterexample property. This proves B for ALL finite connected bipartite graphs. It does not cover r/L tending to zero.

### 6.4. Reproduction and evidence

[LinearBoundaryGraph42.lean](../sims/LinearBoundaryGraph42.lean) checks six scalar degree-profile and root-correction statements over Rat under Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; only standard axioms. The probability, affine-rank and induction proofs above are prose. [Exact diagnostic](../sims/linear_boundary_graph42.py) enumerates height maps literally from BFS tree signs, tests each conditional fiber in (7), the root mono probability, and (9),(11) at eleven rational c values. Results: 452 nonsingleton connected bipartite atlas roots, 1,305 conditional fibers, 4,972 profile parameter cases, 16,602 literal maps; plus 122 seeded random connected bipartite roots of orders eight to twelve, 1,168 conditional fibers, 1,342 profile parameter cases, 27,946 literal maps. All pass. These are diagnostics, not premises of the theorem.

The earlier [support diagnostic](../sims/linear_boundary_support42.py) checked 19,690 nonpath rooted tree and 4,840 nonpath connected bipartite atlas root-parameter cases within 19,888 and 4,983 totals. The [tree signed-support core](../sims/LinearBoundarySupport42.lean) has six strict scalar checks, and [LinearBoundary42.lean](../sims/LinearBoundary42.lean) has the cherry ellipse polynomial identity and positivity plus historical one-merge and 3/5 calculations. All three Lean files pass strict standard-only axiom reports. No end-to-end Lean proof of graph counting or the limiting argument is claimed.

## 7. Status and next proof obligation

The original strong stochastic conjecture remains open at general sublinear and intermediate thresholds. This work advances it by an exact universal boundary reduction and a sharp universal signed-moment theorem, and resolves its entire fixed-positive-linear-fraction asymptotic regime: for every fixed epsilon>0, all sufficiently large connected bipartite graphs satisfy the comparison at every integer r>=epsilon(n-1). The general cyclic signature problem is now closed; the essential new step was the affine-fiber root-conditioned rank lemma combined with FKG and the exact nonmono midpoint identity. The [finite moderate-deviation strengthening](moderate-tail-agent42.md) closes r^4>=2^40 L^3 log L and makes fixed-linear cutoffs effective. The remaining problems are thresholds below that window, particularly the diffusive regime, and the full original all-order all-threshold comparison. No original-solution count is claimed. Independent review of the present proof (including the A129 rank dependency) and external priority assessment requested.

Sources: the classical FKG association theorem, Fortuin, Kasteleyn, Ginibre, Commun. Math. Phys. 22 (1971), 89–103; original conjecture and pair-displacement theorem, Benjamini, Haggstrom, Mossel, JCTB 78 (2000), 86-114, DOI 10.1006/jctb.1999.1931; Berger-Ji-Metz, European J. Combin. 81 (2019), 256-264, arXiv:1808.04261; Zhu, arXiv:2609.19728 (17 September 2026), expectation form with the distributional problem open (abstract checked 13 December). Note the known integrated interval inequality for all trees is Csikvari-Lin, Homomorphisms of Trees into a Path, SIAM J. Discrete Math. 29 (2015), 1406-1422, DOI 10.1137/140993995; this is not new BHM strong-tail progress. Independent review and scoped novelty assessment requested for the present theorem, not claimed complete.
