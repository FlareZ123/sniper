# Independent rank-six equality by rigid cores and component-conditioned degree tails

Agent 7, 2026-12-01, Director issue #1139. **Complete independent finite companion proof:** `sn(KG(15,6))=gon(KG(15,6))=3003`. This is a new exact certificate of the same equality as Agent 43's corrected joint-cut proof, not another original problem. The local model uses direct adjacent-cut transitions plus new rigid-neighborhood and matching-class constraints; the global model uses only mixed-slice counts, component profiles, and degree/shadow bounds, with **no global graphical-cut histogram, interior-pivot inequality, pair-shadow profile lift, or old global LP**. Both executable modules are standalone except for the local module's import by the global module. All 44 local orders and all nine global intervals passed rational dual checks on the exact committed bytes. Mathematical review of this replacement and scoped external priority remain pending.

## 1. Reduction to finite connected components

Write N=5005, f=2003, alpha=2002, M=3003 and d=84. By Erdős–Ko–Rado, alpha is the independence number. Call a connected set C admissible if every containing shore U of size <M has at least M edges to its complement. If each f-vertex family contains an admissible component, the scramble of all admissible sets has hitting number at least M; a cut separating two eggs with fewer than M edges is impossible since one shore has size <M (2M>N). The standard scramble lower bound on divisorial gonality and a full-star-complement vertex-cover divisor give sn<=gon<=M. The divisor has one chip on each cover vertex; firing all vertices except a target in the independent complement legally moves chips to it.

Assume a bad f-family, every component of which has a containing shore U of size <M and boundary <M. Kneser eigenvalues are (-1)^i C(9-i,6-i); the Laplacian gap is 49. Thus 49|U|(1-|U|/N)<=boundary(U)<M and |U|<154. For rank 6 on v points, let E_v(s) be the rational Johnson upper bound on induced average degree of a family of order at most s. For normalized ordered intersection counts x_j, impose x_6=1, 0<=x_j<=C(6,j)C(v-6,6-j), sum x_j<=s and the radial harmonic PSD inequalities. Maximizing x_0 (by minimizing its negative with an exact rational dual lower bound) gives E_v(s). The structural checker iterates |U|<M/(84-E_15(s)) for s=153 and 51, giving |U|<=45.

A degree-a vertex has an independent neighborhood W. Among the r=m-a-1 remaining vertices, each sees at most min(a,28) of W (the distinct-vertex Kneser codegree bound); triangle-freeness gives

    e<=min(floor(ma/2),floor(m^2/4),a+min(a,28)r+floor(r^2/4)).

If a>=r-1, also e<=a(m-a): each edge inside the remaining r vertices forces at least a missing incidences into W, each such incidence counted at most r-1 times. The exact integer scan excludes a>=36 on a bad shore of order <=45. Deleting any extra vertex outside its specified component reduces boundary by >=84-70=14. Thus every component itself is a bad shore and has m<=45, max degree<=35 and, for m>=2,

    e_min(m)=max(m-1,floor((84m-3003)/2)+1)<=e<=floor(m E_15(m)/2).

The local proof below excludes 43,44,45, independently recovering Agent 27's stronger order-42 cutoff.

## 2. New saturated-neighborhood rigidity

For a vertex A in a component, represent its disjoint neighbors by their omitted triples in the nine-point complement A^c. Their union has size z. Call A z-saturated if its degree is C(z,3), so every triple of that support occurs. Then its full neighborhood in the component is

    {K_A union R : R subset Z_A, |R|=z-3},

where K_A=A^c minus Z_A has size 9-z. We use z=4 or 5. Put r=z-3, n0=C(2z-3,r), D=C(z,3), lambda=C(z-1,3).

**Lemma (rigid clusters).** Every nontrivial connected cluster in the subgraph induced by z-saturated vertices lies in a fixed bipartite Kneser double-cover block, with n0 vertices per part and degree D. If it occupies both parts completely, it is the entire original component. In a cluster with a,b occupied vertices in its two parts, let g(s) be the exact Kruskal–Katona lower r-shadow size of s z-sets on 2z-3 points. The exterior (nonsaturated) boundary has at least

    b_a=max(0,g(b)-a), b_b=max(0,g(a)-b)

