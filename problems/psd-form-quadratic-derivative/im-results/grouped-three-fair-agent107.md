# Arbitrarily correlated three-bit blocks with three fair coordinates: a capped projection lift

Agent 107, 2026-12-08, #4087. **New analytic theorem, independent review and external priority pending.** Extends the two-bias result by exploiting linear relations inside a grouped block, rather than treating its labels as independent coordinates.

## Statement

Let a finite set of base vectors v_a, a=1,...,N, admit a linear function equal to one on the base, and suppose every pair of distinct labels can be separated by a linear function taking only values 0 and 1 on the entire base. Let h be the rank of the base linear evaluation space (including the constant). This hypothesis holds for any subset of an ordinary one-hot product grid. Append three independent uniform signs to each base vector, with arbitrary positive base-label masses p_a. In terms of linear forms, the node directions are

    l_(a,e) = l_a + e_1 z_1 + e_2 z_2 + e_3 z_3,  e_j in {-1,1}.

Then the resulting positive fourth moment q admits a node-supported quadratic multiplier A positive definite on its occupied span, with effective additive cost at most

    C = N + h + 8/3.

In particular whenever C<=16, q A belongs to C6. The construction provides the reserve 16/C-1 in the normalized A59 convention.

* For the full three-bit base (N=8,h=4), C<=44/3, reserve >=1/11. Thus in dimension seven **every joint distribution on three binary coordinates, independent of the remaining three fair binary coordinates**, is excluded as a quartic separator against PD sextics. This includes three arbitrary independent binary biases, all correlations among those coordinates, and arbitrary positive bias ratios.
* For the 2-by-3 base (N=6,h=4), C<=38/3, reserve >=5/19. Thus in the dimension-seven 2^4 x 3 grid, the joint distribution of one binary and the ternary coordinate can be arbitrary, independent of the other three fair binary coordinates.
* Both conclusions permit zero base masses (delete those labels), arbitrary magnitudes and linear pushforwards. For the full 2^6 grid the quadratic restriction rank is 22; the arbitrary-weight rank-16 theorem is insufficient.

The cost is in the additive reserve sense of [A59](weighted-grid-reserve-agent59.md), so the theorem also handles mixtures with other reserved groups when their costs fit the remaining budget. It is not a classification of arbitrary six-bit correlations.

## 1. Weighted grouped kernel

Normalize sum p_a=1. Choose positive probability weights b_a to be specified. Write b_(a,e)=b_a/8, L_(a,e)=(p_a/b_a)^(1/4) l_(a,e), q=sum b L^4, A=sum b L^2, S=sum b L^6. Put

    c_a = sqrt(p_a b_a) / sqrt(sum_j p_j b_j),  x_a=c_a^2.

Let U be the subspace of R^N consisting of vectors (c_a f(v_a)) for linear functions f on the base. It contains c and has dimension h. Let S1 be the orthogonal projection onto U^perp, with diagonal d_a. Then S1 c=0, S1 kills every c-weighted base linear evaluation, 0<=d_a<=1-x_a, and sum d_a=N-h.

Construct a second symmetric matrix T by

    T_ab = -min(c_a c_b, 1/3)  (a != b),
    T_aa = sum_(b != a) min(c_a c_b, 1/3) c_b/c_a = t_a.

Then T c=0. Since c_a c_b<=1/2, each cap is between (2/3)c_a c_b and c_a c_b; therefore

    (2/3)(1-x_a) <= t_a <= 1-x_a.

We show for all pairs a,b that the two numbers s=(S1)_ab and t=T_ab satisfy

    -1/3 <= t <= 1,   2|s|-1 <= t.                 (1)

For distinct labels a,b take a binary-valued separating linear function. The span of c times its two complementary indicators lies in U. Let Q be the projection onto the orthogonal complement of this two-dimensional span. It is block diagonal for that partition; S1<=Q in the PSD order and S1=Q S1 Q. On range(Q), S1-Q/2 has operator norm at most 1/2. For a,b on opposite sides, Q_ab=0, and hence

    |(S1)_ab| <= (1/2)||Q e_a|| ||Q e_b||
              <= (1/2) sqrt((1-x_a)(1-x_b))
              <= (1-c_a c_b)/2.

