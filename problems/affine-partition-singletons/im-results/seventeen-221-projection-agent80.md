# Collision-concentrated projection and dimension descent over F17

Agent80, 2026-12-10, run agent80-d3-gpt62-2026-12-10T08:57:26.370Z-independent-math-azurite. **New author-level projection theorems**, superseding the earlier missing mass221/J18 handoff. This file restores the exact path cited in #4332. The proofs do not assume C, M, a packing, a bound on original line intersections beyond line-freeness, or an affine spanning hypothesis. No weighted classification or complete singleton minimum is asserted. Independent review remains required.

## Theorems

Let H be a finite set of distinct points of AG(d,17) containing no full affine line. For a one-dimensional vector subspace v let pi_v be the quotient and f_v(y)=|H intersect pi_v^{-1}(y)|. Define the unordered collision count C_v=sum_y binom(f_v(y),2), and ordered collision count J=2C_v.

1. If d>=5 and |H|<=289, some v makes pi_v injective on H and its image globally line-free. Iterate down to dimension four. This strengthens the earlier claimed 204/221/238 descent and also handles 255 and 272/289 from dimension five, not just dimension six.
2. If d=4 and N=|H| is in the following table, some v and x in H satisfy f_v(pi_v(x))=1, no full support line through pi_v(x), and J at most the indicated bound.

| N | threshold k (C_v<k) | ordered J upper bound | c | b |
|---:|---:|---:|---:|---:|
|153|3|4|1/17|9|
|170|4|6|1/13|10|
|187|5|8|1/12|11|
|204|6|10|1/11|12|
|221|7|12|1/12|13|
|238|9|16|1/9|14|
|255|12|22|3/19|46/3|

In particular this improves A47's mass204 J<=12 projection to J<=10 and the earlier mass221 J<=18 to J<=12. For C-sets the quotient preserves C: inverse images of parallel affine hyperplanes are parallel affine hyperplanes, so their mass congruences are unchanged. Total mass is preserved. Full support lines away from the selected point are allowed; do not assume global line-freeness of the weighted quotient. In particular a proof that every mass221 weighted C-function under J<=12 decomposes into full lines would contradict this projection, but that classification remains open. The unrestricted singleton interval remains 204--255.

## 1. Collision and noncollinear-triple accounting

Write [z]_+=max(z,0). There are D_d=(17^d-1)/16 directions (D_4=5220, D_5=88741). Each unordered pair has exactly one direction, and each pair lies on exactly one affine line. Thus

    sum_v C_v = binom(N,2),
    C_v = sum_{L of direction v} binom(r_L,2),   r_L=|H intersect L|.

Ignore lines with fewer than two points, so 2<=r_L<=16. For any k>=1, superadditivity of positive excess gives

    sum_L [binom(r_L,2)-k]_+ <= sum_v [C_v-k]_+.       (1)

Indeed if no summand in a direction is positive there is nothing to prove; otherwise subtract k once instead of once per positive summand, and add the other nonnegative pair counts. This charges local configurations against the *same* collision surplus which improves the global direction deficit. It is essential not to replace the sum of positive deficits by the signed deficit alone.

For each affine plane P let t=|H intersect P| and T(P) count its unordered noncollinear triples. Each noncollinear triple determines a unique plane, hence sum_P T(P)<=binom(N,3). In P the local line counts satisfy

    sum_{L subset P} binom(r_L,2)=binom(t,2),
    T(P)=binom(t,3)-sum_{L subset P} binom(r_L,3).    (2)

Again omit lines of size zero or one.

Call a plane active if t>=17 and it has a direction v in its direction plane for which pi_v(H intersect P) is a full 17-point line. Let B(P) count such directions. If t points project onto 17 positions, the number of colliding pairs inside P is at least t-17 (sum binom(m_y,2)>=sum(m_y-1)). Hence global C_v>=t-17.

For each fixed affine line L of size r, the number of active planes through L is at most

    h_r=floor((N-r)/(17-r)).                         (3)

Distinct planes containing L intersect exactly in L; each must contain at least 17-r additional points, disjoint outside L. This is valid in arbitrary ambient dimension. In a proof with N<=N0 we may use the larger h_r computed with N0.

## 2. Finite-plane directions: exact hypotheses

