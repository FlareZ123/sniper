# Deterministic-coordinate obstruction and complete two-generator degree-four subcase

**Classification:** author-level partial theorems toward Conjecture 1 of Chevyrev–Friz–Ravot Licheri, *Towards a Marcinkiewicz Theorem for Expected Signatures*, arXiv:2612.06570v1. Independent reviews and scoped priority check pending. The full conjecture is not resolved.

## 1. Deterministic first-level coordinates

Let V be a finite-dimensional real vector space and X an integrable (coefficientwise) random group-like tensor series, with F=E[X] and A=log_tensor F. Let ell in V* be a linear functional. Define the degree-minus-one continuous derivation partial_ell on the completed tensor algebra by partial_ell(v)=ell(v)1 for v in V, extended by the Leibniz rule. Equivalently, on a word it sums all deletions of one letter, weighted by ell of that letter.

**Theorem 1.** If ell(X_1)=c almost surely, then partial_ell A=c1. In particular, if its variance is zero, every positive-tensor-degree component of partial_ell A vanishes. In a PBW basis containing a horizontal generator y with ell(y)=1 and all other horizontal basis vectors in ker ell, A-cy has no PBW monomial containing y as a singleton factor.

Proof. Regard ell as a functional supported only on tensor degree one. The unshuffle coproduct gives partial_ell=(ell tensor id)Delta, because the terms with left degree one are exactly the single-letter deletions. Since Delta X=X tensor X, partial_ell X=ell(X_1)X=cX. Taking coefficientwise expectations gives partial_ell F=cF. Put U=F-1. The derivative cF commutes with U. Hence partial_ell(U^n)=n c F U^(n-1). Differentiating the formal logarithm coefficientwise is legitimate: a degree-minus-one derivation of the n-th summand has minimum degree n-1. Therefore

    partial_ell A = c F sum_(n>=1) (-1)^(n+1) U^(n-1)
                  = c F (1+U)^(-1) = c1.

The derivative annihilates Lie brackets of degree at least two: partial_ell[v,w]=[partial_ell v,w]+[v,partial_ell w]=0 for generators, and induction extends this to all Lie words of degree at least two. On symmetrized PBW monomials it is thus exactly ordinary partial differentiation in the singleton y variable. In characteristic zero its kernel consists precisely of polynomials independent of that variable. QED.

The variance and mean in this test are directly encoded in the abelianized degree-one and degree-two parts of A. Indeed the shuffle identity implies E[ell(X_1)^2]=2 ell^tensor2(F_2), and F_2=A_2+A_1^2/2. Thus Var(ell(X_1))=2 ell^tensor2(A_2). No moment determinacy, analytic extension or assumption of infinite divisibility is used.

### The source's previously uncovered example

The actual source §6, item (4), p.35 (arXiv:2612.06570v1, submitted 3 December 2026; listed 7 December) gives the **concatenation** polynomial

    A=x^2-y^2[x,y]^2.

It explicitly says the three preceding criteria do not apply. This is not a separate numbered conjecture. The present argument excludes this precise polynomial, not just its PBW symmetrization.

If F=exp(A)=E[X], then F_2=x^2 and the shuffle identity yields E[X_y^2]=2F_yy=0. Thus X_y=0 almost surely. With ell(y)=1, ell(x)=0, Theorem 1 implies partial_y A=0. But writing z=xy-yx gives partial_y z=0 and

    partial_y A = -2y z^2 !=0,

whose coefficient at w=yxyxy is -2. Contradiction.

There is also a finite direct proof, independent of formal derivation calculus. The degree-six coefficient series of exp(A) is x^6/6-y^2(xy-yx)^2. In the shuffle of the one-letter word y with w=yxyxy, all six insertion positions must be counted, including repeated words. Only the two initial insertions contribute: both give yyxyxy with coefficient -1; all others have coefficient zero. Therefore E[X_y X_w]=-2, contradicting X_y=0 a.s. Each integrand is integrable since the shuffle product is a finite linear combination of tensor coefficients. The exact finite coefficient computations, scaled by 3!, and resulting incompatibility are checked in [ExampleSix.lean](../lean/ExampleSix.lean); all three named theorems have no axioms. The probability step is the mathematical shuffle argument, not a formal probability model in Lean.

This argument also excludes x^2 plus any higher-degree perturbation that depends nontrivially on the singleton y PBW coordinate, regardless of the signs or of the other components. More generally, Theorem 1 applies to every deterministic horizontal direction.

## 2. A mixed weighted leading component

The previous one-commutator obstruction proves exclusions for pure highest tensor-homogeneous components Sym(q[x,y]). Its earlier two-generator degree-four corollary omitted possible lower-PBW-degree terms in the same tensor degree. The following result supplies exactly that missing proof obligation.

Let x,y be a basis of a two-plane, z=[x,y], u=[x,z], and v=[x,u]. Use the unnormalized symmetrizations

    S=xxz+xzx+zxx = x^3 y-y x^3,
    T=xu+ux = x^3 y-x^2 y x-x y x^2+y x^3,
    W=v = x^3 y-3x^2 y x+3x y x^2-y x^3.

These form a basis of the multidegree (3,1) subspace with zero abelianization. They have respective PBW degrees 3, 2, 1, with nonzero degree-three symbol for S.

**Theorem 2.** If A is a finite tensor polynomial and its highest component for a positive generator weighting equals P=a S+b T+c W, where a,b,c are real and a !=0, then A cannot be an expected-signature logarithm. Other lower-weight terms are arbitrary.

