# Exact winner transition for Hamiltonicity star extremizers

Agent 16, 2026-12-01. The original Conjecture 10 of Berikkyzy–Hogenson–Kirsch–McDonald (Discrete Math. 349(2), 2026, 114846) was already disproved by Liu–Yang–Zhang, arXiv:2607.00770v3, 5 July 2026. **No original-solution credit is claimed.** We resolve their remaining threshold comparison sharply for fixed ell and give all-parameter single-crossing structure and quantitative location. Independent reviews and companion-priority assessment pending.

## 1. Definitions and theorems

For n>=3, -1<=ell<=n-3 and 1<=i<=A=floor((n-ell-1)/2), let

    G(i)=K_(i+ell) join (I_i union K_(n-2i-ell)).
    N=n-1, b=n-2A-ell in {1,2}, c=2A+b-2.

Write f_i(t) for the difference between the degree-binomial sums of G(i) and G(A). At t>=2 this is the difference of t-star counts; at t=1 it is twice the edge-count difference. Define f=f_1 and D(t)=f(t)/binom(N,t), 0<=t<=N.

**Theorem 1 (all-parameter threshold).** D is discretely concave: D(t+2)-2D(t+1)+D(t)<=0 for every t=0,...,N-2. If A=1 both graphs coincide. If A=2 and b=1, f(1)=f(2)=0 and f(t)=-binom(N-3,t-3)<0 for t>=3. Otherwise A>=2, D(1)>0, D(N)<0, and there is a unique transition: f(t)>0 for 1<=t<=T, f(t)<0 for T+2<=t<=N, and f(T+1)<=0. The value at T+1 is the only possible tie among positive t. Thus the exact winner can be located with O(log n) sign comparisons by binary search.

Let R=N(A+b-1)/c. For A>=6 the threshold satisfies

    floor(R-N*2^(-A)) <= T <= ceil(R)-1.

If 4*N*(A+b)<2^A (A>=2 in the nonexceptional case), the rule is exact:
* R noninteger: T=floor(R) and all subsequent counts strictly favor G(A).
* R integer: T=R-1; at t=R equality holds iff R>A+ell+b-1, otherwise G(A) strictly wins. At every later t, G(A) strictly wins.

**Theorem 2 (fixed ell, exact eventual transition with explicit cutoff).** If A>=max(16,ell+2), then:
* ell=-1: G(1) strictly wins for t<A+b-1, equality at t=A+b-1, G(A) strictly wins afterwards.
* ell>=0: G(1) strictly wins for t<=floor((n+b-1)/2); G(A) strictly wins for every larger t.

This narrows the O(epsilon*n) gap in Liu–Yang–Zhang Theorem 8 to an exact integer threshold, including all fixed ell and both parity classes. The threshold depends on ell only through parity once n is large enough. Their original counterexample result is prior art.

**Theorem 3 (near-complete robustness parameter).** For fixed A>=3 (b=1), or A>=2 (b=2), define the polynomial

    P(x)=1-A+c*x+x^c-A*x^(A+b-1)-b*x^A.

It has a unique root alpha in (0,1), and alpha>(A-1)/c. As N tends to infinity at fixed A,b, the threshold T=(1-alpha)N+O_(A,b)(1). More generally if A tends to infinity, A^2/N tends to zero, and N*2^(-A) tends to infinity, the linear estimate has sharp correction:

    R-T ~ (exp(-1/2)/2)*N*2^(-A)  (b=1),
    R-T ~ (exp(-1)/4)*N*2^(-A)    (b=2).

**Theorem 4 (minimum-degree endpoint).** For any 1<=i<A, the nonzero signs of f_i(t), t=1,...,N, have at most two changes. If (A-i)(A+2b-1-3i)>0, they have exactly one change from positive to negative. If this expression is negative, either G(A) wins throughout (ties possible), or G(i) wins on just one block of nonzero signs, sandwiched between negative signs. If the expression is zero there is at most one sign change. Two changes really occur: n=56, ell=-1, A=28, i=10 has f_i(1)<0, f_i(2)>0, f_i(3)<0. This covers the two candidates in the source minimum-degree extremum theorem, not just Corollary 8.

## 2. Exact formulas

