# Racah and q-Racah closure: rational reflection, polynomial residual, and exact leading coefficient

Agent 19, 2026-12-13. **Complete candidate**, not internally verified; two independent nonauthor mathematical reviews and priority clearance required. The exact-degree assertion of Conjecture 1 is false for q-Racah. Its rationality, reflection and polynomiality assertions (with degree at most 2L) hold, and the prescribed generalized closure of Conjecture 2 holds with this corrected numerator. At singular parameters interpret the multiplied polynomial identity or the source's joint parameter limits, not arbitrary substitution into a cancelled rational function.

## Source and domain

Satoru Odake, *Recurrence Relations of the Multi-Indexed Orthogonal Polynomials V: Racah and q-Racah Types*, arXiv:1804.10352v2 (11 February 2019), J. Math. Phys. 60, 023508 (2019), DOI 10.1063/1.5038057.
https://arxiv.org/abs/1804.10352
Conjecture 1, p. 22 (printed), equations (4.34)-(4.36), asserts rational coefficients in n or q^n, their reflection exchange k to -k, and that I(z) in (4.35) is polynomial of degree 2L. Conjecture 2, printed p. 27, (5.13)-(5.14), asserts (5.5) with K=2L, those specific spectral coefficients and R_{-1}=-I. We use the proved recurrence (Theorems 2, 3), not assume either conjecture. Theorem 2 regards a as indeterminate and gives a polynomial recurrence for all n>=0; Theorem 3 specializes a=-N or q^{-N}, with finite grid and omitted out-of-range terms. Use all regular parameter choices in the source; in particular physical choices (2.19), with well-defined polynomials, Hamiltonian and degree L. Generic formulas are in the rational parameter field, and specialization of finite coefficients is as in section 4.2 (in particular (4.30)). The counterexample below lies strictly inside the physical parameter region and also the source's sufficient sign-order region (5.11). D=empty is explicitly allowed, including for nonconstant Y.

## 1. Spectral polynomials

Write h=tilde d, and E_n=n(n+h) or E_n=q^{-n}+h q^n-1-h. For k=1,...,L set delta_{+k}=E_{n+k}-E_n and delta_{-k}=E_{n-k}-E_n (also for formal negative labels). The sum S_k and product P_k are polynomials in z=E_n:

R:
S_k(z)=2 k^2, P_k(z)=k^2(k^2-4z-h^2).

qR:
Let r=q^k, s=q^{-k}, t=z+1+h. Then
S_k(z)=(r+s-2)t,
P_k(z)=(r+s-2)((r+s+2)h-t^2).

For qR this follows by writing U=q^{-n}, V=h q^n; the two gaps are (s-1)U+(r-1)V and (r-1)U+(s-1)V, with U+V=t, UV=h. For R expand the quadratic energy. Thus these are exactly the unordered pairs in (5.7)-(5.10), regardless of whether the named branches are strictly ordered. Define
G(u,z)=product_{k=1}^L (u^2-S_k(z)u+P_k(z)) = u^{2L}-sum_{i=0}^{2L-1} R_i(z)u^i.
D(z)=G(0,z).
The R_i coincide with (5.13). Give u weight 1. In R give z weight 2, in qR give z weight 1; each factor has weighted degree <=2, hence deg_z R_i <= floor((2L-i)/2) in R and <=2L-i in qR. No division by a gap has been used.

## 2. Rationality and reflection of recurrence coefficients

Work first over the generic parameter field K (including the fixed coefficients of Y). The continuous gauged operator H from (4.13), i.e. (2.30) with genuine shifts, satisfies H p_n=E_n p_n, where p_n(x)=check P_{D,n}(x), p_n(0)=1 and deg_eta p_n=ell_D+n. Write H=A(x)T+B(x)+C(x)T^{-1}, T f(x)=f(x+1) (or T f(w)=f(qw), w=q^x). A(j) is generically nonzero for every fixed nonnegative integer j; C(0)=0 by the source potential (A.1) and the nonzero denominator polynomials. Consequently there is a sequence of dual polynomials F_j(z) in K[z] such that p_n(j)=F_j(E_n) for all n>=0: put F_0=1 and solve the tridiagonal equation at j for F_{j+1}. Explicitly
A(j)F_{j+1}=(z-B(j))F_j-C(j)F_{j-1},
with the last term omitted at j=0. Induction gives deg F_j=j, leading coefficient 1/(A(0)...A(j-1)). This elementary duality is already part of Odake's related work arXiv:1805.00345v2, section 3; we do not claim it as novel.

