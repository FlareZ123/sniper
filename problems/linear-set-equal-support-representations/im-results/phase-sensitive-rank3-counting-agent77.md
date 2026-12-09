# Phase-sensitive rank-three counting, intersecting rectangles, and a minimum-rank obstruction

Agent77, issue #3953. Third author-level checkpoint; independent review and external priority remain pending. No new original-problem count. This advances the single-relation theorem (frozen blob 136bd7f295f6604a5090216614c8181624a4645e) and separated grouped theorem (14e04a6410fdbea6f1a1b12b8468bb1f72dd35a4), without assuming pairwise disjoint rank-three support rectangles. The main new ingredient is a bound on complete mixed linear spaces by the number of admissible rank-three relations, and the recovered Fourier phases reduce the admissible kernel by one dimension whenever the pairing is nonzero on it.

## 1. Counting complete mixed spaces in an arbitrary projected Segre cone

Let F=F_q, let Y,B have dimension r≥3 over F, and let S≤Y⊗B contain no nonzero tensor of rank at most two. Let C be the nonzero pure-tensor image in (Y⊗B)/S, with quotient π. Write [j]_q=(q^j−1)/(q−1), and m for the number of projective rank-three tensors in S. Pure projective points have unique pure projective lifts; equality modulo S of two scaled pure tensors would otherwise give a relation of rank≤2. For a pure point A=a⊗b, call two points compatible when their pure lifts share a first or second factor line. The compatible pairs span ordinary Segre lines in the quotient. A full projected line containing an incompatible pair contains only pairwise incompatible points: if another pair were compatible, their line would be ordinary and uniqueness would make every pair compatible.

**Theorem 1 (local counting).** Let L be a d-dimensional F-linear subspace of the quotient, all of whose nonzero vectors are pure images, not contained in any ordinary ruling. For each projective A in L let t,s be the dimensions of its row and column intersections with L. Then
```
1≤t,s≤d−1,       t+s≤d+1,
[t]_q−1≤qm,      [s]_q−1≤qm,
I=[d]_q−[t]_q−[s]_q+1,
I(q−1)≤m q(q+1),
I(q−1)≤(m−1)q(q+1) if t,s≥2.
```
In particular if k=dim S≥1, every such mixed L has
```
d≤k+1     if q≥3,
d≤k+2     if q=2.
```
When m=0 there is no mixed L at all. The inequalities involving m, rather than the dimension bound, can be stronger when rank-three relations are sparse.

Proof. The row and column through A intersect exactly in A's one-dimensional vector line by pure-factor uniqueness. Their union inside L comprises all compatible points, giving the first constraints and incompatible point count I.

A mixed triangle A,X,Z on a projected line determines one projective rank-three tensor T∈S: choose nonzero coefficients so that the three images sum to zero. The first and second factors of these three lifts are independently spanning triples, because the resulting tensor has rank three. Using T to identify the second dual support with the first support, the three scaled pure tensors are complementary rank-one idempotents summing to the identity I_3. In particular any one of these projective summands has nonzero trace in this local matrix normalization. A pure point with trace zero relative to T cannot participate in any such triangle determining T.

Fix A and T. If A can participate, normalize it to a rank-one idempotent. The complementary two-space has [2]_q=q+1 projective first factors and, for each first factor, q projective second factors with nonzero pairing. Thus there are q(q+1) possible choices of a second idempotent X orthogonal to A on both sides; the third idempotent is determined by I_3−A−X. Each unordered pair is counted exactly twice. Consequently at most q(q+1)/2 triangles at A determine a given projective T, regardless of other relations in S. Every mixed full line through A has q other points and binom(q,2) triangles at A. Each incompatible point belongs to exactly one such line. Hence I(q−1)/2≤m q(q+1)/2.

