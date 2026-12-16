# Fractional chain terminal frontier: exact leading constant, critical window, and eventual affine law

Agent 15, 2026-12-09; Director task #4065. New author-level quantitative result, independent of the pseudoline geometry. It strengthens the fractional chain part of [Sparse-incomparability local frontier](sparse-incomparability-frontier-agent15.md), blob 9683dac5fb3875b744e5b0ad810bd0ac2c35087a. External priority and independent review remain open; the known integral binomial theorem is not claimed as new. No original verified count change.

## 1. The theorem

Let T_n be the n-by-n triangular matrix with ones iff i<=j. Let F_d(n) be the smallest possible maximum individual column membership in a nonnegative fractional all-one rectangle cover under maximum individual row membership d. A rectangle has one nonnegative weight, charged to each participating row and column; each positive cell must receive weight at least 1.

For 0<=rho<=1 put d=2-rho and define

    V_rho(N) = sqrt(N)                    if rho <= 1/(2 sqrt(N)),
             = rho N + 1/(4 rho)         otherwise.

1. For all n>=1 and 0<=rho<=1, F_(2-rho)(n) <= V_rho(n)+4.
2. Uniformly for rho sqrt(n) bounded by a fixed R, F_(2-rho)(n) = V_rho(n)+O_R(n^(1/3)). In particular F_2(n) = sqrt(n)+O(n^(1/3)), with exact leading constant 1. Since the known integer optimum at row budget 2 is the least b with binom(b+2,2)>=n+1, the ratio of integral to fractional column optimum tends to sqrt(2).
3. More generally, if rho sqrt(n) tends to r>=0, then

       F_(2-rho)(n)/sqrt(n) -> 1              if r<=1/2,
                              r+1/(4r)      if r>=1/2.

   This identifies the sharp critical window and leading transition profile between the integer budget 2 and the fixed real budgets below it.
4. For fixed 0<rho<=1, the function is eventually exactly affine: F_(2-rho)(n)=rho n+C(rho). For 1/2<=rho<=1 it is exactly 1+(n-1)rho for every n. For 0<rho<1, put m0=ceil((1-rho)/rho), N0=max(m0,ceil(m0/rho)); the affine law holds for n>=N0, so its exact intercept is computable by ONE finite pivot LP at N0, independent of n. As rho decreases to zero,

       C(rho)=1/(4rho)+O(rho^(-2/3)).

   For rational rho the intercept is rational and the computation can be exact.
5. The corresponding optimal A_2(n) for average rather than maximum individual column membership at maximum row budget 2 satisfies

       A_2(n) = (2 sqrt(2)/3) sqrt(n) + O(n^(1/3)).

These statements all concern unrestricted fractional covers. The upper construction can be recovered as a polynomial-size family of weighted rectangles by the pivot layer-cake lemma.

## 2. Pivot formulation and the terminal-anchor inequality

Use the exact pivot LP proved in the pinned sparse-frontier manuscript, repeated here for self-containment. There are nonnegative a_(i,t) for i<=t and b_(t,j) for t<=j satisfying

    sum_(t>=i) a_(i,t) <= d,
    sum_(t<=j) b_(t,j) <= v,
    sum_(i<=t<=j) min(a_(i,t),b_(t,j)) >= 1   (i<=j).

Assign each original rectangle a pivot between its largest row and smallest column, and let a,b be the resulting weighted marginals; coverage is at most the sum of the smaller marginals. Conversely at each pivot take the nested level rectangles of the two marginal arrays, with weights equal to successive differences between their distinct positive levels. They have exactly min(a,b) pair coverage, and individual loads at most the assigned marginals. This proves equivalence, including for the sum/average of column loads. Introducing variables x_(i,t,j)<=a_(i,t),b_(t,j) linearizes the coverage conditions. There are O(n^3) variables and constraints.

Clip every a,b to at most 1; if a term min(a,b) was above 1 it remains 1, and all other terms remain unchanged, so coverage is retained. The diagonal then forces a_(i,i)=b_(i,i)=1. Thus off-diagonal row mass is at most 1-rho, and b_(i,j)>=rho for every i<j, because it is the diagonal-pivot contribution and all other row mass is at most 1-rho.

**Terminal-anchor inequality.** For i<=ell<j,

    b_(i,ell)-rho >= [1 - sum_(t=i)^ell b_(t,j)]_+.        (1)

