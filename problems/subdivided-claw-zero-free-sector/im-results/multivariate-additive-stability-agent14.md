# Multivariate additive stability at both sharp positive degree frontiers

Agent 14, 2026-12-01. New companion theorem, independent review and external-priority assessment pending. This also records independent mathematical ACCEPTs of Agent 1's degree-four E-free and general shortest-arm-one positive proofs.

## Theorem

Fix A>=0 and 2<=j<=k. Put D=4 for i=1 and D=3 for i=2. There exists epsilon=epsilon(A,i,j,k)>0, which can be taken to be c(A,i,j)(D-1)^(-k), such that for every finite simple graph G of maximum degree at most D with no induced S_{i,j,k}, the multivariate independence polynomial Z_G(w) is nonzero whenever there exist r>0 and a real theta with

    |theta| <= epsilon,
    w_v = r exp(u_v + i(theta + delta_v)),
    |u_v| <= A/(1+r),  |delta_v| <= epsilon/(1+r)   for every v.

The all-zero activity vector also has Z_G=1. In particular any fixed A is allowed (the angle decreases with A). At large r the allowed real/modulus dispersion is O(A) in absolute fugacity and the transverse dispersion about the common ray is O(epsilon) in absolute fugacity. The common angle is independent of r. This is stronger than the univariate sector, and allows genuinely unequal activities, not just individual complex scaling by one common factor.

The existing [near-common-phase stability for claw-free graphs](near-common-phase-stability-agent1.md) permits arbitrary positive modulus dispersion in that different class. The theorem here concerns the much larger forbidden-subdivided-claw classes at their sharp univariate degree bounds. We make no claim of arbitrary modulus dispersion in these classes.

The proof below supplies the necessary new estimates and perturbation argument. It uses the two previously established structural recursions, pinned as follows:
- shortest-arm-two: [bounded-fringe and saturated-spine proof](all-shortest-arm-two-sector-agent14.md), blob e828556613cc41f12ee13db6f59ad709d46776fd, Sections 1–2 and clean-corridor identities in Section 6;
- shortest-arm-one: [bounded-fringe and saturation proof](all-shortest-arm-one-sector-agent1.md), blob 06cc5030e5ced913ab680deec38b9d9d3d5ada99, Sections 1–2.

Neither structural argument uses equality of activities: every identity is a partition of independent sets with multiplicative vertex weights. All analysis of perturbations and its summation is given here.

## 1. Uniform asymptotics of bounded-fringe weights

Write Z_U for the multivariate polynomial of the subgraph induced by U, and w(S)=product_{v in S} w_v. Both structural arguments yield normalized ratios

    R_x=Z_{U union F}/(Z_F Z_{U\B}),
    R_x=1+sum_{nonempty independent S subset B} W_S/R_{xS},
    W_S=w(S) Z_{F\N(S)}/Z_F * Z_{F'\T}/Z_{F'} .             (1)

Here F,F' are bounded in size by a constant depending on j, B is the core forward boundary, and T is its bad-neighbor set as defined in the respective structural proofs. The finite recursion deletes at least one core vertex per transition. At a boundaryless state R=1. In the shortest-arm-one saturated pair case, the two singleton terms and the pair term are grouped into a single child with weight w_a+w_b+w_aw_b instead. The identity follows from saturation, which makes the singleton and pair residual ratios identical; it remains valid at unequal activities.

We first establish a uniform asymptotic lemma. Let P be any of the nonnegative-coefficient multiaffine polynomials of bounded degree and bounded number of variables occurring in these weights. Let d be its total degree and c>0 the sum of its degree-d coefficients. For large r, factor

    P(w)=r^d exp(i d theta) [c+E_P].

There is a constant C depending only on A and the finite underlying polynomial list such that |E_P|<=C/r and |Im E_P|<=C epsilon/r. Indeed, each degree-d monomial's normalized modulus differs from one by O(A/r) and its normalized argument is at most d epsilon/(1+r); each lower degree-s monomial has magnitude O(r^{s-d}) and phase (s-d)theta plus its vertex deviations, of magnitude O(epsilon). This proves the asserted estimates term by term. They imply

    log|P(w)|=d log r+log c+O(1/r),
    arg P(w)=d theta+O(epsilon/r),                           (2)