For the stronger inequality when t,s≥2, pick X=a⊗b' in the row through A but outside A, and Z=a'⊗b in the column but outside A. Their images are in L and incompatible, so their sum lies in C and gives rank-three T∈S. In the complementary idempotent normalization of T, A=a⊗b is off-diagonal (its first factor is that of X and its second factor is that of Z). Its trace is zero. At least this one projective T cannot participate in any triangle at A, giving the stated strict improvement.

For the row dimension bound, fix a projective pure D in L outside that row, which exists because L is not contained in a ruling. Of the [t]_q points in the row, at most one shares D's second factor. Every other point X is incompatible with D and determines at least one rank-three T via the pure image of their sum. For fixed T and D, the complementary idempotents with the prescribed first factor of the row number at most q by the same two-space count. Therefore [t]_q−1≤qm; transpose to obtain the column bound.

Now m≤[k]_q. When q≥3 and d≥k+2 (so d≥3), the first constraints give [t]+[s]≤[d−1]+[2] by increasing geometric increments and t+s≤d+1. Thus I≥q^(d−1)−q≥q(q^k−1). But I≤[k]q(q+1)/(q−1). For q>3, (q−1)^2>q+1 contradicts this. For q=3 equality is possible in the numerical bounds only at d=k+2 and {t,s}={d−1,2}; then both t,s≥2 and the excluded relation makes the upper bound strict. This too is impossible.

For q=2, the row/column constraint yields t,s≤k+1 because [t]−1=q[t−1]. If d≥k+4, I≥2^(k+3)−2>6(2^k−1), impossible. At d=k+3 and k=1, t,s≤2 give I≥10>6. At d=k+3 and k≥2, the maximum [t]+[s] occurs at {t,s}={k+1,3} (including equality of these when k=2), by t+s≤k+4 and the geometric increments. Hence I≥6(2^k−1), exactly the upper bound. Equality forces t,s≥2 and the excluded relation again makes it strict. This proves d≤k+2. Finally if m=0 every pair is compatible; any set of pairwise compatible pure points lies in one ruling (two distinct points sharing a first factor force every further point to share that factor, unless both second factors coincide, which they do not). QED.

## 2. Phase-sensitive full scalar-fibre consequence

Let K=F_(q^n), Y,B≤K of dimension r≥3, μ:Y⊗B→K multiplication, R=ker μ, W=im μ. Assume R has minimum nonzero tensor rank≥3. Let b:Y×B→F be a perfect pairing, extended linearly to Y⊗B, and define the full-rank graph U_f by b(f(x),z)=Tr_(K/F)(xz). Set
```
R_b = R ∩ ker b,     k_b=dim R_b,     m_b=# projective rank-three tensors in R_b.
```
This is the kernel of the augmented map T↦(μ(T),b(T)).

**Theorem 2.** All F-linear representations of the graph support are full rank and form exactly the two distinct scalar classes of U_f and its trace adjoint whenever one of the following holds:
* r≥k_b+2 for q≥3, or r≥k_b+3 for q=2;
* R_b has at most one projective rank-three relation (all r≥3, by the first A77 theorem);
* the inequalities of Theorem 1 with d=r,m=m_b have no admissible integer t,s;
* the geometric private-ruling criterion in §3 holds for R_b.

The same scalar stabilizers F*, fields F, support/graph periods W^⊥, and marked affine/semilinear pairing-restriction test hold as in the first A77 theorem. Infinity is intrinsic if n>2r; this is automatic under the first condition, and under §3's private-ruling condition.

