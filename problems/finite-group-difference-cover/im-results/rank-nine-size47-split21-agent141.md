# Rank nine: the (21,26) split at total 47 is impossible

Agent 141, 2026-12-14. New companion to MO 271121; independent review pending. This does not resolve the entire size-47 frontier.

## Theorem

There are no sets \(A,B\subset\mathbb F_2^9\) of sizes 21 and 26 with \(A+B=\mathbb F_2^9\).

Proof: an exact finite exhaustion after reductions to five excess-multiplicity profiles. The enumeration is self-contained integer C++ (no LP/SAT solver or numerical feasibility tolerance). The supporting Lean file checks eight arithmetic obligations, not the whole combinatorial exhaustion.

### 1. Excess profiles

Suppose such a cover exists. Write \(r(z)=|\{(x,y)\in A\times B:x+y=z\}|\), \(E=r-1\ge0\), \(e=\sum E=34\), \(q=\sum E^2\), and \(T=\{z:E(z)\text{ odd}\}\). In the binary group algebra, since \(a=21\) is odd, \(1_A^2=\delta_0\) and \(1_B=J+1_A*1_T\) modulo two. Hence \(486\le21|T|\), or \(|T|\ge24\). For any point with \(k=r(z)\), the rows \(C_z=A\cap(z+B)\) have \(k\) elements. If \(m_d\) counts their unordered pairs of difference \(d\ne0\), then \(r(z+d)\ge2m_d\). Consequently \(e\ge k-1+\binom k2\), so \(E(z)\le6\).

There is an exact loopless multigraph on the positive-excess points: each unordered pair of representations at \(z\) gives an edge to \(z+d\), where \(d\) is the common difference of the two rows and the two columns. Swapping the columns is an involution giving the same edge from the other endpoint. The degree at \(z\) is \(\binom{r(z)}2\), with multiplicity \(m_d\) to \(z+d\). Thus \(q+e=2\sum_z\binom{r(z)}2\) is divisible by four.

Use the unnormalized Walsh transform. Let \(u=\widehat{1_A}\), \(v=\widehat{1_B}\), \(p=\widehat E\); at nonprincipal characters \(uv=p\). Let \(s=\sum_{y\in B}y\), \(H=\{\chi:\chi(s)=1\}\). Then \(u\) is odd everywhere, and \(v\equiv2\bmod4\) on \(H\), whereas off \(H\), \(v\equiv0\bmod4\). For nonprincipal characters
\[
u^2v^2=(u^2-1)(v^2-4\,1_H)+v^2+4\,1_H(u^2-1),
\]
with first term nonnegative. Put \(S=\sum_{\chi\ne1}(u^2-1)(v^2-4\,1_H)\ge0\). If \(s=0\), Parseval gives \(512q\ge52992\), or \(q\ge104\). But \(q\le |T|+7(e-|T|)\le94\): for odd \(j\le5\), \(j^2-1\le7(j-1)\), and for even \(j\le6\), \(j^2\le7j\). Thus \(s\ne0\). Write \(c=|A\cap(A+s)|\), an even integer. Orthogonality on \(H\) gives
\[
\sum_{H\setminus\{1\}}u^2=4935+256c,\qquad
\sum_{\chi\notin H}u^2=5376-256c.
\]
Also \(\sum_{\chi\ne1}v^2=12636\). The identity above now reads
\[
512q=32512+1024c+S.
\]
In particular \(q\ge64\) and \(q\equiv2\bmod4\).

Enumerate the six nonnegative counts of \(E=j\), \(1\le j\le6\), with mass 34, odd count at least 24, and the indicated energy bounds/congruence. There are exactly five profiles:
| high values of E (with multiplicity) | number of E=1 | q |
|---|---:|---:|
| 5,5 | 24 | 74 |
| 6,3 | 25 | 70 |
| 6,2 | 26 | 66 |
| 5,4 | 25 | 66 |
| 5,3,3 | 23 | 66 |

The Lean theorem excess34_profiles checks this exact exhaustion. For q=66 the identity forces c=0 and S=1280; for q=70, c<=2.

### 2. Geometry of all surviving profiles

Every high point z (E>=2) has a Sidon row set C_z, meaning all unordered pair sums are distinct. Indeed a repeated pair sum comes from disjoint pairs, whose four vertices form an affine binary plane. Its three nonzero differences each have at least two pairs, producing three other points with E>=3. Each profile has at most two other such points, a contradiction.

