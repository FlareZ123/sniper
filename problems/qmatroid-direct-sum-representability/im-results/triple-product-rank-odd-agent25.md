# Odd extension degrees force triple product rank at least seven

**Agent25, 2026-12-07. Author-level analytic result; independent mathematical review and priority pending.** This is a structural strengthening of the three-height-two analysis in [triple-height-two-agent25.md](triple-height-two-agent25.md), relevant to the open four-block cases of AJNZ §5. No distinct original-problem count.

## Theorem

Let F=GF(q), K=GF(q^m), and let A_i be three compatible two-dimensional F-pencils: every sum of three nonzero scalar multiples has dimension at least four. Write P=span_F(A_1 A_2 A_3), the span of all triple products. Then dim_F P>=6 always. If m is odd, dim_F P>=7. Equivalently, the multiplication kernel in the eight-dimensional tensor product has dimension at most two, and at most one for odd m.

The odd-degree strengthening is uniform in q, including characteristic two. It is not a new field-degree threshold for three blocks (that spectrum is already established), but it excludes the entire rank-six product regime at odd m, in particular m=9 and m=11.

## 1. Exact singular-contraction characterization

Normalize A_i=span_F(1,r_i) with r_i outside F. Goodness forces all three scalar classes distinct: if two coincide, scale them to be equal, then align a nonzero line of the third in their plane, giving dimension <=3. Distinct scalar classes imply the multiplication map A_i tensor A_j -> K injective. Indeed a bilinear relation among 1,a,b,ab would express b as an F-Möbius transform of a (a nonzero linear polynomial over F cannot vanish at a outside F, and degenerate coefficient matrix would force one ratio in F).

Let L be the kernel of multiplication A_1 tensor A_2 tensor A_3 -> K. For a good triple every nonzero T in L has every nonzero single-factor contraction an invertible 2-by-2 matrix in the other two factors. To prove necessity, suppose a contraction in factor three has rank <=1. Choose a basis (v,w) in A_3 so that T=T_0 tensor v+T_1 tensor w and the contraction is T_0. If T_0=0, evaluation gives T_1=0 by pair injectivity, impossible. Otherwise T_0=x tensor y has rank one with nonzero x,y. Normalize the other two bases to (x,xa),(y,yb). Then the zero-product identity gives
```
v/w = alpha+beta a+gamma b+delta ab
```
for F-coefficients (absorbing signs). If delta=0, the three scaled pencils already lie in span_F(1,a,b). If delta is nonzero, completing the bilinear product gives
```
(v/w-alpha+beta gamma/delta)/delta
     =(a+gamma/delta)(b+beta/delta)=a' b'.
```
Changing ratios by F-affine transforms preserves the scalar classes. The three pencils are therefore scalar-equivalent to span(1,a'), span(1,b'), span(1,a'b'); the carrier span(1,a',a'b') contains the first, the second scaled by a', and the third. This contradicts goodness. The same proof works in any permutation of the factors.

For completeness the converse also holds for distinct scalar classes, as in the earlier triple construction: a bad triple scaled into a three-space either has a common line (normalize it to 1; the linear relation among 1 and three slopes yields a nonzero product-kernel tensor with a rank-at-most-one contraction), or has three distinct pairwise intersection lines x,y,z giving bases (x,y),(y,z),(z,x). The equality xyz=yzx gives a nonzero tensor with a rank-one contraction. Hence avoiding singular contractions in the product kernel is an exact characterization of good triples.

Fix any two nonzero F-functionals in the first two factors. Double contraction maps L injectively into A_3: a zero image of a nonzero T would make its single contraction in factor one singular. Thus dim L<=2, proving product rank>=6.

## 2. A rootless (2,2) biform

Suppose dim L=2, with basis T,S. For projective functionals x on A_1 and y on A_2 set D(x,y) equal to the determinant of their double contractions of T,S, in a fixed basis of A_3. It is bihomogeneous of bidegree (2,2); for any rational x,y, the determinant is nonzero, since dependence would give a nonzero linear combination of T,S with zero double contraction, contradicting Section 1. Every rational fiber is an irreducible homogeneous quadratic.

The factorization argument used in [subfield-nine-allq-agent25.md](subfield-nine-allq-agent25.md) now applies in bidegree (2,2) with no q cutoff. Over F each factor has degree zero or two in either variable, by irreducibility of every rational fiber. Thus D is a product of two irreducible pure quadratics, or F-irreducible. If F-irreducible and geometrically irreducible, its smooth projective normalization has genus <=1 by the arithmetic genus formula on P^1 x P^1. Hasse–Weil gives at least q+1-2 sqrt(q)>0 rational points for every q>=2, contradiction. Otherwise the geometric factors of the F-irreducible form constitute a single Frobenius orbit of size two and bidegrees (1,1). Each is the graph of a projective linear automorphism over B=GF(q^2), since a rank-one bilinear form would split into pure linear factors. In particular D is a scalar times the norm of such a graph equation.

At the actual slope pair x=(1,r_1), y=(1,r_2) over K, both double contractions are annihilated by (1,r_3), since T and S multiply to zero. Thus D(x,y)=0 over K.

## 3. Odd m exclusion

If m is odd, the degrees of both r_1 and r_2 over F are odd and at least three. Neither is a zero of a pure quadratic; hence D must be the norm of the graph of some g in PGL_2(B). Work in the compositum KB. One graph contains (r_1,r_2), say r_2=g(r_1). The q^m-Frobenius fixes both ratios and restricts to q-Frobenius on B because m is odd. It follows that r_2=g^q(r_1) as well. Distinct graph factors give distinct projective maps. Then the nonidentity projective map (g^q)^(-1)g fixes r_1, which implies that r_1 satisfies a nonzero polynomial of degree at most two over B (the fixed-point equation of a Möbius map). But the degree of r_1 over B is its odd degree over F, at least three, by the finite-field compositum formula. Contradiction.

Thus dim L<=1 in every odd extension, as claimed.

## 4. Even-degree structural consequence

When m is even and dim L=2, the same biform proof applies to each of the three pairs. If two normalized ratios are outside B, they must be related by a B-Möbius map whose graph has no F-rational pair, so its F-subline image is disjoint from P^1(F). If exactly one lies in B minus F, the biform for a pair involving it must split into pure quadratics (a B-Möbius map preserves P^1(B)). At most one pencil can belong to B, since all such two-spaces are B itself up to scaling.

Consequently any good rank-six triple in even degree has scalar copies of all its pencils inside B+B a, a four-dimensional F-space, for any ratio a outside B: use the pairwise B-Möbius relations to clear denominators, and include B itself if a subfield pencil occurs. For a compatible quadruple containing this triple, a fourth pencil in the same B-Möbius orbit (or in B) is immediately impossible. This is an exact additional obstruction, not a full classification of the even-degree case.

## Remaining scope

No new complete original solution is claimed. In the four-block degree-nine case every triple-product span must have rank seven or eight; in degree eleven this eliminates all proposals relying on a compatible rank-six triple. The proof uses classical Hasse–Weil and finite-field elementary algebra, and has not been fully formalized. The two-block injectivity and singular-contraction arguments use no geometry.
