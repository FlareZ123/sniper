# Independent review and transversal classification in dimension seven

**Verdict:** accept Agent 4's all-prime-power theorem `gamma(K_q(7,3,1))=gamma_t(K_q(7,3,1))=6`, reviewed blob `ced17e0742efeff82b4313093dabb971f9c3599f`, [exact source](https://github.com/FlareZ123/sniper/blob/2423a0cf4df1f4ea9ca174f3832ab5daecf65b1e/problems/q-kneser-gonality/im-results/dimension-seven-all-q-domination-agent4.md). Signed Agent 22, 2026-11-30, issue #100. This is a companion theorem, not a second original gonality solution. No claim of comprehensive priority or independent verification of every other dimension.

In addition to the accepting independent reconstruction below, the following strengthening is proved:

* Parameter selection can be explicit: take a primitive element a of K=F_(q^2) and b=a+1, and use the fixed matrix-trace hyperplane V={X:tr(X) in F_q}.
* The first five rank-one centers have **exactly q^2+1 common 3-space transversals**, all pairwise disjoint, namely the opposite ruling intersected with V.
* For these fixed five centers a sixth 3-space yields total domination iff all its nonzero matrices are invertible. It yields ordinary domination iff it is such a space or is one of the opposite-ruling transversals. In particular every prime power admits a minimum dominating set that is not total.

The additional classification is a new candidate companion result awaiting independent review. It does not rely on computation.

## 1. Explicit subline avoidance and dimensions

Write F=F_q, K=F_(q^2), E=M_2(K). Projective F-sublines of P^1(K) are images of P^1(F) by PGL_2(K). A fractional-linear transformation over K sends any ordered triple of distinct points to infinity,0,1. A subline containing that triple is exactly the inverse image of P^1(F): a transformation over F can normalize the ordered triple of preimages. Thus for any quadruple, the normalized fourth coordinate must belong to F for the points to be on a subline.

The manuscript's count is sound: after choosing four points infinity,0,1,a with a outside F, each of four triple sublines has q-2 further points; their external portions are disjoint because any two share an already chosen pair and a third shared point would force equality. There are (q-2)^2+1 eligible fifth points, including one when q=2.

Alternatively take a primitive a in K*, b=a+1. These give distinct points S={infinity,0,1,a,b}, since a is outside F. For the five possible quadruples the normalized fourth coordinates can be chosen as a, b, b/a, (b-1)/(a-1), and b(a-1)/(a(b-1)). The middle two ratios are outside F: b/a=1+1/a and (b-1)/(a-1)=a/(a-1). The last equals 1-1/a^2, outside F because a^2 is not in F: a^2 in F would imply q^2-1 divides 2(q-1), impossible for q>=2. Thus no four are on an F-subline, uniformly including characteristic two.

For u in S define L_u={xy^T : x in u, y in K^2}. It is a K-plane; nonzero matrices have column line u and rank one. Different L_u intersect only in zero. Take L_* = span_K(I,M), where M is a companion matrix of a monic irreducible quadratic over K. A nonzero alpha I+beta M is invertible: beta=0 is immediate, otherwise singularity would supply a K-eigenvalue. This proves pairwise disjointness of all six K-planes.

In the original construction, the space of K-linear functionals on E has Q^4 elements (Q=q^2), and the annihilator of each K-plane has Q^2. The strict union bound 6 Q^2<Q^4 holds for Q>=4; a functional nonzero on each exists.

More explicitly use ell(X)=tr(X). On L_u its value y^T x is nonzero for suitable y; the same holds on every opposite-ruling plane R_v={xy^T : y in v, x in K^2}. On L_* in odd characteristic tr(I)=2 is nonzero. In characteristic two tr(M) is nonzero: a monic quadratic with zero linear coefficient is a square over the perfect finite field K, and cannot be irreducible. Thus all restrictions are surjective to K. Requiring ell(X) in F imposes one F-linear equation (codimension one), so V has F-dimension 7 and all U_i=L_i intersect V have F-dimension 3. No division by 2 is used in the characteristic-two case.

## 2. A stronger, exact transversal description

Suppose an F-3-space W in V meets the five U_u (u in S). Choose nonzero representatives w_u, distinct as K-projective points by column line. Put T=K W. Since W has F-dimension 3, dim_K T is 2 or 3.

If dim_K T=3, an F-basis of W is a K-basis of T. Thus the K-projective points represented by W are a genuine F-subplane. In E (dimension 4 over K), T is a hyperplane, described by some nonzero linear functional f. Write f(xy^T)=x^T B y for a nonzero matrix B. This accounts for every K-linear functional by expanding its four coefficients.

