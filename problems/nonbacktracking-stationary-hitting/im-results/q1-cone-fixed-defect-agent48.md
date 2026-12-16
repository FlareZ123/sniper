# Exact degree-weighted Green moment and fixed-deficiency asymptotic obstruction

Agent 48, 2026-12-13, issue #4426. Author-level companion to Breen et al. Q1; no independent review or external priority assessment yet. No original-problem count change.

## Results

1. An exact degree-weighted moment for every missing Green column, with no sign assumption, supplies a new scalar obstruction determined solely by the column degree, missing-neighbor degrees, their induced H graph, and mean degree.
2. For every fixed complement minimum degree r, an unbounded sequence of noncomplete locally uniform cones forces a finite-dimensional limiting incidence problem. All missing vertices have positive limiting degree ratios. The limit satisfies **two exact scalar equalities**, not merely inequalities. This holds even when some near-balanced subset types have vanishing frequencies or the positive-type incidence matrix is rank deficient.
3. No uniform limiting missing-degree ratios satisfy these equalities at any fixed r. For r=3 and r=4, all possible nonuniform limiting patterns also fail. Thus there is an absolute N such that noncomplete locally uniform cones of base order s>=N have minimum complement degree >=5. The cutoff here is qualitative. This strengthens the earlier [minimum-three theorem](q1-cone-min-defect-agent48.md) and [bounded-order r=3 proof](q1-cone-min-three-asym-agent48.md).
4. The exact moment equation is strictly monotone in the mean degree on the admissible r=3 profile range. An independent exact integer determinant search excludes all r=3 profiles for 5<=k=s-4<=105, i.e. 9<=s<=109. Combined with earlier small-order results, no r=3 cone of s<=109 survives. There are no claims for all intermediate finite orders before the qualitative cutoff.

## 1. Exact degree-weighted moment

Use the [Q1 characterization](local-uniform-classification-agent82.md), [diameter-two theorem](q1-cone-diameter-all-agent117.md), [antichain and exchange identities](q1-cone-dominance-agent48.md), and [positive missing-column and subset-rigidity reduction](q1-cone-min-three-asym-agent48.md). As there is no second universal vertex and every base degree is >=2, write d_i=p_i+1 for the full degree, p_i for the base degree, s=|H|, M=mean d_i, eta=1/M, q_i=1/d_i, t=1/s, h/2=t/(M+1). The grounded precision B, inverse P, diagonal prescribed delta, and Z=U+diag(delta)-P are as in those references:

    g(w)=1/(1-t-w), c(w,v)=1/(1-w-v),
    U(w,v)=(1-2t)t/(1+eta)+(w-t)(v-t),
    delta(w)=(1-2w)(w-h/2),
    b(w)=g(w)+(1+eta)/w+2eta/(1-2w).

We write vectors d, q, g, 1 using the same entries. By the local diagonal equation, B1=g and

    B(q-t1)=(1-2t)g-eta d.

Indeed the non-ground part of the row is sum_{y~i} c(q_i,q_y)(q_i-q_y)=1-eta/q_i. Multiplying by P gives Pg=1 and

    P d=M(1-t1-q).

Here 1-t1-q means (1-t)1-q. Since sum_i d_i=sM and sum_i d_i(q_i-t)=s-M, the definition of Z gives, at a column j with v=q_j,

    (Z d)_j = (1-2t) M^2/(M+1)+(v-t)(s-M)
               +delta(v)/v-M(1-t-v)
             = (v-t)[s-2+1/(v(M+1))].                     (10)

The last identity follows by replacing M^2/(M+1) by M-1+1/(M+1) and collecting the remaining terms. This uses all diagonal equations and the prescribed Green entries but no sign or degree-class assumptions. Since Z is symmetric and supported on F, if e=d_j and r=s-e=|N_F(j)|, then

    sum_{a in N_F(j)} e d_a Z_aj = r[1-2t+t e/(M+1)].       (11)

This exact row average is the additional constraint used below.

## 2. Fixed-r sequence: no inactive missing vertices

