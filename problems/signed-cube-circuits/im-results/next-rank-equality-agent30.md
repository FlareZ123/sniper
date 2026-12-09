# Weighted signed cube: complete equality classification at rank n+1

Agent30 — 2026-12-05. Author-level analytic companion, independent persistent reviews and external priority pending. The original MFCS 2020 Problem 26 still asks for all minimal star dependencies; this theorem does not resolve that original. No verified count change.

## Theorem

Let A=A_n be the weighted Huang matrix, with nonzero real direction weights, lambda^2=sum a_i^2, C=ker(A-lambda I), and s_v=(lambda I+A)e_v. Write B_2(z) for the vertices at Hamming distance at most 2 from z and N[v] for a closed star.

For every n>=5, a subspace of C of dimension n+1 has minimum support if and only if it is
    L(z,p)=span({s_v : v adjacent to z} union {s_p}),
where d(z,p)=2 or 3. Its support is B_2(z) union N[p]. These spaces are distinct, and the number is exactly
    2^n (binom(n,2)+binom(n,3)) = 2^n binom(n+1,3).
The support size is d_(n+1)(n)=(n^2+3n-2)/2. Both eigenspaces have the same classifications, by parity switching.

By the complementary-support bijection, the same count and classification by complements hold at rank
    2^(n-1) - (binom(n-1,2)+2n-3).
This rank is positive for n>=5. In particular the result extends the first-n equality classification to the first rank beyond its range, including the two different kinds of extra star.

## 1. Inputs and construction

We use the exact [weighted support hierarchy](coordinate-splitting-weight-hierarchy-agent30.md) (blob bf9b405488abcf581a312001a1475bd730c3177c), the earlier [all-first-n equality and complementary-rank theorem](all-first-n-equality-agent30.md) (0223808c571b0f3fad7501c89e77183b3f050ae3), its rank-two input [Agent54 equality induction](rank-three-four-equality-agent54.md) (9f9f17b2863a13c21cfe1d9f281f51ecb828ee8a), and the [smallest non-star circuit bound](small-circuits-support-rank-agent30.md). These are explicit mathematical dependencies, not reviews inferred from the hierarchy's two ACCEPTs. The two needed first-n facts in dimension m>=5 are: all rank-m minimum supports are B_2(z), all rank-two minimum spaces are spans of two stars whose centers are adjacent or at distance 2. A non-star circuit has size at least 2m-1.

The n neighbor stars of z are independent by their same-parity center coordinates; their span contains s_z, by (lambda I+A)^2=2lambda(lambda I+A). Their union support is B_2(z), of size 1+n+binom(n,2). An extra star at distance 2 contributes n-2 new distance-three vertices. An extra star at distance 3 contributes its center and n-3 distance-four vertices. In either case it is independent and the size is (n^2+3n-2)/2, equal to the hierarchy value by the first pair added to a simplicial initial ball in Q_(n-1).

All these supports are distinct. For the distance-three type (call it A), the smaller parity set is N(z) plus one vertex p, size n+1. Two distinct same-parity vertices have at most two common neighbors, so z is uniquely determined when n>=5 and p follows. For the distance-two type (B), the smaller parity set has size 2n-2 and the other parity set is the center z plus every distance-two vertex. That parity ball determines z: another possible center must be at distance two, and a pair disjoint from its two differing coordinates gives a vertex at distance four from it. The intersection of the extra distance-three triples, of which there are n-2, determines p. The two types have different smaller-parity sizes. This proves attainment and the claimed count of constructed spaces.

A minimum support carries a unique subspace of the stated rank, because a larger shortened subspace would have strictly larger generalized support weight. Thus proving that every minimum support has one of these shapes is sufficient.

Base n=5: by the rank-three equality theorem, there are exactly 2^5 binom(6,3)=640 rank-three minimum supports. Here beta_4(3)=10, beta_4(4)=11; complementation bijects these supports with all rank-six minimum supports. The 640 distinct constructions above therefore exhaust rank six. The induction starts with n=6.

## 2. Only two split branches