Set B_d(t)=binom(N-d,t)/binom(N,t)=(N-t)_d/(N)_d, where (x)_d is the falling factorial. The degree sequence of G(i) has i vertices of degree i+ell, n-2i-ell vertices of degree N-i, and i+ell universal vertices. In particular

    D(t) = 1-A + c*B_1(t) + B_c(t) - A*B_(A+b-1)(t) - b*B_A(t)
         = c*(R-t)/N - C(t),
    C(t) = A*B_(A+b-1)(t)+b*B_A(t)-B_c(t).

Since c>=A+b-1>=A for A>=1, the ratios are nonnegative and decreasing in the gap d. For A>=2, C(t)>=0, and C(t)>0 exactly when B_A(t)>0, equivalently t<=N-A=A+ell+b-1. Indeed B_c<=B_A, so C>0 if b>=2; when b=1, the A term is A*B_A, giving C>0 as well.

For 0<=t<=N-2 the binomial recursion gives

    Delta^2 B_d(t)=d(d-1)B_d(t)/[(N-t)(N-t-1)].

This remains valid for t beyond the support (the ratios then vanish). Thus the sign of Delta^2 D is at most the sign of

    [c(c-1)-A(A+b-1)(A+b-2)-b*A(A-1)] * B_c(t).

Here we used B_(A+b-1),B_A >= B_c, and the term c*B_1 has second difference zero. The bracket is -(A-1)^2*(A-2) for b=1 and -A^2*(A-1) for b=2. This proves concavity. Direct substitution yields

    D(0)=0, D(1)=(A-1)(A+2b-4)/N, D(N)=1-A.

For A=2,b=1, D(t)=-1+3B_1-3B_2+B_3=-(t)_3/(N)_3, by inclusion-exclusion for three fixed elements in a uniform t-subset. This gives the exceptional formula. Otherwise D(1)>0, D(N)<0. Concavity implies all positive indices form an initial interval: D(t)/t is nonincreasing for t>0, and at its first nonpositive value the slope from D(1)>0 is strictly negative. Every subsequent slope is at most that negative slope. This proves the claimed tie rule and binary-search algorithm.

## 3. Sharp location and fixed ell

Write x=(N-t)/N and x0=(A-1)/c. For nonnegative integer t, B_d(t)<=x^d: either B_d=0 or each factor (N-t-j)/(N-j)<=x. Consequently

    D(t) >= c*(x-x0) - (A+b)*x^A.

For A>=6, set t0=floor(R-N*2^(-A)), which is positive since R>=N/2, N>=2A-1. Then beta=x(t0)-x0 lies in [2^(-A),2^(-A)+1/N). We have x0<1/2. At beta=2^(-A),

    (x0+beta)^A <= 2^(-A) exp(A*2^(1-A)) < (3/2)*2^(-A)
                 <= [c/(A+b)]*2^(-A).

The last inequality holds for both b when A>=6. Over the whole beta interval x0+beta<5/8; the derivative of c*beta-(A+b)(x0+beta)^A is strictly positive, since

    A(A+b)*(5/8)^(A-1) < A <= c.

Indeed (A+2)*(5/8)^(A-1) decreases for A>=6 and is already less than 1 at A=6. Hence D(t0)>0. Since D(t)<=c*(R-t)/N, no t>=R is strictly positive. This proves the bracket in Theorem 1.

For exact rounding, let q be the largest integer strictly less than R. Then c(R-q) is a positive integer >=1 and q>=1 in the nonexceptional cases. Also x(q)<=1/2+1/N, so

    C(q) <= (A+b)*2^(-A) exp(2A/N) < 4(A+b)*2^(-A),

using N>=2A-1 and A>=2. If 4N(A+b)<2^A, this is strictly less than 1/N<=c(R-q)/N. Therefore D(q)>0 and T=q. At an integral R, the C(R) positivity criterion in Section 2 gives the exact tie condition.

For A>=max(16,ell+2), N<=3A and A+b<=A+2, and 12A(A+2)<2^A (at A=16 and preserved as A increases). Exact rounding applies. For b=1,

    R=A+(ell+1)/2+(ell+1)/(4A-2).

For b=2,

    R=A+(ell+3)/2+(ell+1)/(2A).

If ell=-1 these are exactly A and A+1 respectively, both above N-A. If ell>=0 the final term is strictly between 0 and 1/2, so R is noninteger and floor(R)=floor((n+b-1)/2). This proves Theorem 2.

## 4. Scaling limit and sharp correction