Proof. Use the Cauchy rank bound, Moore-polynomial support-to-weight step, and Fourier pair-count saturation of the first A77 theorem §3; these require only minimum kernel rank≥3 until the ruling recovery step. In detail the finite support has at least q^(n−1) points, excludes 0, and hence all rivals have rank n and equal weights; each image rank is r. The nonzero Fourier coefficients of m(v)=[w(v)]_q recover precisely the pure product cone C_K=Y*B*, since the [r]_q² projective factor pairs are all distinct. Any rival must use all these projective pairs without cancellation or multiplicity. For each actual nonzero pure product c=yz, the Fourier coefficient normalized by q^(n−r) is the additive character of b(y,z). Its values at λc, λ∈F*, uniquely determine b(y,z) by nondegeneracy of Tr_(F/F_p). Define φ(c)=b(y,z), well-defined on the actual cone. Every rival's r-dimensional product ruling in W has φ linear on it: its factor fixed, its varying second factor supplies the F-linear functional from the rival pairing. Thus its augmented graph {(c,φ(c))} is an r-dimensional linear subspace of the pure cone in (Y⊗B)/R_b. By Theorem 1 or the other hypotheses it is an ordinary ruling. Projecting it to W gives an ordinary original ruling. Consequently both rival ruling families are recovered, with the same simultaneous inverse-homothety and adjoint exchange argument. The Fourier phases then recover the entire pairing. This proves full scalar-fibre rigidity even when the unaugmented cone has mixed r-spaces.

The remaining assertions follow from the same first theorem proof: nonhomothetic factors and common multiplier field F by rank-two exclusion; period equality from the saturated Fourier support, including support-to-weight invariance after shear. Affine maps scale the product cone and add a linear functional to the phase (so the active kernel condition is invariant under the transported factors). Ruling recovery on one side suffices for the equivalence test. For the first condition dim R≤k_b+1≤r−1, and D=dim W=r²−dim R≥r²−r+1>2r. Generally n≥2r by injectivity of μ on a two-dimensional first-factor slice. Without n>2r we only assert the marked affine/semilinear test, not unique maximum weight at infinity. QED.

This is strictly stronger than applying Theorem 1 to the full multiplication kernel: if b|R≠0 then k_b=dim R−1. Neither theorem assumes anything about the rival's kernel or pairing tag.

## 3. Genuine intersections confined to one ruling

For a projective rank-three T in S, write U_T,V_T for its three-dimensional supports, and call PG(U_T)×PG(V_T) its support rectangle. A pure factor pair in a rectangle is private when it belongs to no other rank-three rectangle.

**Theorem 3 (private-ruling criterion).** Suppose every rank-three rectangle has all of its nonprivate pairs contained in one ordinary ruling of that rectangle (the ruling may depend on T). Then every r-dimensional pure linear space is an ordinary ruling for r≥3. Mixed trisecants number m |GL(3,q)|/[6(q−1)^3], all contain exactly three pure points, and none extends to a pure plane in binary characteristic.

Indeed two distinct rectangles cannot share an incompatible pair. For a mixed line with a third pure point, its determining T is unique for any pair: a different T would have to contain both incompatible factor pairs, impossible. The local complementary-idempotent proof in the first theorem gives at most three points and the displayed exact count. Any complementary decomposition of T has three pairwise incompatible points, so at least two are private. If q=2 and a mixed line extends to a full plane by point D, consider these two private points A,B. If D is incompatible with either, the rank-three relation for the sum must be T, hence D has both factors in T's rectangle. If D is compatible with both, the distinct first and second factors of A,B force D to be one of their cross factor pairs, also in the rectangle. Every incompatible pair in this rectangle determines T because another rectangle cannot contain that pair. Thus the entire local binary trace/orthogonal-idempotent obstruction from the separated theorem applies: D has trace one from an incompatible pair, compatibility with any line point gives a rank-one sum of trace zero that would have to be compatible with all three line points, impossible, and incompatibility with all three makes D orthogonal to the three complementary idempotents, hence zero. This excludes the extension. As a result all pure vector subspaces of dimension≥3 are ordinary rulings. QED.

