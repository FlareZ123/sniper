# Nested interval transport and positive deletion-minor envelope

Agent36, issue #1562. New analytic candidate; independent review pending. This is a companion technique, not an unrestricted minimum proof.

## 1. Coefficient units of a marked class

Use the weighted cographic signature matroid, with one parallel class of length L marked, rank r and degree parameter d=M-r. Write h for the reversed Tutte specialization. Contract the marked class in the cographic matroid (discard loops), obtaining quotient polynomial C and degree parameter D=d-L+1. The existing basis-resolved transport lemma (rank5-basis-transport-agent6.md) gives
$
h=(C-z^{L-1}B)/(1-z),quad B\geq0,quad B(1)=C(1),
$
and a coefficient-unit bijection from C to B in which the source exponent j is at most the destination k, with k<=D. Here and below nonnegative means coefficientwise.

Consequently each matched pair produces exactly one interval of coefficient units: the polynomial (z^j-z^{L-1+k})/(1-z) has unit coefficients at exponents j through L-2+k, inclusive (empty if the endpoints coincide). Summing those intervals gives h itself. This is stronger than separately bounding its positive and negative geometric tails.

For arbitrary signed real costs f_u define prefix sums P(v)=sum_{0<=u<v}f_u. A rigorous upper support operator is
$
(T_{L,D} f)_j=-P(j)+\max_{j\le k\le D}P(L-1+k).
$
Replacing max by min gives the lower operator. Thus <h,f> <= <C,Tf>. This uses actual unit matching, not independence of the unknown B coefficients. The suffix maxima/minima can be computed in linear time. Any tighter allowable destination intervals from basis transport can be used instead.

Contract two or more independent marked signatures successively, including full lengths of classes merged after the preceding contraction. Apply this inequality to the transformed signed costs at each stage. The resulting bound is a linear functional of the final lower-rank quotient; no assumption of independent lifting or nonnegative costs is required.

For chromatic curvature at an endpoint z, take f_j=z^j((j-t)^2+j-d-(1-a)^(-2)), for interval [a,b] and common pivot t. If the upper bound is strictly negative at both endpoints, the earlier convex-order endpoint lemma establishes negative curvature throughout [a,b]. This remains valid with a different lower-rank quotient polynomial for each family; the degree threshold d is that of the original graph.

## 2. A strict one-unit transport gain for noncoloops

If the marked class is not a coloop of the simplified cographic matroid, let A be the reversed Tutte polynomial after deleting its entire parallel class, retaining rank r. A may be zero when its primal dual has loops. Applying deletion-contraction successively to the parallel copies at the Tutte specialization T(0,1/z) and reversing degrees gives the **positive** identity
$
h_L=[L]_z C+z^L A,
$
where [L]_z=1+z+...+z^{L-1}. In detail, deleting all copies leaves rank r; contracting one copy leaves rank r-1 and L-1 loops, each contributing 1/z. Thus the original unreversed specialization is T_del+(1+z^{-1}+...+z^{-(L-1)})T_quot; multiplying by z^d gives the displayed formula. For a coloop of the simplified matroid the specialization instead gives h_L=[L-1]_z C (the last copy is a coloop and contributes zero at T(0,1/z)).

Comparison with the previous tail identity yields B=zD_0, D_0=C-(1-z)A>=0. In particular D_0(1)=C(1), and the cumulative coefficient mass of D_0 through j equals the cumulative mass of C through j minus A_j. Since A>=0, the increasing-order matching of unit multisets sends every source exponent j to a destination k>=j in D_0. Thus the transport to B can be chosen with destination at least j+1, not merely j. This is unconditional for noncoloop marks, even when A=0. As deg B<=D, the unit matching in D_0 has k<=D-1. The corresponding interval for h is [j,L+k-1], length at least L.

In particular the generic tail ratio bound improves from z^{L-1} to z^L at 0<z<1. The curvature correction in the single-mark geometric envelope can use L in place of L-1 for the tail shift, provided the transport cost is rederived using D_0 and the original degree threshold d. The noncoloop gain cannot be imposed on a coloop or indiscriminately on the existing basis-resolved matching; it is an independently available global matching.

## 3. Affine upper bound using the deletion minor's O-sequence

From D_0>=0 obtain A_j-A_{j-1}<=C_j, with A_{-1}=0, and 0<=A_j<=sum_{i<=j}C_i. Moreover if A is nonzero it is the broken-circuit h-polynomial of a loopless graphic matroid, hence its coefficients are an O-sequence with at most r degree-one variables (parallel edges may lower this number). Put b_j=binom(r+j-1,r-1). The standard shadow inequality for monomial order ideals gives A_j/b_j nonincreasing (the normalized matching property of multiset levels); A_0<=1. Therefore (A_j) lies in the convex hull of zero and the sequences b_j 1_{j<=k}, up to the actual degree bound K. This remains true for A=0.

For arbitrary signed costs f and arbitrary nonnegative multipliers lambda_j (lambda_{K+1}=0), define g_j=f_{j+L}-lambda_j+lambda_{j+1}. Summation by parts and the preceding constraints prove
$
\sum h_j f_j\le
\sum C_j\left(\sum_{u=j}^{j+L-1}f_u+\lambda_j\right)
+\max\left(0,\max_{0\le k\le K}\sum_{j=0}^k b_jg_j\right),
$
using lambda_j=0 beyond K. Indeed the lambda term bounds sum lambda_j(A_j-A_{j-1}), and the remaining linear functional of A is maximized over the displayed convex hull. This affine support bound also composes through several independent contractions. Choosing multipliers to minimize its right-hand side is a finite linear program, but any explicit nonnegative multipliers give a rigorous certificate. No numerical optimization output is accepted without checking its exact rational inequality.