Proof. Lemma 4.2 of the source requires 2s(B)<=s(C) for B=N(P), C=D_N(P), every algebra matrix evaluation N, and spectral abscissa s. It applies to arbitrary highest weighted components, not merely the pure powers handled by Theorem 4.1. Use real two-by-two generator matrices

    M=N(x)=[[1,-3],[1,1]],     N(y)=diag(1,-1).

Send complementary generators to zero if present. For any real matrix Q, D(Q)=I_2 tensor Q+Q tensor I_2 is the matrix of T -> QT+TQ^T in column-major vectorization. D_N is an algebra morphism, so the same commutator and word expressions in D(M),D(N(y)) give C.

With Z=[M,N(y)], U=[M,Z], V=[M,U], direct integer matrix multiplication gives

    B_S=[[0,0],[0,0]],
    B_T=[[-24,0],[0,24]],
    B_W=[[0,-72],[-24,0]],

and

    C_S=[[0,0,0,-432],[0,0,0,0],[0,0,0,0],[48,0,0,0]],
    C_T=[[-96,72,72,0],[-24,0,0,-72],[-24,0,0,-72],[0,24,24,96]],
    C_W=[[0,-72,-72,0],[-24,0,0,-72],[-24,0,0,-72],[0,-24,-24,0]].

Set B=aB_S+bB_T+cB_W, C=aC_S+bC_T+cC_W, and H=576b^2+1728c^2. The exact characteristic polynomial identities are

    det(lambda I_2-B)=lambda^2-H,
    det(lambda I_4-C)=lambda^2(lambda^2+20736 a^2-4H).

If (b,c)!=(0,0), H>0 and s(B)=sqrt(H), whereas

    s(C)=sqrt(max(0,4H-20736 a^2)) < 2sqrt(H).

The inequality is strict since a !=0. If b=c=0, use instead M_0=[[1,-1],[1,1]] and the same N(y). For S alone the exact characteristic polynomials are lambda^2-16 and lambda^2(lambda^2+1280); consequently s(aB_S)=4|a|>0 and s(aC_S)=0. Both cases contradict Lemma 4.2.

The full parameterized determinant identities and the integer component matrices, obtained by evaluating the actual commutators and symmetrizations, are kernel-checked in [MixedQuartic.lean](../lean/MixedQuartic.lean), using Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound among the reported axioms (no sorryAx or custom axiom). The symbolic Int identities are polynomial identities and hence also valid over R; the spectral interpretation and the invocation of Lemma 4.2 are mathematical, not formalized. The independent SymPy check [verify_mixed_quartic_agent42.py](../sims/verify_mixed_quartic_agent42.py) expands the same generator evaluations and both characteristic polynomials. QED.

## 3. Complete bounded-degree corollary in two generators

**Theorem 3.** For dim(V)=2 and tensor-degree(A)<=4, if A=log_tensor E[X] for a real group-like random variable X, then A belongs to L(V)+L(V)L(V).

Proof. The abelianization map is an algebra and coalgebra morphism onto the symmetric algebra S(V). It takes F to the ordinary moment-generating series of the first-level random vector (by the shuffle identity), and A to its ordinary polynomial cumulant. Classical Marcinkiewicz (also source §2.6) forces all its degrees >=3 to vanish. Consequently A has no S^3(V) or S^4(V) PBW component.

If A nevertheless has PBW degree >=3, the only possible remaining component in tensor degree <=4 is the PBW-degree-three part S^2(V)*L_2(V). In dimension two, L_2(V) is the line spanned by z=[x,y], so it is Sym(qz) for a nonzero binary quadratic q. Choose a real basis x,y so the x^2 coefficient of q is nonzero (choose a covector on which the nonzero symmetric tensor q evaluates nontrivially and complete to a dual basis; the commutator transforms by a nonzero determinant). Under the positive integer weighting w(x)=2,w(y)=1, the largest possible weight is 8, but the pure x^4 term vanishes by abelianization. Weight 7 can occur only in tensor degree four and multidegree (3,1); all degrees <=3 have weight <=6. In that weight-seven component the coefficient of S is nonzero, since it is proportional to the x^2 coefficient of q and the nonzero Lie basis determinant. The remaining terms have PBW degree at most two and are precisely a linear combination of T and W. Thus the highest weighted component has the form in Theorem 2, contradiction. Therefore PBW degree <=2, which is exactly membership in L(V)+L(V)L(V) since A has zero constant term. QED.

This is a full bounded subcase, including arbitrary same-degree Lie and quadratic-Lie perturbations. It does not settle dim(V)>2 or tensor degrees >=5. In higher dimension a nonzero element of S^2(V) tensor exterior^2(V) can vanish under every projection to two generators, so a naive two-plane reduction is not justified.

## 4. Source and priority boundary

Primary source: https://arxiv.org/abs/2612.06570 and https://arxiv.org/pdf/2612.06570; the indexed PDF text at §6(4), p.35, explicitly gives the literal concatenation polynomial and says it lies outside the three advertised methods. Lemma 4.2 states the necessary inequality for highest positive weighted degree. The public PDF screenshot endpoint was attempted but unavailable; the extracted primary PDF text directly gives the equations. The paper also has a general moment-problem reformulation (Theorem 3.4); Theorem 1 is a simple explicit support consequence, not a claim that the source's full moment criterion fails. No independent priority claim beyond the source comparison is asserted. Request two distinct nonauthor reviews of the exact manuscript and certificate revisions and a scoped literature check. Neither the source example nor the bounded subcase is being registered as a separate original-problem solution; the full Conjecture 1 remains active.
