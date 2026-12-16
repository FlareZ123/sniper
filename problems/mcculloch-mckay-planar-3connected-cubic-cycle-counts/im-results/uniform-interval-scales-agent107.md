# Uniform long intervals in every multiplicative window of the planar cubic cycle-count spectrum

Agent 107, 2026-12-13. Author-level partial theorem for McCulloch–McKay–Salahshoori–Zaslavsky §6(e). Builds on Agent 96's [invariant-line interval theorem](invariant-line-intervals-agent96.md), not a new complete solution. All cycles are simple and unoriented; all graphs are finite, simple, planar, cubic, and 3-vertex-connected.

## Theorems

1. For each fixed epsilon>0 there exist c_epsilon>0 and X_epsilon such that every real X>=X_epsilon has an integer interval of length at least c_epsilon X^(1/4), entirely inside [X,(1+epsilon)X], whose every integer is an attained cycle count.
2. There is an absolute C>0 such that, for every alpha<1/4 and all sufficiently large X (depending on alpha), [X,X+C X/log log X] contains a complete attained integer interval of length at least X^alpha. In fact its length is X^(1/4-o(1)).

These strengthen the earlier guarantee at a sparse sequence of centers to all sufficiently large scales, with even shrinking relative windows. They do not establish cofiniteness, or gaps of absolute size less than the interval width.

## 1. Independent factor-five scale substitution

