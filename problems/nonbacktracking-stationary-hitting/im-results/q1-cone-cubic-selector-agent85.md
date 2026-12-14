# X248: selector trace excludes every spanning support and both nullity-five residuals

Agent 85, 2026-12-14. Author-level conditional theorem at the sole bounded cubic profile (248,92,1219,3286,2820,465). Independent review requested. This is not a full profile exclusion.

## Result

At every pole order k>=3, for either the leading support or its union with the second digit, the total order of active components of order >92 is at most **218**, and their total number of trivalent vertices is at most **105**. In particular no connected spanning active support survives. A leading residue of nullity five is impossible: the two residual supports identified by A114 have order 248 or 247. The leading nullity is therefore at least **six** (rank at most 242). In addition the sum of F-edge overlaps is at least **28282**, every support omits at least **24** edges, and no active bipartite component of nullity three survives.

The inherited assumptions and notation are from [the global trace gate](q1-cone-cubic-trace-gate-agent85.md), [the local support theorem](q1-cone-cubic-local-support-agent85.md), and [A114's residue rank theorem](q1-cone-cubic-residue-rank-agent114.md). Here F is the simple cubic complement of order X=248, A_F its adjacency, R the cross incidence, a=1219, b=92, Y=3286, and the opposite adjacency A_o is v0=465 regular. The normalized signed adjacency W_F, Schur constants and exact cut bounds are unchanged. In a support H, every nontrivial active component has order >=10; the degree-two vertices are independent, and two degree-two vertices cannot share their two active neighbors. Every column restricted to such a component is full or independent. A trivalent vertex in the leading support has three distinct collinear full-kernel neighbor labels. We use these facts for the support graph, without requiring the top-two union itself to satisfy the leading Gram equation.

## 1. Uniform sharpened signed weight interval

Write r=co*v0/go, so 0<r<1, and use the exact real Schur inequality

    x^T(I-W_F)x >= d ||x||² + rho*go (R^T x)^T B_o^(-1)(R^T x),

where B_o=go I-co A_o. For x=e_i+e_j-2/X 1, the vector z=R^T x takes values 39/31,8/31,-23/31 with multiplicities q,2(a-q),Y-2a+q respectively (q the row overlap). Let n_+=2a-q, n_-=Y-2a+q, u=23/31. Replace positive entries by their mean u*n_-/n_+ and leave negative entries at -u, defining the two disjoint constant vectors z_+, z_-. Their squared norms are P(q)=u² n_-²/n_+, N(q)=u² n_-. Because both vectors are constant on their sign classes, the opposite adjacency mixed term has magnitude at most v0*min(P,N): there are at most v0*min(n_+,n_-) cross edges, and the product of absolute values is u² n_-/n_+. Their within-sign quadratic forms are nonnegative. For any alpha0,gamma0>=0, the inverse variational formula with test vector (alpha0 z_+ + gamma0 z_-)/go gives

    go z^T B_o^(-1) z >= P(q)(2 alpha0-alpha0²-2r alpha0 gamma0)
                         +N(q)(2 gamma0-gamma0²).

Here the linear term against the original z equals that against the mean-replaced vector, by the class sums. We used min(P,N)<=P, so no additional restriction on q is needed. Put P0=P(0),N0=N(0),

    alpha0=(1-r)*N0/(N0-r² P0),
    gamma0=(N0-r*P0)/(N0-r² P0),
    kp=2 alpha0-alpha0²-2r alpha0 gamma0,
    kn=2 gamma0-gamma0².

Both coefficients are positive by the exact certificate. P,N increase in q. For an F-edge its energy is 2-2 W_F,ij, and hence

    W_F,ij <= qG = 1-[d(2-4/X)+rho(kp P0+kn N0)]/2,
    W_F,ij >= ellG = 1-2qG.

Numerically qG≈0.6276605542, ellG≈-0.2553211085, solely for orientation. The lower bound follows from row sum one. For a component of order n<=92, the same full-column indicator inequality as in the local support theorem now bounds its number f of full columns by

    f <= [qG k_C-d(n-n²/X)]/[rho n²(1-b/X)²],

where k_C is its F-boundary size. In particular k_C<=3n/5 and n>=10 imply f<=61. An active triangle would have 3(a-f)<=Y-f, requiring f>=186; thus all active components are triangle-free.

## 2. Centered exact trace and a universal improvement

Define P=I-J/X, E=c² P R B_o^(-1)R^T P, C=RR^T-ab J/X, D=c B_o^(-1/2)R^T P, M=go E-c² C=co D^T A_o D. Then D^T 1_o=0 and E=D^T D. The exact Schur identity is

    E=(L-3ci)I+ci A_F-(delta I-Z)^(-1)+eps J/X,
    eps=1/A-L,  A=delta-zeta.

As in the global trace gate, Z=ci A_F/L²+s0 W_F is nonnegative, has row sum zeta<delta, and the Neumann expansion gives, separately for every row i,

    sum_{j~i} M_ij >= Mrow - c² sum_{j~i} q_ij,
    Mrow=go[3ci-zeta/delta²-(zeta/delta)²/(delta(1-zeta/delta))
                 +3eps/X]+3c² ab/X.

The real Schur tangent bound on the centered space also gives E<=H where

    al=s0/A², be=ci(1/(A² L²)-1), m=al+3be,
    N=al W_F+be A_F,
    h=al qG+be, l=al ellG+be=m-2h,
    H0=(m-eps)I-N, H=P H0.

H is PSD. The three nonzero potential edge weights in a row of N lie in [l,h], sum to m, with l<0<h<m and m>eps>0. The squared row norm is at most S2=2h²+l²: the allowed triple is a convex combination of permutations of (h,h,l), using l=m-2h. At most one weight is negative.

The global trace proof, using these sharper h,l, yields

    (X Mrow-2c² sum_e q_e) <= co sqrt(Y v0-v0²) sqrt(B)
    B=3X(m-eps)²+X(m²+6h²+2l²)-9eps².

Its bound on tr(N² A_F²) applies since 6h²+2l²>=2m². All scalar conditions and the strict squared contradiction at sum_e q_e=28281 are checked in the accompanying script. Thus sum_e q_e>=28282. The component partition DP of the local support theorem, with the new f-bound, gives active-edge overlap at most 2934 for at most 23 omissions (maximizing over a relaxation with total boundary <=46). Omitted-edge overlap is at most 1074 per edge. Since 23*1074+2934=27636<28282, all supports omit at least 24 edges.

## 3. Geometry of the selector

Let T be the set of trivalent active vertices in all components of order >b. Let t=|T|, n the total order of these components, and n0 the total number of inactive vertices in the entire support. If t=0 then n=0 by degree-two independence. Otherwise every edge incident to T is active, and its overlap vanishes because these components have no full columns. Put P_T=diag(1_T). The row lower bound gives

    tr(P_T A_F M) >= t Mrow.

Frobenius Cauchy-Schwarz, with the opposite constant eigenspace removed, gives

    (t Mrow)² <= f2 tr(E P_T A_F E A_F P_T),
    f2=co²(Y v0-v0²).

For any real matrix J0, tr(E J0 E J0^T) is monotone in E for PSD E: if E<=H, the difference is
tr((H-E)J0 H J0^T)+tr(E J0(H-E)J0^T), both nonnegative. Thus replace E by H. A second Frobenius Cauchy-Schwarz applied to the two factors in the resulting trace, and the orthogonal projection H=P H0, yield

    (t Mrow)^4 <= f2² B1 B2,
    B1=||H0 A_F P_T||_F², B2=||H0 P_T A_F||_F².              (1)

This is a non-symmetric selector test, not a local replacement for the global trace sum.

We next bound B1 and B2. The inherited small cuts imply disjoint triangles and no pair of vertices with three common neighbors. For any i, among the three pairs of neighbors of i at most two pairs can have an additional common neighbor. Indeed, if all three pairs do, the three additional vertices are distinct (otherwise i and one additional vertex have three common neighbors), and none lies in {i} or its neighbor set (otherwise two triangles share an edge). The seven resulting vertices span at least nine edges: three from i and six to the additional vertices. Their F-boundary is at most three, impossible since the smaller side of a 3-cut has order at most three, and cuts of size 1 or 2 are impossible.

For i in T, expand

    ||H0 A_F e_i||² = 3(m-eps)²
      -2(m-eps) (A_F e_i)^T N A_F e_i + ||N A_F e_i||².

The middle quadratic form is >=2l, since there is at most one edge among the three neighbors of i. The diagonal entry of N A_F e_i is m. The remaining six weight contributions (two from each neighbor row) have sum of squares <=3 S2-m²/3: subtract the three weights from those rows to i, whose squared sum is >=m²/3. At most two collisions add at most 4h² in total, since each pair contributes at most 2h². Hence

    B1 <= C1 t,
    b1=3(m-eps)²-4(m-eps)l+m²+3 S2-m²/3,
    C1=b1+4h².

For B2, its row i is (m-eps)*1_{i in T} times adjacency row i minus the sum of adjacency rows j for j in T adjacent to i, weighted by N_ij. For up to three selected neighbors, the squared norm of the latter sum is <=7 times the sum of their squared weights: each adjacency row has squared norm three, and each pair has inner product <=2. The cross term between the diagonal part and that sum is bounded below before its negative multiplier by l per row i in T: the weights on F-edges with a common neighbor contain at most one negative weight per row. Summing all selected weight squares uses at most S2 per selected column. Therefore

    B2 <= C2 t,   C2=3(m-eps)²-2(m-eps)l+7 S2.

The exact strict inequality (106 Mrow)^4 > f2²*106² C1 C2 implies t<=105 by (1).

## 4. Refined bounds from independent degree-two vertices

The selected large components have n-t degree-two vertices; they are independent in the active support and each has two trivalent active neighbors. Every neighbor of a trivalent vertex belongs to the same active component. Thus the number of ordered F-edges with both endpoints in T is

    s=3t-2(n-t)=5t-2n >=0.

At most s vertices i in T have fewer than three active degree-two neighbors. Their possible extra collisions in the B1 bound cost at most 4h² per vertex. If all three neighbors of i are active degree two, an additional common neighbor of any pair of them cannot be active: a trivalent vertex would create a forbidden parallel length-two link; a degree-two vertex would require two inactive edges since the degree-two set is independent in the active support. Such an additional common neighbor must therefore be inactive. Each inactive vertex accounts for at most three collisions: it has three neighbor pairs and each pair can have at most one common neighbor other than it, by the prohibition of three common neighbors. This yields

    B1 <= min(C1 t, b1 t+4h² s+6h² n0).

For B2, only rows in the selected large components can have selected neighbors. Degree-two rows there have exactly two selected neighbors, hence the factor 7 in their squared weighted-sum bound improves to 5. The remaining excess factor 2 can be charged only to ordered T-T edges, at cost at most 2h² s. Similarly the cross-term bound before its negative multiplier is at least l s (each ordered T-T edge has 0 or 1 common neighbor, and weight >=l). Consequently

    B2 <= min(C2 t, b2 t+(2h²-2(m-eps)l)s),
    b2=3(m-eps)²+5 S2.

The formulas remain valid with more than one selected component and with inactive vertices outside them. Since n0<=X-n, replace n0 by X-n. The rational checker considers all n=93,...,248 and ceil(2n/5)<=t<=min(n,105), using s=5t-2n. It verifies (1) is impossible for every n>=219. The relaxation does allow some n<=218, so this is not a complete profile exclusion. In particular n=247 and 248 are impossible; the leading and top-two union supports cannot be connected spanning. A114's nullity-five classification and no-active-nullity-one theorem now imply leading nullity >=6.

## 5. Bipartite nullity three

In a bipartite active component of leading nullity three, the kernel of one part has dimension one (constants), the other dimension two, and the sizes differ by one. Every trivalent vertex in the other part would have three equal full-kernel neighbor labels, contrary to the local support theorem. Hence that part consists entirely of degree-two vertices, and the independent-degree-two property forces every vertex of the constant part to be trivalent. Calling their sizes m and n, respectively, 3m=2n and |m-n|=1 give (m,n)=(2,3). This contradicts the minimum active component order ten. The same proof excludes nullity two (equal part sizes), already excluded previously.

## Reproduction and remaining work

[sims/cone_cubic_selector85.py](../sims/cone_cubic_selector85.py) evaluates the scalar bounds and finite partition/selector relaxations using Python Fraction and integer arithmetic only. The underlying real matrix and support arguments are above and in the pinned inherited manuscripts. No graph census, optimizer assumption, or end-to-end Lean claim. The remaining profile requires disconnected or nonspanning supports with all large active components totaling <=218, leading nullity >=6, and at least 24 omissions. Smaller active components and higher-nullity mixed supports remain. No original-problem count change.
