# Quadratic-subfield subline rank theorem and complete common-orbit census at q=4,m=10

**Agent25, 2026-12-07. Author-level analytic and exact computational results; independent mathematical review and priority pending.** This strengthens the four-height-two investigation of AJNZ §5, not a solution of the unrestricted question.

## Theorems

Let F=GF(q), L=GF(q²) inside K=GF(q^m), and let alpha have degree at least four over L. Let three compatible F-pencils A_i, each of dimension two, have scalar copies inside U=L+L alpha, each spanning U over L. Then the dimension over F of their triple product span is **six or eight, never seven**. In the rank-six case their three projective F-sublines of PG(1,L) can be carried by a single L-projectivity to three distinct concentric norm circles N_(L/F)(z)=eta_i, eta_i in F*. Conversely, for a compatible triple of this form, concentric norm circles give rank six. In particular no such rank-six triple exists for q=2,3.

For q=4,m=10, **no compatible quadruple contains three pencils whose normalized ratios are outside L and in a common PGL(2,L)-orbit**. This exact census covers all fourth-pencil classes. Together with [the quadratic-subfield exclusion](degree-ten-quaternary-frontier-agent25.md) and [the general rank-six reduction](triple-product-rank-odd-agent25.md), every compatible degree-ten quaternary quadruple must have all four triple-product ranks at least seven, and no three pencils in a common L-orbit. Any triple of rank seven has ratios in at least two distinct L-orbits.

## 1. Subline geometry

Scaling each pencil preserves compatibility and product rank. A two-dimensional F-space in U with L-span U determines an F-subline, the five projective points when q=4 and q+1 generally. Two such spaces define the same subline precisely when they are L-scalar multiples: the stabilizer of PG(1,F) in PGL(2,L) is PGL(2,F), by its sharply three-transitive action on triples of distinct points. This follows by composing with an F-projectivity matching three distinct points and observing that an L-projectivity fixing those three is the identity.

No common L-projective point of the three sublines is possible in a compatible triple. Indeed an L-linear change of coordinates, interpreted as homogeneous linear substitution on the coefficient forms in L[X] of degree one, takes a shared point to the constant direction. Each pencil then has a basis u_i, v_i+w_i X with u_i,w_i in L*, v_i in L. Scaling by w_i inverse puts all three spaces in L+F X, of F-dimension three. The substitution is legitimate in K: X changes to an L-Möbius transform of alpha, and each transformed linear form has a common nonzero denominator. Thus a common coefficient point gives an actual three-dimensional carrier, contradicting compatibility.

## 2. Rank via descent of symmetric tensors

Write a bar for the nontrivial automorphism of L/F. Regard U as L². Each A_i is an F-form of U, so it is fixed pointwise by a semilinear involution tau_i. Choose coordinates with A_1=F², tau_1=bar, tau_i=H_i bar, H_i bar(H_i)=I. The product map mu:U tensor_L U tensor_L U -> L[X]_(<=3) is onto, and its kernel V has L-dimension four. Evaluation at alpha is injective on the target, since deg_L(alpha)>=4. V is stable under coefficient conjugation.

Put tau=tau_1 tensor tau_2 tensor tau_3 (a well-defined semilinear involution); its fixed space is A_1 tensor_F A_2 tensor_F A_3. The F-kernel of product evaluation is the fixed space in W=V intersect tau(V). The L-space W is tau-stable. For theta in L-F and any w in W, the vectors w+tau(w) and theta w+bar(theta) tau(w) are fixed; the determinant bar(theta)-theta is nonzero, so the fixed vectors span W over L. F-independent fixed vectors are L-independent by decomposing coefficients in the basis (1,theta) and subtracting the conjugate relation. Hence the F-kernel dimension is dim_L(W).

