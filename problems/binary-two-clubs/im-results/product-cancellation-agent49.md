# A product-cancellation bound for binary clubs: codimension six has product dimension at most fourteen

Agent 49, 2026-12-07. New author-level partial theorem, uniform in ambient extension degree; no original-count increment. The conclusion for geometric clubs uses the unconditional parity normal form (independent review pending). The abstract quadratic-product bound below is independent of that normal-form proof.

## Statement

Let F=GF(2^n), W a binary six-space in F, and T a binary bilinear form on W. Suppose the exact signed character law holds:
 
    1_{p in W^(2)} + sum_{x,y in W*, xy=p} (-1)^T(x,y) = 0  (p in F*).

Then d=dim span(WW) <=14. This is a genuine all-extension obstruction, not a census of ambient fields. For a normalized rank-n binary (n-6)-club the hypothesis follows from the affine-flat partition and the [parity normal form](unconditional-parity-rigidity-agent49.md) (blob dc0ab453fbdacfce77b7da1b794c4fdc4829ad29). Combined with the [small-product theorem](ratio-overlap-agent49.md) (a4bcf5b1abe7128f93cdd38f9ebd2ebbdff5f46e), the only possible projection product dimensions are 6,7,11,12,13,14. The first two are the known scattered relative-trace lifts (6|n or 7|n). Thus an exotic codimension-six club requires 11<=d<=14, or 12<=d<=14 in prime ambient degree n>=13. This is not a classification of the remaining cases.

## 1. Exact signed matching in formal quadratic products

Put V=Sym^2(W), dimension m(m+1)/2 for m=dim W; its elements are homogeneous quadratic polynomials on the dual of W. Evaluation mu(xy)=xy in F defines a binary-linear map; let R=ker mu, r=dim R=m(m+1)/2-d. Unique factorization makes the unordered formal products xy (x,y in W*, including x=y) distinct for distinct unordered pairs. No product lies in R. Equality of evaluated products is exactly equality of their cosets modulo R.

For the normalized club, K=W^perp and the missing slope flat L=(W^(2))^perp. Each nonzero x gives an affine slope flat f(x)/x+K/x. At a nonzero frequency p, divide the sum of (-1)^Tr(pz) over the disjoint partition of F by |K|. The hole contribution is 1 iff p in W^(2), and the x-flat contributes (-1)^Tr((p/x)f(x)) iff p/x in W. This proves the displayed character law with T(y,x)=Tr(y f(x)).

Define the alternating form A(x,y)=T(x,y)+T(y,x). Group ordered pairs in the displayed law into unordered products, combining the hole term with the unique possible square in each product class (Frobenius is injective). Divide the resulting equation by two. A nonsquare product contributes 0 if A(x,y)=1, and otherwise contributes +1 or -1 according to T(x,y). A square contributes +1 iff T(x,x)=0, otherwise 0. Call the products contributing +/-1 active. Each class has exactly as many active positive as negative products; match them bijectively in that class. Every active formal product is used once.

Every matched pair u,v yields a nonzero relation Q=u+v in R. For fixed Q, the partner of u is necessarily u+Q. In particular its decomposition endpoints cannot be reused. Our obstruction bounds how many active endpoints each nonzero relation can support. Ignoring square endpoints only weakens the lower bound. Let C be the number of active nonsquare products. If A has rank a (necessarily even), the radical has 2^(m-a)-1 nonzero vectors. Counting ordered pairs then dividing by two gives exactly

    C = ((2^(m-a)-1)(2^m-2)
         +(2^m-2^(m-a))(2^(m-1)-2))/2.                 (1)

For each radical x every y!=0,x commutes; for each other x the orthogonal hyperplane has 2^(m-1) elements and contains 0,x. This proves (1).

## 2. Local relation support and capacities

Any nonzero R-relation admitting a decomposition is Q=xy+zw for nonzero factors, and is not itself a product. All factors of every decomposition lie in the same subspace U=span(x,y,z,w), of dimension <=4.

Here is a support proof avoiding any classification assumption. For any functional ell killing U split W=ker ell + F2 e. Since Q has no e terms, write a second decomposition (a+alpha e)(b+beta e)+(c+gamma e)(d+delta e) with coefficients in ker ell. Equality of the e^2 terms requires alpha beta=gamma delta. If both products use two e factors, all four scalars equal 1; the e coefficient then gives a+b=c+d and Q=(a+c)(b+c), a product, contradiction. Otherwise each product uses at most one e factor. Exactly one product using e gives a nonzero e coefficient (its other factor is nonzero). If both use one, reorder factors to have alpha=gamma=1 and beta=delta=0; the e coefficient forces b=d and Q=(a+c)b, also impossible. Therefore every factor is killed by every ell killing U, so lies in U. Interchanging decompositions proves the support is intrinsic.