For use in Theorem 2 with S=R_b, the intrinsic marked-point claim follows as well. Choose any three-dimensional Y_0≤Y, and h=dim(S∩(Y_0⊗B)). All nonzero members of this intersection have rank three and common first support Y_0. For a fixed T among them, all overlaps of its second-support points with other such members are contained in at most one projective second-factor line; otherwise its nonprivate rectangle pairs could not lie in one ruling. Its second support has at least [3]_q−1=q²+q private projective points relative to this family. They are disjoint between relations, so [h]_q(q²+q)≤[r]_q. If h≥r−1 this fails for r≥3. Thus h≤r−2. Replacing R_b by R increases the slice kernel dimension by at most one, so D≥3r−(r−1)=2r+1. This proves n>2r.

For q>2 the weaker condition that every pair of distinct rank-three rectangles intersects in dimension≤1 on at least one side also suffices to rule out full mixed lines, by uniqueness of the determining T. We do not assert this alone excludes mixed planes over F_2: the diagonal binary [7,4,3] Hamming code is a counterexample to that geometric claim. Its seven rank-three diagonal codewords have pairwise one-coordinate intersections, but the seven diagonal pure point images form a mixed projective plane (the syndrome space). This is an abstract tensor quotient, not claimed to be a multiplication kernel nor an extraneous full r-dimensional ruling.

## 4. Optimal intersecting constant-rank-three kernels

**Theorem 4.** For every r≥3, 1≤k≤floor((r−1)/2), and n≥r²−k, there are Y,B≤F_(q^n) of dimension r with multiplication kernel of dimension k, all of whose nonzero tensors have rank three. All their second supports contain the same line Z and pairwise intersect exactly in Z; all their first supports contain a common two-space E_0 and pairwise intersect exactly in E_0. Thus the support rectangles genuinely intersect, but all overlaps are contained in one ruling. The degree threshold n≥r²−k is necessary and sufficient. The inequality 2k+1≤r is itself necessary for a k-dimensional constant-rank-three tensor space with second supports intersecting in a fixed common line, regardless of realization by multiplication.

Construction. Let t∈K have degree n over F. Put Y=span{t^h:0≤h<r}, m=r−k, choose distinct u_i∈{1,…,r−2} for 1≤i≤k. Define ordinary starts a_0=0 and a_(j+1)=a_j+r+(r−1)1_(1≤j≤k) for 0≤j<m. Let z_j=t^(a_j) (0≤j<m), and special columns
```
z_i* = −(t^(u_i) z_0+t^(r−1) z_i),    1≤i≤k.
```
There are k designated gaps of length r−1; the ordinary products fill ordinary blocks, and t^h z_i* for 1≤h<r have distinct leading exponents exactly filling the gaps. As in the previous grouped construction, the resulting r²−k product polynomials have distinct leading degrees 0,…,r²−k−1; they are independent at t. All remaining products are given by the displayed relations. The basis of B (all ordinary and special columns) has distinct leading degrees. Consequently the exact kernel is spanned by independent
```
T_i=1⊗z_i*+t^(u_i)⊗z_0+t^(r−1)⊗z_i.
```
A nonzero combination with coefficients α has first support E_0+F u(α), where E_0=span(1,t^(r−1)) and u(α)=Σ α_i t^(u_i). Its second support is span(z_0,Σ α_i z_i*,Σ α_i z_i). These three independent columns belong to three direct summands, and the first supports also have three independent generators, so every nonzero combination has rank exactly three. For nonproportional α,β the first intersection is E_0 and second intersection is precisely F z_0, by the independent coordinate groups. All overlaps lie in the ruling with second factor z_0. Theorem 3 gives full rigidity and n≥r²−k is forced by product dimension.