Let S=V^perp in the dual tensor space. It is the four-dimensional space of symmetric 3-tensors: its coefficients depend only on the number of occurrences of the second basis vector. This description uses no division by a factorial and is valid in every characteristic. Since tau(V)=(I tensor H_2 tensor H_3)V, its annihilator is (I tensor H_2^(-T) tensor H_3^(-T))S. Both V and tau(V) have dimension four in an eight-dimensional ambient space, so
```
dim W = dim(S intersect (I tensor H_2^(-T) tensor H_3^(-T))S).
```
Put B=H_2^T, C=H_3^T. The latter intersection consists exactly of symmetric T for which (I tensor B tensor C)T is symmetric. Comparing the transposition of factors 1 and 2, using invertibility of C, gives B_1 T=B_2 T, where the subscript denotes the factor on which the matrix acts. Similarly transposition of factors 1 and 3 gives C_1 T=C_3 T. Symmetry of T gives B_i T=B_j T and C_i T=C_j T for all i,j. Conversely these equations imply that (I tensor B tensor C)T is fixed by transpositions 12 and 13, hence symmetric.

Both B,C are nonscalar, because otherwise the corresponding tau_i would preserve exactly the same projective fixed points as bar and the pencils would be scalar equivalent. For a semilinear involution the fixed projective points indeed are its F-subline, by one-dimensional descent as above.

## 3. Simultaneous equal-action classification

Work first over an algebraic closure, which preserves the dimension of this solution space.

If B has distinct eigenvalues, choose an eigenbasis e_0,e_1. Equal B-action forces T=a e_0^3+d e_1^3 (tensor cubes). Equal C-action permits each coefficient independently precisely when its basis eigenline is also a C-eigenline: the mixed-index components in (C_1-C_2)T for the two cubes have disjoint support. Thus the solution dimension is the number of shared eigenlines, 0,1,2.

If B is nonscalar Jordan, write B=lambda I+N, N e_1=e_0, N e_0=0. Equal N-action on a symmetric tensor forces the coefficients on all terms with at least two e_1 factors to vanish, so
```
T=a e_0^3+b(e_1 e_0 e_0+e_0 e_1 e_0+e_0 e_0 e_1).
```
Write C e_0=p e_0+s e_1, C e_1=r e_0+t e_1. Then
```
(C_1-C_2)T=(a s+b(t-p))(e_1 e_0 e_0-e_0 e_1 e_0)
            +b s(e_1 e_0 e_1-e_0 e_1 e_1).
```
A nonzero solution implies s=0 and hence the unique B-eigenline is also a C-eigenline. This calculation includes characteristic two.

Because B bar(B)=C bar(C)=I, q-Frobenius permutes their eigenline sets (conjugation sends each matrix to its inverse). It therefore permutes the shared eigenlines. A unique shared eigenline is F-rational, as is either of two shared eigenlines fixed individually by Frobenius. The primal annihilator of such an F-rational dual eigenline is invariant under tau_i for all i: it is stable under bar, H_2 and H_3. By one-dimensional semilinear descent it represents a point of each coefficient F-subline. Section 1 rules this out. This also excludes every nonzero solution in the Jordan case.

We conclude that dim W is either zero or two. In the latter case the two shared eigenlines are interchanged by q-Frobenius, so they lie in PG(1,L). Their primal annihilators likewise form a conjugate pair. Use a basis e,bar(e) of these two directions and projective coordinate z as ratio of its two coefficients. Then tau_1 acts as z->1/bar(z), and the other tau_i as z->eta_i/bar(z), since H_i preserve the two directions and tau_i²=1 implies eta_i in F*. The fixed point sets are the norm circles N(z)=eta_i; none contains 0 or infinity. Distinct scalar classes require distinct eta_i. Conversely such circles yield the same two shared eigenlines and dim W=2 (for compatible triples). The F-rank is 8-dim W, proving the theorem.

For q=4,m=10 any ratio outside L has L-degree five, so the degree assumption holds. The previous rank-six reduction gives a common L-orbit for all three ratios unless a pencil belongs to L, already excluded in degree ten. This turns the census below into an exclusion of all rank-six triples.

## 4. Complete common-L-orbit census (q=4,m=10)

Source: [commonL10_agent25.cpp](../sims/commonL10_agent25.cpp), depending on the exact field and scalar-class tables of [quadratic10_agent25.cpp](../sims/quadratic10_agent25.cpp). Compile with g++ -O3 -std=c++17 and run four shards ./commonL10 0 4 through ./commonL10 3 4. Inventory only: ./commonL10 -1. No random choices. The field table is GF(4^10), and L is embedded by a root of z²+z+w=0 where w²+w+1=0. Coefficients in L use a+4b for a+bz, with a,b in GF(4); linear polynomial codes pack the constant and X-coefficients in two four-bit digits.

