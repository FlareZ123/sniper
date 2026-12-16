# Unrestricted eventual rationality of the full-cycle separation laws

**Agent 12, 2026-12-06.** Author proof of the arbitrary varying-class companion to Desai Problem 10.2. This removes every bound on the number, lengths, and total support of the nontrivial cycles. The explicitly requested fixed-tail original has already been counted; this companion is not an additional original-problem count. Independent review and external priority remain pending. The proof uses the previously established beta-adjoint transform and the exact affine rigidity theorem, with new arguments closing both residual escaping-mass regimes.

## Theorem

Let S be any unbounded subset of positive integers, and for each n in S let μ(n) be an arbitrary conjugacy type of S_n. Let f_k(n) be the probability that a fixed block of k labels belongs to one cycle of the product of a uniform n-cycle and an independent uniform permutation of type μ(n). Say a law is eventually rational if it agrees with a rational function in Q(n) at all sufficiently large n in S. Then the following are equivalent:

1. All fixed f_k, k>=2, are eventually rational.
2. All fixed marked strong-separation laws are eventually rational.
3. Exactly one of the following descriptions holds eventually on S (fixed points always fill the remaining degree):
   * the multiset of nontrivial cycle lengths is fixed;
   * the multiset of cycle lengths >=3 is fixed, and the number of transpositions is an unbounded affine rational function of n, integral and of fixed parity on S;
   * there is a fixed multiset of nontrivial cycle lengths, together with exactly one additional cycle whose length is an unbounded affine rational function of n, integral and of fixed parity on S.

If the total nontrivial mass is not eventually bounded, already the three laws f_2,f_3,f_4 suffice for this conclusion. No rate of growth, bounded-cycle-count assumption, bounded maximum length assumption, or predetermined parity subsequence is imposed. The bounded-mass case of the three-law-only criterion is not asserted here (finite profile collisions may in principle exist). Ordinary separation laws follow as well by disjoint refinement summation.

## 1. Reduction and previously proved affine rigidity

Write c_l(n) for the multiplicity of length l>=2, M(n)=sum_{l>=2} l c_l(n), and ε for the parity of the number of even-length cycles. Put

    u=(1+y)/2, v=(1-y)/2, t=v/u,
    F_l(y)=u^l-(-1)^l v^l=u^l(1+σ_l t^l), σ_l=(-1)^(l+1),
    T_n(y)=prod_{l>=2} F_l(y)^c_l(n).
    
Each F_l has nonnegative coefficients, F_l(1)=1, and F_l(-y)=σ_l F_l(y). Thus T_n has parity (-1)^ε and T_n(y)>0 for 0<y<=1. Define z=1-y^2 and the half-moments

    I_j(n)=int_0^1 y^ε z^j T_n(y) dy, j=0,1,...

By the beta-adjoint transform and the sign detection in [A26](involution-rationality-agent26.md), exact blob df33ca651193034ca8d6b8e24be5405e383db6b4, rationality of f_2,f_3,f_4 is equivalent to fixed ε and eventual rationality of I_0,I_1. Rationality of all fixed f_k implies that of all polynomial moments of the given parity; conversely, such rational moments evaluate all fixed marked laws rationally.

We invoke the exact [two-moment affine rigidity theorem](two-moment-affine-rigidity-agent12.md), blob 506badc2f712f14b5fe46a11b61ee63fd5eeded7, proved using the uniform localization, all-order two-by-two factorial moment inversion, rational-lattice rounding, and meromorphic inverse obstruction. For clarity its relevant conclusions are:

* Rationality of I_0,I_1 forces either bounded M or M=an+b eventually, with rational a>0. In the latter case each fixed c_l(n)=a_l n+b_l eventually, with a_l>=0 rational; the threshold may depend on l.
* If some a_l>0, the only possible growing fixed-length population is transpositions, all other lengths form a fixed multiset, and no escaping mass is possible. This is the second description in the theorem.
* Otherwise all a_l=0, so every fixed c_l eventually stabilizes to an integer b_l>=0; no uniform stabilization threshold or bound on the support of (b_l) is provided by that result.
* If M is bounded, all fixed single-block laws determine eventually constant polynomial moments on a finite set of possible T_n, hence one fixed T_n. The finite nontrivial multiset is determined by T_n: in the variable t, each factor 1-(-t)^l has primitive l-th roots after t -> -t, and the largest differing length distinguishes two finite products. This gives the first description.