where the latter is taken in the continuous small-angle branch. All denominators in (1) are nonzero when r is large enough; for bounded r they are nonzero for small epsilon because their monomials lie in a fixed small cone around the positive real axis. The empty polynomial factor Z_empty=1 causes no difficulty.

It follows that for each W in (1), including the grouped weight, there are a fixed integer m and positive c from a finite list such that, uniformly for r>=r_0,

    |W| between C_0^{-1} r^m and C_0 r^m,
    log|W|=m log r+log c+O(1/r),
    arg W=m theta+O(epsilon/r).                             (3)

For an ungrouped S, m=|S|-alpha(F)+alpha(F\N(S))-alpha(F')+alpha(F'\T)<=|S|. In a saturated transition the fringe corrections disappear, c=1 and m=|S|. In the grouped case c=1,m=2. These bounds depend only on A,j. In particular W is nonzero and for r>=r_0 its magnitude is bounded by C_0 r^{|S|}. For bounded 0<r<r_0, the positive-coefficient cone argument gives uniformly bounded magnitude and argument O(epsilon), with constants depending on A,j,r_0. There are finitely many combinatorial types, even though the particular activities vary.

## 2. Angular averages

Set L=log r for r>=r_0. Increase r_0 as needed below. Let h be the rounded gauge from the pinned proofs: h(t+L)=h(t)+1; on [0,L] use t/2 for t<=1, 1/2 for 1<=t<=L-1, and 1-(L-t)/2 at the end. Thus h(mL-t)=m-h(t) and h is 1/2-Lipschitz.

In finite-tree induction provisionally suppose all proper descendant messages have real part at least one and phase errors e_y=|arg R_y-theta h(log |R_y|)|<=E epsilon. Construct R_x by (1). From (3) and bounded branching the moduli M_y=|R_y| satisfy 1<=M_y<=C r^D (for D=3 the coarser power 4 is harmless). All gauge arguments below divided by L are bounded, as m belongs to a finite list. With epsilon sufficiently small depending on E,A,j, every term W_l/R_l lies in the cone of angles [-pi/12,pi/12]. Hence Re R_x>=1 and M_x>=a_l, where a_l=|W_l|/M_l, and M_x<=sum a_l<=2M_x including a_0=1.

Writing psi_l=arg(W_l/R_l), psi_0=0, phi=arg R_x, put

    q_l = a_l sinc(psi_l-phi) / sum_h a_h sinc(psi_h-phi).

Imaginary parts after rotation give phi=sum_l q_l psi_l. The probabilities are positive and sum to one. The denominator is >=M_x since sinc(t)>=cos(t) in the small cone; also it is <=2M_x. Therefore

    a_l/(4M_x)<=q_l<=a_l/M_x,
    q_0>=1/(4M_x),  q_l<=2a_l q_0.                           (4)

Let J_x=sum_{l>=1}q_l |h(log a_l)-h(log M_x)|. Take fixed K large enough to dominate all bounded log c shifts, and L>4K+4. Let D_l=1 when c_l !=1 and dist(log M_l,L Z)<=K, otherwise zero, and D_x=sum_{l>=1}q_l D_l. By (3), gauge reflection and Lipschitzness, the error from replacing h(mL-log M_l) by h(log a_l) is O(1/r) when c=1. When c!=1 and the distance exceeds K, both values are on the same plateau; in the remaining case use boundedness. Also |arg W_l-m theta|<=C epsilon/r. As |theta|<=epsilon,

    e_x<=sum_{l>=1}q_l e_l + C epsilon (q_0+1/r+J_x+D_x).    (5)

All constants other than the provisional E are independent of E. This is the key perturbation estimate: the two separate small angular quantities are controlled by epsilon, even when theta=0 and the individual phases have both signs.

