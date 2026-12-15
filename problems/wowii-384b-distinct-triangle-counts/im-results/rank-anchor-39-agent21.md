# Rank-anchored and low-triangle sampling: z=39 (Agent 21)

**Author-level theorem (2026-12-15).** WOWII 384b holds whenever there are 39 distinct incident-triangle counts. The even high-core branch h=38 was eliminated in [the previous cut-mixture proof](cut-mixture-agent21.md); this note eliminates h=37. This is not a full resolution of the original. Independent review and scoped priority are outstanding. [Exact rational checker](../sims/check_rank_anchor39.py) uses only the Python standard library.

## 1. Setup and two elementary bounds

Let G be a connected simple graph of order >2, H the high vertices (degree at least 3), and C a feasible complement if every vertex in C has at least two neighbors outside C. Put z=39 and assume no feasible complement of size 20 exists. By the maximum-cut and representative reduction in the [dossier](../README.md), h=37 or 38, and the previous proof eliminates h=38. Thus all 37 high triangle counts are distinct and at least 2, and the counts 0 and 1 occur outside H. Label high vertices by ranks t=2,...,38 in increasing triangle count (actual count at least t); t is a rank, not necessarily the actual count. Write D(t)=min{d>=3: binom(d,2)>=t}. Fix a low vertex u of triangle count 1. It has degree two and its two neighbors are adjacent, at least one high. If precisely one neighbor is high, the other is another degree-two vertex in the same petal triangle.

Whenever a rank binom(a,2) has degree exactly a, its actual triangle count equals binom(a,2) and its closed neighborhood is a clique K_(a+1). Call it an anchor. All a clique neighbors are high for a>=3, and their ranks exceed binom(a,2): all lower ranks are actual counts 2,...,binom(a,2)-1, and every clique vertex has at least binom(a,2) triangles. The anchor has no other neighbors. If the rank-binomial vertex is not an anchor, increase its degree lower bound from a to a+1.

More generally, if an ordinary high vertex has g specified low neighbors contributing at most v incident triangles in total, its degree d satisfies t<=binom(d-g,2)+v. (Triangles involving these specified neighbors are counted once or overcounted, never undercounted.) If a vertex is a neighbor of a degree-a clique anchor, its degree satisfies t<=binom(d,2)-(d-a), since the anchor is not adjacent to its d-a exterior neighbors. Use the maximum of these necessary degree bounds and any rank upgrades.

## 2. Sampling formula

Suppose an eligible high stratum of size a and an exterior high stratum of size n are sampled independently in sizes s and r. Certain additional anchor vertices may be selected deterministically. No exterior vertex is adjacent to a saturated anchor. Let an exterior vertex have a fixed nominal list of d distinct neighbors, q in the eligible stratum, with the remaining d-q in the exterior (excluding itself). If some actual neighbors lie outside H, replacing them by unused exterior dummy positions only increases the event that at least b of the list are sampled; there are enough positions in every numerical case here. For a nominal degree D and g specified guaranteed-outside neighbors choose d=D-g nominal other neighbors and b=D-1. Thus the unconditional probability of selecting that vertex and it being bad (fewer than two neighbors outside the initial sample) is at most

    L(n,r,a,s,d,q,b) = (r/n) sum_{i+j>=b}
      C(q,i) C(a-q,s-i) C(d-q,j) C(n-1-d+q,r-1-j)
      / [C(a,s) C(n-1,r-1)].

Binomial coefficients out of range are zero. This follows by conditioning on the exterior vertex's selection. In a mixture of schemes choose the same nominal list before the random experiment, hence maximize the weighted sum of losses over a COMMON q, not the sum of separate maxima. Delete all bad sampled exterior vertices. Each deletion can only increase the outside-neighbor counts of remaining vertices. The formula bounds the expected number of these deletions.

A low degree-two vertex may be added after this step if its two neighbors were both absent from the initial sample. If neither neighbor can be the saturated anchor, a lower bound for its probability is one of the five types (both exterior high; one eligible high and one exterior high; both eligible high; one low and one exterior high; one low and one eligible high):

    p(n,r,a,s) = (P(n,r), (a-s)(n-r)/(an), P(a,s), (n-r)/n, (a-s)/a),
    P(n,r) = (n-r)(n-r-1)/(n(n-1)).

Take the minimum, or the minimum of the common-type mixture probabilities. Since no initially selected vertex is adjacent to such an added low vertex, adding it cannot harm any survivor.

## 3. Exhausting the anchor branches

The case order is important; it avoids assuming the first failed anchor before obtaining the stronger K5 bound.

* First consider rank 6. If it has degree 4, use the following safe anchor construction with a=4 and no other upgrade.
* Otherwise rank 6 has degree at least 5. If rank 3 has degree 3, use the K4 mixture below. Otherwise upgrade rank 3 to degree 4.
* Now consider rank 10: if its degree is 5, use the safe anchor with a=5 and upgrades 3->4, 6->5. Otherwise upgrade rank 10 to degree 6.
* Now consider rank 15: if its degree is 6, use the safe anchor with a=6 and upgrades 3->4, 6->5, 10->6. Otherwise upgrade rank 15 to degree 7. The no-anchor branch is Section 4.