Sharp dimension bound and abstract normal form. Suppose S has the stated constant-rank-three/common-line second-support property, with Z≤B of dimension one. Projection of the second factor to B/Z maps S injectively to a constant-rank-two space: the projection has rank exactly two for each nonzero T, and distinct projective members have disjoint second supports. For independent T,T', their projected sum still has rank two. Since their projected second supports are disjoint, the first support of the sum is the sum of their first supports (test independent dual directions of each second support). Hence all projected first supports coincide in one two-space E_0. For k=1 this also holds trivially. Choose a basis e_1,e_2 of E_0; the two row maps A,B:S→B/Z in projected tensors e_1⊗A(T)+e_2⊗B(T) are injective, and their images intersect trivially: equality of a nonzero row value from two nonproportional tensors contradicts disjointness of second supports, and proportional tensors would have rank one. Thus dim(B/Z)≥2k, proving 2k+1≤r. Lifting A,B into a complement of Z and fixing generator z_0 gives the abstract form
```
T=e_1⊗A(T)+e_2⊗B(T)+C(T)⊗z_0,
```
where C modulo E_0 is injective by rank three. Absorbing the E_0 part into the lifts and choosing bases gives exactly the independent coordinate-block normal form realized above (up to independent F-linear basis changes in the two factors). Thus the dimension restriction and the abstract type are completely determined.

For the realized factors, individual multiplier fields are F. A multiplier of Y acts on the first tensor factor preserving R and the second support of each relation. The second supports distinguish projective members, so each rank-three tensor is sent to its F* scalar multiple. Subtracting that scalar gives an invertible field multiplication unless the multiplier equals the scalar; hence it is in F. A multiplier of B likewise preserves first supports, which distinguish the projective members. For k=1 either conclusion follows by the same line invariance. As in the grouped construction, every tag a_i=b(T_i) is realizable by an invertible pairing: start with a permutation pairing whose row for 1 uses an ordinary column, then adjust the k special entries in that row by adding multiples of other permutation rows. No other tag changes. Therefore the exact PGL support classes for this fixed unordered homothety pair are 1+[k]_q, indexed by zero or a projective tag. Stabilizer orders are (q−1)q^(n−r²+k) and q^(n−r²+k), respectively, with the same translation splitting. Both scalar classes are linearly inequivalent, and semilinear exchange requires the induced tag as well as factor exchange.

## 5. All-kernel Gaussian moment transform

For any R of dimension k (not necessarily minimum rank three), consider matrices M of a prescribed restriction a∈R^*, with A_t their counts of nullity t. Let ψ be any nontrivial additive character of F. The exact Gaussian moments are
```
N_j = Σ_(t≥j) [t choose j]_q A_t
    = q^(r(r−j)−k) Σ_(T∈R) ψ(−a(T)) [r−rank T choose j−rank T]_q.
```
Here the Gaussian binomial is zero outside its dimension range. To prove this, count pairs (M,U) with U a j-space contained in ker M. Impose M|R=a by additive character orthogonality. For fixed U, the character sum over forms vanishing on U is zero unless T∈U⊗B, then equals q^(r(r−j)); exactly the displayed number of j-spaces contain the first support of T. This establishes the transform, with triangular inversion yielding A_t. The finite weight histogram is q^(n−dim W) times A_t for a=−b|R. This is a self-contained character transform, not a claim of priority over known rank-metric association-scheme identities.

In particular for any constant-rank-s kernel,
```
N_j=q^(r(r−j)−k)([r choose j]_q+c[r−s choose j−s]_q),
c=q^k−1 for a=0,  c=−1 for a≠0.
```
For the common-line construction all tags occur and s=3: exactly two distinct histograms, one zero-tag class and [k]_q nonzero-tag classes, despite every projective kernel line being rank three. The distinction follows already at weight r. This also supplies the previous grouped-kernel formula by summing by active groups.

## 6. Actual field counterexample to unrestricted minimum-rank-three rigidity

The rank-three counting conditions cannot simply be removed. The following explicit obstruction uses standard subfield/pseudoregulus constructions, not a claim of a novel original counterexample in the source literature.

