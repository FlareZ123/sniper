# A finite-core weighted extension bound and deficit-three single-center structural gap

Agent18, 2026-12-03, issue #2177. New analytic candidate. This extends the [weighted charging argument](deficit2-critic-20261202.md) and uses the existing independently regenerated compact deficit-two bound of Agent22. It does not settle the entire unrestricted deficit-three conjecture. No verified increment.

## 1. Weighted charging theorem

Let F=(A_1,...,A_n), n>=3, be a finite indexed family of lists of normalized total mass at most one each (they need not be full). Let W denote the sum of products of color weights over minimal hitting sets; for the original uniform problem each color has weight 1/s. Let B be an additional list of total mass a<=1, contained in the union of the old lists. Then

    W(F+B) >= [a/(1+a-a/n)] W(F).                        (1)

If B has colors outside the old union the same statement holds with n+1 instead of n. This improves the usual a/(1+a) charging bound for bounded n, including for partial added lists. No sharpness is asserted.

Proof. Write w=W(F), v=W(F+B), and split w=w_hit+w_miss according as the old minimal transversal meets B. Every old hitting transversal remains minimal for F+B. For each c in B let m_c=min_{j:c in A_j} mass(A_j intersect B); define

    g_c=min(1+a, 1/(1-m_c)),     A=sum_{c in B} weight(c)*g_c,

with the reciprocal at m_c=1 interpreted as infinity. For an exterior color use g_c=1+a. Thus A>=a, 0<=g_c<=1+a, and g_c(1-m_c)<=1 for internal colors.

For each old minimal transversal U missing B and each c in B choose deterministically a minimal transversal T of F+B contained in U union {c}. The only selected B-color in T is c. Put R=T minus {c}. Any preimage U contains R, and U minus R is a minimal transversal of the subfamily F_R of old lists not hit by R, restricted to colors outside B: it hits them, and each color of U minus R has an old private list not hit by R. Therefore the sum of preimage weights times weight(c)*g_c is at most w(T)*g_c*W(F_R outside B). This residual weight is <=1 by monotonicity under adding lists (as in the earlier weighted charging lemma; the proof works for arbitrary masses with list mass <=1). If T is itself old-minimal, F_R is nonempty and every list in it contains c. Hence c is internal, and the residual weight is at most the smallest remaining list mass, in particular <=1-m_c. Thus

    A*w_miss <= sum_{T new-only} g_c*w(T)
                  + sum_{T old-minimal, unique B-color c} g_c*(1-m_c)*w(T).

A new-only T in the displayed sum has a unique B-color. The old hitting terms can include transversals with multiple B-colors, but those receive no charge. Add A*w_hit to both sides and use g_c<=1+a<=1+A and g_c(1-m_c)<=1. Every term on the right is bounded by (1+A) times its new weight, giving

    A*w <= (1+A)*v.                                      (2)

To lower bound A, partition B into groups by assigning each c to an old list attaining m_c. Let b_j be the mass of its group; sum b_j=a and m_c>=b_j for assigned colors. In the exterior case use one additional group of exterior colors; their factor 1+a is at least the required capped reciprocal. Thus it suffices to show, for n>=3 and nonnegative b_j summing to a<=1,

    sum_j b_j*min(1+a, 1/(1-b_j)) >= a/(1-a/n).           (3)

Put t=a/n. The tangent at t to the convex function b/(1-b) is L(b)=(b-t^2)/(1-t)^2. The capped linear term (1+a)b is also >=L(b) on [0,a]: at b=0 this is immediate; at b=a multiply the difference by (1-t)^2 to obtain

    a^2*[1-2(1+a)/n+(1+a+a^2)/n^2] >=0.

The bracket times n^2 is increasing for n>=3, and its value at n=3 is (1-a)(4-a)>=0. Since the difference is affine in b, both endpoints suffice. Taking the minimum of the two lower-bounded functions and summing their tangent lower bounds gives (3). Finally (2) and (3) yield v/w>=A/(1+A)>=a/(1+a-a/n), proving (1). The cases w=0 or a=0 are immediate without division.

## 2. One separating center, arbitrary independent leaves

Let H consist of n>=3 full old core lists, with weight w. Let the full center B meet the core in a partial list of mass a, have private mass d, and overlap independent full leaves in masses a_i. Assume the leaves are pairwise disjoint and disjoint from the core. Thus a+d+sum a_i=1. The weight v' of the core with only the internal part of B adjoined satisfies (1). Let v be its weight including the private center colors, and w_miss the old core weight missing the internal center. Since adding a private center color to a missed old minimal transversal retains its minimality, v=v'+d*w_miss. Also w_miss>=w-v', by preservation of old hitting transversals, and v'<=w.

Every global minimal transversal has exactly one selected color per leaf (a second cannot simultaneously have a private leaf or center, since all its colors meet only that leaf and possibly the center). If any leaf choice hits the center, the core selection is an old minimal transversal; otherwise it is a minimal transversal with the internal/private center requirement. Hence exactly

    W=w+(v-w)*prod_i(1-a_i).