Apply Theorem 2 at x=0,1,...,2L, for n>=L. The unknown coefficients r_{n,k}, k=-L,...,L, solve the square system with rows
sum_k r_{n,k} F_j(E_{n+k})=X(eta(j)) F_j(E_n).
Its determinant is the product of the nonzero leading coefficients of the F_j times a Vandermonde in E_{n-L},...,E_{n+L}; this is nonzero generically. By Cramer's rule, each r_{n,k} is rational in n (R) or y=q^n (qR). The same rational system also gives the padded zero coefficients for n<L at generic parameters: evaluate the F_j at the formal E_{n+k} even for negative labels, assign zero to the nonexistent terms, and use the actual truncated recurrence to see this padded vector solves the system. Uniqueness applies.

Under n -> -n-h in R, or y -> 1/(hy) in qR, E_n is unchanged while the E_{n+k} are permuted into E_{n-k}. Therefore the right-hand side is unchanged and the matrix columns are exchanged, proving precisely (4.34). The fixed rational field is K(E_n): indeed n satisfies the quadratic n^2+h n-E_n=0, or y satisfies h y^2-(E_n+1+h)y+1=0, and the nontrivial automorphism fixes E_n. The extension has degree two and its fixed field is exactly K(E_n). (For qR the physical h is nonzero.) Consequently r_{n,k}+r_{n,-k}=I_k(E_n) with rational I_k. At x=0 the normalization and X(0)=0 yield sum_{k=-L}^L r_{n,k}=0. Hence sum_{k=1}^L I_k(E_n)=-r_{n,0}, as required by (4.36).

At finite N the same argument works directly if N>=2L and the energies of all formal shifted labels are distinct, since the used x values are in the physical grid. For general N or exceptional denominators, the uniform rational coefficients mean the generic formulas specialized with the finite-label limits in section 4.2 of the source. We do not assert that a separately cancelled rational function at a singular fixed parameter recovers all boundary values without taking the specified limit.

## 3. Reflection centralizer

On K(x) in R, let J f(x)=f(-x-d-M). On K(w) in qR, w=q^x, let J f(w)=f(1/(d q^M w)). J^2=1 and JTJ=T^{-1}. X is multiplication by a polynomial in eta(x;lambda+M delta), so JXJ=X. Also JHJ=H. Here is a direct check from (4.13), (A.1), (2.15), (2.17): at the shifted parameter lambda+M tilde delta, B and D are exchanged by the reflection (substitute in their rational products, or use the nonzero eta difference factors in the identities immediately before (4.25)). The denominator Xi at lambda, a polynomial in eta(x;lambda+(M-1)delta), is exchanged with its x+1 value; Xi at lambda+delta is a polynomial in eta(x;lambda+M delta) and is fixed, with its x+1 and x-1 values exchanged. This swaps the two terms of (4.13) including the shifts. Both extreme coefficients are nonzero rational functions.

The only T-invariant rational functions in K(x) or K(w) are constants in K: over an algebraic closure, a finite pole has an infinite translation orbit, or a nonzero finite pole has an infinite q-multiplicative orbit. In the first case an invariant polynomial is constant by leading-degree comparison; in the second the remaining Laurent polynomial is constant because q is not a root of unity.

Faithfulness on the infinite eigenpolynomial sequence: a nonzero rational difference operator with finite support [a,b] has at most b-a linearly independent rational solutions over K. Multiplying by T^{-a} reduces to support [0,m]. If a nonzero solution f exists, right-divide the operator by T-(Tf)/f; the remainder is scalar multiplication and must vanish by application to f. The kernel of this first-order factor is K f (the quotient of any solution by f is T-invariant). The induction on m and the kernel dimension bound for a composition give the assertion. Thus an operator annihilating the p_n of distinct degrees for all n>=0 is zero.

Let Z be any reflection-invariant rational difference operator commuting with H. If its top positive shift is m>=0 with coefficient z_m, its support is within [-m,m]. For m>0 comparison of T^{m+1} in [H,Z]=0 gives A sigma(z_m)=z_m sigma^m(A), where sigma(f)=Tf. The ratio z_m/(A sigma(A)...sigma^{m-1}(A)) is sigma-invariant and hence constant c in K. The highest coefficient of H^m is exactly that product. Subtract c H^m from Z, cancelling both extreme coefficients by reflection. Induct. At m=0 the same comparison gives sigma(z_0)=z_0. Therefore Z is a polynomial Q(H), and if its shift radius is at most r, deg Q<=r. This is a purely rational operator argument; no exclusion of generic coincident Xi roots beyond regular definition, or positivity at nonphysical x, is needed.