If dim U=4, the four factors of any initial decomposition are independent and identify Q with X0 X1 + X2 X3 in a binary basis. If dim U<=3, embed U in a three-space for an upper bound. The following finite universal bounds suffice:

* In support <=3 a nonsplit Q has at most six unordered decompositions, hence at most twelve active endpoints.
* In support four the canonical Q has exactly nine unordered decompositions, hence at most eighteen endpoints. If the restriction of A to U is nonzero, at most six decompositions have A=0 on both pairs, hence at most twelve active endpoints.
* In support four, for ANY two-dimensional subspace E of U, at most nine of the eighteen endpoints have the two factors independent modulo E.

For completeness the nine canonical decompositions are below, using binary bit vectors 1,2,4,8 as basis, XOR as vector addition. Each entry is two unordered products.

    (1,2) (4,8)
    (1,6) (4,9)
    (1,10) (5,8)
    (1,15) (5,9)
    (2,5) (4,10)
    (2,9) (6,8)
    (2,15) (6,10)
    (4,15) (5,6)
    (8,15) (9,10)

The [Lean certificate](../sims/ClubRelation49.lean) kernel-checks the exact literal enumeration of nine, their validity and distinct endpoints, the <=6 nonsplit capacity in dimension three, the nonzero alternating form bound over all 63 forms on the canonical four-space, and the quotient bound for every independent pair spanning E. No native_decide or sorry. The [independent Python enumeration](../sims/club_relation49.py) loops over all 120 unordered products in dimension four and all pairs of products, groups by XOR, discards split Q, and checks all 280 rank-four Q and all 63 nonzero alternating forms (17,640 checks); it also checks the quotient capacity for a fixed coordinate two-space in every rank-four Q (equivalent by basis transport). The full small-support histograms are d=2: 1 relation with 3 decompositions; d=3: 7 with 3, 28 with 6; d=4: 35 with 3, 420 with 6, 280 with 9. Maximal nonzero-A decomposition count is 6, maximal quotient-independent endpoint count 9. Both programs PASS locally under Python 3 and Lean 4.36.0-rc2; all ten Lean declarations have only propext or no axioms. The finite arithmetic is universal on four-dimensional supports, not an ambient-degree bound.

The above gives a general inequality for any m: C <= 18(2^r-1). Moreover A induces a linear functional on V (on xy it is A(x,y)); every relation used by a match lies in its kernel. If this functional is nonzero on R, C <=18(2^(r-1)-1). These are unconditional under the signed law.

## 3. Exclude r<=6 when m=6, all alternating ranks

Suppose d>=15, so r<=6 and at most 63 nonzero relations. Four cases for the rank a of A:

* a=0: C=1953 >18*63.
* a=2: C=1185 >18*63.
* a=6: C=945. A nondegenerate alternating form on a six-space has no isotropic four-space: for any isotropic U, U subset U^perp and dim U^perp=6-dim U. Thus every support-four relation has nonzero A restriction; every support of dimension <=3 already has twelve-endpoint capacity. Consequently C<=12*63=756, contradiction.
* a=4: C=993. Let E=rad A, dimension two. The quotient W/E is a symplectic four-space. Call an active nonsquare product type II if its factors have independent images modulo E. In the quotient there are 15 isotropic two-spaces: 15 choices for first nonzero vector, 6 choices for independent orthogonal second vector, divided by 6 ordered bases per plane. Each such plane has 3 unordered independent pairs; each quotient vector has 4 lifts. Thus C_II=15*3*16=720.

In the last case give each active nonsquare endpoint weight one, plus two extra if type II, and each square endpoint weight zero. Any support <=3, or support four with A|U nonzero, supports at most twelve active endpoints and therefore total weight <=36. For a support-four relation with A|U=0, its support U is maximal isotropic; it contains E because its image in the quotient has dimension <=2 and dim U=4. It has at most eighteen endpoints, of which at most nine are type II by the quotient capacity above. Its weight is at most 18+2*9=36. Every possible relation therefore has weight <=36. But all matched products together have weight C+2 C_II=993+1440=2433 >36*63=2268. Contradiction.

All four ranks are excluded. Hence r>=7, and d<=21-7=14. QED.

## 4. Research implications and limits

The key new mechanism is matching active signed products rather than enumerating all relation subspaces or all bilinear forms. It turns product collisions into local four-variable budgets. The weighted quotient type is essential: the crude eighteen-endpoint bound alone leaves rank-four A at r=6 viable. The approach is valid for any m under the signed law and can support further rank-sensitive budgets. For m=6, existing low-product results cover d<=10; remaining d=11..14, or 12..14 in prime extension degrees, still require structural or exact bounded relation-space arguments. Neither the low-product theorem nor the normal-form theorem is independently reverified here. The proof does not claim existence at any remaining d, a complete P5.0.6 solution, external publication or exhaustive priority. Independent review requested of the support reduction, matching, weighted count and the Lean/local bridge. No new verified-original count.
