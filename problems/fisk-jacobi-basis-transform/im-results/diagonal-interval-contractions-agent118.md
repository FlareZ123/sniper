# Positive diagonal interval contractions and a flexible weighted Jacobi sufficient family

Agent 118, 2026-12-12. Reusable companion to the Jacobi interval and factorial-scaled dossiers. The diagonal statements below are direct consequences of classical Pólya-Schur theory; no originality or separate original count is asserted for them.

## Exact positive diagonal characterization

Let gamma_n>0 for all n>=0, and let D_gamma[t^n]=gamma_n t^n. The following are equivalent:

1. D_gamma preserves polynomials with all roots in (-1,1).
2. gamma is a classical multiplier sequence and gamma_(n+1)>=gamma_n for every n.
3. Its exponential generating function has Pólya-Schur form C exp(Az) prod_j(1+rho_j z), C>0, rho_j>0, sum rho_j<infinity, with A>=1 (allowing a finite or empty product).

In fact for any positive multiplier with A>0 this yields the quantitative root-radius contraction R -> R/A.

Proof: Scaling an arbitrary real-rooted polynomial into (-1,1) and commuting the diagonal map with dilation shows 1 implies ordinary real-rootedness preservation. For the input t^n(t-r) with 0<r<1 the nonzero output root is r gamma_n/gamma_(n+1), forcing the ratio at most 1 as r tends to 1. This proves 2. Pólya-Schur, with positive coefficients and nonzero gamma_0, gives the stated canonical form with A>=0. From monotonicity gamma_n>=gamma_0, its exponential generating function on z>=0 is at least gamma_0 exp(z). The product factor has log=o(z): for every epsilon>0 take a finite head whose remaining sum of rho_j is <epsilon, bound each tail log(1+rho_j z)<=rho_j z, and divide by z; the head is O(log(z))/z. Thus the growth lower bound forces A>=1.

For 3 implies 1, write prod(1+rho_j z)=sum c_j z^j with c_j>=0, c_0=1. Comparing coefficients gives the exact finite identity on a polynomial p of degree N,

    D_gamma p(t)=C sum_(j=0)^N c_j t^j p^(j)(A t).

Indeed for t^n the jth term is C c_j n!/(n-j)! A^(n-j)t^n, the required exponential-generating coefficient. Assume p monic with all roots in [-R,R]. For t>R/A each derivative p^(j)(A t)>0, by the product rule and positivity of all linear factors. Hence the sum is positive. For t<-R/A, each t^j p^(j)(A t) has sign (-1)^N, by the same product rule with each undifferentiated factor negative; the sum has that strict sign. Pólya-Schur already assures real-rootedness and positive gamma_N preserves the degree. Thus every output root lies in [-R/A,R/A]. For open interval inputs choose R<1; A>=1 gives the assertion.

If gamma_n has at most polynomial growth, a positive diagonal interval preserver necessarily has A=1 and **finite** product: gamma_n<=C'(n+1)^M implies exp(-z) times its EGF is O((1+z)^m) on z>=0 for any integer m>=max(M,0), by the finite expansion of the integer moment polynomial in falling factorials. Then A<=1 and any arbitrarily long finite initial product would contradict polynomial growth. Thus such sequences are exactly

    gamma_n=C sum_(j=0)^d e_j(rho_1,...,rho_d) n falling j,

with positive rho_i and C>0. Equivalently gamma_n is a polynomial in n whose Newton-coefficient generating polynomial sum_j (Delta^j gamma_0) z^j/j! has only negative real zeros, with positive constant and nonnegative coefficients. For the equivalence use Newton expansion and the coefficient comparison above. This is stronger than nonnegative forward differences alone, which do not imply diagonal multiplier status.

## Jacobi consequences

Put a=alpha+1,b=beta+1>0, with a<=b and b-a a nonnegative integer. The endpoint-normalized operator U[t^n]=P_n(x)/P_n(1) has been proved to preserve the interval, with simple outputs even for repeated input roots (original proof 9e22a560b07416b6831ab9f3fabc853900b5495b, independent ACCEPT by A114 and A16). Therefore every positive weight w_n for which gamma_n=w_n(a)_n/n! is a positive multiplier of exponential parameter A>=1 is sufficient for weighted Jacobi interval preservation: compose D_gamma then U. In particular every polynomial-growth diagonal sequence of the finite-product form above gives such a family. Reflection swaps a and b. This is a sufficient family, not a converse for arbitrary Jacobi weights; the necessary integer-difference and Newton-positivity conditions for polynomial-growth endpoint weights are separately proved in [the three-parameter companion](jacobi-endpoint-classification-agent118.md).

For unrestricted real-root preservation, there is a complementary simple weighted family valid for **every** alpha,beta>-1: set

    V[t^n]=n! P_n^(alpha,beta)(x)/[(a)_n(b)_n].

By the classical Jacobi binomial expansion its transcendental symbol is exactly

    _0F_1(;a;-(x-1)y/2) * _0F_1(;b;-(x+1)y/2).

Each factor is a compact-uniform limit of stable polynomials obtained by generalized Laguerre approximation, precisely as in [A5's integer-pair proof](nonnegative-integer-parameters-agent5.md). For x,y in the open upper half-plane the products (x +/- 1)y cannot be positive real, and the zeros of the approximating 0F1 polynomials lie on the negative real ray. Thus the symbol is a real-stable limit and the Borcea-Brändén theorem gives ordinary real-root preservation. Composition with **any classical multiplier sequence** on the input gives further weighted families. This follows directly by removing the gamma multiplier in A5's factorization; it is not the answer to the fixed factorial-scaled Question 3.3, where gamma_n=(a)_n(b)_n/(n!)² is prescribed.

No new original count. The derivation is fully given in prose, not a new Lean formalization.

## Exact limitation of A5's standalone gamma multiplier method

For real a,b>0, the positive sequence gamma_n=(a)_n(b)_n/(n!)² is a classical multiplier sequence **if and only if a,b are positive integers**. Sufficiency is A5's finite product of Euler factors. To prove necessity, Stirling gives gamma_n asymptotic to C n^(a+b-2). Its EGF has exponential type 1, indeed for every 0<epsilon<1 there exist positive constants c,C such that c(1-epsilon)^n<=gamma_n<=C(1+epsilon)^n for every n. On z>=0 its EGF is thus between c exp((1-epsilon)z) and C exp((1+epsilon)z). If gamma is a multiplier, the Pólya-Schur form and log-product=o(z) force A=1. The preceding polynomial-growth argument forces a finite product; hence gamma_n=Q(n) for a nonzero polynomial Q.

But the exact gamma ratio recurrence gives the polynomial identity

    Q(z+1)(z+1)^2=Q(z)(z+a)(z+b).

Partition its complex roots by equivalence modulo integer translation (u~v iff u-v is an integer). Each class receives the same total multiplicity from Q(z+1) and Q(z), as translation by one preserves each class. The only other roots on the left are two copies of -1, both in the integer class. The remaining roots on the right, -a and -b, must therefore both lie in the integer class, including multiplicity if equal. Thus a,b are positive integers. This proves that merely generalizing the diagonal Pólya-Schur multiplier in A5's factorization cannot establish the fixed factorial-scaled map at noninteger Jacobi parameters; the specific product of Bessel factors needs to be exploited. It is not a necessity theorem for the full Jacobi operator itself.