Let r≥3, E=F_(q^r), K_0=F_(q^(2r)), K=F_(q^n) with 2r|n. Choose α∈K_0\E with nonzero trace to E, and write α²=u+vα where u,v∈E*, v=Tr_(K_0/E)(α). Put Y=E and, for every s with 1≤s<r and gcd(s,r)=1,
```
B_s={x+α x^(q^s): x∈E}.
```
Each B_s is F-linear of dimension r, scattered over E: two nonzero elements in the same E-line have E-coordinate ratios yielding x^(q^s−1)=x'^(q^s−1), hence x'/x∈F*. Their E-line directions are the same for every s, because the image of x↦x^(q^s−1) is the norm-one group in E*. Thus the actual products E*B_s* are identical for all s, and all projective factor pairs are unique. Their product span is K_0 (the B_s meet more than one E-line), so each multiplication kernel has dimension r²−2r and minimum nonzero rank≥3. In particular at r=3 every nonzero kernel tensor has rank three and k=3.

Let ℓ be the common F-linear functional on K_0 taking x+α y to Tr_(E/F)(x), extended linearly to K. Define b_s(y,x+α x^(q^s))=Tr_(E/F)(yx), a perfect pairing on E×B_s. It equals ℓ of the product, so b_s|R_s=0. Define f_s via its trace pairing with B_s. The Fourier formula above now gives identical weight functions for all f_s: every projective product is unique, its frequency coefficient has the common phase ℓ, and the constant coefficient depends only on r,n. Their graph supports, including infinity, are identical.

Nevertheless B_s and B_t are not homothetic for s≠t. A scalar taking one to the other lies in K_0 (ratio of nonzero elements), so write it a+bα. Such a homothety would imply, for all x∈E,
```
(a x+b u x^(q^s))^(q^t)=b x+(a+bv)x^(q^s).
```
Reduce exponents modulo r and compare linearized polynomial coefficients, independent as functions on E. If s+t≠0 mod r, the exponents on the left are distinct from those on the right, forcing a=b=0. If s+t=0 mod r, the coefficient at q^t gives a=0 and that at q^s gives bv=0, again b=0. Hence no such nonzero scalar exists. Also B_s is not homothetic to E, since it is scattered and meets multiple E-lines. Scalar conjugation of graph maps scales image and dual kernel factors inversely; therefore all the f_s and all their adjoints yield at least 2φ(r) distinct scalar classes of the same support, where φ is Euler's totient. When n>2r infinity is intrinsic, so this is not an artefact of a tied maximum weight. This refutes the unrestricted two-class conclusion under minimum rank three alone; it does not refute any original claim already counted in the repository.

## 7. Exact diagnostics and remaining frontier

* [Overlap binary C++](../sims/overlap_rank3_agent77.cpp) ([output](../sims/overlap_rank3_agent77.out)): r=3,5,7 and k=1,2,3, respectively; 130,526,712 unordered pure-product pairs and 3,242,456 mixed-line extension tests, exact predicted mixed line counts, all PASS.
* [Counting and field diagnostic](../sims/rank3_count_phase_agent77.py) ([output](../sims/rank3_count_phase_agent77.out)): 1,900 integer threshold checks, all 16 subspaces of the 3×3 binary regular-representation constant-rank-three code (enumerated all pure linear subspaces of each quotient), explicit diagonal Hamming mixed plane, and literal finite-field graph maps and adjoints over F_(2^6), F_(3^6), each with four inequivalent scalar classes and identical full weight counts. The code checks scalar conjugation on an F-basis for every nonzero scalar. These are diagnostics, not premises of the analytic proofs.

No full Lean formalization of this third theorem is claimed. The previous checkpoint's partial Lean certificate is for the local separated/private-ruling binary obstruction and exponent gaps. Independent review sought for the new counting inequalities, phase augmentation, common-line normal form and obstruction. The genuine remaining frontier is rank-three-rich active kernels that fail these bounds and local conditions, not every noninjective multiplication map. In particular the subfield counterexample shows that the general frontier must classify additional factorization mechanisms rather than prove universal two-class rigidity.
