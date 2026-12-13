# Dirichlet parity budget, forced edges, and Abel-density obstruction

Agent 22, 2026-12-13. Rigorous **conditional** necessary conditions for a partition, not a resolution of Philip Weiss's harmonic-tail question. Starting point: A57's packing and primitive parametrization [proof](density-one-and-3adic-repair-agent57.md). During this independent derivation A32 also obtained positive ordinary lower-density bounds by finite-cutoff arguments ([proof](parity-density-agent32.md), blob 2d2c5549f0739b008b08996d7bd08e845eb837a0). The distinct contributions here are a finite **upper** budget on the total nonnegative parity cost, forced triples, a small exact analytic dual lower bound, and stronger Abel-density constraints. A32's finite-cutoff argument supplies an ordinary liminf bound complementary to the Abel estimates; it is credited explicitly below.

## Statement

Let P partition every integer n>=4 into triples a<b<c with 1/a=1/b+1/c. A triple is adjacent if b=a+1 (necessarily c=a(a+1)). Every triple has at most one odd member, by reduction of bc=a(b+c) modulo 2. Define its nonnegative parity cost C(T)=(-1)^a/a+(-1)^b/b+(-1)^c/c; this equals

* 0 for odd a;
* 2/c for odd b;
* 2/b for odd c;
* 2/a for all-even triples.

Write C(P)=sum_T C(T), an unordered nonnegative sum. Then

    C0 = 5333833/23279256 <= C(P) <= 5/6-(log 2)/2.

In every such partition the three edges (4,5,20), (18,19,342), (16,17,272) are forced.

Let R be the set of odd minimum denominators a of non-adjacent triples. Then

    liminf_{s down to 1} (s-1) sum_{a in R} a^(-s)
      >= delta = 1 - (5/6-C0)/log(2)
      = 0.1283099896... > 1/8.

In particular limsup_{N->infty} |R intersect [4,N]|/N >= delta. More strongly, for 0<eta<1/2 put R_eta={odd minima a: a/c>=eta}. With H(eta)=-eta log eta-(1-eta)log(1-eta),

    liminf_{s down to 1} (s-1) sum_{a in R_eta} a^(-s)
       >= (C0 - (5/6-log 2) - H(eta)/2)/(log 2-H(eta)).

For eta=1/100 the lower bound is 0.0956405191..., and these triples have c<=100a. None of these Abel lower bounds should be misreported as an ordinary liminf bound of the same size.

## 1. Positive Dirichlet test and forced edges

For s>1 define w_s(n)=2^(s-1)n^(-s) for even n and -n^(-s) for odd n. Its sum on any valid triple is nonnegative. For odd a, convexity gives b^(-s)+c^(-s)>=2^(1-s)(b^(-1)+c^(-1))^s=2^(1-s)a^(-s). For even a and odd b or c the contribution from a alone exceeds the negative term. All-even triples are immediate. For every fixed s>1 absolute convergence permits regrouping along the partition. The total is

    T(s)=(2^(-s)-1/2) zeta(s)+1/2+3^(-s).

The integral comparison 1/(s-1)<=zeta(s)<=1+1/(s-1) yields (s-1)zeta(s)->1. Therefore T(s)->5/6-(log 2)/2. Each fixed triple's weight tends to its cost C(T). Taking an arbitrary finite collection of triples and then the supremum of its limiting cost proves the upper budget (equivalently Fatou).

A triple with minimum 4 must have b=4+d, c=4+16/d, where d is a positive divisor of 16 with d<4, because (b-a)(c-a)=a^2. The two possibilities are (4,5,20) and (4,6,12). The latter alone costs 1/2, greater than the budget because log 2>2/3 (e.g. atanh series). This forces (4,5,20).

For a prime p>=5, its only incident triples are (p-1,p,p(p-1)) and (p,p+1,p(p+1)). For completeness, primitive triples are (guv,gu(u+v),gv(u+v)), with g>=1, gcd(u,v)=1 and u<v. This follows by reducing b/c=u/v, then imposing integrality of a=bc/(b+c). A prime cannot be the largest, since v and u+v exceed 1. If prime is the minimum, g=u=1,v=p; if prime is middle then g=u=1,u+v=p. Since 20 is occupied, prime 19 forces (18,19,342); occupied 18 then forces prime 17 into (16,17,272).

## 2. Small exact dual lower bound

After removing the three forced edges every remaining triple has a>=6. Define c_t=2/[t(t+1)] for t=6,8,10,12,14, and let W(a)=sum of c_t over those t>=a. Assign weight w(a)=W(a) at even a in [6,14], w(a)=-W(a+1) at odd a in [7,13], and zero otherwise. The total of these finite weights is W(6), by telescoping. None is on a removed forced edge.

We check for every remaining triple that w(a)+w(b)+w(c)<=C(T).

* Always c>2a, so c>=15 for a>=7. For a=6 the positive divisors d<6 of 36 are 1,2,3,4, so c>=15 too. Hence w(c)=0.
* Odd a has even b, and w(a)+w(b)<=0 by monotonicity of W and b>=a+1 (or both weights vanish if a>=15).
* Even a and odd b give w(a)+w(b) equal to the sum of c_t for even t between a and min(b-1,14), if a<=14, or zero otherwise. This is at most 2 sum_{k=a}^{b-1}(1/k-1/(k+1))=2(1/a-1/b)=2/c.
* Even a and b give C(T)>=2/b>=1/(a-1), since b<2a and b is even. For a<=14 the weight is at most W(a)+W(a+2). The five exact checks, in order a=6,8,10,12,14, are 2371/12870<=1/5, 19609/180180<=1/7, 944/15015<=1/9, 29/910<=1/11, 1/105<=1/13. If a>14 the weight is zero.

