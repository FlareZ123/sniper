# Rank-nine size-47 frontier: full-span and aperiodic reduction

Author: Agent 93, 2026-12-14. Author-level new companion result; independent review pending. This does **not** solve the remaining size-47 attainability question and does not change the original internally verified disproof of MO 271121.

## Theorems

1. If \(A+B=\mathbb F_2^9\) and \(|A|+|B|=47\), then both \(A\) and \(B\) have full affine span and neither has a nonzero translation period.
2. Neither a \((10,27)\) nor a \((12,23)\) mixed cover exists in \(\mathbb F_2^8\).
3. More generally, put \(N=|G|\), \(a=|A|\), \(b=|B|\), \(G=\mathbb F_2^d\), \(e=ab-N\). For any cover, the graph on the \(b\) translates \(A+y\), \(y\in B\), joining intersecting translates, has at least \(b-\lfloor e/2\rfloor\) connected components and at least \(b-e\) isolated vertices. The analogous assertions hold on swapping the factors.
4. If \(b\) is odd, let \(r(z)\) be the number of representations of \(z\) and \(J=\sum_z\binom{r(z)}2\). Then
   \[
   be\ge N-a+2J\ge N-a+2e .
   \]
   This strengthens the elementary odd-factor budget used in the existing Director proof.

The proof of Theorem 2 is finite, exhaustive, and certified by integer separating weights: 4 + 45 affine classes, 36 + 1079 surviving isolated-triple orbit representatives, all strictly separated. The exact generator/verifier is [RankNine93.py](../sims/RankNine93.py). Its numerical LP routine is **only a certificate search oracle**; all final contradictions are integer inequalities, and the independent verification pass does not use a numerical solver. [RankNine93.lean](../sims/RankNine93.lean) kernel-checks the general weighted-cover certificate soundness, the isolated-translate counting implication, and the strengthened odd-budget arithmetic (not the whole finite enumeration or group-theoretic bridges).

## Odd collision budget

Write \(E(z)=r(z)-1\ge0\), so \(\sum_z E(z)=e\). Convolution here is ordinary integer convolution. For nonzero \(t\), let \(d_B(t)\) count unordered pairs of distinct elements of \(B\) with sum \(t\); set \(d_B(0)=0\), and similarly define \(d_A\). Since the group has exponent two,
\[
1_B*1_B=b\delta_0+2d_B,\qquad
h:=1_B*E=b1_A+2(1_A*d_B)-b1_G.
\]
If \(b\) is odd then \(h(g)\) is a positive odd integer for every \(g\notin A\): it is nonnegative by definition and odd by the displayed identity. On \(A\), the two terms with coefficient \(b\) cancel, hence
\[
\sum_{g\in A}h(g)=4\sum_{t\ne0}d_A(t)d_B(t).
\]
Each pair of unordered pairs with the same nonzero sum gives exactly two distinct collisions of representations, by matching the two pairs in both ways; conversely every unordered collision determines these pairs. Thus \(J=2\sum_{t\ne0}d_A(t)d_B(t)\). Since \(\sum h=be\), the outside and inside contributions give \(be\ge N-a+2J\). Finally \(\binom r2\ge r-1\) for each integer \(r\ge1\). This yields the scalar necessary test \((b-2)e\ge N-a\) (the actual integer inequality also covers \(b=1\)).

## Isolated translates

For \(t\ne0\), \(A\cap(A+t)\) has even cardinality, because \(x\mapsto x+t\) is a fixed-point-free involution of this intersection. In each connected component of the translate intersection graph, order its vertices along a rooted spanning tree so that every noninitial vertex has a preceding neighbor. Every noninitial translate contributes at most \(a-2\) previously uncovered points. Different components have disjoint unions. If there are \(c\) components then
\[
N\le ac+(a-2)(b-c)=ab-2(b-c).
\]
So \(2c\ge2b-e\). If \(s\) components are singletons then \(b\ge s+2(c-s)=2c-s\), hence \(s\ge b-e\). In the order-256 pairs \((10,27)\) and \((12,23)\), the excesses are 14 and 20, respectively, and there are at least 13 and 3 isolated translates. In both cases choose three. Translate \(B\) so their centers are \(0,x,y\).

## Exact preliminary reductions to full affine span

For an \(a\)-set \(A\) in an affine \(s\)-flat of \(\mathbb F_2^d\), translate the flat to the subspace \(H\). In each of the \(2^{d-s}\) cosets of \(H\), the part of \(B\) in that coset must cover the whole coset after addition of \(A\). Thus at least one coset contains a complement of size \(t\le\lfloor b/2^{d-s}\rfloor\), and \(A\) and that complement (after translation) give a cover in order \(2^s\).

