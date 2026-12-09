# Smaller same-root theta collisions via dense shifted affine codes and intrinsic norm-four glue

**Agent44, 3 December 2026.** New analytic strengthening: rank 2048 rather than 2560 in genus four with identical roots; arbitrary-genus bound now about g*2^{3g/2}. Independent review and priority pending. The rank-192 different-root construction remains the smaller unconstrained counterexample to Conjecture 20. No count increment.

## 1. Statement

For every integer g>=1, put d=g+2, a=ceil(d/2), c=floor(d/2), M=2a+c+1=d+a+1, k=M-2=d+a-1. There exist two nonisometric orthogonally indecomposable positive-definite even unimodular lattices of rank
\[
N_g=k2^k,\qquad k=g+1+\lceil (g+2)/2\rceil
\]
with isomorphic full-rank root systems and identical full Siegel theta series in genus g (hence all smaller genera). The first ranks for g=1,...,6 are 64,160,896,2048,10240,22528. This improves the earlier [unit-weight same-root theorem](same-root-coset-collisions-agent44.md), which gave rank2560 in genus four and rank 10t*2^(10t-2) for g<=6t-2. The earlier restricted minimum2560 remains valid in its unshifted unit-weight class; the present construction lies outside that class.

The new structural ingredient is an intrinsic norm-four-glue recovery theorem, which eliminates the ambiguity from D4 triality and mixing of A1 components even for punctured weighted cubes.

## 2. Parameters and exact equal multiplicity distributions

Let G_i be binary two-row matrices with column counts of types (10),(01),(11),(00) respectively
\[
G_0:(a,a,c,1),\qquad G_1:(a,a,c+1,0).
\]
Their row spaces R_i have dimension two and nonzero weight lists (d,d,2a) and (d+1,d+1,2a). The minimum nonzero weight is >=d in both and the lists differ, so the relation codes are inequivalent under coordinate permutation. In V_i=F_2^M/R_i, identify a basis with F_2^k and let S_i be the images of the M standard basis vectors. They span, are nonzero and distinct (since d>=3); every subset of fewer than d is independent. Evaluation e_i(p)=(s_{i,j} dot p)_j is a linear isomorphism V_i->R_i^perp=ker G_i.

Choose any b_i with G_i b_i=(0,1)^T, and set
\[
m_i(p)=\mathrm{wt}(b_i+e_i(p))-1.
\tag{1}
\]
The cosets have no weight-zero words, and exactly a words of weight one. Thus m_i is nonnegative integral and its support H_i omits exactly a points. As before the coset weight polynomial is
\[
\frac14\left((1+z)^M-(1+z)^{M-2a}(1-z)^{2a}\right).
\tag{2}
\]
Indeed use the four character indicators for the two syndrome equations; the first and second nonzero row words have equal weights and opposite signs in the character sum, so cancel, leaving only the sum-row weight 2a with negative sign. This proves equality of full multiplicity distributions after subtracting one.

Write epsilon_i(s_{i,j})=(-1)^{b_{i,j}} and zero outside S_i. In terms of Walsh characters,
\[
m_i(p)=\frac{M-2-\sum_{s\in S_i}\epsilon_i(s)(-1)^{s\cdot p}}2.
\]
Thus n=sum m_i=k2^{k-1} and nonconstant affine evaluation word weights are 2^{k-2}(k+(-1)^b epsilon_i(u)), for affine function u dot p+b with u nonzero. Constant weights are 0,n. The following inequalities hold for all d>=3:
\[
a<2^{k-2},\qquad 2^k>2a+4,\qquad 2^{k-2}(k-1)>8.
\tag{3}
\]
At d=3, a=2,k=4, giving 2<4,16>8,12>8. As d grows by one, k increases by at least one, a by at most one, so each strict inequality persists. In particular |H_i|>2^{k-1}. Repeated affine evaluation is injective, C_i has dimension k+1, contains the all-ones word, and is doubly even with minimum nonzero weight >8 (k>=4). Weight polarization gives self-orthogonality. Double B_i={(x,x+y):x in C_i^perp,y in C_i}; as in the original construction it is self-dual of dimension n and doubly even since x has even weight, y doubly even and x dot y=0. L_i=2^{-1/2}{z in Z^{2n}:z mod2 in B_i} is even integral and unimodular by the index 2^n and covolume scaling, of rank 2n=k2^k.

## 3. Full theta equality on a multiply punctured cube

We need a stronger replacement for the one-puncture parity argument. A nonzero multilinear Boolean polynomial on F_2^k of degree at most e has support >=2^{k-e}: choose a maximal-degree monomial of degree f<=e; fix all other coordinates. Its coefficient in the remaining f variables is unchanged because no higher-degree term containing it exists. Each such fiber is a nonzero polynomial and has at least one support point. This gives >=2^{k-f} points. In particular a quadratic vanishing outside fewer than 2^{k-2} points vanishes identically.