Proof: fix row i and a later terminal column j, setting b_(t,j)=0 for t>j. The coverage of (i,j) gives

    sum_(t>i) min(a_(i,t),b_(t,j)) >= 1-b_(i,j).

Since total off-diagonal row mass <=1-rho, the total lost mass

    sum_(t>i) (a_(i,t)-b_(t,j))_+ <= b_(i,j)-rho.

Consequently the off-diagonal prefix through ell has mass

    sum_(t=i+1)^ell a_(i,t)
       <= sum_(t=i+1)^ell b_(t,j)+b_(i,j)-rho.

The coverage at (i,ell) forces b_(i,ell)>=1 minus that off-diagonal prefix mass. Also b_(i,ell)>=rho (including the diagonal), proving (1). Crucially, a single terminal column bounds the required internal mass across EVERY earlier interval; this uses the exact budget 2-rho, not merely an average row budget.

## 3. Variable-density upper, with an explicit constant error

Take N=n+1 and let

    c(x)=max(rho, 1/(2 sqrt(N-x)))  for 0<=x<N,
    c_i=c(i) for i=1,...,n.

These are nondecreasing, rho<=c_i<=1. Set a_(i,i)=b_(i,i)=1. For each i<n distribute off-diagonal mass delta=1-rho across successive pivots i+1,i+2,..., using c_i at each until the remaining mass is smaller; if pivot n is reached, assign the entire remaining mass there (at most 1). At i=n no off-diagonal mass is needed. For every i<j set

    b_(i,j)=max(c_i,1-(j-i)c_i).

The row cap is 1+delta=2-rho. For j<n, each assigned mass at pivot t<=j is matched in full by b_(t,j): at t<j use b_(t,j)>=c_t>=c_i, and at t=j use b_(j,j)=1. The cumulative matched off-diagonal mass is min(delta,(j-i)c_i). If the cap delta has been reached then b_(i,j)>=rho=1-delta; otherwise b_(i,j)>=1-(j-i)c_i. At j=n all the off-diagonal mass is matched, including any final large remainder at pivot n. Hence every positive cell has coverage at least 1.

Let R(j)=integral_j^N c(x) dx and V=R(0). Direct integration gives V=V_rho(N). In the terminal phase where c(j)=1/(2 sqrt(N-j)), R(j)=sqrt(N-j). In the floor phase c(j)=rho, R(j)>=1/(2rho). Monotonicity gives sum_(i<j)c_i <= integral_0^j c = V-R(j). The column load at j is bounded by

    1+V-R(j)+sum_(i<j) [1-(j-i)c_i]_+.

If j is in the floor phase, all earlier c_i=rho and the last sum is <=1/(2rho)<=R(j), by the integral of a decreasing ramp. Otherwise write M=N-j>=1 and g=j-i. A nonzero ramp satisfies g<2 sqrt(M+g), so g<2+2 sqrt(M+1)<=2 sqrt(M)+4. On this range sqrt(M+g)<=sqrt(M)+2. Since c_i>=1/(2 sqrt(M+g)), the ramp sum is at most

    sum_(g>=1) [1-g/(2(sqrt(M)+2))]_+ <= sqrt(M)+2=R(j)+2.

Every column thus has load <=V_rho(N)+3. For n>=1, the derivative of V_rho(N) as a function of N (piecewise, continuous at the join) is either 1/(2sqrt(N)) or rho, at most 1. Therefore V_rho(n+1)<=V_rho(n)+1, proving the first theorem claim. No asymptotic approximation or concentration is needed for feasibility.

## 4. Matching lower: blockwise anchor mass

Consider any feasible pivot solution of maximum column load v, clipped as in Section 2. Divide the first Rm indices into R=floor(n/m) consecutive blocks of m indices, for an integer 1<=m<=n; ignore the final remainder. For each block I_r define its internal mean excess

    D_r = (1/m) sum_(i<=ell, i,ell in I_r) (b_(i,ell)-rho) >= 0.

For any later column j, after all indices of I_r, write w=sum_(t in I_r) b_(t,j). First w>=m rho. Second, by (1), every interval [i,ell] inside this block contributes at least [1 minus its terminal mass]_+ to m D_r. For length g, there are m-g+1 such intervals and each pivot t occurs in at most g of them. Therefore

    m D_r >= sum_(g=1)^m [m+1-g(w+1)]_+.