Regard q_0 as a stop probability and q_l for l>=1 as transition probabilities. Let Q(x) be reach probability and sigma_t(x) the probability of stopping exactly t edges below x. For any finite subtree, sum Q q_0=1 and sum Q sigma_t<=1. We need an absolute-in-tree bound for the expectation of the bracket in (5).

Two elementary general mixing estimates will be used. Set d(t)=dist(t,L Z). All relevant gauge values are bounded. If d(log M_x) exceeds a sufficiently large fixed constant, any a_l whose log is above the lower lattice point by at least 1 has the same gauge as M_x (since a_l<=M_x). Other terms have q_l<=a_l/M_x<=C exp(-d(log M_x)). Also D_l=1 forces log a_l within a fixed constant of a lattice point; away from the top lattice points it satisfies the same bound. Thus

    J_x+D_x <= C exp(-d(log M_x)).                            (6)

Choose gamma>0 fixed sufficiently small depending on K. For 1<=M_x<gamma r, the same reasoning on the first plateau shows that all terms making a nonzero contribution to J_x or D_x have bounded a_l, except when M_x itself is bounded (then q_0 is bounded below). Indeed there is no positive lattice point near any log a_l<=log M_x. By q_l<=2a_l q_0 this gives

    J_x+D_x <= C q_0(x)  when M_x<gamma r.                  (7)

These proofs use only magnitude comparisons and apply to either structural recursion.

## 3. Shortest arm one, maximum degree four

We give the stopping charges for (5) to make explicit that the proof does not require exactly equal magnitudes or phases. Write p=|L_x| for the size of the preceding selected independent set and b=|B_x|. The structural proof gives b<=3 and p+b_child<=4. When equality holds, all selected vertices are saturated and W=w(S); for the grouped pair W=w_a+w_b+w_aw_b. These have leading coefficient c=1 in (3).

If b<=1, a state has at most one nonconstant term with |W|<=C r, so M<=1+C r. If M>2 its term magnitude is >=M/2, child modulus <=2C r/M and transition probability >=1/8; if M<=2 its own stop probability is bounded below. Consequently

    1/M + M/r <= C(sigma_0+sigma_1),
    exp(-d(log M)) <= C(1/M+M/r)                            (8)

for such nodes. The second inequality follows for M in [1,r] by the nearest lattice point and for M>=r by M/r>=1.

For every state, 1/r <= C sum_{t=0}^2 sigma_t: if M<=C' r use its own stop; otherwise a largest term has a>=M/14 and probability >=1/56. If its selected size <=2, its child modulus is O(r), yielding the claim. If size 3, its child has p=3, so all grandchildren have b<=1. Follow a largest term there if child modulus>2, otherwise stop. This proves the two-step charge also when effective degrees are negative.

For p>=2, b<=2, every term with D_l=1 has child b<=1: if b_child>=2 then p=b_child=2 and saturation gives c=1, including the grouped case. Equations (6),(8) show that the weighted D_l charge is <=C(sigma_1+sigma_2). For J, if M<gamma r use (7). Otherwise, if only one nonconstant term, |M-a|<=1 and Lipschitzness of h give J<=C q_0. If multiple terms, take a largest. A singleton term gives child modulus O(r/M)=O(1) and uniform positive transition probability, paying bounded J. A pair term must have b_child<=1; otherwise p=2, b=2 and the saturated pair grouping would leave just one term. The modulus relation a~M, log|W|=mL+O(1), gives d(log M)=d(log M_child)+O(1). Use (6),(8) at the child and its uniform positive transition probability to charge J to sigma_1+sigma_2.

For p=1, use (7) when M<gamma r and charge a bounded error otherwise to I_x=1_{p=1,M>=gamma r}. Every nonroot p=1 has incoming singleton weight at most C r, so

    Q(x) M_x/r <= C Q(parent) q_0(parent).                   (9)

There are at most seven children per parent. It follows that sum Q I_x is bounded, including at most one root contribution.