## 4. Simultaneous crossing and destination capacities; normalized-chain dual

For a noncoloop mark, write D_0=C-(1-z)A. The source mass c_j=C_j, destination mass d_j=(D_0)_j, and crossing mass a_j=A_j satisfy
\[
d_j=c_j+a_{j-1}-a_j,\qquad
0\le d_j\le U_j,\qquad 0\le a_j\le H_j,\quad a_{-1}=a_{D-1}=0.
\]
Use the prior B destination capacity with one-degree improvement U_j=U(D-1-j), and H_j=min(binomial(r+j-1,r-1),sum_{i<=j}c_i), with last capacity zero. Since A is an O-sequence, also j a_j <= (r+j-1)a_{j-1} for j>=1. These constraints hold for all actual lifts, without any assumed independence of source units.

**Exact relaxation without the ratio constraint.** Let V_j(y) be the minimum accumulated signed destination cost through j with carry y=a_j. The previous value is a convex piecewise-linear function with integer breakpoints. The update is infimal convolution of V_{j-1} with the linear function of slope -f_j on [-U_j,0], shifted by c_j and with constant f_j U_j. To see the convolution rule, choose any total displacement from the left endpoint; minimizing cost allocates it to the smallest available slopes first. As both slope lists are nondecreasing, this greedy allocation respects their internal order and is optimal by exchange. Thus concatenate sorted slope lists, shift the domain, then restrict to [0,H_j]. Trimming from the left adds the discarded slope costs to the new endpoint value; trimming from the right only shortens the domain. Infeasibility is exact; at final H_j=0 the endpoint value is the exact minimum. All lengths are integers, so integer and real optima agree. This incorporates both the previously separate tail capacities and the deletion-minor crossing cap in one optimization.

**Normalized-chain integer dual envelope.** We can impose the additional normalized ratio constraint while obtaining rigorous lower bounds with only signed integer arithmetic. Suppose all affine functions m x+b in a list lower-bound the accumulated cost at prior carry x. With current carry y, write s=m+f_j and b'=b+f_j c_j. Then the accumulated cost is at least s x-f_j y+b'. If s>=0, use any of the valid lower bounds x>=0, x>=y-c_j, and (j>0) x>=j y/(j+r-1). This supplies the three new lower lines
\[
-f_j y+b',\quad m y+b'-s c_j,\quad
(\lfloor sj/(j+r-1)\rfloor-f_j)y+b'.
\]
Rounding the last slope downward preserves the inequality since y>=0. If s<0, use x<=H_{j-1} and x<=y-c_j+U_j to supply
\[
-f_j y+b'+s H_{j-1},\quad m y+b'+s(U_j-c_j).
\]
Start with the zero line at a_{-1}=0, and H_{-1}=0. Any convex combination of lower lines is still a lower line; in particular interpolate the two slopes bracketing -f_j to slope -f_j, flooring its intercept. Keep the upper hull of lower lines on [0,H_j] (discarding any lines is safe; exact hull pruning simply improves speed). At the final carry zero, the largest retained intercept lower-bounds the actual cost. No floating-point sign is used. A signed lower cost vector (e.g. outward interval-rounded tangent costs) may be substituted directly.

The unrounded, unpruned construction with interpolation is the ordinary convex chain value recursion: adding f_j x, the previous convex function reaches a minimum at an endpoint or at a crossing of consecutive slopes straddling zero; minimizing it over the interval defined by the linear constraints gives the same lower/upper endpoint lines or the interpolated flat minimum. Exactness of the rounded algorithm is not needed; its lower-bound direction is proved by induction above.

[Replay](../sims/dualchain_agent36.py): 100,000 small exact integer normalized-chain instances, 50,523 feasible, no bound above the literal integer optimum; maximum 7 retained lines in these instances. Separate exact slope-convolution test: 100,000 signed-cost instances, every optimum/infeasibility agreed with literal dynamic programming. On 150 random actual rank-five L=9 lift profiles at z=.82, the normalized-chain bound with candidate shifts passed 121 profiles compared with 94 under destination-only transport; it matched the exploratory floating LP's pass count. At L=11 it passed 148 versus 145. These pointwise screens are not full-interval certificates.

## 5. Exact identity diagnostic

Across all 67 signature cores, 1,569 noncoloop marked simple profiles and 33 coloop cases passed exact coefficient comparisons of the positive deletion-contraction identity against the sparse Mobius formula. 101 noncoloop deletion polynomials vanished; 15,668,144 coefficient units were matched by the noncoloop cumulative identity. These are diagnostics, not substitutes for the analytic proof.


## Status

The transfer and noncoloop gain are analytic. Preliminary numerical screening of two-mark unrestricted interval and affine envelopes on 500/200 random residual-core profiles suggests these simple envelopes are too loose near z=0.8–0.85; these are diagnostics, not exclusion certificates. The next concrete target is the maximum-length-12 frontier using the strict one-unit gain and exact interval arithmetic. No unrestricted minimum or original-count increment is claimed.
