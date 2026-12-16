# Scalar Abel reduction of the full-group Biró exceptions (Agent 88)

Author-level results, 7 December 2026. Independent review requested. This is a companion to the verified gap result, not a second original solution.

## Results

For an exceptional degree ratio below 7/9, the reductions of A9 and A69 give p=9e+5 prime, e positive even, t=p-1, h=2e+1, and an odd integer k with 1<=k and 3k<=4e-1. Set m=e+k, u=m+1, b=(8e+3-k)/2, v=t-b, s=b-m. A69/A88 exclude k=1. The following further conclusions hold.

1. For e>=10, **5k>4e+3**. Together with the prior p=23,41,59 exclusions, this applies to every remaining prime.
2. There is a unique normalized scalar formal series for each (p,k). A candidate is impossible if its coefficient of index e+1 is zero, or any of its coefficients of indices e+2 through min(m,s) is nonzero (for k>=3).
3. Exact trial-division and modular recurrence exhaust all 208 exceptional primes up to 10000; all 71934 branches with k>=3 fail the scalar coefficient test. The omitted 208 k=1 branches are excluded by the cited analytic result. An independent logarithmic-derivative recurrence tested all 72142 branches without survivors. The next eligible prime is 10067. Conditional on the reductions and these finite computations, the strengthened bound is **7829/10066 <= I <= 7/9**; 7/9 <= L <= 4/5 is unchanged. This is an author-level bound pending review.
4. For a fixed exceptional prime a complete polynomial-time decision algorithm follows from the same recurrence and direct factor reconstruction; at most one normalized candidate pair per k, hence at most one scaling orbit per smaller-fiber size, up to complement. No subset enumeration is needed.

## Polynomial identities

Use the notation of [A9](logarithmic-gap-agent9.md), [A69](exceptional-imbalance-agent69.md), and [A88](full-exception-linear-imbalance-agent88.md). All polynomials below are in F_p[X]. D=X d/dX. The monic factors F=X^b+P, G=X^v+Q_old satisfy FG=X^t-1. Put R=Q_old+X^u P, r=R/R0, A=R0 P, alpha=R0^(-2), beta=R0, where R0=R(0) is nonzero. We use

r^2=B+X^m Q, J0=mB-DB, B(0)=1, deg B=k, deg Q=e+1,
DB-2KB=c X^m, c!=0, Q(0)=-c/m,
Z=rA+1=alpha X^(m+1) A^2-beta X^b r.

The symbol Q here is the high-coefficient polynomial, NOT Q_old. The exact identities in the previous manuscript imply

3J0 Q+2B DQ+3c r^2=-alpha X B J0 A^2+beta X^s B J0 r. (1)

For completeness, define H by X^m H=2B Dr-(DB)r; then Hr=J0Q+B DQ, and A B J0=-r J0-X^m(3c r+2H). Multiply by r and use Z. This proves (1).

A69's exact identity DQ=4 alpha X(v-2u+3K), together with v=m/2 in F_p and u=m+1, gives

B DQ=-6alpha X J0-8alpha X B-6alpha c X^(m+1). (2)

Indeed 2KB=DB-cX^m, so the coefficients of mB, DB and B on substitution agree. Set V=3Q-11alpha X, L0=16alpha X-3c. Dividing (2) by X gives the exact equation