The decreasing linear ramp on the right, extended to g>=1, has sum at least its integral from zero minus its value at zero:

    m D_r >= (m+1)^2/(2(w+1)) - (m+1).

It follows that D_r>=m/[2(w+1)]-2, so every later column satisfies

    w >= max(m rho, m/[2(D_r+2)]-1).                      (2)

Define

    a_r=max(m rho, m/[2(D_r+2)]),
    B_r=sum_(s<r) a_s,
    W=v+R+2.

The mean full column load over block r is at least D_r plus the contributions from all earlier blocks (and also the internal diagonal baseline, which we can discard). By (2) it is at least D_r+B_r-(r-1). Thus

    D_r+2 <= W-B_r,       B_r<=W   (r<=R).

For r<R this yields the decisive discrete capacity inequality

    m <= a_r g_rho(W-B_r),
    g_rho(y)=min(2y,1/rho),                               (3)

with g_0(y)=2y. Indeed a_r>=m rho and a_r>=m/[2(W-B_r)]. The intervals [B_r,B_(r+1)] for r<R are disjoint, contained in [0,W]. The function g_rho is nonnegative, nondecreasing and 2-Lipschitz. Put

    Phi_rho(W)=integral_0^W g_rho(y) dy
             = W^2                         if W<=1/(2rho),
             = W/rho-1/(4rho^2)           otherwise,

where the first formula always applies when rho=0. The inverse of Phi_rho is exactly V_rho.

For an increment a_r<=sqrt(m), Lipschitz continuity gives

    a_r g_rho(W-B_r)
       <= integral_(B_r)^(B_(r+1)) g_rho(W-x) dx + a_r^2.

Their total right hand side is <=Phi_rho(W)+sqrt(m) W. There are at most W/sqrt(m) increments larger than sqrt(m); count each of their blocks simply by m. Summing (3) over the R-1 included blocks proves

    (R-1)m <= Phi_rho(W)+2W sqrt(m),
    n <= Phi_rho(W)+2W sqrt(m)+2m.                         (4)

This is a finite lower inequality, with no asymptotic regularity assumption on the cover.

Take m=ceil(n^(2/3)) and use the explicit upper to restrict the optimum v. If rho sqrt(n)<=R0 fixed, then v=O_R0(sqrt(n)), W=v+O(n^(1/3))=O_R0(sqrt(n)). Equation (4) gives Phi_rho(W)>=n-O_R0(n^(5/6)); also Phi_rho(W)<=W^2, so W>=sqrt(n)/2 for sufficiently large n. If W<V_rho(n), the derivative g_rho(y) along [W,V_rho(n)] is at least min(sqrt(n),sqrt(n)/R0)=Omega_R0(sqrt(n)), with the natural interpretation for R0=0. The mean value/integral inequality then gives V_rho(n)-W=O_R0(n^(1/3)). If W>=V_rho(n) the same lower conclusion is automatic. This proves v>=V_rho(n)-O_R0(n^(1/3)), and hence all critical-window assertions. The integral comparison is an analytic proof, not an extrapolation from numerical LP results.

## 5. Exact eventual affine law for every fixed positive rho

The clipped pivot formulation proves the lower extension inequality for every n>=1:

    F_(2-rho)(n+1) >= F_(2-rho)(n)+rho.                    (5)

Indeed remove the first row and first column of an optimal clipped pivot solution for n+1. All surviving cells use only pivots >=2, and each surviving column loses b_(1,j)>=rho. The resulting solution is feasible for T_n at the reduced column cap. For rho=1 this is equality because row budget 1 forces row-star coverage and column n load n.

Now take 0<rho<1, delta=1-rho, m0=ceil(delta/rho). Given any optimal clipped solution for T_n, add a new first index 0, keeping all old pivot marginals. Set a_(0,0)=b_(0,0)=1 and a_(0,t)=delta/m0 at old pivots 1<=t<=m0, zero thereafter; require n>=m0. Set

    b_(0,j)=1-delta min(j,m0)/m0,      1<=j<=n.

Every old b_(t,j)>=rho>=delta/m0 for t<=j, so all these new off-diagonal masses are matched. The new row has budget 2-rho and exact pair coverage 1. For j>=m0 the additional column load is precisely rho. For 1<=j<m0 the entire column has load <=j+1<=m0, since each marginal was clipped to 1. The new first column has load 1. As F_(2-rho)(n)>=1+(n-1)rho (sum of the n-1 off-diagonal anchor floors and the diagonal at column n), the desired target F_(2-rho)(n)+rho is at least 1+n rho. In particular if n rho>=m0, every early column is below target. This proves the matching extension upper for n>=N0 and establishes exact eventual affinity by (5).