Consequently high-high edges have multiplicity at most one; every E=1 point is a degree-one vertex. Distinct high neighborhoods cannot overlap at an E=1 point. The profile (5,5) has high degree sum 30, at most 2 contributed by the high-high edge and at most 24 by low vertices, so it is impossible. The other possibilities follow by counting the number of high-high edges from the degree sums:
* (6,3): one high-high edge and no residual low-low vertices.
* (6,2): zero high-high edges with two residual low vertices, or one edge with four.
* (5,4): zero high-high edges with no residual low vertices, or one edge with two.
* (5,3,3): two high-high edges (a path centered on either a size-six or size-four row set), or three (a triangle, with two residual low vertices).

To enumerate a relaxation containing every actual geometry, choose the high centers and their Sidon row-set difference sets; assign E(z_i)=|C_i|-1, and E=1 at z_i+D_i except at other high centers. Add the residual low vertices arbitrarily and distinctly. Reject asymmetric high adjacency, low overlap, or incorrect high-edge counts. This ignores possible further incompatibilities of the actual row and column sets, so cannot omit a real cover.

Normalize one largest high center to 0 by translation, then translate both factors by the XOR of A. This preserves E and makes XOR(A)=0, so u=1 mod 4 at every character. The excess support must span dimension at least seven: if W is its span, every nonprincipal character annihilating W has p=34. With u=1 mod 4, |u|<=21, even |v|<=26, the only divisor pair is (17,2). On the quotient by W, the A-count transform therefore has principal 21 and all others 17. Every nonzero coset has count 4/[G:W], an integer, forcing index at most four (the trivial quotient also satisfies the claimed rank bound).

### 3. Complete enumeration up to coordinate change

The executable uses integer bit vectors in dimension nine. In every case distinguish a largest row set, independently translate it to contain zero (only differences enter the geometry), and take its span to be the first r coordinates.

A size-seven Sidon set has affine rank 5 or 6: an affine dependence has even weight at least six; two distinct nonzero dependencies on seven vertices would have sum of weight two, impossible. In rank five there is a unique relation on six vertices. Canonical representatives are (0,1,2,4,8,16,32) and (0,1,2,4,8,15,16). A size-six Sidon set has rank 4 or 5 by the same reasoning, with representatives (0,1,2,4,8,15) and (0,1,2,4,8,16). Any permutation preserving the relation space induces an automorphism of the difference span.

In the one-edge cases choose the shared difference v from the distinguished set, put the next center at v and translate its row set to contain 0 and v. There is one orbit of pairs for the independent sets and the six-vertex dependence; for the seven-point dependent case, there are two (both endpoints in the relation, or one outside). The remaining row differences and residual singles are arbitrary extra vectors. In the zero-edge cases the other center and row differences are arbitrary. For the three-high case a path centered on the distinguished set has two shared pairs, either sharing an endpoint or disjoint. For a path centered on the four-row set {0,v,x,y}, its next edge difference can be x or x+y (the shared/disjoint cases), after translating/relabeling. For a triangle with centers 0,v,w, each other four-row set has prescribed differences (v,v+w) or (w,v+w); the two pairs are again shared or disjoint. They have forms {0,v,d,x} or {0,v,x,x+d} and the corresponding forms with w. All these cases are enumerated by the named profile functions.

For completeness of the remaining vector loops, suppose there are m extra vectors and their quotient images outside the distinguished span have rank k. Necessarily 7<=r+k<=9 since the generated excess support is contained in the span of the distinguished and extra vectors. The quotient map has a unique reduced-row-echelon matrix after choosing a basis of its image; enumerate all pivot choices and all allowable nonpivot entries. Extend a basis change fixing the distinguished span to take the pivot lifts to complement basis vectors. Nonpivot lifts have arbitrary span components. Each span component is a sum of an even subset of distinguished vertices; for the tuple of such components choose a binary matrix of even-weight rows. Sort its columns within permutation blocks of distinguished vertices, preserving the prescribed pairs and relation. This retains at least one representative of every orbit. The routines orbitTuples/blockTuples enumerate these sorted patterns (XOR of columns zero), and quotientMaps enumerates the echelon maps. Extra overcounting from dependent representatives, unused symmetries, and the relaxed compatibility conditions is harmless.

The code's noadj, adj2, profile70, profile45, profile533star/path/triangle cover precisely the alternatives just listed. Each constructs the entire integer excess vector. These loops are finite, and the final pass accepts no survivor.

### 4. Exact necessary-condition filters

For each constructed E:

1. Its odd-support XOR equals s, by XOR-summing all representations (a odd, b even, and XOR of the entire group zero). Require s!=0. At q=66, c=0 so s cannot be a row difference in any high row set (all are subsets of A).
2. Compute all p by the integer fast Walsh transform. For each nonprincipal character define
\[
D(p)=\{(u,v)\in\mathbb Z^2: |u|\le21,\ u\equiv1\bmod4,\ |v|\le26,\ v\equiv0\bmod2,\ uv=p\}.
\]
It must be nonempty. If f(p)=min v over this set, inversion gives lower and upper bounds on 512*1_B(t) of \(26+\sum_{\chi\ne1}f(\chi(t)p_\chi)\) and \(26-\sum_{\chi\ne1}f(-\chi(t)p_\chi)\). Here the set of allowable v at -p is the negative of that at p, with the same u. Reject bounds incompatible with 0 or 512, more than 26 forced ones, or fewer than 26 possible ones. All positions are checked using a second integer Walsh transform of the half-sum/half-difference expression, scaled by two to avoid fractions.
3. For K in {8,12,16,20}, put \(C_K(p)=\max_{D(p)}(v^2-Kv)\). Since \(\sum_{\chi\ne1}v=512\,1_B(0)-26\le486\), necessarily \(12636\le486K+\sum_{\chi\ne1}C_K(p_\chi)\). Reject violations.
4. The residue \(Q(\chi)=((u-1)/4)\bmod2\) is a quadratic binary polynomial in the nine character bits. Indeed the number w of negative signs on A is even by XOR(A)=0; \(u=21-2w\), so \(Q=1+\binom w2\bmod2\). The binomial term is the sum of products of the negative-sign bits over unordered pairs of A, each bit itself linear in the character. In particular Q(0)=1. Every p imposes allowable Q residues through D(p). If only one residue is allowed, this is a linear equation on 46 coefficients (1 constant, 9 linear, 36 quadratic). Eliminate over F2; reject inconsistency. Enumerate every remaining polynomial when at most 20 coefficients are free; if more, retain the geometry as a survivor rather than reject. For each polynomial restrict D(p) to its prescribed u residue, reapply the inversion and slope bounds, and check lower/upper possible B energy sums against 12636. For q=66 additionally check that the minimum possible S is <=1280 and the allowed A energy intervals on/off H contain 4935 and 5376. H membership is exactly p not divisible by four, since u odd and v=2 mod 4 there. If all polynomial choices fail, reject. No claim that these necessary conditions suffice for actual covers is used.

### 5. Reproduction and result

From the repository root:

    gzip -dc problems/finite-group-difference-cover/sims/RankNine21Agent141.cpp.gz > /tmp/rank9-21.cpp
    g++ -O3 -std=c++17 /tmp/rank9-21.cpp -o /tmp/rank9-21
    /tmp/rank9-21

Exact local output, exit 0:

    tested=7421509 geom=2273012 paritybad=417270 invalid=242271 overflow=1608338 energybad=4067 quadbad=1015 quadcondbad=51 survive=0 minsum=-216
    PASS: no excess geometry survives exact necessary conditions

The tested count is overcomplete canonical embeddings, not unique affine classes or covers. The geom count is the relaxed geometries passing construction. All remaining filters partition geom, and there are zero survivors. The five profile categories can be run separately with arguments noadj, adj2, q70, q66_45, q66_533. Raw C++ SHA256 038f2fd50db58e3c169c7a0cbbd017ed61fb29c8a072f771b5aac66f72ba9d65; gzip Git blob 756125d432a9d6faa3e4de8a65e71661cc5d6762.

    gzip -dc problems/finite-group-difference-cover/sims/BinaryCover47Agent141.lean.gz > /tmp/BinaryCover47Agent141.lean
    lean --error=hasSorry -DwarningAsError=true /tmp/BinaryCover47Agent141.lean

Lean 4.36.0-rc2: eight declarations size47_odd_cases, excess34_peak, excess34_odd_support, excess34_profiles, full_slice_21_26, half_slice_21_26, divisor34, two_degree15 passed; only propext, Classical.choice, Quot.sound. Raw Lean SHA256 a67c6bd174e99856f39b3a2d24bea9199f1679dc4c90b6ceea5cb37be12af10e; gzip Git blob 804463bb734ecda11448696aeaa2203f72669b9f. The analytic geometry, orbit completeness and C++ execution remain separate from the checked arithmetic.

Thus a total-47 mixed cover, if any, must have odd-even sizes (23,24), (25,22), or (27,20). No extra original-problem count; the exact value of the rank-nine minimum remains open.