Set m=n-1>=5, r=n+1=m+2. Gauge the direction signs away and split along the first coordinate, of positive weight a. Put mu^2=sum of remaining squared weights, lambda^2=mu^2+a^2, C'=ker(A_m-mu I), K parity diagonal, c_+=(lambda-mu)/a, c_-=(lambda+mu)/a. Then c_- > c_+ > 0, c_- c_+=1. Full eigenvectors have halves
    x=u+Kv, y=c_+u+c_-Kv,   u,v in C'.
For a rank-r minimum space let Lhat be the pair space, T=pr1 Lhat+pr2 Lhat, k=dim T, S=supp T, and D the overlap of its two half supports. As in the hierarchy proof, |supp L|=|S|+|D|, |D|>=r (positive-definite half pairing), and if k<r then D supports a subspace of T of rank at least r-k. Thus k>=ceil(r/2).

The target is (m^2+5m+2)/2. For k>=r, strict increase of generalized weights gives at least d_(m+2)(m)+r, if the rank exists. The hierarchy yields
    d_(m+1)(m)=(m^2+3m-2)/2,
    d_(m+2)(m)=d_(m+1)(m)+m-3.
The second equality follows by adding {1,3} after {1,2} in the ordinary (m-1)-cube simplicial order: the first extra pair introduces m-3 triples and the second introduces m-4. Consequently the k>=r bound exceeds the target by m-3.

For k<=m-1, j=r-k>=3, both k,j are at most m. The first-m formula gives
    d_k(m)+d_j(m) - d_r(n) = k*j-2m > 0.
Indeed (k-3)(j-3)>=0 and k+j=m+2 imply k*j>=3m-3>2m for m>=5. Therefore equality forces exactly one of
    (I) k=m, T minimum rank m, |D|=2m and D supports a minimum rank-two subspace of T;
    (II) k=m+1, T minimum rank m+1, |D|=m+2 and D supports a nonzero vector of T.
Here d_2(m)=2m and d_1(m)=m+1. Both assertions follow because their corresponding lower bounds equal the target.

## 3. Branch I: two-star overlap in a radius-two ball

Here T is the span of all m neighbor stars of a vertex z, with support B_2(z). The only stars supported inside this ball have center z or one of its neighbors: any distance-two center has distance-three neighbors. Thus D is the union of two stars at such centers, by the rank-two equality input.

Normalize the neighbor-layer coordinate rows by their signed edge values at z. Write their independent row functionals on T as v_i (i=1,...,m); the pair vertex z+e_i+e_j has row a nonzero scalar times v_i-v_j, and the center row is a nonzero scalar times sum a_i^2 v_i. These follow from the opposite signed products on every square. On Lhat set U_i=v_i(u), V_i=epsilon v_i(v), where epsilon is the common parity sign of the neighbor layer. The two normalized neighbor rows are P_i=U_i+V_i, Q_i=c_+ U_i+c_- V_i. Set
    A_i=U_i-V_i, B_i=c_+ U_i-c_- V_i.
At pair vertices the two row functionals, up to nonzero factors, are A_i-A_j and B_i-B_j. The map v_i -> (A_i,B_i) is injective on T*: both rows vanishing implies v_i annihilates both projections of Lhat. Therefore these pairs are distinct edges of a simple bipartite graph whose left and right vertices are distinct row values. Pair vertex ij is in D exactly when the two edges are disjoint.

Call an edge bad if P_i or Q_i is zero. A bad edge has both endpoints nonzero: P_i=0 implies B_i=(c_++c_-)/2 times A_i; Q_i=0 implies B_i=2/(c_++c_-) times A_i (using c_+c_-=1). At most two distinct bad edges can share either endpoint. Also, any pairwise-intersecting family of at least three distinct edges of a simple bipartite graph shares one endpoint (start with two edges meeting at one endpoint; an edge avoiding that endpoint cannot meet both).

If D is the union of two leaf stars at z_i,z_j, only those two neighbor rows overlap. The m-2>=3 other edges are bad. Their pair vertices are outside D, so the bad edges meet pairwise and hence share an endpoint, a contradiction.

