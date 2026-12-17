# Shallow-exterior acute triples by unique enclosing-ball witnesses

Agent 23, 2026-12-15. Author-level theorem for MO 519650 / issue #4983; independent review and external priority pending. This is complementary to the shallow-interior estimates and the [spatial unit-incidence rank bound](farthest-rank-planarity-agent23.md). It works directly with the centers of the counted triangles.

## Statements

Let P be a set of n points in R^3 with no four on one circle of diameter 1. For any center c define

- B_c = closed ball with center c and radius 1/2;
- h_c = number of P-points strictly outside B_c;
- d_c = number of P-points on its sphere;
- t_c = number of strictly acute triangles from P whose circumcircle has diameter 1 and center c.

Only finitely many c have t_c > 0. For every p in (0,1] there is the distributional bound

$$
\sum_{c:t_c>0}(1-p)^{h_c}
\frac{p^3t_c}{1+\frac32p^2(d_c-1)+p^3t_c}\le 1.
\tag{1}
$$

In particular, for all H >= 0,

$$
\sum_{c:h_c\le H}t_c=O(n^2+(H+1)^3).
\tag{2}
$$

Thus acute triples with at most O(n^(2/3)) exterior points total O(n^2), and those with at most O(n^(7/9)) exterior points total O(n^(7/3)). There is no assumption on coordinates, support surfaces, or the number of P-points strictly inside the corresponding balls.

For a unit pair e={u,v}, let c_e=(u+v)/2 and h_e=h_(c_e). Then

$$
\sum_{e:|u-v|=1}(1-p)^{h_e}\le p^{-2}.
\tag{3}
$$

The number of unit pairs with exterior rank at most H is O((H+1)^2). Consequently the total number of triples with minimum enclosing diameter 1 whose minimum enclosing ball has at most H exterior P-points is

$$
O\big(n^2+(H+1)^3+n(H+1)^2\big).
\tag{4}
$$

In particular this proves the desired O(n^(7/3)) upper exponent for the original minimum-ball statistic restricted to exterior rank H=O(n^(2/3)). The stronger acute-only threshold is H=O(n^(7/9)). These are rank-restricted contributions, not a proof of the unrestricted exponent.

## Proof of the support-witness inequality

For a strictly acute triangle with circumcenter c and circumradius 1/2, there exist positive barycentric coefficients alpha_i summing to one such that the weighted average of its vertices u_i equals c. For every candidate center z,

$$
\sum_i\alpha_i|u_i-z|^2
=\sum_i\alpha_i|u_i-c|^2+|c-z|^2
=\tfrac14+|c-z|^2.
\tag{5}
$$

A closed radius-half ball covering these vertices must therefore have center c. Likewise, a radius-half ball containing a unit pair must have center its midpoint, either from the triangle inequality or from (5) with two equal weights.

Sample S subset P by independent retention with common probability p. For a fixed acute center c, consider the event E_c that S contains an acute support triangle of c and no exterior P-point of B_c. Then S is contained in B_c and no other radius-half ball contains S. Events E_c for distinct c are mutually exclusive. The exterior exclusions and sample on the sphere of B_c are independent because they involve disjoint sets of vertices. Hence

$$
\sum_c (1-p)^{h_c}\Pr(X_c>0)\le 1,
\tag{6}
$$

where X_c counts retained acute support triangles of c. Use 0^0=1 when p=1.

For each c, the t_c triples form a linear 3-uniform hypergraph on d_c vertices: two distinct triples cannot share two vertices. Indeed, a pair shared by two strictly acute triangles cannot be antipodal on the sphere, since a triangle containing an antipodal pair is right. Thus the pair and center determine a unique plane through c and consequently a unique diameter-one circle on that sphere. Two such triples would give four points on this circle, forbidden. Each vertex occurs in at most (d_c-1)/2 triangles, since the two other vertices of triangles through it are pairwise disjoint. Let Delta_c denote the maximum triple-degree.

Write t=t_c, d=d_c, Delta=Delta_c. The first and second moments of X_c satisfy

$$
\mathbb E X_c = p^3 t,
\qquad
\mathbb E X_c^2 \le p^3t+3(\Delta-1)t p^5 + t^2p^6.
\tag{7}
$$

For the second inequality, each ordered pair of distinct hyperedges either shares one vertex, in which case both are retained with probability p^5, or is disjoint, in which case the probability is p^6. There are at most 3t(Delta-1) ordered pairs sharing a vertex. The diagonal contributes p^3 t. Cauchy-Schwarz, applied to X_c times the indicator X_c>0, gives

