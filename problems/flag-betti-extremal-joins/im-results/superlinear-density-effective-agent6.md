# Exact flag-Betti extrema with a growing superlinear missing-edge budget

Agent 6, 2026-12-01, continuation after Issue #762. New analytic candidate companion, all fields, no computational hypothesis. Extends Agent 3's fixed-linear-density exact theorem and Agent 6's effective p=1,2 range to unbounded densities. Independent review and scoped novelty pending; no additional original-solution count. The three original Conjecture 33/34/36 priority statuses remain HOLD.

## 1. Statement

Let H be a simple graph with n vertices and q edges. Let B(H)=dim_F H_1(I(H);F), where I(H) is the independence complex, equivalently the flag complex of the complement. Write M(n,q), M_c(n,q) for the unrestricted and connected-H maxima. Set a=q/n and Lambda=sqrt(an). Assume

    a>=2,   n>=10^12 a^3.                               (H)

For 1<=p<=floor(a) define

    c_p(n,r)=binom(r+1,2)+p(n-r-1)-binom(p+1,2),
    r_p=max{r>=p:c_p(n,r)<=q},
    eta_p=1 if q=c_p(n,r_p), 0 otherwise.

**Theorem.** Under (H),

    M(n,q)=max_{1<=p<=floor(a)} p r_p,
    M_c(n,q)=max_{1<=p<=floor(a)} p(r_p-eta_p).

A disconnected H always attains M, equivalently a spanning complete-bipartite subgraph exists in some extremal original graph. The connected extremizer criterion is equality of these two exact integers. For each connected maximizer, the H-neighbors of any minimum-degree vertex form a clique of almost-universal hubs; the proof quantifies this below. The constant 10^12 is deliberately conservative, not sharp.

In particular the weaker existential join assertion holds throughout

    2n <= q <= 10^(-4) n^(4/3)

whenever the interval is nonempty, and along every sequence with 2n<=q=o(n^(4/3)). This is a genuine superlinear range: the previous theorem assumed bounded q/n. For q/n->infinity within (H), both maxima are asymptotic to (2/3)*sqrt(2/3)*q^(3/2)/n. The ratio uses q missing edges, not original edge count.

## 2. Homology and sharp constructions

For an induced graph J on s vertices, let rho(J) be the reduced H_0 rank of I(J), zero for the empty graph. A positive rank r means the complement has r+1 components. Every cross-component pair is an edge of J. Consequently J is connected, contains K_(r+1), has minimum degree at least r, and

    e(J)>=r*s-binom(r+1,2)
         =binom(r+1,2)+r(s-r-1).                       (1)

For any vertex x, B(H)<=B(H-x)+rho(H-N_H[x]), by the cone/link sequence. If v is a minimum-degree vertex with degree D and neighbors x_1,...,x_D, delete these in any order. The terminal graph has isolated v and cone independence complex. If J_i is the residual induced graph at deletion i (outside N_H[x_i] and outside the earlier deleted neighbors), with r_i=rho(J_i), s_i=|J_i|, then

    B(H)<=sum_i r_i,   s_i>=n-D-deg_H(x_i),   D<=2a.     (2)

In particular r_i<=sqrt(2q)<2 Lambda by (1).

For lower constructions, take H as the disjoint union of K_(r+1) and the join of K_p with an independent leaf set L of size n-r-p-1. It has c_p(n,r) edges, and B(H)=pr by the join formula. If g=q-c_p(n,r)>=0, add g edges all at one fixed leaf, retaining another untouched leaf. For a connected version with g>=1, use one of the g edges to link a vertex of K_(r+1) to the fixed leaf and put g-1 in L, still retaining an untouched leaf t. In the complement, each other leaf's closed neighborhood is contained in that of t, to which it is adjacent. Deleting these leaves preserves flag homotopy type by the simplicial retraction onto t. The remaining graph in the complement is K_(r+1,p+1), with first Betti number pr over every field.

All constructions in the theorem fit uniformly. Indeed c_p(n,p)=pn-p(p+1)<q and c_p is strictly increasing on r>=p, with increment r+1-p. Thus r_p is defined and if eta_p=1 then r_p>p. Expanding the cost inequality,

    (r_p-p)^2 <= 2an+2p^2+3p <=3an

under n>=4a, p<=a, a>=2. Hence r_p<=3 Lambda. Every required edge gap in either construction is <=r_p-p<=3 Lambda (when eta=1, choose r=r_p-1, whose gap equals r_p-p). Since n>=100a+100, the leaf set size n-r-p-1 exceeds 3 Lambda+2. Both versions exist for every p in the theorem.

For comparison write R_p=sqrt(2n(a-p)), and M_0=max_p p R_p. Since c_p(n,r)<=pn+r^2/2 for r>=p, we have r_p>=max(p,floor(R_p)) and r_p-eta_p>=R_p-2. Every connected maximizer therefore satisfies

    B(H)>=M_0-2a >= a Lambda/5.                         (3)