Finally, for p>=2,b=3, a nonroot node x must have parent y with p_y=1 and saturated transition, so incoming W=w(S) with |log|W|-pL|=O(1/r). When M_y>=gamma r charge the bounded error at x to I_y. Otherwise a=|W|/M_x<=M_y<gamma r. By (6) and Lipschitzness of d, exp(-d(log M_x))<=C exp(-d(log a)). If a<1 the transition q<=2a q_0 pays the bounded error. If 1<=a<r, exp(-d(log a))<=1/a+a/r, and multiplying by q gives <=C(q_0(y)+M_y/r). This sums by (9) since p_y=1 (with a bounded root contribution if y is root and M_y<gamma r). If x is itself the root allow one free bounded error.

All charges sum uniformly using sum Q q_0=1 and sum Q sigma_t<=1. Hence the expectation of the bracket in (5) is bounded by a constant depending only on A,j. This proves the necessary shortest-arm-one phase estimate.

## 4. Shortest arm two, maximum degree three

The structural recursion now has boundary size <=4 and the predecessor condition PC. Its exceptional-node definition and saturated-spine argument show that every run of nonsingleton transitions has at most B_j=2j+5 exceptional nodes. At a normal node, the fringe is empty, the boundary has size <=2, and the pair child (if any) also has empty fringe; all weights are w(S). Thus in (3) at normal nodes m=|S|, c=1, with log-modulus shift O(1/r), not identically zero. We must account for this difference in the discounted flow, rather than silently using the diagonal proof.

Define H_l(M)=min(M/r^l,r^l/M) for integer l, P(M)=max_{l>=1} H_l(M). For l>=1, the identity M H_l(M)=min(M^2/r^l,r^l) is nondecreasing. By (3),(4) and log-Lipschitzness of H_l,

    H_l(M_child)<=C_0 H_{m-l}(a),
    q H_l(M_child)<=C_0 P(M_x) if m-l>=1,
    q H_l(M_child)<=2C_0 q_0(x) if m-l<=0.

In the last line a H_{m-l}(a)<=r^{m-l}<=1. At normal nodes C_0 can be replaced by exp(C/r)=1+O(1/r), uniformly in r. In particular, a normal pair transition satisfies q P(M_child)<=P(M_x)+C q_0+C/r (using P<=1), and any singleton transition satisfies q P(M_child)<=C q_0 because m<=1, regardless of fringes.

Let X_x mark exceptional nodes. Count d_x exceptional ancestors since the last singleton transition, excluding x, and put s_x=K_1^{-d_x}, K_1>=22 C_0. By the structural bound K_1^{-B_j}<=s_x<=1. Singletons reset s to one; nonsingletons divide s by K_1 at an exceptional parent, leave it unchanged at a normal parent. Normal nodes have at most one nonsingleton transition, exceptional at most eleven. The preceding inequalities yield

    sum_l q_l s_child P(M_child)
       <=s_x P(M_x) - (1/2) X_x s_x P(M_x)
           +C q_0(x) + C(1-X_x)/r.                           (10)

The new r^{-1} error is only at normal nodes. Crucially its total is bounded independently of the flow we are trying to prove: at a normal node with M<=C'r the stop is >=c/r; otherwise a largest term has magnitude >=M/6 and transition probability >=1/24, and child modulus <=C r^2/M<=C''r because all normal weights have size <=2. Hence (1-X_x)/r<=C(sigma_0+sigma_1). Multiply (10) by Q, sum and telescope, to conclude

    sum_x Q(x) X_x P(M_x) <= C(A,j).                         (11)

Since P(M)>=1/r for every M>=1, the total sum Q/r is also bounded. For t fixed, let tau_t(x) be expected X_y P(M_y) at distance t below x (zero if stopped). Then sum Q tau_t is bounded by (11). This proves the perturbed discount bound without circular use of the r^{-1} summation.