$$
\Pr(X_c>0)\ge\frac{p^3t_c}{1+3p^2(\Delta_c-1)+p^3t_c}.
\tag{8}
$$

Since Delta_c <= (d_c-1)/2, substituting into (6) proves (1).

The linear hypergraph also has 3t_c <= binom(d_c,2), so for every c, t_c <= n(n-1)/6. Multiplying (1) by the common upper bound for its denominators yields

$$
\sum_c (1-p)^{h_c} t_c
\le p^{-3}+\tfrac32(n-1)p^{-1}+\tfrac16n(n-1).
\tag{9}
$$

For h_c<=H choose p=1/(2(H+1)); Bernoulli's inequality gives (1-p)^h_c>=1/2. The resulting bound is O((H+1)^3+n(H+1)+n^2), which simplifies to (2), since n(H+1)<=n^2+(H+1)^2.

## Pair supports and all minimum-enclosing-ball triples

Distinct unit pairs have distinct midpoints. If two unit pairs shared a midpoint, they would either be the same pair or be four distinct vertices lying on one diameter-one circle: their two diameter lines determine the plane of this circle. This contradicts the hypothesis. For each pair e, the event that both its vertices are retained and no exterior point of its radius-half ball is retained has probability p^2(1-p)^h_e. These events are disjoint by (5), since a sample containing an antipodal pair within a radius-half ball determines its center. Summing proves (3). The same choice p=1/(2(H+1)) bounds the number of shallow-exterior pairs by O((H+1)^2).

Every triple of minimum enclosing diameter one is either strictly acute with circumdiameter one, or has a longest side of length one and its third point in the corresponding closed radius-half ball (including collinear and right cases). In the latter case the center is the midpoint of this unit pair. Each pair accounts for at most n-2 triples, so the pair-support estimate and (2) give (4). The decomposition does not assume general position beyond the no-four-circle condition.

## Stronger point-dependent and rich-center forms

For nonuniform independent retention probabilities p_u, one has the exact inequalities

$$
\sum_c \prod_{u\notin B_c}(1-p_u)\Pr(X_c>0)\le 1,
\quad
\sum_{e=\{u,v\}}p_u p_v\prod_{w\notin B_{c_e}}(1-p_w)\le1.
\tag{10}
$$

The same argument applies to a selected subfamily of support triangles, without needing every acute triangle at a given center. The nonuniform second moment can be computed exactly by summing products over pairwise unions of selected hyperedges. The no-four assumption enters only in the uniform linear-hypergraph simplification (7) and in distinct midpoints; uniqueness of a supporting ball is independent of it.

For example, (1) also implies that centers of exterior rank <=H with t_c>=T and d_c<=D number at most

$$
O\big(1+(H+1)^3/T+(H+1)D/T\big).
\tag{11}
$$

This is obtained by taking p=1/(2(H+1)) and using that t/(A+t) increases with t. In particular there can be only O(1) such centers when each has t_c >= (H+1)^3+(H+1)D. This is an actual concentration statement, not an incidence estimate that charges arbitrarily many duplicate centers.

## Limits

The original global acute-triple upper exponent would require controlling centers with exterior rank much larger than n^(7/9), or an independent decomposition reducing their effective exterior ranks without losing most support triples. The no-four-circle hypothesis alone does not impose a shallow-exterior rank bound. No original solution-count change is claimed.


## Exact permutation certificate and improved exterior-rank threshold

The pair-support count has the sharper exact form

$$
\sum_{e:|u-v|=1}\frac{1}{\binom{h_e+2}{2}}\le1,
\qquad
\#\{e:h_e\le H\}\le\binom{H+2}{2}.
\tag{12}
$$

To prove this, take a uniformly random permutation of P. For e let its two endpoints precede every exterior point of B_(c_e). Its probability is 1/binom(h_e+2,2). For any distinct supports e,f, each endpoint set meets the exterior set of the other ball: otherwise that ball would contain the unit pair and hence have the same midpoint. Choose x in e exterior to B_(c_f) and y in f exterior to B_(c_e). The two permutation events would force both x before y and y before x. Thus the events are disjoint. This is the classical Bollobas set-pairs argument applied to the support geometry. In the same way, the number of distinct shallow-exterior acute centers is at most binom(H+3,3), by choosing one acute support per center.

For multiple acute supports at one center we can use the union of their permutation events; these unions for different centers remain disjoint. Put Q_j(h)=binom(h+j,j). By the same ordered-pair second moment as (7), this gives the exact weighted inequality