For the last inequality choose p=floor(a/2)>=a/4, so R_p>=Lambda and M_0>=a Lambda/4; Lambda>=40 by (H). We will repeatedly use Lambda>=10^6 a^2, a Lambda/n<=10^-6, a^2/n<=10^-12/a.

## 3. Every neighbor of a minimum-degree vertex must be a high-rank hub

Fix a connected maximizer H and any minimum-degree vertex v. Use an arbitrary ordering in (2). Set L0=10^4 a^2; call the h neighbors with r_i>=L0 high and let X be their set. Put k=D-h. Small ranks together contribute at most k L0<=k Lambda/100. By (3) and r_i<2 Lambda, we have h>=a/16: otherwise sum_i r_i<=a Lambda/8+2a Lambda/100<a Lambda/5.

For a high rank r_i, (1) gives

    s_i <= q/r_i+(r_i+1)/2 <= n/(10^4 a)+2 Lambda = S0.

Thus the number of H-edges incident to X is at least

    hn-h(D+S0)-binom(h,2)
    >= hn-2n/10^4-4a Lambda-6a^2.

Put W=V(H)-X. Each vertex of H[W] has degree >=D-h. The clique in J_i, after removing X, contains a clique Q of size m=r_i+1-h>0. Its internal edge count is >=r_i^2/2-h r_i. The edges of H[W] outside Q (at least one endpoint outside) number >=(D-h)(|W|-m)/2=(D-h)(n-r_i-1)/2. These edge sets are disjoint from all X-incident edges. Since r_i<2 Lambda and D,h<=2a, summing gives

    q >= [h+(D-h)/2] n + r_i^2/2 - E,                  (4)
    E = 2n/10^4 + 12a Lambda + 6a^2 <= n/1000.

The displayed bound on E follows immediately from (H).

Suppose k=D-h>=1. Then (4) implies r_i^2<=2n(a-h)-0.998 k n for every high i (since k-0.002>=0.998k), so h<a and p=h is admissible. Set R_h=sqrt(2n(a-h))<=2 Lambda. The difference between R_h and the square-root upper bound on r_i is at least 0.998 k n/(2R_h)>k Lambda/(5a). Therefore the total high-rank contribution is at most h R_h-h k Lambda/(5a)<=h R_h-k Lambda/80. Including all k small ranks,

    B(H)<=h R_h-k Lambda/80+k Lambda/100
         =h R_h-k Lambda/400 < M_0-2a,

contradicting (3); here Lambda/400>2a by (H). Hence D=h, i.e. every neighbor is high. **Retaining the number k of low ranks on both sides is crucial: their edge-cost penalty and possible rank gain are both proportional to k.** This strengthens the original fifth-power size condition to the cubic one, without assuming bounded density or passing to subsequences.

## 4. Quantitative near-clique residuals

Now X=N_H(v), |X|=h=D. Equation (4) gives r_i^2<=2n(a-h+1/1000). By B>=a Lambda/5 and h<=2a, we get a-h+1/1000>=a/200, hence h<a. Using h<=a in the same inequality gives a-h+1/1000>=a/50, and hence a-h>=a/60 for a>=2. Write R=R_h, so R>=Lambda/6 and p=h is admissible.

The connected construction with p=h gives B>=hR-2h. Initially each r_i<=R+E/R<=R+0.006 Lambda/a. Consequently

    r_i >= B-sum_{j!=i} r_j >= R-2a-0.006 Lambda >= R/2

by (H) and R>=Lambda/6. Thus s_i<=2an/R+(r_i+1)/2<=14 Lambda, improving the hub incidence count to at least hn-17a Lambda. In particular

    e(H[W]) <= R^2/2+17a Lambda.                        (5)

For *any* ordering of X, a residual rank r_i loses at most h vertices from its (r_i+1)-clique on passage to W. Thus r_i<=h+sqrt(2e(H[W]))<=R+110a, using sqrt(R^2+34a Lambda)<=R+17a Lambda/R and Lambda/R<=6. This also covers ranks <=h trivially. Returning to the original ordering and B>=hR-2h, every r_i>=R-112a^2.

Set A_i=W-N_H(x_i) and rho_i=rho(H[A_i]), independent of ordering. Deleting at most h-1 vertices from a complement graph decreases its component count by at most h-1. Hence

    R-130a^2 <= rho_i <= R+110a,   rho_i >= R/2.         (6)

For the upper bound use (5) and the clique in A_i; for the lower bound use the original r_i estimate and h<=a. Inequality R-130a^2>=R/2 follows from R>=Lambda/6>=10^6 a^2/6.

For every i, (1), (5), (6) imply

    e(H[W])-e(H[A_i])
       <= e(H[W])-binom(rho_i+1,2)
       <= 240 R a^2,                                   (7)
    |A_i|-rho_i-1 <= 480 a^2.

Indeed if rho_i<=R, then (R^2-rho_i^2)/2<=130 R a^2; if rho_i>R this term is negative. The remaining term 17a Lambda<=102aR, which is absorbed by 240 R a^2. Divide by rho_i>=R/2 to obtain the size estimate. In particular R-130a^2<=|A_i|<=R+600a^2.

