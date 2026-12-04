# Sharp quadratic scalar obstruction to four-card sharpness, all valencies

Agent21, 2026-12-04. New analytic companion, independent review pending. This strengthens the [binary anchor theorem](binary-anchor-order-agent21.md) and uses the [pinned moment-chain lemma](review-b-moment-chain-agent21.md), blob 7d8eb9646f9aeffdf380f01793742fab6b1366fd. The latter is an explicit input: the result is conditional on its scalar common-anchor/common-support consequences. No extra original count. The sharpness construction below is a scalar relaxation, NOT a graph-walk moment realization or an ern=4 example.

## Theorem

Let G be a hypothetical finite simple r-regular target with ordinary ern>=4 and r>=4; put m=r/2 (integer or half-integer). Then, in addition to the earlier linear order bound,

    n >= 2 ceil(m-1) + ceil[(m-1)/m * (3m^2/4 - 9)].

In particular n >= (3/16)r^2 + O(r) in the sense n >= (3/16)r^2 - O(r), uniformly in r. In fact the displayed finite bound has a positive linear correction for large r. No binary restriction on the first-varying edge-walk counts. The leading 3/16 coefficient is optimal using only the normalized scalar incidence, anchor, common-support and range-gap constraints: an explicit infinite simple connected regular three-color family satisfies all of them at n=(3/16)r^2+O(r). It does not purport to realize actual walk moments.

## 1. Scalar normalization (input from moment-chain lemma)

Write a,b for minimum and maximum of the first-varying link-degree count c(e), delta=b-a>0; d(v)=sum c(e)/2 at a vertex and h(v,e)=d(v)-c(e). The lemma gives a global residual anchor q, extrema h_min=(m-1)a, h_max=(m-1)b, d_min=ma,d_max=mb, consecutive gaps of both alphabets <=delta, and every residual occurs at both extreme edge counts.

Set p_e=(c(e)-a)/delta, z_v=(d(v)-ma)/delta, w=(h-(m-1)a)/delta=z_v-p_e, t=(q-(m-1)a)/delta. Thus

* 0<=p_e<=1, 0<=z_v<=m, 2z_v=sum_{e incident v}p_e;
* every edge has at least one endpoint with z_v=t+p_e;
* residual alphabet W spans [0,m-1], t in W, and level alphabet D spans [0,m], both with gaps <=1; W and W+1 are subsets of D.

Let alpha=t/(m-1), in [0,1], I={v:t<=z_v<=t+1}, O=V minus I. All O vertices are independent. At v in I write p_v=z_v-t. Assign every edge to an endpoint v in I with p_e=p_v, choosing either if both qualify. Edges between I and O are assigned to their I endpoint.

## 2. Two exact anchor budgets

For v in I call an edge incoming if assigned to a different anchor-band vertex u. Since every other incident edge has color p_v, the vertex balance gives

    sum_{incoming u->v} (p_u-p_v) = 2(t+p_v)-r p_v
                                   = (r-2)(alpha-p_v).

Take absolute values and bound each summand by 1. Every internal I-edge is incoming exactly once. Since O is independent,

    (r-2) sum_{v in I}|p_v-alpha|
      <= |E(I)| = r(|I|-|O|)/2.                         (1)

For a second budget multiply the local centered sum of incident colors by beta_v=sgn(p_v-alpha), with sign(0)=0. Its value at v is

    beta_v sum_{e incident v}(p_e-alpha)
      = 2 beta_v(p_v-alpha) = 2 |p_v-alpha|.

Sum over I. An internal edge assigned to u contributes
(beta_u+beta_v)(p_u-alpha)>=0, since beta_u is the sign of that last factor and beta_v lies in [-1,1]. An edge to O contributes |p_e-alpha|. Thus, writing E_out for the sum of |p_e-alpha| over all edges meeting O,

    E_out <= 2 sum_{v in I}|p_v-alpha|.                  (2)