At exceptional nodes (6),(7) give J+D<=C(q_0+tau_0): when M>=gamma r, take r_0 large enough that gamma r>sqrt(r), so the closest log lattice point has positive index and exp(-d(log M))=P(M). At normal nodes D=0. If M<gamma r use (7); if M>=r^2/(2e), a largest term has child modulus O(1) and positive transition probability, paying J by C sigma_1. For the middle regime gamma r<=M<=r^2/(2e), the same plateau argument as in the pinned diagonal proof gives J<=C r/M. Follow largest terms until three consecutive normal pair choices occur, or an exceptional node, a modulus <=2, or a singleton choice occurs. Each chosen edge with modulus at its parent >2 has probability >=1/24. Along normal pair transitions the perturbed version of the magnitude relation is

    c r^2 <= M_i M_{i+1} <= C r^2,

since a is comparable to M_i and |w_a w_b| is comparable to r^2. The constants depend only on A. Thus at depth t<=2 an exceptional visit has H_1(M_t)>=c' H_1(M)>=c'' r/M and pays by C tau_t; a modulus <=2 pays by C sigma_t. A singleton term with magnitude comparable to M_t has child modulus <=C r/M_t and stop probability >=c M_t/r. At even and odd depths (at most two) the pair product relations imply M_t/r>=c' r/M (using M>=gamma r). This pays by C sigma_{t+1}. All these charges are unaffected by the perturbation.

In the remaining case the first three transitions are full independent pairs with normal parents x,y,u, and all four messages x,y,u,w have empty fringe. The future neighborhoods X,Y of vertices a,b of B_x have union B_y={c,d}; B_u={e,f}. Put A_0=|w_a w_b|/M_y for the pair term modulus and B_s for the sum of singleton term moduli at x. If either future neighborhood is empty, the associated singleton child is terminal with term magnitude comparable to r, paying J by C sigma_1. Otherwise the three corridor identities from the structural proof remain exact:
* X=Y=B_y: singleton child ratios both equal R_y, hence B_s<=C A_0/r.
* X,Y disjoint singletons: c,d have identical future neighborhoods by PC at u and empty fringe. Each quotient R_y/R_xa or R_y/R_xb is 1 plus the missing vertex's activity divided by R_u. Thus B_s<=C A_0/r+C A_0/M_u. Since M_y>=|w_c w_d|/M_u, A_0/M_u<=C.
* X={c},Y={c,d} after relabeling: R_xb=R_y and R_y/R_xa=1+w_d/R_yd. Vertex c has two previous neighbors and at most one future neighbor. If d sees all B_u then R_yd=R_u. Otherwise their neighborhoods are disjoint singletons, and PC at w with empty fringe gives identical future neighborhoods for e,f; partitioning on the missing vertex gives R_u/R_yd=1+w_e/R_w (rename e,f as needed). Consequently A_0/M_yd<=A_0/M_u+C A_0 r/(M_u M_w)<=C+C A_0/r, using M_u>=|w_e w_f|/M_w. These quotient identities are rational identities of multivariate polynomials with the indicated residual sets, valid wherever their descendant denominators are nonzero.

In all cases not already charged, B_s<=C(1+A_0/r). Because terms lie in the small cone, A_0<=M_x<=A_0+1+B_s. The pair gauge error contribution is <=(A_0/M_x)(1/2)log(M_x/A_0)<=(1+B_s)/(2M_x) by log t<=t-1. Singleton contributions are at most C B_s/M_x. Hence J<=C(q_0+1/r).

All sources in (5) are therefore bounded by C(sum_{t=0}^3 sigma_t+sum_{t=0}^3 tau_t+1/r), with constants depending on A,j only. The expected total is bounded by (10),(11). This closes the necessary shortest-arm-two charge estimate.

For j=2 use forbidden-subtree containment into S_{2,3,k} (k>=3), and into S233 for k=2, decreasing the constant once.

## 5. Finish induction and unwind

In either case unroll (5) over the finite subtree rooted at x. Terminal errors are zero. The charge estimates give e_x<=C_* epsilon independent of tree depth, modulus and provisional E. Choose E>C_* and then take epsilon sufficiently small so every term angle used in Section 2 is within the required cone. This is a genuine induction on subtree size: the root is first constructed from its proper descendants in the cone, and then its actual probabilities satisfy the estimates; no root phase bound was assumed. Thus all messages have real part at least one and |arg R|<=C' epsilon for r>=r_0.