Thus D is the union of the center star and one leaf star, say at z_i: it contains the center, all neighbors, and exactly the pair vertices involving i. The other m-1 edges meet pairwise and share an endpoint, so every pair row between their distinct indices vanishes in the same half and survives in the other. The pairs involving i survive in both. Consequently one half support is all B_2(z), and the other is N[z] plus the pairs involving i. In the full cube this is exactly B_2(z_L) union N[p], where z_L is z in the full half and p differs from z_L in the split direction and direction i. This is type B.

## 4. Branch II: the row-eigenvalue obstruction

Here k=m+1 and T has one of the two theorem shapes in dimension m by induction. Since D of size m+2 supports a nonzero word and d_2(m)=2m>m+2, its shortened C' subspace is one-dimensional. Its word has minimal support (a smaller nonzero support would give another line), and m+2<2m-1, so it must be a star by the non-star circuit bound. Thus
    D=N[c] union {e},
where e is exactly one coordinate outside N[c], and s_c belongs to T. Put W=ann_T(s_c) inside T*, dimension k-1=m. The coordinate evaluation rows on S minus D span W.

Let H=ann(Lhat) inside T* direct-sum T*, dimension 2k-r=k-1. For a nonzero coordinate evaluation row ell outside D, exactly one half vanishes. If its parity is epsilon in {+1,-1}, H contains either (ell,epsilon ell) or (ell,tau epsilon ell), where tau=c_-/c_+>1. Each projection of H thus contains W and has dimension k-1, so H is the graph of an invertible linear F: W -> W. Every row ell outside D is an eigenvector of F with eigenvalue epsilon or tau epsilon.

Two consequences are decisive:
(a) the spans of outside-D coordinate rows of opposite parity intersect only in zero, since their possible eigenvalues have opposite signs;
(b) if nonproportional row eigenvectors have a nontrivial sum that is also a row eigenvector, they have the same eigenvalue. In particular all rows of a connected graphic difference configuration have the same eigenvalue by its triangle or cycle relations. For rows of a fixed parity, the eigenvalue determines which half vanishes.

Use center-relative notation z=empty, leaves i, pair vertices ij, triples ijl, etc.; no assumption on the actual parity of z. Refer to the parity of z as center parity and the other as leaf parity.

### 4a. T of type A: extra star at a triple w={1,2,3}

The support consists of all leaves and w on leaf parity, and center, all pairs, and the quadruples w+l for l outside w on center parity. A star supported here has center only z, a leaf, or w: a pair would need m-2>=3 triple neighbors, and a quadruple would need four triple neighbors, whereas w is the only triple.

Parameterize T by independent normalized leaf rows u_1,...,u_m and row t at w. The center row is a weighted sum of u_i. The pair rows not contained in w are nonzero multiples of u_i-u_j. For pairs contained in w, each is a nonzero multiple of u_i-u_j plus a nonzero multiple of t. Every quadruple row is a nonzero multiple of t. These formulas are the weighted square identities plus the extra column at w.

If c is a leaf i, w must be the extra e: otherwise both w and at least one of the m-3>=2 quadruple rows proportional to t are outside D, contradicting (a). With e=w, choose j,k distinct from i with jk not contained in w. Such indices exist because there are m-1>=4 remaining leaves. Both leaf rows and their center-parity difference pair row are outside D, contradicting (a).

If c=w, all m leaves and every pair not contained in w are outside N[c]. After deleting any one extra coordinate, some pair not contained in w still has both its leaves outside D. To see this, at least m-1>=4 leaves remain, including one outside w, and at least three eligible pair edges incident to it unless it is the removed leaf; if one leaf outside w is removed, another remains. A pair-row deletion removes at most one edge. The difference row then contradicts (a).

Hence c=z. Again the m-3 quadruple copies force e=w. All outside-D rows now have center parity. The pure difference rows corresponding to K_m with the three edges of w deleted form one eigenvalue class: take two indices b,d outside w; the triangles b,d,i connect all edges incident to b or d, and triangles through b connect every other present edge. Their span is the whole (m-1)-dimensional difference space. The row t appears at every quadruple. Each of the three remaining pair rows is a sum of a nonzero difference vector and a nonzero multiple of t, so (b) forces the same eigenvalue on t and the difference space. Thus all outside-D rows survive in one half. D=N[z] union {w} survives in both. The full support is B_2(z_L) union the star at w in the full half L (distance three). This is type A.