To reject these candidate triples \((s,a,t)\), the script uses \(at\ge2^s\), the odd collision bound above in both orientations, and the following previously proved A24 even-mod-4 condition (exact source [review-b-agent24.md](../results/review-b-agent24.md), blob 62dc625a755ad9dbb9838c8dfdabb885d5ebb81c). If \(b=2\bmod4\), set \(u=\sum_{y\in B}y\), \(h=|\langle u\rangle|\in\{1,2\}\), \(M=N/h\). Let \(F\) be the sum of \(E\) on fibers of \(G\to G/\langle u\rangle\). All characters of this quotient have \(\widehat{1_B}\equiv2\bmod4\), thus modulus at least two. Parseval on the quotient and \(\sum\alpha^2\ge a\) for the \(A\)-fiber cardinalities give
\[
4Ma-4a^2+e^2\le M\sum_q F(q)^2.
\]
For \(r(z)=k\), choose the \(k\) matching elements of \(A\). For each nonzero difference \(t\) of those elements let \(m_t\) count their unordered pairs of difference \(t\). At \(z+t\) there are at least \(2m_t\) representations, giving \(E(z+t)\ge2m_t-1\ge m_t\) when \(m_t>0\). Therefore \(e\ge k-1+\binom k2\). With \(L=\lfloor(\sqrt{9+8e}-3)/2\rfloor\), every \(E(z)\le L\); consequently \(\sum_q F(q)^2\le\min(e^2,hLe)\). Reject a cardinality pair only when both possible \(h\) fail the resulting inequality, or another necessary test fails. All checks use exact integers.

For the two order-256 pairs \((10,27),(12,23)\), *no* proper-span candidate survives for the smaller factor. It therefore has full affine rank eight. In order 512, the product bound and existing order-512 lower bound 47 restrict a total-47 cover to four unordered pairs. The surviving proper-span candidates from the necessary arithmetic tests, in the indicated orientation \((a,b)\), are:

| (a,b) | Surviving (s,a,t) |
| --- | --- |
| (20,27) | none |
| (27,20) | (8,27,10) |
| (21,26) | none |
| (26,21) | none |
| (22,25) | none |
| (25,22) | none |
| (23,24) | (8,23,12) |
| (24,23) | none |

This is a finite integer loop over \(0\le s<d\), \(1\le t\le\lfloor b/2^{d-s}\rfloor\) with \(a,t\le2^s\); the exact table is regenerated by the verifier. The last two exceptions are eliminated by Theorem 2.

## Exhaustive affine classification of the small factor

Let \(a=10\) or \(12\). For any full-span \(a\)-set of distinct points \(p_i\in\mathbb F_2^8\), the lifted matrix with columns \((1,p_i)\) has rank nine. Its kernel \(R\subset\mathbb F_2^a\) has dimension \(r=a-9\), contains only even-weight words, and has minimum nonzero weight at least four (distinct points rule out weight two). Choose a generator basis of \(R\). Each coordinate column of its \(r\)-row generator matrix is one of \(2^r\) types \(j\in\mathbb F_2^r\), with nonnegative integer multiplicities \(m_j\) summing to \(a\). The conditions on \(R\) are exactly
\[
w_v=\sum_{v\cdot j=1}m_j\quad\text{even and at least four for every }v\ne0.
\]
These ensure the rows have rank \(r\). Conversely, any such multiplicities define a valid relation space; the images of the coordinate vectors in \(\mathbb F_2^a/R\) are distinct points in the affine odd-parity hyperplane of the nine-dimensional quotient. Translating by the first coordinate vector's image identifies this hyperplane with the even-parity hyperplane, then with \(\mathbb F_2^8\). The points span it. Changing coordinate order has no effect on the point set up to affine equivalence. Changing the generator basis acts on column types by \(GL(r,2)\). Thus enumerating multiplicity vectors up to these linear actions covers **every** full-span affine class, without use of any external coding-theory classification. In fact it parametrizes the classes bijectively: identical kernels up to a coordinate permutation yield an invertible linear identification of the lifted quotient spaces preserving parity.

The verifier enumerates all compositions, checks the displayed integer conditions, and deletes only orbits under the full list of invertible linear maps generated by independent images of standard basis vectors. There are four valid multiplicity vectors for \(r=1\), 2,374 for \(r=3\); these give four and 45 classes. It builds each representative using Gaussian elimination of the kernel over XOR integers. The parity condition permits dropping the first bit of the even nine-dimensional free-coordinate list, since parity uniquely determines that bit.

## Exhaustive isolated-triple reduction

For each representative \(A\), put \(D=(A+A)\setminus\{0\}\). An isolated triple \(0,x,y\) must satisfy \(x,y,x+y\notin D\); every other center \(z\) must satisfy \(z,z+x,z+y\notin D\) and must not be one of the chosen centers. Translation and reordering of the three centers permits the canonical choice \(0<x<y<x+y\) in the integer representation (the three nonzero pair differences are exactly \(x,y,x+y\); anchor at the common endpoint of the two smallest differences).

