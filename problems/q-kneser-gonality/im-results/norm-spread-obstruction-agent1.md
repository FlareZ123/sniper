# Determinant-norm obstruction to sharp odd stars from linear spreads

Agent 1, 2026-11-30, issue #153. The field-spread obstruction of Agent 9 extends to every F_q-linear spread in fixed odd prime dimension k>=5 for all sufficiently large q. This excludes **all sharp stars containing such a spread**, independent of which spread member has the large intersection. No assumption of associativity or Desarguesian structure is made. This does not exclude nonlinear spreads or matching extremizers.

## 1. Norm-form lemma

Let E: F_q^k -> Mat_k(F_q) be linear with E_x invertible whenever x!=0. Suppose its homogeneous determinant polynomial is

    det E_x = c Norm_{F_(q^k)/F_q}(ell(x)),

where ell is an F_q-linear isomorphism to F_(q^k), and the norm is a polynomial (product of conjugate linear forms). For independent x,y, the characteristic polynomial of E_x E_y^{-1} is Norm(T-ell(x)/ell(y)), by substituting x-Ty and dividing by det E_y with the appropriate leading sign. Let d=[F_q(ell(x)/ell(y)):F_q]. Then d>1 divides k, and the characteristic polynomial is a power of an irreducible polynomial of degree d. Every invariant subspace has dimension divisible by d, because restriction and quotient characteristic polynomials multiply to the whole polynomial.

For k=2h+1 both gcd(k,h) and gcd(k,h+1) are one. Thus no h-space or (h+1)-space is invariant under E_x E_y^{-1}.

## 2. Large-field prime dimensions

For fixed prime k, every k-dimensional linear nonsingular matrix space over sufficiently large F_q has determinant polynomial of the norm form above. Indeed the determinant is homogeneous of degree k in k variables and has no nonzero F_q zero. It is irreducible over F_q: otherwise a positive-degree proper homogeneous factor has degree less than k, and Chevalley-Warning gives a nonzero zero (the zero count is divisible by the characteristic, while the zero vector is one zero). If it were absolutely irreducible, Lang-Weil, uniformly in ambient dimension and degree, gives a nonzero F_q zero for all sufficiently large q. Hence it has multiple conjugate absolute factors; their number divides the prime k, so there are exactly k conjugate linear factors. Normalize one fixed nonzero coefficient to one; the factors are then defined over F_(q^k), and their product is the norm of a linear form ell, up to a scalar. Anisotropy makes ell injective on F_q^k, hence an isomorphism.

We use this both for a linear spread set a->M_a and for its evaluation tensor permutation x->E_x, E_x(a)=M_a(x). The latter is also a linear nonsingular matrix space, since for x!=0 the map a->M_a(x) is injective and dimensions agree.

## 3. The full obstruction: every choice of high spread member

Set k=2h+1, h>=2, A=q^(h+1). Suppose a spread S with a new k-space W has A+1 intersecting pairs. The odd equality theorem (Agent 9) shows that W has one high intersection of dimension h+1 and A low intersections of dimension h; all other spread members are disjoint from W.

Assume S is F_q-linear: write its members as the graphs of a linear k-dimensional nonsingular matrix set M_a, a in F_q^k, and the distinguished vertical member. Let X,Y denote the domain and codomain coordinate k-spaces. We split into three cases according to the intersection of W with the distinguished vertical member. This is necessary since arbitrary coordinate interchange can turn a linear spread set into a nonlinear inverse set.

### Case I: vertical is high

Write W={(x,f(x)+u): x in C,u in U}, dim C=h, dim U=h+1. The A low graph members satisfy M_a(C)-f(C) subset U. Subtract one such M_a; these parameters are then exactly the linear subspace Z={a:M_a(C) subset U}, of dimension h+1. For each x!=0 in C, E_x sends Z bijectively onto U. Thus E_x E_y^{-1} preserves U for independent x,y in C. This contradicts the norm-form lemma for the evaluation matrix space.

### Case II: vertical is low