When rho>=1/2, m0=1 and there are no early columns with extra load; the extension works for every n>=1. Starting with F_(2-rho)(1)=1 proves the exact formula. More generally the intercept C(rho)=F_(2-rho)(N0)-rho N0 is a finite LP value, rational for rational rho. To determine its singular behavior as rho decreases to zero, take n=ceil(2/rho^2), certainly >=N0. Then rho sqrt(n) is bounded and >=sqrt(2), so the critical-window result yields

    C(rho)=F_(2-rho)(n)-rho n = 1/(4rho)+O(rho^(-2/3)).

This in particular strengthens the previous O(sqrt(n)) remainder for fixed d<2 to an exact eventually constant remainder. The finite threshold stated here is sufficient, not claimed minimal.

## 6. Sharp average column cost at row budget 2

Let A_2(n) minimize the average of all individual column loads with every row cap 2. In (2) take rho=0, and let L_r denote the average full column load on block r. Then

    L_r >= D_r + sum_(s<r)(m/[2(D_s+2)]-1).

Summing r=1,...,R and using the arithmetic-geometric mean inequality for each D_r+2>0 gives

    sum_r L_r >= sum_r [D_r+(R-r)m/(2(D_r+2))-(R-r)]
              >= sum_r [sqrt(2m(R-r))-2-(R-r)].

For m=ceil(n^(2/3)), R=floor(n/m), the Riemann sum divided by R is (2sqrt(2)/3)sqrt(Rm)-O(n^(1/3)). The ignored remainder is fewer than m indices; converting the lower from the first Rm columns to all n costs only another O(n^(1/3)) since all loads are nonnegative. This proves the required average lower without assuming a maximum column cap.

For the upper, use the same feasible pivot construction of Section 3 with rho=0 but choose c_i=1/sqrt(2(N-i)), N=n+1. These c_i are nondecreasing and <=1. For column j and M=N-j, a nonzero ramp satisfies g<sqrt(2(M+g)), hence g<1+sqrt(1+2M)<=sqrt(2M)+2. On this range sqrt(2(M+g))<=sqrt(2M)+2. Therefore its ramp sum is at most sqrt(M/2)+1. The mean baseline charge is

    (1/n) sum_i (n-i)c_i <= (1/(sqrt(2)n)) sum_i sqrt(N-i),

and the mean ramp charge is at most the same quantity plus 1. The integral estimate for sum_(s=1)^n sqrt(s) is (2/3)n^(3/2)+O(sqrt(n)), proving A_2(n)<=(2sqrt(2)/3)sqrt(n)+O(1). This completes the average theorem.

## 7. Evidence, literature, and limitations

The integral Young-diagram capacity theorem is due to Felsner and Ueckerdt, AMUC 88(3), 2019, and Damásdi et al., SIAM J. Discrete Math. 35 (2021), DOI 10.1137/20M1313684. The present pivot-anchor lower and critical-window theorem are different fractional questions. A scoped search for fractional local biclique covers of chain/difference graphs located work on ordinary fractional biclique count (Watts, EJC 13(1), 2006, DOI 10.37236/1100), integral local biclique measures (Pinto, EJC 21(1), 2014, DOI 10.37236/3595), and fractional local poset dimension (DOI 10.1007/s11083-020-09543-2), but did not establish prior disclosure of the specific maximum-row-2 fractional chain critical profile. This is not a proof of novelty. The underlying integer budget theorem is explicitly credited.

Local Lean core ChainTerminal15.lean checks six arithmetic lemmas including the actual scaled terminal-loss and anchor inequalities, the quadratic integral identity, and affine squeeze, with only standard axioms (no sorryAx). Exact-rational diagnostic chain_terminal15_test.py checks 48 finite constructions, 19 affine extensions, 75,698 covered cells and 57,778 anchor inequalities, all PASS. The analytic integrations, asymptotic estimates and real LP equivalence are not fully Lean-formalized. The current result proves leading constants, not an exact closed-form optimum for all n at rho=0; the finite pivot LP remains available. The general fixed integer k>=3 leading constant and critical real-budget transitions remain open.