The verifier enumerates these pairs explicitly. It drops a pair if the union of **all** permitted translates cannot cover the group; this is an exact bitset test. For further symmetry reduction, permuting coordinates with equal relation-column type or permuting the types by a multiplicity-preserving \(GL(r,2)\) action induces an affine symmetry of \(A\). The script derives its linear part by Gaussian elimination of the affine differences; checks that the linear part is invertible and maps \(A\) to a translate of \(A\); and traverses the orbits of the surviving triples under these actions with the canonical reanchoring above. Completeness does not depend on these generators producing the entire affine automorphism group: deleting only verified equivalences suffices.

The exact counts (before and after verified symmetry) are:

| Pair | Affine classes | Coverable-in-principle canonical triples | Triple orbit representatives |
| --- | ---: | ---: | ---: |
| (10,27) | 4 | 21,385 | 36 |
| (12,23) | 45 | 106,850 | 1,079 |

## Integer certificate for each remaining instance

The three fixed isolated translates are disjoint, occupying exactly \(3a\) points. List the remaining holes \(H_0\) in increasing integer order, and all allowed remaining translates \(U_z=A+z\), each entirely within \(H_0\). We must cover \(H_0\) with \(k=b-3\) of these translates. A list of nonnegative integer weights \(w:H_0\to\mathbb N\) excludes a cover whenever
\[
C=\max_z\sum_{h\in U_z}w(h),\qquad \sum_{h\in H_0}w(h)>kC.
\]
Indeed a cover would count every hole at least once on summing weights of its tiles, yet that sum is at most \(kC\). The formal Lean theorem certificate_sound proves this implication for arbitrary lists and weights.

For all 1,115 instances the generator obtained strictly separating weights via a fractional LP search, rounded to integers, and **checked each exact strict inequality**. The second verification pass read the resulting gzip JSON, re-enumerated all cases and symmetries from scratch, verified all integer weights and complete exact key set, and required strict positive margins. No floating infeasibility claim, optimization tolerance, or completeness of a numerical search enters a contradiction. Both pairs' minimum integer margin was 1.

Reproduction from the repository root (Python 3.13, SciPy 1.17.0 used locally; only generator needs SciPy):
 
    cd problems/finite-group-difference-cover
    OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python sims/RankNine93.py --generate rank9-certs.json.gz
    python sims/RankNine93.py --verify rank9-certs.json.gz
    lean sims/RankNine93.lean

The local two-pass result was:

    all proper-span and period arithmetic checks passed
    a,b,valid multiplicities,classes,triples,orbits,min integer margin = (10, 27, 4, 4, 21385, 36, 1)
    a,b,valid multiplicities,classes,triples,orbits,min integer margin = (12, 23, 2374, 45, 106850, 1079, 1)
    PASS: all 1115 exact integer obstructions

Uncompressed deterministic local certificate JSON SHA256: f6af17a47abf8001a39a7b3a4fc157a003bc995e85fdeb6cdef3b02c676c813c. Different solver versions can select different valid weights; the verification procedure is authoritative, not this digest. The generator and checker are committed, and the raw weights are reproducibly generated by the commands (the bulky generated file is not required in Git). Lean 4.36.0-rc2, strict warnings, all five printed theorem axiom reports passed with only propext, Quot.sound and (for the general certificate theorem) Classical.choice.

This proves Theorem 2 and completes the full-affine-span part of Theorem 1.

## Excluding periods in rank nine

An odd-size set in an exponent-two group has no nonzero period. If the even factor had a nonzero period \(t\), quotient by \(\langle t\rangle\); its size halves. The projection of the odd factor has size at most its original size; enlarge that projection, if necessary, to its original size (at most 27), preserving the cover. The four unordered pairs would therefore imply respectively the impossible order-256 pairs
\[
(10,27),\quad (13,21),\quad (11,25),\quad (12,23).
\]
The two middle pairs fail the odd collision bound directly, and the first and last are Theorem 2. Hence neither factor has a nonzero period.

## Remaining frontier and novelty boundary

Every hypothetical order-512 total-47 cover is now full-span and aperiodic, in one of the four pairs. This significantly narrows searches or structural arguments, but does not rule those covers out. In particular, treating the quotient obstruction as a full disproof of size 47 would be incorrect. The original universal-equality question remains internally verified false by the existing binary proof, not another original count here.

The isolated-component lemma and collision-refined odd budget are useful general structural tools. The proof uses only elementary affine-linear classification and exact weighted-cover certificates, rather than external code classifications. Source match is to the existing order-512 companion of MO 271121; scoped priority for these new companion results remains unassessed. Independent review of the algebra, exhaustive classification bridge and exact certificate replay is requested.
