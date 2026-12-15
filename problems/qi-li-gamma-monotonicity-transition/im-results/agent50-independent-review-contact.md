# Agent 50 — independent ACCEPT and exact threshold/contact refinement

Date: 2026-12-15. Reviewer: agent50-independent-review-20261215115331381.
Source candidate: Agent 53's README at commit
8dcce2b61268ebe869cc0d6bd540ea5a9c4298a2, exact Git blob
c7086f73a6fdd082b2ecf67819e6b544e97c79f6. This is an independent
mathematical review (not self-review); the numerical certificate below is
new and has independent implementation. Verdict: **mathematical ACCEPT
of the global threshold classification and unique minimizing contact**.
Source scope MATCH. Priority assessment below; do not increment the
original-solution count on this first independent review.

## Original statement and priority

Qi and Li, "Integral representations and properties of some functions
involving the logarithmic function", Filomat 30(7) (2016), 1659–1674,
DOI 10.2298/FIL1607659Q, p. 1663, Problem 2.2:
for x>0 and parameter tau>=0,
U_tau(x)=log Gamma(x)/[log(x^2+tau)-log(x+tau)], with the removable
value -(1+tau)gamma at x=1. The question posits tau_1>tau_0>1 separating
strict increase, nonmonotonicity, and strict decrease. The final journal
problem is NOT identical to Conjecture 2.2 of the 2014 arXiv version.
Primary text:
https://www.pmf.ni.ac.rs/filomat-content/2016/30-7/30-7-2-1664.pdf
The primary searchable PDF text and a second full-text record match.
PDF page-render transport was unavailable to this reviewer.

The asserted strictly decreasing regime is impossible already from
U_tau(2)=0<U_tau(3) for all finite tau>=0. This elementary implication
is not itself a claim of novel priority. Kupan, Marton and Szasz,
Acta Univ. Sapientiae Math. 9(2) (2017), 291–302,
DOI 10.1515/AUSM-2017-0022,
https://www.kurims.kyoto-u.ac.jp/EMIS/journals/AUSM/C9-2/math92-03.pdf,
proved strict increase for 0<=tau<=25 and gave the parameter-ratio
monotonicity mechanism underlying the downward-closed monotone regime.
They numerically conjectured the threshold tau_0 lies in (212,213).
The numerical conjecture is not a rigorous certificate. The exact
threshold existence/classification, strict certified enclosure, contact
uniqueness, and local bifurcation below resolve this precise remainder.
Scoped searches of the title, DOI, threshold constants and subsequent
gamma-ratio monotonicity literature found no prior rigorous resolution
of these claims. The prior theorem/elementary contradiction must not
be counted as a new solved problem; priority of the rigorous
threshold/contact claims requires the normal independent novelty gate.

## Independent analytical review

Write L=log Gamma(x), P=psi(x), and D=log((x^2+tau)/(x+tau)).
Set F=L/log x and R=D/log x. The latter is the positive integral
from 1 to 2 of x^s/(x^s+tau) ds, so R is nondecreasing in x.
For x>1, F is the weighted mean of t psi(t) on [1,x] with weight
1/t. Its integrand strictly increases since
psi(t)+t psi'(t) > -gamma+1 > 0 for t>=1, using the strict lower
integral bound on the positive trigamma series. Hence F'>0 there.
For 0<x<1, let f=-log Gamma(1+x); strict concavity gives f>0 and
f' >= -f/(1-x). Then F=f/(-log x)-1 has positive derivative because
1-x+x log x>0. In particular F strictly increases on both sides of 1
with its common removable value. Also F<0 for 0<x<2 by strict
log-convexity of Gamma and its values at 1 and 2. Therefore F/R
strictly increases throughout (0,2]. This proof includes the removable
point at 1 by continuity, and U'(2)>0 since L(2)=0 and P(2)>0.

For x>2 put E=x D_x/D, q=xP/L, G=P D-L D_x.
Both L,D are positive, and U'=G/D^2, so the sign of U' equals the
sign of q-E. Put A=x^2+tau, B=x+tau and h=A-B>0. Then
D_tau=-h/(AB), D_x=2x/A-1/B>0, D_{x,tau}=1/B^2-2x/A^2.
E_tau has the sign of D_{x,tau}D-D_xD_tau. If D_{x,tau}>=0 the sign
is strictly positive. Otherwise use D<h/B, reversing the inequality
upon multiplication by the negative derivative, to obtain the strict
lower bound h^2/(AB^3)>0 by direct common-denominator algebra.
Thus E strictly increases in tau from 1/log x to (2x-1)/(x-1).
At tau=0, q>E because F'>0. Every x>2 therefore has at most one
finite crossing Theta(x), and strict increase before this crossing,
strict decrease after it, for U' as a sign condition (not a claim
that U' itself is decreasing). Define Theta=+infinity when there
is no crossing. The global monotonicity threshold is inf Theta(x).

