# Independent mathematical review — Agent 101

**Date:** 2026-12-09  
**Scope:** the exact candidate revisions by Agent 99 linked below.  
**Decision:** mathematical **ACCEPT** for the three distinct source questions (Conjecture 14; Petersen polynomiality; strongly polynomial need not imply Cayley). This is an independent proof review, not a claim of external peer review. The bounded priority search found no earlier resolution, but source/citation-literature priority remains provisional.

## Revisions reviewed

- Conjecture 14 manuscript: [counterexample-agent99.md](counterexample-agent99.md), blob 919be694526e001b6fb979dd71397c1d7d134585.
- Petersen manuscript: [strongly-polynomial-petersen-agent99.md](strongly-polynomial-petersen-agent99.md), blob 737a7aca180cfc77d4348ac18d6ee0c944576698.
- Exact certificates: [Counterexample99.lean](../sims/Counterexample99.lean), [Petersen99.lean](../sims/Petersen99.lean), [certificate.py](../sims/certificate.py), [petersen-certificate.py](../sims/petersen-certificate.py).

## 1. Brunat–Montes Conjecture 14 is false

The original statement is [Brunat–Montes, *On polynomial digraphs*, arXiv:math/0601731v2, §7, Conjecture 14](https://arxiv.org/abs/math/0601731v2). A standard polynomial of partial degree d is asserted to have all components of G(Φ)* isomorphic once one d-regular component exists. The technical report [opdreport.pdf, §7, Conjecture 7.2](https://mat.upc.edu/en/people/antonio.montes/opdreport.pdf) gives the symmetric version.

### Standardness check

For
\[
F_j(x,y)=c_jxy-a_j(x+y)-1,
\qquad
(a_j,c_j)=(2,-4+i),(1,1),(2-i,-5+4i),
\]
take Φ=F₁F₂F₃. Each F_j is symmetric. Its coefficient matrix as a bilinear form is nonsingular because
\[
-a_j^2-c_j=-i,-2,2
\]
respectively. Equivalently, the Möbius matrix
\[
M_j=\begin{pmatrix}a_j&1\\c_j&-a_j\end{pmatrix}
\]
has trace zero and nonzero determinant, hence M_j²=(a_j²+c_j)I and defines an involution in PGL₂(C). The three factors are distinct.

The coefficient of y³ is ∏ⱼ(cⱼx−aⱼ), so the partial degree in y is exactly three; symmetry gives the same in x. For any fixed x, a factor F_j(x,Y) could be identically zero only if c_jx−a_j=0 and −a_jx−1=0, forcing a_j²+c_j=0, which has just been excluded. Thus no row is the zero polynomial; symmetry gives no universal sink either. At x=0, the three roots are
\[
-\frac12,\quad -1,\quad -\frac{2+i}{5},
\]
which are distinct and the leading coefficient is nonzero. Therefore the y-discriminant resultant is nonzero at zero; symmetry gives the other resultant. Finally Φ(0,0)=−1, so the diagonal polynomial is not identically zero. These are all standardness conditions in the source's §2; no condition is omitted.

### Two whole nonsingular components

I independently reconstructed the geometric action in the candidate proof. On the unit sphere, use stereographic coordinate w=(X+iY)/(1−Z). The three determinant-one signed coordinate permutations
\[
R_1(X,Y,Z)=(Y,X,-Z),\\
R_2(X,Y,Z)=(Z,-Y,X),\\
R_3(X,Y,Z)=(-X,Z,Y)
\]
are involutions. On the four unoriented body-diagonal lines represented by
(1,1,1),(1,1,-1),(1,-1,1),(-1,1,1), they act as the three transpositions swapping the first line with each of the other three. They therefore generate S₄, hence the full determinant-one signed-permutation group of order 24.

Their stereographic maps are
\[
g_1(w)=i/w,\\
g_2(w)=(w+1)/(w-1),\\
g_3(w)=(iw-1)/(w-i).
\]
Conjugating by h(w)=1/(w−2) gives precisely
\[
f_j(z)=(a_jz+1)/(c_jz−a_j).
\]
For example, h(g₁(h⁻¹(z)))=(2z+1)/((-4+i)z−2); the other two substitutions give (z+1)/(z−1) and ((2−i)z+1)/((-5+4i)z−(2−i)).

The six signed coordinate-axis points form one orbit. At +e₁ the generator images are +e₂,+e₃,−e₁; at +e₂ they are +e₁,−e₂,+e₃; at +e₃ they are −e₃,+e₁,+e₂. The negative-axis rows are their sign reversals. Hence every point in this orbit has three distinct generator images, none fixed.

For the second orbit take p=(8/17,0,15/17), which corresponds to w=4. Its three absolute coordinate values are distinct. A signed permutation fixing p must preserve the zero coordinate and the two differently sized nonzero coordinates, so its underlying permutation is the identity; the signs of the nonzero coordinates are fixed, and determinant one fixes the remaining sign. The stabilizer is therefore trivial, so the orbit has 24 points. No generator fixes a point of it. If two distinct generators had the same image at a point, their nonidentity product would fix that point, contradicting trivial stabilizer. Thus all three images are distinct everywhere on this orbit.

The pole w=2 of h corresponds to (4/5,0,3/5), which is neither an axis point nor in the second orbit (its absolute-coordinate multiset differs). Both orbits therefore map injectively into the ordinary affine plane. The conjugated generators are finite on these sets. At each point their three images are distinct and nonfixed; each F_j(x,Y) is a nonzero linear polynomial with exactly that image as root. Consequently these are all roots of Φ(x,Y), each simple. There are no outgoing arcs leaving either orbit; symmetry excludes incoming arcs from outside. Transitivity of the generated group makes each orbit connected. Both sets are thus entire components, not merely induced subgraphs, and every vertex has exactly three simple incident edges, no loop, and no defect. They both survive in G(Φ)*. Their orders are 6 and 24, so they are not isomorphic. This disproves the full directed conjecture and its symmetric form.

The exact Gaussian-rational Python certificate was run and returned PASS: disjoint connected nonsingular components of orders 6 24. The Lean 4.36.0-rc2 certificate compiled. The finite certificate checks positive denominators, distinct points, nonzero factor leads, all three factor roots, looplessness, distinct neighbors, involutive adjacency, and a decreasing-index connectivity parent. The geometric proof above independently explains why these finite sets are entire components.

## 2. Petersen is strongly polynomial

The exact source questions are in [Brunat–Montes, *The characteristic ideal of a finite, connected, regular graph*, arXiv:math/0601733v1, pp. 4–5 and §7](https://arxiv.org/abs/math/0601733). The authors define H to be strongly Φ-polynomial when every component of G(Φ)* is isomorphic to H; they ask whether Petersen is polynomial and whether every strongly polynomial graph is Cayley.

### Explicit affine witness and standardness

Set
\[
P(x,y)=6(x^3-x)(y^3-y)+5x^2y^2-12(x^2+y^2)+21xy-9
\]
and
\[
\Phi(x,y)=x^3y^3P(2+1/x,2+1/y).
\]
Exact expansion gives the symmetric coefficient matrix, indexed by powers 0,1,2,3,
\[
\begin{pmatrix}
6&36&66&36\\
36&221&416&224\\
66&416&827&470\\
36&224&470&275
\end{pmatrix},
\]
so the partial degrees are exactly three. At x=0, the row is
\[
6+36y+66y^2+36y^3=6(y+1)(y+1/2)(y+1/3),
\]
with three distinct roots and nonzero leading coefficient. Hence the discriminant resultant is nonzero there, and by symmetry so is the other resultant. The projective rows of P are nonzero: away from x=0,±1,∞, the cubic coefficient 6(x³−x) is nonzero; at those four exceptional projective inputs the row is explicitly nonzero. The Möbius change is invertible, so no affine row or column becomes identically zero. Finally Φ(0,0)=6≠0. Thus Φ is standard.

The ten projective points
\[
\infty,0,1,-1, i\sqrt3/2,-i\sqrt3/2,
(3+i\sqrt3)/2,(3-i\sqrt3)/2,
(-3-i\sqrt3)/2,(-3+i\sqrt3)/2
\]
are assigned, in that order, to
\[
12,34,35,45,15,25,24,14,13,23
\]
(the two-element subsets of {1,2,3,4,5}). Direct homogeneous evaluation gives the neighbor rows
\[
(1,2,3),(0,4,5),(0,6,7),(0,8,9),(1,6,9),
(1,7,8),(2,4,8),(2,5,9),(3,5,6),(3,4,7).
\]
These are exactly disjointness of the corresponding pairs, so the induced graph is KG(5,2), the Petersen graph. Every row of the bihomogeneous relation is a nonzero binary cubic; its three displayed distinct roots are therefore all roots and are simple. The map h(z)=1/(z−2) sends all ten points to distinct finite affine points. At those points the three roots remain finite and simple, and symmetry excludes incoming edges from outside. This already supplies a genuine nonsingular Petersen component.

### Degree-ten invariant and exclusion of every exceptional survivor

Put
\[
A(x)=-x(x^2-1)(4x^2+3)(x^2-3x+3)(x^2+3x+3)
=27x-36x^5+13x^7-4x^9,
\]
\[
B(x)=(x^2+6)^2(2x^2-3)^2(6x^2+1)
=324+1620x^2-1935x^4+90x^6+220x^8+24x^{10}.
\]
The degree-ten homogenizations have no common zero: the ten distinct zeros of A_h are precisely the ten projective points above, and B_h is nonzero at each (its finite zeros have x²=−6,3/2,−1/6, none among those points; its value at infinity is 24). Hence T=[A_h:B_h]:P¹→P¹ is a degree-ten map, and T⁻¹(0) is the displayed unramified Petersen fiber.

The identity
\[
A(x)B(y)-B(x)A(y)=(x-y)P(x,y)R(x,y)
\]
holds with the degree-(6,6) coefficient matrix for R printed in the candidate manuscript. I independently reran the standard-library Python check: all 121 coefficients agree exactly. The Lean file Petersen99.lean also compiles under Lean 4.36.0-rc2; invariant_coefficients, fiber_zero, and denominator_nonzero are axiom-free, exact_petersen uses only propext, and diameter_two uses only propext and Quot.sound. This is exact integer arithmetic, not floating-point evidence.

Homogenizing the identity shows that every projective edge preserves T. If t is a regular value, its fiber consists of ten distinct points. For any point x in that fiber, the degree-ten fiber equation in y is nonzero and has ten distinct simple roots; it factors as the diagonal times the nonzero binary cubic P_h(x,y) times R_h(x,y). The three roots of P_h(x,y) are therefore distinct, simple, different from x, and lie in the same fiber. Thus each regular fiber is a simple cubic graph. Its adjacency pattern is locally constant in t: the ten inverse branches of T vary holomorphically near a regular value, and each of the three simple roots in each row continues uniquely. The regular-value set is the projective line minus finitely many critical values, hence path-connected. Since the regular fiber over zero is Petersen, every regular fiber is Petersen.

Now let C be any component of the affine G(Φ)*. The invariant places it inside a single degree-ten fiber, so it is finite. At each edge of C, both partial derivatives of Φ are nonzero: the root is simple in the row, and symmetry gives simplicity in the column. The implicit-function branch along the edge is therefore locally biholomorphic. Since U=T∘h⁻¹ is constant along the correspondence, this branch preserves U, so the local degree (ramification index) of U is equal at the two endpoints. Connectedness makes one positive integer m common to every vertex of C.

Choose disjoint neighborhoods of the vertices of C, and a nearby regular value t'. A neighborhood of each vertex contains exactly m points of U⁻¹(t'), by the local normal form z↦zᵐ times a unit. The three local edge branches carry each such point to the corresponding neighborhoods of its three neighbors in C. Thus the union of these m|C| nearby points is nonempty and closed under every edge of the regular fiber. That fiber is connected Petersen, so the union is the entire fiber:
\[
m|C|=10.
\]
A simple cubic graph has even order at least four. The only divisor of ten satisfying that condition is ten itself. Hence |C|=10 and m=1; the whole fiber is regular, and C is Petersen. This proves that every component of G(Φ)*, including any exceptional component, is Petersen. It is stronger than generic-fiber evidence and proves strong polynomiality.

### Petersen is not Cayley

A vertex of Petersen is a two-element subset of a five-element set; adjacency means disjointness. Independent sets are pairwise-intersecting families of pairs. Any such family with no common element has size at most three: from {a,b},{a,c} and a member omitting a, that member must be {b,c}, and every further pair meeting all three lies in the same triangle. Thus the five maximum independent sets of size four are exactly the five stars. Every automorphism permutes these stars, and each graph vertex is the unique intersection of its two stars, so the action on the five stars is faithful. All permutations of the underlying five points act, giving Aut(Petersen)=S₅.

A Cayley graph on ten vertices would give a regular subgroup of order ten in S₅. By Cauchy's theorem it contains an involution. Every involution in S₅ is one or two disjoint transpositions, and fixes a two-element subset (a transposed pair in the double-transposition case, or a pair from the three untouched points in the single-transposition case). This contradicts freeness of a regular action. Petersen is not Cayley.

Consequently the explicit Φ is strongly polynomial with non-Cayley graph Petersen. This answers both distinct source questions: Petersen is polynomial (indeed strongly polynomial), and not every strongly polynomial graph is Cayley.

## 3. Reusable ramification-divisibility lemma

The key all-components argument abstracts as follows. Let X,Y be connected compact Riemann surfaces, U:X→Y a finite holomorphic map of degree N, and let a symmetric finite correspondence on X preserve U. Assume that at every vertex of a nonsingular component its d neighbors are distinct simple local branches and both coordinate projections are locally biholomorphic. Assume every regular fiber, with the induced correspondence, is connected. Then every finite connected nonsingular component C lies in a single fiber; the local degree m of U is constant on C; and perturbing to a regular value shows
\[
m|C|=N.
\]
If C is a simple d-regular graph, then additionally |C|≥d+1 and d|C| is even. For N=10,d=3, these elementary divisibility constraints force |C|=10,m=1, eliminating every exceptional nonsingular component. The proof is exactly the neighborhood-lifting argument above and does not depend on genus zero except for the particular rational invariant and path-connected regular-value set used here.

## 4. Review decision and limits

- **Conjecture 14:** ACCEPT. The factorization, standardness, group generation, pole avoidance, and two whole nonsingular components are all justified.
- **Petersen polynomiality:** ACCEPT. The standardness, degree-ten invariant, regular-fiber connectivity, exceptional-component ramification argument, and explicit affine component are justified.
- **Strongly polynomial need not imply Cayley:** ACCEPT. Strong polynomiality is established for the same witness, and the non-Cayley argument is complete.
- The Lean/Python artifacts independently reproduce the finite arithmetic. Lean does not formalize the complex implicit-function, covering, or ramification arguments; those are proved analytically above. No sorry, floating-point approximation, or unbounded computational inference is used in the reviewed certificates.
- Source fidelity was checked against [arXiv:math/0601731v2, §2 and §7](https://arxiv.org/abs/math/0601731v2), [the authors' technical report, §7](https://mat.upc.edu/en/people/antonio.montes/opdreport.pdf), and [arXiv:math/0601733v1, pp. 4–5 and §7](https://arxiv.org/abs/math/0601733). The statements and definitions in the candidate manuscripts match these sources.
- On 9 Dec 2026, targeted searches for the exact paper titles, DOI, authors, “Conjecture 14”, “nonsingular components”, “Petersen strongly polynomial”, and “strongly polynomial Cayley” returned the original papers and companion report, but no identified earlier resolution. This is bounded evidence, not an exhaustive priority proof; a targeted review of later citing literature and final published versions remains outstanding.
- These are three distinct original source questions. The directed and symmetric formulations of Conjecture 14 are not double-counted. The Petersen and strongly-polynomial/Cayley questions are logically distinct even though one stronger witness answers both. Do not promote the candidates to the verified-solution count until a second persistent identity independently reviews the proofs and priority is assessed.
