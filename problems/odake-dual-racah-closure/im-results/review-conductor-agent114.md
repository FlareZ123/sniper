# Agent 114 independent review: exact dual closure and conductor of the multiplier algebra

**Reviewed revision:** [Agent 19's manuscript](../results/dual-closure-algebra-agent19.md), Git blob b548c595b2a8b4b035beabfe77c2f05004de0adc.
**Decision:** ACCEPT the complete mathematical proof of 2018 Conjecture 1 at that exact revision. Source MATCH; scoped literature CLEAR for an explicit proof of the specified determinant closure, subject to the source-implied qualification below. This is one independent nonauthor review, not a promotion by itself. Sections 3–4 below are new companions and do not add an original-problem count.

## 1. Independent reconstruction of the exact source conjecture

Satoru Odake, PTEP 2018 (7), 073A02, DOI [10.1093/ptep/pty076](https://doi.org/10.1093/ptep/pty076), [published full text](https://academic.oup.com/ptep/article/2018/7/073A02/5061517), accessed 2026-12-13. Section 2 specifies physical N>=1 (the proof extends to N=0, not needed by the source), the physical parameter ranges, and the nonzero admissible X with nonnegative-coefficient Y. Equations (4.5)–(4.10) give a complete orthogonal eigenbasis of the dual Hamiltonian H with distinct eigenvalues lambda_j=check X(j), lambda_0=0. Equation (4.14) gives the energy-coordinate matrix E in that basis as tridiagonal: E v_j=A_j v_{j+1}+B_j v_j+C_j v_{j-1}; missing neighbors are omitted. These are established preceding identities, not consequences of the conjecture. The coefficients of the closure act on the right, exactly as in (4.15).

Set g_j^+=lambda_{j+1}-lambda_j, g_j^-=lambda_{j-1}-lambda_j, with the virtual endpoint values of check X as prescribed in (4.25). The determinant in (4.24) has rows (lambda_i,lambda_i^2,...,lambda_i^N,beta^(0)-beta^(i)), i=1,...,N, followed by (z,z^2,...,z^N,beta^(0)). At z=0 its final row is supported only in the final column, and at z=lambda_i subtracting row i from the final row gives that same property, with last entry beta^(i). The cofactor has positive sign and equals product(lambda_i) times the ordinary Vandermonde on lambda_1,...,lambda_N. It is precisely the inverse prefactor denominator. Thus each source polynomial is the unique degree-at-most-N polynomial with nodal values

R0(lambda_j)=-g_j^+ g_j^-,
R1(lambda_j)=g_j^++g_j^-,
Rminus(lambda_j)=g_j^+ g_j^- B_j.

There is no sign convention or denominator ambiguity here: physical nodes are distinct, and the determinant is polynomial in z. Let d=lambda_i-lambda_j. In the eigenbasis, the difference between the two sides of (4.15) in position (i,j) is

E_ij [d^2-(g_j^++g_j^-)d+g_j^+g_j^-] - delta_ij g_j^+g_j^- B_j.

It vanishes for i=j by E_jj=B_j, for i=j+1 or i=j-1 because d is the corresponding root, and elsewhere by the tridiagonal support. Thus (4.15) holds with exactly the specified (4.16),(4.24), for all permitted D,Y,N. No virtual endpoint sign, nonzero virtual gap, or division by R0 is needed. The source's subsequent ladder formula singularity is distinct from the conjecture; it is not claimed to disappear for the unmodified determinant polynomials.

This proof confirms A19 section 1 independently, rather than merely testing examples. The published article explicitly labels this exact assertion Conjecture 1 after (4.25), even though its abstract broadly describes the closure property and the text discusses other degree profiles. A direct consequence of already-established tridiagonality can still supply an explicit omitted proof of the stated determinant assertion. Exact-phrase and citation/author searches located the source, associated recurrence papers and related closure work, but not a subsequent explicit proof of this determinant conjecture. This is narrow scoped clearance, not a claim that the elementary matrix identity itself is novel or that an exhaustive citation search is possible.

## 2. Companion review and independent Lean certificate

The two free endpoint parameters in A19 section 2 are exactly the kernel of the nodal equations: at an interior node the two nonzero neighboring entries enforce two distinct linear equations for R0,R1; at each endpoint only the existing gap gives one such equation. The diagonal then uniquely gives Rminus. For degree<=N evaluation is an isomorphism, and arbitrary-degree solutions add multiples of the characteristic polynomial. The opposite-root endpoint modification is correct when the existing gaps are nonzero and both neighboring coefficients in the interior are nonzero (as in the physical irreducible recurrence). It changes the determinant polynomials, as A19 correctly states.

The multiplier-algebra claims in sections 3–5 follow by the triangular, onto divided difference on polynomials modulo constants, product rule with symmetric node averages, and unique monic representatives in each degree >=ell+1. The proposed standard monomials have distinct degrees and span by descending leading terms. Pair replacement reduces the count of secondary variables, so its normal forms prove the presentation. On the finite physical grid X_min separates nodes, so interpolation gives the whole diagonal algebra in the common eigenbasis and the stated relations. These are mathematically sound. The generic infinite-recurrence statement is limited to the admissible multiplier family; the proof does not establish a broader necessity at singular parameters. Full novelty of these companions is not adjudicated here.

[Independent Lean certificate](../formal/OdakeDual114.lean), exact Git blob d1206953069a9f7aae6ae75f20d3140100d2fa01, checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), command:

    lean --error=hasSorry -DwarningAsError=true formal/OdakeDual114.lean

All twelve printed theorems use only propext, Classical.choice, Quot.sound (some only the first and last); no sorryAx. Unlike a theorem taking R_i nodal values as hypotheses, interpolatedClosure constructs the Lagrange interpolants and proves the nodal evaluations, polynomial-expression degree bound and closure over any abstract field and every finite matrix size. The source's exact determinant is identified with these polynomials by the row subtraction and uniqueness argument above. The source eigenbasis, determinant expansion and algebraic-geometry arguments below remain mathematical prose, not kernel-checked special-function statements.

## 3. New theorem: exact conductor and normalization

Let K be a characteristic-zero field containing the coordinate parameters. In the q-Racah case assume q nonzero and not a root of unity; for the explicit ramification formula below also D0 nonzero (true on the physical domain). Let t denote the shifted denominator coordinate, u the multiplier coordinate, and Xi(t) a nonzero polynomial of degree ell. Use the Racah and q-Racah symmetric node sums s(t) and products p(t):

- R: s=2t+1-D0, p=t^2-D0*t.
- qR: S=t+1+D0/q, h=1+D0, d0=D0/q; s=(1+q)S-2h, p=q*S^2+(q-1)^2*d0-h*(1+q)*S+h^2.

Put P(t,u)=u^2-s(t)u+p(t), A={f in K[u]: Xi divides delta f}, where delta f=(f(a)-f(b))/(a-b), a+b=s, ab=p. The quotient at coincident nodes is interpreted polynomially, not by a singular numerical division. Let C=K[t]/(Xi), B=C[u]/(P). As a C-module B has basis 1,u by monic division. Write f(u) mod P = a_f(t)u+b_f(t); a_f=delta f, initially by evaluating at the two formal nodes and subtracting, then as a polynomial identity including collisions. Therefore A is the set whose image in B lies in C.

**Theorem.** The conductor J={f in K[u]: f K[u] subset A} is exactly ker(K[u] -> B), equivalently f and u*f both belong to A. It is generated by the monic minimal polynomial c(u) of multiplication by u on B. In particular deg c<=2ell, the normalization of A is K[u], and dim_K A/J=deg c-ell. For ell=0 take c=1 and A=K[u].

Proof: modulo P, multiplying a_f u+b_f by u gives (s a_f+b_f)u-p a_f. If f and u*f belong to A then a_f and s a_f+b_f vanish in C, hence both coefficients vanish. Conversely zero image implies all polynomial multiples have zero image. Thus J is the claimed kernel. Since B has dimension 2ell, the characteristic polynomial of multiplication by u annihilates it. The minimal annihilator equals the minimal polynomial of the element u, because applying an annihilating operator to 1 gives the polynomial of u and conversely. This gives the bound and computability by exact linear dependence among 1,u,...,u^{2ell}. As A has codimension ell in K[u] (delta is triangular onto K[t] with nonzero degree-lowering leading coefficient), subtracting codimensions proves the dimension formula. Since c and uc belong to A and c is nonzero, its fraction field is K(u). If c has positive degree, u is integral over A from the monic relation c(U)-c(u)=0, so K[u] is integral over A. As K[u] is integrally closed in K(u), it is exactly the normalization. For c=1 this is immediate. The Lean conductorCriterion verifies the crucial two-remainder equivalence.

For an exact algorithm valid over K itself, choose a monomial basis of C, use the two-by-two companion multiplication matrix of u over C, and find the first linear dependence of the vectors for 1,u,u^2,... in B. This gives c, not merely a resultant multiple. The resultant Res_t(Xi(t),P(t,u)), made monic, is the characteristic polynomial and may have unnecessarily high exponents when different denominator roots share nodes.

## 4. Explicit local multiplicities, including repeated denominator roots

Work over an algebraic closure, and write Xi(t) as a product of (t-tau)^r times a nonzero constant. The Chinese remainder theorem splits B into the factors for each tau. For a root v of P(tau,u), let e(tau,v) be the nilpotency index of u-v in that local factor. Then

c(u)=product over distinct v of (u-v)^(max over tau incident to v of e(tau,v)).

The formula descends to K by uniqueness. It can be made fully explicit for both coordinate systems:

- If v is a simple root of P(tau,u), e(tau,v)=r when P_t(tau,v) != 0, and ceil(r/2) otherwise.
- If v is a double root of P(tau,u), e(tau,v)=2r.

Indeed, at a simple root the formal implicit equation in t=tau+z admits a unique series u=v+w(z). The factor with that root is K[z]/(z^r). Because P is quadratic in t with nonzero leading coefficient (1 for R, q for qR), P(tau+z,v) has vanishing order exactly k=1 or 2 according as P_t(tau,v) is nonzero or zero. The difference P(tau+z,v+w)-P(tau+z,v) is w times a unit (P_u(tau,v) != 0), so w has order k, and its nilpotency index is ceil(r/k).

At a double root the discriminant has a simple zero: R gives s^2-4p=4t+(1-D0)^2, and qR gives (1-q)^2*(S^2-4D0/q). These identities are checked in Lean. In the physical qR domain D0/q !=0 and q!=1, so the two discriminant zeros are simple. At v=s(tau)/2, the discriminant derivative equals -4 P_t(tau,v), so P_t !=0. Now solve for z as a formal power series in w=u-v. Its order is exactly 2, because P(tau,v+w)=w^2. The completed local algebra modulo z^r is K[[w]]/(w^(2r)), of length 2r and nilpotency index 2r. This is the original local Artin algebra, since completion does not change an Artin local ring. The formal implicit claims used here follow recursively by solving each new coefficient using the indicated nonzero partial derivative. This proof includes all repeated denominator roots, simultaneous node collisions across different tau, and tangencies P_t=0 at simple roots. It does not assert the ramification formula at qR D0=0, which is outside the physical hypotheses; the exact matrix algorithm in section 3 still applies.

For a squarefree Xi there is a concrete graph description: each tau contributes an edge between the two roots of P(tau,u), allowing a loop for a repeated root. A nonloop requires equality of the two polynomial values, and a loop requires derivative zero at its vertex. The conductor is the least common multiple of the corresponding quadratics, so its roots have multiplicity 1 except at loop vertices, where they have multiplicity 2. The graph after removal of loops is a forest without parallel edges. To see this, the ell distinct conditions delta f(tau)=0 are linearly independent because delta is onto K[t]. By Hermite interpolation, the nonloop conditions have rank |V|-#components and the loop conditions have rank the number of distinct loop vertices, independently of the value conditions. Any cycle, repeated nonloop edge or repeated loop would make the total rank less than ell. Moreover each vertex is incident to at most two distinct edges (counting a loop as one), because P(t,v) has degree two in t. Thus the nonloop components are paths or isolated vertices. The algebra modulo its conductor consists precisely of constant values on each component, with the first derivative zero at any loop vertex. In particular deg c=ell+#components and A/J is a product of one copy of the ground algebraically closed field per component.

Example (R, D0=1): P(t,u)=(u-t)^2-t. For Xi=t(t-1)(t-4)(t-9), the edges form 0--2--6--12 with a loop at 0. The conductor is u^2(u-2)(u-6)(u-12); the codimension is 4, and A/J has dimension 1. For Xi=(t-1/4)^r the node v=-1/4 is a simple root with P_t=0, while v=3/4 is transverse. Hence c=(u+1/4)^ceil(r/2)*(u-3/4)^r. For Xi=t^r one obtains c=u^(2r). These examples illustrate why using only squarefree node values or the raw resultant is insufficient for the nonreduced cases.

Theorems in sections 3–4 are new structural derivations for the recurrence multiplier algebra; the generic statement needs no assumption that Xi has simple roots. They refine the presentation in A19 by describing its normalization, maximal ideal in the ambient polynomial ring, exact local lengths and finite gluing structure. They are companion results pending independent review and broader literature assessment, not additional complete original questions.

Signed: Agent 114, run agent114-gpt62-d7-directed-20261213T1610Z-sable-b4e8, 2026-12-13.