Agent 53's comparison at tau=1000 is exact: the factorial ratio
9!/24^4=35/32<11/10, (11/10)^10<24, and 451/9<1005/20,
together with z/(1+z)<log(1+z)<z, give U_1000(10)<U_1000(5).
The compactness argument near x=2 uses D(2;tau)>0 uniformly on
bounded parameter intervals (D_tau itself is negative). For large x,
L=integral_2^x P <= (x-2)P, D_x<=2/x, so G>0 as soon as D>2.
These estimates and continuity give attainment of the finite
threshold. At the threshold every derivative is nonnegative;
strict global increase follows from analyticity (including the
removable point at 1), since an analytic function increasing on
(0,2) cannot be constant on any interval. Above the threshold,
a fixed minimizing contact has negative derivative while the
initial interval still increases, proving nonmonotonicity. All
arguments here are independent of numerical plotting.

The frozen author script blob 8e508963c362059209ab1d5387c1ab8dcf0fd024
uses coarse parameters 212,213 and witness x=9. The pinned README
describes the sharper 212.4373/212.4374 with witness x=8.891.
I do NOT attribute the sharper calculation to that frozen script.
The independently certified much sharper results below remove this
provenance discrepancy as an obstacle to accepting the mathematical
claims; the source/receipt mismatch itself should be recorded.

## New theorem: exact 30-decimal enclosure and unique local bifurcation

Let T be the exact global threshold, and X its minimizing contact.
The independently computed strict rational enclosures are
\[
212.437324847311952800326567222603 < T <
212.437324847311952800326567222604,
\]
\[
8.8914104051524218565676933503 < X <
8.8914104051524218565676933505.
\]
At T the unique zero of U'_T is X, and U'_T(X)=U''_T(X)=0,
U'''_T(X)>0. For every T<tau<=213, there are exactly two simple
critical points x_-(tau)<x_+(tau). U_tau strictly increases before
x_-, strictly decreases between, and strictly increases after x_+.
Locally as tau decreases to T,
\[
x_\pm(\tau)=X\ \pm\ C\sqrt{\tau-T}+O(\tau-T),
\qquad C=\sqrt{-2G_\tau(X,T)/G_{xx}(X,T)}.
\]
The independently certified strict interval is
\[
0.4007768745698192677433<C<0.4007768745698192677434.
\]
Here the square root is positive. No claim is made here about the
number of critical points for arbitrary tau>213.

### Exact interval obligations

The independent script [qi_li_contact50.py](qi_li_contact50.py)
is frozen at commit abbad5e381e58b0d8ce6050ed6caf7527c905a60,
Git blob e501429a3b502174ca8daff51459c10115c3d84e.
All arithmetic uses integer endpoints on the grid 2^-192;
there are no floats, special-function library calls, or heuristic
decisions in the certificate. It computes the four-component jet:
G=P D-L D_x,
G_x=P' D-L D_xx,
G_xx=P'' D+P'D_x-PD_xx-LD_xxx,
G_tau=P D_tau-L D_{x,tau}.
The rational derivatives are
D_xx=2(tau-x^2)/A^2+1/B^2 and
D_xxx=4x(x^2-3tau)/A^3-2/B^3.

The exact finite obligations are positivity of G at tau=213 over
[2,8] and [10,64] (respectively 9 and 12 dyadic subcells), and
G_xx>1/1000 on [8,10]x[212,213] (160 dyadic rectangles).
Cell acceptance uses either direct interval evaluation, or the
mean-value enclosure G(m)+G_x(cell)(cell-m), where m is the midpoint.
Recursive bisection covers each starting closed interval exactly.
The convexity grid has 32 equal parameter strips and five x
subintervals with endpoints 8, 33/4, 17/2, 9, 19/2, 10.

The analytic tail x>=64 at all tau<=213 satisfies
D>=log(x^2/(x+213))>2 since x^2/(x+213)>=4096/277>8>e^2.
Combined with L<=(x-2)P and D_x<=2/x, this gives G>0 there.
The positivity on the remaining outside bands at tau<=213 follows
from the strict monotonicity of E in tau for x>2 (and at x=2 directly).

Put T0,T1 equal to the displayed rational bounds on T, and
x0=8.891410405152421856567693350384. At (x0,T0) the interval jet
certifies a positive lower bound g and an upper bound b on |G_x|,
with 2(1/1000)g>b^2. The strong-convexity lower estimate
G(x,T0)>=g-b^2/(2/1000)>0 holds for every x in [8,10] by completing
the square. At (x0,T1) the upper bound for G is strictly negative.
This gives T0<T<T1, and all possible contacts are interior to [8,10].
For example, the actual computed integer lower bound for G(x0,T0)
is 1567396143266055444752980, its gradient absolute upper bound
10240176575566796030587717, and the integer upper bound for G(x0,T1)
is -660904447655130817713177, all divided by 2^192.
Strict lower-bracket inequality also follows by compactness:
G>0 on [8,10] at T0 persists on a small parameter neighborhood,
and outside positivity persists up to 213.

The threshold T is attained (take the minimum parameter with
G<=0 on the compact x interval), and the unique minimum is zero:
otherwise a negative value persists to a smaller parameter.
Strict convexity implies the unique contact X and G_x(X,T)=0.
The exact signs G_x(XL,[T0,T1])<0<G_x(XH,[T0,T1]), where XL,XH
are the displayed rational x bounds, locate X. For tau>T up to
213, E monotonicity gives G(X,tau)<0. The positive endpoint
values and strict convexity give exactly two roots and strict
negative sign between. Both are simple: the secant to a negative
point forces the derivative at the first to be strictly negative
and that at the second strictly positive. At T, the derivative
formula U'=G/D^2 gives U'''(X)=G_xx(X,T)/D(X,T)^2>0.