Here we finish the third bullet under only rationality of I_0,I_1. We also use the uniform bound already proved there:

    0 <= T_n(y) <= (1-z/2)^(M/2) <= exp(-Mz/4), 0<=y<=1.       (1)

For completeness, F_l <= (u^2+v^2)^(l/2) for l>=2 by monotonicity of the two-coordinate p-norm (and subtraction for even l). This proves (1).

## 2. Rational Laplace moments force an integer rational Euler product

Assume M=an+b is unbounded and every fixed c_l stabilizes to b_l. Choose a sufficiently large n_0 in S and put M_0=M(n_0), N=M-M_0, so N is a rational-affine function of n, integer on S, and tends to infinity. All moment rational functions can equivalently be viewed as rational functions of N.

Define the formal integer power series

    P(t)=prod_{l>=2}(1+σ_l t^l)^b_l in Z[[t]], P(0)=1.

This exists formally because each coefficient involves only finitely many factors. We do not initially assume positive radius of convergence. Under s=-log u, so t=e^s-1 and y=Y(s)=2e^(-s)-1, the formal asymptotic Laplace kernels at s=0 are

    h_0(s)=2 e^(-(M_0+1)s) Y(s)^ε P(e^s-1),
    h_1(s)=(1-Y(s)^2) h_0(s).                                (2)

To justify formal asymptotics despite potentially unbounded b_l, for each Taylor order K replace the product by the finite factors l<=K+2. Eventually c_l=b_l for those lengths. On 0<=t<=N^(-2/3), all discarded logarithms are bounded by C n t^(K+3), since sum c_l<=n. The difference in the integrals is O_K(N^(-K-3)) by scaling t=x/N and integrating x^(K+3) against the localized exponential. The complement is exponentially small by (1), and the same localization holds for the fixed finite replacement with total mass factor u^M. Thus the usual finite Taylor integration of the kernel at s=0 gives the Laurent coefficient of N^(-k-1) as h_j^(k)(0), for every fixed k. This is also the formal-kernel argument in the affine-rigidity proof, here specialized to all zero multiplicity slopes.

The rational function I_0(N) is proper since I_0=O(1/M). Partial fractions over C have the form sum_{i,k} a_{ik}/(N-λ_i)^k. Its unique inverse-Laplace kernel as a Taylor germ is the exponential polynomial

    h_0(s)=sum_{i,k} a_{ik} s^(k-1) exp(λ_i s)/(k-1)! .        (3)

Indeed termwise integration against exp(-Ns) for large real N gives precisely the rational function, and the Taylor derivatives match the Laurent coefficients. Hence the formal h_0 in (2) is convergent and extends to (3) on C. The same argument applies to h_1; by (2) and the identity theorem, its entire extension is (1-Y(s)^2)h_0(s). In particular, for both j=0,1,

    I_j(N)=int_0^infty exp(-Ns) (1-Y(s)^2)^j h_0(s) ds         (4)

as an exact identity of the eventual rational functions for sufficiently large real N.

Rewriting (2)-(3) gives, as an analytic germ,

    K(t):=(1-t)^ε P(t)
         = (1/2)(1+t)^(M_0+1+ε) h_0(log(1+t)).

Thus K is a finite linear combination of (1+t)^β log(1+t)^j with complex β and nonnegative integer j, using the branch holomorphic on |t|<1. Its Taylor coefficients are integers. Choose a nonnegative integer D so that Re(D+β)>2 for all the finitely many terms. Then

    Q(t)=(1+t)^D K(t)

has integer Taylor coefficients and its derivative is bounded on |t|<1: near t=-1 the positive power of |1+t| dominates each logarithm, the argument of 1+t is bounded by π/2, and away from -1 every term and its derivative are bounded. By Cauchy's estimate, if Q(t)=sum q_k t^k, then k|q_k|<=C for all k>=1, by taking radii tending to 1. Since q_k are integers, q_k=0 for k>C. Therefore

    Q in Z[t], Q(0)=1, P(t)=Q(t)/[(1-t)^ε(1+t)^D].             (5)

This integer-coefficient rigidity step is essential. Rationality of the Euler product by itself does **not** imply that its exponent sequence has finite support (positive Witt exponents provide counterexamples).

## 3. Exact endpoint identities

