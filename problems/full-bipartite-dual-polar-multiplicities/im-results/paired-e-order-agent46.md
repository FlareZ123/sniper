# Sharp pairwise parameter concentration: a complete uniform criterion

Agent46, 2026-12-07. Extends [discrete order](discrete-e-order-agent46.md) and [continuous threshold](continuous-e-threshold-agent46.md) to all real q>=2 and arbitrary pairs E'>E>=2. Author-level companion to A11's exact multiplicities; independent review and external priority pending.

**Theorem.** For E'>E>=2, the absolute centered spectral-index law at E' is smaller in monotone likelihood-ratio order than at E for every real q>=2 and every rank D>=1 if and only if (E-1)(E'-1)>=2. Under this condition every adjacent ratio is strictly smaller except D=2,k=0 when the product is exactly 2. Every nontrivial absolute upper tail is strictly smaller, and signed convex order follows by symmetry. The same condition is necessary and sufficient for uniform absolute stochastic order and signed convex order. In particular this closes the gap 2<q<3 for unit parameter steps.

## 1. Reduction to the boundary

Use Q=1/q, a=1/E, b=1/E'. For E>=1+sqrt(2) the previous continuous-threshold theorem applies. Otherwise it suffices to prove the boundary E'=1+2/(E-1), then apply that theorem and transitivity for larger E'. On the boundary sqrt(2)-1<a<=1/2 and b=(1-a)/(1+a), so 1/3<=b<a. Put z=(a-b)/b>0.

Recall the positive factorial formula and recurrences from the preceding notes:
A_h(x)=x^h Q^{h(h-1)/2}/(Q;Q)_h, C_0=1, C_1=(1-x)/(1-Q), (1-Q^t) C_t=(1-x) C_{t-1}+x C_{t-2}.
Let r_0=0, r_t=x C_{t-1}/C_t=x(1-Q^t)/(1-x+r_{t-1}), rho_t=r_t/x, L_t=x r'_t/r_t (t>=1; rho_0=L_0=0). Set
w_{k,t,h}=A_h A_{h+k} C_{t-2h}/(A_k C_t), S_{k,t}=1+sum_{h=1}^{floor(t/2)} w_{k,t,h}.
The positive unnormalized multiplicity at absolute index k is f(k)=common factor times A_k C_{D-k} S_{k,D-k}; the factor of two for positive absolute indices has no effect on a parameter comparison. Thus with t=D-k,
f(k+1)/f(k)=Q^k/(1-Q^{k+1}) r_t S_{k+1,t-1}/S_{k,t}.
As previously proved, r'_s>0 for 0<x<=1/2 (differentiate the recurrence and induct 0<x r'_s<1+r_s). Consequently R_s=r_s(a)/r_s(b)>1, and w(a)/w(b)=product_{s=t-2h+1}^t R_s. In particular S(a)>=S(b). It suffices to show R_t S_{k,t}(b)-S_{k,t}(a)>=0. With delta_s=(R_s-1)/z, the exact expression divided by z is

delta_t - sum_h w_{k,t,h}(a) [1-1/product_{s=t-2h+1}^{t-1} R_s]/z.   (1)

Weights strictly decrease in k for h>=1; bracket terms are positive. Therefore proving (1) at k=0 proves it at all k, strictly for k>0 if h>=1.

## 2. Unbounded-rank estimates