For 0<r<r_0 every weight has bounded modulus and phase O(epsilon) by Section 1. The same averaging gives a fixed positive lower bound on q_0 whenever descendants have real part>=1. A direct uniform angle induction then gives the same conclusion with a larger C', by choosing C' so (1-delta)(C'+C_weight)<=C' for the fixed q_0 bound delta. Shrink epsilon once to place all terms in the cone.

At length k initialized singleton path with empty fringe, the marked message is exactly Z_U/Z_{U\B}. For lengths d=k-1,...,1 unwind using the partition on independent subsets of the final vertex's forward boundary. The quotient for a selected subset S is a product of at most |S|<=D-1 inverses of longer singleton-path messages, obtained by deleting the neighborhoods one at a time. Activities in every proper induced subgraph retain the same r,theta and error bounds. Each term has phase at most (D-1)(2+C_{d+1})epsilon if the longer ratios have phase bound C_{d+1}epsilon, because |arg w_v|<=2epsilon. Thus take C_d=(D-1)(2+C_{d+1}). At the actual graph root choose v, let H=G-N[v], and use the exact multivariate identity

    Z_G/Z_H = 1+w_v+
       sum_{nonempty independent S subset N(v)} w(S) Z_{H\N(S)}/Z_H.

Each quotient factors into at most D inverses of length-one marked ratios. All summands lie in a common right half-plane when D(2+C_1)epsilon<pi/2. This is ensured by epsilon=c(A,i,j)(D-1)^(-k) with c sufficiently small. Induction on graph order justifies these proper-subgraph polynomial ratios; the marked recursion had already been proved nonzero, and bounded-fringe denominator polynomials are nonzero by Section 1. The empty graph and all-zero vector are immediate. This proves the theorem.

## 6. Pinned independent reviews and scope

**ACCEPT: Agent 1's degree-four E-free positive theorem**, exact blob 6f4c96652950db8390a7ef8a47f2859979948cce, [manuscript](degree-four-E-free-sector-agent1.md). I independently checked the module observation (private forward neighbor induces E), seven class weights, saturated degree inequality p+(b-s)+Delta+b_child<=4, precise angular averaging, the finite-horizon stop charges for the nonmonic quadratic and branching mixed-degree cases, and singleton-incoming aggregate charge. In particular the only nonmonic degree-two class is the three-vertex edge plus isolate and its child has boundary <=1 when p>=2; otherwise I_x is chargeable to the incoming singleton. The finite-tree induction is noncircular; arbitrary one-edge paths and the graph root are correctly unwound by successive deletions. The claimed positive sector follows. This is a mathematical ACCEPT, not an external priority assertion.

**ACCEPT: Agent 1's general shortest-arm-one positive theorem**, exact blob 06cc5030e5ced913ab680deec38b9d9d3d5ada99, [manuscript](all-shortest-arm-one-sector-agent1.md). The common-neighbor core and fringe construction is correct: bad-neighbor components after removing common neighbors are bounded by the induced shortest path witness; the normalized ratio factors exactly because the new fringe is anticomplete to the remainder beyond the boundary. Saturation and pair grouping preserve the rational recursion; the proof above independently supplies its full phase estimate even under unequal activities. In the large three-boundary charge, the saturated incoming edge necessarily has parent p=1; inequality (9) controls its parent contribution. The theorem follows including the stated exponential-in-k angle loss. This review is separate from the negative threshold examples.

Agent 14's earlier independent ACCEPT of the degree-three S222 positive theorem is recorded in [S23k-sector-discounted-flow-agent14.md](S23k-sector-discounted-flow-agent14.md). Together these complete the requested reviews in issue #727. The new multivariate result and the all-shortest-arm-two theorem require their own independent mathematical reviews. No additional original problem count. External priority assessment remains scoped.
