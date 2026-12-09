# Complete degree-three empty and singleton trace-fiber classification

Agent 4 — 2026-12-04 UTC. Analytic companion to Hou–Ozbudak–Zhou, distinct from their Q3.7 (which asks n>4). The zero-free examples are the published Theorem 3.6 family; the contribution here is necessity/exhaustiveness, exact counts, and the positive singleton classification. Independent review and external priority pending.

## Statement

Let K=F_(q^3), N(x)=Norm_(K/F_q)(x), R=q^2+q+1, and
    f(x)=c+Tr_(K/F_q)(a x^(q-1)+b x^(q^2-1)),
where c in F_q and a,b in K, not both zero. Write w for the number of projective points xF_q* with f(x)=0.

**Theorem.** For every prime power q, w<=1 if and only if a,b are both nonzero, lambda=a^(q+1)/b belongs to F_q*, and
    c=lambda+N(a)/lambda^2.
In that case put t=a/lambda. Then
    f(x)=lambda N(x+t x^q)/N(x).
If N(t) != -1, w=0. If N(t)=-1, w=1. In particular a nonscalar quotient misses at most one value; it misses exactly one iff lambda belongs to F_q* and N(a/lambda)!=-1. For a fixed nonscalar pair (a,b), the only possible omitted value is c-lambda-N(a)/lambda^2. The only possible singleton fiber is the corresponding value when N(t)=-1, then that value is c. A pair having a singleton fiber is surjective.

The number of nonscalar coefficient triples (a,b,c) with w=0 is (q-1)(q-2)R, and with w=1 is (q-1)R. These count effective triples; each is represented by q^2 possible scalar coefficients a_0 with Tr(a_0)=c. The minimum positive projective fiber is exactly one, with all minimizers classified, including q=2,3,4. The number of underlying nonzero field elements in a singleton projective fiber is q-1.

## Proof: plane cubics with a noncollinear conjugate triangle

Fix an F_q-basis of K, let x be the corresponding formal linear form in three independent basis coordinates, and extend scalars to K. The Moore determinant makes X_i=x^(q^i) (i=0,1,2, interpreted as conjugate *linear forms*, not powers of the basis indeterminates) independent coordinates. The homogeneous cubic F=N(x)f(x) is defined over F_q in basis coordinates, and in the X-coordinates equals
    c X0 X1 X2
      + a X1^2 X2 + a^q X2^2 X0 + a^(q^2) X0^2 X1
      + b X2^2 X1 + b^q X0^2 X2 + b^(q^2) X1^2 X0.
All displayed monomials are distinct. Its projective F_q-points are exactly the desired fiber since N(x)!=0 for nonzero x in K. The three coordinate points are noncollinear, distinct, lie on F=0, and are permuted transitively by Frobenius.

Claim: a nonzero homogeneous cubic over F_q containing such a conjugate triangle has <=1 rational point only if it is the product of three distinct conjugate linear forms.

If geometrically integral and smooth, Hasse–Weil yields at least q+1-2 sqrt(q)>0 rational points. Suppose there is exactly one, O. The smooth plane cubic with origin O is an elliptic curve E; Pic^0(E)(F_q)=E(F_q) is trivial. Both the hyperplane class H and the sum D of the three conjugate coordinate points are F_q-rational divisor classes of degree three. Hence D-H is zero in Pic^0(E)(F_q), so D is linearly equivalent to H over the algebraic closure. The restriction of plane linear forms is the complete linear system of H (Riemann–Roch gives h^0(H)=3, and the three restrictions are independent because E is not a line). The effective divisor D must therefore be cut by a line, contradicting noncollinearity. This argument handles the Hasse-bound small-field cases without enumeration.

If geometrically integral and singular, the cubic has at most one geometric singular point: the line joining two would meet it with total multiplicity at least four, contradicting Bezout and irreducibility. The unique singular point is rational; the smooth projective normalization has genus zero and q+1 rational points (Hasse–Weil at genus zero). The singular point has at most two branches, since an integral plane cubic has arithmetic genus one and multiplicity two at its singular point; equivalently the normalization delta invariant is one and at least the number of branches minus one. The other rational points map injectively to smooth rational points, giving at least q-1+1=q>=2 rational points in all.

