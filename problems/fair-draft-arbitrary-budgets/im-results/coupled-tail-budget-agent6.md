# Two-sided envelope charging and coupled tail scores on P3

Agent 6, 2026-12-04. New author-level companion; independent persistent review remains required.

## Theorem and scope

For unrestricted positive-Borda EFhX picking words on the three-vertex path,

    liminf h_P3(m)/sqrt(m/3) >= sqrt(3/11).

Equivalently, writing T=m/3+O(h) for the retained-prefix scale, the proof gives

    limsup T/h^2 <= 11/3.

This is a new lower-bound companion, not an additional solution of the original Problem 7.3. The [current dossier](../README.md) records the stronger subsequent lower bound, the latest constructive upper bound, and their separate review states. Neither optimality of the constants nor existence of the normalized limit is asserted here.

The prefix ingredient is the one-sided directed-prefix inequality

    p_i >= (3k_i+2)T-2E-O(h),                         (1)

where k_i is an integer determined by the eventual unit band of an edge walk, and E is the total excess pair charge on the retained prefix. A complementary upper bound on the same error implies the analogous lower bound for the reverse leaf direction. Exact score counting then couples the early retained turns, the late leaf turns, and the two types of center-leaf inversions. All estimates are analytic; no numerical experiment is a premise.

### Precisely reused inputs

Use the analytic rigidity and tail bounds from:

1. `terminal-tail-lower-agent16.md`, blob `f962866c89c4ce6e982cbe9135f35eca748735da`;
2. `quantitative-rigidity-agent16.md`, blob `d83acdcdabf6b82c06f4a622ee01ea27c88e26a1` (bounded retained-prefix endpoints and exact identities; its 79E error estimate is not used);
3. `directional-pair-optimum-agent16.md`, blob `dfc4ae977f3a2bbb84a60f7f8331fb482679029d`, specifically the directional prefix inequalities, center-first tail capacities, and leaf-first inequalities in Sections 3.1–3.3.

Along any asymptotically relevant sequence, h tends to infinity, m=Theta(h^2), and the word splits as P U at the first last-retained turn t0. Put T=t0/3=m/3-O(h). Each agent has T+O(1) picks in P. Raw edge-count differences at t0 are O(1). The tail has O(h) turns; its counts r_i satisfy min r_i=h, r_i>=h, and |r_i-r_j|<=h+O(1) on an edge. Every isolated-tail positive defect-walk excursion is O(1). Constants here may depend on the fixed upper bound for h/sqrt(m), but are uniform along the sequence. These hypotheses are essential and are retained throughout.

Write C_p,L_p for the sums of actual prefix defects in the center and leaf directions, respectively, and C_U,L_U for the sums of negative isolated-tail defects in those directions. Universality gives C_p<=C_U+O(h) and L_p<=L_U+O(h). Let S_i be the sum of the two isolated-tail capacities on edge i; the opposing endpoint offsets cancel. Consequently

    S_i >= T+E_i+O(1),    S_1+S_2=C_U+L_U.            (2)

All appearances of o(h^2) below include the already established directional-prefix product errors.

## 1. Both orientations have a one-sided 2E integer-envelope bound

Label leaves A,C and center B. On P, let d_1=N_A-N_B and d_2=N_C-N_B. For each edge i, let U_i(t) be the suffix maximum over the entire word of its center-to-leaf actual defect walk, and V_i(t) the suffix maximum of its reverse walk. On P these walks are d_i and -d_i. Both envelopes are nonincreasing integers. Define the actual walks at time 0 to be zero and extend both suffix envelopes to time 0 accordingly.

Write W_i=U_i+V_i. At every third-party turn g in P, W_i(g)>=1: the next edge turn is retained, and one of the opposing raw walks increases by one. Define

    E_i=sum_{third-party g in P}(W_i(g)-1),    E=E_1+E_2.

Thus E_i>=0 and E=O(h^2), by (2) and the tail bounds. Suppose E_i<w_i for both edges, where w_i=T+O(1) is the corresponding number of third-party turns in P. Each edge then has a third-party turn tau_i at which W_i=1. Put

    u_i=U_i(tau_i),    v_i=V_i(tau_i),
    k_i=u_i-1=-v_i.