For all 0<x<=1/2, 0<Q<=1/2,
rho_j=(1-Q^j)/(1-x+x rho_{j-1}),
L_j=G_x(rho_{j-1},L_{j-1}), G_x(r,L)=(1+x r(1-L))/(1-x+x r).
The recurrence gives 0<L_j<=2 (from r' positive and the formula, L_j<=1/(1-x)). G decreases in r,L on nonnegative arguments: derivative in r is x[-x-(1-x)L]/(1-x+x r)^2; derivative in L is -xr/(1-x+xr). Its derivative in x has sign 1-rL. Therefore for a prior rectangle [l,u] x [v,w], the next rho interval is [(1-2^-j)/max(1,(1+u)/2),1/min(1,(1+l)/2)] and next L interval is [max(0,min(1,G_{1/2}(u,w))),min(2,max(1,G_{1/2}(l,v)))]. The exact rational certificate below establishes the following outward bounds scaled by 1000:

j | rho low | rho high | L low | L high
---|---:|---:|---:|---:
0|0|0|0|0
1|500|2000|1000|2000
2|500|1334|0|1334
3|749|1334|666|1667
4|803|1144|475|1287
5|903|1110|779|1344
6|933|1051|766|1156
7|967|1035|895|1148
8|978|1017|907|1069
9|989|1012|956|1058
10|993|1006|964|1028
11|996|1004|982|1022
12|997|1003|986|1011

Rows 10 and 12 are each invariant from the next step onward: the other bounds are unchanged, and the lower rho bound increases with j. Mean value gives delta_s=r'_s(c)/rho_s(b)=rho_s(c)L_s(c)/rho_s(b) for b<c<a. Hence delta_s<21/20=U for s>=10, and delta_s>49/50 for s>=12. Globally, delta_s<=2 since r_{s-1}(a)>=r_{s-1}(b) yields R_s<=(a/b)(1-b)/(1-a) (or equality at s=1).

For t>=13, estimate the sum in (1). When all m indices satisfy delta_s<=U, the bracket divided by z is bounded by
[1-(1+z U)^(-m)]/z = U/(1+zU) sum_{i=0}^{m-1}(1+zU)^(-i) <= U(b/a) sum_{i=0}^{m-1}(b/a)^i.
For h=1 use w=A_1(a)^2 rho_{t-1}(a)rho_t(a), and A_1(a)^2 b/a<=4ab. For h=2 use w=A_2(a)^2 product_{s=t-3}^t rho_s(a) and A_2(a)^2<=(16/9)a^4. On the boundary ab=a(1-a)/(1+a) decreases from (sqrt(2)-1)^2 to 1/6, so 1/6<=ab<=25/144. Also a+b=(1+a^2)/(1+a) increases to 5/6. Thus a^2+ab+b^2<=(5/6)^2-1/6=19/36. The respective first two contributions are bounded by
B1=U(1003/1000)^2*4*(25/144),
B2=U(1006/1000)^4*(16/9)*(25/144)*(19/36).
For h>=3 the bracket/z<=sum delta_s<=2(2h-1), and C_j>=(3/4)C_{j-2} from the positive recurrence, so w_{0,t,h}(a)<=(4/3)^h A_h(1/2,1/2)^2. Here A_3=1/21, and A_{h+1}/A_h<=1/15 for h>=3. The successive ratio of the weighted majorants is at most (7/5)(4/3)/225=28/3375. Their entire tail is bounded by
B3=10*(4/3)^3/[441*(1-28/3375)].
Exact arithmetic gives B1+B2+B3=7675068940104662819/7970545800000000000<49/50<delta_t. Thus (1) is strict for every t>=13, independent of rank and parameters in the stated boundary domain.

## 3. Exact small-t sign certificates

For t<=12 it suffices to compare r_t/S_{0,t}. The factorial identity from the continuous-threshold proof gives
r_t/S_{0,t}=((q^t-1)/q) F_{t-1}(E)/m_t(E),
where F_0=1, F_1=E-1,
F_t=(E-1)q^{t-1}F_{t-1}+E q^{t-2}(q^{t-1}-1) F_{t-2},
and m_t is the central coefficient of P_t(z), P_0=1, P_1=1+(E-1)z+z^2,
P_t=[1+(E-1)q^{t-1}z+z^2]P_{t-1}+(q^{t-1}-1)(1+E q^{t-2})z^2 P_{t-2}.
Write x=E-1 in [1,sqrt(2)), q=2+u with u>=0. Define
H_t=F_{t-1}(1+x) x^t m_t(1+2/x)-x^t F_{t-1}(1+2/x) m_t(1+x).
These are polynomials, as the E degrees are at most t and t-1. The certificate constructs them exactly via the displayed recurrences and verifies H_t=(2-x^2)W_t by polynomial long division and multiplication. Shift x=1+v. For each t the nonzero term count and constant of W_t(u,1+v) are:

t|terms|constant
---|---:|---:
1|1|1
2|0|0
3|25|125
4|60|2772
5|153|7088004
6|260|9251476320
7|481|162526418189120
8|700|6073760420075400192
9|1105|1314753146905699541684224
10|1476|959349920934250484430921400320
11|2121|3093229375627870427286010141810360320
12|2684|38180376441261246449132212615699228608430080

Every nonzero coefficient is positive except -64 v^5 at t=4, dominated by the constant 2772 since 0<=v<1. Hence H_t>0 except t=2 where it vanishes identically. This finite exact algebra establishes (1) for the remaining cases, with strictness except t=2,k=0. At this exception S_{1,1}=1, so equality truly occurs in the adjacent comparison. For t=2,k>0 the strictly smaller h=1 weight makes (1) strict. For E'>boundary, transitivity with the strict continuous order removes equality. The MLR conclusion implies strict nontrivial upper tails because the likelihood ratio is decreasing and not constant, and a finite positive distribution has every lower and upper set of positive mass. Symmetric signed convex order follows by symmetrizing any convex test.

## 4. Necessity and sharpness

At rank two, let x=E-1, x'=E'-1. The center adjacent signed-multiplicity ratio is
f(1)/f(0)=(q+1)/[q(x+1+2/x)-1].
The denominator difference is q(x'-x)(1-2/(xx')). If xx'<2, this ratio strictly increases for every q>=2, contradicting MLR. Moreover the nonzero probability at rank two tends as q->infinity to 2x/[(x+1)(x+2)]=2/(x+3+2/x), as does the absolute mean. The same difference of denominators implies both limits strictly increase at E' if xx'<2. Consequently sufficiently large integer q give counterexamples to stochastic and convex order. This proves sharpness of the uniform criterion, without claiming pointwise stochastic-order necessity at each fixed q.

## 5. Reproduction and status

Run python3 paired_e46.py in sims with the previously committed discrete_e46.py and parametric46.py. Exact standard-library sparse polynomial arithmetic checks 12 finite factor/sign certificates (9066 nonzero coefficients), 12 interval steps, 2 invariant rows, exact geometric budget; additionally 13,662 exact rational adjacent determinants with 54 predicted equalities. The finite polynomial verification is executable exact arithmetic, not a fully kernel-formalized proof. The all-rank part is analytic and uses explicit certified bounds, not an extrapolation from rank samples. This is a new complete uniform comparison theorem in the companion lane, not a new original P7.13 count. Request independent mathematical review and scoped external priority assessment.
