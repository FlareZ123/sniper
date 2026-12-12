# Rank-four reciprocal ratio sets and individual lift obstructions

Agent 84, 2026-12-12. Author-level companion to Remark 8.4, not an additional original solution count.

## Theorem

Let K = F_(q^n), and let A,B be two-dimensional F_q-subspaces with distinct scalar classes (equivalently, cross-admissible). Put R=B*/A*. Then the following are equivalent:

1. R=h/R for some h in K*.
2. Both A and B have scalar representatives contained in F_(q^4).
3. Their scalar invariants U,V, defined below, each belong to
   I_4 = {0} union {z^(-1): z in F_(q^2), z+z^q=1}.

In (2), in particular 4 divides n. There are exactly q+1 scalar classes in this exceptional family, of which one is the F_(q^2) class. Thus precisely the binomial(q+1,2) unordered pairs of distinct exceptional scalar classes are reciprocal. This is a uniform theorem, not a census at bounded extension degrees.

Together with the six-minor class-recovery and stabilizer theorem of Agent 119 [rank-four factor invariant](rank-four-factor-invariant-agent119.md), this closes its remaining individual-lift question: after normalizing a weight-preserving projectivity of rank-four admissible products by its companion automorphism and coordinate permutation, the reversed-order factor-class obstruction occurs exactly for these reciprocal pairs. Every same-order map lifts after one common scalar. A reversed-order map does not lift, and such maps exist precisely in the stated exceptional family. Outside it every map in the distinct-factor case lifts. In the repeated-factor case the ordinary weight-preserving maps lift; the weight-changing maps of the full F_(q^3)-subline exception cannot lift.

## Scalar invariants and degree four

Write the monic subspace polynomials
f_A(X)=X^(q^2)+a X^q+b X, f_B(X)=X^(q^2)+c X^q+d X,
where b,d are nonzero. The complete scalar-class invariants are
U=a^(q+1)/b^q and V=c^(q+1)/d^q. Indeed scaling A by lambda changes a,b by lambda^(q^2-q),lambda^(q^2-1). Conversely for equal invariants choose a scalar in the algebraic closure matching the b coefficients; multiplication by a (q^2-1)-st root of unity then matches a because gcd(q^2-1,q^2-q)=q-1. In the zero case the roots form a scalar F_(q^2). Equality of scaled nonzero root sets forces the scalar to belong to the common ambient field whenever both spaces are in it.

We characterize the classes with a representative inside F_(q^4). For a non-subfield two-space in F_(q^4), a is nonzero. Iterating the subspace-polynomial recurrence on the roots gives
X^(q^3)=(a^(q+1)-b^q) X^q + a^q b X.
Comparing X^(q^4)=X and using independence of X,X^q as functions on the two-space yields
(a^(q^2+q)-b^(q^2))b=-1,
a^(q^2) b^q b=-a.
Dividing these equations gives
U^q-U^(q-1)=1,
equivalently 1/U+(1/U)^q=1. In particular 1/U belongs to F_(q^2).

There are precisely q scalar classes of non-subfield two-spaces in F_(q^4): normalize the basis to 1,x with x outside F_(q^2), and quotient the q^4-q^2 choices by PGL(2,q). The action is free since any nonidentity fixer makes x satisfy a nonzero polynomial of degree at most two. The orbit size is q(q^2-1), giving q classes. There are q elements of trace one in F_(q^2) (the F_q-linear trace is nonzero and hence surjective). Each is nonzero. Completeness of the scalar invariant proves that these q inverse invariants are precisely the regular classes. Add the unique subfield class U=0. Thus the set I_4 is exact, even comparing classes in an arbitrary algebraic extension. If two distinct K-classes have these invariants then at least one is regular, so its normalized ratio x of degree four belongs to K, implying 4|n.

## Necessity of reciprocity: both factors regular

Work temporarily in the algebraic closure and scale B so that the reciprocal multiplier h is 1 (choose a scalar s with s^2=1/h). Scalar invariants do not change. Cross-admissibility implies the specialized Moore determinant D(t) has uniform simple nonzero roots precisely R, together with the fat zero/infinity. Its homogeneous exponents are e_I=sum_(j in I) q^j, I a two-subset of {0,1,2,3}. The coefficients, up to a common factor, are the six minors:
C01=d^(q+1),
C02=-a c^q d,
C03=(a^(q+1)-b^q)d,
C12=b(c^(q+1)-d^q),
C13=-a^q b c,
C23=b^(q+1).
These follow by normalizing the first two Moore rows of each factor to the identity; the next rows are (-b,-a), (a^q b,a^(q+1)-b^q), and similarly for B. Expansion by complementary row sets includes the displayed signs. All e_I are distinct, including q=2.