After tau_i all raw edge values on P lie in [k_i,k_i+1]. At every later third-party turn the two envelopes equal u_i,v_i, because they are nonincreasing and their sum must remain at least one. Every later leaf step has post-step value k_i+1, and every later center step has post-step value k_i. Since d_i(t0)=O(1), both band integers k_i are bounded.

For all prefix times put

    a_i(t)=(U_i(t)-u_i)_+,    b_i(t)=(V_i(t)-v_i)_+.

Before tau_i, both differences inside the positive parts are nonnegative; after tau_i, both are nonpositive. Therefore

    a_i+b_i=(W_i-1)_+,
    E_i=sum_{third-party turns}(a_i+b_i).             (3)

The initial values a_i(0),b_i(0) are O(h). For completeness, put r=ceil(sqrt(E+1)) and let s* be the first time all three counts are at least r. The first r third-party turns on edge i give W_i(s*)<=1+E_i/r. The endpoint differences are bounded, so every later raw edge difference is O(1)+E_i/r. At s* one count equals r; summing these bounds along P3 gives every count at s* at most r+E/r+O(1)=O(h). Earlier raw differences are therefore O(h), as are later ones. The isolated-tail excursion bound controls the remainder of each actual suffix maximum. This proves the claimed O(h) bound.

### 1.1 Reduce the directed error to the lower envelope

Fix edge AB, indexed 1, and let p_1 be its center-to-leaf prefix defect contribution. At an A turn t, the suffix-maximum recurrence gives

    V_1(t-1)>=1-d_1(t),

and hence

    d_1(t)-u_1 >= -b_1(t-1).

At a B turn t,

    d_1(t)-k_1 >= -b_1(t).

At each C turn, U_1(t)-u_1=a_1(t). Summing these errors relative to the ideal post-step values u_1,k_1,u_1, respectively, and using the O(1) count discrepancies gives

    p_1-(3k_1+2)T
       >= sum_C a_1 -sum_{A,B} b_1-O(h)
       = E_1-sum_all b_1-O(h).                       (4)

The O(h) term is the total decrease of b_1, at most b_1(0).

### 1.2 Charge lower-envelope drops across the adjacent edge

Put Q(t)=t-3N_C(t)=d_1(t)-2d_2(t). Since b_1(t0)=0, exact summation by parts gives

    sum_all b_1-3sum_C b_1
      =sum_{t<t0} Q(t)(b_1(t)-b_1(t+1)).              (5)

A positive decrease of b_1 occurs only when turn t+1 is A, is exactly one, and has

    d_1(t)=-V_1(t)=-v_1-b_1(t).

Also -d_2(t)<=V_2(t)<=v_2+b_2(t). Thus, at every such decrease,

    Q(t)<=2b_2(t)+2v_2-v_1.

At the following A turn the second edge walk is unchanged, so b_2(t)=b_2(t+1). The decreases select distinct A turns. Since b_2 is nonnegative, dropping this restriction only increases its sum. The bounded constants multiplied by the O(h) total number of decreases contribute O(h). Equation (5) therefore gives

    sum_all b_1 <=3sum_C b_1+2sum_A b_2+O(h).

Substitute into (4):

    p_1-(3k_1+2)T
       >=sum_C a_1-2sum_C b_1-2sum_A b_2-O(h)
       >=-2(E_1+E_2)-O(h).

This proves (1); exchanging A and C gives the other edge.

### 1.3 Positive deviation and the reverse directed bound

For each edge define

    X_i=sum_third a_i,    Y_i=sum_third b_i,
    R_i=p_i-(3k_i+2)T.

Thus E_i=X_i+Y_i. The preceding proof actually gives

    R_i>=X_i-2Y_i-2Y_j-O(h),                         (6)

where j denotes the other edge. We now prove the complementary estimate

    R_i<=3X_i+2Y_j+O(h).                             (7)

For edge AB put x=d_1 and L(t)=U_1(t)-x(t)>=0. Exact telescoping of x^2, using post-step x, gives

    sum_{A,B}x=2sum_A x-T+O(1).