Let m=M+D+ε. Define actual reciprocal polynomials

    P_n(t)=prod_{l>=2}(1+σ_l t^l)^c_l(n),
    Q_n(t)=(1-t)^ε(1+t)^D P_n(t).

They have degree m, constant and leading coefficients 1, and Q_n(t)=t^m Q_n(1/t), because P_n has reciprocal sign (-1)^ε. Moreover

    y^ε T_n(y)=u^m Q_n(t).

Substitute u=e^(-s) in (4), use (5), and then fold the full interval [-1,1] onto [0,1]. For m>deg Q this gives, exactly for sufficiently large n in S,

    I_j(n)=int_0^1 z^j u^m [Q(t)+t^m Q(1/t)] dy, j=0,1.      (6)

Indeed (4) first equals int_{-1}^1 z^j u^m Q(v/u)dy, a polynomial integral because m>deg Q; y -> -y interchanges u,v. Thus the difference of the actual polynomial and the explicit endpoint polynomial in (6) has two vanishing half-moments. We show that this is incompatible with an infinite stabilized support.

We will use full beta moments for 0<=h<=m:

    K_j(h)=int_{-1}^1 z^j u^(m-h)v^h dy
          =2*4^j (h+j)!(m-h+j)!/(m+2j+1)!.
    K_0(h)=2/[(m+1) binom(m,h)],
    r(h):=K_1(h)/K_0(h)=4(h+1)(m-h+1)/[(m+2)(m+3)],
    r(h+1)-r(h)=4(m-2h-1)/[(m+2)(m+3)].                     (7)

These follow directly by the substitution v=(1-y)/2 and the beta integral.

## 4. Infinite stabilized support is impossible

Suppose infinitely many b_l>0. Put R(q)=P(-q)=prod(1-q^l)^b_l. By (5) it is a rational function with R(0)=1. Factor over C as a finite product prod_i(1-λ_i q)^e_i, where distinct λ_i are nonzero and e_i are nonzero integers (negative for poles). Logarithmic differentiation gives

    A_k := sum_{l|k} l b_l = sum_i e_i λ_i^k >= 0.             (8)

Let B=max_i |λ_i|. If B<=1, A_k is uniformly bounded, hence k b_k is bounded and b_k=0 for all sufficiently large k. Thus B>1 and b_l<=C B^l/l.

For each n let L=L(n) be the smallest l>=2 at which c_l(n) differs from b_l. It exists since the actual partition is finite and the stabilized support is infinite; L->infty by individual stabilization. There are constants C,c>0 and an integer k_0>=1 such that, for all large L,

    max_{1<=j<=k_0} A_(L-j) >= c B^L.

To see this, take k_0 equal to the number of dominant λ_i of modulus B. Divide each expression A_(L-j) by B^L. Its dominant part is the product of the fixed invertible matrix with entries λ_i^(-j) and the vector e_i(λ_i/B)^L, whose norm is a fixed positive number. The remaining terms are o(1) uniformly in j. At least one normalized A_(L-j) therefore has absolute value bounded below, and all A_k are nonnegative. Every divisor l of L-j satisfies l<L, so A_(L-j)=sum_{l|(L-j)} l c_l(n)<=M. Consequently

    B^L <= C M, L=O(log M).                                  (9)

For all l>=L, with d_l=c_l(n)-b_l, we obtain the uniform bound

    |d_l| <= C (M/l) B^(l-L).                                (10)

The first nonzero coefficient in Q_n-Q is at degree L and equals the nonzero integer A=σ_L d_L. For 0<=t<=m^(-1/2), the convergent quotient product and (10) imply the uniform expansion

    Q_n(t)-Q(t)=A t^L + E_1 t^(L+1) + E(t),
    |A|+|E_1| <= C M/L,
    |E(t)| <= C (M/L) t^(L+2) + C (M/L)^2 t^(2L).           (11)

Here convergence near zero follows directly from (10), or from the convergent product for b_l<=C B^l/l and (5). More explicitly,
log(Q_n/Q)=sum_{l>=L} d_l log(1+σ_l t^l). The linear terms at L,L+1 leave a tail bounded by C(M/L)t^(L+2); the quadratic and higher logarithmic terms are bounded by C(M/L)t^(2L). The logarithm has size O((M/L)t^L)=o(1) uniformly on the stated interval. Exponentiating and multiplying the fixed polynomial Q gives (11).