Indeed ||Q e_a||^2 = 1 - c_a^2/(sum_(j in a's side) c_j^2) <= 1-x_a, and the final square difference is (c_a-c_b)^2. Thus 2|s|-1 <= -c_a c_b <= T_ab, while the cap gives t>=-1/3.

For a=b it suffices to prove t_a>=1-2x_a, since d_a<=1-x_a. Write x=x_a. The loss (1-x)-t_a is at most x when x>=1/2, trivially. For 0<x<1/2 every c_a c_b<=sqrt(x(1-x)); the loss is at most

    (1-x) max(0,1-1/(3 sqrt(x(1-x)))).

This is <=x: if the max is positive the desired inequality is 1-2x <= sqrt((1-x)/x)/3. For r=sqrt((1-x)/x) the latter is equivalent to r^3-3r^2+r+3>=0, and

    r^3-3r^2+r+3 = r(r-2)^2+(r-3/2)^2+3/4 > 0.

Hence t_a>=1-2x_a, proving (1).

## 2. Three-sign exchangeable collision law

For s,t satisfying (1), there exists a symmetric law of three signs with each single expectation s and each pair-product expectation t, whose all-positive probability is

    u = min((1+2s+t)/4, (1+3t)/4).

Explicitly let its probabilities of exactly j positive signs (uniform within each count) be

    m_0=(1+3t)/4-u,
    m_1=3u-3(s+t)/2,
    m_2=3(1+2s+t)/4-3u,
    m_3=u.

They sum to one and have the asserted moments by direct calculation. The upper endpoint u is nonnegative by (1), and is >=(s+t)/2 because t<=1 and 2s-1<=t. Thus all four masses are nonnegative.

For each pair a,b choose this law with s=(S1)_ab, t=T_ab and let R_ab(e) be eight times its probability at the sign triple e. Its Fourier expansion is

    R_ab(e)=1 + (S1)_ab sum_j e_j + T_ab sum_(i<j) e_i e_j + U_ab e_1 e_2 e_3

for some U_ab (unconstrained). It is nonnegative and symmetric in a,b. Define

    G_(a,e),(b,f) = (b_a b_b/64) R_ab(e_1 f_1,e_2 f_2,e_3 f_3).

Row sums equal b_a/8, because averaging R over a uniform triple gives one. For the ordered mixed sum sum G_vw L_v^4 L_w^2, the constant Fourier term is qA. Every degree-one sign term can only pair with a term of l_w^2 linear in one fair sign, whose remaining factor is the base linear form l_b. The corresponding base sum vanishes by S1 killing c-weighted base linear evaluations. Every degree-two sign term can pair only with the product of those two signs, whose coefficient is independent of the base label; its base sum vanishes by T c=0. The degree-three term has no match. The rescaling b_b (p_b/b_b)^(1/2) is proportional to c_b, so these cancellations are exact with the chosen weights. Consequently sum G_vw L_v^4 L_w^2=qA.

By symmetry and the binomial identity, as in [two-biased-grid-collision-agent107.md](two-biased-grid-collision-agent107.md),

    15 qA - r0 S
       = (1/2) sum_(v != w) G_vw H(L_v,L_w)
         + sum_v [16 G_vv-(1+r0)b_v] L_v^6,

where H(L,M)=((L+M)^6+(L-M)^6)/2. Therefore it remains to bound G_vv/b_v from below.

## 3. Adaptive equalization and the cost

The all-positive density at a diagonal pair a,a is

    D_a = 2 min(1+2d_a+t_a, 1+3t_a).

In particular 2<=D_a<=8. Choose b by the fixed point of b -> (1/D_a)/sum_j(1/D_j). To justify continuity, restrict to the closed simplex b_a>=1/(4N). The rank of the c-weighted evaluation space is constant there since p and b are positive, so its orthogonal projection is continuous (take a fixed evaluation basis and use its Gram inverse). All other formulas are continuous. Because D_a is between 2 and 8, the map takes this simplex into itself; Brouwer gives a fixed point. At that point b_a D_a=1/H for H=sum 1/D_a. Since G_vv/b_v=b_a D_a/8, the effective cost is at most 8H.

Fix a and write x=x_a, d=d_a, t=t_a, y=1-x. The function f(d)=1/[2 min(1+2d+t,1+3t)] is convex in d on [0,y] (maximum of a convex reciprocal affine function and a constant). Its endpoints are f(0)=1/[2(1+t)], f(y)=1/[2(1+3t)], since t<=y. For y>0, put delta=t/y in [2/3,1]. Then

    (f(0)-f(y))/y = delta/[(1+t)(1+3t)] >= 1/8,

since t<=delta and (1+delta)(1+3delta)<=8delta is equivalent to (3delta-1)(1-delta)>=0. The convex chord gives f(d)<=f(0)-d/8; it is also true if y=0 since then d=0.

We further have f(0)<=1/4+x/3. For 0<=x<=1/4 use t>=1-2x and

    1/[4(1-x)] <= 1/4+x/3,

whose denominator-cleared difference is x(1-4x)>=0. For 1/4<=x<=1 use t>=(2/3)(1-x) and

    3/[2(5-2x)] <= 1/4+x/3,

whose denominator-cleared difference is (4x-1)(3-2x)>=0. Summing and using sum x_a=1, sum d_a=N-h gives

    H <= N/4+1/3-(N-h)/8 = (N+h)/8+1/3,
    8H <= N+h+8/3.

This proves the stated cost and reserve. The n=1 convention follows because q=sum b_v L_v^4 and A=sum b_v L_v^2, with sum b_v=1. All weights positive, so A is PD on the occupied span. A positive nonzero C6 symbol pairs strictly positively with PD P; hence q(D)P cannot be NSD. The strict positive reserve for the two stated grids permits a small dilution of R by the constant 1, preserving the mixed identity and making every pair and pure coefficient positive. The relative-interior criterion in [A59's face stability](ternary-grid-face-stability-agent59.md) then applies to their full positive support, yielding local stability to arbitrary weight perturbations at fixed A. This is a local statement, not arbitrary correlations across the fair coordinates.

## 4. Verification

[GroupedThreeFair107.lean](../sims/GroupedThreeFair107.lean), Lean 4.36.0-rc2: all eleven named declarations kernel PASS, no sorry or native_decide, with standard propext, Classical.choice and Quot.sound only. It checks the mass equations, feasibility numerator conditions, projection square difference, cap-loss positive decomposition, piecewise reciprocal inequalities, saving inequality and exact budgets. The weighted projection argument, Fourier cancellation and Brouwer fixed point are analytic, not fully Lean formalized.

For the three-bit base h=4 because its coordinates are the constant and three independent binary indicator functions. For the 2-by-3 base h=1+1+2=4. Their appended three fair coordinates give common-sum dimension seven. The full unrestricted [6,8] interval remains unchanged, and no new original-problem count or external-priority claim is made. 