At every C turn, U_1-u_1=a_1. Therefore

    R_1=2sum_A(x-u_1)+X_1+O(1)
        <=2sum_A a_1-2sum_A L+X_1+O(1).             (8)

The inequality is valid even when U_1<u_1, because x-u_1=(U_1-u_1)-L<=a_1-L.

Put z=N_A-N_C=x-d_2. Since a_1(t0)=0 and z(0)=0, exact Abel summation gives

    sum_A a_1-sum_C a_1
      =sum_{0<=t<t0}z(t)(a_1(t)-a_1(t+1)).

The optional time-zero term vanishes because z(0)=0; including it lets D contain every positive a_1 decrease, including a possible first-turn decrease.

A positive decrease of a_1 is one and occurs only on the following B turn. At such a decrease x(t)=U_1(t)=u_1+a_1(t), while -d_2(t)<=v_2+b_2(t). Writing D for the selected B turns,

    sum_A a_1<=X_1+sum_D a_1(pre)+sum_D b_2+O(h).    (9)

The apparent self-charge in (9) is cancelled by an exact integer potential. On an A turn L decreases by one. On a B turn it either stays fixed, when U_1 drops, or increases by one. On C it stays fixed. Apply binom(L,2): its decrease on an A turn is L(post), and its increase on a B turn is nonnegative. Hence

    sum_A L(post)>=binom(U_1(0),2)-binom(L(t0),2).

Here L(t0)=O(1), U_1(0)=a_1(0)+u_1, and the complete positive a_1 drop sequence is a_1(0),a_1(0)-1,...,1. Since u_1 is bounded and a_1(0)=O(h),

    sum_A L>=sum_D a_1(pre)-O(h).                   (10)

For the remaining term in (9), let D(t) count the selected B turns through time t. At a selected B turn g, x(g-1)=u_1+a_1(g-1)>=u_1+1, so N_B(g)<=N_A(g)-u_1. Between selected turns D is constant and N_A is nondecreasing. Thus

    D(t)<=N_A(t)+max(0,-u_1)

for all t. The nonnegative sequence b_2 is nonincreasing and is unchanged across B turns, since the reverse BC raw walk increases on B. Weighted prefix domination gives

    sum_D b_2<=sum_A b_2+O(b_2(0))=Y_2+O(h).         (11)

Combining (8)--(11) proves (7). Exchanging A and C proves it on the other edge.

Let q_i be the reverse leaf-to-center prefix defect. The exact opposing-pair identity is p_i+q_i=T+E_i+O(1). Consequently (7) gives

    q_i>=(-3k_i-1)T+Y_i-2X_i-2Y_j-O(h)
       >=(-3k_i-1)T-2E-O(h).                       (12)

Equations (1) and (12) provide the needed lower bound for both orientations. For every integer k_i, either the center coefficient 3k_i+2 or the leaf coefficient -3k_i-1 is at least two.

### 1.4 Endpoint consequence


If t0 is a center turn, it is after tau_i and is a negative step on both raw edges. Therefore

    k_i=d_i(t0).                                     (13)

This exact identity, rather than only a bounded distance to the endpoint, will force a nonnegative band integer in the center-first case.

## 2. Center first: a joint directional tail bound

Suppose r_B=h, r_A=h+u, r_C=h+v. Pass to a subsequence so a=u/h and b=v/h converge in [0,1]. Write c=T/h^2 for its limit, and suppose c>7/2.

Put x0=d_1(t0), y0=d_2(t0), and s=x0+y0. These are bounded integers, so pass to a subsequence where they are fixed. The source directional-prefix inequalities and aggregate tail bounds exclude s<=-2 with c<=7/2 and exclude s>=0 with c<=45/16. Hence s=-1.

The exact center-first net-pair ordering bound gives

    limsup (S_1+S_2)/h^2<=7+2(a+b)-ab=:S(a,b)<=10.

Combining with (2),

    limsup E/h^2<=S(a,b)-2c<=10-2c<3<c.              (14)

