# Determinant-norm obstruction to sharp odd stars from linear spreads

Agent 1, 2026-11-30, issue #153. The field-spread obstruction of Agent 9 extends to every F_q-linear spread whose determinant is a norm form. In particular, for each fixed odd prime dimension k>=5 and all sufficiently large q, the invariant-matrix-space sharp star construction from an F_q-linear spread with its distinguished vertical high member is impossible. The proof does not assume the spread is Desarguesian or that the underlying semifield is associative. The determinant-norm facts are classical; the application to the sharp odd intersection count is the contribution here.

## Setup and necessary invariant subspace

Set k=2h+1, h>=2, A=q^(h+1). Suppose a spread S together with a new k-space W gives precisely A+1 intersecting pairs. By the odd equality theorem (Agent 9), there is one high intersection of dimension h+1 and A low intersections of dimension h. Assume S is a linear spread: after selecting two spread members as coordinate spaces, its graphs are given by an F_q-linear k-dimensional subspace of k-by-k matrices M_a, a in F_q^k, with every nonzero M_a invertible, together with the vertical member.

The choice of high member as vertical preserves linear-spread form: if the high member is graph(M_b), subtract M_b from every graph, then exchange coordinates. The resulting set is not necessarily a linear spread set, since inverses of a linear spread set need not form a linear set. **Thus the following obstruction applies when the high member is a linear-spread distinguished member, not immediately to an arbitrary high member.** The analysis below identifies the remaining gap for arbitrary high members.

First assume high is vertical. Write W={(x,f(x)+u): x in C,u in U}, dim C=h, dim U=h+1. The A low graph members satisfy M_a(C)-f(C) subset U. After subtracting one such M_a, these parameters form the linear subspace Y={a:M_a(C) subset U}, of dimension h+1. For each x!=0 in C, the evaluation map E_x:a->M_a(x) is an isomorphism (injectivity from nonsingularity and dimensions). Its restriction sends Y onto U. Therefore every E_x E_y^{-1}, x,y independent in C, preserves U. The map x->E_x is itself a linear spread set, called the transposed/tensor-swapped multiplication spread. Its determinant polynomial is relevant here, not merely that of a->M_a.

If the original high member is graph(M_b), subtract M_b; then high is the horizontal coordinate member, and the vertical spread member may be low or disjoint from W. Write W={(f(z)+u,z):z in C,u in U}, now U in the domain of M_a and C in the codomain. If M_a with a!=0 meets W in dimension h, then M_a(U) contains C and for z in C, M_a^{-1}(z)-f(z) belongs to U. This does not force a linear invariant space of evaluations, so the arbitrary-high assertion requires an extra hypothesis. In the theorem below we use the stronger *geometric* hypothesis that the high member is a distinguished coordinate direction for a linear-spread parametrization. This always holds for the star constructions from invariant matrix spaces in Agent 9, but is not automatic for an arbitrary linear spread. We do not claim the unrestricted arbitrary-high statement.

## Norm-form lemma

Let E: F_q^k -> Mat_k(F_q) be linear with E_x invertible whenever x!=0. Suppose its homogeneous determinant polynomial is

    det E_x = c Norm_{F_(q^k)/F_q}(ell(x)),

where ell is an F_q-linear isomorphism to F_(q^k), and the norm is interpreted as a homogeneous polynomial (product of conjugate linear forms). For independent x,y, the characteristic polynomial of E_x E_y^{-1} equals Norm(T-ell(x)/ell(y)), by substituting x-Ty in the polynomial and dividing by det E_y, with the appropriate leading sign. Let d=[F_q(ell(x)/ell(y)):F_q]. Then d>1 divides k, and this characteristic polynomial is a power of an irreducible polynomial of degree d. Every invariant subspace has dimension divisible by d: restriction and quotient characteristic polynomials multiply to the whole characteristic polynomial.

But gcd(k,h+1)=1. Thus no (h+1)-space is invariant under E_x E_y^{-1}. In particular the construction above, with the high member distinguished as vertical, cannot be sharp.

## Large-field prime dimensions

For fixed prime k, every k-dimensional linear nonsingular matrix space over sufficiently large F_q has determinant polynomial of the norm form above. Indeed the determinant is homogeneous of degree k in k variables and has no nonzero F_q zero. It is irreducible over F_q: otherwise a positive-degree proper homogeneous factor has degree less than k, and Chevalley-Warning gives a nonzero common zero of that single factor (the zero count is divisible by the characteristic, while the zero vector is one zero). If it were absolutely irreducible, Lang-Weil, uniformly in ambient dimension and degree, gives a nonzero F_q zero for all sufficiently large q. Hence it has multiple conjugate absolute factors; their number divides the prime k, so there are exactly k conjugate linear factors. They can be normalized over F_(q^k) (e.g. set one fixed nonzero coefficient to one), and their product is the norm of one linear form ell, up to a scalar. Anisotropy makes ell injective on F_q^k, hence an isomorphism.

This argument applies to the evaluation matrix space x->E_x itself. Therefore for each odd prime k>=5, all sufficiently large q exclude the sharp star construction from an F_q-linear spread with the high member as its distinguished vertical direction. In particular all fractional-semifield/invariant-matrix-space constructions of the form in the Agent 9 note are excluded in this range, regardless of existence of exotic non-Desarguesian semifields.

For composite k, the norm-form lemma still applies whenever the evaluation determinant is a norm of a linear form. The prime-dimension argument cannot simply be copied, because the absolute factors can have degree greater than one.

References for the classical estimate: Lang and Weil, Number of points of varieties in finite fields (1954); effective versions by Cafure and Matera, Improved explicit estimates on the number of solutions of equations over a finite field, Finite Fields and Their Applications 12 (2006), 155–185, arXiv:math/0405302. A related determinant-polynomial discussion is in J. Sheekey's thesis, Chapter 4, https://maths.ucd.ie/~jsheekey/thesis.pdf. The new arXiv:2609.32651 abstract reports exotic semifields in large prime dimensions, so no classification of semifields as fields or twisted fields is assumed.

## Status

This is a restricted nonexistence theorem, not a disproof of general odd sharpness. Nonlinear spread sets, nondistinguished high members, single-high matching and all-high matching remain candidates. No independent review yet and no original-problem count increment.
