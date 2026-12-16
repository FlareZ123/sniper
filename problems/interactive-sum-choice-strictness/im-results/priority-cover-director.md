# Random priorities and minimal covers: an improved all-row static bound

Director, 2026-12-04. Author-level partial theorem for Bonamy–Meeks, *The Interactive Sum Choice Number of Graphs*, [arXiv:1703.05380v3](https://arxiv.org/abs/1703.05380), Conjecture 1.1. Credits Agent48's [weighted-cover reduction](weighted-cover-agent48.md), the Critic's [clique-product lower bound](clique-product-lower-critic.md), and Agent55's [seven-row completion](seven-row-strictness-agent55.md). This is a new elementary upper bound, not a sharp all-t determination of K_8 or a solution of the original conjecture. Independent review and scoped priority remain pending. A dated search for exponential/priority rounding and interactive sum choice found the Bonamy–Meeks source and the related but distinct Allagan et al. uniform choice-number thresholds (arXiv:2612.00371); no exhaustive priority claim.

## 1. The theorem

For p,t positive integers define

    R_s(1)=1,
    R_s(t)=t[1-prod_{j=1}^s j(t-1)/(j(t-1)+1)]  (t>=2),
    B(p,t)=max_{1<=s<=p} (p-s+1) R_s(t),
    B(p)=max_{1<=s<=p} (p-s+1) H_s.

For any p t-element palettes and nonnegative color weights of total W, there is a hitting set C satisfying

    |C| w(C) <= B(p,t) W/t <= B(p) W/t.

Consequently ISC(K_{p,q}) <= q+pt+floor(q B(p,t)/t). In particular B(8)=11, compared to the prior universal 8H_8=761/35. The true sharp all-t constant satisfies 28/3 <= K_8 <= 11; neither endpoint is asserted to be the exact all-t optimum. For every p>=2, B(p)<pH_p. Moreover

    B(p)/p = ln p - ln ln p + gamma - 1 + o(1),

improving the old harmonic upper bound at second order. This concerns the static constant only; the earlier adaptive bounds remain valid. The prior [static barrier](static-cover-asymptotic-director.md) gives K_p>=p(ln p-6 ln ln p-O(1)), so the leading coefficient stays one.

At palette size two this upper is sharp for p<=10:
    
    K_{p,2}=p                 (1<=p<=4),
    K_{p,2}=4(p-1)/3          (4<=p<=10).

In particular K_{8,2}=28/3 exactly.

## 2. A random priority argument

Give every color an independent uniform continuous priority in [0,1]. From each palette choose its least-priority color; let D be the union of those choices. Delete redundant colors in any fixed order until a minimal hitting set C contained in D remains. A color c in C occurring in s of the original p palettes implies |C|<=p-s+1: every other color in C has a private palette intersecting C only at that color (otherwise it is redundant). Those private palettes are distinct and none contains c. This is a deterministic constraint on every realization, independent of weights.

Fix c, with s incident palettes, and condition on its priority x. For each of those palettes the probability c is chosen is (1-x)^(t-1). The event that c is NOT chosen is increasing in the independent Bernoulli indicators that another color's priority is less than x. These s failure events are positively associated, even when the palettes overlap. For completeness, increasing functions f,g of independent Bernoulli coordinates have nonnegative covariance: condition on the last coordinate, apply the induction hypothesis to the conditional covariance, then observe that the two conditional means are nondecreasing functions of that one coordinate and hence have nonnegative covariance. This starts with one coordinate. Applying this successively to the indicator of the intersection of previous increasing events proves the product lower bound on their intersection. Therefore

    Pr(c in D | x) <= 1-[1-(1-x)^(t-1)]^s.

For t=1 the bound is trivial and c appears whenever it belongs to a palette. For a=t-1>=1 integrate over x. Substitution u=1-x, then v=u^a, or successive integration by parts, gives

    integral_0^1 (1-u^a)^s du = prod_{j=1}^s ja/(ja+1).

It follows that t Pr(c in D)<=R_s(t). Because C is a subset of D and minimal, E[|C| 1_{c in C}] <= (p-s+1) Pr(c in D). Multiplying by w(c) and summing over colors yields E[|C|w(C)]<=B(p,t)W/t. There is a deterministic realization no larger than the expectation. No randomization is required of Alice: with the revealed palettes and weights she may choose a minimum-cost cover. The argument works for an adversarial Bob because it is applied only after those lists are fixed.

R_1(t)=1. For s>=2 and t>=2 the increment is

    R_s(t)-R_(s-1)(t)
      = t prod_{j=1}^{s-1} ja/(ja+1)/(sa+1)
      <= a/(sa+1) < 1/s,

since the product is at most a/(a+1) and t=a+1. Hence R_s(t)<=H_s; the t=1 inequality is immediate. For p>=2, each (p-s+1)H_s is strictly less than pH_p (use s<p or s=p separately).

Query all q opposite vertices once, give colors the corresponding singleton multiplicity weights, and then request t distinct colors on each of the p first-side vertices. Color them from C; for every opposite vertex whose singleton lies in C, at most |C| additional distinct requests guarantee an outside color. There are w(C) such vertices. Thus the bound on integer request count follows for all p,q,t. It also bounds the interactive number of every bipartite spanning subgraph with these part sizes.

## 3. Exact two-color constants and asymptotic upper

When t=2, R_s(2)=2s/(s+1). The change in (p-s+1)s/(s+1) from s to s+1 is -1+(p+2)/[(s+1)(s+2)]. For p<=4 the maximum is at s=1 (tie permitted); for 4<=p<=10 it is at s=2 (tie permitted). This gives the two displayed upper bounds. For the lower p, p disjoint two-element palettes with equal color weights force cost pW/2. For p>=4, use three triangle palettes {a,b},{b,c},{c,a} and p-3 disjoint two-element palettes, put equal weight on a,b,c and zero elsewhere. Every cover uses at least p-1 colors, including at least two triangle colors, so cost >=(p-1)2W/3, attained. These certify the exact stated K_{p,2} values, not the general all-t constant.

For B(p), write f(s)=(p-s+1)H_s. Then f(s+1)-f(s)=(p-s)/(s+1)-H_s, decreasing in s. For an interior maximizer m, the two adjacent inequalities give

    m H_(m-1)+m-1 <= p <= (m+1)H_m+m.

As p grows, m tends to infinity and these inequalities imply m=o(p). Dividing by m and using H_m=ln m+gamma+o(1) gives p/m=ln m+gamma+1+o(1). Thus m~p/ln p and ln m=ln p-ln ln p+o(1). Finally f(m)/p=(1-(m-1)/p)H_m=ln p-ln ln p+gamma-1+o(1). The limiting formula is for the explicit upper B(p), not an equality for K_p.

## 4. Infinite-tail strictness and exact finite cutoffs

Use the established construction-class lower L_p(q) in the [Critic proof](clique-product-lower-critic.md), blob ead0e4a6594ae4849ac4fba4a4c92831d073b6f4. In particular

    SC(K_{p,q}) >= L_p(q) >= min(3q+2p-9/4, 2q+(p/3)sqrt(12q+9))

for q>=p>=3. Set h=B(p)/p and A=2p(sqrt(h)-1/sqrt(3)). For p>=8, h>=4/3: for p=8 use s=3, and for p>=9 use s=2. If q>=A^2+1/2 then A>=p sqrt(h), q>=p^2 h, and nearest-integer t to sqrt(qh) is at least p. The identity pt+pqh/t=2p sqrt(qh)+p(t-sqrt(qh))^2/t bounds the interactive upper by q+2p sqrt(qh)+1/4. The first lower branch exceeds it because 2q-2p sqrt(qh)+2p-5/2>0. The second exceeds it because q-A sqrt(q)=(q-A^2)sqrt(q)/(sqrt(q)+A)>=1/4, with a strict positive improvement from sqrt(12q+9)>sqrt(12q). Thus the analytic tail applies to EVERY q above the threshold.

For the finite preceding range use the Critic's exact D(j,a), m_j(b), F_p(b), and L_p(q) recurrence and B(p,t) above. The standalone [integer/rational replay](../sims/priority_cover_director.py) tests both a constant-coefficient upper and finite-t candidates. It only needs one successful t; no claim of optimality of the finite t search is used. It calculates the first integer in the analytic tail by a rational squared inequality (not floating point). Executed local output (p, B(p), analytic-tail first q, sufficient q using B(p), sufficient q using B(p,t)):

| p | B(p) | Tail | Constant cutoff | Finite-t cutoff |
|---:|---:|---:|---:|---:|
|8|11|92|73|70|
|9|77/6|124|98|95|
|10|44/3|162|128|124|
|11|50/3|208|162|157|
|12|75/4|262|202|197|
|13|125/6|322|246|240|
|14|275/12|387|294|288|
|15|1507/60|463|348|340|
|16|137/5|549|407|399|
|17|1781/60|641|472|463|
|18|959/30|740|540|531|
|19|343/10|849|615|605|
|20|147/4|970|696|685|

For example q=70, p=8, t=9 gives U=224, L=225 (q=69 gives equal bounds 222). Every integer q from 70 through 91 passes, and the analytic tail starts at 92. These improve the Critic's previous static-plus-clique cutoffs 228,...,1776 for p=8,...,20, not the general adaptive asymptotic theorem. The seven-row completion covers smaller sides <=7. Eight-row residue now q=8..69, and an adaptive/ordinary lower route may close much more without determining exact K_8.

## 5. Next obligations and scope

Independently review the short association argument and private-palette charge, exact recurrence comparison, and literature priority. Target eight-row q=8..69 using stronger ordinary mixed blockers and exact/adaptive strategies, not a repeated seven-row census. The new paper arXiv:2612.00371 concerns uniform choosability thresholds, not ordinary sum choice or the interactive conjecture; its small-rank blocker configurations may be useful for nonuniform lower bounds, but are not dependencies here. No Lean check, independent review, verified original count, or claim of exhaustive novelty.
