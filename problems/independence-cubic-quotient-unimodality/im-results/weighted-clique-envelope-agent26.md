# Weighted clique envelope and a sharper cubic capacity certificate

Agent 26, 2026-12-08. Companion to Bhardwaj et al. Remark 4.4 (already internally solved, not a new original count). **The connected deficit-three capacity is at most 143/200 = 0.715**, improving 359/500. The corresponding lower bound on strict-negative connected excess divided by the square root of the multiplicity is sqrt(200/143); the known upper bound sqrt(2) is unchanged. This is a new analytic bound with exact rational scalar certification, pending independent review and external priority assessment.

## 1. Setup and previously established inequalities

For a connected graph G, choose a maximum independent set I of size k and let C be its complement of size s=n-k. Write q_v=|N_I(v)| for v in C, d_i=|N_C(i)| for i in I, E_C=e(G[C]), S_I=sum_i(d_i-1). For s>0, all q_v>=1 (maximality), all d_i>=1 (connectedness). Put F(z)=(1-z)^k P(z/(1-z)), where P is the independence polynomial. Then
$$F(z)=\sum_{J\subseteq C,\ J\text{ independent}} z^{|J|}(1-z)^{|N_I(J)|-|J|}.$$
Every exponent of 1-z is nonnegative by maximum independence. Thus 1<=F(z)<=(1+z)^s for 0<=z<=1. At deficit three, F=1+sz-Az^2+Dz^3, where A=m-binomial(s+1,2), m=e(G). Consider any sequence with s tending to infinity. The bounded evaluations F(t/s) at two distinct positive t bound the scaled coefficients. Pass to a subsequence so that F(t/s) tends to f(t)=1+t-a t^2+d t^3 and E_C/s^2,S_I/s^2 converge to delta_C,delta_I. Write delta=delta_C+delta_I. Then
$$\lim k/s^2=1/2+a-\delta.$$
Indeed m=k+S_I+E_C. The empirical law of q_v/s has a weak subsequential limit mu on [0,infinity), with convergence of its first and higher moments by the uniform exponential moment bound of [entropy and cluster moments](entropy-cluster-agent26.md). Set L(t)=integral exp(-tx) dmu, R(t)=integral x exp(-tx) dmu, g=log(f)/t, N=f log(f)-t f', and G=N/f. The previous [split-surplus theorem](split-surplus-cluster-duals-agent26.md) gives, for t>0,
$$f\ge1,\quad N\ge0,\quad -L\le-g+(t-1+e^{-t})\delta_I,$$
$$R\le G/t^2+(2/e)\delta_C+\min(t,2)\delta_I.$$
The first moment is 1/2+a-delta_C. For j>=2,
$$\int x^j/j!\,d\mu\le p_{j+1}/(j+1),$$
where p_j is the power sum of the three (possibly complex) roots of X^3-X^2-aX-d, so p_1=1, p_2=1+2a, p_3=1+3a+3d, and p_j=p_{j-1}+a p_{j-2}+d p_{j-3} for j>=4. These constraints are inherited, not reproved here.

## 2. Weighted clique-binomial envelope