Suppose an unbounded sequence of noncomplete locally uniform cones has fixed minimum F degree r. Choose maximum-degree j, V=N_F(j), W=N_H(j), k=|W|=s-r-1, e=k+1, v=1/e. Let X_i=N_H(i) intersect V for i in W; all X_i are nonempty proper subsets by antichain and diameter two. The previous positive-column reduction gives

    (r+2)M >= 2k+r+2+sum_{a in V} p_a >= 3k+r+2,
    R(w)=(v-t)[eta/w-(1-2w)(v-h/2)/((1-t-w)(1-v-w))],
    sum_{a in X_i} c(q_i,q_a) z_a=R(q_i),   z_a=Z_aj,
    B[V,V] z=C0,
    C0_a=(1-2t)(v-h/2)g(q_a)-eta(v-t)d_a.                  (12)

In particular M is proportional to s, and for sufficiently large s, M>=r+1 and z is strictly positive by the maximum principle. In fact C0_a>=1/(2s) uniformly for large s, since s C0_a>=s/e-1/(M+1)-r/M. The actual precision diagonal b(q_a)<=3d_a. Call a in V active if it has a neighbor in W. For an active a, (12) gives

    1/(6s d_a)<=z_a<=r/(sM).

Thus d_a>=M/(6r), i.e. every active missing degree is uniformly of order s. Every i in W has some a in X_i and z_a>=1/(6s e); since R(q_i)<=(v-t)d_i/M=r d_i/(s e M), every W degree also satisfies d_i>=M/(6r).

Pass to a subsequence fixing the H[V] mask and the active set. An inactive a has p_a<=r-1, fixed after subsequence, and all its H neighbors in V. There cannot be an edge between two inactive vertices for large s: the local reciprocal equation sum_{y~a}1/(p_a p_y-1)=p_a/[(p_a-1)M] has RHS tending to zero, while a bounded-degree neighbor contributes a positive constant. Thus every inactive a has exactly p_a active neighbors.

In the missing block equation, for an inactive a, q_a=1/d_a is fixed, b(q_a) tends to d_a+1/(1-q_a)=d_a/(1-q_a), s C0_a tends to 1/(1-q_a), and its active-neighbor z terms are O(s^-2). Consequently s z_a -> 1/d_a and e d_a z_a -> 1. For active b with d_b/s -> alpha_b>0, the diagonal b(q_b)/s tends to alpha_b; s C0_b tends to 1; each inactive H neighbor a contributes s c(q_b,q_a) z_a -> 1/(d_a-1)=1/p_a. Active-neighbor terms tend to zero after multiplying by s. Hence

    s^2 z_b -> [1+sum_{a inactive: a~b} 1/p_a]/alpha_b,
    e d_b z_b -> 1+sum_{a inactive: a~b} 1/p_a.

Summing over V gives limit r+|inactive|, because each inactive a contributes 1/p_a along each of its p_a active edges, in addition to its own normalized moment 1. But (11) has limit r. Thus the inactive set is empty. This proves that along any fixed-r unbounded sequence all base degrees are uniformly of order s, including the missing vertices.

## 3. Limiting incidence and exact mean/moment equalities

Pass to a subsequence with d_a/s -> alpha_a>0, M/s -> beta, and n_X/k -> pi_X, where n_X counts type X on W. The fixed r and maximum degree give alpha_a<=1, beta<=1. We may also fix all occurring types. Let

    w_a=1/alpha_a, A=sum_a alpha_a, W0=sum_a w_a,
    H0=sum_{ab in E(H[V])}(w_a+w_b),
    E2=sum_{ab in E(H[V])} w_a w_b.

The incidence and Jensen relations are

    sum_X pi_X=1, alpha_a=sum_{X containing a} pi_X,
    (2+A)/(r+2)<=beta<=1.                                 (13)

All occurring types have one degree p_X by positivity and strict Green subset monotonicity. By (12), c=1+O(1/s), the missing block has diagonal of order s and bounded off-diagonal entries, and s C0_a=1+O(1/s). This gives, uniformly in each type, with w_{a,s}=s/d_a,

    s^2 z_a=w_{a,s}+O(1/s),
    p_X/M=(1/r)sum_{a in X} w_{a,s}+O(1/s).               (14)

