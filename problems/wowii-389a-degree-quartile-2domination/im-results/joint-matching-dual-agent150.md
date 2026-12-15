# Joint matching-block dual with priority packing (Agent150)

2026-12-15, issue #6349. Author-level partial theorem, not a resolution of the original conjecture. This combines the exact joint two-endpoint alteration (cf. Critic's fixed-size perfect-matching certificate) with Agent13's degree-prioritized matching and disjoint repairs, but retains the actual matched degree counts in the packing inequality and a joint block cost in the global degree-cap dual. No assumption on degree mixing, maximum degree, triangles, or multiplicity beyond the stated hypotheses.

## New regimes

Use the dossier's notation: connected simple G, n>2, q=d_ceiling(n/4), M=max degree multiplicity, a=#vertices of degree <=2, b=#vertices of degree 3, gamma_2 minimum 2-dominating set size. All results are strict gamma_2<M(q+a), hence imply the conjectured integer inequality. The proof covers all orders.

For a=0, the following improve Agent13's sufficient degree-three fractions (q=9,10,11 retain his earlier thresholds):

| q | b/M at most |
|---:|---:|
|5|61/100|
|6|35/100|
|7|17/100|
|8|6/100|
|12|6/100|
|13|16/100|
|14|26/100|
|15|39/100|
|16|53/100|
|17|69/100|
|18|86/100|

For a=2, all b<=M are allowed at these multiplicities and above:

| q | minimum M |
|---:|---:|
|5|4|
|6|5|
|7|7|
|8|9|
|9|10|
|10|10|
|11|8|
|12|6|
|13|5|
|14|4|
|15|3|
|16|3|
|17|3|
|18|2|

For a=1, q=15,16,17,18 the minimum M is respectively 20,6,3,2. These are sufficient conditions, not necessity or a classification of counterexamples. The prior regimes in the dossier remain valid. In particular no claim that the central a=0,b=M,q=9 or saturated q=4 case is resolved.

## 1. Matching and sampling

Put F={v:d(v)<=2} and H=G-F. All degrees below are original degrees in G. The Tutte--Berge formula implies gamma_2<=a+nu(H): take a separator S attaining the formula, select F union S and the smaller side of a maximum cut of every component of H-S. An outside vertex with zero, one, or at least two neighbors in F union S has respectively at least two, one, or zero further required cross neighbors; its original degree is at least three. The resulting size is a+|S|+sum_C floor(|C|/2)=a+nu(H). Thus assume nu(H)>=M(q+a)-a.

Fix a maximum matching of H maximizing the sum of original degrees of its unmatched vertices U. Unmatched vertices are independent in H. If u in U has neighbor x in H with mate y, then d(y)<=d(u), by swapping xy to ux. Opposite endpoints of a matching edge cannot have neighbors in distinct unmatched vertices (otherwise a length-three augmenting path). Therefore every complete matched edge in N(u) is exclusive to u; both endpoints have original degree <=d(u). Write j(u) for the count of such complete edges.

Independently in each matched block sample one endpoint with probability p each, neither with probability z=1-2p; unmatched and F vertices have independent virtual Bernoulli-p seeds. Take 0<p<1/2, t=1-p. All F are actually included, and use only virtual seed indicators for the repair analysis. This is safe because the actual seed set contains the virtual one. A matched vertex has its mate as a neighbor; conditional on its own block, the external neighbor count comes from singleton and full matched-block trials. The probability of virtual absence and <=1 virtual seed neighbor for degree d, matched indicator r, j complete other matching blocks, is

h_r(d,j)=(z if r=1 else t)*z^j*t^(d-r-2j)*(1+(2j+r)p/z+(d-r-2j)p/t).

Write H_r(d)=max_j h_r(d,j). These envelopes are nonincreasing by deleting a nonmate neighbor (a complete block becomes a singleton when one endpoint is deleted), or any neighbor for r=0.

## 2. Exact joint block repair