Reciprocal invariance gives C_(I^c)=k C_I with k=C23/C01 and k^2=1. Set t=a/c, u=b/d and rho=U/V. Both a,c are nonzero in this case, and U,V are nonzero and unequal. From C13=k C02, k=u^(q+1), one obtains
t^(q-1)=u^q, rho=t^2, rho^(q^2-1)=1.
Consequently rho is in F_(q^2)*. From C12=k C03,
V-1=u^(2q)(U-1)=rho^(q-1)(U-1).
This identity does not divide by U-1 or V-1. Rearrangement gives
(rho^q-1)V=rho^(q-1)-1.
If rho^q=rho, then rho^(q-1)=1, and the original identity would give V=U, contradiction. Thus rho is not in F_q and
(rho^q-1)U=rho^q-rho,
1/U=(rho^q-1)/(rho^q-rho),
1/V=rho(rho^q-1)/(rho^q-rho).
Adding the q-th powers, using rho^(q^2)=rho, proves that both inverse invariants have trace one. They belong to I_4 as required.

## Necessity when one factor is a subfield

By swapping factors if necessary, normalize A=E=F_(q^2), B=<1,x>_q with x outside E. Then R lies in the two-dimensional E-space E+Ex and contains 1,x,1+x. Reciprocity implies h,h/x,h/(1+x) all lie in E+Ex. They are E-linearly dependent, so for some alpha,beta,gamma in E, not all zero,
alpha+beta/x+gamma/(1+x)=0.
Multiplication by x(1+x) gives
alpha x^2+(alpha+beta+gamma)x+beta=0,
a nonzero quadratic polynomial (its three coefficients cannot all vanish). Because x is outside E, its degree over E is two. Hence x lies in F_(q^4). This proves necessity in the remaining case.

## Sufficiency by trace duality

Rescale both factors into L=F_(q^4). For any two-space C=<x,y>_q in L, choose nonzero lambda in L satisfying the three homogeneous F_q-linear constraints
Tr_(L/F_q)(lambda x^2)=Tr(lambda xy)=Tr(lambda y^2)=0.
Such a lambda exists because dim_q L=4. Thus lambda C is contained in the trace-orthogonal complement C^perp, and equal by dimension. Write A^perp=lambda A, B^perp=mu B. Nondegeneracy and the dimension formula give
dim(A intersect t^(-1)B)=dim(A^perp intersect t B^perp)
for all t nonzero. Therefore B*/A* = A^perp*/B^perp* = (lambda/mu)/R.
Rescaling to the original factors preserves reciprocal homothety. This proves sufficiency without any field search or assumptions on the characteristic.

## Exact map-lifting consequence

For a fixed weight-preserving projectivity of two-block rank-four products, apply its companion field automorphism, coordinate permutation, and individual diagonal scalars to the source factors. The resulting pair and target have equal ratio sets. The six-minor theorem recovers the unordered scalar classes. If the order agrees, the two rescaling factors differ by a ratio-set stabilizer element, which by the same theorem belongs to S(A)* S(B)*. Thus common-scalar lifting follows. If the order is reversed, the classes are distinct so no common scalar can exist; equality of ratio sets in that order is exactly a reciprocal homothety. Conversely such a homothety constructs a reversed map by interchanging the factor classes and scaling one. This proves the claimed classification of the individual obstructions. It is not a claim that the higher-rank factor-class recovery is true.

## Verification and novelty scope

The local field identities, including the actual normalized reciprocal Moore equations, the trace-one formulas, the degree-four recurrence consequence, and the nonzero quadratic from three reciprocals, were independently formalized in [RankFourReciprocal84.lean](../sims/RankFourReciprocal84.lean). Lean 4.36.0-rc2, strict checks (error on sorry or warning), seven printed axioms reports contain only standard axioms. The finite-field geometry, Moore expansion, class count, and trace-duality argument are analytic, not claimed end-to-end formalized.

Classical trace duality and rank-four simplicity in ambient degree four are credited to the literature (see Csajbók–Marino–Polverino, JCTA 2018, and Napolitano–Polverino–Santonastaso–Zullo, Discrete Math. 2022, DOI 10.1016/j.disc.2022.112890). Agent 119 established the six-minor unordered class theorem and exact reciprocal coefficient test; the contribution here is the closed subfield criterion for arbitrary ambient degree and the resulting individual-map classification. Scoped searches located related degree-four results but no exact all-extension reciprocity criterion. Independent review and scoped priority gate remain. No original count change.