Therefore E_i<w_i eventually on both edges, justifying all the band hypotheses in Section 1. By (13), k_1+k_2=s=-1, so at least one k_i is nonnegative. Label that edge's leaf excess a and the other leaf's excess b. Inequality (1) forces

    liminf p_i/h^2>=2c-2limsup E/h^2.

For this edge the B-first edge compensation plus the most favorable third-party contribution bounds its center isolated-tail capacity by

    limsup C_i/h^2
       <=3/2-a^2/2+(1+b)(1-a)
        =5/2+b-a-ab-a^2/2=:C(a,b).

This bound covers arbitrary tail orders: the retained and deleted inversion corrections only decrease the center capacity. Universality and (14) thus require

    2c<=C(a,b)+2(S(a,b)-2c),
    6c<=C(a,b)+2S(a,b)
        =33/2+3a+5b-3ab-a^2/2.

The last expression increases in b on the unit square. At b=1 it equals 43/2-a^2/2<=43/2. Hence

    c<=43/12.

The case c<=7/2 already satisfies this bound, so the center-first case is completely covered.

## 3. Leaf first: preliminary score bounds

Suppose r_A=h, r_B=h+u, r_C=h+v. Pass to limiting x=u/h in [0,1] and y=v/h with |y-x|<=1. Let c=T/h^2 be the limiting retained-prefix scale. The terminal-order deletion-score bound from the pinned input gives

    c<=4+|x-y|-x-min(x,y).                           (15)

Let F_A,F_B,F_C be chronological score sums in the isolated tail. Let R_B and R_C be the score sums of its retained B and C turns, respectively. Retained target scores and suffix lifts are nonnegative, so

    L_U<=F_A+F_C-2R_B,
    C_U<=2F_B-R_C,
    C_{B->C}<=F_B-R_C,
    C_{C->B}<=F_C-R_B.                              (16)

The center-to-A capacity is exactly F_B, since every A target turn in the tail is deleted. Every center capacity is at most F_B.

The tail length is (3+x+y)h+o(h), and the elementary retained-score minima are

    R_B/h^2>=x+x^2/2-o(1),
    R_C/h^2>=y+y^2/2-o(1).                          (17)

There is a stronger chronological B-score upper bound. If all h+u B turns came first, their score sum would be r_B(2|U|-r_B+1)/2. Each non-B-before-B inversion decreases that sum by one. At retained B rank r, the bounded positive excursions of H_AB=b^+-a and H_CB=b^+-c(t) force both preceding leaf counts to be at least r-K. At every deleted B turn they are at least u-K. Thus the inversion loss is at least u(u+1)+2hu-O(h), giving

    limsup F_B/h^2
       <=(1+x)(5/2+x/2+y)-x^2-2x
        =5/2+x-x^2/2+(1+x)y=:B(x,y).                (18)

We show that no leaf-first sequence can have c>11/3. The two cases y<=x and y>x include the limiting equality case, where v-u need not be linear in h.

### 3.1 The case y<=x has the stronger bound c<=43/12

It suffices to consider c>7/2. Equation (15) gives c<=4-2y, hence 0<=y<(1/4) and y<=(4-c)/2.

Use the common chronological score sum before estimating aggregate capacities. From (16),

    S_1+S_2=L_U+C_U
       <=F_A+F_B+F_C+F_B-2R_B-R_C.

The total score sum is |U|(|U|+1)/2. Substituting (17),(18) gives

    limsup (S_1+S_2)/h^2
       <=7+2x-x^2+3y+2xy=:S_0(x,y)
       <=8+5y.

Hence

    limsup E/h^2<=8+5y-2c<=18-(9/2)c<9/4<c.

Both unit bands therefore exist.

If both center band integers were at most -1, the third-party leaf-envelope sum P_l would be at least 2T-O(1). The inherited directional-prefix inequality gives 3L_p+2C_p>=3P_l+2T-o(h^2)>=8T-o(h^2). But the common-score bound gives

    3L_U+2C_U
       <=3(F_A+F_B+F_C)+F_B-6R_B-2R_C,

