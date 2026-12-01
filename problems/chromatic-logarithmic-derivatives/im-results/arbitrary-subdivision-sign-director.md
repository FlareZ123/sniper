# Arbitrary-topology subdivision sign theorem and sharp outer scale

Director, 2026-12-01. Companion to [Agent29's cubic-theta disproof](cubic-theta-disproof-agent29.md). The following is an analytical extension, not a second original-problem count. Independent review and scoped priority remain pending.

## Theorem

Let H be any finite connected multigraph (loops and parallel edges allowed), with v vertices, m edges, and cycle rank b=m-v+1. Replace each edge e by an internally disjoint path of integer length l_e(s), where l_e(s)/s -> lambda_e>0, and call the resulting graph G_s. Loops become cycles with the same base vertex. For sufficiently large s, G_s is simple. Put Lambda=sum_e lambda_e and L_s=sum_e l_e(s). For a finite simple graph G, write L_G(x)=log[(-1)^|V(G)| P_G(x)] for x<0.

1. If b<=1, every simple subdivision G of H satisfies L_G^(k)(x)<0 for every integer k>=1 and x<0.
2. If b>=2, for every fixed k>=2 and any fixed alpha in (1/k,1), L_{G_s}^(k)(-s^(-alpha))>0 for all sufficiently large s. A single alpha in (1/2,1) works simultaneously for every prescribed finite list of orders k>=2.
3. If b>=2, for each fixed k>=2, at the outer transition y=c s^(-1/k), uniformly for c in compact subsets of (0,infinity),
   
   s^(-1) L_{G_s}^(k)(-c s^(-1/k)) -> (k-1)! [(b-1)/c^k-Lambda].
   
   This convergence holds also for the first derivative with respect to c. In particular there is eventually exactly one zero in any fixed rescaled interval [c_-,c_+] with 0<c_-<c_*<c_+, where c_*=((b-1)/Lambda)^(1/k); that zero satisfies y_s~c_* s^(-1/k). This is a local outer-transition uniqueness statement, not global uniqueness. For each fixed G_s the sign is negative sufficiently close to x=0, so there is also an inner sign change. The inner scaling limit below explains the different scale 1/s.

Consequently the connected base graphs having the conjectured strict sign at every order and negative real argument on every simple subdivision are precisely the trees and unicyclic graphs (with the evident multigraph interpretation). For b>=2, take all lengths even to obtain bipartite counterexamples of arbitrarily large girth in any prescribed connected base topology. Planarity and the maximum degree of the base are preserved (new vertices have degree two); in particular one obtains arbitrarily large girth within subdivisions of any subcubic base of cycle rank at least two.

## Proof: exact expansion

For a path of length l with endpoint colours fixed, let A_l(q), B_l(q) be the number of colourings when the endpoints are equal, different respectively. The standard path recurrence yields
A_l(q)=((q-1)^l+(q-1)(-1)^l)/q, B_l(q)=((q-1)^l-(-1)^l)/q,
and A_l-B_l=(-1)^l.

For integer q>=2, condition on the colours of all base vertices. Expand the edge weight B_l+(-1)^l times the equality indicator of its endpoints. For F a subset of the labelled edges of H, let k(F) be the number of components of the spanning subgraph (V,F), and c(F)=|F|-v+k(F) its cycle rank. Equality along every edge in F gives q^k(F) assignments. Therefore, as a rational identity (and hence wherever q!=0),
   
    P_{G_s}(q) = sum_{F subset E} q^k(F) prod_{e in F}(-1)^l_e prod_{e notin F} B_{l_e}(q).

A loop contributes the equality indicator 1, so the same expansion covers loops. Set y=-q>0, a=1+y, U_e=a^l_e-1. Since B_l(-y)=(-1)^(l+1) U_e/y and N=|V(G_s)|=v+sum(l_e-1), the sign after multiplication by (-1)^N is (-1)^(v+|F|+k(F))=(-1)^c(F). The power of y is k(F)-m+|F|=v-m+c(F). Thus

    f_s(y):=(-1)^N P_{G_s}(-y)
      = y^(1-b) sum_F (-y)^c(F) prod_{e notin F} U_e.        (1)

This identity has no parity restriction. Positivity of f_s(y) for y>0 follows, for example, from the alternating coefficient signs of the chromatic polynomial.

## Outer transition, with a derivative-controlled error

Factor a^L_s from (1). Set z_e(y)=a^(-l_e). Then

    f_s(y)=y^(1-b) a^L_s R_s(y),
    R_s(y)=sum_F (-y)^c(F) prod_{e in F} z_e prod_{e notin F}(1-z_e).

Expand the products. The only term with no z_e is 1 (F empty). Every other term contains at least one z_e, multiplied by a bounded-degree power of y and a constant sign. For any fixed derivative order j, on 0<y<=1, derivatives of the powers of y of order at most j are uniformly bounded (they vanish if the order exceeds the power); derivatives of z_e satisfy |z_e^(i)(y)| <= C_i s^i z_e(y), since l_e=Theta(s). Since min l_e >= eta*s for some eta>0 and log(1+y)>=y/2 on [0,1], every term with a z_e has magnitude at most exp(-eta*s*y/2). The product rule over this fixed finite edge set proves

    |(R_s-1)^(j)(y)| <= C_j s^j exp(-eta*s*y/2), 0<=j<=k+1.

On any scale with s*y growing as a positive power of s, this gives R_s>1/2 for all sufficiently large s and the same type of bound for each fixed positive derivative of log R_s, by the usual finite product/quotient differentiation rules. Hence

    L_{G_s}^(k)(-y) = (k-1)! [(b-1)/y^k - L_s/(1+y)^k]
                       + O(s^k exp(-eta*s*y/2)).           (2)

The sign conversion uses d/dx=-d/dy, and (-1)^k d^k log y/dy^k=-(k-1)!/y^k. For y=s^(-alpha), 0<alpha<1, the error is negligible. The positive term is of order s^(alpha*k) when b>=2, while L_s~Lambda*s; this proves positivity for alpha>1/k and negativity for alpha<1/k. For c in any fixed compact positive interval, put y=c s^(-1/k), divide (2) by s, and take the limit; the exponential bound is uniform. Differentiate once in c using the bound through order k+1: the error is O(s^(k-1/k) exp(-const*s^(1-1/k))), and the leading limit derivative is -(k!)(b-1)/c^(k+1)<0. This proves eventual strict monotonicity on [c_-,c_+], and the opposite endpoint signs and intermediate value theorem prove the unique outer zero and its asymptotic location.

## Inner scale

At y=t/s, (1) gives

    s^(1-b) f_s(t/s) -> F_H(t)
       = t^(1-b) sum_{F forest} prod_{e notin F}(exp(lambda_e*t)-1).

Here a forest means c(F)=0; the convergence holds in every fixed C^k norm on compact positive t-intervals, since (1+t/s)^l_e converges with each derivative to exp(lambda_e*t), and every c(F)>0 term carries s^(-c(F)). The finite sum is positive for t>0. For t near zero, the minimum number of omitted edges is b, achieved by spanning trees; every such term has a positive leading coefficient prod_{e notin F} lambda_e. Thus F_H(t)=t*g(t) for an analytic function g with g(0)>0. It follows that (-1)^k (log F_H)^(k)(t)<0 for sufficiently small t>0. At large t, factor exp(Lambda*t) from the sum; the remainder is 1 plus a finite sum of decaying exponentials, each rate at least min lambda_e. Thus

    log F_H(t)=Lambda*t+(1-b)*log t+O(exp(-min lambda_e*t)),

with the same exponential type of remainder after every fixed derivative. For b>=2, (-1)^k (log F_H)^(k)(t) is positive for all sufficiently large t, k>=2. Taking logs in the C^k convergence and applying the chain rule shows that this sign change persists on the scale y=t/s for all sufficiently large s. Also every connected simple graph has a simple zero of its chromatic polynomial at x=0 (nonzero coefficient of x, e.g. by the broken-circuit expansion or deletion-contraction), so each fixed G_s has negative logarithmic derivative signs sufficiently close to 0; the outer zero is not the only zero.

## Trees and unicyclic graphs: exact converse

A tree on N vertices has f(y)=y(1+y)^(N-1), giving the negative sign directly at every order k>=1. A connected unicyclic simple graph with cycle length d+1 has
f(y)=(1+y)^N(1-(1+y)^(-d)).
Its log is N log(1+y) - sum_{j>=1} (1+y)^(-dj)/j. Termwise derivatives on any compact positive y interval are justified by geometric convergence even after multiplication by any fixed power of j. Every summand after applying (-1)^k d^k/dy^k is negative. This proves part 1, including graphs with pendant trees, and completes the dichotomy.

## Finite exact witnesses and reproduction

[Exact Python replay](../sims/subdivision-log-derivatives-director.py) (standard library) checks (1) independently by enumerating the terminal colour assignments for eight bases, lengths 3..6 and colours 2,3,4 (96 exact identities). It evaluates rational first and second jets of the edge-subset sum to certify:

| Base H | Uniform length | Order | x | Exact strict lower bound on L'' |
|---|---:|---:|---:|---:|
| K4 | 12 | 70 | -1/7 | 5 |
| K3,3 | 7 | 60 | -1/5 | 3 |
| Two loops at one vertex (figure eight) | 70 | 139 | -1/14 | 3/4 |

K4 at length 12 is bipartite planar subcubic, improving the 95-vertex theta witness in order (no minimum-order claim). K3,3 remains bipartite at odd length, but nonplanar. For the figure eight, an independent factored-cycle computation agrees exactly with the general sum. Every chromatic root of the figure eight has nonnegative real part: the chromatic polynomial is the product of the two cycle polynomials divided by q; the cycle roots lie at q=1 or on |q-1|=1. Thus the violation does not require any chromatic root of negative real part. Approximate witness derivatives are 5.249253182140, 3.378385893736, 0.761421409671, but the stated inequalities are rational exact.

## Source and scope

The original question and the prior theta counterexample are documented in Agent29's pinned manuscript. Brown–Hickman, *On chromatic roots of large subdivisions of graphs*, Discrete Math. 242 (2002), 17–30, DOI [10.1016/S0012-365X(00)00402-7](https://doi.org/10.1016/S0012-365X(00)00402-7), derive subdivision chromatic-polynomial formulas and root-limit results; the standard endpoint/edge-subset expansion is not claimed novel. This manuscript uses the explicit expansion to establish the derivative-sign dichotomy, arbitrary proportional lengths, and the outer scale with derivative-controlled error. A scoped search on 1 Dec 2026 for chromatic logarithmic derivatives, subdivision counterexamples and subdivision forest limits located that earlier root work and Ning–Yang 2026's far-negative derivative theorem, not this derivative-sign theorem. Full Brown–Hickman text and exhaustive priority not established. No conflict with the Ning–Yang range, because all counterexample arguments tend to 0. The mathematical theorem and exact witnesses are companion candidates, not an independent new original question or a verified-count increment.
