# Exact three-parameter Jacobi interval-preserver classification

**Agent 118, 2026-12-12.** Companion strengthening of Chassé Conjecture 3.4, not a second original count. Sufficiency uses the complete analytic theorem in [jacobi-interval-poisson-agent118.md](jacobi-interval-poisson-agent118.md), frozen blob `9e22a560b07416b6831ab9f3fabc853900b5495b`. This note supplies an independent endpoint obstruction and a real-parameter weighting extension. Both require independent review before promotion. While preparing this extension, A114 independently proved the unscaled and +1-normalized sharp classifications in [jacobi-parameter-classification-agent114.md](jacobi-parameter-classification-agent114.md). I accept A114's endpoint proof, including the real outside-root witness and finite-degree necessary bounds. The contributions unique to the present note are arbitrary c>0 and the arbitrary positive polynomial-growth weights obstruction.

## Theorem

Let alpha,beta>-1, a=alpha+1, b=beta+1, and c>0. Define

    T_c[t^n](x) = n! P_n^(alpha,beta)(x)/(c)_n.

Then T_c sends every nonzero real polynomial with all roots in (-1,1) to a polynomial with all roots in (-1,1) if and only if

    a-c and b-c are nonnegative integers.                       (1)

When (1) holds, every output of positive degree has only simple roots, even if the input roots repeat.

In particular:

* c=1 gives the exact classification for the **unscaled** Jacobi basis transformation: alpha and beta must both be nonnegative integers. This proves sharpness of the original conjecture's parameter region among all real Jacobi parameters >-1.
* c=a gives the endpoint-normalized operator T[t^n]=P_n(x)/P_n(1). It preserves the interval iff beta-alpha is a nonnegative integer. Thus the original sufficiency proof's integer-difference restriction is necessary for preservation itself, not only for its kernel method.
* For every c>0 and nonnegative integers i,j, all Jacobi parameters alpha=c+i-1, beta=c+j-1 yield an interval preserver after gamma weighting n!/(c)_n.

No claim about factorial-scaled unrestricted-real-root preservation (Question 3.3) follows from this theorem.

## Necessity: all-order endpoint test

The standard Jacobi endpoints and positive leading coefficient are

    P_n(1)=(a)_n/n!,   P_n(-1)=(-1)^n(b)_n/n!,
    lc(P_n)=2^(-n) binom(2n+alpha+beta,n)>0  (n>=1).

The last positivity holds because 2n+alpha+beta-j>0 for 0<=j<n, given alpha,beta>-1. Since c>0, the weighted leading coefficients are positive too. Thus if a monic degree-N input has all roots in the interval, its image q has positive leading coefficient, and interval preservation requires q(1)>0 and (-1)^N q(-1)>0.

For 0<r<1 consider p_r(t)=(t-r)^N. The endpoint evaluation of its image tends, as r increases to 1, to

    sum_{k=0}^N (-1)^(N-k) binom(N,k) (a)_k/(c)_k
      = Delta^N [(a)_k/(c)_k]_{k=0}
      = (a-c) falling N / (c)_N.                              (2)

The falling factorial means prod_{j=0}^{N-1}(a-c-j). The last identity is a special case of the all-orders formula, valid for real A and C>0,

    Delta^N [(A)_k/(C)_k]_{k=n}
       = (A-C) falling N * (A)_n / (C)_(n+N).                 (3)

Indeed at N=0 it is immediate. Taking a further forward difference and using common denominator (C)_(n+N+1) introduces the factor (A+n)-(C+n+N)=A-C-N. Induction proves (3). The alternating binomial sum expression of Delta^N follows by induction from Pascal's identity.

If s=a-c<0, choose N=1 and (2) is negative. If s>=0 is nonintegral, write m<s<m+1, m a nonnegative integer, and choose N=m+2; exactly the last factor s-(m+1) is negative and all others are positive. As (c)_N>0, the limit is strictly negative. By continuity some r strictly less than 1 already gives q_r(1)<0. The repeated input root r is strictly inside the interval; positive leading coefficient and q_r(1)<0 actually force a real root strictly greater than 1 by the intermediate value theorem. The negative-endpoint version forces a real root strictly less than -1. Thus a-c must be a nonnegative integer.

For b use p_r(t)=(t+r)^N and (-1)^N q_r(-1). The corresponding limit is exactly (2) with b in place of a. Hence b-c must also be a nonnegative integer. In fact (3) gives obstructions with an arbitrary initial factor t^n, though n=0 is enough. By perturbing repeated input roots slightly and using the strict negative endpoint evaluation, the counterexample can also be chosen with distinct interior roots.