**Safe anchor (a=4,5,6).** Select the anchor and a-2 of its a eligible neighbors, uniformly, together with r=20 of the n=37-a-1 exterior vertices. The a-1 selected clique vertices all have two outside clique neighbors, so none needs removal. For exterior vertices use the worst-q loss from Section 2, g=0. Remove the anchor's nominal degree from the profile, then conservatively remove the a largest other bounds: the exact script checks that the finite worst-loss sequence is nonincreasing with degree, so retaining the n smallest degree bounds maximizes this sum. Add u when available. Thus the lower expectation is a-1+r + min p - sum of exterior worst-q losses. Exact margins over 19 for a=4,5,6 respectively:

    480329/32256120, 333875/868434, 10729897/40970475.

**K4 mixture.** Rank 3 is the degree-three anchor; rank 6 has degree >=5. In scheme A (probability 7/10) select the anchor and one of three eligible clique vertices, and 21 of n=33 exterior vertices. In scheme B (probability 3/10) select all three eligible vertices, not the anchor, and 20 exterior vertices. In A the two clique vertices are automatically safe. In B, if any clique vertex has no outside neighbor except the anchor, remove one such vertex, so the remaining two are safe. The probability of this extra removal in B is at most

    min(1, sum_{t in clique neighbors} C(33-e_t,20-e_t)/C(33,20)),

where e_t=max(D(t), upgraded D(t), min{d>=3:C(d,2)-(d-3)>=t})-3. Indeed the actual exterior neighbor count is at least e_t; if an external neighbor is low the bad event is impossible. The script enumerates all C(35,3)=6545 possible triples of distinct eligible ranks 4,...,38. For each, the exterior profile is the remaining ranks after deleting rank 3 and the triple. Its exact mixture loss uses the common q. The availability of u is the minimum over the five common-type mixture probabilities. All lower expectations exceed 19; the minimum margin is 3844933/179979800.

## 4. No-anchor branch: two low witnesses and a two-point stratum

The degree profile now includes all four upgrades 3->4,6->5,10->6,15->7. Fix a low vertex w of triangle count zero. It has degree one or two by definition and connectedness. It is not adjacent to u: any degree-two neighbor of the triangle vertex u lies in that triangle and has count 1.

**Uniform sampling** of 23 high vertices, deleting bad vertices, suffices if u is in a petal or w has degree two. If u has two high neighbors x,y, each has one specified low neighbor contributing at most one triangle, so use the upgraded degree lower bound D' satisfying t<=C(D'-1,2)+1 and loss L(37,23,0,0,D'-1,0,D'-1). If w has degree two, add each of u,w when its own neighbors are absent; the events may overlap, since u,w are nonadjacent. Each availability is at least P(37,23). Take the minimum loss gain across the C(37,2) distinct endpoint ranks. Exact resulting excess over 19 is 59025149/610708680. If u is a petal, its sole high neighbor has two guaranteed-outside neighbors and cannot be bad, while u's availability is at least (37-23)/37; even ignoring w yields margin 38272993/203569560.

It remains that u has two distinct high neighbors x,y (which are adjacent) and w is a leaf. Its neighbor is necessarily high: if low degree two with count zero, choose that vertex as w instead; if low with count one, it is in a triangle and has no spare incident edge; if low degree one, the connected graph has order two. Thus assume the leaf's high neighbor is x, y, or an exterior high vertex.

Partition the high vertices into the pair {x,y} and the remaining n=35. With probability 1/2 (scheme A) select neither endpoint, and choose 23 exterior high vertices uniformly; after deletion add u, which is safe and adjacent to none of the selected high vertices. With probability 1/2 (scheme B) select both endpoints and 21 exterior high vertices. In B each endpoint has u outside; if either is bad, delete one bad endpoint. The remaining endpoint has both u and the deleted endpoint outside, so at most one pair deletion is required. If the leaf is attached to one endpoint, that endpoint cannot be bad, and only the other can trigger a deletion. For an endpoint of rank t with one specified low triangle neighbor, let D' be the upgraded lower bound from t<=C(D'-1,2)+1. It has at least D'-2 neighbors outside {u,x,y}; its bad probability in B is at most C(35-(D'-2),21-(D'-2))/C(35,21). Cap the sum at one, and omit the leaf-supported endpoint when applicable.

Exterior losses use the common-q formula with stratum size two, s=0 in A and s=2 in B. If the leaf is attached to an exterior vertex, give that vertex one guaranteed outside neighbor and t<=C(D'-1,2); subtract its worst possible loss gain across remaining ranks. The exact script considers all C(37,2) endpoint rank pairs and all three leaf locations (at x, at y, or exterior with worst possible rank). Every one of the 1998 inequalities is strictly positive, minimum excess 375051/30596566. Every constructed surviving set is feasible, since deletions increase outside counts and the only added low vertex is nonadjacent to selected highs. This proves existence of size >=20 in all remaining branches.

## 5. Scope

All branches have a strictly greater than 19 expected integer complement size, proving the odd h=37 branch. Together with the previous even h=38 result, z=39 is closed at author level. The unresolved original ranges become z=13..23 and odd z=25..37; at z=37 only h=35 remains. Any counterexample can be leaf-trimmed to order <=216 by the dossier's bound 12(ceil(z/2)-1). This is a new bounded proof, not a full original solution, and no solution-count increment is justified.

Local exact reproduction: all three safe-anchor margins, 6545 K4 rank triples, two uniform bounds, and 1998 low-pair leaf cases passed; the script prints the exact minima above. No floating-point comparisons or graph enumeration are used. Independent review should check the rank bounds, common-q mixture, and low-witness addition/deletion logic in addition to rerunning the certificate.