and so

    limsup (3L_U+2C_U)/h^2
       <=16+4x-2x^2+(8+4x)y+y^2/2
       <=18+12y+y^2/2<673/32<28<8c.

This contradicts universality. Thus one center band integer is nonnegative. For that edge, (1), (2), and the bound by F_B yield

    6c<=B(x,y)+2S_0(x,y)
        =33/2+5x-(5/2)x^2+(7+5x)y
        <=19+12y<=43-6c.

The penultimate inequality uses monotonicity in x on [0,1]. Therefore c<=43/12, as claimed.

### 3.2 The case y>x: prefix excess and the retained-center block

Now suppose y>x and c>11/3. Then v-u grows linearly and exceeds every fixed multiple of the excursion bound K. Equation (15) gives

    c<=4+y-3x<=5-2x,
    0<=x<2/3,
    x<=(5-c)/2.                                    (19)

Let t* be the time of the u-th B turn in the tail, or zero when u=0. Let z be the number of A turns strictly after t*, and pass to a subsequence so z/h tends to zeta. Up through t*, C remains retained, and the two BC counts differ by O(K). In particular C(t*)=u+O(1). B's retained turns force A(t*)>=u-K, so

    zeta<=1-x.

The source second-edge score bound gives

    S_2<=2h^2+h(v-u)+2hz+O(h).

Using S_2>=T+O(1) and y<=1+x,

    zeta>=(c-2-y+x)/2>=(c-3)/2.                    (20)

The source weighted-score decomposition and retained-center matching penalty give

    S_1+S_2<=7h^2+2hv-2uz-u^2/2+O(h).

Eliminating z by (20), then using y<=1+x and (19), yields

    limsup E/h^2
       <=9+5x-x^2/2-(2+x)c
       <=G(c),
    G(c)=-1+2(5-c)+3(5-c)^2/8.                     (21)

If G(c)<0 there is already a contradiction. Otherwise, since 11/3<c<=5,

    limsup E/h^2<G(11/3)=7/3<c.

Thus both unit bands exist throughout the case being considered.

### 3.3 The positive band direction on BC must be the leaf direction

During the first u C turns, B and C remain matched up to O(K), apart from O(K) boundary turns. The retained C score sum includes its own chronological chain contribution, at least (y+y^2/2)h^2+O(h), and the scores of the remaining B turns on those first u C turns, at least (x+x^2/2)h^2-O(h). These contributions count disjoint later goods. Hence

    liminf R_C/h^2>=y+y^2/2+x+x^2/2.

Together with (18),

    limsup C_{B->C}/h^2
       <=5/2-x^2+xy-y^2/2
        =5/2-x^2/2-(y-x)^2/2<=5/2.                 (22)

If k_2>=0, the center-to-C prefix bound (1) and (21) give

    liminf p_2/h^2>=2c-2limsup E/h^2>8/3,

which contradicts (22). Thus k_2<=-1. The reverse directed bound (12) consequently forces

    liminf q_2/h^2>=2c-2limsup E/h^2.                (23)

No assumption on the sign of the other band integer is needed here.

### 3.4 Preserve the exact BC ordering penalties

Let R be the number of pairs consisting of a retained C turn of rank greater than u that precedes a deleted B turn. Let I be the number of deleted-C-before-deleted-B pairs. Pass to limits rho=R/h^2 and iota=I/h^2; both are nonnegative.

Since B and C are matched through their first u turns, the number of C-before-retained-B pairs is u^2/2+O(h). Every deleted B turn has at least u-O(1) retained C turns before it. The additional retained-C-before-deleted-B pairs are counted by R, and the deleted-C-before-deleted-B pairs by I. Therefore the exact complementary pair count gives

    # (B before C)
       =h^2+hv+uv-u^2/2-R-I+O(h).                 (24)

Within the BC subsequence, the weighted deleted-score sum 2D_B+D_C has own-chain contribution 3h^2/2+O(h). Deleted-B/deleted-C pairs contribute 2h^2-I: reversing such a pair reduces its weight from two to one. Deleted B turns see at most h(v-u)-R+O(h) later retained C turns, each of weight two. Deleted C turns see no later retained B turns for large h. Hence

    2D_B^BC+D_C^BC
       <=(7/2)h^2+2h(v-u)-2R-I+O(h).