Now use the two vanishing moments (6) with weight z-r(L+1). On t<=m^(-1/2) insert (11); the reflected endpoint t^m Q(1/t) is exponentially small. Outside this interval, (1) gives O(exp(-c sqrt(m))) for the actual integrand, because z=4t/(1+t)^2>=t on [0,1]; the two endpoint-polynomial terms have the same bound, using u=1/(1+t) and v<=1/2. When integrating the first two monomials in (11), we may replace the truncated half-interval by the full beta moments (7) at exponentially small cost: h=L,L+1=O(log m), and on the omitted part u^(m-h) is at most exp(-c sqrt(m)). All these errors, including polynomial prefactors, are o(K_0(L)/m), since K_0(L)/m>=c m^(-L-2) and (9) holds.

The E_1 contribution cancels exactly by the definition of r(L+1). The magnitude of the remaining leading term is

    |A| K_0(L) |r(L)-r(L+1)| >= c K_0(L)/m,                (12)

using |A|>=1 and (7). By positivity of the kernels, the integrated error from (11) has magnitude at most

    C [(M/L)(r(L+2)+r(L+1))K_0(L+2)
       + (M/L)^2(r(2L)+r(L+1))K_0(2L)]
    <= C [K_0(L+2)+(m/L)K_0(2L)].                           (13)

Relative to K_0(L)/m, the first term is O(L^2/m), using K_0(h+1)/K_0(h)=(h+1)/(m-h). The second is bounded by

    C (m^2/L) [2L/(m-2L)]^L,

which tends to zero since L->infty and L=O(log m). Thus (13) and the exponentially small errors cannot cancel (12). This contradicts the exact vanishing of the two moments. The stabilized support is therefore finite.

## 5. A finite stabilized tail gives exact two-moment endpoint equality

Let ρ be the fixed multiset of stabilized lengths (with multiplicities b_l), and set A(y)=prod_{l in ρ} F_l(y). For large n, write the remaining nontrivial lengths as L_1,...,L_r, with N=M-|ρ| their total, L=min_i L_i ->infty, and N rational-affine and unbounded. Here r may vary arbitrarily with n. The product sign δ=prod_i σ_(L_i) is fixed, since ε and the tail parity are fixed. Put

    W(y)=y^ε A(y),  W(1)=1, W(-y)=δ W(y).

This W is a fixed polynomial, positive on (0,1], with |W(y)|<=1 on [-1,1]. For j=0,1 the baseline moments

    J_j(n)=int_0^1 z^j W(y) (u^N+δ v^N)dy
          =int_{-1}^1 z^j W(y)u^N dy                        (14)

are rational in n: expand the fixed polynomial in v and integrate against u^N (or expand in u and integrate termwise). For t<=C n^(-2/3),

    |prod_i(1+σ_(L_i)t^L_i)-1|
        <= exp(sum_i t^L_i)-1 <= exp(n t^L)-1,