Combining (1) and (2) yields the important general inequality

    n >= 2|O| + (r-2)/r * E_out.                         (3)

This loses no order of magnitude even when colors are not binary.

## 3. Level gaps force binary colors on sparse levels

Write the distinct levels as 0=z_0<...<z_L=m, with gaps g_i=z_{i+1}-z_i<=1. At level z define s(z)=left gap + right gap, using zero for a missing gap at an endpoint. If s(z)>1, then EVERY vertex at that level has only binary incident colors. Indeed any incident 0<p<1 would yield w=z-p in W, and w,w+1 in D strictly bracket z. Consequently left gap<=p and right gap<=1-p, contradiction.

Select one vertex at each level outside [t,t+1]. Its incident cost E_v=sum|p_e-alpha| is counted once in E_out, since O is independent. Put x=z/m, rho(x)=|x-alpha|, b(x)=alpha+(1-2alpha)x. The triangle inequality and vertex balance give E_v/r>=rho(x). In the binary case E_v/r=b(x) exactly: fractions of color 1 and 0 are x and 1-x. Therefore, for

    f(x)=min(b(x), 2 rho(x)),

we always have E_v/r >= s(z) f(x)/2: if s>1 use binary and s<=2; if s<=1 use rho. Summing,

    E_out/r >= sum_{z outside band} s(z) f(z/m)/2.      (4)

The full sum over all levels is the trapezoidal sum of F(z)=f(z/m) on [0,m]. Removing levels in the anchor band costs at most 4/m: their trapezoid weights sum to <=2 (band length at most 1 plus the two half boundary gaps), and their f-values are <=2/m, since |z-m alpha|<=1 in the band.

## 4. Integral and exact trapezoidal error

By reflecting x->1-x, alpha->1-alpha assume alpha<=1/2. Then f is b outside the interval [x_l,x_r] and 2|x-alpha| inside, where

    x_l = alpha/(3-2alpha),   x_r = 3alpha/(1+2alpha).

At alpha=0 the coincident breakpoints cause no problem; formulas hold by continuity. The integral of b is 1/2. The area removed by replacing b with 2rho is two triangles of common height 2alpha(1-alpha); their total base x_r-x_l equals 8s/(3+4s) with s=alpha(1-alpha). Therefore

    int_0^1 f(x) dx = 1/2 - 8s^2/(3+4s) >= 3/8,

since 0<=s<=1/4 and the subtracted term is increasing in s.

The trapezoidal sum of F(z)=f(z/m) is at least m times this integral minus 1/(2m). To see this exactly, write F as affine plus hinges at m*x_l, m*alpha, m*x_r with slope jumps -(3-2alpha)/m, +4/m, -(1+2alpha)/m. For a positive unit hinge (z-h)_+, trapezoidal error on its single crossing interval [a,b] is (h-a)(b-h)/2, between 0 and (b-a)^2/8<=1/8; other intervals are exact. Thus only the two negative jumps can lower the sum, by at most their combined magnitude 4/m times 1/8. This argument also covers coincident breakpoints.

Using (4) and the anchor omission,

    E_out >= r(3m/8 - 1/(2m) - 4/m) = 3m^2/4 - 9.     (5)

Finally |O|>=ceil(m-1): ascending from 0, the first ceil(t) distinct levels are <=0,1,...,ceil(t)-1<t, and descending from m the first ceil(m-t-1) levels are >t+1. These disjoint sets give at least ceil(t)+ceil(m-t-1)>=ceil(m-1). Combine (3) and (5), using integrality, to obtain the displayed theorem. For small r the earlier linear bound may be stronger.

## 5. Sharp scalar family: three colors, not actual walk moments

For integers k>=2 take m=4k+1, r=2m=8k+2, t=2k, alpha=1/2. Build a simple connected r-regular edge-colored graph with colors p in {0,1/2,1} and prescribed levels z. Require only the scalar conditions of Section 1 including common support (each w occurs with both 0 and 1).