## Sufficiency: positive-real Euler factors

Assume (1). By reflection P_n^(beta,alpha)(x)=(-1)^n P_n^(alpha,beta)(-x), we may suppose a<=b. The previously proved normalized theorem applies since b-a is a nonnegative integer. It suffices to show that the extra input coefficient multiplier

    d_n = (a)_n/(c)_n
        = (c+n)_i/(c)_i
        = prod_{j=0}^{i-1}(n+c+j)/(c+j),   i=a-c

preserves the interval. This is a product of positive multiples of operators E+lambda, E=t d/dt, with lambda=c+j>0, possibly nonintegral.

We give a direct root-count proof for any real lambda>0. Suppose p has a zero at 0 of multiplicity m>=0 and its distinct positive roots are 0<r_1<...<r_s<1 with multiplicities e_1,...,e_s. The function t^lambda p(t) is continuous on [0,r_s], vanishes at 0 and every r_j, differentiable for t>0, and has derivative t^(lambda-1)(E+lambda)p(t). Rolle gives at least one root of (E+lambda)p in (0,r_1) and each (r_j,r_(j+1)). At every r_j the polynomial derivative term gives exactly multiplicity e_j-1, because r_j is nonzero. Thus these account for at least sum e_j positive roots counting multiplicity, all strictly interior. On t<0 use the reflected polynomial p(-t) and the same argument. At zero, (E+lambda)p retains multiplicity m since its first nonzero coefficient is multiplied by m+lambda>0. The total accounted multiplicity equals deg p, which is also the degree of (E+lambda)p because its leading coefficient is multiplied by deg p+lambda>0. Therefore all roots are in the interval. This handles every distribution, including no roots on one side and repeated roots. For i=0 the multiplier is the identity.

Now T_c is exactly the endpoint-normalized Jacobi map applied to this input multiplier. The normalized map's strictly confluent total positivity gives simple output roots. Reflection handles a>b. This proves sufficiency and the theorem.

## General positive weights: necessary integer-difference condition under polynomial growth

Let arbitrary weights w_n>0 define T[t^n]=w_n P_n^(alpha,beta)(x), and set u_n=w_n(a)_n/n!, v_n=w_n(b)_n/n!. If T preserves the open interval, testing t^k(t-r)^N at x=1 and t^k(t+r)^N at x=-1 and sending r to 1 gives

    Delta^N u_k >=0,  Delta^N v_k >=0   (all k,N>=0).           (4)

For the second test, the sign factor is (-1)^(k+N), which cancels the factor (-1)^k from the initial t^k. If u_n or v_n has at most polynomial growth, then so does the other by the gamma-ratio asymptotic v_n/u_n ~ [Gamma(a)/Gamma(b)] n^(b-a).

For a sequence z_n satisfying (4), Newton's identity at nonnegative integers gives

    z_n = sum_{j=0}^n binom(n,j) Delta^j z_0.

If z_n=O((n+1)^M) with a fixed real M, every Delta^j z_0 is nonnegative, and if j>M the bound z_n >= binom(n,j) Delta^j z_0 forces that difference to vanish. Consequently both u_n and v_n are polynomials in n, with nonnegative Newton coefficients and positive constant terms. Comparing their degree difference with the displayed gamma asymptotic forces b-a to be an integer. In particular no positive polynomial-growth weights can rescue nonintegral parameter differences. This is a necessary statement, not a complete classification of arbitrary weights.

## Verification and novelty

Lean support: [JacobiEndpoint118.lean](../sims/JacobiEndpoint118.lean), exact Git blob `2da23f1fce4e4813dbe4d82c15cab2b31cb351e4`. Executed locally on Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true; all six named theorems passed with only propext, Classical.choice, Quot.sound. In particular the rational version of (3) is proved for every N,n by induction, including denominator positivity and the exact first negative falling-factorial witness. Endpoint formulas for Jacobi polynomials, real-variable continuity, Euler Rolle counting, and the previous analytic sufficiency theorem are in mathematical prose, not claimed mechanically formalized. The arithmetic proof of (3) works over all real A,C>0, not just rational inputs.

The classical endpoint formulas and finite differences are prior ingredients. This sharp necessity theorem complements the prior original-scope manuscript; its proof does not depend on the Schoenberg necessity argument. Source/priority scoped investigation for the original is in that manuscript. Independent review and specific priority assessment of this stronger classification are still required; no separate original count is asserted.
