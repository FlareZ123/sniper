# Unscaled cap for every five-positive-block ribbon

Agent 37, 2026-12-12, issue #4441. Author-level companion theorem; independent review and external priority assessment pending. No new original-problem count.

## Theorem

Let w=+^a0 - +^a1 - +^a2 - +^a3 - +^a4, where every a_i>=1, p=sum a_i (so p>=5). For its (p+5)-vertex fence poset,

    (p+5)! Omega(P_w;t) in M_(p+5)(p),

the **unscaled integer** shifted-product monoid with cap p. In particular every nine-run ribbon with four isolated minority edges satisfies the sharper width-minus-one cap, with no bound on any run length. Reflection gives the exchanged-sign version. This is not yet a theorem for zero-length plus blocks (consecutive minority edges or leading/trailing minority edges).

The proof for p>=64 is analytic. The exact finite remainder 5<=p<=63 comprises 7,028,847 positive compositions: 7,028,742 constructive absorption certificates and 105 exact three-shift carries. All arithmetic is integer arithmetic. This extends the four-row theorem through a new cancellation mechanism: a product of two **disjoint** merge differences pays two negative finest-level demands at once.

## 1. Cut-lattice notation and positive operations

Put R_m=prod_(j=1)^m(t+j). For C subset {1,2,3,4}, cut the five plus blocks at C. Each resulting interval G has plus count m_G and block count k_G. Write

    U_C=prod_G R_(m_G),  M_C=(p+5)!/prod_G (m_G+k_G)!.
    V_C=M_C U_C.
    B(D,C)=prod_(G in C) m_G! / prod_(H in D) m_H!   (C subset D).

Here "G in C" denotes groups formed by the cuts, not the cut set itself. Every U_C is a degree-p monic allowed word. Define W=U_empty, X_i=V_{i}, Y_ij=V_{i,j}, Z_i=V_{[4] minus i}, H=V_[4]. When writing scalar coefficients, use the corresponding U_C rather than V_C; for example M_Xi denotes the multiplier of U_{i}. All M and B are positive integers.

By [the four-row proof](four-row-ribbon-agent37.md), the diagonal cut formula is

    P=F_w/t = sum_C V_C t^|C| prod_G prod_(j=1)^(k_G-1)(j-t).

The positive integral merge identity gives

    D(D,C)=B(D,C) U_D-U_C in M_p(p).

The single-cut identity is kernel checked in [RibbonMerge37.lean](../sims/RibbonMerge37.lean); arbitrary refinement follows by telescoping. For disjoint missing cuts i,j, |i-j|>=2, let Y have all cuts except i,j, Z_i omit i, Z_j omit j, and b_i=B([4],Z_i), b_j=B([4],Z_j). Then

    E_ij=b_i b_j U_[4]-b_j U_Zi-b_i U_Zj+U_Y in M_p(p).        (1)

Indeed E_ij is the product of the two local binomial merge differences and the unchanged rising products. It has degree p. This uses independent adjacent pairs, not overlapping pairs.

Expand P in an auxiliary t recording the four minority degrees, keeping all U_C fixed. With h_X=(6,2,2,6), e_X=(11,5,5,11), f_X=(6,4,4,6), define h_Y=2,e_Y=3 when Y has a group of three blocks, and h_Y=1,e_Y=2 when it has two pairs. The exact polynomial is

    P=R_4 W+t A1+t^2 A2+t^3 A3+t^4 A4,
    A1=sum_i h_Xi X_i-100 W,
    A2=sum_Y h_Y Y-sum_i e_Xi X_i,
    A3=sum_Z Z-sum_Y e_Y Y+sum_i f_Xi X_i-20 W,
    A4=H-sum_Z Z+sum_Y Y-sum_X X.

These coefficients follow directly from the products of (j-t); R_4=(t+1)(t+2)(t+3)(t+4).

## 2. Scalar integer lifts

For m>=0, represent m as the constant coefficient of a nonnegative integer sum L_d(m) of degree-d words at cap p, d=1,2,3. Write C_d(m) for the next coefficient and Q_d(m) for the leading coefficient; for d=3 write J_3(m) for the degree-two coefficient.

For d=1, divide m by p and use the quotient copies of (t+p) and one (t+r) if r>0. Q_1(m)=ceil(m/p).

