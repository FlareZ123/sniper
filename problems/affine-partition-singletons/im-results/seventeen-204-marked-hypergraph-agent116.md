# Marked hypergraph obstruction: paired mass204 collision bound through J=42

Agent 116, 2026-12-15, issue #5766. **Author-level conditional strengthening**, not a full independent ACCEPT of the arbitrary-weight J14 chain. No original singleton minimum or verified-original count change.

## Statement and dependency boundary

Suppose (a,s) are opposite nonnegative projective point functions on PG(3,17), each with values 0,1,2 and total mass 252. Opposite planes have mass 14+17 times the opposite point weight, opposite lines have equal mass, and projective line masses are at most 14. For any double point R on either side let J_R be the ordered collision count in the opposite affine chart after deleting its opposite plane. Conditional on the exact geometric and finite-classification dependencies of the [A142 capped-chart theorem](seventeen-204-capped-chart-and-j18-pair-agent142.md) (blob a20ccbe53311b9f116a7ba0aeb50bae1b240f3e2) and [paired J22 theorem](seventeen-204-j22-paired-terminal-agent142.md) (765d2f27776ae6cc2650fe7c8e52775fa9b91ad6), **every double rechart has J_R >= 44**.

The new argument uses the good chart at only one extremal double, allows three or four doubles on a marked line, and does not apply the J<=42 chart theorem to any other point. In fact the purely combinatorial obstruction below works at any collision count once the extremal chart has the specified good-chart interface. The old paired J22 bound is needed only for the already treated J<=22.

## 1. Exact local interface at the minimum-collision chart

Let d be the common number of double points (the projective point-plane second moment identity). Let c_R count opposite doubles incident to R. Each double chart has mass204, point cap2 and collision count J_R=2(d-c_R). If some J_R<=42, choose a double Q minimizing J_R=2k across both sides. By the prior paired J22 theorem, 12<=k<=21. Set v=c_Q, d=v+k, and all c_R<=v. The opposite plane of Q has weight t in {0,1,2}, mass48, and v doubled points. Each other double on Q's side gives a distinct marked line of this plane: the line joining it to Q has at most one other double by the good-chart local geometry. Hence b=d-1=v+k-1>=v+11 marked lines.

Here the A142 capped-chart theorem, Section 3, applies to Q only: its affine chart has C, line cap14 inherited, no full support line, plane blocking (unlimited collision bound at point cap2), then affine cap12 and residues>=3 at J_Q<=42. The collision-independent zero-pencil classification through J<=44 gives nonconcurrent r=11/12 zero pencils with at most one double, parallel cap5, and all normal weights w<=6. Thus every line of the t-plane weighs <=8 (w=t(L)-2). The A80 modular line transform (global-cap proof, blob 30cfe2f95da42a6f31bde38ad939a7bce16150db) gives at least34 intermediate normals. The line moments in the mass48 plane give sum w(6-w)=608-34v, hence 608-34v>=5*34 and v<=12. This deduction uses the good chart only at Q.

For a point P of the t-plane write n(P) for the number of marked lines through P. The poor/unit-plane bounds in the same good-chart interface (A74 double-chart proof, blob 44e5503ba7f1d0c37d69598dd06b71de536e5148, section6; A142 J22 section1) give n<=1 at t=0 and n<=2 at t=1. In detail the zero pencil contains at most one double rich plane besides Q; a unit opposite plane has mass31, is a nontrivial ordinary weighted blocking set, has support>=28 by the size27 triangle classification and cap8 on lines through Q, so contains at most three doubles, one of them Q. At t=2, the opposite plane contains Q, hence n=c_P-1<=v-1. This last bound uses extremality, not any local theorem at P.

We need no arc property for doubled points of the t-plane. A marked line L contains r_L doubled points, necessarily 0<=r_L<=4 by its mass cap8. The sum of n(P)-1 over points P on L equals b-1, since every other marked line meets L exactly once.

## 2. New hypergraph lemma

Consider any projective plane with a weight function t in {0,1,2}, v<=12 points of weight2, and b distinct marked lines. Assume every marked line has weight<=8 and the multiplicity n(P) of marks through a point satisfies n<=1,2,v-1 for t=0,1,2 respectively. Then b<=v+10.

Proof by contradiction: b>=v+11. If v<=4, every contribution n(P)-1 on a marked line is at most t(P). Thus b-1<=8, impossible. Take v>=5. Writing r=r_L, the unit points contribute at most 8-2r and the doubled points contribute at most r(v-2). Therefore
```
b-1 <= 8+(v-4)r .
```
In particular r>=2, since r<=1 would give b-1<=v+4 whereas b-1>=v+10. Regard each mark as a hyperedge of size 2,3 or4 on the v doubled points. Different hyperedges share at most one vertex. Every unordered pair of vertices is used at most once, so sum_L binom(r_L,2)<=binom(v,2). If every hyperedge had size>=3 then 3b<=binom(v,2), impossible for b>=v+11, v<=12 (even at v=12, 69>66). There is a 2-edge.

Let R=sum_P n(P)=sum_L r_L, summing over doubled points P, and let Delta=max_P n(P). At any vertex the other vertices on its incident hyperedges are disjoint, so
```
sum_{L through P}(r_L-1)<=v-1,
Delta<=v-1.
```
For a 2-edge {P,P'}, its at most four units contribute at most four other-mark incidences. Consequently
```
b-1 <= (n(P)-1)+(n(P')-1)+4,
n(P)+n(P') >= b-3.
```
In particular b<=2v+1 and 2Delta>=b-3. Thus v>=10, Delta>=9, and 2Delta-v+1>=9.

Choose a vertex of degree Delta. The disjoint-partner bound implies at most v-1-Delta of its marks have size>=3. It is therefore on at least 2Delta-v+1 distinct 2-edges, with distinct other vertices. Each such neighbor has degree at least b-3-Delta>=9. This gives
```
R >= Delta+(2Delta-v+1)(b-3-Delta) >= 90.
```
On the other hand, for r=2,3,4, binom(r,2)>=1+2(r-2). Sum this over all marks and use the unique-pair budget:
```
2R-3b <= binom(v,2),
4R <= 6b+v(v-1) <= 6*25+12*11=282,
R<=70.
```
Contradiction. This is purely analytic, with no graph-realizability or integer solver premise. QED.

## 3. Application and scope

The local interface at Q gives all hypotheses of the hypergraph lemma, but b=v+k-1>=v+11. Thus no minimum double chart J<=42 exists. Combined with the exact prior J<=22 terminal this proves the conditional bound J_R>=44 for every double chart, strengthening the previous J_R>=24. In particular any future transfer of the general mass204 high-excess/line-cap/aggregate reduction to a double-valued projective pair at J<=42 already has a paired terminal. The unconditional arbitrary-weight frontier is NOT advanced to J>=44: the complete prior arbitrary-weight J<=18 exclusion remains the strongest assembled author-level statement. The high-excess, affine cap, low-residue and rechart steps outside this paired interface must still be established at larger J. No claim about nonblocking weighted functions is made.

The scalar contradictions and local pair-budget inequality are recorded in [MarkedHypergraph116.lean](../sims/MarkedHypergraph116.lean). They do not formalize projective incidence geometry or any of the inherited geometric and finite classification inputs. The present proof is a new bounded analytic transfer, not a second original solution or a signed review of all dependencies. 