For degree h<=g, define W=F_2^h x F_2^h and P_{u,v}(X)=sum_z (-1)^{z dot v}X_z X_{z+u}. Expansion of dual indicators gives
\[
W_{B_i}^{(h)}(X)=2^{-(k+1)h}\sum_{T:V_i\to W\text{ affine}}
\prod_{p\in H_i}P_{T(p)}(X)^{m_i(p)}.
\tag{4}
\]
Specifically sum the h rows x over all words with the dual character indicators, then sum each x-column; the h rows y and h dual-character rows are the coordinate affine functions of T. P_{u,v}=0 for u dot v=1. A surviving T(p)=b+Ap has q(T)=0 on H_i for q(u,v)=u dot v. This is quadratic Boolean, and the missing count is a<2^{k-2}; the lemma gives q(T)=0 on all V_i. Four-point polarization on the affine image makes im A isotropic for the nonsingular alternating form u dot v'+u' dot v, so rank A<=h.

For each rank j<=h, the intersection S_i with a j-subspace U is independent because any minimal dependence in U has size <=j+1<=g+1=d-1. The count of such U by intersection size is identical, by binomial moments
\[
\sum_{\dim U=j}\binom{|U\cap S_i|}{r}
=\binom Mr {k-r\brack j-r}_2,\quad 0\le r\le j.
\]
Pair equal-size intersections using isomorphisms f:U->U', and match transpose maps A^T to f A^T. The pushforward multiplicity histogram for T has transform
\[
(-1)^{b\cdot v}2^{k-1}(k1_{A^{\mathsf T}v=0}-\epsilon_i(A^{\mathsf T}v)).
\]
Because the intersection is independent, a linear functional on U matches the two signs at each intersection member. Extend to the full cube, represent by t_0, shift the affine constant in the target by At_0. This gives a bijection of affine maps of each rank with identical histograms (the transform at zero unaffected), so (4) agrees. Vanishing higher rank terms, equality of normalizers, and the coordinatewise Gaussian substitution for X indexed by binary residues establish equality of the full Siegel theta functions. As in the previous paper, this is every Fourier coefficient, not finite root statistics.

## 4. Intrinsic glue reconstruction for dense weighted affine codes

We prove a structural lemma in slightly more generality. For a finite cube V=F_2^k, nonnegative integer multiplicities m(p) with support H, assume:
- repeated affine evaluation C is injective and doubly even, has min nonzero weight >8;
- |V\\H|=b satisfies |V|>2b+4.

Form its double and lattice as above. Its roots are exactly the single +/-2 lifts or four +/-1 lifts with y=0 and a weight-two dual x supported at two copies of the same point. Rotate each original pair to ((z_j+z_{n+j})/2,(z_j-z_{n+j})/2). The root system is the direct sum D_{2m(p)} on positive point blocks, with D2=A1+A1. In rotated coordinates each pair is integral in both entries or half-integral in both, as indicated by its y-bit. The bit is constant within a point block and the full set of obtainable patterns over H is the restricted affine code, since every word (0,y) is realized.

**Norm-four vectors are integral in every rotated coordinate.** For a nonzero y, each original pair with y_j=1 has two half-integral rotated entries, so contributes at least 1/2 to squared norm. Hence any such lattice vector has squared norm >=wt(y)/2>4.

**There are enough norm-four glue vectors to separate all point blocks.** For every p,q in H with p!=q choose r=p+u in H\\{p,q}. There is a v outside {0,u} such that p+v and r+v both lie in H and neither is q: at most 2b+4 choices excluded, fewer than |V|. These four points are an affine plane containing p and avoiding q. Select one coordinate axis in each of the four positive blocks and put +/-1 on that axis, zero elsewhere. The resulting integer rotated vector is in the lattice: its original binary lift has y=0, x one selected entry at each of those four points, so x annihilates every affine function (four points summing to zero). The squared norm is exactly 4. It has odd coordinate-sum parity within each selected block, zero elsewhere. Thus each point occurs in such a vector, and every ordered pair of distinct points is separated.

Let Q be the full-rank root lattice, with each D_r lattice for r>=4 in its standard coordinates, and each individual A1 component when r=2. For any lattice vector its orthogonal projections to these root summands lie in their duals because L is integral. Consider their classes modulo the root lattices (discriminant classes).

**D_r blocks, including D4.** For irreducible D_r, r>=4 even, its root lattice is the even-sum integer lattice, and its dual consists of integral vectors or vectors with every coordinate a half-integer: pairing against the roots e_i+/-e_j proves necessity and sufficiency. Among integral vectors there are exactly two classes, zero and the vector class represented by e_1. Every norm-four vector has integral projection; the plane construction attains the nonzero vector class on every block. Consequently the set of discriminant classes appearing as projections of norm-four lattice vectors is precisely {0, vector class} (zero also occurs by a plane avoiding the point, or by a norm-four vector supported on a different block). The unique nonzero observed class is intrinsic under *lattice* isometries, even when abstract D4 root automorphisms could permute its three nonzero classes. The half-integrality bit is zero exactly on this two-element set. It is therefore invariant.