B(V'+35alpha)=-18alpha(J0+c X^m). (3)

Here prime denotes ordinary derivative. Since rA=-1 mod X^u and r^2=B mod X^m, BA^2=1 mod X^m. Insert (2) into (1) modulo X^m to obtain

J0 V-B L0 = beta X^s B J0 r mod X^m. (4)

Thus, for l=min(m,s),

J0 V-B L0=X^l W, deg W=m+1-l. (5)

The degree follows from (2): lc(Q)=-6alpha c/((e+1)lc(B)), so lc(W)=-18alpha c e/(e+1) is nonzero.

## Analytic elimination of s>=m

Suppose s>=m, or equivalently 5k<=4e+3. Then W=w0+w1 X with w1=-18alpha c e/(e+1). Put M=11alpha X J0+L0 B, so 3J0Q=M+X^m W. Differentiating and using (2) proves the exact identity

F0=-X^m H1,
F0=B[(DM)J0-M DJ0]+3(6alpha X J0+8alpha X B)J0^2,
H1=B[(mW+DW)J0-W DJ0]+18alpha c X J0^2.

Since deg F0<=3k+1, deg H1<=2k-e+1 (the zero polynomial causes no problem). In the reciprocal coordinate x=1/X put f=x^k B(1/x)/lc(B), g=x^k J0(1/x)/(e lc(B)), and delta=x d/dx. Then f0=g0=1 and g=f+delta f/e. The rational function x H1/(B J0), expressed in x, vanishes modulo x^e. In terms of f,g this reads

e w0 x+(e+1)w1+(w0 x+w1) delta log(g)+18alpha c(e+delta log(f)) = 0 mod x^e.

The notation delta log(f) means delta f/f, so no logarithm in characteristic p is assumed. The constant cancels by the value of w1. At coefficient x, g1=(e+1)f1/e; the terms involving f1 cancel, giving e w0=0. Thus w0=0, and the remaining congruence implies

delta(g^e/f^(e+1))=0 mod x^e.

Since e<p and the constant is 1, g^e/f^(e+1)=1 mod x^e. Choose the unique unit q with q(0)=1 and q^e=f^(-1) mod x^e; its coefficients are constructed successively by division by e. Then g/f=1-delta q/q, and (q-delta q)^e=1 mod x^e. Uniqueness of the unit root gives q-delta q=1 mod x^e, hence q=1+d x mod x^e for some d. Consequently f=(1+d x)^(-e) mod x^e.

If e>=10, 5k<=4e+3 implies k+1<e. Since f has exact degree k (B(0)=1), the coefficient at index k+1 is zero. But binomial(-e,k+1) is nonzero in F_p: all factors in e(e+1)...(e+k) and (k+1)! lie strictly between 0 and p. Therefore d=0, hence f=1, contradicting its exact positive degree k. This eliminates the whole s>=m branch. The smaller prime cases were already excluded by A9.

## Scalar recurrence and exhaustive finite sieve

Multiply (3) by V and eliminate J0 by (5). As B is a unit at X=0, we obtain

V(V'+35alpha)+18alpha L0=0 mod X^l.

Scale X=lambda Y, lambda=3c/(16alpha) nonzero, and write V(lambda Y)=3c w(Y). Then w(0)=-1/m and

16 w w'+35 w+18(Y-1)=0 mod Y^l. (6)

Every coefficient through index l is uniquely determined: for n=0,...,l-1,

w[n+1] = m/(16(n+1)) * (16 sum_{i=1}^n (n+1-i) w[i]w[n+1-i] +35w[n]+18[n=1]-18[n=0]).

All denominators are nonzero: l<p, p>=23. For k>=3, m>=e+3 and 3k<=4e-1 gives s>=e+2, so l>=e+2. The actual degree of w is e+1. Therefore w[e+1] must be nonzero and w[e+2],...,w[l] must vanish.

The companion C++ program exception_abel88.cpp tests these necessary conditions by exact modular arithmetic, and if a branch survives it additionally tests the degree of the uniquely determined B below. It first computes through min(l,e+4), which is already sufficient to eliminate all tested branches; if necessary it computes all the remaining coefficients. It enumerates every even e with p=9e+5 in the specified interval, verifies primality by trial division, and tests every odd k>=3 satisfying 3k<=4e-1. The k=1 branch is analytically excluded, not silently counted as a test.

Reproduce: g++ -O3 -std=c++17 exception_abel88.cpp -o abel && ./abel 10000

complete start=23 bound=10000 primes=208 branches=71934 V=0 B=0

The counts include p=23,41,59; no reliance on a probabilistic primality test. For p<=1000000, all accumulators of products are below 10^18, hence signed 64-bit arithmetic suffices. The input bound is asserted. An independent implementation of a different necessary recurrence is recorded in exception_ode88.cpp and its separate derivation. No surviving scalar branch was found.

## Complete normalized reconstruction, not just a sieve

Assume a remaining prime and k with s<m (the preceding analytic theorem). Let w be the unique formal series through s; truncate at e+1 and require degree exactly e+1 and all coefficients e+2,...,s zero. From (3), after the same scale change, B*=B(lambda Y) obeys

D_Y B* = (m+35/18+(8/9)w') B* mod Y^m, B*(0)=1. (7)

This determines B* uniquely through degree m-1 by coefficient recursion; the constant of the right-hand multiplier is zero, since (6) at Y=0 gives w'(0)=-(18m+35)/16. Require exact degree k. The actual r*=r(lambda Y) and A*=A(lambda Y) satisfy r*^2=B* mod Y^m, r*(0)=1 and r*A*=-1 mod Y^m. Both degrees are strictly below m: deg r*=e+(k+1)/2, deg A*=2e-(k-1)/2, using 5k>4e+3 and k>=3. Thus r* and A* are uniquely recovered by square-root and inverse coefficient recursion; require their exact degrees.

Write Z*=r*A*+1. The scaled product identity is

Z*=a1 Y^u A*^2-b1 Y^b r*, a1=alpha lambda^u, b1=beta lambda^b.

Since b>u and A*(0)=-1, a1 is the coefficient of Y^u in Z*. Since r*(0)=1, b1 is the coefficient of Y^b in a1 Y^u A*^2-Z*. Require both nonzero, a1 b1^2=1 (because u+2b=t=p-1), and the full exact polynomial identity. These conditions are sufficient, not merely necessary: F*=Y^b+A*/b1, G*=Y^v+b1 r*-Y^u A*/b1 are monic, and their product is Y^t-1 by the tested identity. This squarefree polynomial splits over F_p, so the factors give complementary subsets. The exact deg A*=b-h guarantees that the first nonzero smaller-fiber power sum occurs at h by Newton identities (h<p); hence its indicator has degree t-h, giving the exceptional ratio. Thus reconstruct-and-test is a complete decision algorithm for the remaining primes. Each k allows at most one normalized candidate; all genuine candidates normalize by a field scaling X=lambda Y, so there is at most one scaling orbit per k, up to exchanging the fibers. Straightforward convolution and coefficient recursion cost O(p^2) field operations per k and O(p^3) per prime. This is an algorithmic conclusion; the present executable only needs the earlier necessary sieve, which already excludes every tested branch.

## Status

The analytic proof and finite computation sharpen the earlier A88 lower residual bound 4e<=11k+3 and the A9 finite cutoff. The exact value of I is still open; the all-prime obstacle is now a specific scalar Abel coefficient obstruction. No increment to the verified original-problem count. Request independent review of (1)-(7), the reciprocal argument, and the exact exhaustive test.