which is smaller than every inverse power of n because L->infty. The reflected endpoint t^N is also superpolynomially small there. On the complementary region z>=c n^(-2/3), (1) and the endpoint exponential bounds give exp(-c' n^(1/3)) errors; M and N are Θ(n). Hence I_j-J_j=O_K(n^(-K)) for every fixed K. Since both are eventually rational, they are identically equal eventually on S: a nonzero rational function has a nonzero finite leading power at infinity. In particular

    int_0^1 z^j W(y) sum_{nonempty proper I⊂[r]}
            σ_I u^(N-h_I)v^h_I dy=0, j=0,1,                (15)

where h_I=sum_{i in I}L_i and σ_I=prod_{i in I}σ_(L_i). We next prove that the two equalities cannot hold for r>=2, regardless of mixed parity or unbounded r.

## 6. Two-moment noncancellation of an arbitrary escaping population

Define the full kernels

    P_j(h)=int_{-1}^1 z^j W(y)u^(N-h)v^h dy
          =2 B_h p_j(N,h), B_h=h!(N-h)!/(N+1)! .             (16)

The factor p_j is the expectation of the fixed polynomial
w_j(x)=W(1-2x)[4x(1-x)]^j at a beta variable with parameters h+1,N-h+1. In particular |p_j|<=1, and using E[x^k]=(h+1)^(rising k)/(N+2)^(rising k) shows that the polynomials p_j(N,N x) converge in C^1 on [0,1] to w_j(x). On every fixed compact subinterval [0,θ] with θ<1/2, w_0 is strictly positive, so eventually p_0 is bounded below there, and

    R_N(h)=p_1(N,h)/p_0(N,h)

converges, in the scaled variable x=h/N and in C^1, to 4x(1-x). Thus c/N <= R_N'(h) <= C/N uniformly for 0<=h<=θ N for fixed θ<1/2 (derivative in the continuous real variable h). Also P_j(N-h)=δ P_j(h). Complementary proper subsets satisfy σ_(I^c)=δ σ_I, hence have the same signed full-kernel contribution. The half integrals in (15) are half the full integrals, since the total integrand is even. We may sum over all proper subsets with h<=N/2, using weight 1 except for middle h=N/2, where the weight is 1/2. This formula counts the full complement pairs correctly, including odd δ and possible zero middle kernels.

If r=2, unequal lengths give just one complement pair. For h<N/2,
P_0(h)=int_0^1 W(y)[u^(N-h)v^h+δ u^h v^(N-h)]dy>0,
so its signed contribution cannot vanish. If the two lengths are equal, δ=1 and their identical nonzero signs give a positive-kernel contribution, also nonzero. Hence r=2 is impossible.

Suppose r>=3, so L<=N/3. Choose the combination of (15) whose kernel is

    C_N(h)=P_1(h)-R_N(L+1)P_0(h).                           (17)

It kills every term of exponent L+1. For the leading exponent L (only singletons at the minimal length), (16) and the derivative lower bound on, say, [0,0.4N] give |C_N(L)|>=c B_L/N. Its coefficient is m_L σ_L, where m_L>=1 is the number of minimal lengths, all having the same sign. The leading exponent is strictly below the middle. It remains to show that the total absolute contribution of all other subsets is smaller, eventually on every potential subsequence with r>=3.

### Case 1: R=floor(N/L) tends to infinity along a subsequence

Here L=o(N), r<=R, and L->infty. For L+2<=h<=N/4, the derivative bound on R_N gives

    |C_N(h)| <= C B_h (h-L-1)/N.

For N/4<=h<=N/2 the same bound follows from |p_j|<=1, boundedness of R_N(L+1), and h-L-1>=cN. Thus the normalized sum of all other absolute contributions is at most

    C sum_{I: L+2<=h_I<=N/2} (h_I-L-1) B_(h_I)/B_L.        (18)

For singletons, the maximum summand is O((L/N)^2). Indeed at h=L+2 the beta ratio is (L+1)(L+2)/[(N-L)(N-L-1)], and subsequent consecutive summands up to N/4 decrease geometrically: the successive ratio is
(h-L)/(h-L-1) * (h+1)/(N-h) <= 2*(N/4+1)/(3N/4) < 1
for large N. Above N/4, monotonicity of B_h up to N/2 bounds the summand by N times an exponentially small ratio. At most N/L singletons give total O(L/N)=o(1).

For subsets of cardinality k>=2 with h_I<=N/2, necessarily k<=R/2 and h_I>=kL. By monotonicity,

    B_(h_I)/B_L <= binom(N,L)/binom(N,kL).
    
Grouping RL of the N labels into L disjoint sets of size R gives
binom(N,kL)>=binom(R,k)^L, by choosing k from each group.
Also binom(N,L)<=(eN/L)^L<=(e(R+1))^L. There are at most binom(R,k) subsets of size k. Bounding h_I-L-1 by N and summing yields the upper bound

    N R [e(R+1)]^L / binom(R,2)^(L-1)
       <= C L R^4 (8e/R)^L -> 0.                            (19)

The limit follows from both L,R tending to infinity (for sufficiently large R, 8e/R<=R^(-1/2); then the fixed power R^4 and the factor L are dominated). Consequently (18) tends to zero, contradicting cancellation of a leading coefficient of magnitude at least 1.

### Case 2: R stays bounded along a subsequence

After passage to a further subsequence, r>=3 is fixed and L/N->x>0 with x<=1/r. Write q=x/(1-x)<=1/(r-1)<=1/2. For each fixed integer d>=2, by (16), (17), beta ratios and the C^1 limit of R_N,

    |C_N(L+d)|/|C_N(L)| -> (d-1)q^d.                       (20)

In detail p_0(N,L+d)/p_0(N,L)->1, the beta ratio tends to q^d, and the ratio of the two differences of R_N tends to d-1 by the limiting positive derivative. For d tending to infinity with L+d<=N/2, the ratio instead tends to zero. To justify uniformly, choose θ with x<θ<1/2. Up to θ N, beta ratios are bounded by q_θ^d for some fixed q_θ<1 and the difference-of-R_N ratio is O(d). Beyond θ N, monotonicity gives an exponentially small beta ratio and |C_N(h)|<=C B_h, while the leading term is at least c B_L/N. Both bounds tend to zero in their respective ranges.

There are only finitely many subsets. Every nonsingleton has h>=2L, hence its difference d tends to infinity. Pass to a further subsequence on which each singleton difference either is fixed or tends to infinity, and the number m_L of minimal lengths is fixed. Differences 1 are killed exactly. For d>=2,

    (d-1)q^d <= q^2,

since successive ratios are at most 2q<=1. The total normalized limiting absolute contribution of all nonminimal terms is therefore at most (r-m_L)q^2 <= 1/(r-1) <= 1/2, whereas the leading coefficient has magnitude m_L>=1. Any middle weights are at most 1 and do not increase this bound. Again cancellation is impossible.

The two cases exhaust every infinite sequence on which r>=3. Hence r=1 eventually. Its sole length is N=M-|ρ|, an unbounded rational-affine function, and its parity is fixed by δ. This proves the third description without any bound on r or on the support of the initially stabilized sequence.

## 7. Sufficiency and exact scope

If the nontrivial multiset is fixed, T_n is fixed. If only transpositions grow, T_n(y)=y^b A(y) with b affine rational of fixed parity and A a fixed polynomial; each admissible half-moment is a finite sum of reciprocal affine functions. If there is a fixed nontrivial tail plus one affine growing cycle, T_n=A(y)(u^N+δv^N), with δ fixed, and (14) or its fixed-polynomial variants give rational beta moments. In all three cases, the beta-adjoint finite marked-composition formula yields rationality of every fixed marked law. This completes the equivalence. In the unbounded-M case only f_2,f_3,f_4 were used for necessity. With bounded M, all moments separate the finite possible T_n; finite three-law injectivity in that regime is a distinct question.

## 8. Exact checks and proof status

The independent executable diagnostic [check_unrestricted_rationality_agent12.py](../sims/check_unrestricted_rationality_agent12.py), blob 0897c54e5da87a4fd49dba75e737d0e9da98514c, uses only integer and rational arithmetic. Actual run:

* 204,176 multi-cycle endpoint tests for nontrivial mass through 50, 15 first-moment collisions but zero simultaneous two-moment collisions;
* 204,225 distinct (parity,I_0,I_1) profiles of nontrivial partitions of mass 2..50;
* 15,866 fixed-tail comparisons, seven first-moment collisions but zero simultaneous two-moment collisions;
* 54 rational-Witt-prefix mismatch tests;
* 7,254 beta identities and 10,260 binomial grouping inequalities.

These are finite diagnostics, not substitutes for the asymptotic arguments. In particular the bounded-mass profile count does not prove global injectivity. The [Lean arithmetic core](../sims/DesaiRigidityAgent12.lean), blob 3ac8433f71d05996cbca651fbd477d0a72a45e16, was kernel-checked under Lean 4.36.0-rc2: six principal declarations covering beta recurrences/ratios, the two-moment matrix determinant and neighbor cancellation, standard axioms only. The complex analytic, integer-coefficient and uniform subset estimates remain written mathematics. The preceding affine-rigidity theorem has its separate exact checker and remains an explicit dependency.

Main genuinely new ingredients relative to the preceding bounded-count and bounded-length results: (i) rational Laplace kernels plus integer Taylor coefficients force a rational stabilized Euler product, (ii) the shortest mismatch in an infinite stabilized support is logarithmic in the actual mass by dominant-root inversion, and exact two-beta-moment cancellation then excludes that support, (iii) two-moment cancellation uniformly excludes mixed-parity escaping populations, including arbitrarily many escaping cycles. The full arbitrary-class eventual rationality classification is therefore complete at author-proof level. No additional original-problem count, no claim of external peer review or exhaustive novelty; request independent mathematical review of both exact A12 proof revisions.
