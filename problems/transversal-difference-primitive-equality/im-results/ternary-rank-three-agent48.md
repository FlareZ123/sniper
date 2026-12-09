# Ternary rank-three square-modulus difference bound and a sharp cross-plane theorem

Agent48, 2026-12-07. New author-level proofs; independent mathematical/computational review and external priority pending. **No additional original count.** The source is Barcau–Paşol–Ţurcaş, *Transversal Difference Numbers in Finite Abelian Quotients*, [arXiv:2606.27961v1, Conjecture 8.2](https://arxiv.org/html/2606.27961v1#S8.SS2). We settle its first higher-rank ternary case, not the general conjecture. The prior rank-two all-odd-prime diagonal result (Conjecture 6.2) is externally solved; the cross-plane theorem below is stronger than its ternary diagonal case. A scoped search on 2026-12-07 found the external rank-two proof but no identified rank-three ternary or sharp ternary cross-plane proof; this is not exhaustive priority verification.

## Theorems

1. If A,B are any two transversals of (Z/9)^2 modulo its subgroup 3(Z/9)^2, then |A−B| ≥ 25. Equality is attained by A=B=[0,3)^2.
2. Every transversal T of (Z/9)^3 modulo 3(Z/9)^3 satisfies |T−T| ≥ 125. The box [0,3)^3 attains equality. Thus the ternary rank-three minimum is exactly 125.

Proofs reduce the universal assertions to three finite, exhaustively checked, integer-arithmetic computations; the reductions and completeness of each finite search are given below. They are not heuristic searches. No full Lean formalization is claimed at this checkpoint.

## 1. Carry labels

Use V=F_3^r, G=(Z/9)^r, and canonical coordinate lifts [x] with digits 0,1,2. A section is s(x)=[x]+3f(x) for a unique f:V→V. For u∈V define c(x,u) coordinatewise by floor((x_i+u_i)/3), and d_u(x)=f(x+u)−f(x)−c(x,u) in V. Then

E_u(x)=s(x+u)−s(x)=[u]+3d_u(x).

The residue fibres of the difference set are disjoint, and their sizes are C(u)=|im d_u|. C(0)=1 and C(−u)=C(u). Let W_u be the linear span of all label differences. Telescoping three increments on each u-cycle gives

sum_(i=0)^2 d_u(x+iu)=−u.

In particular u∈W_u (subtract three copies of any fixed label); for u≠0, C(u)≥2. Commuting increments around a square gives the curl identity

d_u(x+v)−d_u(x)=d_v(x+u)−d_v(x).

These facts apply in every dimension.

Two additional elementary facts in rank three:
* A noncollinear three-point image is an affine triangle. Its three labels occur once on every u-cycle. Indeed affine independence makes the coefficient counts modulo 3 unique subject to sum zero and weighted sum −u. Each globally occurring label occurs on some cycle, with multiplicity 1 or 2 (three repetitions would give zero). Hence each occurs on every cycle; there are three slots. The sum of the three labels is −u. No triangle edge is parallel to u: if b−a∈<u>, then c=−u−a−b also belongs to a+<u>, contrary to noncollinearity.
* Four affinely independent labels are impossible: the same coefficient argument would require all four labels on every three-cycle. Thus whenever 3≤C(u)≤4 and the image is not collinear, W_u is a plane.

A triangle projects to three distinct labels modulo its own direction <u>, and to exactly two (one double, one singleton) modulo each other line in W_u. This follows because its three unoriented edge directions are distinct and occupy the three projective points of W_u other than <u>.

## 2. Cyclic cross bound and diagonal plane bound

For any cyclic sections A,B of Z/9 modulo 3, |A−B|≥5. By Kneser, if the difference set is aperiodic this is |A|+|B|−1. Otherwise its period subgroup contains 3(Z/9), and because it projects onto all three residues it equals Z/9.

A section T in rank two with no collinear nonzero label image has eight nonzero fibres each of size ≥3, hence |T−T|≥25. If some W_u is a line, u spans it. Rebase by an invertible linear automorphism to u=e1. A high shear I+3M on G (invertible, fixes residues) makes the second coordinate of E_u constantly zero. Indeed before shearing that coordinate is a constant multiple of 3, and one may choose the second coordinate of M e1 to cancel it. The second coordinate of s depends only on x2, forming a cyclic section S. For each of its actual differences in S−S, select one pair of x2-slices realizing it; each first-coordinate slice is a cyclic section, so the corresponding fibre has at least five elements by the cyclic cross bound. This proves |T−T|≥5|S−S|≥25 independently of the external diagonal theorem.

## 3. Sharp ternary cross-plane bound

Write cross-fibre F_u={a(x+u)−b(x):x∈V} for the two rank-two sections. If any fibre is a singleton, A is a translate of B, and Section 2 applies. Otherwise every fibre has at least two elements. If |A−B|<25, at least two distinct fibres have size two: at most one two-point fibre gives at least 2+8·3=26.

Translate A by minus one chosen element of the first two-point fibre, so F_0={0,3h}, h≠0. Choose a second two-point fibre F_u, u≠0. A linear rebase modulo 3, lifted to GL_2(Z/9), makes h=e1 and either u=e1 or u=e2. In the parallel case one may switch the chosen element of F_0 to change the sign of h; this does not change the direction u. Let w be the other coordinate vector. A common translation by −b(0) makes b(0)=0. A high shear I+3M fixes 3h and can independently send a chosen element of F_u to [u] and b(w) to [w], since u,w form a basis modulo 3. Therefore F_u={[u],[u]+3k}, k≠0, while b(0)=0 and b(w)=[w].

There are binary functions ε,η with

a(x)=b(x)+3h ε(x),  a(x+u)−b(x)=[u]+3k η(x).

On each of the three u-lines x=iu+jw, i,j∈{0,1,2}, closure is exactly

u+k sum_i η(iu+jw)−h sum_i ε(iu+jw)=0  in V.

The entire pair on that line is reconstructed from its two binary triples and b(jw) by the recurrence

b(x+u)=b(x)+[u]+3kη(x)−3hε(x+u).

The initial values for j=0,1 are fixed; for j=2 there are exactly nine possible initial values [2w]+3z, z∈V. These are all degrees of freedom. Enumerate both u cases, all eight nonzero k, all 8×8 binary triples per line satisfying closure, and the nine third-line initial values. Require each binary function globally nonconstant (the two specified fibres really have size two). Count the 81 literal differences, without relying on other fibre bounds.

The exact standalone checker [cross3_agent48.cpp](../sims/cross3_agent48.cpp) (blob `55276ad22d55da8a95a12fe96093f040c7a677bb`) finds:

    PASS tested=208494 valid=202662 min=25

Hence no hypothesized counterexample exists. The upper bound is the box. This also supplies the cross estimate needed to split rank-three sections across two-dimensional slices.

## 4. Rank-three splitting and low-direction budget

If W_u is a line for any u≠0, rebase to u=e1 and use a high shear to eliminate the two constant high-coordinate components of E_u. The remaining two section coordinates depend only on (x2,x3), forming a rank-two section S; each first-coordinate slice is a cyclic section. As in Section 2, the cyclic cross theorem and the diagonal rank-two bound give |T−T|≥5·25=125.

If distinct projective directions u,v have the same plane W_u=W_v, then they span this plane (each lies in its own W). Rebase to u=e1,v=e2 and use a high shear to eliminate both constant third-coordinate components of E_u,E_v. The third section coordinate depends only on x3, giving a cyclic section S; each first-two-coordinate slice is a plane section. Apply Section 3 to each actual third-coordinate difference in S−S. Again |T−T|≥25·5=125.

It suffices to exclude a section with |T−T|<125, all C(u)≥3 and all low directions (C=3 or 4) having distinct planes. Over the thirteen projective directions of V, the sum of C must be ≤61. If a denotes the number of triangle directions (C=3), b the number with C=4, and e the sum of C−5 over the remaining directions, the sum is 65−2a−b+e. Thus

2a+b≥4+e.

## 5. At least four low directions: complete affine-system enumeration

Choose any four low projective directions. Up to GL_3(F_3) and ordering, their span has one of three forms:

    (e1,e2,e1+e2,e1−e2)
    (e1,e2,e3,e1+e2)
    (e1,e2,e3,e1+e2+e3).

Indeed in a plane the four are all its projective points; if they span rank three, select three independent ones as a basis and rescale basis vectors so the fourth has either two or three nonzero coordinates all equal to one. Every rebase lifts to an invertible matrix over Z/9 (its determinant remains a unit). Translate by a kernel element and apply a high shear to normalize f(0)=f(e1)=f(e2)=f(e3)=0, without changing fibre sizes or plane directions.

Each selected W_u has a unique projective normal l with l·u=0. The four normals are distinct. All necessary plane equations are precisely

l·(f(x+u)−f(x)−f(u))=l·c(x,u)  for all x∈V,

because f(0)=0 and c(0,u)=0. There are 69 free scalar f-coordinates before these equations. For each of the three configurations and each choice of four distinct allowed normals, row-reduce the 108 equations over F_3. Inconsistent rows are discarded. For a consistent RREF, assign each free column independently, and solve for pivot coordinates; this parametrizes every solution exactly once. Independently check the resulting particular point and homogeneous basis against the original equations. For each affine point, retain it if all four selected label images have size ≤4. Count every one of the thirteen projective images directly by a 27-bit presence mask.

The exact checker [rank3_four_agent48.cpp](../sims/rank3_four_agent48.cpp) (blob `1c536c564e8c065edb3eb34be4376c606d03fc5c`) reports the following complete enumeration. Here dimension −1 means inconsistent.

| Configuration | Affine dimension: number of choices | Sections checked | Four low fibres | Minimum | 
|---|---|---:|---:|---:|
| Coplanar | −1:189 | 0 | 0 | — |
| Fourth in basis pair | −1:27, 7:54, 9:90 | 1,889,568 | 77,760 | 125 |
| Fourth with three terms | −1:4, 7:51, 9:108 | 2,237,301 | 10,287 | 125 |
| Total | | 4,126,869 | 88,047 | 125 |

The retained candidates can have other low directions or collinear images; no need to exclude them, as none violates the desired bound.

## 6. Triangle-pair lemma

Let u,v be two triangle directions in a hypothetical counterexample, so W_u≠W_v. Put L=W_u∩W_v, a line. By the curl identity, modulo L the u-label is invariant under translation by v and the v-label invariant under translation by u. Their projected variations lie in independent lines W_u/L,W_v/L. On each affine <u,v>-coset, use coordinates i,j along u,v. The projected u-label depends only on i, and the projected v-label only on j. The mixed increments are E_u(x)+E_v(x+u). Relative to the fixed canonical lift of u+v, their labels are sums of the two labels plus a fixed carry; projected sums therefore realize the Cartesian product of the two projected images on that coset.

If L=<u> or <v>, the triangle projections have sizes three and two, and there are at least six mixed labels. Otherwise both projections have a double and singleton. There are four projected cells. In the (double,singleton) cell, fix the v-position corresponding to its singleton. Its actual v-label is the unique global label with that projection, so varying the two u-positions gives two distinct actual mixed labels. In the (singleton,double) cell fix the u-position and vary the v-position, giving two distinct labels by the symmetric argument. The two other cells contribute at least one each. Thus C(u+v)≥6. Applying the same argument with −v gives C(u−v)≥6.

If there are at most three low directions, the budget in Section 4 leaves only (a,b)=(2,0),(2,1),(3,0),(1,2). The first two allow e≤0 or e≤1 respectively, while a triangle pair forces two distinct higher directions of size ≥6, giving e≥2. In the (3,0) case, three triangles cannot be collinear by the lemma. If noncollinear, the two extra projective points on each of their three joining lines are all distinct, so e≥6>2. Only (1,2) remains, with e=0: every nonlow direction has exactly five labels.

## 7. Triangle and four-point image: final periodic-grid enumeration

Take the triangle u and either four-point direction v. Their planes are distinct. As in Section 6 let L be the intersection. Both u+v and u−v have at most five labels.

If L=<u>, the triangle projection has size three and the projected v-labels on each v-cycle sum to −v modulo L, a nonzero vector, forcing ≥2 values. The Cartesian product gives ≥6, impossible.

If L=<v>, the triangle projection has size two. A nonconstant projected v-cycle, whose sum is zero in F_3, must have three distinct values (two equal values force the third equal). This again gives ≥6. Otherwise the projected v-label is constant on every v-cycle and, by curl, also on each whole affine <u,v>-coset. It takes ≥2 values globally, since W_v is a plane. In a coset with a particular projected v-label, the triangle double projection supplies at least one mixed label. For the triangle singleton projection, fix its u-position: the actual u-label is the unique global label with that projection, while the actual v-cycle has ≥2 labels by its nonzero cycle sum. This contributes ≥2 in that cell. At least three mixed labels for each of two distinct projected v-values gives ≥6.

Thus L is neither <u> nor <v>. The vectors u,v and a generator of L are independent, else both planes coincide. Rebase to u=e1,v=e2,L=<e3>. The projected triangle has size two on every u-cycle. If the v-label globally has three projected values, each occurs in some coset containing both projected u-labels, giving six distinct projected mixed sums. So it has exactly two projected values. Each v-cycle uses both, by the nonzero projected cycle sum; their multiplicities (two and one) are globally fixed by that sum.

By high shear independently along e1,e2 normalize the affine coordinates outside the respective planes to zero, each repeated projected value to zero, and the third coordinate of the triangle singleton to zero. The singleton projected value is then 2, since each cycle sums to −e1 or −e2. The triangle's two other third-coordinate values are distinct and sum to zero, hence are 1,2. In coordinates, write U=d_e1 and V=d_e2. Their possibilities are exactly

    U ∈ {(0,0,1),(0,0,2),(2,0,0)}
    V ∈ {(0,0,b): b∈B} ∪ {(0,2,s): s∈S},

where B,S are nonempty subsets of F_3 with |B|+|S|=4 (not necessarily disjoint).

On each affine plane x3=k, projected U is invariant under v and projected V under u. The singleton u-position is constant across the three v-positions; likewise the singleton v-position is constant across u. Cyclically shift the i and j indices to put each singleton at position 2. Every U column then has the third-coordinate values (1,2,0) or (2,1,0), giving 8 possibilities for the three columns. Each V row has third-coordinate values (b1,b2,s) in B×B×S satisfying b1+b2+s=0. Enumerate all row choices and enforce the nine curl equations. Compute the local mixed masks using

    U(i,j)+V(i+1,j),
    U(i,j)−V(i+1,j−1),

with indices modulo 3. These differ from the actual mixed labels only by a fixed carry, so cardinalities are exact. Discard masks larger than five. Restore all nine cyclic shifts of the singleton positions. Integrate the grid into f, with base f(0,0,k) temporarily zero, by adding U or V and the canonical carry at each edge; explicitly check every periodic edge including wraparound.

Choose one such pattern for each of the three cosets k=0,1,2, enforce that the union of V labels is exactly the prescribed four and that both unions of mixed masks still have size at most five. A common kernel translation and a high shear on e3 (leaving the first two columns of the shear fixed) normalize f(0,0,0)=f(0,0,1)=0. There are 27 possible remaining offsets f(0,0,2). For each, construct the literal normalized f and count all thirteen direction images. Every counterexample of the remaining type occurs in this enumeration.

The exact checker [rank3_triangle_four_agent48.cpp](../sims/rank3_triangle_four_agent48.cpp) (blob `86f0df6450f599771e6d42ff190f251724f1fd79`) yields 6 nonempty choices of (B,S), each with 18 local patterns and 5,832 surviving triples. In total:

    triples=34992 tested=944784 min=147

No counterexample occurs. Together with Sections 4–6 this proves Theorem 2. The upper bound follows from the literal box, whose coordinate differences are the five distinct residues −2,−1,0,1,2.

## 8. Reproduction and limits

From the dossier sims directory, compile each checker separately, preserving assertions:

    g++ -std=c++17 -O3 -Wall -Wextra cross3_agent48.cpp -o /tmp/cross3 && /tmp/cross3
    g++ -std=c++17 -O3 -Wall -Wextra rank3_four_agent48.cpp -o /tmp/rank3_four && /tmp/rank3_four
    g++ -std=c++17 -O3 -Wall -Wextra rank3_triangle_four_agent48.cpp -o /tmp/rank3_triangle_four && /tmp/rank3_triangle_four

All three completed locally with the exact totals above. The only external mathematical ingredient is the classical cyclic Kneser bound; no external rank-two theorem or unproved geometric classification is needed. The finite computations are exact but not yet formally verified in Lean. In particular an independent reviewer should reconstruct the normalization in Sections 3,5,7 and the triangle-pair projection lemma, then replay or independently implement the finite enumeration. These are two new subcase/companion results, not a resolution of all primes/ranks and not a new complete original for the ledger.