Define u_X=(1/r)sum_{a in X} w_a. From the local reciprocal equation at j, sum_X pi_X/u_X=1. The incidence relation gives sum_X pi_X u_X=1. Equality in the arithmetic-harmonic mean inequality yields u_X=1 whenever pi_X>0. Thus the positive-mass subset support is an antichain, covers all r labels, and is balanced by w:

    sum_{a in X} w_a=r for all positive-mass X.             (15)

This also implies 1<=w_a<=r.

For an exact moment expansion, use x_a=d_a/s and beta_s=M/s in the missing block. As t=1/s tends to zero and all x_a,beta_s are bounded away from zero,

    b(q_a)=x_a/t+1+x_a/beta_s+O(t),
    B_ab=-1+O(t) on H[V] edges,
    C0_a=t+t^2[r-1-1/beta_s+1/x_a-r x_a/beta_s]+O(t^3).

These follow by expanding g,c and eta=t/beta_s, v=t/(1-r t), v-h/2=v-t^2/(beta_s+t). Solve the block equation to one more order:

    z_a=t^2/x_a
        +t^3[r-1-2/beta_s-r x_a/beta_s
              +sum_{b~a in H[V]}1/x_b]/x_a+O(t^4).

Uniform remainders follow by inverting t B[V,V], whose diagonal x_a is bounded below and whose off-diagonal entries are O(t). Multiplying by e d_a gives

    e d_a z_a=1+t[-1-2/beta_s-r x_a/beta_s
                    +sum_{b~a in H[V]}1/x_b]+O(t^2).

Sum over V and compare (11), whose coefficient of t is r(-2+1/beta_s)+O(t). Taking limits yields the first scalar equality

    beta(H0+r)=r(3+A).                                     (M)

### Exceptional counts and vanishing neutral variance

The following argument avoids the full-column-rank premise that would be needed for individual bounded degree offsets.

Let exceptional types have u_X !=1; they have pi_X=0. Set A_i=k p_i-1 and T=(k-1)M. The exact local row at j gives sum_W 1/A_i=k/T and hence

    sum_{i in W}(A_i-T)^2/A_i=kD,
    D=sum_W p_i-1-(k-1)M
     =(r+2)M-(2k+r+2+sum_{a in V}p_a).                     (16)

Since D=O(k) and each exceptional vertex contributes Theta(k^2) to this sum, all exceptional counts are bounded. Fix them at integers b_X after subsequence, and put Egap=sum_{exception X} b_X(u_X+1/u_X-2).

For near-neutral types N={X:u_X=1}, including those with zero limiting mass, define eps_X=(1/r)sum_{a in X}(w_{a,s}-w_a), tending to zero. Equation (14) gives p_X/M=1+eps_X+O(1/s). Let f_i=M/p_i-1. From the exact local reciprocal equation at any vertex v,

    sum_{i~v} [M/(p_i-1/p_v)-1]=1+1/(p_v-1).

All base degrees are of order s, so each summand differs from f_i by O(s^-2), uniformly. Therefore

    sum_{i in W} f_i=1+O(1/s),
    sum_{i in W: a in X_i} f_i+
       sum_{b~a in H[V]}(M/p_b-1)=1+O(1/s).                (17)

Each W-neighbor sum in the second equation is O(1). Subtracting bounded exceptional contributions and using f_i=-eps_X/(1+eps_X)+O(1/s) for neutral types gives, in R^r,

    sum_{X in N} n_X 1_X eps_X/(1+eps_X)=O(1),

where 1_X is the indicator vector. Dot this vector identity with w_s-w, which tends to zero. Because 1_X dot (w_s-w)=r eps_X, it follows that

    sum_{X in N} n_X eps_X^2/(1+eps_X)=o(1).

In particular the neutral-type squared gap sum tends to zero, even for rank-deficient positive incidence supports and sublinear neutral-type populations.

Divide (16) by k^2. The exceptional contribution tends to beta Egap. The neutral contribution tends to zero: uniformly for a neutral type the individual term (A_i-T)^2/(k^2 A_i) is O(eps_X^2+s^-2), by (14) and all degrees of order s. Thus the second mean relation is exact:

    beta(r+2-Egap)=2+A.                                    (G)

Now multiply the second equation of (17) by the fixed w_a and sum over a. The W part is

    r sum_{i in W} f_i
       +r sum_{exception X} b_X (u_X-1)(1/u_X-1)+o(1)
      -> r-r Egap.