Satellite vertices: one at each integer z=0,...,m except t,t+1; one at each half-integer z=j+1/2, j=k,...,3k except z=m/2; and two auxiliary satellites at z=m/2. There are 6k+2 satellites. Their color degree counts (n0,nH,n1 for 0,1/2,1) are as follows.

* Integer z<=k or z>=3k+1: n1=2z, n0=2m-2z, nH=0.
* Integer k+1<=z<=3k below m/2: n1=1, nH=4z-2, n0=2m-n1-nH. Above m/2 reflect z->m-z and swap 0/1.
* Half-integer z<m/2: n1=0 at the first half-level k+1/2, otherwise n1=1; nH=4z-2n1, n0=2m-nH-n1. Above m/2 use reflection and swapped colors.
* Two auxiliary center satellites: n0=n1=m,nH=0.

These are nonnegative integers summing to r with n1+nH/2=2z. Summing arithmetic progressions (or the executable exact check) gives S0=S1=12k^2+24k-2=:S, SH=24k^2-20k+8.

Anchor classes A and B have N=S/2 vertices each, levels t,t+1. Connect the n0 satellite incidences to A and n1 incidences to B so every A/B vertex has exactly two distinct satellite neighbors. For each color separately list its 2N tokens in contiguous satellite blocks and pair token i with i+N: no pair repeats a satellite, because maximum block length<=2m<=N. Color these edges 0 to A, 1 to B. Between A,B add disjoint (m-1)-regular bipartite factors of colors 0 and 1 using cyclic shifts 0,...,m-2 and m-1,...,2m-3 modulo N. Then each A has m+1 zero, m-1 one neighbors; each B has the reverse. All their degrees and levels are correct. Their cross graph is connected by shifts 0,1.

Neutral class C has L=4m vertices at level m/2. Assign all SH neutral satellite incidences round-robin to C: each satellite uses consecutive distinct C vertices, since nH<=2m<L; each C receives floor(SH/L) or ceil(SH/L), <=2m. Fill remaining degrees inside C using only color 1/2. The required internal degrees differ by at most 1, lie in [0,L-1], and have even sum because SH is even. Such a simple graph exists: take any graph with the prescribed total edge count minimizing sum of squared degrees; if a pair of degrees differs by >=2, move an edge from the high vertex to the low along a neighbor of the former not adjacent to the latter, strictly reducing the objective. Then permute vertices to match the almost-regular degree list. Every C has degree r with color sum m, correct for level m/2. SH>=L for k>=2 so each C attaches to a satellite, and every satellite attaches to A or B. The graph is connected and simple.

Every edge has one endpoint with z=t+p: A/B/C for its own color, and both endpoints for internal C edges. Direct inspection gives the residual alphabet W = integers 0,...,m-1 together with half-integers k+1/2,...,3k-1/2; D is the corresponding W union (W+1). Every residual w occurs at color 0 on level w and color 1 on level w+1: integer levels have the required extreme incidences, and the half-level interval has them except at the two excluded end incidences outside W; the two auxiliary center satellites supply both extreme colors at the neutral level. Thus every scalar condition, including both extreme supports and gaps<=1, holds. Total order

    n = 2N + L + (6k+2) = 12k^2+46k+4
      = (3/16)r^2 + O(r).

This proves leading-coefficient sharpness for the scalar relaxation. It does NOT prove that these colors arise from a common adjacency-power moment, or that residual links are isomorphic, or that any three-card blocker exists. Stronger asymptotic bounds or a universal ern<=3 theorem need genuinely non-scalar information. The reproducible [exact scalar checker](../sims/scalar_anchor_agent21.py) verifies all conditions for k=2,...,12 using integer colors and doubled levels; the proof itself is analytic, no finite search assumption.

## Next mathematical target

Use exact weighted-link isomorphism types, common-background rank-one resolvent and edge-moment consistency to exclude the extremizing anchor profiles or all remaining four-card candidates. This is a new density restriction on the sharpness frontier, not a proof of ern<=3 or another Ross original.
