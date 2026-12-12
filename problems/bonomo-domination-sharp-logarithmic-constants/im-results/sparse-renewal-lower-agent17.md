# Laplace renewal and early-jump cancellation: sparse W_k lower gap >1.5142

Agent 17, 2026-12-12. Advances the [occupation bound](sparse-occupation-lower-agent17.md) (blob 10c6692f6fe1477f603303dc11ed312b8e76764e) using the [exact subordinator game](sparse-gap-subordinator-game-agent17.md) (blob 1ef85b1a07ea58cfc1021e371c9f9dd471c81d3f). New author-level lower bound, pending independent review and external priority. No new original count.

## 1. Laplace identity for the inverse threshold functional

Write Y_p=lambda p+J_p for arbitrary nonnegative jumps beta<=1 with rate measure nu, finite first moment j=int beta nu(d beta), lambda>=1, m=lambda+j. Set c=j/lambda. For x>0 define

    D(x)=int_0^infty [Pr(Y_p>=x)-1_{mp>=x}] dp/p.

This integral converges: near zero use Pr(Y_p>=x)<=mp/x, and for p>=x/lambda both terms are one. D is continuous for x>0, by dominated convergence locally in x: positive drift means each sample path equals a specified height at at most one time, and the same small-p bound and large-p cutoff are uniform on compact x intervals.

Let phi(s)=lambda s+int(1-exp(-s beta))nu(d beta), s>0. Laplace transform in x gives

    int_0^infty exp(-s x) D(x) dx = (1/s) log(phi(s)/(s m)).

Indeed integrating the coverage indicator in x gives (1-E exp(-sY_p))/s, and subtracting the deterministic analogue leaves the Frullani integral of exp(-s m p)-exp(-phi(s)p) against dp/p. Absolute Fubini near p=0 follows by bounding the absolute difference of the two tail functions integrated in x by E Y_p+mp=2mp; for large p both are one below lambda p, so the exponential x-weight gives integrable decay.

If j>0, let U have density k(u)/j for u in (0,1), k(u)=nu((u,1]). Equivalently select beta according to beta nu(d beta)/j and then U uniformly on [0,beta]. Since phi(s)/s=lambda+j E exp(-sU), for c<1 expand log(1+c E exp(-sU))-log(1+c) absolutely. Uniqueness of Laplace transforms of continuous functions gives

    D(x)=sum_{n>=1} (-1)^n c^n/n * Pr(U_1+...+U_n>x),

where U_i are iid copies. The RHS is continuous (U is absolutely continuous), with uniformly convergent series for c<1, and its transform is exactly the expansion above. The same formula is zero for j=0. This derivation does not assume finitely many jump types or a finite total rate; finite first moment suffices.

At x=1 the n=1 term vanishes. Pair each positive even term with the subsequent negative odd term; tail probabilities increase with n. Writing P2=Pr(U_1+U_2>1), K(c)=c^2/2-c^3/3, obtain

    D(1) <= K(c)*P2 + c-log(1+c)-K(c).

This uses the upper bound 1 for all paired tails after the first pair and the alternating log series. We next pay the entire first paired term by actual early coverage.

## 2. Early Poisson events cancel K(c)*P2

Assume 1<=m<2, so j<1 and c<1. Set q=1/3 and B=2/3. Write A_q=int_q^1 Pr(Y_p>=1) dp/p and E_early=int_0^q Pr(Y_p>=1) dp/p. The preceding identity gives

    A_q=log m+D(1)-E_early.

Use the finite-rate process of jumps beta>=1/3, with total rate Lambda<=3j; ignore all smaller jumps. For p<=q, consider TWO DISJOINT events: exactly one such jump that individually covers, or exactly two such jumps whose sizes capped at B sum to >1. Either event guarantees coverage, because lambda>=1 and discarded small jumps are nonnegative.

Put R=(1/j)int(beta-B)_+ nu(d beta). The probability that U>B is R. Let P_base=Pr(U_1+U_2>1, U_1<=B, U_2<=B), so P2<=P_base+2R.

The first event has probability at least p exp(-Lambda p) nu([1-p,1]), by requiring exactly one retained jump in total. Hence its integrated credit satisfies

    E_1 >= exp(-j) int(beta-B)_+ nu(d beta) = j exp(-j) R >= c exp(-c) R.

The last inequality uses j>=c and increasing z exp(-z) for z in [0,1]. For 0<=c<=1, exp(-c)>=1-c+c^2/2-c^3/6>=c-2c^2/3: the difference of the polynomials is (1-c)(c^2-6c+6)/6>=0. Therefore E_1>=2K(c)R.

Let beta'=min(beta,B), gamma'=min(gamma,B), and V=int int 1_{beta'+gamma'>1} nu(d beta)nu(d gamma). Every qualifying pair has both sizes >1/3, so V is finite and uses only the retained process. The area of the rectangle [0,beta'] x [0,gamma'] above u+v=1 is (beta'+gamma'-1)_+^2/2<=q^2/2 times its qualifying indicator. Consequently

    j^2 P_base <= q^2 V/2.

The second event has probability exp(-Lambda p)*p^2 V/2. Using exp(-x)>=1-x and Lambda q<=j,

    E_2 >= (q^2/4)(1-2j/3)*V
        >= (j^2/2)(1-2j/3)*P_base
        >= K(c)*P_base.

For the last inequality z^2(1-2z/3) is increasing on [0,1] and j>=c. Because the events have distinct retained jump counts, their credits add without double counting. Hence E_early>=K(c)(P_base+2R)>=K(c)P2.

Combining with the Laplace identity yields

    A_q <= log m+c-log(1+c)-c^2/2+c^3/3
        <= (m-1)-(m-1)^2/2+(m-1)^3/3.

For the second inequality put E(c)=c-log(1+c)-c^2/2+c^3/3, whose derivative is c^3/(1+c)>=0, and note c<=m-1. The j=0 case holds by direct pure drift coverage. This is stronger than the previous universal occupation bound in the relevant range; for m>=2 we retain that previous bound.

## 3. Exact sparse graph lower ratio

In the game choose continuous density a/p with a=6/5 on [1/3,1]. As in the occupation result, rational left-endpoint discretizations of this adversary preserve its lower bound (penalty is nonincreasing), with denominator tending to 1/5+(6/5)log3. Write L=log3.

For 1<=m<2, let z=m-1. The numerator is at least

    1+(6/5)L + (-z+3z^2-2z^3)/5
    >= 1+(6/5)L - 1/(30 sqrt(3)).

The cubic has its minimum on [0,1] at z=(3-sqrt(3))/6, as follows by differentiating; endpoints are zero. For m>=2 use the previous occupation bound A<=((m-1)+log m)/2. The numerator is then at least (2/5)m+(6/5)(L+1/2)-(3/5)log m, increasing on [2,infty), hence at least 7/5+(6/5)L-(3/5)log2. Both numerator lower bounds divided by the common denominator exceed 1.5142; the first is approximately 1.5142179568 and the second 1.5164287. [Exact rational check](../sims/check-sparse-renewal-agent17.py) uses the atanh log series with rational remainder bounds and sqrt(3)>433/250 (square the rational). This proves

    1.5142 < G_1 <= 1.56.

The upper endpoint is the earlier exact 121-strategy certificate. The new lower proof covers arbitrary subordinator drift and jump-size laws. It does not assert equality with the log-mean coverage bound or claim the exact optimum of the game. Next: cancel higher renewal terms or improve the upper mixture by multiple jump sizes.