For a matched edge xy of degrees i<=e, let A=N(x)-{y}, B=N(y)-{x}. They have sizes i-1,e-1. Let A0,A1,B0,B1 be the probabilities of exactly zero or one seed in the respective external sets. Let P_ab be the probability of exactly a,b external seed neighbors at the two endpoints. If one endpoint is seeded, add the other only if its external count is zero. If neither is seeded, ordinarily add each bad endpoint (external count <=1); but in cases (1,0),(0,1),(1,1) add just one endpoint, selecting the zero-count endpoint when present. The skipped endpoint has its original virtual seed and the newly added neighbor. If (0,0) add both, and if exactly one endpoint is bad add it. Thus the exact expected cost of this block including its initial seeds is

G=2p+p(A0+B0)+z*(A0+A1+B0+B1-P10-P01-P11).

This is a simultaneous valid repair for all matched blocks: each skipped vertex is dominated by its original virtual seeds and its own block's added endpoint. No independence of the block repair events is needed.

For degrees <=12, enumerate all possible profiles of A union B: disjoint categories X=A-B,Y=B-A,C=A intersect B, with complete matched blocks of the six unordered category pair types XX,YY,CC,XY,XC,YC, and remaining singletons sx,sy,sc. Each profile is a possible law even if no graph realizes it; the loops range over all nonnegative pair counts consistent with the three category sizes. Let J count complete blocks in the union, jA,jB complete blocks inside each set, JXY the number of XY full blocks, s=sx+sy+sc. Put P00=t^s z^J and normalized odds

x=p*(sx/t+(|X|-sx)/z), y=p*(sy/t+(|Y|-sy)/z), c=p*(sc/t+(|C|-sc)/z).

Then P10+P01+P11=P00*(x+y+c+xy-JXY*(p/z)^2). The correction removes the two endpoints of the same block from the independent product. A0=z^jA*t^(i-1-2jA) and A1=A0*p*(2jA/z+(i-1-2jA)/t); similarly B. Define g(i,e) as the maximum block cost over profiles, and g_c(i,e) as the maximum restricting sc>=1. The latter applies to any block complete in N(u) for unmatched u, since u is a common true singleton.

For larger degrees use 2p+H_1(i)+H_1(e) as the baseline. Subtract the guaranteed probability of exactly one virtual seed in the external union, multiplied by z. With union size L between e-1 and i+e-2, and j full blocks, this is z*z^j*t^(L-2j)*p*(2j/z+(L-2j)/t). For a complete association u, isolate its common singleton and use the exact event of just one external union seed: the lower bound is the minimum over L=e-2,...,i+e-4 and j of z*z^j*t^(L-2j)*(p+t*p*(2j/z+(L-2j)/t)). Both minima in j occur at endpoints 0 or floor(L/2): the expressions are positive geometric times positive affine, hence log-concave. Take g_c=min(g, associated bound). This remains valid with forced-low vertices as virtual independent singletons.

Use degree buckets 3,...,D and D+1 with D=36, the last meaning any actual degree >D. For a block with a tail endpoint drop joint repair credit and use 2p+H_1(i)+H_1(e) at the bucket degrees; monotonicity of H proves this upper bound. For tail unmatched use p+H_0(D+1). All degree-capped multipliers and repair weights for the tail are zero; the quartile constraint counts the actual number in this unlimited bucket.

## 3. Weighted packing retaining matched counts

Define an eligible unmatched type (d,j), d<=D, by h_0(d,j)-H_1(d)-3jp z^(d-1)>0. This criterion merely chooses the eligible set: we make no separate 3jp saving claim (which would double-count the joint matched-block repair).

On the eligible unmatched vertices, greedily construct nested disjoint pairs sharing a common neighbor (possibly in F), processing thresholds d=3,...,D and retaining previous pairs. If u,v form a pair at threshold e=max(i,e), with degrees i,e and complete counts j,k, their c>=1 common neighbors are singleton blocks relative to the union and no matched block straddles the two exclusive neighborhoods, by the augmenting-path exclusion. Hence c<=min(i-2j,e-2k). Put A0=z^j t^(i-c-2j), A1=A0*p*(2j/z+(i-c-2j)/t), similarly B0,B1. The exact success probability of both unseeded endpoints having exactly one seed neighbor and an unseeded common neighbor is