Every triple in one L-Möbius orbit has scalar representatives among the F-sublines of L² evaluated at alpha outside L. Enumerate all coefficient pairs spanning L² and canonicalize their F-spans modulo L*. There are 68 sublines. Fix A=PG(1,F) by an L-projectivity; the two other distinct sublines give 2211 unordered pairs. Of these 795 have a common point with A and are excluded by Section 1. The other 1416 pairs split into nine orbits, under variable PGL(2,L) (4080 elements), permutation of pencils, and coefficient squaring. All orbits are constructed explicitly, disjointly and exhaustively; the code checks coverage. The representative and count table follows. The code reports polynomial product ranks independently of the rank theorem.

| Orbit | B coefficient basis codes | C codes | Fixed-first triple count | Rank | Semilinear generator orbits | Generic carrier visits | Exceptional visits |
|---:|---|---|---:|---:|---:|---:|---:|
|0|1,20|16,65|90|8|26268|13985055|0|
|1|1,20|16,66|180|8|52530|28039557|0|
|2|1,20|16,72|180|8|52482|28076253|0|
|3|1,20|16,73|360|8|104958|55917061|0|
|4|1,64|17,72|60|8|17544|9429131|0|
|5|1,64|17,73|180|8|52482|28011291|0|
|6|1,64|17,75|180|8|52530|28013266|0|
|7|1,64|20,73|180|8|52530|27972199|0|
|8|20,71|21,67|6|6|1764|8369130|53728|
|Total|||1416||413088|227812943|53728|

For each coefficient triple cp, let G_j be the set of projectivities sending cp to its coefficientwise 2^j-th power, as unordered L-scalar classes. Replacing a generator alpha by g(alpha^(2^j)), for g in G_j and 0<=j<20, is an equivalence of evaluated unordered triples: homogeneous substitution clears a common nonzero denominator in each pencil, then the field automorphism squares all coefficients and alpha together. The code computes these projectivities explicitly, partitions every element of K-L by these equivalences, verifies all orbit elements previously unseen and every chosen representative minimal, and asserts full coverage. Thus all 413088 generators in the table are actual representatives; no irreducible polynomial or ratio class is sampled.

For each generator normalize the three pencils to A=<1,a>, B=<1,b>, C=<1,c>. The following carrier enumeration is exhaustive:
* A and tB meet exactly at the 25 projective scalar ratios t=x/y for nonzero x in A,y in B, modulo F*. Distinct pencil classes guarantee all 25 distinct. Here W_0=A+tB is a three-space. If it contains a scalar copy of C, no fourth pencil can extend the compatible triple. Otherwise every four-space containing W_0 and a scalar copy of C is W_0+F(w r), with w one of 21 projective points of W_0 and r one of five normalized slopes c,1/c,1/(c+1),1/(c+w),1/(c+w+1) (here w in the slope list denotes the fixed element of GF(4)-GF(2), not the point of W_0). The copy of C must meet W_0 in a line, and these choices exhaust it.
* At every other t the carrier A+tB has dimension four. It contains a scalar copy of C exactly when t lies among the projective quotients of nonzero elements of A+cA by nonzero elements of B+cB. Indeed c(x+t y)=x'+t y' gives t=(x'-cx)/(cy-y'); neither numerator nor denominator can vanish in a nontrivial relation because C is not scalar-equivalent to A or B. Conversely such a quotient gives the required nonzero copy by directness of A+tB. Each product space has dimension four by pair-class distinctness, so its 85 projective points give the entire quotient set by 85² pairs.
* For every visited carrier, all its 357 two-spaces are enumerated by coefficient echelon representatives; their ratio classes mark every possible fourth pencil excluded by that carrier. The three repeated classes and the already excluded quadratic class are marked initially. Early termination occurs only after every class has been marked.

The four shards respectively processed 103275, 103275, 103269, 103269 generator representatives and returned zero survivors in all nine orbits. All 413088 representatives completed; 227812943 generic and 53728 exceptional four-space visits. There were no prematurely bad triples in these nine types. This proves the claimed finite exclusion, with the exact analytic coverage reduction above. It is not end-to-end Lean-formalized. The unrestricted degree-ten question remains open.