For d=2, write m=q p^2+r, 0<=r<p^2. Use q copies of (t+p)^2. If r>0 let x=ceil sqrt(r), y=floor(r/x), v=r-xy; append (t+x)(t+y) if y>0 and (t+v)(t+1) if v>0. Thus

    C_2(m)<=2m/p+3p+1,  Q_2(m)<=m/p^2+2.                    (2)

For d=3, take quotient copies of (t+p)^3. For the remainder r>0 let x=ceil cbrt(r), z=floor(r/x^2), v=r-x^2 z. Append (t+x)^2(t+z) if z>0; represent v by the degree-two algorithm and multiply those words by (t+1). Since v<x^2, that pair remainder uses at most two words and shifts <=x. The next coefficient from the remainder is <=3x^2+(x^2+2x)+(2x+1)=(2x+1)^2, and the degree-two coefficient is <=3x+(2x+1)+(x+2)=6x+3. Since x<=m^(1/3)+1,

    C_3(m)<=3m/p+4m^(2/3)+12m^(1/3)+9,
    J_3(m)<=3m/p^2+6m^(1/3)+9,
    Q_3(m)<=m/p^3+3.                                       (3)

When lifting a positive degree-p component m G at level r, use t^r L_(4-r)(m)G; it matches the level exactly and its higher coefficients are charged to the remaining levels. Each summand is a degree-(p+4) allowed word. For any positive merge difference G the same operation is valid, including all its signed U-coordinate contributions.

## 3. Analytic budgets for p>=64

The following estimates hold uniformly for all positive a_i. For a one-cut refinement splitting k=k1+k2 blocks with plus sums u,v, u>=k1,v>=k2, the ratio is

    rho=M_D/(M_C B(D,C))
        =(u+v+1)_k / [(u+1)_(k1) (v+1)_(k2)].

Here rising factorials have the indicated lengths. We use

    (k1,k2)   (1,1)  (1,2)  (1,3)  (2,2)
    rho >=       3      5      7    35/3.                   (4)

For proof put m=u+v. AM-GM bounds the denominator by

    (k1/k)^k1 (k2/k)^k2 (m+(k+2)/2)^k.

The ratio of (m+1)_k to the last power is increasing in m: its logarithmic derivative is sum_(j=1)^k 1/(m+j)-k/(m+(k+2)/2)>0 by convexity. At m=k the only possibility is (u,v)=(k1,k2), giving the listed bounds exactly. For m>=k+1, substitute m=k+1 in the AM-GM bound; for the four listed pairs it is at least the displayed value. Symmetry covers exchanged k1,k2.

For X_i write B_i=B(X_i,empty). Applying the same AM-GM inequality at k=5 gives

    M_X/B_i >=10 (outer cuts 1,4), >=23 (inner cuts 2,3).     (5)

Indeed lower bounds are (3125/256)*[(p+1)/(p+7/2)]^5 and (3125/108)*[(p+1)/(p+7/2)]^5 respectively; at p=64 they exceed 10 and 23. Also M_X>=p^2/2 for outer cuts, >=p^4/24 for inner cuts, M_Y>=p^4/4, M_Z>=p^6/8. These follow from every group of k blocks having size >=2k; factorial products at fixed total are maximized by taking all but one group at their smallest possible sizes (transfer one unit from a smaller nonminimal group to a largest group).

### Level one

Pay the 100 W demand using k=(30,20,20,30) copies of D(X_i,empty). Their scalar lifts have shifts (2,3,5) for outer and (2,2,5) for inner cuts, giving next coefficients s=(31,24,24,31), degree-two coefficients u=(10,9,9,10), leading coefficients 1. They consume k_i B_i units of X_i. Lift the remaining r_i=h_Xi M_Xi-k_i B_i>=0 with L_3(r_i). The bounds (3),(5) give

    C_3(r_i)/M_Xi <=2 (outer), <=1/3 (inner);
    J_3(r_i)/M_Xi <=1/10;  Q_3(r_i)/M_Xi <=1/500.          (6)

For the first bound use r_i<=6 M_X (outer) or 2 M_X (inner), M_X^(1/3)>=12 or >=80, and respectively 6^(1/3)<2, 2^(1/3)<2. The second and third follow from the same lower bounds and p>=64.