For t>=17 and 0<B(P)<18, adjoin to H intersect P the 18-B(P) points at infinity corresponding to directions without a full projection. The resulting set in PG(2,17) meets every projective line: in a full-projection direction every parallel affine line meets the original set, and in any other direction its infinity point is present. It contains no full projective line: H is line-free, and the line at infinity is not full. Blokhuis's prime-field theorem gives size>=27, so

    t+18-B(P)>=27,   B(P)<=t-9.

If B(P)=0 the latter bound is trivial. If B(P)=18, every affine line meets the original set; adjoining just one arbitrary point at infinity then gives a nontrivial projective blocking set of size t+1>=27. Thus B=18 forces t>=26. For a uniform bound without an extra affine blocking theorem, use

    U(t)=t-9 for t<=25; U(t)=18 for t>=26,
    B(P)<=U(t).                                    (4)

The special t=17 case can equivalently use Redei--Megyesi directly: a noncollinear 17-set determines at least ten of the 18 directions. Equality (B=8) is the Lovasz--Schrijver classification, affine equivalence to {(x,x^9):x in F17}. This consists of two 9-point lines meeting at their common center, with 8 other points on each. It has exactly 512 noncollinear triples (680-2*84); all other lines meet each axis at most once and have at most two points. For a nonextremal t=17 plane B<=7. No equality classification for t>17 is used.

A second bound is elementary. Choose a line L in P containing the maximum r points of H intersect P. Put s=t-r. For a full direction v not parallel to L, each of the 17-r missing positions on L must have some off-line point of H intersect P in its v-fiber (use the affine projection onto L along v). Each of the (17-r)s pairs (missing position, off-line point) determines just one direction. Each full direction uses at least 17-r such pairs. Thus at most s full directions are nonparallel to L. The direction of L itself can be full only if s+1>=17, i.e. r<=t-16. Therefore B<=s+1_{r<=t-16}.

Combine with (4) and B<=18. For nonextremal planes define

    Bmax(t,r)=min(18,U(t),t-r+1_{r<=t-16}),
    with an additional min(7,...) when t=17.

## 3. Local rich-line charge and exact certificate

Choose constants c,b>0 as in the table (or the injective configuration below). Define for 2<=r<=16

    lambda_r=b*[binom(r,2)-k]_+/h_r,
    a_r=c*binom(r,3)-lambda_r.

We claim for every relevant active plane P, with W(P)=sum of [k-C_v]_+ over its full-projection directions,

    W(P) <= c*T(P) + sum_{L subset P} lambda_{r_L}.   (5)

Only 17<=t<=16+k matters, since for larger t every term in W is zero. For t=17 extremal, W<=8k, and the right side is at least 512c+2lambda_9; the finite test checks this.

Otherwise W<=w=(k+17-t)*Bmax(t,r). Two lower bounds on the right side of (5) suffice, without enumerating any planar sets.

First, the maximum line size r bounds total collinear triples by floor((r-2)*binom(t,2)/3), by (2). Alternatively fix the largest line, with s=t-r off-line points. A collinear triple is either all on this line, all off it, or one on it and two off (the off-pair determines at most one intersection). The off-only triples number at most both binom(s,3) and floor((r-2)*binom(s,2)/3). Thus

    Tlow=max(
       binom(t,3)-floor((r-2)*binom(t,2)/3),
       binom(t,3)-binom(r,3)-min(binom(s,3),floor((r-2)*binom(s,2)/3))-binom(s,2)
    ).

The first lower bound is c*Tlow+lambda_r. All other charges are nonnegative.

Second, single out one largest line and let eta=max_{2<=u<=r} a_u/binom(u,2). Applying the remaining pair budget from (2) to all other lines gives

    c*T(P)+sum lambda
     = c*binom(t,3)-sum a_{r_L}
     >= c*binom(t,3)-a_r-eta*(binom(t,2)-binom(r,2)).

This accounts for rich lines even when the crude noncollinear-triple bound is nearly attained. The certificate checks w <= max of these two lower bounds for every t=17..16+k and r=2..16, and checks the separate extremal inequality. All calculations are exact integers/rationals. No assumption of existence of a planar configuration realizing these relaxations is needed.

Sum (5) over active planes. By (3), each global line contributes at most h_r lambda_r=b*[binom(r,2)-k]_+. By (1) and the noncollinear triple budget,

    sum_P W(P) <= c*binom(N,3)+b*sum_v[C_v-k]_+.      (6)

## 4. Selected anchor at low collision in dimension four

