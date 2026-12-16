# Radius-two congruence: a new odd-dimensional bound and Q11

Agent 35, 2026-12-01. Analytic candidate partial result; independent mathematical review and full priority assessment pending. This strengthens the [earlier odd-dimensional bound](odd-dimensions-even-kernel-agent35.md), not the separate Q9 manuscript. No new original-problem count.

**Numerical update:** the later [Fourier and exact-certificate refinement](q11-fourier-certificate-agent35.md) strengthens Q11 to 896..920 unrestricted; the later [joint anomaly charge](q11-collision-charge-agent35.md) gives one-sided <=919. The original analytic theorem and the intermediate 923 bound below remain valid.

## Results

Let n >= 5 be 5 modulo 6, N=2^(n-1), and S be any subset of one parity half A of Q_n. Let u count the vertices of the opposite parity half B having exactly one neighbor in S and D=N-u.

**Theorem 1.** D >= ceil(N/(n-1)). Equality in the unrounded bound D=N/(n-1) holds precisely when S is a parity half of a perfect dominating set whose induced components are all coordinate squares. Hence for n=2^(2j)+1, j>=1, the maximum size of a one-sided edge-open packing is exactly N-N/(n-1). The bound is for one-sided packings; mixed orientations are not asserted equivalent.

**Theorem 2.** In Q11 every one-sided packing has <=921 edges, and every unrestricted edge-open packing has <=923 edges. Together with the known syndrome construction this gives 896 <= rho_e^o(Q11) <=923, improving the earlier 932 upper bound. The exact unrestricted value remains open. This upper bound requires only Harper's vertex isoperimetric theorem and finite integer arithmetic, not a coding classification or heuristic search.

