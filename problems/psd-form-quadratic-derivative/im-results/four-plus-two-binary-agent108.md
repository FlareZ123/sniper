# Four-plus-two binary lifts, and correlated-pair base with four biased bits

Agent 108, 2026-12-13, issue #4087. Author-level new partial theorem; independent mathematical review and external novelty assessment pending. No new original-problem count or change to the unrestricted dimension interval [6,8].

## Theorems

1. On the full six-binary grid \(l_v=x_0+\sum_{i=1}^6v_ix_i\), \(v\in\{0,1\}^6\), let \(q=\sum_vp_vl_v^4\), where the probabilities factor over the six bits. Relabel each bit so its rare/common mass ratio is \(r_i\in[0,1]\). If at least **four ratios are at least 41/50**, the other two may be arbitrary and independently chosen in [0,1]. There is a positive node-square multiplier A on the occupied span for which qA is in the full interior of the sixth-power cone on that span. In the new rectangle where both exceptional ratios are at most 103/200, the normalized reserve is at least 1/130. The remaining cases follow from A107's five-plus-one theorem.
2. Allow the first two bits to have an **arbitrary positive correlated four-label distribution**, independent of the other four binary bits. If the four independent ratios are all at least **181/200**, then the lift and full-interior conclusion still hold, with normalized reserve at least 1/200, uniformly over the arbitrary base weights. Zero base weights are allowed by restriction and closure for the nonzero positive lift, without asserting full interior on an arbitrary deficient support.