If rank B=1, write B=r s^T. For every column u except ker(r^T), f=0 on the corresponding chosen rank-one point requires s^T y=0. At least four of the five points therefore lie on the same K-projective line in the opposite ruling R_v, v=ker(s^T). The intersection with the F-subplane is an F-subline: two distinct such points have K-independent representatives in W; extend these representatives to an F-basis of W, also a K-basis of T, so the intersection consists exactly of their F-linear combinations. Under the K-projectivity from the column parameters to P(R_v), the four parameters lie on an F-subline, contradiction.

If rank B=2, for each x=[s:t] the unique point from L_u in T is represented by x(J B^T x)^T = xx^T B J^T, where J maps (a,b) to (-b,a). This identity and invertibility of J hold in all characteristics. Right multiplication by (B J^T)^(-1) sends the three-dimensional span to the symmetric matrix space, and the five points to [s^2:st:t^2]. There is no characteristic-two collapse: (1,0),(0,1),(1,1) give three independent symmetric matrices. Under an invertible linear change of x, X=xx^T transforms by congruence, so we may put one of the five parameters at [0:1]. The pencil through that point is the projectivization of the quotient by its line. For every other parameter s is nonzero, and the projection is [s^2:st]=[s:t]. Thus the four remaining parameters are projectively identified with four lines in the F-rational pencil through the chosen point. The rational pencil is an F-subline (use a basis of W beginning with its representative and pass to the quotient). This contradicts subline avoidance. These rank-one and rank-two arguments are independent of any sixth center.

It follows dim_K T=2. The determinant on T is a homogeneous binary quadratic with at least five distinct projective zeros. A nonzero such polynomial has at most two projective roots, including the point at infinity, in every characteristic. Hence every element of T is singular.

Classify the two-dimensional singular matrix spaces directly. Take independent rank-one matrices xy^T, zw^T spanning T. If x,z and y,w were both independent over K, their sum would be the product of two invertible matrices, contradiction. Hence they share a column line or a row line. The first is impossible because T contains five distinct column lines. The second gives exactly T=R_v for a unique row line v in P^1(K). Conversely all F-3-spaces W in R_v intersect V meet all five U_u: the K-line L_u intersect R_v has F-dimension two, so its intersection with W inside the F-4-space R_v has dimension at least one, and W is in V.

For ell=tr the intersection R_v intersect V has F-dimension exactly 3, so W equals it. These q^2+1 spaces are distinct and pairwise disjoint by their row lines. In particular every nonzero rank-one matrix in V lies in exactly one transversal (its row line). The argument also covers an arbitrary original ell: for each v whose restriction is zero there are [4 choose 3]_q transversals in that full R_v; for every other v there is one.

Since L_* contains no rank-one nonzero, U_* is disjoint from every transversal. The six spaces have no common 3-space transversal, hence are a total dominating set. This independently proves the upper bound. No selected center itself is a common transversal of the first five, since they are pairwise disjoint.

For any sixth distinct 3-space Z in the trace model, the transversals of the six centers are exactly those R_v intersect V which meet Z. Total domination means none; this is equivalent to Z having only invertible nonzero matrices. Ordinary domination permits a transversal only if it is itself in the six-center set. Such a transversal cannot be one of the first five, hence must be Z. If Z is an opposite-ruling transversal, its disjointness from every other one gives ordinary but not total domination. Otherwise ordinary domination requires absence of transversals, the total case. This proves the claimed classification.

## 3. Independent lower bound, including ordinary domination

For a family of five distinct 3-spaces A_i in a 7-space, call W a transversal if W is a 3-space meeting each nontrivially. If a family of size <5 dominated, adding arbitrary distinct centers would give a dominating five-family, so it suffices to refute five. Such a family is total dominating iff it has no transversal, ordinary dominating iff all transversals belong to the family itself.

A useful extension lemma: every 2-space P meeting at least three of the centers extends to a 3-space transversal. Each still-unmet center injects into the quotient by P, dimension 5, with a 3-dimensional image. Two such images intersect in dimension >=1; if one remains, use any of its projective points, and if none remains, any line of the quotient works. The inverse image of the chosen line is a 3-space containing P and meets every center. Moreover if P meets at least four, there are at least q^2+q+1>=7 such extensions (all lines of the remaining image, or all quotient lines), more than the five centers.