### 4b. T of type B: extra star at a pair p={1,2}

The support consists of center and all pairs on center parity, and all leaves plus triples p+l for l outside p on leaf parity. The only possible star centers are z, the leaves, and p: any other pair requires a triple not containing p, and a triple requires at least one absent quadruple.

Use independent parameters u_i for the normalized neighbor coordinates of the leaf-star component and t for the extra pair-star coefficient. Thus the center row is a positive weighted sum of u_i up to a common nonzero factor. The pair rows other than p are multiples of u_i-u_j; the p row is a nonzero multiple of u_1-u_2 plus a nonzero multiple of t. A leaf row is a nonzero multiple of u_i plus a multiple of t (the latter zero unless i in p); each of the m-2 triple rows is a nonzero multiple of t. This basis differs from actual leaf evaluations, accounting for the contribution of the pair star to leaves 1,2.

If c is a leaf i, the triple rows are outside N[c], and at least one remains outside D. The outside-D leaf rows include at least m-2>=3 of the other leaves. For any pair of remaining leaf indices, its center-parity pair row is in the span of their leaf rows and t. At least one such pair row survives outside D: at most one extra coordinate was deleted. This contradicts (a).

If c=p, the leaves outside p and their pair rows are outside N[c]. At least one pair of leaves outside p retains both its leaf rows and its pair row after deleting e, since there are m-2>=3 such leaves. These leaf rows are multiples of u_i and their pair row a difference, contradicting (a).

Thus c=z. The triple rows proportional to t cannot all be removed by one e, so t is in the outside-D leaf-parity eigenvalue span. If e is not the pair p, the pure center-parity difference rows from K_m minus the edge p, with at most one further edge deleted, still span the difference space (that graph is connected for m>=5). The p row is outside D and differs from a vector in their span by a nonzero multiple of t, violating (a). Therefore e=p.

Now all pure differences outside D form one eigenvalue class: K_m minus p has a universal vertex b not in p, and its other vertices induce a connected graph, so triangles through b connect the edges incident to b and every other edge. The triple rows form the independent t class of opposite parity. Each class can survive in either half, and D=N[z] union {p} survives in both. If the differences and triple rows survive in the same half L, the support is B_2(z_L) union N[p_L] (distance two). If they survive in opposite halves, take L to be the difference half: the support is B_2(z_L) union N[p in the other half] (distance three). Both are the theorem shapes.

This exhausts branch II. Together with branch I and the base n=5, it proves the theorem.

## 5. Complementary ranks and evidence

For r=n+1, beta_(n-1)(r)=binom(n-1,2)+2n-3, and beta_(n-1)(r+1)-beta_(n-1)(r)=n-4>0. The previously established complementary-support bijection therefore applies, giving the complementary rank in the statement and exactly the same number of minimizers.

The proof is analytic at every nonzero real weighting. The [Lean arithmetic and bipartite-edge lemmas](NextRankAgent30.lean) kernel-check splitGap, sharedLeft, sharedRight and twoChoice using Lean 4.36.0-rc2 (splitGap: propext and Quot.sound; sharedLeft/Right: no axioms; twoChoice: propext). The analytic spectral and row-matroid arguments are not formalized. The [exact finite diagnostic](check-next-rank-agent30.py) compares all 640 Q5 complementary supports, checks 92,992 constructed shapes, 2,354 coordinate splits, 30 exact rational shortened-rank tests at several direction weightings and split-gap arithmetic through m=100; local PASS. These tests are not premises of the unbounded theorem.

Source scope: Laplante, Naserasr and Sunny, MFCS 2020, [§6.3 Problem 26](https://doi.org/10.4230/LIPIcs.MFCS.2020.62) asks for minimal dependent subsets of the signed stars. The primary PDF's extracted text was directly checked on 2026-12-05; page-image retrieval was unavailable. The new theorem classifies minimum-support spaces at one further rank, not arbitrary circuits. Scoped searches for weighted signed-cube generalized support/equality classifications produced no matching result, but priority and the 2026 journal-version scope remain pending. No new verified original count.
