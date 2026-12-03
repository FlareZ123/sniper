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