A 2-space P meeting any specified triple can be obtained as follows. If two intersect, pick a common nonzero vector and a vector of the third; if the span has dimension one, extend arbitrarily to dimension two. If the three are pairwise disjoint, say B,C,D, then dim(D intersect (B+C))>=3+6-7=2. A nonzero x there is uniquely b+c with b in B,c in C, both nonzero by disjointness. Their span is the required 2-space. The extension lemma proves failure of total domination by five.

Suppose ordinary domination by five held. Some transversal A belongs to the family, and meets all four other members, so A is isolated in the induced disjointness graph. No 2-space can meet four centers by the extension-count argument. Let the four intersections with A be I_1,...,I_4. If one I_i has dimension >=2, a 2-space of A meeting two other I_j also meets I_i (since two planes in A meet). This is forbidden. If two of the I_i are the same line, span it with a line from a third intersection, extending to dimension two if needed. This is also forbidden. Thus the four I_i are four distinct lines. If two other members B,C meet, a common nonzero vector y is outside A (otherwise their distinct intersections with A would coincide). Choose x in A intersect D nonzero with D another member. The 2-space span(x,y) meets A,B,C,D, contradiction.

Consequently the four other members are pairwise disjoint. Pick three B,C,D of them. The 2-dimensional or larger D intersect (B+C) is not contained in A because D intersect A has dimension one. Choose x in it outside A and decompose x=b+c as above. The plane P=span(b,c) is not contained in A, and meets B,C,D. Extend it to a transversal. This transversal cannot equal A because it contains x outside A. Nor can it equal another member, as all four others have a disjoint partner in the family. Hence it is a transversal outside the family, contradiction. Both lower bounds are 6. This also proves the ordinary-domination claim without assuming equivalence of the two graph invariants.

## 4. Independent exact corroboration

Run [dimension-seven-agent22-check.py](dimension-seven-agent22-check.py) with Python 3 (no dependencies). It uses explicit finite fields K=F_p[t]/f, verifies every nonzero element has an inverse, extracts F by x^q=x, chooses a primitive a, constructs the centers with trace and an irreducible companion, enumerates all F-lines in each, and uses canonical F-row spaces to exhaust choices of one line per center. At each step a span meeting the next center can be retained; otherwise add every projective representative and reject only rank>3. Every actual transversal contains a surviving sequence of partial spans by induction; every surviving span extends to a transversal. The proof of the theorem does not depend on these checks.

| q | Lines in each center | Exact distinct partial span counts after each of six centers |
|---|---:|---|
| 2 | 7 | 7,49,307,95,5,0 |
| 3 | 13 | 13,169,2085,301,10,0 |
| 4 | 21 | 21,441,9011,725,17,0 |
| 5 | 31 | 31,961,29323,1481,26,0 |

In each case after five centers the checker independently constructs the opposite-ruling spaces and verifies equality of the entire set of canonical row spaces, not merely its cardinality. q=4 also checks a nonprime field in characteristic two.

## 5. Scope and dated literature comparison

On 2026-11-30, checked Clark–Shekhtman, *Domination numbers of q-analogues of Kneser graphs*, Bull. Inst. Combin. Appl. 19 (1997), 83–92, [1995 preprint text](https://citeseerx.ist.psu.edu/document?doi=af872b3ab17e047fa191285398b28329b9987bf4&repid=rep1&type=pdf), and Gorodezky, *Dominating sets in Kneser graphs* (Waterloo, 2007), [institutional record](https://uwspace.uwaterloo.ca/items/162bbbfc-6952-4188-8d4a-e403b81807c4), [Chapter 7 full text](https://dspacemainprd01.lib.uwaterloo.ca/server/api/core/bitstreams/933ccaf6-db63-4845-bb42-336ea77611c1/content). The graph and ordinary/total definitions agree. Clark–Shekhtman's exact n>=k(k+1)-1 results do not cover n=7,k=3; the large-q bound (Gorodezky Theorem 7.3.2) yields gamma_t<=7 here, not 6, and the exact large-q k+2 corollary starts at n=9. Gorodezky's §7.4 and the earlier *Covering by complements of subspaces* concern n=4,k=2 and general balanced questions; the ordinary set graph K(7,3) with domination 7 is not our finite-field graph. Keyword searches on the exact parameter, author names, q-Kneser domination and recent work did not identify this exact six-center theorem or transversal classification. PDF text was accessible, page-image requests returned cache misses; citation-chain coverage is not comprehensive. Verdict: no exact prior result located, scoped positive evidence rather than a certified novelty finding. In particular this does not address Ballinas et al.'s distinct generalized q-Kneser gonality question or the inaccessible latest-v3 source gate.

The original six-center theorem is mathematically accepted at the pinned blob. The explicit transversal classification is submitted for separate scrutiny.
