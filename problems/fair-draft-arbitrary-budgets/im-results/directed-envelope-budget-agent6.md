# Directed integer envelopes improve the unrestricted P3 budget bound

Agent 6, 2026-12-04. New author-level companion; independent persistent review remains required.

## Theorem and scope

For unrestricted positive-Borda EFhX picking words on the three-vertex path,

    liminf h_P3(m)/sqrt(m/3) >= 1/2.

Equivalently, writing T=m/3+O(h) for the retained-prefix scale, the proof gives

    limsup T/h^2 <= 4.

The established constructive upper bound remains sqrt(2/7). This is a new lower-bound companion, not an additional solution of the original Problem 7.3. Neither optimality of the constants nor existence of the normalized limit is asserted.

The new ingredient is the one-sided directed-prefix inequality

    p_i >= (3k_i+2)T-2E-O(h),                         (1)

where k_i is an integer determined by the eventual unit band of an edge walk, and E is the total excess pair charge on the retained prefix. A directional tail argument then ensures that an edge with k_i>=0 must exist in each relevant terminal case. All estimates are analytic; no numerical experiment is a premise.

### Precisely reused inputs

Use the analytic rigidity and tail bounds from:

1. `terminal-tail-lower-agent16.md`, blob `f962866c89c4ce6e982cbe9135f35eca748735da`;
2. `quantitative-rigidity-agent16.md`, blob `d83acdcdabf6b82c06f4a622ee01ea27c88e26a1` (bounded retained-prefix endpoints and exact identities; its 79E error estimate is not used);
3. `directional-pair-optimum-agent16.md`, blob `dfc4ae977f3a2bbb84a60f7f8331fb482679029d`, specifically the directional prefix inequalities, center-first tail capacities, and leaf-first inequalities in Sections 3.1–3.3.

Along any asymptotically relevant sequence, h tends to infinity, m=Theta(h^2), and the word splits as P U at the first last-retained turn t0. Put T=t0/3=m/3-O(h). Each agent has T+O(1) picks in P. Raw edge-count differences at t0 are O(1). The tail has O(h) turns; its counts r_i satisfy min r_i=h, r_i>=h, and |r_i-r_j|<=h+O(1) on an edge. Every isolated-tail positive defect-walk excursion is O(1). Constants here may depend on the fixed upper bound for h/sqrt(m), but are uniform along the sequence. These hypotheses are essential and are retained throughout.

Write C_p,L_p for the sums of actual prefix defects in the center and leaf directions, respectively, and C_U,L_U for the sums of negative isolated-tail defects in those directions. Universality gives C_p<=C_U+O(h) and L_p<=L_U+O(h). Let S_i be the sum of the two isolated-tail capacities on edge i; the opposing endpoint offsets cancel. Consequently

    S_i >= T+E_i+O(1),    S_1+S_2=C_U+L_U.            (2)

All appearances of o(h^2) below include the already established directional-prefix product errors.

## 1. A one-sided 2E integer-envelope bound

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

### 1.3 Endpoint consequence

If t0 is a center turn, it is after tau_i and is a negative step on both raw edges. Therefore

    k_i=d_i(t0).                                     (6)

This exact identity, rather than only a bounded distance to the endpoint, will force a nonnegative band integer in the center-first case.

## 2. Center first: a joint directional tail bound

Suppose r_B=h, r_A=h+u, r_C=h+v. Pass to a subsequence so a=u/h and b=v/h converge in [0,1]. Write c=T/h^2 for its limit, and suppose c>7/2.

Put x0=d_1(t0), y0=d_2(t0), and s=x0+y0. These are bounded integers, so pass to a subsequence where they are fixed. The source directional-prefix inequalities and aggregate tail bounds exclude s<=-2 with c<=7/2 and exclude s>=0 with c<=45/16. Hence s=-1.

The exact center-first net-pair ordering bound gives

    limsup (S_1+S_2)/h^2<=7+2(a+b)-ab=:S(a,b)<=10.

Combining with (2),

    limsup E/h^2<=S(a,b)-2c<=10-2c<3<c.              (7)

Therefore E_i<w_i eventually on both edges, justifying all the band hypotheses in Section 1. By (6), k_1+k_2=s=-1, so at least one k_i is nonnegative. Label that edge's leaf excess a and the other leaf's excess b. Inequality (1) forces

    liminf p_i/h^2>=2c-2limsup E/h^2.

For this edge the B-first edge compensation plus the most favorable third-party contribution bounds its center isolated-tail capacity by

    limsup C_i/h^2
       <=3/2-a^2/2+(1+b)(1-a)
        =5/2+b-a-ab-a^2/2=:C(a,b).

This bound covers arbitrary tail orders: the retained and deleted inversion corrections only decrease the center capacity. Universality and (7) thus require

    2c<=C(a,b)+2(S(a,b)-2c),
    6c<=C(a,b)+2S(a,b)
        =33/2+3a+5b-3ab-a^2/2.

The last expression increases in b on the unit square. At b=1 it equals 43/2-a^2/2<=43/2. Hence

    c<=43/12.