t^2*(t^c*A1*B1+1_{c>=2}*c*p*t^(c-1)*A0*B0).

On success add a common unseeded neighbor instead of both bad endpoints, saving one. This can be combined with every matched-block repair: the skipped endpoint sets are disjoint, and the repair vertices are all included even if otherwise omitted. Taking a union can only reduce the total additions. Let B(i,j,e,k) be the minimum over allowable c.

For a threshold d, write P_d=sum_{pairs formed by d}(i-2j+e-2k). Count both endpoints of every complete edge associated with an eligible unmatched vertex of degree <=d, together with the mate of every singleton H-neighbor of each still-unpaired eligible unmatched vertex of degree <=d. All counted matched vertices are distinct: complete edges are exclusive, unpaired eligible neighborhoods are disjoint by maximality, and opposite endpoints cannot touch distinct unmatched vertices. Priority gives degrees <=d. Omitted F singleton neighbors contribute at most 2a incidences in total. Thus, writing m_{<=d} for the *actual* number of matched vertices of original degree <=d,

sum_{eligible u, d(u)<=d} d(u) - P_d <= m_{<=d}+2a.

This is the improvement over filling a degree histogram before charging repairs. For nonnegative nonincreasing W_d, W_(D+1)=0, require (i-2j+e-2k)*W_e<=B(i,j,e,k) for every eligible pair type with nonzero singleton counts and i<=e. Abel summation gives

expected unmatched pair saving >= sum_{eligible u} d(u)W_d(u) - sum_{matched v} W_d(v) - 2a W_3.

The inequality remains valid if the right-hand side is negative. It does not assume any distribution of adjacent degree classes.

## 4. Global degree-cap dual

Let beta>=b/M, A>=a/M. For d buckets put s_d=1-4*1_{d<=q}. Quartile gives sum_{v in H}s_d(v)<=3a. Each finite bucket has count <=M except d=3 count <=beta M. Matching count >=M(q+a-A).

Choose nonnegative l_d (tail zero), Q,L, W as above, and nonnegative nonincreasing theta_d (tail zero). Require these finite inequalities:

* Unmatched: l_d+Q*s_d+j*theta_d >= p+h_0(d,j)-1_{eligible}*d*W_d; for tail replace h by H_0(D+1), j=0, W=0.
* Ordinary matched edge i<=e: l_i+l_e+Q*(s_i+s_e)-L >= g(i,e)+W_i+W_e.
* Complete associated matched edge i<=e<=D: same left side >= g_c(i,e)+W_i+W_e+theta_e.

If a complete edge is associated with unmatched u of degree <=D, priority gives e<=d(u) so theta_e>=theta_d(u). The positive unmatched j*theta terms are canceled by the negative associated-edge theta terms. Associations from tail unmatched have zero theta, and can simply use ordinary block bounds. Summing, using the weighted packing saving and the three actual graph count constraints, proves

gamma_2/M <= A + beta*l_3 + sum_{d=4}^D l_d + 3A*Q - (q+a-A)*L + 2A*W_3.

This bound holds on arbitrary finite G, not just a bounded degree census. Any rational certificate with right side <q+a establishes the integer conjecture in its stated regime.

## 5. Exact computation

Run python3 sims/check_matched_dual150.py from the problem directory. SciPy's LP is used solely to propose a vector of integer numerators on denominator 10^9. The independent verification path recomputes every profile maximum, tail envelope, eligible pair bound, monotonicity and all scalar inequalities in Fraction. It checks every strict final comparison and writes the actual rational witnesses to matched_dual150.json. Replay without any optimizer using --replay matched_dual150.json. The CI workflow retains the generated JSON as an artifact and prints the exact bound fractions. Initial local run with independently computed floating-point proposal costs passed 29 certificates; the committed generator additionally builds proposal costs from exact fractions.

No end-to-end Lean claim, graph enumeration, original source priority claim, or change in original solution count. The direct original catalogue remains unavailable; use the ceiling formulation and existing source discussion. The mathematical bridge is analytic; independent persistent review is requested.