Both results imply that q(D)P cannot be negative semidefinite for a positive definite sextic P on the occupied span. They provide new uniform regions complementing [A107's five-plus-one](five-plus-one-binary-agent107.md), [all-six ratio envelope](independent-binary-envelope-agent107.md) and [grouped bias tolerance](grouped-bias-tolerance-agent107.md). The first permits two unrelated moderately skew exceptional bits, not just one or a common-bias diagonal. The second permits arbitrary correlations of the two bits, not just independent products. The unrestricted problem is still open.

## 1. Covariance-neutral collision mechanism

Here is the analytic mechanism, with the normalization stated explicitly. Write the grid as groups (binary labels, or a single four-label base), with independent probabilities across groups. Choose positive auxiliary group probabilities b_i, and write b_v as their product. Set

    L_v=(p_v/b_v)^(1/4) l_v,
    q=sum b_v L_v^4, A=sum b_v L_v^2, S6=sum b_v L_v^6.

For each group take a symmetric matrix K_i indexed by its labels, with entries in [-s_i,1], which kills c_i=(sqrt(p_i(e)b_i(e)))_e. Consider any probability law on vertices of the unequal box product([-s_i,1]) whose plus indicators have marginals theta_i=s_i/(1+s_i) and are pairwise independent. R denotes the separately affine interpolation of the density of this law relative to the product Bernoulli law of those marginals. Thus R is nonnegative on the box. In the centered box coordinates its constant term is 1 and the coefficients of degree one and two vanish, by orthogonality under the product law.

Define the symmetric nonnegative matrix

    G_vw = b_v b_w R(K_i(v_i,w_i):i),    g_v=sum_w G_vw.

Then sum_vw G_vw L_v^4 L_w^2=qA. Indeed, expand l_w^2 as a sum of products of functions involving at most two groups; every nonconstant monomial in R has at least three groups, so one unused group is annihilated by K_i c_i=0. Here b_w L_w^2=sqrt(p_w b_w)l_w^2. The argument applies even to the four-label base with two correlated bits, since a quadratic in the grid coordinates involves at most two groups. If at most two groups have K_i b_i nonzero, the same cancellation in the row sums (now simply with b_w) gives g_v=b_v exactly.

Writing H6(X,Y)=((X+Y)^6+(X-Y)^6)/2, the binomial identity is

    15 qA = sum_{v<w} G_vw H6(L_v,L_w)
              + sum_v (16G_vv-g_v)L_v^6.                 (1)

Consequently a uniform bound G_vv/b_v >= d with exact row sums yields reserve rho=16d-1: 15qA-rho S6 is in C6. The normalized multiplier has coefficients sqrt(p_v b_v) in the original node forms, and the weighted reserve convention has sum a_v^2/p_v=1. This is the collision method of A107; the new content is the choice of laws below, using exact row neutrality instead of a marginal-error bound.

For an ordinary binary bit with rare/common ratio r>=s, use b_i=p_i and

    K=(s/r) [[r^2,-r],[-r,1]].

The entries lie in [-s,1] and both K_i c_i and K_i b_i vanish. For a diagonal entry K_ee, its interpolation likelihood relative to the centered Bernoulli law at the plus vertex, multiplied by b_i(e), is exactly 1: the dominant label gives b_0(1+r)=1 and the rare label b_1(1+1/r)=1. Its minus likelihood is nonnegative. Thus we can **discard all states in which an ordinary coordinate is minus** for a lower bound on G_vv/b_v. This is why a short continuum certificate suffices.

## 2. Two exceptional bits

For the four ordinary bits choose s=41/50 and theta=p=s/(1+s). Denote the two exceptional ratios r,r', and first suppose 0<r,r'<=103/200. Choose k=21/50, t=sqrt(k r), u=sqrt(k r'), and T=233/500. The exact inequality k*(103/200)<T^2 ensures t,u in (0,T]. Use exceptional auxiliary probabilities (1,k)/(1+k), exceptional matrices [[t^2,-t],[-t,1]] and [[u^2,-u],[-u,1]], and exceptional boxes [-t,1],[-u,1]. They kill their c vectors since the ratio of the two entries of c is t or u. There are exactly two possibly nonneutral groups, so g=b.

Construct the pairwise-independent vertex law as follows. Given J=j ordinary plus bits, choose their positions uniformly. Let (a,b) in {0,1}^2 be the plus indicators of the two exceptional vertices. The masses m_{j,ab}, multiplied by (1+t)(1+u), are

    M_{j,00} = A_j+(t+u)B_j+t*u*C_j,
    M_{j,10} = t*(D_j+u*E_j),
    M_{j,01} = u*(D_j+t*E_j),
    M_{j,11} = t*u*F_j.

For clarity the six rational vectors (indexed j=0,...,4) are specified exactly by

    A4=(12*p^2-8*p+2)/6, A2=4*p-1-3*A4, A1=1-A2-A4,
    A=(0,A1,A2,0,A4).
    D4=77/250, D1=4*p-4*D4, D0=1-D1-D4,
    D=(D0,D1,0,0,D4).
    B4=2*(p^2-D4), B=(0,2*B4,-3*B4,0,B4).
    F4=18/25, F=(1-F4,0,0,0,F4).
    E4=-87/200, E1=4*p-4*F4-4*E4, E0=-E1-E4,
    E=(E0,E1,0,0,E4).
    C4=(12*p^2+8*p-20*F4-24*E4)/6,
    C2=4*(F4-p)-3*C4, C1=-C2-C4,
    C=(0,C1,C2,0,C4).

Write S_k(V)=sum_j (j)_k V_j for k=0,1,2. By these formulas,

    S0(A,B,C,D,E,F)=(1,0,0,1,0,1),
    S1(A)=S1(D)=4p, S1(B)=0,
    S1(E+F)=4p, S1(C+E)=0,
    S2(A)=S2(B+D)=S2(C+2E+F)=12p^2.

These are precisely the normalization and pairwise moment conditions after division by (1+t)(1+u): E J=4p, E J(J-1)=12p^2, exceptional means t/(1+t),u/(1+u), joint plus probability their product, and mixed E[J a]=4p*t/(1+t), E[J b]=4p*u/(1+u). Nonnegativity of each M00 over the rectangle follows from its four corner values (bilinear), that of D+uE from its two endpoint values, and F>=0. All 35 controls are nonnegative in the attached ordinary-kernel check.

For an exceptional bit with parameter t, the diagonal weighted plus likelihood is k(1+t)/((1+k)t) at a rare label and (1+t)/(1+k) at a dominant label. The weighted minus likelihood is zero at a rare label and (1+t)(1-t)/(1+k) at a dominant label. For the other bit replace t with u. Retaining only all-four-ordinary-plus states (their weighted likelihoods are 1) therefore gives the following lower bounds on d_v=G_vv/b_v, after multiplying by (1+k)^2:

    both rare:     k^2 F4;
    rare/dominant: k*((D4+u E4)*(1-u)+u F4);
    both dominant: (A4+(t+u)B4+t*u*C4)*(1-t)*(1-u)
                   + t*(D4+u E4)*(1-u)
                   + u*(D4+t E4)*(1-t)+t*u F4.

The last expression has bidegree at most (2,2). For each displayed polynomial f, consider 16 f-(1+k)^2. Its minimum over the rectangle is bounded below by the least tensor-product quadratic Bernstein coefficient (constant for rare/rare, univariate for rare/dominant). For a quadratic on [0,T], the three coefficients are f(0), 2f(T/2)-(f(0)+f(T))/2, f(T); iterate this transformation for the two variables. All 13 coefficients are >=983/62500, exactly verified by the Lean file. Hence 16 d_v-1 >=983/126025 >1/130 uniformly, not merely at rational parameters. Equation (1) gives the reserve.

If one exceptional ratio is >=103/200, at least five ratios satisfy the hypothesis of A107's existing five-plus-one theorem, so no additional restriction on the other ratio is needed. A zero exceptional ratio in the new rectangle follows by taking a limit: the coefficients of A and S6 in the original node forms are sqrt(p_v b_v) and p_v^(3/2)/sqrt(b_v); b_v stays bounded away from zero as t or u tends to zero, so these converge to positive coefficients on the occupied smaller binary grid and zero outside it. The cone is closed by normalization against a positive spherical norm power. The same reserve lower bound persists. This proves the claimed lift including zero ratios.

## 3. Arbitrarily correlated two-bit base

Now let a run over the four base labels with arbitrary positive base probabilities w_a. Put s=181/200 and p=s/(1+s); four ordinary bits are treated exactly as in Section 1. On the base choose positive auxiliary b_a, and write z_a=sqrt(w_a b_a)/sqrt(sum_b w_b b_b). Set K_base=I-zz^T. Its entries lie in [-1/2,1] (2|z_a z_b|<=z_a^2+z_b^2<=1), and it kills the base c vector. The exceptional box is [-1/2,1] with centered plus probability 1/3.

The five-group vertex law has masses indexed by (J,k), J the count of ordinary plus bits and k the base plus indicator. All masses not listed are zero:

    alpha = p^2-4*p/9+1/9,
    m_{2,0}=8*p/3-2/3, m_{1,0}=4/3-8*p/3,
    m_{4,1}=alpha, m_{1,1}=4*p/3-4*alpha,
    m_{0,1}=1/3-m_{1,1}-alpha.

Choose the ordinary plus positions uniformly given J. Exact arithmetic verifies nonnegative masses, total 1, EJ=4p, EJ(J-1)=12p^2, E k=1/3, E Jk=4p/3. Thus the law has the required pairwise independence. Because four ordinary groups are neutral, g=b exactly.

Keep only J=4,k=1. The ordinary weighted likelihoods equal 1 and the base weighted likelihood is b_a(1+2 K_aa)=b_a(3-2 z_a^2). Hence

    G_vv/b_v >= alpha*b_a*(3-2 z_a^2).

Choose b at the Brouwer fixed point of the map on the base simplex

    b_a -> [1/(3-2 z_a^2)] / H,    H=sum_a 1/(3-2 z_a^2).

The map is continuous even at the boundary since all w_a>0; it maps into the positive simplex. At the fixed point b_a(3-2 z_a^2)=1/H. The chord inequality 1/(3-2x)<=(1+2x)/3 for 0<=x<=1 follows from (3-2x)(1+2x)-3=4x(1-x)>=0. As sum z_a^2=1, H<=2, so the rate is >=alpha/2 and the reserve is >=8 alpha-1=2293/435483>1/200. This is uniform in the arbitrary base weights. The exact budget and pairwise moments are kernel checked. For zero base weights restrict to the remaining labels (at most four); the same map and H bound apply, or use compactness. This proves the positive lift.

## 4. Full interior on the full occupied binary grid

We include the standard argument to clarify why strict node reserves are sufficient for full sixth-moment interior, not just nonzero lifts. Suppose a PSD sextic P pairs to zero with qA for positive node probabilities on a complete binary grid. By (1) and strict reserve it vanishes at all nodes. The pairing with qA is a positive combination of D_w^2 P(v) over nodes v,w, up to a common positive constant. The Hessian at v is PSD (global minimum), so all these derivatives vanish. Since the nodes span, that Hessian is zero. On every projective line through two nodes, the nonnegative binary sextic has zeros of multiplicity at least four at both nodes and thus vanishes identically. After changing to sign coordinates, the nodes are (1,+/-1,...,+/-1). Average P over independent coordinate sign flips. The average is a copositive cubic in the coordinate squares and vanishes on all nonzero Boolean patterns (arising from pair sums/differences or nodes). The one-coordinate patterns kill pure cubes; on a two-coordinate face, the two remaining coefficients are nonnegative by orthant nonnegativity and the (1,1) value kills both. Three-coordinate patterns kill squarefree cubic coefficients. Thus the average is zero and P=0 by nonnegativity. This argument also applies when deterministic bits are discarded. Closed-cone duality then gives interior. Positive pairing with any PD sextic excludes an NSD q(D)P by apolar adjointness.

## Reproduction and limits

[FourPlusTwo108.lean](../sims/FourPlusTwo108.lean) checks six mass sums, five first-moment equalities, three second-moment equalities, 35 nonnegative mass controls, 13 strict reserve controls, exception radius, reserve bound, null cancellation, correlated-base probability identities/budget and chord identity. All 11 declarations PASS with ordinary kernel checking in Lean 4.36.0-rc2 (only standard axioms; no sorryAx, no native_decide). The rational table was suggested by LP search; the proof uses only the explicit rational certificate, the real interpolation/collision proof, and the cited five-plus-one result for the complementary rectangle. The real cone, fixed-point and continuity steps are written mathematical arguments, not fully Lean-formalized. Strict reserves yield local arbitrary-weight perturbation stability on the complete grid. General unequal six-ratio products outside these regions, arbitrary correlations between the groups, and the unrestricted d=6/7 threshold remain open. No priority claim beyond the cited repository work.