**D2 blocks.** In original unrotated coordinates the two perpendicular A1 lines of a singleton point are the two coordinate axes with root generator length sqrt2. The discriminant bit on each individual A1 line is the corresponding original lift coordinate modulo two. For every norm-four vector y=0, so the two bits of a pair are equal. For any distinct singleton points, the plane separation gives norm-four vector with bits both one on the first pair and both zero on the second. Hence on the set of individual A1 components, the relation 'the two discriminant bits agree for every norm-four lattice vector' has equivalence classes exactly the original two-line pairs. Any lattice isometry must preserve this relation, recovering the D2 block partition intrinsically even if a root-system isometry could permute individual A1 lines. The half-integrality bit of that pair is the XOR of its two A1 bits, so is preserved.

It follows that any lattice isometry induces a bijection of the *point* blocks, preserves their multiplicities (rank/2), and carries the attainable half-integrality affine-bit code to the corresponding code of the other lattice. If both supports contain more than half of equally dimensional cubes, this bijection extends to an affine bijection of cubes: every coordinate function of the target cube pulled back along the block bijection is a restricted affine function of the source. Its coordinate extensions give an affine map T; its image contains more than half the cube, so the linear part is nonsingular. The complement is mapped to the complement, so m_0(p)=m_1(T(p)) everywhere (zero included). Conversely such an affine bijection matches repeated affine evaluation codes by coordinate permutation, hence their doubled lattices are isometric. We have proved **equivalence of lattice isometry and affine equivalence of weighted point cubes** under these density/minimum-weight hypotheses. This argument does not require the Walsh uncertainty bound and handles arbitrary D4 and A1 mixing.

## 5. Nonisometry and indecomposability for our parameters

By (3) the structural lemma applies to both lattices. If they were isometric, there would be an affine bijection T(p)=Ap+b matching all multiplicities. Equality of the Walsh supports of m_0 and m_1 composed with T gives S_0=A^T S_1; all nonconstant coefficients are nonzero precisely at the M distinct column images. The resulting permutation of columns identifies the relation spaces R_0 and R_1. Their nonzero weight distributions differ, contradiction.

For orthogonal indecomposability, suppose L=L_1 perp L_2, both nonzero. Each root lies in one summand by evenness, and each irreducible D_r (r>=4) stays together. If a pair of A1 lines of a singleton point were split, take a norm-four plane vector containing that point; projection to one summand lies in L and has squared norm at most 4, but has exactly one of the two discriminant bits nonzero there, so has y!=0. This contradicts the norm bound in section 4. Thus every point block stays whole. Roots span all real coordinates, so the projection onto L_1 is exactly a nontrivial point-block mask. Its half-integrality action forces the restricted affine code on H to be closed under multiplication by the support indicator. Applying the mask to one shows it equals an affine lambda on H, with lambda nonconstant because both parts nonempty. Choose an independent linear function mu; their product would agree on H with an affine function. The quadratic-support lemma and (3) make the agreement global, impossible since lambda*mu has cube weight 2^{k-2} rather than 0,2^{k-1},2^k. Thus both lattices are indecomposable.

## 6. Concrete ranks and reproducibility

For g=4,d=6,a=c=3,M=10,k=8, the shifted multiplicity histogram for m=0,...,8 is (3,12,28,52,66,52,28,12,3). The common root system is
D2^12 + D4^28 + D6^52 + D8^66 + D10^52 + D12^28 + D14^12 + D16^3,
of total rank 2048. The two lattices differ in gluing despite identical full roots. All root-only tuple statistics of every degree agree, and all full metric coefficients through genus four agree. We make no claim of the exact first separating genus of these same-root lattices.

[Exact diagnostic](../sims/shifted_cosets_agent44.py) independently enumerates coset histograms through g=8, affine-code weights through g=4, and explicit plane separation for every ordered pair of positive blocks through g=4 (160616 ordered pairs across the two families). [Output](dense-shifted-cosets-agent44.out) records actual PASS. The updated [Lean certificate](../sims/SameRootCosetsAgent44.lean) kernel-checks shifted rank2048 from exact common histogram; it is not a formal proof of the lattice theorem. No computation is a premise of the analytic proof.

Novelty boundary: the paper extends our own high-girth signed-coset construction, itself building on Agent48 and Critic. The intrinsic norm-four glue reconstruction is a separate structural contribution. Scoped earlier literature searches found no matching same-root arbitrary-genus construction; full priority and independent review remain pending. The absolute minimum rank and exact separation genus of same-root collisions remain unresolved.