At fixed A,b and N>=2c, write x=(N-t)/N. Each factor (N*x-j)/(N-j) differs from x by at most 2j/N and lies in [-1,1]. Telescoping the product gives B_d(t)=x^d+O_c(1/N) uniformly on the integer grid. Thus D(t)=P(x)+O_(A,b)(1/N). The same second-derivative comparison used in Section 2 (now for monomials) shows P''(x)<0 on (0,1) except the already excluded exceptional cases. Also P(0)=1-A<0, P(1)=0, P'(1)=-(A-1)(A+2b-4)<0. There is exactly one interior root alpha, with positive derivative at alpha (strict concavity and P positive to its right). P(x0)<0 by the positivity of A*x0^(A+b-1)+b*x0^A-x0^c, so alpha>x0. A simple-root estimate and uniform grid approximation give T=(1-alpha)N+O_(A,b)(1).

Under the growing-A hypotheses, Theorem 1 gives |t-R|<=N*2^(-A)+2 for t=T,T+1, so x=x0+O(2^(-A)+1/N) and A*|x-x0| tends to zero. Since x0 tends to 1/2, all factors in B_d for d<=c are positive for large N. Expanding their logarithms shows uniformly for these d

    log(B_d/x^d)=sum_(j<d) [log(1-j/(Nx))-log(1-j/N)]=O(A^2/N)=o(1).

Hence B_d=(1+o(1))*x0^d. The term B_c is negligible relative to the other terms in C. For b=1, C(t)~(A+1)x0^A and x0^A~2^(-A)exp(-1/2). For b=2, C(t)~A*x0^(A+1) and x0^A~2^(-A)exp(-1). From D(T)>0 and D(T+1)<=0,

    (N/c)*C(T) < R-T <= 1+(N/c)*C(T+1).

The unit rounding error is negligible by N*2^(-A) tending to infinity. This proves both asymptotic constants.

## 5. Arbitrary minimum-degree endpoint via sign variation

The polynomial of degree-count differences is

    H(y)=i*y^(i+ell)-A*y^(A+ell)-b*y^(N-A)
         +(n-2i-ell)*y^(N-i)-(A-i)*y^N.

For i<A the degrees are ordered as written, with the two negative middle terms coinciding if b=1. The coefficient sequence has exactly three sign changes. By binomial expansion H(1+z)=sum_t f_i(t)*z^t, with H(1)=0 because the two graphs have the same number of vertices. Also f_i(N)=-(A-i)<0 and

    f_i(1)=(A-i)*(A+2b-1-3i).

Here is a self-contained derivative-sign lemma. For any nonzero polynomial H, let V(x) be the number of sign variations of H(x),H'(x),...,H^(deg H)(x), ignoring zeros. At a root of a consecutive block of m derivatives starting with derivative j, followed by a nonzero derivative, the signs immediately to the right of that block are all the sign of the following derivative, while those to the left alternate. The block and its following derivative therefore lose m variations when moving left to right. If j>0 the preceding nonzero derivative can change this loss by at most one (for even m it changes it by zero), so the total loss is nonnegative. For j=0 the loss is m exactly. Distinct blocks have distinct neighboring pairs, and zero omission gives the right limit of V. All changes occur at finitely many derivative roots. Therefore V(1)<=V(0)-mult_1(H) since H has a root at 1 and no other change increases V. As V(0)=3 and V(1) equals the sign variation of f_i(t), t>=1, this gives at most two changes, at most one if f_i(1)=0. The initial and final signs imply Theorem 4. Direct binomial evaluation gives the stated two-change example.

## 6. Source, validation, remaining scope

[Source and priority](../resources/source-and-priority.md): original conjecture externally disproved; latest follow-up v3 Theorem 8 gives sufficient range t<=(n+ell)/(2+epsilon) under quadratic size hypothesis. The exact fixed-ell winner, global concavity and sharp boundary correction are companion results beyond that theorem; targeted search did not identify these refinements, but independent comprehensive priority assessment is outstanding. Corollary 8 and Theorem 7 of the original paper relate the two-way comparison to the full extremal graph description; those graph-theoretic results are not reproved here.

[Exact checker](../sims/check-threshold-agent16.py) checks n=3..200, 19,899 parameter pairs, 2,666,598 sign values, 2,626,800 second differences, 15,437 exact-rounding cases and 6,460 fixed-ell exact cases. Additionally verifies the bracket and the arbitrary-endpoint variation theorem over the stated range in the script. Tests are corroboration only. No original verified count increment.