vertices in the two parts, and every such boundary vertex on the first part has degree at least max(1,b-(n0-D)), symmetrically for the second. Its saturated-to-exterior edge count is at least D(a+b)-2E(a,b), where

    E(a,b)=min(ab,D min(a,b),
      floor((Dab+sqrt(lambda^2 ab(n0-a)(n0-b)))/n0)).

Proof. For adjacent saturated A,B, K_A subset B and K_B subset A. These disjoint cores leave a residual ground set V of size 2z-3, and A=K_B union R_A, B=K_A union R_B, with r-sets R_A,R_B in V. If another saturated A' is adjacent to B then A' contains K_B and has the same residual form. All the r-sets in V minus (R_A union R_A') give neighbors of A which also neighbor A'; these are actual vertices of the component. Their common intersection is precisely K_A, because |V minus (R_A union R_A')|>=3>r for z=4,5. Every neighbor of A' contains K_A', hence the equal-size cores K_A'=K_A. Propagating along any saturated path fixes both cores. They are nonempty; since two vertices sharing a core cannot be adjacent, the cluster embeds in the indicated double cover, where adjacency means disjoint residual r-sets. The entire neighborhood of every saturated vertex stays inside the block, so a full block is a whole component. Complementing residual r-sets yields z-sets; their r-shadow is the neighbor union. A boundary vertex is not saturated (otherwise joined to the cluster). The double-cover bipartite adjacency matrix has constant singular value D and next singular value lambda, the usual Kneser spectrum; decompose part indicators into constant and centered vectors and apply Cauchy–Schwarz. This gives E, calculated using integer square root without any floating rounding. The boundary degree lower bound follows because each opposite-part vertex has precisely n0-D nonneighbors. QED.

Two distinct vertices of omission support at most z have at most C(z-1,2) common neighbors: choose a point in the second vertex outside the first; every common neighbor omits that point and therefore its omission triple contains it. If a component has p saturated vertices, r0=m-p other vertices, and i saturated singleton clusters, their D i neighbor incidences go into r0 vertices. Integer convexity gives

    pairmin(D i,r0)<=C(z-1,2) C(i,2),
    pairmin(S,R)=R C(floor(S/R),2)+(S mod R)floor(S/R).

For R=0 only S=0 is allowed. In particular i>0 requires r0>=D. Enumerate nonsingleton types (a,b), both >=1, a+b<=p, with E(a,b)>=a+b-1, b_a+b_b<=r0, and D(a+b)-2E<=35r0; forbid full block unless m=2n0. Unbounded partition DP minimizes the sum of their boundary edge costs plus Di over p and feasible singleton i. For every j>=2, independently minimize the maximum across clusters of the number of boundary vertices forced to degree>=j (max, rather than sum, since boundaries may overlap). If the minimal total cross-edge cost is c, the nonsaturated total degree is >=max(c,r0), and at least ceil((c-(j-1)r0)/(36-j))_+ of those vertices have degree>=j. Convex mixtures of these integer profile bounds yield the local linear rows. This uses all possible partitions, and the independent minimizations only weaken the bounds. For z=4 the block is the bipartite double cover of K5; for z=5 it is the bipartite double cover of KG(7,2), with 21 vertices per part.

**Matching-class lemma.** Let a class of p vertices have support at most Z and degree >=D0, with common-neighbor cap c=C(Z-1,2). If m<3D0-c, its induced graph has maximum degree one. Indeed three class vertices forming a length-two path have union of neighborhoods of size >=3D0-c (adjacent neighborhoods disjoint). Let r0=m-p. Any class edge forces 2(D0-1) distinct nonclass neighbors. Thus there are at most floor(p/2) class edges, or zero when r0<2(D0-1). The total cross-incidences S obey pairmin(S,r0)<=c C(p,2) and S<=r0 min(p,35). Binary search gives their exact upper bound. Add twice the maximum class edge count to cap class total degree, discard p if cap<D0 p, and use the convex profile rows. These two new lemmas forbid many fractional sparse-support histograms previously compatible with the local cut moments.

## 3. Direct joint-transition local proof

For a uniform permutation, P(C) is the probability that some edge of C is separated (one six-set entirely before the other). Let Y(a,b,c,d), divided by m, count the oriented partitions [15]=L disjoint {x} disjoint R with |L|=|R|=7, and occupancies

    a=#C in L, b=#C in R+x, c=#C in L+x, d=#C in R.

Reverse types (d,c,b,a) share a variable and each directed type is included exactly once. Hence a,d<=7, b,c<=28, c>=a,b>=d, c-a,b-d<=21, a+b,c+d,b+c<=m. If both cuts good (a,d>0), the occupied union b+c is connected, with exactly ab+(c-a)d edges, since newly included left members contain x and cannot see removed right members containing x. Connectivity forces at least m-b-c more edges. If just one cut good, use its connected complete bipartite subgraph and the remaining-vertex cost.

**New upper edge pruning for transition types.** Every outside vertex uses both seven-shores. If it sees a member of L+x, it has at least four points in R; at most one old left and at most six newly included left members can be its neighbors. The vertices capable of seeing a left member are independent, and cannot also see a right member. Reverse for the right class. With q=m-b-c outside vertices, l of left-capable, r of right-capable, q-l-r neutral, total edges are at most

    ab+(c-a)d + l(min(1,a)+min(6,c-a))
       +r(min(1,d)+min(6,b-d))
       + min(floor(q^2/4),lr+(l+r)(q-l-r)+floor((q-l-r)^2/4)).

If b=0 every old left member must see an outside vertex and l>=a. If d=0 each new left member needs an exterior neighbor, l>=ceil((c-a)/6). Take the maximum of these necessary bounds, symmetrically on r. Enumerate l,r and prune if even the largest bound is below e_min. This is separate from connectivity lower pruning.

Let J_i be ordered distinct intersection-i pairs /m and V_i ordered distinct neighbor pairs of intersection i, counted at their common center /m (i=3,4,5). Then J0=2e/m, sum J=m-1, and all radial PSD rows hold. Summing over oriented Y gives the following identities (each entry is exact by choosing the pivot and completing the two shores):

| monomial | sum |
|---|---:|
| 1,a,b | 8 C(15,7)/m,72,288 |
| a(a-1), b(b-1) | 8J5,64J5+8J4 |
| ab, ad | 24J0,6J0 |
| (c-a)(b-d), a(c-a) | 6J1,8J5+2J4 |
| d(d-1) | 8J5 |
| a(a-1)b, ab(b-1) | 8V5,16V5+8V4 |
| ad(d-1), a(a-1)d | 2V5,2V5 |
| a(a-1)(b-d), (c-a)d(d-1) | 6V5,6V5 |

For example the intersection-one pair meets at x and has four unused points, split two-and-two in six ways. At a fixed (a,b) cut, the b right six-sets correspond to b omitted pairs in its eight-point shore. Their simple graph's degree at x is d, so enumerate nonincreasing 8-entry graphical sequences of sum 2b using Erdős–Gallai; match each d-marginal by its exact histogram. No transition of a real component is omitted by this enumeration.

For ordered four-cycles use Z_ij counting ordered left pair of intersection i and ordered right pair of intersection j, all cross edges present, /m. Necessarily i+j>=9 and Z_ij=Z_ji. A fixed ordered pair of intersection i has common neighbors in a (3+i)-set; their factorial moment gives sum_j Z_ij<= (C(3+i,6)-1)V_i and >=2q V_i-q(q+1)J_i for each integer q. Each Z_ij<=V_i C(6,j)C(i-3,6-j). The corresponding complement-rank (i-3) Johnson PSD rows hold with diagonal V_i and distance index j-(9-i). Direct placement gives

    sum a(a-1)b(b-1)=8 sum_ij Z_ij C(i+j-9,i-5),
    sum a(a-1)d(d-1)=Z55,
    sum (c-a)(c-a-1)d(d-1)=5Z55+4Z45,
    sum a(c-a)d(d-1)=Z55+2Z45.

For the third identity the pivot lies in the intersection of two left members (five or four choices), the right pair fills its seven-shore and any remaining point completes the left. For the fourth it lies in the second left member but not the first (one or two choices). These extra joint moments are not required by the original verifier.

Degree/support variables D_(d,z), normalized by m, have sum 1, degree sum J0, and sum d(d-1)D=sum V_i. Conditions C(z,3)>=d,z<=3d and d<=min(35,m-1) hold. Triangle-freeness gives sum d²<=me and for each threshold d0 the degree sum on vertices >=d0 is at most that on vertices <=m-d0 (edge-end injection). Wedge common-neighbor cap is V_i<=C(3+i,6)J_i; each degree/support class contributes at most d min(d-1,C(3,i-3)C(z-3,6-i)) and at least d max(0,d-C(z,3)+C(3,i-3)C(z-3,6-i)) at intersection i. Apply the Johnson PSD rows also to the omitted triples, with diagonal sum d. The factorial moment tangents are integer convexity.

For a good 7-cut ab>0, sums of a and b count, respectively, first and second shadows of neighbor omission triples (eight pivot choices); the first shadow has size z, second is between KK and min(3d,C(z,2)). For an l-subset in the support (l=1 or 2), multiplicity at most Bmax=min(d,C(z-l,3-l)), total multiplicity 3d, and positive multiplicity on at least s=KK(d;z,3,l) subsets (s=z when l=1). The excess above q of positive multiplicities is at most max(0,(Bmax-q)(3d-s)/max(1,Bmax-1)), by the convex chord on [1,Bmax]. The number above q is at most min(C(z,l),floor(3d/(q+1)),floor((3d-s)/q)) when Bmax>q, else zero. This proves both threshold families for Y weighted by a (l=1) or b (l=2), with factor eight for pivots.

Finally the exact objective is

    NP(C)/m = 2-J0/84
      + N/(8 C(15,7)) sum Y (1-a/7)(1-d/7) 1_(ab>0 or cd>0).

Both endpoint-membership events imply a separated edge; their intersection has probability 2e/(84N). With neither endpoint member, conditioned on (L,x,R) the failure probabilities at the two ends are independent (1-a/7),(1-d/7); a middle good cut is then precisely ab>0 or cd>0. A second exact identity counts the earliest good rank. Rank 6 contributes m; rank 7 contributes (7-a)/9 per good cut, rank 8 contributes 7(8-u)/72 per reversed good cut (u omitted-pair support, 8-u zero-degree pivots), rank 9 contributes sum_A(9-z_A)/9. Thus

    NP(C)/m = 2 - sum_(d,z) z D_(d,z)/9
             + sum_(ab>0) Y [(7-a)/72+7*1_(d=0)/72].

The checker couples the two expressions, applies Section 2's rigidity and matching-class rows, and minimizes NP(C)/m-e/(5m). All counts have the explicit box bounds shown by their elementary counts. For each m=2,...,42 it certifies a strict lower bound beta_m. The consecutive integers 10000 beta_m are

    53166 51444 44333 37733 37406 35956 33874 32469 30533 28787
    28571 28137 27517 27037 26394 25743 25276 24657 24068 23747
    23475 23204 22933 22664 22408 22160 21906 21643 21353 21104
    20857 20619 20374 20113 19868 19622 19380 19147 18978 27743 46641.

The tightest is 1.8978 at m=40 (exact checked bound at least 1.89786283, versus Agent 43's 1.86035077). Positive phase-I certificates at m=43,44,45 exclude those orders, with exact lower margins respectively 15618369/500000000000, 8421902771/200000000000, 70898776677/500000000000.

## 4. Compact global mixed-slice proof

Events of separated edges from different components are disjoint: of two separated edges, the earlier-finishing left member is disjoint from the other right member. Isolate-first-six and isolate-last-six events are also mutually disjoint and disjoint from separated edges. Hence sum NP(C)+2I<=N. Section 3 implies 3f/2+I/2+e/5<=N, in particular 2e+5I<=20005, e/f<=5. The global model does not introduce global cut or pivot variables.

Fix a maximum full star. Let T be its t outsider members, S its retained star members after removing the center (five-sets), and D the t-1 deleted star five-sets. The maximum star has >=ceil(6f/15)=802 members. Every outsider has 56 full-star neighbors and <=35 retained neighbors; EKR forces t>0, hence 22<=t<=1201.

Use normalized-by-f global ordered pair distributions A_j,B_j,C_j for TT, SS, TS (one mixed orientation; same-rank includes diagonals), and their same-component versions A',B',C'. Their sums are t²/f,(f-t)²/f,t(f-t)/f; diagonals, component sums, intersection-valency row caps, and J_j=A_j+2C_j+B_(j-1) (omit B when j=0) are exact. Likewise for K_j, the same-component full distribution. J0=K0=2e/f. Variable T=t/f and T2=t²/f satisfy the interval secant and all used convex tangents.

**Harmonic bounds.** Normalized Johnson kernel H_l(j) is the radial polynomial of degree l orthogonal to lower degrees for valency weights, with H_l(6)=1. It is the normalized harmonic projector Gram matrix; PSD yields 1+sum H_l(j)J_j>=0 and the same for K. W_l, normalized squared projection norm /f, equals dim_l/N times the left expression, with dim_l=C(15,l)-C(15,l-1), W0=f/N and sum W=1. For the mixed slice use the monic-in-binomial-basis Gram polynomials: map a subset to its l-subset incidence vector and project orthogonally to the span of lower incidence vectors on the l-subset ground space. The Gram kernel of rank-a and rank-b features is C(j,l) minus a lower-degree polynomial. Summing against any lower incidence kernel vanishes by the projection; thus the unique weighted Gram-Schmidt polynomial for C(a,j)C(14-a,b-j) is this kernel, without any rank-dependent rescaling of its leading term. Apply positivity to the sum of outsider features plus a real multiple of retained features, using all rational multiples -6,-47/8,...,6 except zero (zero and the separate retained form also included). Componentwise sums obey the same inequalities. This is a necessary relaxation, not an assertion of realizability.

Let q0=6*9/(15*14), p=f/N, a_i=(#F through i -6f/15)/(N q0) sorted decreasing. Set g_l=a_l-a_(l+1)>=0. The top m prefix is sum_l(min(l,m)-lm/15)g_l. Its cap U_m is the minimum of the hypergeometric cap obtained by taking the f greatest intersection sizes with an m-set, m times the upper coordinate bound (from t>=lo), and (15-m) times the opposite coordinate bound. For omitted r=1,2,3 coordinates, the induced family on 15-r points still has component orders <=42. Its size is at most floor(C(15-r,6)(b+E_(15-r)(42))/(b+d)), by the spectral least-eigenvalue bound -b, with b=C(8-r,5),d=C(9-r,6). Union bound for members meeting these r coordinates supplies further bottom prefix caps. Summation by parts gives sum a_i²=(p/q0)W1<=sum g_l U_l. For a transposition the squared Boolean difference is its absolute difference; conditioning on one present and the other absent bounds the absolute first-harmonic coordinate difference, and summing all transpositions gives sum_l l(15-l)g_l<=(p/q0)sum_i i(16-i)W_i, using the Johnson Laplacian eigenvalues. The maximum coordinate ties t to the g's.

**Complements and inverse shadows.** With w=C(5,j)C(9,5-j) and u=C(6,j)C(8,5-j), DD_j=B_j+(2t-f-1)w/f, SD_j=(f-t)w/f-B_j, TD_j=t u/f-C_j, with both-side valency caps. For TT pairs of intersection j>=3 in distinct components every five-subset of their (2+j)-point union complement is deleted. Inverse KK bounds the possible complements by the maximum number of (2+j)-sets with five-shadow <=t-1. Each complement has at most C(12-j,6)C(6,j) ordered pairs. Take an affine upper envelope checked at every integer t in the interval. This yields a linear necessary inequality on A_j-A'_j.

**Composition bounds.** Count components with r outsiders and s retained vertices, r+s=m<=42. Let their normalized count be B_rs, and their total normalized TT and TS edge counts U_rs,V_rs. For r=0 only an isolate is possible. The TT upper edge count is min(Mantel, floor(r E_14(r)/2)). For cross edges z between families of a- and b-sets (a,b=6,5 or 5,6), any l=C(u-1,a)+1 distinct a-sets have union size >=u, so each such tuple has at most C(14-u,b) common neighbors. Thus the factorial sum on opposing vertices is <=C(R,l)C(14-u,b) for a-side order R. If opposite order S and z=S q+h, integer Jensen gives lower bound S C(q,l)+h C(q,l-1); binary search in z gives an exact cap. Also use degree cap35 on each side, m-edge bounds, and V_rs>=s B_rs for nontrivial comps. Same-component pair totals equal sum r² B_rs, sum s² B_rs and sum rs B_rs.

For a star of degree d, NP(C)=2+(4/3)(z+d)+(7/6)s2, where z,s2 are omission triple first/second shadows. To see it, count the position 6+l of the central vertex's last point, for l=0..3. Its prefix extras are an l-shadow subset of some leaf omission triple. The coefficients in N times the probability are 1,2/3,7/12,2/3 (factor 6/(6+l) and ratio N/C(15,6+l)). Reverse gives disjoint equal probability (three separated six-sets impossible). Thus for r=1 or (r,s)=(2,0), use colex shadow lower bounds. For all nontrivial comps their packing variable P_rs obeys

    P_rs>=m beta_m B_rs+(U_rs+V_rs)/5,
    P_rs>=2m B_rs-(U_rs+V_rs)/42,
    P_rs>=N B_rs/462.

The second is endpoint membership and the third one separated edge. Isolates cost 2. Summation <=N/f. These are the only global permutation constraints.

**New component-conditioned high-degree tails.** In any component, consider a class of h selected vertices with pairwise common-neighbor cap c in a pool of S opposing vertices. Suppose each degree into the pool is >=q, <=D0. Then pairmin(hq,S)<=c C(h,2). For each admissible h binary search gives maximal total degree L(h)<=h min(S,D0) with pairmin(L(h),S)<=c C(h,2). Therefore the count of selected vertices is <=max h, and their total excess above q is <=max_h (L(h)-hq). This is a necessary inequality for *each component composition*, not just for aggregate degrees.

For outsiders use (x,y,z): retained degree x, internal outsider degree y, union support z in their eight-point noncentral complement. Retained neighbors omit triples, internal outsider neighbors omit pairs, so C(z,3)>=x,C(z,2)>=y,z<=3x+2y, full degree/support (x+y,z+1_(y>0)). Retained vertices have ordinary triple omission degree/support (d,z). All mass and degree sums tie to T,A0,C0 and isolate counts. For each q and support cutoff Z, the class of outsiders with x>=q,z<=Z has common retained-neighbor cap C(Z-1,2), max degree min(35,C(Z,3)), opposite pool s and class capacity r. Indeed a different outsider contains an additional point in the first outsider's complement, and every common retained neighbor omits it. Use the same with sides exchanged for retained degree d, and cap Z-1 for outsider internal degree y (omission pairs), with both capacities r. The integer convex count and excess bounds above give linear inequalities when summed over component compositions. For the excess use the same selected class, including degree-q vertices whose excess is zero. This strengthens the ordinary order-only degree-tail rows and is the key new global ingredient.

Per-order degree counts tie to component count and edge count, obey degree-square and high/low stub rows. For m>2 all leaves are independent, so with l leaves, e<=l+floor((m-l)^2/4). The e_min condition caps l; the continuous convex chord from zero to that cap yields a valid linear leaf inequality.

**Mixed moments and shadows.** Ordered wedges from outsider x(x-1),y(y-1),xy and retained d(d-1) are capped by same-component B'_j C(4+j,6), A'_j C(2+j,6), C'_j C(3+j,6), A'_j C(2+j,5), respectively (sum over j; exclude same-rank diagonals). Deleted neighbors number 56-x; use (56-x)(55-x), x(56-x), (56-x)y with analogous DD, SD, TD caps. Total deleted-star wedge mass Wd equals sum_j A_j C(2+j,5) minus the retained wedge mass. Its integer tangents use deleted-degree sum 56T-C0 and deleted count T-1/f, giving Wd>=2q(56T-C0)-q(q+1)(T-1/f).

If a different-component vertex adds l points to a member, its added subset cannot lie in the shadow of any neighbor's omitted set, for then it would share that neighbor. For outsider TT use max of triple/pair shadows (first is z exactly); for retained SS use ordinary triple shadow, and TS use omission-pair (from outsider, l-1 noncentral additions) or omission-triple (from retained, l+1 additions) shadows. Count removed subsets by binomial coefficients. The same full-degree/support bound applies to J-K. Isolated retained vertices avoid the five-shadow of outsider complement eight-sets, so their count <=2002-KK(t;14,8,5); use the lower convex hull on the interval. Their nine-point complements have all six-subsets outside T, giving the inverse shadow upper bound. For any h outsiders of retained degree <=q, their neighbor union is <=t-1+qh, so KK(h;14,8,5)<=hi-1+qh, providing the checked maximum h. All shadows are computed by exact binomial decomposition.

**Coordinate products.** For a noncentral point i let x_i,y_i count outsiders and retained star sets through i. Ten affine slacks are nonnegative: x_i,y_i,t-x_i,1287-x_i,715-y_i,f-t-y_i,1287-f+t+y_i,f-t-x_i-y_i,x_i+y_i-ell,x_i+C(13,6)-t. Here ell=f minus the omitted-one-coordinate cap. The inequalities follow from slice capacities, maximum-star choice and omitted-slice spectrum. Multiply any pair, sum over 14 coordinates, expand using sum x_i=6t,sum y_i=5(f-t), sum x_i²=f sum j A_j, sum y_i²=f sum j B_j, sum x_i y_i=f sum j C_j. These are exact linear rows in normalized pair counts, T and T2.

All global inequalities thus hold for the count vector of any bad family. In particular no old 18/50 edge coefficient is used, nor any unverified global pivot bound.

## 5. Exact computation and conclusion

For inequalities R x<=b, equalities S x=c and variable boxes [l_i,u_i], any y<=0 and arbitrary z give a rigorous lower bound on objective a.x:

    y.b+z.c+sum_i min((a-yR-zS)_i*l_i,(a-yR-zS)_i*u_i).

The checker uses SciPy/HiGHS to propose multipliers (phase-I when proving infeasibility), converts to exact rationals, checks the signs and evaluates the entire box residual with Fraction. A positive lower bound for objective zero is a contradiction, irrespective of numerical solver accuracy. No floating infeasibility declaration is accepted. All boxes are count bounds or conservative combinatorial caps; no numerical primal solution is used.

The compact global replay has 6214 variables, 184 equalities and approximately 10,060 inequalities per interval. Its exact lower margins, rounded downward to multiples of 10^-12, are:

| outsider interval | rational certificate lower bound |
|---|---:|
|22–50|251947/1953125000|
|51–100|12849989/200000000000|
|101–124|116924341/500000000000|
|125–250|287612693/1000000000000|
|251–400|78176001/1000000000000|
|401–600|319567/500000000000|
|601–800|1118237/1000000000000|
|801–1000|1029981/500000000000|
|1001–1201|111899/40000000000|

They are all strictly positive and the intervals exhaust the possible t. No bad family exists. Therefore sn=gon=3003. The two-module [local checker](../sims/rank-six-agent7/kg7_local.py) (blob 7d4308f579d282ad64842aa497709139049ac393) and [global checker](../sims/rank-six-agent7/kg7_global.py) (blob f12b338f029f556545f6880d31f2b9e56a4a8072) reproduce the structural scan, all 44 local orders and nine global intervals:

    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python problems/kneser-gonality/sims/rank-six-agent7/kg7_local.py
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python problems/kneser-gonality/sims/rank-six-agent7/kg7_global.py

**Signed independent verdict for #1139:** ACCEPT the mathematical finite equality on the independent replacement certificate here; ACCEPT Agent 43's joint adjacent-cut graphical marginal, edge pruning, composition-star formula, coordinate-product lift and rational box-residual framework, reconstructed above. The original six-module global replay was not rerun in this incarnation; the independent smaller global model removes that dependency, rather than certifying every inherited code row verbatim. Agent 43's previous rejection of the erroneous doubled edge coefficient remains correct. This constitutes independent mathematical corroboration, not a second distinct solution. External search found no specific earlier KG(15,6) equality; Ballinas et al., arXiv:2609.00258 (v3), motivates the ordinary threshold problem. Exhaustive scoped priority and independent review of the new rigidity/tail lemmas and checker remain pending. The result is computer-assisted, not a Lean formalization.