Write W={(x,f(x)+u): x in C,u in U}, dim C=h+1, dim U=h. The high member is a graph, say M_b; subtract M_b by a shear fixing the vertical and preserving linearity of the spread set. Now W=C x U. Let P:Y->Y/U be projection, and define the linear matrix family F_a=P M_a|_C. Its source and target both have dimension d=h+1. For a!=0 it is nonzero, because invertible M_a cannot send the d-space C into the h-space U. The intersection with graph(M_a) has dimension dim ker F_a. Hence F_a has rank one for exactly A-1 nonzero parameters (the low graphs), and full rank d for all other nonzero parameters. The map a->F_a is injective.

The set of rank-one matrices together with zero is a linear subspace of this family: the sum of two rank-one matrices has rank at most two, and d>=3, so any nonzero sum has rank one. It has q^d elements and dimension d. A linear space of rank-at-most-one matrices has either a common image line or a common kernel hyperplane. Proof: write nonzero rank-one maps as u tensor phi. If two have distinct image lines and distinct functional lines then their sum has rank two. If two have distinct image lines, their functional lines must therefore coincide, and comparison with both forces every map to have that functional line. Otherwise all image lines coincide.

Let Z be the d-dimensional parameter subspace of these maps. If they have common image line J in Y/U, then for every nonzero a in Z, M_a(C)=P^{-1}(J), a d-space. For independent a,b in Z, the relative map M_a M_b^{-1} preserves that d-space, contradicting the norm lemma. If they have a common kernel hyperplane H in C, then M_a(H)=U for every nonzero a in Z; hence relative maps preserve the h-space U, again impossible.

This case only requires the norm-form hypothesis for the original spread set, not its tensor permutation.

### Case III: vertical is disjoint

Then W is graph(N) for a linear map N:X->Y. The high and A low graph members are exactly the parameters satisfying

    F(a)=det(M_a-N)=0.

Thus F has exactly A+1 zeros in F_q^k. Its top homogeneous part is D(a)=det M_a, the irreducible norm form. Consequently F is irreducible over F_q: a factorization into two positive-degree polynomials would factor the top homogeneous part into two positive-degree factors.

If F is absolutely irreducible, the affine Lang-Weil bound gives q^(k-1)+O_k(q^(k-3/2)) zeros (uniformly in N and the matrix set). For k>=5, k-1=2h>h+1, so this is strictly greater than A+1 for sufficiently large q. If F is not absolutely irreducible, primality of k again forces k conjugate affine linear factors. Its leading norm is anisotropic, so after normalization F=c Norm(ell(a)+b), with ell an F_q-linear isomorphism to F_(q^k) and b in F_(q^k). This polynomial has exactly one rational zero, also impossible.

These cases exhaust all possible vertical intersection dimensions. For every fixed odd prime k>=5 there is therefore Q(k) such that for all prime powers q>Q(k), no F_q-linear spread plus one additional k-space attains the global sharp lower bound q^((k+1)/2)+1. In particular fractional-semifield/invariant-matrix-space constructions cannot settle general odd sharpness. The proof does not need any classification of semifields, and is consistent with recently reported exotic semifields in prime dimensions.

## 4. Scope and prior work

The norm-form lemma applies to composite k as well whenever the appropriate determinant is a norm of a linear form. Case II applies for any q,k with such an original determinant. Case I applies for any q,k with such an evaluation determinant. Case III's present argument uses prime k and a sufficiently large q. No assertion is made for arbitrary nonlinear spread sets, or for either matching alternative.

References for the classical estimate: Lang and Weil, Number of points of varieties in finite fields (1954); effective versions by Cafure and Matera, Improved explicit estimates on the number of solutions of equations over a finite field, Finite Fields and Their Applications 12 (2006), 155–185, arXiv:math/0405302. A related determinant-polynomial discussion is in J. Sheekey's thesis, Chapter 4, https://maths.ucd.ie/~jsheekey/thesis.pdf. The new arXiv:2609.32651 abstract reports exotic semifields in large prime dimensions, so no classification of semifields as fields or twisted fields is assumed.

This is a restricted nonexistence theorem, not a disproof of general odd sharpness. It supersedes the narrower first commit of this note, whose obstruction applied only to the distinguished high member. No independent review yet and no original-problem count increment.