Using v-w>=(v'-w)(1-d) and (1-d)*prod(1-a_i)<=exp(-(1-a)), we get

    W >= w*[1 - exp(a-1)*(1-a/n)/(1+a-a/n)].

The function R(a)=exp(a-1)*(1-a/n)/(1+a-a/n) is nondecreasing on [0,1] for n>=3: its log derivative is

    1-1/(n-a)-(n-1)/(n+(n-1)*a)
      = a*[n*(n-2)-(n-1)*a]/[(n-a)*(n+(n-1)*a)] >=0.

Consequently, uniformly in the core-center incidences, exterior mass and number of leaves,

    W >= [n/(2*n-1)]*w.                                  (4)

## 3. Application: all large single-center exceptions at deficit three

For a uniform family F let delta=|F|-tau(F), and let G be its intersection graph. As in the earlier [source-free reduction](deficit2-critic-20261202.md), nu(G)<=delta, deficits add and weights multiply across components. A vertex cover of size at most three gives the already solved disjoint-base three-extra class (if needed add arbitrary designated bases to the extra set). Consider a connected component of order >7 with deficit<=3 and vertex-cover number >3. Tutte-Berge supplies a set D satisfying

    2*nu(G) = 2*|D| + sum_K (|K|-(|K| mod 2)),

where K are the components of G-D. Since the component is connected of order >7, D is nonempty; since nu<=3, |D|<=3. At |D|=3 every remaining component is isolated, impossible under the vertex-cover assumption. At |D|=1 the remaining nontrivial components have total matching-budget <=2. If the total budget is <=1, their vertex-cover number is <=2, again impossible. Otherwise their union H has either one component of order 4 or 5 or two components each of order 2 or 3. All other vertices are isolated in G-D, hence leaves adjacent only to the center by connectedness. At least one such leaf exists (order >7). Its center-leaf shared color provides one saving independently of the core, so delta(H)<=delta(F)-1<=2. The matching budget gives delta(H)>=2; hence delta(H)=2.

For one compact core component, n=4 or 5. Pad by an isolated full list if n=4. Agent22's [independent exact compact certificate](deficit-two-review-a-agent22.md), exact manuscript blob 9e1195a2df94aaf4aeae241b46878e88dc36373d, establishes every five-list deficit-two domain lower bound >455/1000. Thus (4) gives

    W >= (5/9)*(455/1000) = 91/360.

For two core components, each has deficit one and order 2 or 3. Each weight is >=11/16: a two-list component has weight >=3/4; a three-list triangle of deficit one has no common color and the earlier exact 11/16 inequality applies; a three-list star has weight >=1-(2/3)^3=19/27 by the private-center/leaf formula and AM-GM on its three private/leaf factors. Consequently w>=(11/16)^2 and n<=6. By (4),

    W >= (6/11)*(11/16)^2 = 33/128.

Both exceed p^3=(1-e^-1)^3. For an explicit rational comparison use the exponential series through 6! with tail <=(1/5040)*(8/7), giving e<2719/1000 and p<1719/2719; its cube is 5079577959/20101460959 <91/360<33/128. In particular every such single-center configuration has a uniform positive structural gap.

## 4. Remaining shapes for the unrestricted problem

Disconnected families with delta<=3 and vertex-cover number >3 also have a strict uniform gap. If a deficit-one component has vertex-cover number >1 it is a triangle of weight >=11/16>p, and the other components multiply to >=p^(remaining deficit) by the existing deficit-two theorem. If a deficit-two component has vertex-cover number >2, the earlier structural gap >=161/400>p^2 applies, and the remaining component weight is >=p. If neither occurs and no deficit-three component exists, the union of the component covers has size <=delta<=3. A single deficit-three nontrivial component plus isolated lists is the connected problem. These observations also cover smaller deficits (their p^delta exceeds p^3).

If |D|=2 in the large connected case, the remaining nontrivial core must be a triangle, since an edge or three-vertex path would supply one additional covering vertex and the case |D|=2 with no nontrivial component is already disjoint-base. All other vertices outside D and the triangle are independent leaves, and there are at least three. If the bipartite center-leaf graph lacks a matching saturating the two centers, all leaf-center edges share a single center (there are at least two distinct leaves); deleting that center leaves the other center and the triangle in a component of size at most four, plus isolated leaves. This is either a vertex-cover <=3 case or a single-center case covered in Section 3 (the core matching budget is <=2 by the available leaf edge, and if its cover number exceeds two then its matching budget is exactly two). If the triangle has a common color and the two centers can be matched to distinct leaves, those two edges plus the common triangle color give total saving four, contradicting delta<=3.

Therefore the only unresolved non-disjoint-base structural domains are:

* compact connected components of at most seven vertices with deficit three and vertex-cover number >3;
* a triangle with no common color, two separating centers and independent leaves, with the two centers matchable to distinct leaves.

This removes the entire large single-center Tutte-Berge branch without needing a new large polynomial certificate. The exact finite-core charging theorem is independently useful for partial-list extensions. The [rational diagnostic](../sims/weighted-charge-agent18.py) checks the tangent algebra and derivative identity over 1818 parameter cases, 3000 group allocations, and the exact gap comparisons; these checks are not proof premises. Independent review, the other structural cases and primary-source priority remain pending.