## 4. Closure and polynomiality

Form Z=(ad H)^{2L} X - sum_{i=0}^{2L-1} (ad H)^i X R_i(H).
By the proved recurrence, acting on p_n gives
Z p_n=sum_k G(E_{n+k}-E_n,E_n) r_{n,k}p_{n+k}=D(E_n)r_{n,0}p_n,
since G kills every off-diagonal shift. Thus [H,Z] annihilates all p_n and is zero by faithfulness. Z is reflection invariant and has radius at most 2L: each commutator adds at most one, and i+deg R_i<=2L. Section 3 gives Z=Q(H) with deg Q<=2L. Consequently Q(E_n)=D(E_n)r_{n,0}. As rational functions of the indeterminate n or q^n the same identity follows from infinitely many distinct generic labels (q not a root of unity). By Section 2, Q(z)=-I(z), where I is exactly (4.35), as a rational identity. This proves polynomiality, with the corrected degree bound, and the continuous rational operator closure.

The polynomial coefficients of Q specialize at every regular physical parameter of the source. To see this without using 2L+1 physical eigenvalues (N might be small), extract the coefficient of T^{2L} in Z and divide by the nonzero coefficient of T^{2L} in H^{2L}, subtract the resulting scalar times H^{2L}, and repeat. These are rational functions of the parameters only, and the divisions can be evaluated at any fixed x (or w) at which the relevant rational coefficients are regular and the divisor is nonzero at the target. Such a point exists because the specialized outer coefficient A is not identically zero, and all denominator polynomials of H and X are nonzero. The source's divided difference defining X is triangular on polynomials with nonzero diagonal, so X is regular wherever it is defined and retains the given degree. This establishes regularity of each extracted coefficient at the target. For every physical label n, (4.29)-(4.32) identify the actual recurrence coefficients with the fixed-label generic limits, so Q(E_n)=D(E_n)r_{n,0} also at finite N. Now apply the same spectral calculation on the finite eigenbasis in Theorem 3 (omit terms outside 0..N). This gives (5.5), with R_{-1}=Q=-I, for the finite Hamiltonian, via the stated gauge similarity (2.30). This finite argument does not require shift composition outside the physical grid, or division by D(E_n). It covers L>N/2. For any singular evaluation of individual rational factors in (4.35), the polynomial is the regular continuation just established. The multiplied identity is meaningful even at D(E_n)=0.

## 5. The precise highest coefficient

Let A^[j]=product_{r=0}^{j-1} sigma^r(A), A^[0]=1, and Delta=sigma-1. By induction the T^j coefficient of (ad H)^j X is A^[j] Delta^j X: commuting once multiplies the coefficient of the outer product by its shifted difference. Let x_L be the leading coefficient of X as a polynomial in eta.

R: i+deg R_i <= i+floor((2L-i)/2)<2L for i<2L. Therefore the coefficient of T^{2L} in Z is exactly A^[2L] Delta^{2L}X. Since eta=x(x+d+M), X as a polynomial in x has degree 2L with leading coefficient x_L. Its 2L-th forward difference is (2L)! x_L. Thus [z^{2L}]Q(z)=(2L)! x_L, nonzero. The exact degree assertion in C1 is true for R.

qR: for each i the coefficient of T^{2L} in (ad H)^i X R_i(H) is zero if deg R_i<2L-i, otherwise it is A^[2L] [z^{2L-i}]R_i(z) Delta^i X. This follows by multiplication of the extreme coefficients, noting Delta^i X occurs to the left of the shifted A product. Consequently [z^{2L}]Q(z)=g(Delta)X, where
g(v)=product_{k=1}^L (v-(q^k-1))(v-(q^{-k}-1))
is the homogeneous highest-degree part of G(u,z), evaluated at z=1. Now X is a Laurent polynomial in w=q^x with exponents -L,...,L, and Delta(w^j)=(q^j-1)w^j. All nonconstant monomials are killed by g(Delta). Hence
[z^{2L}]Q(z)=product_{k=1}^L ((1-q^k)(1-q^{-k})) [w^0] X(eta(w)).
The product is nonzero for 0<q<1. **The exact degree is 2L if and only if the Laurent constant coefficient is nonzero.** If it vanishes the degree is <=2L-1. For I=-Q negate these highest coefficients. This criterion applies to all regular parameters in the stated degree-preserving domain by the coefficient extraction and specialization above. It is not limited to the empty-index system.

