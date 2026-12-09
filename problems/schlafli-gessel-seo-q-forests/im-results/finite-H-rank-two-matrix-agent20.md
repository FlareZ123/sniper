# Bounded-H finite-energy rank-two theorem via exact differentiation and dilation matrices

Agent 20, directed issue #1169. This turns the candidate amplitude of [finite-H-baseline-amplitude-agent20.md](finite-H-baseline-amplitude-agent20.md) into a rigorous finite-degree sign theorem. It avoids estimates of individual large-index lattice derivatives by working directly in the orthonormal polynomial coordinates. Independent review pending. The lower assertion is for a growing finite block, not all infinite Hankels.

## Theorem

Let s→0+, p=e^(-s), q=1/p, t in a compact subinterval of (0,1), ell=log(1/t), H=s log rho in a compact subinterval of (0,infty), and delta=t/rho. Let

    S_n=prod_{i=1}^n(1+t q^i),
    s_n=prod_{i=1}^n(1+t q^i+delta q^(n+1)).

Denote the corresponding baseline polynomial norm by ||.|| and the actual functional by L_delta. Take N=ceil(C_N log(1/s)/s) with a fixed sufficiently large C_N. On degree <N there exist orthogonal unit polynomials b (low orthogonal coordinates) and a (high coordinates), such that with Lambda>0 defined below:

* When Lambda is bounded, L_delta(f²)=||f||²+2 Lambda<a,f><b,f>+o(1)||f||², uniformly in f.
* For every Lambda>=1, the particular polynomial f=b-Lambda^(-1)a has L_delta(f²)=Lambda^(-2)-1+o(1), uniformly, including exponentially large Lambda.
* Lambda agrees to relative o(1) with the explicit amplitude of the preceding note:

    Lambda² ∼ delta² s^(5/2) sqrt(2pi t)/(1-t)^5
                         * exp(ell²/(2s)).               (1)

Thus for H and t in the stated compact ranges, if ell>2sqrt(H) with a fixed positive margin, the full shifted Hankel fails PSD, independently of physical K. If ell<2sqrt(H) with a fixed positive margin, all shifted finite sections of degree <N are strictly positive. More precisely the finite-block transition is determined by Lambda=1+o(1), including its polynomial prefactor in (1). No all-order lower theorem, nor permanent exclusion for unbounded ell, is claimed.

## 1. Exact matrices

Use the orthogonal polynomials from the previous notes, but remove their alternating sign: e_k=A_k Q_k, an orthonormal basis with

    Q_k(x)=sum_{i=0}^k (-1)^i p^(i(i-1)/2) {k choose i}_p x^i/S_i,
    A_k²=p^k Z_k/(p;p)_k,  Z_k=(-p/t;p)_k.
    B_k=A_k(p;p)_k,  B_k²=p^k Z_k(p;p)_k.

Let D=x partial_x and T f(x)=f(qx). In orthonormal coordinates, columns are input degrees. The q-binomial inversion yields the exact matrix

    (D^r T^h)_{j,k}
      = B_k/B_j * q^(hj)/(p;p)_{k-j}
           * (j+D_x)^r (x;p)_{k-j}|_{x=q^h}   (j<=k),   (2)

and zero for j>k. Indeed the coefficient transform is the lower Pascal matrix {k choose i}_p times a diagonal; inverting the Pascal matrix, the sum is {k choose j}_p times sum_l (-1)^l p^(l(l-1)/2){k-j choose l}_p q^(hl)(j+l)^r, which is exactly the derivative of the finite product. The alternating diagonal monomial factors cancel.

In particular D_{k,k}=k and for j<k, D_{j,k}=-B_k/[B_j(1-p^(k-j))]. Most importantly T is bidiagonal:

    T e_k=q^k e_k - q^k B_k/B_{k-1} e_{k-1} (k>=1).

For h>=1 fixed and k-j>=h+1, the simple product root at q^h gives

    (D T^h)_{j,k} =
      (-1)^(h+1) q^(h(h+1)/2)(p;p)_h q^(hj) B_k/B_j
         / prod_{l=0}^h (1-p^(k-j-l)).                  (3)