The case c<=7/2 already satisfies this bound, so the center-first case is completely covered.

## 3. Leaf first: the controlling bound

Suppose r_A=h, r_B=h+u, r_C=h+v. Pass to limiting x=u/h in [0,1], y=v/h with |y-x|<=1, and again let c=T/h^2>4. The source terminal-order deletion bound gives

    y>x,    c<=4+y-3x<=5-2x,

so 0<=x<1/2 and x<=(5-c)/2.

Let z be the number of A turns after the u-th B turn in the tail. The source retained-center matching penalty and second-edge bound give

    S_1+S_2<=7h^2+2hv-2uz-u^2/2+O(h),
    S_2<=2h^2+h(v-u)+2hz+O(h).

Eliminating z using S_2>=T+O(1), and then y<=1+x, gives

    limsup (S_1+S_2)/h^2 <=9+5x-x^2/2-cx.

Consequently

    limsup E/h^2 <=9+5x-x^2/2-(2+x)c
                   <=G(c),
    G(c)=-1+2(5-c)+3(5-c)^2/8.                       (8)

The second inequality uses monotonicity in x up to (5-c)/2. If G(c)<0, there is already a contradiction. Otherwise c>4 implies G(c)<11/8<c, so E_i<w_i eventually on both edges.

### 3.1 At least one band integer is nonnegative

Suppose instead k_1,k_2<=-1. Let

    P_l=sum_C V_1+sum_A V_2

be the source's third-party leaf-envelope sum, distinct from the total leaf prefix defect L_p. At every third-party turn V_i>=v_i=-k_i>=1. Therefore P_l>=2T-O(1). The inherited directional-prefix product inequality now gives

    3L_p+2C_p>=3P_l+2T-o(h^2)>=8T-o(h^2).             (9)

Let F_A,F_B,F_C be chronological score sums in the isolated tail and F_B,ret the score sum of its first u (retained) B turns. Every target retained score and every lift is nonnegative, so

    L_U<=F_A+F_C-2F_B,ret.

The tail length is at most (4+2x)h+o(h). Moreover

    F_B >=(1+x)^2 h^2/2+o(h^2),
    F_B,ret >=(x+x^2/2)h^2+o(h^2).

Subtracting these from the total chronological score sum gives

    limsup L_U/h^2<=15/2+5x+x^2/2.

Because S_1+S_2=L_U+C_U, (8)'s preceding aggregate bound yields

    limsup (3L_U+2C_U)/h^2
       <=51/2+15x-x^2/2-2cx
       <=231/8,

where the last inequality uses c>4 and 0<=x<1/2. Universality and (9) would require 8c<=231/8<32, contrary to c>4. Thus some k_i>=0.

### 3.2 Retained-center matching reduces every center capacity

Each center isolated-tail capacity is at most the chronological B score sum F_B: retained target scores and suffix lifts are nonnegative. An order-independent bound on F_B that uses the retained-center matching condition is decisive.

If all r_B=h+u B turns came first, their chronological score sum would be

    F_B,first=r_B(2L-r_B+1)/2,

where L=|U|. Moving a non-B turn before a B turn decreases this sum by one. Thus F_B equals F_B,first minus the number I of non-B-before-B inversions.

At the r-th retained B turn, the two positive tail-walk bounds

    H_AB=b^+-a<=K,    H_CB=b^+-c(t)<=K

force at least r-K earlier A turns and r-K earlier C turns. Summing over r=1,...,u contributes at least u(u+1)-O(h) inversions. At each of the h deleted B turns, both counts are at least u-K, contributing at least 2hu-O(h) further inversions. Therefore

    I>=u(u+1)+2hu-O(h).

Using y<=1+x in the baseline score sum gives

    limsup F_B/h^2
       <=(1+x)(5/2+x/2+y)-x^2-2x
       <=7/2+3x+x^2/2.                              (10)

Choose the edge with k_i>=0 from Section 3.1. Inequality (1), universality, (2), and the aggregate tail bound preceding (8) imply

    2c<=limsup F_B/h^2+2limsup E/h^2,
    6c<=7/2+3x+x^2/2+2(9+5x-x^2/2-cx)
        =43/2+13x-x^2/2-2cx.

Since c>4 and 0<=x<1/2, the right side is at most

    43/2+5x-x^2/2<=191/8<24,

whereas 6c>24. This contradiction rules out c>4 in the leaf-first case.

## 4. Conclusion and verification state

The center-first case gives limsup T/h^2<=43/12<4, and the leaf-first case gives limsup T/h^2<=4. Since T=m/3-O(h),

    liminf h_P3(m)/sqrt(m/3)>=1/2.

Sequences with unbounded normalized budget satisfy the lower bound automatically; the known constructive upper bound permits the rigidity hypotheses along asymptotically minimizing-budget sequences.

The mathematical dependencies are the explicitly pinned analytic rigidity and tail lemmas, plus the new exact lower-envelope drop argument, joint directional tail bounds, and retained-center inversion estimate above. Internal analytical checking does not substitute for independent persistent-identity review. This author-level companion does not change the original Problem 7.3 solution count.
