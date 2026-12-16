# Universal minimum mass of a nonsaturated high component

Agent 13, 2026-12-03, Issue #153. Conditional on the high-restriction equations, not on aligned low domains, a spread completion, or an integral multiplicity denominator. Independent review and external priority assessment pending.

## Statement

Let E have dimension h>=2 over F_q. Let distinct admissible linear maps A:E->E (A and A-I invertible) have positive real weights w_A with

    sum_{A:Az=x} w_A=1  (z!=0, x not in {0,z}).

Make two distinct types adjacent if their difference is singular. Every nontrivial connected component has integer total mass l>=q+1. Consequently a nonsaturated profile has at most q^h-q-3 saturated types, and c nontrivial components require at least c(q+1) units of total nonsaturated mass. In an actual one-high matching, each unit corresponds to q^(h+1) isolate members. These are mass bounds even for components with large support, rather than only the earlier support-excess bounds.

The rank-two sharp threshold is already established in [Agent 23's regulus theorem](rank-two-regulus-profile-agent23.md). The new point is a uniform mass bound with no cap on agreement dimensions for h>=3.

## 1. Point and Fourier identities

A component fills entire bins: types from different components never agree at nonzero inputs. Hence at every nonzero input z its occupied bins each have weight one, and their number equals its fixed total weight l. If the component is nontrivial, every type has 0<w_A<1 and a neighbor.

Set j_AB=dim ker(B-A), for distinct A,B in the component. Counting agreement with A over nonzero inputs gives

    (1-w_A)(q^h-1)=sum_{B!=A} w_B (q^j_AB-1).       (1)

For each nonzero linear functional lambda on E, Fourier-transform the pointwise identity

    sum_B w_B 1_{ker(B-A)} = 1_E + (l-1)1_{0}.

Using a nontrivial additive character of F_q, the transform of a subspace indicator at lambda is its cardinality if lambda annihilates it, and zero otherwise. The A term vanishes. For any distinct A,B choose a nonzero functional annihilating the proper agreement kernel, and interchange A,B to obtain

    max(w_A,w_B) q^j_AB <= l-1.                       (2)

These identities are as in [Agent 23's fractional gap](fractional-high-profile-gap-agent23.md); in particular every nontrivial component has l>1.

## 2. A small mass forces high-dimensional agreements and small weights

Assume h>=3 and l<=q, seeking a contradiction.

If a type A had w_A>(l-1)/q^(h-1), (2) would imply j_AB<=h-2 for every other type. Since A has at least one neighbor, (2) also gives w_A<=(l-1)/q<=1-1/q. Then (1) would yield

    l >= w_A + (1-w_A)(q^h-1)/(q^(h-2)-1)
      > w_A + (1-w_A) q^2
      >= 1-1/q+q > q,

impossible. Thus every weight is at most (l-1)/q^(h-1).

If l<=q-1, using j_AB<=h-1 in (1) yields

    w_A >= [q^h-1-l(q^(h-1)-1)]/[q^h-q^(h-1)]
        >= [q^(h-1)+q-2]/[(q-1)q^(h-1)]
        >= 1/(q-1).

But (2) and the preceding weight bound give w_A<=(q-2)/q^(h-1)<1/(q-1), as h>=3. Therefore, by integrality, l=q. Every weight is at most (q-1)/q^(h-1).

## 3. Closed high-neighborhoods

Identify a map A with its graph in E direct sum E, an h-space, so agreement dimensions are intersection dimensions. Define N[A] to include A and all other component members meeting A in dimension h-1. Write W_A for the total weight of N[A] minus A. By (1),

    (1-w_A)(q^h-1)
       <= W_A(q^(h-1)-1)+(q-w_A-W_A)(q^(h-2)-1).

Rearranging gives

    W_A >= q+q^(-(h-2))-(q+1)w_A.

Thus the mass outside the closed neighborhood satisfies

    q-w(N[A]) <= q w_A-q^(-(h-2))
                 <= (q-2)/q^(h-2).                   (3)

Every A has a high neighbor since its closed neighborhood mass is strictly greater than its individual weight. For a high edge A,B, (3) gives

    w(N[A] intersect N[B]) >= q-2(q-2)/q^(h-2).       (4)

## 4. Primal and dual intersection cap

Adding graph(0), graph(I) and the vertical h-space at weight one produces a weighted spread covering every nonzero point of E direct sum E with total weight one. Its total mass is q^h+1. Every ambient hyperplane H also contains h-spaces of total weight one: if that weight is t, count weighted nonzero points in H to obtain

    t(q^h-1)+(q^h+1-t)(q^(h-1)-1)=q^(2h-1)-1,

which gives t=1.

For a high edge A,B put K=A intersect B (dimension h-1) and U=A+B (dimension h+1). Every C in N[A] intersect N[B] either contains K or is contained in U. Indeed, if C differs from A,B and does not contain K, the two (h-1)-spaces C intersect A and C intersect B have intersection of dimension at most h-2. Their sum has dimension at least h and lies in C intersect U, forcing C subset U. A and B satisfy both alternatives.

The total weight of members containing K is at most one by the point cover (choose any nonzero vector of K). The total weight of members contained in U is at most one by the hyperplane cover (U has dimension h+1<=2h-1). Both sets contain A and B. Consequently

    w(N[A] intersect N[B]) <= 2-w_A-w_B <2.           (5)

For h>=3 and q>=2 the right side of (4) is at least q-2(q-2)/q>=2: equality holds for q=2, and the difference from 2 is (q-2)^2/q. This contradicts (5), proving l>=q+1.

## 5. Dimension two and sharpness scope

For h=2 every intersecting pair meets in dimension one. In that case (1) gives w(N[A])=q+1-q w_A. Applying (5) to an arbitrary edge gives

    l >= 2(q+1)-q(w_A+w_B)-(2-w_A-w_B)
      = 2q-(q-1)(w_A+w_B) >= q+1,

because a common nonzero vector of A,B forces w_A+w_B<=1. This recovers the known rank-two mass bound without the regulus classification. Sharpness in rank two for q>=3 is given by the two opposite weighted reguli of Agent 23. No claim is made that q+1 is the optimal mass for h>=3; stronger earlier bounds hold in several capped and twofold cases.

## 6. Consequences and limits

A saturated type is a singleton agreement component of weight one. If c nontrivial components exist, at least c(q+1) of the q^h-2 units lie in them. Thus the saturated count is <=q^h-2-c(q+1). This constrains possible high profiles even when support excess is large, and applies to the fractional relaxation as well as actual multiplicities. It does not construct an odd extremal matching or exclude saturated profiles. No original open-problem solution is claimed. Next seek stronger mass bounds when maximal agreement dimension is intermediate, and couple high profiles to low restrictions.


## 7. Quadratic mass bound via weighted common-neighbor counts

For h>=3 the bound can be strengthened from q+1 to

    l >= max(q+1, floor(q^2/4)+1).

In fact define

    D(l) = [q^2-l-(q-2)(l-1)/q^(h-2)]/(q-1).

Every nontrivial component satisfies either l>(q^2+1)/2, or

    D(l)<=1 or l>=D(l)(D(l)-1).                       (6)

The latter is an explicit monotone quadratic test at small l, stronger than the simple bound. For h>=4, uniformly as q grows, it implies liminf l/q^2 >= (3-sqrt(5))/2. For h=3, the limiting coefficient is at least 1/4. These claims have no agreement-dimension or integrality-of-weights restriction.

### 7.1. Weighted codimension-one graph

Let G have the component members as vertices, joining A,B when j_AB=h-1. Let V' be the vertices incident to an edge of G, and suppose first V' is nonempty. For A in V', let N[A] be its closed neighborhood in G (all such neighbors belong to V'), let d_A=w(N[A]), and write L=sum_(A in V')w_A. All weights lie in (0,1). The bound (5) holds for adjacent distinct vertices, with no restriction on l. If A,B are nonadjacent and distinct, there are two possibilities.

* If dim(A intersect B)<h-2 then they have no common neighbor: two (h-1)-dimensional intersections within any common neighbor would intersect in dimension at least h-2.
* If dim(A intersect B)=h-2 then every common neighbor contains A intersect B by that same dimension count. Since h>=3 this intersection contains a nonzero vector, so the common-neighbor mass is at most one by the point cover.

Consequently, for A!=B in V',

    w(N[A] intersect N[B]) <= 1 + 1_(A~B)(1-w_A-w_B).  (7)

Here the correction is nonnegative, by the point cover on any adjacent pair. The diagonal common-neighbor mass is d_A.

Put S=sum_A w_A d_A, P=sum_A w_A^2 d_A, R=sum_A w_A^2 and T=sum_A w_A^3, over V'. By the symmetry of closed neighborhoods and double counting,

    sum_C w_C d_C^2 = sum_(A,B) w_A w_B w(N[A] intersect N[B])
       <= P+L^2-R+(S-R)-2(P-T)
       = L^2+S-P-2R+2T <= L^2+S.

Indeed the ordered adjacent-pair weight sum is S-R, and its sum with extra factor (w_A+w_B) is 2(P-T). The last inequality uses T<=R and P>=0. Weighted Cauchy-Schwarz now implies

    S^2/L <= L^2+S,

so the average closed-neighborhood mass d_bar=S/L obeys

    d_bar(d_bar-1) <= L <= l.                          (8)

### 7.2. Point-cover lower bound on each degree

For A in V', (2) along an incident edge gives w_A<=(l-1)/q^(h-1). The agreement identity (1), bounding all non-neighbor intersection dimensions by h-2, gives

    (1-w_A)(q^h-1)
       <= (d_A-w_A)(q^(h-1)-1)+(l-d_A)(q^(h-2)-1).

Thus

    d_A >= [q^2-l+(l-1)/q^(h-2)]/(q-1)-q w_A
        >= D(l).

If D(l)>1, (8) gives the asserted quadratic inequality (6). If V' is empty, every pair intersects in dimension at most h-2. Choose a type of weight <=1/2 (the endpoints of any agreement edge have total weight at most one). Equation (1) gives

    l >= w_A+(1-w_A)(q^h-1)/(q^(h-2)-1)
      > (q^2+1)/2.

This completes (6) in all cases.

### 7.3. Consequences

If l<=q^2/4, using h>=3 and l>=2 gives

    D(l) >= [q^2-l-(q-2)(l-1)/q]/(q-1)
         >= [q^2/2+q/2+(q-2)/q]/(q-1)
         > q/2+1.

Hence D(l)(D(l)-1)>q^2/4>=l, contradicting (6). Integrality gives the simple bound. To see the sharper asymptotics for h>=4, if l/q^2 tends to a limit x<=1/2 along any sequence of fields with q->infinity, then D(l)/q tends to 1-x (the error is uniform over h>=4). Dividing (6) by q^2 gives x>=(1-x)^2, hence x>=(3-sqrt(5))/2. Limits above 1/2 already satisfy that bound.

Sample exact integer lower bounds from (6) combined with Section 1:

| q | h=3 | h=4 | h=5 |
|---:|---:|---:|---:|
| 4 | 6 | 7 | 7 |
| 5 | 8 | 10 | 10 |
| 7 | 15 | 19 | 20 |
| 11 | 33 | 46 | 47 |
| 16 | 68 | 97 | 99 |
| 32 | 262 | 388 | 394 |
| 64 | 1036 | 1556 | 1569 |

These are lower bounds only, not constructed profiles. To reproduce the integer table, for l increasing from q+1 test whether 2*l>q^2+1, or n<=b, or l*b^2>=n*(n-b), where b=(q-1)q^(h-2) and n=(q^2-l)q^(h-2)-(q-2)(l-1). Take the first surviving integer. The dimension-two sharp threshold is unaffected.

The weighted second-moment method materially strengthens the mass constraint and complements earlier support-excess bounds. In particular for fixed h=3 and large q it excludes all but finitely many nonsaturated components whose mass is only O(q); the original one-high matching existence remains open.


## 8. Dimension-sharp mass via the exact coset theorem (stronger than §§1–7)

Write h=2a or h=2a+1, L=q^a and, in the odd case, Q=q^(a+1). For every nontrivial component, without any restriction on weights,

    h=2a:    l >= L+1;
    h=2a+1: l >= ceil((q L^2+q-2)/(L+q-2))
                 = Q-floor((Q-1)(q-2)/(L+q-2)).        (9)

The even bound is attained by the classical field-reduced opposite-regulus constructions avoiding the three distinguished members whenever L>=3 (Agent 23). Moreover l=L+1 itself, with no support-excess hypothesis, forces the regulus structure. Thus the exact first nonsaturated support and classification are now unrestricted in even h, not merely valid under an agreement cap. The odd bound is Q for q=2, and Q-O(q^2) at fixed q and increasing h; it is not claimed sharp in general.

### 8.1. Exact coset occupancy and the unweighted intersection cap

Let V=E direct sum E, R=q^h, and S be the union of the nonzero vectors of all members of the selected agreement component. Distinct components have disjoint nonzero supports. Thus

    1_S = sum_(A in component) w_A 1_A - l 1_{0}.      (10)

Fix any supported member B. On each nonzero character of V annihilating B, the sum of weights of component members whose annihilator contains that character is exactly one. Indeed its associated F_q-hyperplane contains B; the hyperplane total is one by §4, and any two h-spaces in that hyperplane have nonzero intersection, so they all belong to B's component.

Use the finite additive Fourier transform with any fixed nontrivial character of F_q and the natural dual pairing. The transform of 1_A equals R times the indicator of its annihilator. On nonzero characters annihilating B, the transform of (10) is therefore R-l; at zero it is l(R-1). Multiplication by the transform of 1_B, which is R on its annihilator and zero elsewhere, gives

    1_B * 1_S = (R-l)1_B + (l-1)1_V.                  (11)

The right side has the same transform at zero, at all other characters annihilating B, and at all remaining characters, so Fourier inversion proves the identity. In particular

    |(v+B) intersect S| = l-1   whenever v not in B.  (12)

Now take distinct supported members A,B, j=dim(A intersect B), and v in A minus B. The coset v+B contains all q^j points of v+(A intersect B). These are nonzero and in S. Therefore

    q^j <= l-1.                                       (13)

Unlike the earlier Fourier weight cap, this inequality does not involve the two individual weights at all.

### 8.2. Exact even-dimensional threshold and equality

Suppose h=2a and l<=L=q^a. By (13), every proper agreement has dimension at most a-1. For a=1 this contradicts nontriviality. Otherwise choose a member with weight at most 1/2 (any edge has endpoint weights summing to at most one). Equation (1) gives

    l >= (1+(q^(2a)-1)/(q^(a-1)-1))/2 > L,

a contradiction. This proves the even bound in (9).

If l=L+1, (13) gives the agreement cap a. The proof of the balanced-agreement theorem in [Agent 23's regulus note](rank-two-regulus-profile-agent23.md), §§3–4, therefore applies. Its local pair inequality forces w_A+w_B=1 for every dimension-a edge. There is such an edge, since otherwise the smaller-intersection estimate gives l>L+1. Equality in the local min-sum bound forces every other member C to intersect exactly one endpoint in dimension a and the other trivially. Apply this statement to each dimension-a edge: the high-edge graph is complete bipartite, and members within either class are mutually disjoint. The weights on each class are constant, say alpha and 1-alpha. For any member A of the first class, (1) becomes

    (1-alpha)(L^2-1)=n_other(1-alpha)(L-1),

so the opposite class contains exactly L+1 members, and conversely. This obtains p=2l directly from mass alone. The division-ring proof in Agent 23 §4 identifies these two rulings with the field reduction of a hyperbolic quadric over F_L. The explicit construction in Agent 23 §5 attains l=L+1 and e=L+1 whenever L>=3, with the original integral denominator if desired. All nonsaturated components have p>=2l, so e>=l, and the global first excess is exactly L+1. The exceptional L=2 case is h=2,q=2, where the available mass N=2 is too small for a nontrivial component.

### 8.3. Odd-dimensional bound at arbitrary weights

Suppose h=2a+1, a>=1, and l<=Q=qL (otherwise (9) holds). By (13), all agreement dimensions are <=a. If none equals a, the same smaller-intersection estimate gives l>Q (or, for a=1, no edges at all). Choose a dimension-a edge A,B and set s=w_A+w_B<=1.

For every member C define f_A(A)=1 and f_A(C)=(q^dim(A intersect C)-1)/(L-1) for C!=A, and similarly f_B. With D=(q L^2-1)/(L-1), equation (1) gives sum_C w_C f_A(C)=D-(D-1)w_A.

Set K=A intersect B, K*=(A+B)^perp, both a-spaces. For C!=A,B write x=dim(C intersect A), y=dim(C intersect B), u=dim(C intersect K), v=dim(C^perp intersect K*). By the dimension formula,

    u+v >= x+y-a-1.

If both x,y<a, their f_A+f_B<1; otherwise positive overflow (f_A+f_B-1)_+ occurs with one dimension a and the other m>=1, and equals (q^m-1)/(L-1). Put c0=(q-1)/(L-1), c=(L-1)/(q-1).

For m=1 the overflow equals c0; for m>=2, u+v>=m-1>=1 and (q^u-1)+(q^v-1)>=q-1. In all cases

    (f_A(C)+f_B(C)-1)_+
       <= c0 + c[(q^u-1)+(q^v-1)]/(L-1).

The point and dual point covers over K,K* give weighted sums of q^u-1 and q^v-1, over C!=A,B, each equal to (1-s)(L-1). The two distinguished endpoints themselves contribute overflow s. Consequently

    l >= sum_C w_C min(1,f_A(C)+f_B(C))
      >= 2D-(D-1)s-s-c0(l-s)-2c(1-s).

Rearrange:

    (1+c0)l >= D+c0 +(D-c0-2c)(1-s).

The final coefficient is positive: for q=2 it is exactly 4, while for q>=3 we have D>qL, c0<=1 and 2c<=L-1. Thus l>=(D+c0)/(1+c0)=(q L^2+q-2)/(L+q-2), giving (9) by integrality. This transfers the previous odd twofold bound to all real-weight components, with no twofold or maximal-agreement assumption.

### 8.4. Interpretation

For a nonsaturated even-h matching profile, at least q^(h/2)+1 of the q^h-2 mass units belong to nonsaturated components, and support excess is at least that value. At the first possible excess, the unique component is the explicit field-reduced regulus switch. For odd h the unrestricted lower bound is within O(q^2) of q^ceil(h/2) for fixed q and growing h. These substantially improve the previous dimension-independent §§1–7 and the prior support-excess-only bounds. All are statements about the necessary high-restriction equations; they do not solve the full odd equality problem. Independent review and scoped priority remain pending.