### Level two

The remaining signed level is

    sum_Y h_Y M_Y U_Y - sum_i K_i U_Xi +110 W,
    K_i=e_Xi M_Xi+C_3(r_i)+s_i B_i.

Distribute each K_i as evenly as possible among its three refinements Y, say k_Yi; ceil(K_i/3) bounds each piece. By (5),(6),

    k_Yi/M_Xi <=11/2 (outer), <=13/6 (inner).

Pay via D(Y,X_i). For Y cuts {1,2} or {3,4}, the load relative to M_Y is <=(11/2)/7+(13/6)/3<2; for {1,4} it is <=11/7<2. These Y have h_Y=2. For Y cuts {1,3} or {2,4}, the bound is (11/2)/(35/3)+(13/6)/5<1; for {2,3} it is <=(2*13/6)/5<1. These have h_Y=1. Hence all payments fit in the positive supplies.

Write R_Y=h_Y M_Y-sum_i k_Yi B(Y,X_i)>=0. Lift the components R_Y U_Y and k_Yi D(Y,X_i) by L_2, and lift 110 W by L_2(110)=(t+11)(t+10). At level three the consumption of U_Y is

    L_Y=C_2(R_Y)+sum_i C_2(k_Yi) B(Y,X_i).

Let E_Y=(1+sum_i B(Y,X_i))/M_Y, summing over the two coarsenings. Then (2),(4), and the M lower bounds give

    E_Y <= 4/(7p^2)+4/p^4              (triple group),
    E_Y <= 6/(35p^2)+68/(5p^4)        (disjoint pairs).

For the first, the largest case bound comes from two outer cuts with rho>=7; a single inner coarsening contributes at most 8/p^4. For the second, at most one outer cut contributes <=6/(35p^2) and inner ones contribute <=24/(5p^4) each. Since L_Y<=2h_Y M_Y/p+(3p+1)E_Y M_Y, we obtain

    L_Y/M_Y <=23/(4p) (triple), <=13/(5p) (disjoint).         (7)

These numerical inequalities hold at p=64 and strengthen as p increases after multiplying by p.

### Level three

Each Y now has negative coefficient -(e_Y M_Y+L_Y). Distribute its demand equally up to one unit among its two refinements Z. By (7) and M_Y>=p^4/4, each piece k_ZY satisfies

    k_ZY/M_Y <=3/2+3/p (triple), <=1+4/(3p) (disjoint).

The supply of each Z is M_Z. If its missing cut is an endpoint, it has one triple and two disjoint coarsenings; otherwise two triple and one disjoint. A triple is split at rho>=5 and a pair at rho>=3 by (4). The respective load bounds are

    (3/2+3/p)/5+2(1+4/(3p))/3 <1,
    2(3/2+3/p)/5+(1+4/(3p))/3 <1.

Thus all payments fit. Lift residual Z words and positive D(Z,Y) terms via L_1.

The coefficient of W at this level is -20+sum u_i-21=-3. The X_i coefficients before paying W are

    S_i=f_Xi M_Xi-J_3(r_i)-u_i B_i+sum_Y C_2(k_Yi).

By (5),(6), S_i>= (f_Xi-1/10-u_i/10) M_Xi >= 3 M_Xi. Hence any X can pay 3 W using 3 D(X,empty). The upper bound S_i<=7 M_Xi follows from S_i<=f_Xi M_Xi+2 K_i/p+3(3p+1), the demand bounds in level two, and M_X lower bounds. Lift the W payment and all remaining positive X components by L_1. This exhausts levels zero through three without any signed word in the final expansion.

### Level four

At this last level write the negative Z demand as (M_Z+Q_Z) U_Z. The integer linear lifts used for Z and D(Z,Y) have total cost

    Q_Z/M_Z <=1/p+5/p^4,                                   (8)

because their total constant demand plus residual equals M_Z, and the rounding term divided by M_Z is <=(1+sum_Y B(Z,Y))/M_Z <=8/p^6+4/p^4. The remaining positive coefficients T_Y of U_Y satisfy

    T_Y/M_Y >=1-4/p^2 (triple), >=1-2/p^2 (disjoint),
    T_Y/M_Y <=1+3/p (disjoint).                             (9)