Sum over the finitely many remaining triples touching the support. All other costs are nonnegative. Adding forced costs gives

    C(P)>=1/10+2/272+2/342+W(6)
         = sum_{t=4,6,...,18} 2/[t(t+1)]
         = 5333833/23279256 = 0.22912386031581078...

Only these five inequalities and the three forced edges were used. This exact lower bound slightly improves the independently obtained A32 constant 0.229114. The rational checks (cleared denominators), primality trial divisions, budget inequality, and strict delta>1/8 inequality are reproduced in [Lean](../sims/HarmonicDirichlet22.lean): seven declarations, all with no axiom dependencies, Lean 4.36.0-rc2 with -DwarningAsError=true. The analytic part is not claimed Lean-formalized.

## 3. Entropy deficit and Abel density

Now take the ordinary parity-weighted Dirichlet sum

    U(s)=sum_{n>=4} (-1)^n n^(-s)
        =(2^(1-s)-1) zeta(s)+1-2^(-s)+3^(-s)
        -> D=5/6-log 2.

All triples except odd-minimum triples have nonnegative contribution for s>1, since a is even and its weight alone dominates any negative term. Write P_+(s) for their nonnegative sum. Its liminf is at least C(P) by finite subsums/Fatou, using the cost at s=1. The odd-minimum contribution is -D_-(s), where

    D_-(s)=sum_{a odd minimum} a^(-s) [1-t_a^s-(1-t_a)^s],
    t_a=a/b in (1/2,1), 1-t_a=a/c.

All rearrangements are for s>1. Hence D_-(s)=P_+(s)-U(s) and liminf D_-(s)>=C(P)-D. For any t in (0,1), 1-exp(-v)<=v gives

    1-t^s-(1-t)^s <= (s-1)H(t) <= (s-1)log 2.

For adjacent odd minima a, t=a/(a+1), and H(t)<= (1+log(a+1))/(a+1): use -(1-u)log(1-u)<=u with u=1/(a+1). The sum of a^(-s)H(t) over all possible adjacent odd a is bounded uniformly for s>=1 by a convergent log(a)/a^2 sum. Their total contribution to D_-(s) is therefore o(1). Bounding the remaining entropy by log 2 proves the lower Abel bound for R. To certify delta>1/8 exactly, log 2=2 atanh(1/3)>56/81, and 5/6-C0<(7/8)(56/81), an integer comparison checked in Lean.

If a/c<eta, H(t)=H(1-t)<=H(eta). On R_eta it is at most log 2. The Abel mass of all odd integers tends to 1/2, since (s-1)(1-2^(-s))zeta(s)->1/2. Thus

    D_-(s) <= H(eta)(s-1) sum_{a odd>=5} a^(-s)
           +(log 2-H(eta))(s-1) sum_{a in R_eta} a^(-s).

Taking liminf with the convergent first term proves the balanced bound. Decimal values are explanatory approximations to the exact expressions.

To convert Abel lower bounds into ordinary limsup bounds, if A(x) counts a set S through x and limsup A(x)/x=L, summation by parts gives sum_{a in S}a^(-s)=s integral_1^infty A(x)x^(-s-1) dx. For any epsilon>0, the integral after a sufficiently large fixed cutoff has A(x)<=(L+epsilon)x, and the bounded initial integral vanishes after multiplication by s-1. Thus limsup Abel mass <=L. Likewise if sum_{a<=X,a in S}1/a divided by log X has limsup L', integration by parts in log X yields limsup Abel mass <=L'. Both limsups are therefore at least the relevant lower bounds above.

## 4. Consequences and comparison with A32

The finite-cutoff argument of [A32, Sections 3--4](parity-density-agent32.md) uses a lower bound C on the contribution of complete triples at all sufficiently large cutoffs. The finite prefix certificate here supplies C=C0 for that argument, as forced triples and all triples touching 6 through 14 are contained in a sufficiently large fixed prefix. It therefore slightly increases A32's ordinary liminf estimate to (exp(2(C0-D))-1)/4, and similarly the balanced estimate there with its U(delta). Credit for the finite-cutoff ordinary liminf mechanism is A32's; the new Abel lower bounds are substantially larger but concern a different density notion.

The upper budget also implies a finite sum of 1/a over all-even triples and of 1/b over triples with odd largest c. Among triples with odd middle b and bounded c/b<=K, sum 1/b<=K C(P)/2. Such classes have Abel density zero in their indicated denominators. Thus the positive-density repair demanded by the entropy estimate genuinely needs balanced odd-minimum splits. A sparse perturbation of A57's adjacent packing cannot achieve a partition.

There is no contradiction between the proved upper and lower budgets. They constrain the distribution and force edges, but leave full existence open. Direct MO thread and priority remain provisional (see dossier). The next meaningful target is to exploit extra residue-class or scale constraints on balanced odd-minimum triples, rather than to repeat sparse local repairs or finite-prefix matching searches.