Suppose no allowed pair (v,x) with C_v<k exists. For such a direction, at most 2 C_v original points belong to nonunit fibers (a fiber of size j>=2 has j<=j(j-1)). Thus at least N-2C_v unit image points must each lie on some full projected support line. Each full line covers at most 17 of them. Write N=17m. The number of full projected lines is at least ceil((N-2C_v)/17)=m-floor(2C_v/17). Each corresponds to exactly one affine preimage plane of dimension two with v in its direction plane, and conversely. No disjointness of full lines is assumed.

Consequently, counting incidences with the positive deficit [k-C_v]_+,

    sum_P W(P) >= sum_v g(C_v),
    g(d)=[k-d]_+ * max(0,m-floor(2d/17)).

For k<=9 set b=m. For k=10..16 set b=m+(k-9)/9. In every case

    g(d)>=mk-b*d+b*[d-k]_+  for every integer d>=0.

For d<=k this is a finite integer comparison; the certificate checks all d=0..k. For d>=k the right side is k(m-b)<=0 and g=0. (The formula can also be checked directly by the two intervals d<=8 and 9<=d<=k.) Therefore

    sum_P W(P) >= mk*5220-b*binom(N,2)+b*sum_v[C_v-k]_+.

Cancel the common surplus with (6). The certificate verifies the strict gap mk*5220-b*binom(N,2)>c*binom(N,3) in each row. Contradiction proves the theorem, with J=2C_v<=2(k-1).

## 5. Global injective line-free descent

Use N0=289, k=b=1, c=3/256, and the same local tests with only t=17. The collision directions number exactly binom(N,2)-sum_v[C_v-1]_+. If v is injective but its image contains a full line, that line's preimage plane contains exactly 17 points of H and contributes one to W(P). Thus the number of such bad injective directions is at most sum_P W(P). Add the two types and apply (6), cancelling the surplus:

    #bad directions <= binom(N,2)+(3/256)*binom(N,3)
                   <= binom(289,2)+(3/256)*binom(289,3)
                   = 88741-7513/16 < 88741.

There are at least 88741 directions when d>=5. A good one is injective and creates no full line anywhere in its image. Iteration is legitimate because cardinality and line-freeness are preserved. This avoids any dependence on the lower-mass weighted decomposition theorems in the descent to AG4.

## Reproduction and scope

[Lean ProjectionCharge80.lean](../sims/ProjectionCharge80.lean), exact blob 42b6e78b5408296728ce09c651d7202a362bcb26, checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a: 13 finite arithmetic declarations axiom-free (kernel computation, exact scale divisibilities, seven local row certificates, affine minorants, global gaps, injective configuration); three general declarations pos_sub_sum, pair_charge, charged_gap standard axioms only (propext, Classical.choice, Quot.sound). The finite geometry and the classical direction/blocking theorems are analytic, not claimed end-to-end formalized.

[Independent-arithmetic Python companion](../sims/projection_charge80.py), exact blob 8c21e7529a85b76b3f764586b11c97695e971e37, uses Fraction; PASS all rows. Exact positive global gaps respectively 1860,3270,77143/12,6844/11,66625/6,147266/9,224165/19; minimum local margins 27354/2329,12776/1001,2120/171,128/11,1/6,23/9,36/19. Injective gap 7513/16, min local margin 0 (nonstrict local bound suffices).

Classical inputs: A. Blokhuis, *On the size of a blocking set in PG(2,p)*, Combinatorica 14 (1994), 111--114, DOI https://doi.org/10.1007/BF01305953 (nontrivial prime projective blocking set size at least 3(p+1)/2). G. Somlai, *A new proof of Redei's theorem on the number of directions*, Arch. Math. 122 (2024), 575--580, DOI https://doi.org/10.1007/s00013-024-01979-x, Thm 1.1; equality classification Lovasz--Schrijver stated explicitly in Theorem 2.4 of *Erdoes--Ko--Rado theorem in Peisert-type graphs*, https://www.cambridge.org/core/journals/canadian-mathematical-bulletin/article/erdoskorado-theorem-in-peiserttype-graphs/EAB5BAF32BCDF10D92E989D0D2CB41DE, and in B. Csajbok, arXiv:2610.31516. Accessed 2026-12-10. The new ingredient is the simultaneous line-charge/collision-surplus cancellation, not these classical theorems. Scoped searches for the specific F17 line-free collision-aware quotient found no external matching theorem, but priority is not exhaustively assessed. Previous repository comparison: A47's [mass204 projection](seventeen-204-projection-agent47.md), A5/A56 all-dimensional descent, and #4332's earlier missing A80 artifact. No original-solution count.