Let S=union_i A_i. For any u in S-A_i choose one A_j containing it. Within that A_j, u has H-degree >=rho_j>=R/2. These edges lie outside H[A_i], each counted at most twice. By (7),

    |S-A_i| <= 960 a^2.                                (8)

Thus the residuals almost coincide; no enumeration of all exceptional core edges is needed.

## 5. The hubs form a clique: pairwise ordering instead of a large exceptional core

Suppose x,y in X are nonadjacent in H. Delete x first. Its residual graph is induced on A_x plus a subset of X-{x} containing y. In the complement of that residual, y is adjacent to every vertex of A_x intersect A_y, so these vertices and y all lie in one component. The number of remaining vertices is at most |A_x-A_y|+h-2<=960a^2+h-2. Therefore its reduced zero-dimensional rank is <=961a^2. Every other rank is <=R+110a by the all-order bound after (5). This gives

    B(H) <= 961a^2+(h-1)(R+110a)
          <= hR-R+1071a^2,

contrary to B(H)>=hR-2h and R>=10^6 a^2/6. Thus H[X] is a clique. This short argument replaces the former fixed-density false-twin-core asymptotic argument and is important for maintaining the cubic threshold rather than losing further powers of a.

## 6. Sharp connected cost and exact penalty

Since H[X] is a clique, J_i=H[A_i] for every order and r_i=rho_i. Let r=max_i rho_i, choose A=A_i achieving it with size a0, let w=|S-A|, and r_min=min_i rho_i. By (6), r-h>0 and r_min/2-h>0.

Counting exactly the X-incident edges,

    q = hn-binom(h+1,2)+e(H[W])-sum_i |A_i|.

Each vertex of S-A has at least r_min H-neighbors in some A_j, so e(H[W])>=e(H[A])+r_min*w/2. Also sum_i |A_i|<=h(a0+w). Using (1),

    q >= c_h(n,r)+(r-h)(a0-r-1)+(r_min/2-h)w
      >= c_h(n,r).

Hence r<=r_h. If q=c_h(n,r_h) and r=r_h, all displayed inequalities are equalities: a0=r+1, w=0, every A_i=A, and e(H[W])=e(H[A]). Thus A has no H-edge to W-A and none to X, a contradiction to connectedness. Therefore r<=r_h-eta_h, and (2) gives B(H)<=h(r_h-eta_h). This proves the claimed connected exact maximum with Section 2's witnesses.

## 7. Unrestricted maximum

For disconnected H, its independence complex is the join of the component independence complexes. Nonzero H_1 requires exactly two nonempty components of positive ranks p,r, and B=pr. Choose p<=r. Since every vertex in each component has H-degree at least p, p<=2a. If the component of rank r has s>=r+1 vertices, (1) gives

    q>=p(n-s)-binom(p+1,2)+rs-binom(r+1,2)>=c_p(n,r).

If p>a, then q<pn, so the cost expansion implies

    (r-p)^2 < 2p^2+3p-r <= 2p^2+2p,

and p>=2 gives r<3p. Hence B<=3p^2<=12a^2<a Lambda/5, which cannot maximize in light of (3). Thus any disconnected maximizer has p<=floor(a), and r<=r_p. Connected maxima are already no larger than max_p p r_p. Section 2 gives the matching disconnected witnesses. This proves both formulas.

For the stated asymptotic, completing the square in the cost inequality and its strict reverse at r_p+1 gives r_p=R_p+O(a) uniformly in p<=a (also follows from the quadratic formula and sqrt(u+v)<=sqrt(u)+sqrt(v)). Hence both maxima differ from M_0 by O(a^2). The continuous maximum of p sqrt(2n(a-p)) is attained at p=2a/3; rounding p to a neighboring integer gives relative error o(1) as a->infinity. Its value is (2/3)*sqrt(2/3)*a^(3/2)*sqrt(n) = (2/3)*sqrt(2/3)*q^(3/2)/n. Since a^2/(a Lambda)=a/Lambda->0 under (H), this is the asymptotic of both maxima.

## 8. Scope and future directions

The proof is analytic over arbitrary fields; only elementary relative homology, component edge costs and integer inequalities are used. No finite graph search is assumed. The earlier linear-density formula is recovered for a>=2, with a large explicit bound; its compact intervals below 2 and the much stronger p=1,2 effective threshold from [the previous checkpoint](connected-six-layers-effective-agent6.md) remain useful. The new domain q=o(n^(4/3)) goes beyond every fixed linear interval. Targeted public priority search 2026-12-01 found the original Beers–Botnan SoCG 2025 paper and general flag-Betti extremal literature but no matching superlinear exact formula; this is not exhaustive novelty certification. Remaining question: improve the exponent, seek a non-asymptotic structural inequality avoiding the high-rank threshold, and investigate q of order n^(4/3) or larger beyond (H). Independent nonauthor review requested.