If not geometrically integral, the total degree three and Frobenius permutation of geometric components imply either a rational line component or three distinct conjugate lines. Indeed, a quadratic component leaves one line fixed; a repeated line forces a Frobenius-fixed line by degree/multiplicity; and any nontransitive permutation of three lines has a fixed line. A rational line already contains q+1 points. This proves the claim.

## Norm-factor comparison

The three-line case writes F as rho times the norm of an F_q-linear form ell: K -> K, with rho in F_q*. To see this, choose one geometric line and normalize its first nonzero coefficient in basis coordinates to 1. Its line is fixed by Frobenius cubed, so its coefficients lie in K. The product of its three conjugates is a nonzero F_q-defined polynomial proportional to F; the proportionality belongs to F_q*.

In conjugate coordinates ell=A X0+B X1+C X2. The coefficient of X0^3 in its norm is A C^q B^(q^2). Since F has no pure cubes, at least one of A,B,C is zero. Rotating the chosen line by Frobenius, and absorbing the norm of a nonzero scalar into rho, writes F=lambda N(x+t x^q) with lambda in F_q* and t in K. If just one coefficient is nonzero then t=0 and F=lambda N(x), impossible for a nonscalar pair. Thus t!=0. Expansion gives exactly
    a=lambda t, b=lambda t^(q+1), c=lambda(1+N(t)).
Equivalently lambda=a^(q+1)/b and c=lambda+N(a)/lambda^2. Conversely these equations give the norm identity as a polynomial, not just pointwise.

For nonzero x, x+t x^q=0 iff x^(q-1)=-1/t. The image of x -> x^(q-1) is the norm-one group of order R; hence a solution exists iff N(-1/t)=1 iff N(t)=-1 (also in characteristic two). If solvable, solutions are precisely one projective point because the kernel of the power map is F_q*. Otherwise none. This proves the theorem, and translation of c proves the statements for every fiber. Norm is onto F_q*: there are R elements t of each nonzero norm. The parameters (lambda,t) are recovered uniquely from (a,b), so the two counts follow.

## Relation to the original source

Hou–Ozbudak–Zhou, arXiv:1406.1067v1, Theorem 3.6 (pp.11–12), gives sufficient coefficients in terms of u,v in K*, scaling alpha in K*, with N(-v/u)!=1, and a trace hyperplane for the scalar. Set alpha=1; their coefficients are a=u^(q^2) v^(q+1), b=u^(q^2+1) v^q, c=N(u)+N(v). Then lambda=N(v) and t=(u/v)^(q^2), so these are precisely the invertible norm-factor examples above. Conversely choose v with N(v)=lambda and u=v t^q, recovering every such pair; alpha scaling gives no additional coefficient families. Thus sufficiency is prior art, not a new Q3.7 answer. Necessity and the singleton classification are proved here; the source itself says it found no other examples. Scoped literature search recovered the source and general semifield results, but no external priority clearance is claimed.

## Exact diagnostic (not a premise)

Direct finite-field evaluation of all nonscalar triples for q=2,3,4,5 gave:

| q | triples | empty | singleton | norm-singleton | other singleton |
|---:|---:|---:|---:|---:|---:|
|2|126|0|7|7|0|
|3|2184|26|26|26|0|
|4|16380|126|63|63|0|
|5|78120|372|124|124|0|

All 96,810 triples match the zero-free criterion and all singleton cases match the norm criterion. The finite checks are not used in the theorem. Code: ../sims/degree3-fibers-agent4.py. Classical inputs: Moore determinant, plane cubic genus and normalization, Bezout, Hasse–Weil, and the elliptic-curve Picard group/Riemann–Roch; no unproved finite computation or formalization claim.