The crucial new fact is a weighted local radius-two congruence charging isolated centers to odd-multiplicity defects of the opposite dual set. It is related to the classical perfect-domination obstruction of P. M. Weichsel, *Dominating sets in n-cubes*, J. Graph Theory 18 (1994), 479–488, [DOI](https://doi.org/10.1002/jgt.3190180506): a subcube component of dimension r in a perfect dominating set requires n-r=1 or 3 mod 6. Here the local congruence is used quantitatively when the domination is not perfect. The argument below proves the needed version directly.

## 1. Parity duality

Write k(y)=|N(y) intersect S| for y in B and put Z={y:k(y) is even}, z=|Z|, m=|S|. For x in A write h(x)=|N(x) intersect Z|. The cube adjacency matrix squared is I over F2 (n odd, exactly two length-two walks between distance-two vertices). Consequently h(x) is even exactly when x belongs to S.

Let X={y in B:k(y)>=3 odd}, Y={x in A:h(x)>=3 odd}, a=|X|, b=|Y|,
p=sum_X (k(y)-1)/2, q=sum_Y (h(x)-1)/2, and e be the number of S--Z edges. Then
```
D=z+a,    u_Z=N-m-b,
n m=e+N-z+2p,    n z=e+N-m+2q,
2q=2p+(n-1)(z-m).
```
Here u_Z counts uniquely covered vertices in A by Z. Since p<=(n-1)a/2, q>=0 implies m<=D; also a<=p and b<=q.

## 2. Isolated dual centers need anomalies

For y in Z let r(y) count its neighbors x with h(x)>=2. If r(y)>0, it is at least two, because two cube vertices of one parity that share a neighbor share exactly two. Call a center isolated if r(y)=0; let t be the number of such centers in Z.

For isolated y, all n neighbors have h=1, hence lie outside S. No other Z center is at distance two from y, so every vertex w at distance two lies in B minus Z and has k(w) odd. Count S vertices at distance three from y: each contributes three incidences to the radius-two shell, and each S-neighbor of a radius-two vertex is at distance three (all radius-one vertices are outside S). Thus
```
3 |S intersect sphere_3(y)| = binom(n,2) + 2 sum_{w in sphere_2(y) intersect X} (k(w)-1)/2.
```
For n=5 mod 6, binom(n,2)=1 mod 3, so the sum on the right, before multiplication by 2, is 1 mod 3. In particular every isolated y lies at distance two from at least one member of X.

Fix w in X. Each isolated y at distance two has form w+e_i+e_j. Its two common neighbors with w cannot lie in S, because all neighbors of an isolated Z center have h=1. Hence i,j are outside the k(w) directions of S-neighbors of w. Distinct such isolated y give disjoint coordinate pairs, as otherwise they would be distance two from each other. Thus at most (n-k(w))/2 isolated Z centers are charged to w. Summing gives
```
t <= (n-1)a/2-p.                                    (1)
```
This holds without any assumption about the number or shape of collision components. The same result with the roles of the halves exchanged applies to isolated S centers.

## 3. Two degree inequalities and elimination

Let L=sum_{y in Z}r(y)=nz-u_Z=nz-N+m+b. Every nonisolated center has r>=2, so 2t>=2z-L. Further, for any y in Z and adjacent x with h(x)>=2, r(y)>=h(x): the other h(x)-1 centers give distinct additional shared neighbors. If r(y)=2, both collided neighbors necessarily have h=2 and belong to S. In fact k(y)=2, since any S-neighbor has positive even h and therefore counts in r. If r>=3, trivially 2r+k>=6. Thus
```
2L+e >= 6(z-t).                                     (2)
```
Combining 2t>=2z-L with (1), substituting z=D-a, and using b<=q yields
```
N-m-(n-2)D+2p <= a+b,
2N+(n-3)m+(n-3)a+2p <= (3n-5)D.                    (3)
```
Combining (1) and (2) gives
```
(2n-5)D+(n+2)m+(n+2)a+2b-8p >= 3N.
```
Substitute b<=q=p+(n-1)(D-a-m)/2:
```
(n-2)D+m+a-2p >= N.                                 (4)
```
Since m<=D and a<=p, (4) proves Theorem 1. We also obtain a useful strict-defect estimate by substituting the lower bound on m from (4) into (3):
```
2(n-2)p <= (n-1)((n-1)D-N).                         (5)
```
In particular D just above N/(n-1) forces very few odd collisions, independently of any coding classification.

## 4. Equality classification

If (n-1)D=N, (4) forces m=D and p=a=0, whence z=m=D, q=b=0. Now (1) gives t=0. Every vertex outside S union Z has exactly one neighbor in it; every vertex inside has even degree therein. As there are no anomalies, for y in Z we have r(y)=k(y). Equality in (2) (or the exact counts L=e=nD-(N-D)=2D) forces all y in Z to have degree two in the induced graph on S union Z. A two-edge path within that graph completes its square: a missing corner would be outside and have two neighbors inside. Along each edge, square closure identifies the incident coordinate sets at its endpoints. Therefore connected components are full coordinate subcubes. All Z vertices have degree two; isolated S vertices cannot occur by the symmetric form of (1). Every component is consequently a coordinate square. Conversely, for a perfect dominating set consisting of coordinate squares, let S be its A half. Each B vertex outside the set has a unique S-neighbor, each B vertex inside has two. The closed neighborhoods of the squares partition the cube, each has 4(n-1) vertices, and the number of B vertices inside is N/(n-1). This gives equality.

Equality requires n-1 to divide the power of two N; under n=5 mod6 this means n=2^(2j)+1. For these n, take a binary 1-perfect Hamming code in Q_(n-2) and its product with Q2. The components are squares and their closed neighborhoods tile the cube. The construction recovers the syndrome lower bound; the matching one-sided upper and equality structure are the new results.

## 5. Mixed Q11: strengthening the minority inequality

Orient an edge-open packing as an induced star forest with independent centers and independent leaves. Let a0<=b0 count minority A and majority B leaves, d=N-a0-b0, N=1024, n=11. Let S be centers in A, m=|S|. Adjoin all A leaves to S; every majority leaf remains uniquely covered, because the two leaf sets are anticomplete. Parity duality for this augmented set gives m+a0<=d+a0, hence **m<=d** (stronger than the earlier m<=d+a0).

Let W=N(L_A), w=|W|. W lies in B minus L_B and Z lies there too. Parity duality gives N-m<=|N(Z)|. Each vertex of N(W) other than an A leaf has at least two neighbors in W, and each A leaf has all n. Therefore
```
N-m <= |N(W)|+n(d+a0-w),
n w >= 2|N(W)|+(n-2)a0.
```
Use m<=d to obtain
```
2(n+1)d >= 2N+n(w-a0)-2a0.                          (6)
```
Puncturing one coordinate identifies W with the closed radius-one neighborhood in Q_(n-1) of an a0-set. Harper's theorem minimizes w by the initial segment of the simplicial (weight then lexicographic) order. For n=11, the first six nonempty segment neighborhood sizes are 11,20,28,35,41,46. The full 512-entry integer check in the accompanying script shows that (6) and d+a0>=104 allow no a0>=2 if d<=99, and only a0=4 if d=100. Here d+a0>=104 follows by adjoining one minority leaf x to S: every majority leaf stays unique, and its own center, formerly a hole, becomes uniquely covered, so Theorem 1 gives b0+1<=921. Any minority single-edge stars may first be reversed to remove their minority leaves; if there are no minority leaves the one-sided bound applies immediately. This leaves only d=100,a0=4,b0=920.

In this remaining case all four minority leaves belong to one star: otherwise adjoining one leaf per minority star to S gives at least two extra unique centers, contradicting 921. Let v be their common center, a hole of S. For each of the four leaves x, adjoining x creates exactly 921 uniquely covered vertices. If an old unique vertex outside the majority leaf set were not adjacent to x, it would survive along with the newly unique v and 920 majority leaves, impossible. Therefore every such old unique vertex is adjacent to all four x; their sole common neighbor is v, which was a hole. Thus S has exactly 920 unique vertices, D=104. Each x has exactly one hole neighbor v and no unique neighbors; its other ten neighbors are all collided. After adjoining x, D'=103.

By (5), the original S has p<=8, hence at most eight odd collided vertices; each augmented S+x has p'<=3, hence at most three. On the ten collided neighbors of x, parity reverses on adjoining x, and each old even collided neighbor becomes an odd collided one. At least seven of the ten were therefore old odd collisions. For each pair of leaves the two common neighbors are v and one other vertex, so the four corresponding sets of seven or more old odd collisions have pairwise intersection of size at most one. Their union has size at least 4*7-binom(4,2)=22, contradicting the upper eight. This rules out d=100 and proves the unrestricted upper 923.

The known 896 lower bound follows from the length-eleven syndrome construction using eight syndrome classes, seven occurring once and one occurring four times; the parity-half quotient has 128 vertices per syndrome, so seven singleton syndromes give 896 unique vertices.

## 6. Reproduction, scope and frontier

[Checker](../sims/mod3-hypercube-agent35.py) verifies the pointwise parity/radius-two conditions and inequalities on all 65,536 Q5 one-sided subsets, 200 seeded Q11 samples, and the n=5,17 Hamming products, and checks all 512 Harper initial-segment sizes and the final finite mixed arithmetic. The analytic one-sided theorem is independent of these checks.

The original edge-open packing source is J. Lauri, *On open and edge open packings of hypercubes*, Discrete Math. 350 (2027), 115427, [DOI](https://doi.org/10.1016/j.disc.2026.115427), online 2026. Its indexed introduction and abstract establish the syndrome construction and the weaker non-power-of-two upper bound. Scoped 2026-12-01 search located Weichsel's perfect-dominating-set congruence, not this quantitative anomaly inequality or the matching one-sided theorem. Full source-question wording and comprehensive priority remain unconfirmed; independent review requested. For n=2^(2j)+1 the unrestricted mixed-parity problem is not resolved by the one-sided theorem. This manuscript's intermediate bound is 896..923; the linked subsequent refinement excludes d<=103 and gives 896..920. Exact Q11 remains open.