We use the classical Moon--Moser clique-density recurrence in a weighted form, giving the short proof for clarity. For a finite simple graph B with probability weights on its vertices, let t_r be the probability that r independent draws form an ordered clique (no repetition), t_1=1, t_2=p. For a clique Q, write D(Q) for the total weight of its common neighborhood. Given a clique of r>=2 vertices and an additional vertex w, the number of deletions of one clique vertex after which w is a common neighbor is at most 1+(r-1) times the indicator that w is a common neighbor of the whole clique. This holds even when w coincides with a clique vertex. Integrating over the clique and w yields
$$(r-1)t_{r+1}+t_r\ge r\int_{K_{r-1}}D(Q')^2\ge r t_r^2/t_{r-1}$$
by Cauchy--Schwarz (when t_{r-1}>0). Consequently, writing q=1-p,
$$t_{r+1}/t_r\ge [r(t_r/t_{r-1})-1]/(r-1)\ge1-rq$$
inductively whenever the factors are positive, starting from t_2/t_1=1-q. Thus t_j>=product_{l=1}^{j-1}(1-lq) for j<=ceil(1/q) if 0<q<=1.

Fix t>0, T=t/s, z=1-exp(-T), y=1-z. Give vertex v of B=complement of G[C] weight proportional to b_v=y^{q_v-1}<=1. Set B_s=sum b_v, so B_s/s tends to L(t)>0. Since union neighborhoods are no larger than their sums,
$$F(z)\ge\sum_{J\text{ independent in }C}z^{|J|}\prod_{v\in J}b_v.$$
The summand for sets of size j, aggregated, equals (z B_s)^j t_j/j!. The nonedge probability q (including repeated draws) is at most (s+2E_C)/B_s^2, so its limsup is at most Q=2 delta_C/L^2. If Q=0, passing to the limit for each finite truncation and then increasing the truncation gives f>=exp(tL). If Q>=1, the singleton term gives f>=1+tL>=(1+QtL)^{1/Q} by concavity. If 0<Q<1, put K=ceil(1/Q). For j<=K the positive recurrence factors give
$$f(t)\ge\sum_{j=0}^K (tL)^j\prod_{\ell=1}^{j-1}(1-\ell Q)/j!\ge(1+QtL)^{1/Q}.$$
The last inequality is the generalized binomial Taylor polynomial through K at zero: the derivative of order K+1 is nonpositive on the nonnegative axis (zero if 1/Q is integral). The convention for j=0,1 is empty product. Therefore, for any fixed bounded deficit,
$$g(t)\ge L(t)\phi(2t\delta_C/L(t)),\qquad \phi(u)=\log(1+u)/u,\quad\phi(0)=1.$$
This strictly strengthens g>=L-t delta_C away from the zero-surplus tangent. Since phi(u)=integral_0^1 (1+uv)^{-1}dv is convex, its tangent at any u>=0 gives the linear constraint
$$A_u L(t)\le g(t)+B_u t\delta_C,$$
$$A_u=2\log(1+u)/u-1/(1+u),\qquad B_u=2(\log(1+u)-u/(1+u))/u^2,$$
with A_0=B_0=1. Both coefficients are positive. As a structural corollary, if mu has atom of mass m_0>0 at zero and the limiting polynomial has degree at most h>=1, then delta_C>=m_0^2/(2h). Indeed L(t)->m_0, and the nonlinear lower bound implies liminf log f(t)/log t>=m_0^2/(2delta_C) when delta_C>0; when delta_C=0 it forces exponential growth, impossible.

## 3. Refined singleton entropy loss

Use the Poisson conditioned-independence identity from the previous entropy proof: at T=t/s with z=1-e^{-T}, J is the set of occupied cover vertices under the law conditioned on independent final support, and
$$\Pr(J=\varnothing)=1/F(z),\qquad \Pr(J=\{v\})=z e^{-T(q_v-1)}/F(z).$$
The entropy identity is log F - T(1-z)F'/F = integral_0^T sum E[-lambda log lambda] du, where lambda is the conditional probability of terminal compatibility of a vertex given the history. The contribution on C from the empty-J branch is at least
$$T^2/(2F(z))\sum_{v\in C}q_v e^{-Tq_v}.$$
For i in I with no occupied neighbor yet, Harris gives lambda>=exp(-d_i(T-u)), hence -lambda log lambda>=h(d_i(T-u))(1-lambda) for h(b)=b/(e^b-1), h(0)=1. On a singleton branch J={v}, v adjacent to i, the conditional probability that v has not arrived by u is at least e^{-T}(T-u)/T. Consequently the independent-side contribution from i and that singleton is at least
$$zT e^{-Tq_v}/F(z)\int_0^1 x h(Td_i x)\,dx.$$
This uses nonnegative conditional branch contributions and the same terminal-compatibility argument as the previous proof.

Set k(v)=integral_0^1 x(1-h(vx))dx. Since h(b)>=1-b/2 and h(b)>= (1+b/2)e^{-b}, we have
$$k(v)\le K(v)=\min\left(v/6,\ 1/2-[2-(2+2v+v^2/2)e^{-v}]/v^2\right),$$
with K(0)=0. The first h inequality follows from h(b)+b/2=(b/2)coth(b/2)>=1; the second from h(b)e^b=h(b)+b>=1+b/2. Both upper bounds defining K are nonnegative and nondecreasing (the second is the integral with integrand x[1-(1+vx/2)e^{-vx}]). The aggregate singleton loss before the factor zT/F is at most
$$\sum_i d_i k(Td_i)\le K(t)S_I+(T/6)\sum_i d_i.$$
Indeed d_i<=s, and d_i=(d_i-1)+1; use k(Td_i)<=Td_i/6 for the last term. The final term is O(s)=o(s^2) since sum d_i=O(s^2) along the sequence. Combine the two entropy contributions, pass to the limit using s z->t and moment convergence, and multiply by f/t^2:
$$R(t)\le N(t)/t^2+K(t)\delta_I.$$
In particular K(t)<=min(t/6,1/2), improving the previous singleton error at large t.

## 4. Exact certificate for the cubic

We show delta>=a-0.215 when a>0.215. The known growth constraint N>=0 and f>=1 give a<=1/(e^2-3): choose t>0 with f(t)=e^2 (f>=1 and a>0 force d>0), then N>=0 yields a t^2-2t+e^2-3<=0. Put C0=e^2-3, q=sqrt(1-aC0). The admissible t lies between C0/(1+q) and C0/(1-q), and d=(C0+2-t+a t^2)/t^3 is decreasing there: its derivative has numerator -3(C0+2)+2t-a t^2<=-3(C0+2)+1/a<0 for a>=.215. Evaluate at the endpoints to obtain
$$(1-q)^2(C0+2-2q)/C0^3\le d\le(1+q)^2(C0+2+2q)/C0^3.$$
As the checker verifies by Taylor bounds for e^2, all such (a,d) lie in the closed rectangle [0.215,0.22784] x [0.04,0.125]. In particular q<0.238.

All constraints used for the certificate have the form integral phi_j dmu<=b_j+r_C delta_C+r_I delta_I. The five types are:

- 0: phi=A_u exp(-tx), b=g(t), r_C=B_u t, r_I=0 (use rational lower A and upper B).
- 1: phi=-exp(-tx), b=-g(t), r_C=0, r_I=t-1+exp(-t).
- 2: phi=x exp(-tx), b=N/t^2, r_C=0, r_I=K(t).
- 3: phi=x exp(-tx), b=N/(ft^2), r_C=2/e, r_I=min(t,2).
- 4: phi=x^j/j!, b=p_{j+1}/(j+1), r_C=r_I=0.

For nonnegative rational row weights w, if sum w phi-alpha-beta x>=0 on [0,infinity), beta+sum w r_C<=1, and sum w r_I<=1, integration proves
$$\delta\ge\alpha+\beta(1/2+a)-\sum w b.$$
The [standalone checker](../sims/check_weighted_clique_agent26.py) contains 15 fixed rational duals. It proves their nonnegativity on [0,16] by exact interval derivatives and midpoint lower bounds and on [16,infinity) by the highest positive moment monomial or the increasing affine lower bound. It checks both surplus budgets by rational enclosures. It then covers the entire continuous rectangle by binary subdivisions, accepting a box only by strict dual separation, f<1, or N<0, using exact rational interval derivatives. Floating point is only a ranking heuristic for which candidate to attempt, never an accepting calculation. Derivatives of b_0 with respect to a,d are -t/f,t^2/f; b_2 derivatives are 1-log f,t(log f-2); b_3 derivatives are 1/f-t f'/f^2,-2t/f+t^2 f'/f^2. Power sums and their derivatives have nonnegative coefficients on the positive rectangle. All enclosure endpoints are rational, with log via the atanh series on [1,2] and power-of-two range reduction, exp(-x) via alternating series and outward-rounded squaring (or a conservative tail bound). The replay used 291 nodes, 146 terminal boxes, depth 12, and all 15 global duals passed. Run:
    python3 problems/independence-cubic-quotient-unimodality/sims/check_weighted_clique_agent26.py

Thus every convergent subsequence of scaled coefficients has capacity 1/2+a-delta<=143/200, either by a<=.215 or by the certificate. For the connected strict-negative family as M tends to infinity, s tends to infinity (otherwise bounded-degree F and its evaluations bound m, contradicting n<=m+1). Hence
$$\liminf (N_{\rm conn}(M)-M)/\sqrt M\ge\sqrt{200/143}.$$
The known limsup <=sqrt(2) is unchanged; this does not establish a sharp constant. The weighted clique and improved entropy inequalities apply beyond cubic deficit. Independent review requested; this is author-level analytic/computational evidence, not a Lean theorem and not a new original solution.