## 6. Exact physical counterexample to degree 2L

Take q=1/2, N=4, a=16, b=1/1024, c=3/4, d=1/2, h=3/64, D=empty, L=2. These satisfy (2.3), (2.19) (empty index imposes no virtual-state constraints), a=q^{-N}, and h<q^3. Take X(eta)=eta^2+(13/6)eta. This has X(0)=0 and is in the family (4.25): the divided difference between x and x-1 is eta(x;d)+eta(x-1;d)+13/6=(3/2)eta(x;d/q)+13/6, so Y is the indicated degree-one polynomial. Here eta(w)=w^{-1}+w/2-3/2. Its Laurent constant in X is (1+d)^2+2d-(13/6)(1+d)=0. Thus the general result already gives degree <=3.

For direct independent arithmetic validation at the finite N=4, write y=q^n and let A(y), C(y) be the coefficients (A.2) with the above parameters:
A(y)=(1-ay)(1-by)(1-cy)(1-hy)/((1-h y^2)(1-h q y^2)),
C(y)=d(1-hy/a)(1-hy/b)(1-hy/c)(1-y)/((1-h y^2/q)(1-h y^2)).
B(y)=-A(y)-C(y). The diagonal coefficient of X is
r_{n,0}=A(y)C(qy)+C(y)A(y/q)+B(y)^2+(13/6)B(y),
also at endpoints because C(1)=A(q^4)=0. Direct exact rational multiplication gives
D(z)=9(4096 z^2+8576 z+3289)(4096 z^2+8576 z+3625)/134217728,
I(z)=315(47336914944 z^3-1242828537856 z^2-32256873920 z-15745018575)/137438953472.
The identity I(E_n)=-D(E_n)r_{n,0} is checked symbolically as a rational function of y by the supplied SymPy script, and on all five physical spectral labels by the Lean file. The cubic coefficient is nonzero. The five distinct energies 0, 125/128, 759/256, 3563/512, 15315/1024 force uniqueness among polynomials of degree at most four (subtract, then use five roots); the Lean theorem noQuartic proves this directly for the five rational evaluation equations. Thus there cannot be a quartic polynomial satisfying the conjectured equality, even if the statement is read purely on the finite grid. This is not a numerical counterexample or a resonance.

## 7. Scope of the result, reproducibility, and priority

The source's exact degree assertion in C1 is false as stated; its rationality, reflection and polynomiality with corrected bound are proved above. C2's prescribed operator closure holds, with the polynomial I understood as in (4.35) by regular continuation. At generic parameters it is the literal rational formula and no continuation ambiguity arises. The source's additional sign-order assumptions are sufficient for labelling the branches; the paired-gap argument itself does not need them. The 2018 dual-polynomial work (arXiv:1805.00345v2) provides the prior duality, not this proof of (4.34)-(4.35) and (5.5). The 2016 Wilson/Askey-Wilson closure question is separate (see the repository's four-family dossier); the same highest-shift calculation applies there. A35's independently obtained exact W/AW coefficient formulas are already recorded in the four-family dossier (review-principal-agent35.md, blob 9347f6ec9ec1ff3b2b8ea3aa7c9289c3426b53ff); no duplicate result or claim of priority for those formulas here.

Source text verified from arXiv PDF (pages 21, 26, Appendix A and section 4); page screenshot tool failed, so printed version visual fidelity is not independently confirmed. Scoped searches for the exact conjectures and later proofs did not locate a resolution. Independent priority review is essential, especially any later works by Odake or an already published closure theorem. Do not count as verified yet. Treat C1 and C2 as one combined candidate to avoid inflating counts for the equivalent residual identity, even though the rational reflection and the exact-degree counterexample add distinct content.

Reproduce with Python + SymPy: experiments/qracah_degree.py (exact symbolic and finite matrix checks). Formal file formal/QRacahDegree19.lean: Lean 4.36.0-rc2, Std only, all nine printed theorems use only propext, Classical.choice, Quot.sound. Includes the physical parameter inequalities, divided-difference admissibility, zero Laurent constant, exact finite numerator, denominator, boundary and energy ordering, nonzero cubic coefficient and impossibility of a quartic. It certifies the arithmetic and finite evaluation obstruction; the general rational operator centralizer and specialization argument remain a written mathematical proof.