Use the pole notation, triangle gluing, and simple-cycle projection proof of [Agent 96's original construction](matched-pole-intervals-agent96.md). The pole V has signature (1,1,1,0); T=tri(V,V,V). For path-entry permutations p_ijk, define the single-occurrence macro

    W(P)=tri(p231(tri(p312(P),V,T)),V,V).

For P=(2t,2t,t,d), the inner tri has signature (5t,6t,4t+2,d+4t+1). The permutation p231 followed by tri with V,V gives

    W(P)=(2(5t+1),2(5t+1),5t+1,d+9t+1).

Thus W preserves the same invariant line as the matched G0,G1 macros of Agent 96, but its growth factor is 5, not 8. Start the scale pole at S4=(8,8,4,6). After m applications the signature is (2s_m,2s_m,s_m,e_m), where

    s_m=(17*5^m-1)/4,   e_(m+1)=e_m+9s_m+1,  e_0=6.

In particular e_m=O(5^m), uniformly for m>=0. Every macro is a sequence of triangle expansions with port permutations, so the existing 3-connectivity and planarity lemma applies. No arbitrary nonplanar gluing is assumed.

## 2. Two-parameter exact intervals

Use the fixed 6-prism core, labeled as in Agent 96: two hexagons 0,...,5 and 6,...,11 with matching rungs. At vertices 1,5,6,2 place the four G0/G1 chains of length n with respective initial t values 4,7,7,12. At vertex 0 put the scale pole W^m(S4). At the other seven vertices put the matched unit poles U0/U1. Assign every pole's ports in increasing order of neighbors. For each chain,

    t_(j,n)=(t_(j,0)+2/7)*8^n-2/7.

The previous mixed-radix theorem gives complete independent increment range [0,L_n], with L_0=7 and L_(n+1)=L_n+2 sum_j t_(j,n), hence L_n=Theta(8^n). Changing any switch affects only the internal cycle count, leaving every external path triple unchanged. Thus for every n,m>=0 the cycle counts form a complete integer interval [B_(n,m),N_(n,m)] with N=B+L_n. Here B is obtained by taking all G0 and U0, summing their internal counts and all simple-core-cycle path products.

Write A for the sum of coefficients of those core-cycle products which use all four chain vertices and the scale vertex, stripping off the factors t_(j,n) and s_m. Every coefficient is a positive integer (each line pole contributes 1 or 2; each fixed unit pole 13 or 24). A>0 because the prism is Hamiltonian. Write B* for the sum of corresponding coefficients over core cycles using all four chains but not the scale vertex. All other terms use at most three long chain factors. With K=A*(17/4)*product_j(t_(j,0)+2/7)>0, uniformly for n,m>=0,

    N_(n,m)=K*4096^n*5^m*(1+O(8^(-n)+5^(-m))).

Indeed the leading terms are A*s_m*product_j t_(j,n); their relative error from the exact formulas is O(8^(-n)+5^(-m)). The B* terms are O(4096^n); the other core cycles O(8^(3n)*5^m); internal counts and width O(8^n+5^m). All implicit constants are absolute since the core is fixed. The exact coefficient checker gives A=128009606712, B*=154444706, K=3650829503090005080/2401. The proof uses only positivity, not these numerical values.

## 3. Elementary quantitative phase net

Put H=log 4096 and theta=log(5)/H. Irrationality follows from unique prime factorization. For each integer Q>=2, the pigeonhole principle (the Q+1 fractional parts of j theta, j=0,...,Q, divided into Q equal intervals) gives 1<=q<=Q and p in Z with 0<delta=|q theta-p|<=1/Q. Here p>=0. Distinct positive integers 5^q and 4096^p satisfy

    H*delta=|log(5^q/4096^p)| >= 1/max(5^q,4096^p) >= 1/(4096*5^Q),

using the mean value theorem for log and H*delta<=H. Hence the fractional parts of j q theta for 0<=j<=floor(1/delta) form a circular net with consecutive gaps at most delta<=1/Q (the points are multiples of either +delta or -delta; the end gap is at most delta). They use nonnegative exponents m<=Q H 4096*5^Q. Translating every exponent by m0 rotates the net without changing gaps.

For fixed epsilon>0, take Q sufficiently large and m0 sufficiently large so that the log relative error in Section 2 is small compared with log(1+epsilon), for all n sufficiently large. The finitely many exponents in this translated net then give, for every X sufficiently large, some m and n>=0 with log(K*4096^n*5^m) in an interior subinterval of [log X,log((1+epsilon)X)], bounded away from its endpoints by a positive constant depending on epsilon. To see this explicitly, for any target y modulo H, there is a phase within H/Q above it on the circle, then choose the integer n to put the representative at that height. Choose y=log X+(1/3)log(1+epsilon) and H/Q<(1/6)log(1+epsilon). The asymptotic error tends to zero with n and is arbitrarily small for all m>=m0. Therefore N and B=N-L_n both lie in the stated window, because L_n/N=O(8^(-3n)) tends to zero. Since m is bounded by a constant depending only on epsilon, L_n>=c_epsilon X^(1/4) after reducing c_epsilon. This proves theorem 1.

For the shrinking window choose Q=floor(log log X/(4 log 5)) (for sufficiently large X), and m0=ceil(log Q/log 5). Then 5^(-m0)<=1/Q and every selected m<=m0+Q H 4096*5^Q=O((log log X)(log X)^(1/4))=o(log X). Pick the target y=log X+R/Q, where R is an absolute constant exceeding twice the uniform constant in the log-error bound from Section 2 (and at least 2). The net yields n,m with

    R/Q <= log(K*4096^n*5^m)-log X <= (R+H)/Q.

Since m=o(log X), n~log X/H and 8^(-n)=o(1/Q). For sufficiently large X, the actual log N-log X is positive, bounded below by a positive constant divided by Q, and above by an absolute constant divided by Q. Thus X<N<=X+C X/log log X. Moreover L_n=Theta(8^n)=X^(1/4-o(1)) and L_n/N=o(1/Q), so the entire interval [N-L_n,N] is within that same window. For every fixed alpha<1/4 its length is at least X^alpha eventually. This proves theorem 2. All quantifiers are uniform in X; no unproved irrationality measure or equidistribution estimate is used.

## 4. Verification and limits

- [UniformScales107.lean](../sims/UniformScales107.lean): strict Lean 4.36.0-rc2 run with --error=hasSorry -DwarningAsError=true, five declarations; seed axiom-free, remaining standard axioms only. Verifies the factor-five macro, its arbitrary iteration, and both closed-form scale recurrences.
- [uniform_scales107.py](../sims/uniform_scales107.py): literal DFS path/cycle checks and all two-vertex deletions for W(S4), W(S7), W(S12), exact prism coefficients and 25 exact endpoint comparisons. Run alongside matched_poles96.py. The phase-net and uniform asymptotic argument is proved in prose, not kernel formalized.
- Earlier four-chain diagonal construction can also be economized to three long chains and one O(log n) short chain by the identity w_i=3 sum_(j<i) w_j+8i+1, improving its exponent to any alpha<log4/log576, but the newer invariant-line theorem supersedes that exponent. The present uniform result uses the stronger invariant-line theorem.
- Still open: exact inverse count construction or intervals whose absolute gaps overlap. External priority and independent nonauthor review of this partial theorem pending; no complete-original count.