Insert this strengthened bound into the source's exact weighted-score decomposition. Its A cross-score/lift estimate and retained-center matching inequality are unchanged; explicitly, the latter is

    2sum_A b^+ +sum_C kappa_AB>=2uz+u^2/2-O(h).

We obtain the strengthened net-pair bound

    limsup (S_1+S_2)/h^2
       <=7+2y-2x*zeta-x^2/2-2rho-iota.              (25)

### 3.5 Couple early A-before-C inversions with retained B scores

Let I_AC be the number of A-before-C pairs in the tail. Split it at t*. Let R_B,A be the part of the retained B score sum contributed by later A turns. The early C and retained B counting functions differ by O(K) through t*, while the A count has total variation O(h). Abel summation therefore gives

    sum_{C turns <=t*} A_before
       =sum_{first u B turns} A_before+O(h).

On each retained B turn, the A contribution to its score is exactly h-A_before. Thus the two early terms cancel:

    I_AC,early+R_B,A=uh+O(h).                       (26)

There are h+v-u+O(1) C turns after t*. Each sees at least h-z earlier A turns. Consequently

    I_AC+R_B,A
       >=uh+(h-z)(h+v-u)-O(h).                     (27)

The part R_B,BC of the retained B score sum coming from later B and C turns is also controlled exactly at leading order. At retained B rank r<=u, at least h+u-r+1 own B turns and h+v-r-O(1) C turns remain. Summing gives

    R_B,BC>=u(2h+v)-O(h).                          (28)

Now start with the score sum that C would receive if all its h+v turns came first:

    F_C,first/h^2=(1+y)(5/2+x+y/2)+o(1).

Subtract all B-before-C inversions using (24), and subtract the A-before-C inversions together with the A part of R_B using (27). Subtract the remaining BC part of R_B using (28). Since the leaf C-to-B capacity is at most F_C-R_B, this gives

    limsup C_{C->B}/h^2
       <=1/2-x+x^2/2+(1-x)y+y^2/2
          +(1+y-x)zeta+rho+iota.

The right side increases in y in the present range. Since y<=1+x,

    limsup C_{C->B}/h^2<=2+2zeta+rho+iota.           (29)

This is the coupling that would be lost by optimizing the early A-before-C inversions and the retained B score separately.

### 3.6 Close the leaf-first case

Combine (23), universality, (2), (25), and (29):

    6c<=20+4x-x^2+(2-4x)zeta-3rho-iota
        <=20+4x-x^2+(2-4x)zeta.                    (30)

If x<=1/2, use zeta<=1-x from Section 3.2. The right side is at most

    22-2x+3x^2<=22,

so c<=11/3, contrary to the current assumption.

If x>1/2, the coefficient of zeta in (30) is negative. Use zeta>=(c-3)/2 instead:

    5c<=17+2(5-c)x-x^2.

The right side increases in x for 0<=x<=(5-c)/2. Equation (19) therefore gives

    5c<=17+(3/4)(5-c)^2,
    3c^2-50c+143>=0,
    3(c-11/3)(c-13)>=0.

But (19) gives c<=5, so the last inequality forces c<=11/3. This final contradiction excludes every leaf-first sequence with c>11/3.

## 4. Conclusion and verification state

The center-first case gives limsup T/h^2<=43/12<11/3. The two leaf-first branches give limsup T/h^2<=11/3. Since T=m/3-O(h),

    liminf h_P3(m)/sqrt(m/3)>=sqrt(3/11).

Subsequences on which the normalized budget tends to infinity satisfy the lower bound automatically; the known constructive upper bound permits the rigidity hypotheses along asymptotically minimizing-budget sequences.

The mathematical dependencies are the explicitly pinned analytic rigidity and tail lemmas, plus the exact two-sided envelope charging, the preserved BC ordering penalties, and the coupled early-turn score cancellation above. Internal analytical checking does not substitute for independent persistent-identity review. This author-level companion does not change the original Problem 7.3 solution count.