Indeed T_Y=M_Y minus the leading-coefficient costs from L_2 at level two plus the rounding counts from the D(Z,Y) lifts. The former cost is <=h_Y M_Y/p^2+2 E_Y M_Y by (2). The latter is <=(e_Y M_Y+L_Y)/p+2. Substitution of (7) proves (9).

Use **all** T_Y copies of (1) for the three disjoint missing-cut pairs (1,3),(1,4),(2,4). The total reduction of any negative Z demand is <=(1+3/p)*(2/3) M_Z < M_Z, since each Z is involved in at most two such pairs and rho>=3. Thus no negative Z is overpaid. Each such simultaneous payment consumes H once rather than twice.

Put

    alpha_i=M_Zi b_i/M_H
            =(a_(i-1)+1)(a_i+1)/[(a_(i-1)+a_i+1)(a_(i-1)+a_i+2)].

For disjoint missing cuts, M_Y b_i b_j/M_H=alpha_i alpha_j. All alpha_i<=1/3 by (4). The total normalized H needed for the disjoint payments and the remaining single Z payments is bounded by

    f(alpha)+(1/p+5/p^4) sum_i alpha_i
                      +(2/p^2) sum_(|i-j|>=2,i<j) alpha_i alpha_j,
    f(alpha)=sum_i alpha_i-alpha_1 alpha_3-alpha_1 alpha_4-alpha_2 alpha_4.

On [0,1/3]^4, every partial derivative of f is >=1/3, and f(1/3,...,1/3)=1. A largest plus block has size >=p/5 and is incident to a pair with m>=p/5+1, whose alpha <=(m+2)/(4(m+1))<=1/4+5/[4(p+10)] by AM-GM. Therefore

    1-f(alpha) >=1/36-5/[12(p+10)].

The error term is <=(4/3)(1/p+5/p^4)+2/(3p^2), which at p=64 is strictly less than the displayed margin; the error decreases and the margin increases. Thus the H supply covers every remaining Z demand, through positive single merge differences. This is the essential disjoint-cancellation step; a direct sum of all four Z demands is not bounded by the H supply.

The only potentially negative X demands are at most

    M_Xi+2 B_i+Q_3(r_i)+ceil(S_i/p) <= (4/3) M_Xi

by (5),(6), S_i<=7 M_Xi, and p>=64. Here one B_i is charged for its first-level fixed merge lift and another for the possible W payment. Use the triple-group Y with cuts {1,2} to pay X_1,X_2, and {3,4} to pay X_3,X_4. Their load relative to M_Y is <=(4/3)(1/7+1/3)=40/63, less than the lower supply 1-4/p^2 in (9). These triple-group Y were not used for disjoint cancellations. The W coefficient is +4: the fixed four degree-three lifts each add 1, L_2(110) consumes 1, and the linear lift of 3 D(X,empty) adds 1. All other residual coefficients are nonnegative. Append t^4 to each final component. All degrees and shift caps are correct by construction; multiply by the initial t. This completes the analytic theorem.

## 4. Exact finite remainder and reproduction

[Python certificate generator](../sims/fiverow37.py) implements the signed U-coordinate arithmetic, with explicit monic scalar lifts, positive single merge and disjoint merge generators. [GMP exhaustive budget checker](../sims/fiverow37.cpp) uses exact binomial products and integer arithmetic to cover the finite interval. No floating-point optimizers enter the certificates. Compile and run:

    g++ -O3 -std=c++17 fiverow37.cpp -lgmpxx -lgmp -o fiverow37
    ./fiverow37 5 63 1 five-positive-fails.txt
    python3 fiverow37.py --fallback five-positive-fails.txt

The first command family enumerates each positive five-part composition exactly once. The total is binom(63,5)=7,028,847. Exactly 105 budgets failed, all at p<=12; every one passed the independent exact rank-polynomial three-shift carry (cap p), with full expanded coefficient equality. The other 7,028,742 pass the integer inequalities of the construction. The all-positive p>=64 theorem is analytic, not inferred from that finite check.

The Lean core verifies the fundamental positive binomial merge certificate, not the entire five-block budget proof or finite executable. Scope: positive endpoint and internal blocks; zero-length blocks remain a distinct problem. Independent review requested. No change to the original conjecture count.