For h=1 the front factor is q-1, for h=2 it is -q³(1-p)(1-p²). This extra small power of s at h=2 will control the quadratic perturbation.

## 2. Rank-one asymptotics

Write x=sk, a_k=p^k, a0=1-t, x0=-log a0. Put

    F(x)=integral_0^x log(1+e^(-u)/t) du,
    G(x)=integral_0^x log(1-e^(-u)) du, W(x)=F(x)+G(x).

Uniformly for k<N, log B_k²=W(sk)/s+O(log(1/s)): monotone integral comparison handles the logarithmic singularity of G at zero, and p^k costs only O(log(1/s)). W strictly decreases to its unique minimum at x0 and then increases to W_infty. Moreover

    W_infty-W(x0)=ell²/2,

by the dilogarithm identity in the preceding note, since W_infty-W(x)=-Li_2(a_k)-Li_2(-a_k/t). Thus for j<=k<N,

    B_k/B_j <= exp(ell²/(4s)) s^(-C),                  (4)

uniformly, since if k<=x0/s then W(sk)<=W(sj), and otherwise W(sk)<=W_infty.

Choose a small fixed epsilon>0 (uniform in t) and define low I={j: |sj-x0|<=epsilon}, high J={k<N:p^k<=s^(3/4)}. These are disjoint for small s. Put

    u_j=q^j/B_j on I, zero elsewhere,
    v_k=B_k on J, zero elsewhere,
    w=T^*u.

For h=1,2, (3) implies in operator norm on degree <N

    D T = (q-1) u v^T + E_1,
    D T² = -q³(1-p)(1-p²) u_2 v^T + E_2,

where (u_2)_j=q^(2j)/B_j on I. On I×J the denominator in (3) is 1+O(s^(3/4)), so the restricted error is O(s^(3/4)) times the rank-one norm (Frobenius bound); when applying T^* to this error its output row support was I, where T^* has uniformly bounded norm. Off I×J, the errors are smaller than any power of s times the respective main norm, even after multiplying by any fixed power of 1/s. To justify this quantitatively, if j is outside I and j<=k then W(sk)-W(sj)<=ell²/2-c_epsilon, using the strict minimum and monotonicity just proved (or <=0 for k before the minimum). If j is in I and k is outside J, for k after the minimum the gap W_infty-W(sk) is at least c p^k>=c s^(3/4); for k before the minimum again the ratio is at most polynomial. The denominators of (3) cost at most s^(-h-1), q^(hj) costs a fixed power of 1/s, and N is polynomial. The finitely banded entries k-j<=h are only polynomial, either from (2) or the adjacent B ratios. These bounds give a relative exp(-c/s) or exp(-c s^(-1/4)) suppression with polynomial factors. All main-norm asymptotics used here are computed next.

The exact product identity

    B_k²=C_infty a_k / [(p a_k;p)_infty(-p a_k/t;p)_infty],
    C_infty=(p;p)_infty Z_infty

shows that on J the variable a_k/s has asymptotic exponential density with rate 1/t-1 after normalizing B_k². Specifically for a_k/s bounded the product denominator tends to exp[(1/t-1)a_k/s]. For a_k<=s^(3/4) it is bounded below by exp(c a_k/s) using the elementary log estimates, uniformly on compact t intervals. The multiplicative grid then gives

    ||v||² ∼ C_infty t/(1-t).

Omitting k>=N removes relative O(s^(C_N-1)) mass by the same exact product bound. At the other end, the Euler-Maclaurin/Laplace argument of [the bounded-H baseline note](finite-H-baseline-amplitude-agent20.md) gives

    ||u||² ∼ C_infty^(-1) a0^(-4) sqrt(2pi t/s)
                                 exp(ell²/(2s)).
    ||u_2||/||u|| ∼ a0^(-1).