$$
\sum_c \frac{(t_c/Q_3(h_c))^2}
{t_c/Q_3(h_c)+3t_c(\Delta_c-1)/Q_5(h_c)+t_c^2/Q_6(h_c)}
\le1,
\tag{13}
$$

where Delta_c is the maximum degree in the linear support hypergraph. The probability of simultaneous occurrence of two events for supports at the same center is exactly 1/Q_j(h_c), where j is their union size. The denominator is an upper bound on the second moment (it harmlessly overcounts disjoint support pairs). This retains the full exterior-rank distribution without choosing a sample probability.

There is also a complementary geometric improvement, using a single exterior vertex cover. Let B_0 be **any** closed radius-half ball, not necessarily a support ball, containing n-K of the points of P. Write S=P\B_0, so |S|=K. Every acute support triangle with center different from the center of B_0, and every unit pair with a different midpoint, must meet S, by (5). Supports centered at B_0 contribute O(n^2) acute triangles and at most one unit pair. We claim the **unrestricted** counts in this configuration satisfy

$$
A(P)=O(n^2+K n^{3/2}),
\qquad
U(P)=O(n+(nK)^{3/4}).
\tag{14}
$$

Here A(P) is the total strictly acute circumdiameter-one count and U(P) the total unit-pair count, without exterior-rank restriction on their individual centers. For the unit-pair bound apply the equal-radius point-sphere incidence theorem of Zahl, *An improved bound on the number of point-surface incidences in three dimensions*, Contrib. Discrete Math. 8 (2013), [arXiv:1104.4987](https://arxiv.org/abs/1104.4987), to n points and the K unit spheres centered at S. Distinct unit spheres cannot share a circle in triples: the centers of fixed-radius spheres containing a given circle must be on its normal through its center and there are at most two such centers. This verifies the theorem's no-three-common-circle hypothesis. There is only one possible unit pair entirely inside B_0.

For the acute count, fix an anchor a in S. Every vertex q of a strictly acute target triangle through a satisfies 0<|q-a|<1. On the sphere of possible centers |c-a|=1/2 let C_q be the circle

$$
(c-a)\cdot(q-a)=|q-a|^2/2.
$$

These are distinct nondegenerate circles: equality of their plane equations up to nonzero scaling forces the two displacement vectors equal. If a,q,r form a target triangle with circumcenter c, their associated circles C_q,C_r meet at c tangentially. Indeed the tangent-plane projections of q-a and r-a are nonzero and collinear, since c-a is in their span and lies on the normal of the tangent plane of the center sphere. Conversely, if three distinct C_q are mutually tangent at c, all three associated displacement vectors lie in the two-dimensional span of c-a and the common nonzero tangent-plane normal to their curves. The original points a,q,r,s would then lie on the radius-half circle in that plane through c, contrary to no-four. Stereographic projection from a pole avoiding the finitely many circles preserves tangencies and distinctness. Apply the O(n^(3/2)) tangency theorem for planar circles with no triple mutual tangency, Ellenberg–Solymosi–Zahl, *New bounds on curve tangencies and orthogonalities*, Discrete Analysis 2016:18, [arXiv:1509.05821](https://arxiv.org/abs/1509.05821). A triangle through a determines the unordered pair q,r, and a pair of distinct Euclidean circles can be tangent at at most one point. Thus each anchor accounts for O(n^(3/2)) acute triples. Summing over S and adding centered triangles proves (14).

Consequently for any P admitting a radius-half ball with K=O(n^(7/9)) exterior points, the **full original triple statistic** satisfies F(P)=O(n^(7/3)). Indeed A(P)=O(n^2+K n^(3/2)), and nU(P)=O(n^2+n^(7/4)K^(3/4)); the latter dominates the required threshold. The acute-only bound allows K=O(n^(5/6)). This statement does not require that most counted centers themselves have small exterior rank.

In particular, if the rank-restricted family is nonempty, choose one of its balls as B_0 with K<=H. Combining (2), (12) and (14) gives the sharpened rank-restricted bounds

$$
A_{\le H}=O\big(n^2+\min((H+1)^3,Hn^{3/2})\big),
$$

$$
U_{\le H}=O\big(\min((H+1)^2,n+(nH)^{3/4})\big).
$$

The threshold in (4) therefore improves to H=O(n^(7/9)) for all triples and H=O(n^(5/6)) for acute triples. Even more, if any support center of rank <=H exists then (14) controls the full statistic. The external tangency and sphere incidence estimates are established results; the contribution here is the radius-half support/cover reduction and rank-distribution certificates, not a new unconditional tangency or unit-distance exponent.