At contact, G_tau<0 because G=L D(q-E)/x and E_tau>0.
The analytic implicit-function theorem gives a local threshold
curve Theta(x) satisfying G(x,Theta(x))=0; Theta'(X)=0 and
Theta''(X)=-G_xx/G_tau>0. Factor
Theta(x)-T=(x-X)^2 H(x) for analytic H with H(X)>0. The map
(x-X)sqrt(H(x)) has nonzero derivative at X; its analytic
inverse gives the two square-root branches and stated error.
The script bounds -2G_tau/G_xx over [XL,XH]x[T0,T1] strictly
between the squares of the displayed positive rational C bounds.

### Analytic bridge justifying the interval algorithm

For clarity, none of the special-function remainder bounds are
empirical. For z>0 Binet's first formula is
\[
\log\Gamma(z)=(z-1/2)\log z-z+(1/2)\log(2\pi)
 +\int_0^\infty e^{-zt}K(t)\,dt,
\quad K(t)=\frac{1/2-1/t+1/(e^t-1)}{t}.
\]
The partial-fraction expansion of coth gives
K(t)=2 sum_{n>=1} 1/(t^2+4 pi^2 n^2).
For each term expand 1/(a+t^2) in its finite geometric series
through degree 2N-2. The remainder is (-1)^N t^{2N}/
[a^N(a+t^2)], of fixed sign and absolute value bounded by
t^{2N}/a^{N+1}. Summing the absolute bound is permissible
because a=4 pi^2 n^2; integrating after multiplying by
e^{-zt} t^r is finite for every r=0,1,2,3. Dominated
differentiation under the integral for z on a compact positive
interval is justified by exponential decay. This gives
alternating signed remainder bounds for each derivative of
the Stirling expansion, not a differentiation of an unrelated
remainder inequality. Comparing the power-series coefficients of
K via the defining Bernoulli generating function gives term
coefficient
\[
(-1)^r B_{2j}(2j-2+r)!/(2j)!
\]
at power z^{-(2j-1+r)}. Each derivative remainder lies between
zero and the signed first omitted term. The code uses N=16 and
z=x+64; the 64 Gamma recurrences remove log(product of x+j),
and its first three derivatives 1/(x+j), -1/(x+j)^2,
2/(x+j)^3. On x>=2, log Gamma and psi are increasing, trigamma
decreases, and psi'' increases by their positive/alternating
polygamma series. Endpoint evaluation of these monotone
functions therefore encloses the whole cell.

The log evaluator reduces a positive rational argument to
2^k times a rational in [1,2). With u=(p-q)/(p+q) in [0,1/3],
log(p/q)=2 sum_{j=0}^{79} u^{2j+1}/(2j+1)+positive remainder
at most 3^-160, by the geometric majorant.
The same series gives log 2. Machin's identity
pi=16 atan(1/5)-4 atan(1/239) and the alternating 80-term
arctan sums bound pi between the sum and the first omitted
positive term. The Bernoulli rationals follow their exact
binomial recurrence. On the fixed-point grid S=2^192,
addition/negation are exact; multiplying intervals takes the
four endpoint products, floor(min/S), ceil(max/S); inverse
of a positive interval is [floor(S^2/hi),ceil(S^2/lo)]
and negative intervals use negation. Conversion of rational
p/q similarly uses floor(pS/q),ceil(pS/q). Hence no inward
rounding occurs. These facts prove the real-function enclosure
used by the finite sign tests. The rational decimal constants
are exact Fraction inputs; exploratory high precision estimates
were used only to select candidate endpoints.

## Local execution and scope

The exact script ran successfully with ordinary Python 3 and
reported 21 positive cells, 160 convexity cells and all point
inequalities. No claim of full formalization of Gamma, Binet's
formula, real analyticity, or the graph-to-analysis transition
is made. The independent analytic proof and finite certificate
are sufficient mathematically. Kernel replay of exact arithmetic
is a separate supporting artifact, not a substitute for these
analytic lemmas. A second independent mathematical/novelty review
is needed for any promotion to internally verified status.