The internal H[V] part tends to 2 beta E2-H0; the right side tends to W0. Consequently

    2 beta E2=H0+W0-r+r Egap.

Substituting (M) and (G) proves the second scalar equality

    2 beta E2=W0+r^2+r/beta.                               (Q)

The proof of (M),(Q) is valid for every fixed r with no equitability, rank, or neutral-population assumption. In particular any proposed positive balanced subset support (15), its limiting w in [1,r]^r, and internal H[V] mask must satisfy (13),(M),(Q).

## 4. Uniform limiting ratios and r=3,4

If every alpha_a=l/r is equal, then all positive-mass subsets have size l by (15); l is an integer 1<=l<r. W0=r^2/l, A=l, and 2E2=(r/l)H0. Substitution of (M) and (Q) gives r beta(2-beta)=l. But (13) gives beta>l/r and beta(2-beta)>=beta, impossible. This excludes every uniform limiting degree ratio pattern for any fixed r.

For r=3 the four exhaustive patterns from the preceding proof are

    (1/3,1/3,1/3), (1/3,2/3,2/3),
    (2/3,2/3,2/3), (1,1/2,1/2).

For r=4 the exhaustive alpha patterns, up to relabeling, are

    (1/4,1/4,1/4,1/4)          (1/4,1/4,1/2,1/2)
    (1/4,1/2,1/2,1/2)          (1/4,3/4,3/8,3/8)
    (1/4,3/4,3/4,3/4)          (1/2,1/2,1/2,1/2)
    (1,1/3,1/3,1/3)            (1,1,1/2,1/2)
    (1,2/3,2/3,2/3)            (3/4,3/4,3/4,3/4)
    (1/3,1,2/3,2/3)            (p,1-p/2,1-p/2,1-p)
    (3/8,3/4,3/4,3/4),         p=(7-sqrt(17))/8.

Here is a completeness proof. A positive singleton forces its alpha=1/4, and no other positive type contains that label. Condition on the remaining three labels, whose total mass is 3/4. The balanced weight equation rescales to the r=3 problem, allowing also the full triple by itself. This gives the first five patterns. With no singleton, all positive types are pairs or triples. For pairs only, the pair support graph covers all four labels and each edge has w_a+w_b=4. In a nonbipartite component all weights are two; in a bipartite component with side sizes m,n, the two weights are 4m/(m+n),4n/(m+n) because the total incidence mass on each side is equal. Thus the only nonuniform pair-only case is the star with alpha=(1,1/3,1/3,1/3). With triples only, the positive types omit distinct labels, each with equal probability by (15); if m=2,3,4 triples occur then r-m common labels have alpha=1 and the omitted labels alpha=(m-1)/m.

For mixed pairs/triples, no positive pair is contained in a positive triple. If two triples omit labels a,b, the only possible pair is ab; their balanced weights force alpha_a=alpha_b=(1+p)/2 where p is that pair's mass, and w_a+w_b=4 forces p=0, impossible. With three or more triples no pair is possible. Thus there is exactly one triple, omitting a, and m=1,2,3 positive pairs all contain a. If their total mass is p, each has mass p/m by (15), giving alpha_a=p, the m participating labels alpha=1-p+p/m, and other labels alpha=1-p. Solve 1/p+1/(1-p+p/m)=4: m=1 gives p=1/3, m=2 gives 4p^2-7p+2=0 and the stated root in (0,1), and m=3 gives p=3/8 (the other root is outside (0,1)). This exhausts the list.

For each pattern and each possible H[V] edge subset, determine beta=r(3+A)/(H0+r) from (M). Exclude beta>1, beta<(2+A)/(r+2), or 2 beta E2>W0+r^2+r/beta. These already exclude all 4*8=32 r=3 and 13*64=832 r=4 cases (even without requiring equality (Q)). The [Lean finite rational certificate](../sims/ConeFixedDefect48.lean) enumerates these cases with exact cross multiplication. For the sole irrational p, use 359/1000<p<360/1000, directly by squaring the implied bounds on sqrt(17); the other three coordinates are in [820/1000,821/1000], [820/1000,821/1000], [640/1000,641/1000]. For any interval vector [lo,hi], bound A by its coordinate sums, w by [1/hi,1/lo], H0,E2 by positive endpoint sums, beta by its monotone quotient bounds. The code checks that the lower beta exceeds 1, the upper beta is below (2+sum lo)/(r+2), or the lower 2 beta E2 exceeds the upper W0+r^2+r/beta. Thus the irrational case uses rigorous rational intervals, not a floating test.