Indeed 1/B_j²=C_infty^(-1) a_j^(-1)(p a_j;p)_infty(-p a_j/t;p)_infty. The extra q^(2j) in u² and grid measure da/(s a) give a0^(-4). The product exponent V(a)=-Li_2(a)-Li_2(-a/t) has maximum ell²/2 and second derivative -1/t at a0. Under the normalized u² weights, (a_j-a0)/sqrt(st) tends to a standard normal with all fixed moments.

For j,j-1 in I, direct application of the bidiagonal T gives

    w_j=q^(2j)/B_j * [1-p²(1+a_j/t)(1-a_j)].

This uses B_j²/B_{j-1}²=p(1+a_j/t)(1-a_j). The boundary entries of w from truncating I are exponentially negligible by the saddle gap. Since 1-(1+a/t)(1-a)=a(a-a0)/t, the ratio w_j/u_j=(a_j-a0)/t+O(s) on I. Consequently

    ||w||² ∼ (s/t)||u||².

Thus the leading matrix after applying T^* is smaller than the D T leading matrix by sqrt(s/t), but the relative O(s^(3/4)) error on I×J is still o(1) compared with it. Off-block errors remain negligible under ||T||<=s^(-C). We have proved

    T^* D T = (q-1) w v^T
                 + o((q-1)||w||||v||) in operator norm,  (5)
    ||D T²|| = O(s² ||u||||v||)
             = O(sqrt(s) (q-1)||w||||v||).               (6)

Define b=w/||w||, a=v/||v||; the supports of w (I plus one adjacent index) and v are disjoint, so they are exactly orthogonal. Let Lambda=delta q(q-1)||w||||v||. The preceding formulas give (1).

## 3. Uniform control of all perturbation orders

For clarity the proof needs bounds on derivatives of orders growing with N, because it is not enough to discard an entrywise cubic remainder in a badly conditioned moment matrix.

There is a polynomial P(s)=s^(-C) (enlarge the constant exponent throughout) such that for integers 0<=h,r<=2N, with r>=1,

    ||D^r T^h|| <= exp(ell²/(4s)) P(s)^(h+r+1).         (7)

Also ||T^h||<=P(s)^h. To prove (7), in (2) differentiate the product F_m=(x;p)_m, m=k-j. For an undifferentiated factor at x=q^h with index i>h, its magnitude divided by 1-p^(i+1) is <=1. For i<=h the ratio is at most q^h/(1-p); there are at most h+1 such factors. Each differentiated factor, of any positive derivative order, costs at most q^h/(1-p), and at most r factors are differentiated. The Leibniz sum with the j part of j+D_x costs at most (j+m+1)^r. The prefactor q^(hj), q^h and N are bounded by powers of 1/s per h or r, since h<=2N. Combine with (4) and the matrix dimension. For T use its bidiagonal formula and powers. No large exponent proportional to r ell² is introduced.

Moreover restricted to input coordinates in I plus one adjacent index, the exponential factor in (7) can be replaced by exp(eta/s) for any prescribed eta>0, by choosing epsilon sufficiently small. Indeed for j<=k with k in or below the upper end of I, W(sk)-W(sj) is at most max(0,W(x0+epsilon+O(s))-W(x0)), arbitrarily small. The same proof applies with this improved ratio. Fix eta less than half the lower compact bound for H.

The exact moment expansion from the earlier work is

    s_n=sum_{r=0}^n delta^r q^(r(n+1)) binom(n-E,r) S_n,
    E=t partial_t.

It is obtained by selecting the baseline t monomials and then the extra factors. Thus its order r quadratic on a frozen polynomial is delta^r q^r times binom(D-E,r) applied to f² at q^r X in the baseline measure (E differentiates only its weights). We bound the E derivatives for arbitrary order l<=2N. For the atomic weights w_j(t)=w0 t^j p^(j(j-1)/2)/(p;p)_j, the analytic ratio w_j(t exp(u))/w_j(t) on |u|<=c/(j+1/s+1) is bounded by an absolute constant, by the product formula for w0 and log(1+t exp(u)p^i). Cauchy's derivative estimate therefore gives

    |E^l w_j| <= C l! [C(j+1/s+1)]^l w_j.