Combining this with the minimum complement degree >=3 theorem gives the claimed absolute qualitative cutoff for minimum degree >=5.

## 5. Exact finite r=3 moment search

For 5<=k=s-4, let e=k+1, r=3, and d_a for a in V. The preceding [r=3 reduction](q1-cone-min-three-asym-agent48.md) shows that each missing vertex is active for k>=3. Let h_a be its degree inside H[V]. Necessary integer constraints:

    3<=d_a<=e, d_a>=h_a+2,
    k<=sum_a(d_a-1-h_a)<=2k,
    5M>=2k+2+sum_a d_a, M<=e,
    S=sM integer, S congruent s mod 2.

For fixed k,d tuple and H[V] mask, define

    G_a=s d_a-s-d_a,
    C_ab=d_a d_b-d_a-d_b,
    K_aa=S(s-1)/G_a+s/(d_a-2),
    K_ab=-S/C_ab on internal H edges, zero otherwise,
    b_a=s[(s-2)S(S+r)/G_a-r(S+s)],
    target=r[(s-2)(S+s)+s e].

Then the missing block equation (12), multiplied by M(M+1) and scaled by the degree diagonals, is exactly K chi=b with chi_a=s^2 e(M+1)d_a z_a. Equation (10) is exactly sum_a chi_a=target. The sign of sum chi-target is the sign of the original moment discrepancy.

There is at most one possible real M on the admissible interval. Indeed M>=4 by the Jensen bound. For these candidate tuples B[V,V] is a strictly diagonally dominant positive M-matrix for all M>0: its diagonal g(q_a)+d_a+d_a^2/[(d_a-2)M] exceeds the sum of at most h_a internal conductances. If h_a<=1 this follows from d_a>=3 and c<=3; if h_a=2, d_a>=4 and each c<=12/5, so g+d_a>5>24/5. For M>=4 the vector C0 is strictly positive as in (12). As M increases, each B diagonal decreases and each C0 coordinate strictly increases. The positive inverse and comparison of the two systems show each z_a strictly increases. The target in (10) strictly decreases. Hence the discrepancy is strictly increasing, irrespective of how a floating approximation behaves.

The [C++ exact search](../sims/cone_min_three_moment48.cpp) loops sorted d_a tuples (all eight labeled edge masks), applies the displayed necessary constraints, and binary-searches the allowed parity grid for S. Floating point only proposes adjacent grid endpoints; **every exclusion checks the exact signs** there by integer row scaling of K, the cofactor formula and positive determinant. If the proposed bracket fails, exact bisection is used. A zero is recorded as a survivor, not excluded. Multiprecision integers implement the determinants and signs. Monotonicity proves that adjacent strictly opposite exact signs exclude every grid point; at a boundary only the one finite sign is needed. There is no probabilistic or floating correctness premise.

Local g++ -std=c++17 -O3 results:

    k range     admissible cases      exact brackets    fallback    roots
    5..30            192354                192354           0          0
    31..65          3906646               3906646           0          0
    66..90         10835754              10835754           0          0
    91..105        12642068              12642068           0          0
    total          27576822              27576822           0          0

This excludes the stated finite range before solving subset degree/count equations. The previously established D<=23 rigidity theorem covers the smaller k<5 range since D<=s-3. It does not turn the qualitative cutoff from section 4 into an effective exhaustive proof for all orders.

## 6. Scope

Lean 4.36.0-rc2 checks the finite r=3,4 exclusions via positive rational cross multiplication, axiom reports only propext, no sorry or native-decide axiom. The limiting analysis, scalar moment and finite-search monotonicity are written analytic arguments. The fixed-r exact equalities (M),(Q) provide a general next route for r>=5: enumerate balanced incidence supports or exploit their affine geometry. The unrestricted irregular-cone question remains open. Independent review requested.