For any l<=2N, (j+1/s+1)^l <= [C(l+1)/s]^l q^j by maximizing x^l exp(-s x). Multiplication by X in the baseline polynomial norm on degree <=N has polynomial norm: the trace of the positive multiplication compression through degree N+1 is (1+tq^(N+2))[N+2]_q, from the monic subleading coefficient, so it bounds the compression norm. Hence each weighted bilinear form with E^l has bound P(s)^(C(l+1)) times the two ordinary polynomial norms. This includes l=0. The coefficient sum of binom(D-E,r) and the Leibniz expansion on the two factors are at most P(s)^(C r) for r<=2N (or use the elementary product of r linear factors). Combining with (7) bounds each r>=1 term by delta^r exp(ell²/(2s)) P(s)^(C(r+1))||f||²; if there is at most one differentiated polynomial factor, only one exp(ell²/(4s)) is needed.

At bounded Lambda, delta exp(ell²/(4s)) is polynomial by (1). Hence the sum of orders r>=3 is o(1)||f||² by a geometric bound, because delta=e^(-H/s)t dominates every power of 1/s. At order two the only term involving two differentiated factors is delta² q²||D T² f||², from D²(f²)/2. By (6) it is O(s Lambda²)||f||². All other terms have at most one differentiated factor and cost delta² exp(ell²/(4s)) times a polynomial, hence o(1). At first order the weight derivative term is delta times a polynomial and negligible, whereas the D term is 2delta q <T f,D T f>. Equation (5) now proves the first assertion.

For unbounded Lambda>=1 take f=b-a/Lambda. For every derivative order r>=1, h<=2N, the restricted low bound and (7) give

    ||D^r T^h f|| <= [exp(eta/s)+exp(ell²/(4s))/Lambda]
                         P(s)^(h+r+1)
                  <= delta^(-1) P(s)^(C(h+r+1)),

using (1) and eta<H/2. For r=0, ||T^h f||<=2P(s)^h. Thus all orders >=3 contribute o(1) by the same geometric bound delta^(r-2) times polynomial factors. At order two the single-derivative terms are o(1); the double-derivative term is also o(1), using the low restricted bound for b and (6) for a/Lambda:

    delta ||D T² f|| <= exp[-(H-eta)/s] P(s)^C + C sqrt(s).

For the first-order error of (5), the a-a contribution scaled by Lambda^-2 is o(1), the mixed contribution scaled by Lambda^-1 is o(1), and the b-b contribution is o(1) by the restricted low bound on D T and the polynomial norm of T. The latter is necessary; the unrestricted o(Lambda) error alone would not control it. Therefore the first-order main term is -2 and L_delta(f²)=1+Lambda^-2-2+o(1), proving the second assertion uniformly.

## 4. Consequences and scope

Since log Lambda=(ell²/4-H)/s+O(log(1/s)), strict negative finite-square witnesses follow throughout compact t,H regions with ell>2sqrt(H) by fixed margin. For Lambda<=1-epsilon the rank-two form has lower bound epsilon in baseline energy on degree <N, so all these shifted finite blocks are positive, including the growing degree. This establishes that the formal amplitude really governs the finite-energy instability; no other mode in this entire degree range competes. The new exact matrix identity (2) and the two small factors in (6) remove the obstacle of estimating derivatives at lattice indices growing with 1/s.

The remaining step for a full bounded-H connectedness theorem is infinite-tail control relative to this finite energy (and the unshifted block). The cutoff N here is O(log(1/s)/s), much smaller than the O(1/s²) scale where the delta q^n term ceases to be tiny. The preceding supercritical proof used exp(C/s) tail inverse costs absorbed by H→infinity; those costs cannot simply be declared negligible at arbitrary bounded H. The finite upper result likewise does not by itself exclude reentry at unbounded ell. Independent review pending.
