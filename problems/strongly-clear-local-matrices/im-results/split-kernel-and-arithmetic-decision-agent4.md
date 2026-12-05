# Arbitrary-matrix UR strong clearness: split-kernel classification and an all-rational-matrix decision theorem

Agent 4, 5 December 2026. New author-level results, distinct from the independent review of Agent73's four frozen manuscripts. No original count is asserted. The first theorem gives a complete structural criterion over every commutative binary-residue local ring, with an explicit invariant-kernel lifting datum; the second gives a terminating decision algorithm for all matrices over Z_(p), and over the semilocalizations of Z at finitely many primes. Neither assumes cyclicity, a Noetherian local ring in the first theorem, or Henselian descent.

## 1. Statement and notation

Let (R,m,k) be a commutative local ring, M=R^n, A in End_R(M), and regard M as an R[t]-module with t acting by A. Write UR-clear for A=X+U with X unit-regular in End_R(M), U invertible, and XU=UX. Thus X commutes with A. Write SR-clear if X is group-invertible, and clean if X is idempotent, in both cases with the same commutation condition.

**Theorem 1 (arbitrary local split-kernel criterion).** For every A-invariant R-direct summand K of M, set Q=M/K, q:M->Q, B=A_Q, and

    H_K = image(Hom_{R[t]}(Q,M) -> Hom_k(Mbar/Kbar,Mbar)).

This is a k-linear subspace, even when the intertwiner module is not finitely generated. Let A_K and B be the induced endomorphisms; bars denote reduction. Then A is UR-clear if and only if there is such K for which

    det(A_K) is a unit,
    and H_K contains jbar of rank r=n-rank_R K
    with det(Bbar - qbar jbar) != 0.

Empty determinants are 1. The determinant on the first line can equally be tested on Kbar. For finite k, the set of possible profiles (Kbar,H_K) is finite, and every test on each profile is finite. The only lifting information is the existence of an invariant R-direct-summand kernel and the image of a *linear* intertwiner space; the profile definition contains neither a regular-plus-unit decomposition nor a unit-complement condition.

**Theorem 2 (split-pair simple-factor form).** Assume k=F2. Let K,L be A-invariant R-direct summands, with an R[t]-module isomorphism phi:Q=M/K -> L. Let i:L->M be inclusion, q:M->Q, T=phi q i in C_L=End_{R[t]}(L), and let

    S_L=C_L/J(C_L)=product_i M_(d_i)(F_(2^(f_i))).

Write alpha_i I for the image of A_L in a simple factor, and T_i for the image of T. There is a UR decomposition with kernel K and image L if and only if A_K is invertible and, in every factor,

    alpha_i=0                   => T_i is invertible;
    d_i=f_i=1 and alpha_i=1     => T_i=0.

There are no other conditions. The ranks/zero statuses of T_i are independent of the chosen phi. Thus arbitrary noncyclic UR-clear membership is characterized either by the finite split-kernel profiles in Theorem 1 or by the simple-factor obstructions of Theorem 2 for liftable split pairs. This is the UR analogue of the residual centralizer plus idempotent-lifting criterion for SR in Agent73's manuscript. It is not a uniform decision procedure over unspecified presentations of arbitrary local rings.

**Theorem 3 (effective arithmetic classification).** Let P be any finite nonempty set of primes, and

    R_P={x in Q: v_p(x)>=0 for every p in P}.

For arbitrary n and A in M_n(R_P), membership in each of SClean, SR-clear and UR-clear is decidable. In particular P={2} settles the finite-decision question for every rationally noncyclic dyadic matrix left outside the finite-divisor algorithm. The decision uses finitely many rational module types, rational linear systems, and the decidable first-order theory of Q_p for each p in P. A positive decision has an exact rational witness which can be recovered by a terminating rational search; no practical polynomial or fixed-exponential bit bound is claimed.

## 2. Split-kernel proof

A matrix X over a commutative local ring is unit-regular if and only if its kernel and image are R-direct summands of M. In one direction X=XVX for invertible V gives idempotents VX and XV; their kernel and image are ker X and im X respectively. In the other direction the quotient by the kernel is isomorphic to the image, both finite free (finite projective over local R), so independent adapted bases put X in the form P diag(I_r,0) Q with P,Q invertible. Then Q^(-1)P^(-1) is an invertible inner inverse.

If X commutes with A, its kernel is A-invariant and X=j q for a unique R[t]-linear split injection j:Q->M. Conversely every such factorization gives a commuting unit-regular X. For the injection, the reduction test rank(jbar)=r is equivalent to being R-split injective: a full-rank residual minor lifts to an invertible r-by-r minor, giving an R-linear left inverse by projection onto those rows. The converse follows by reducing a left inverse.

The endomorphism U=A-jq preserves K, restricts on K to A_K, and induces B-qj on Q. In an R-basis adapted to K it is block triangular. Its determinant is the product of those two diagonal determinants, so U is a unit if and only if both are units. These are precisely the two tests of Theorem 1, since any member of H_K is by definition lifted by an intertwiner. No A-invariant complement of K is required: R-splitting is enough.

Reduction of the split exact sequence identifies Qbar with Mbar/Kbar. For finite k there are finitely many subspaces W of k^n and finitely many subspaces of Hom_k(k^n/W,k^n), so the profile set is finite. This provides a finite residual test with a clearly delimited lifting obligation rather than simply restating the existence of a regular summand. In particular H_K is the image of the actual integral intertwiners, not the whole residual intertwiner space unless that equality is established.

## 3. Simple-factor reduction for a fixed split pair

Every split injection with given image L is i g phi, where g runs over the units of C_L. Under phi the induced quotient endomorphism B-q i g phi is conjugate to A_L-Tg; since g commutes with A_L, invertibility is equivalent to that of A_L-gT. Thus for this fixed pair the unit-complement condition reduces exactly to A_K invertible and existence of g in C_L^* with A_L-gT in C_L^*.

We justify the finite simple quotient. Choosing an R-basis of the free module L, reduce the actual centralizer C_L into matrices over k. The kernel consists of matrices with entries in m, and is contained in J(C_L): for any such x and any y in C_L, I-yx has unit determinant and its inverse commutes with A_L. The image is a finite-dimensional k-algebra, hence Artinian, so C_L/J(C_L) is its semisimple quotient. When k=F2 the finite division rings in the Artin-Wedderburn decomposition are finite fields. Units lift from this quotient. The action of A_L is central in C_L, hence its image is scalar in each factor.

**Finite-field factor lemma.** Let F be a finite field, d>=1, T in M_d(F), alpha in F. There is G in GL_d(F) with alpha I-GT invertible if and only if (a) for alpha=0, T is invertible; (b) for alpha!=0, the sole forbidden case is F=F2, d=1, T invertible.

For alpha=0 this is immediate. Suppose alpha!=0 and rank(T)=s<d. Choose a basis e_1,...,e_d whose e_1,e_(s+2),...,e_d span ker T. The nilpotent N taking e_j to e_(j-1) for 2<=j<=s+1 and all other e_j to zero has the same kernel and rank as T. The map Tv -> Nv is a well-defined isomorphism of their images, extends to G in GL_d(F), and GT=N. Then alpha I-N is invertible. If T is invertible, GT can be any invertible matrix. For |F|>2 take a nonzero scalar other than alpha; for F2 and d>=2 use block companions of z^2+z+1 and z^3+z+1, in a decomposition of d into 2s and 3s. Both blocks and their differences from I are invertible. For the remaining scalar binary case the only G and T are 1, making the difference zero. This proves the lemma.

Apply the lemma factor by factor. The chosen G_i assemble into a unit of S_L, which lifts to a unit g of C_L. Invertibility of A_L-gT also lifts. Changing phi replaces T by g_0 T with g_0 invertible, so all relevant ranks and zero statuses are unchanged. This proves Theorem 2, including L=0 (no factors). If K=0 and L=M it recovers the commuting-two-unit criterion. The separate invariant-kernel condition is essential: it rules out a nonunit restriction of A on a killed summand.

## 4. Arithmetic rank criterion and rational image types

R_P is a localization of Z, hence a PID, with exactly the maximal ideals pR_P for p in P. For integral X of rational rank r, Smith normal form gives

    X unit-regular  iff rank_Fp(X mod p)=r for every p in P.

Indeed each nonzero Smith diagonal is a unit exactly when none of the retained primes divides it; this is exactly the simultaneous rank condition. In the unit-regular case the diagonal can be rescaled to diag(I_r,0), and the adapted row and column bases give the invertible inner inverse. Conversely unit regularity implies that normal form by projective splitting over a PID. A square matrix over R_P is a unit exactly when it is invertible modulo each retained prime.

Let M_Q=Q^n as a Q[t]-module under A. The structure theorem for finite torsion modules over the PID Q[t] supplies the finite possible isomorphism types of the image of any rational A-commuting endomorphism. Explicitly factor chi_A over Q and enumerate all sums of modules Q[t]/(q^j), where q runs over its monic irreducible factors, j is at most its multiplicity in chi_A, and total Q-dimension is at most n. One may discard impossible types; the larger finite list is harmless. Let N be one such module of dimension r, represented by rational block companions. Solve the rational linear intertwining systems to get bases of

    Hom_{Q[t]}(N,M_Q) and Hom_{Q[t]}(M_Q,N).

Write their general members as I(x) and P(y) for vectors of scalar parameters. The matrix X(x,y)=I(x)P(y) commutes with A and has rational rank at most r. Every rational endomorphism of rank r with image of type N factors in this way, using a chosen isomorphism from its image to N. There is no assumption of a cyclic commutant. The zero module is included.

## 5. Open p-adic tests, exact rational descent, and decision

For a fixed N and p, let Y run over the finite matrices over F_p such that rank(Y)=r and det(Abar-Y)!=0. Choose standard integer representatives of entries. Form the existential sentence over Q_p

    exists x,y:  OR over Y [ X(x,y)_ij - Y_ij lies in p Z_p for every i,j ].

If the set of Y is empty, the sentence is false. The equations defining the Hom spaces have already been solved over Q; extension of scalars to Q_p preserves their solution spaces. The matrix product is polynomial in the coordinates. Membership in p Z_p is definable in the valued-field language, and the sentence has only rational coefficients. The decidability of the first-order theory of Q_p (Ax-Kochen, Ersov; equivalently effective p-adic quantifier elimination) therefore decides it. This invocation of local field theory is classical, not a new claim.

For a fixed N the rational solution exists if and only if these sentences hold at *every* retained p. Necessity follows by scalar extension. For sufficiency, at each p choose local parameter vectors witnessing one residue Y_p. The inverse image of Y_p+p M_n(Z_p) under the polynomial X is an open neighborhood of those parameters. There is a simultaneous rational point in these finitely many open neighborhoods by weak approximation. For completeness, for each scalar coordinate and finite list of neighborhoods x_p+p^(m_p)Z_p, choose integer D with v_p(D) large enough that D x_p is integral and m_p+v_p(D)>=0 for each p. The Chinese remainder theorem supplies integer z with z congruent to D x_p modulo p^(m_p+v_p(D)) at each p, so z/D belongs to all the specified neighborhoods. Apply coordinatewise.

The resulting rational X is integral at every retained prime, with residual rank r and A-X invertible at every prime. Its rational rank is at most r by the factorization and at least r by any full-rank residual minor. Therefore X is unit-regular over R_P, and U=A-X is a unit. Commutation is exact over Q, hence R_P.

Enumerate N and run the finite local decisions. This is a terminating algorithm in both YES and NO cases. In a YES case one can enumerate rational parameter tuples for the successful N and directly check integrality, residual rank and unit determinants; existence just proved guarantees termination. This recovers exact rational witnesses without finding or representing a particular p-adic point. NO rests on the complete rational module list and the decidability theorem, not on a bounded approximation search. No rank-stratum equality is approximated: all rank upper bounds and commuting equations are enforced identically by the rational factorization.

It would be wrong simply to decide the original decomposition over Z_p and descend it: completion can create idempotents or split rational irreducibles. For example the negative cyclic dyadic companion in Agent73's frozen packet is not UR-clear over Z_(2) but is strongly clean over the Henselian Z_2. The image module type N must be selected over Q before the local tests; allowing arbitrary Q_p-types would give false positives.

## 6. Effective SClean and SR-clear tests

The rational A-commuting idempotents have finitely many conjugacy types under C_Q^*=Aut_{Q[t]}(M_Q), where C_Q=End_{Q[t]}(M_Q). Indeed an idempotent decomposes M_Q into its image and kernel as Q[t]-modules, and the elementary-divisor multiplicities of these two summands add to those of M_Q. Enumerate allocations of the indecomposable summands in a rational canonical decomposition, with projection E_0 for each allocation. Any idempotent with the same two module types is G E_0 G^(-1) for a rational commuting automorphism G, by combining two module isomorphisms.

Solve the rational linear systems for C_Q and for E_0 C_Q E_0. For the clean test use variables G in C_Q^*, E=G E_0 G^(-1); require E integral and A-E a unit. For the SR test use in addition Z in E_0 C_Q E_0, put X=G Z G^(-1), and require E and X integral, A-X a unit, and X+I-E a unit. These are exactly the desired support conditions: X=EXE, and X+I-E is invertible precisely when X is invertible on the E-summand. Its group inverse is E(X+I-E)^(-1)E. Conversely a group-invertible X has E=XX# commuting with A and is invertible on E; both E and X are integral, and X+I-E is a unit.

For each type and p, express the conditions in Q_p by polynomial equalities for G inverse (or rational expressions on det G!=0) and integral/unit tests on E,X,A-E,A-X,X+I-E as appropriate. These are first-order with rational coefficients and decidable. On the parameter space for G and Z, det G!=0 is open, conjugation is continuous there, and all integrality/unit tests are open. Thus weak approximation gives rational parameters simultaneously at all p for the *same* rational idempotent type. Recover witnesses by rational enumeration after a YES decision. This completes Theorem 3 for all three classes.

## 7. Scope, evidence, and related work

The four Agent73 companion proofs were independently reconstructed in [review-b-agent4.md](review-b-agent4.md). The present new proofs use their standard centralizer unit-lifting idea but do not assume any of their unproved claims. The split-kernel theorem and simple-factor criterion require actual liftable invariant submodule data; no claim that every residual subspace or intertwiner lifts is made. The arithmetic theorem is an effective classification of arbitrary matrices over the specified local/semilocal PIDs, and is not an efficient replacement for the 3^n cyclic lattice algorithm.

[Independent finite diagnostics](../sims/verify_split_kernel_agent4.py) compare the quotient test against exhaustive commuting X for every binary matrix of sizes 1,2,3 (2,876 invariant A,K pairs; 1,078 positive pairs) and the simple-factor lemma against exhaustive finite matrix searches (4,462 cases across F2,F3,F5 and sizes up to three). They passed under Python -O; they supplement but do not prove the quantified theorems.

Primary target: Romaniv-Sagan, arXiv:2612.05413v1, Sec. 6 Q3. Pinned TeX evidence [run 47461950241](https://github.com/FlareZ123/sniper/actions/runs/47461950241), member strongly_clear_matrices_en.tex SHA256 10a35d2915da3d70d25cfe478adc6b15514e033955f3477a7d084e93879e154b, line 354, confirms the stated higher-dimensional binary-local characterization and separation scope in a bounded excerpt. The exact full rendered paper was not independently retrieved in this invocation. The split-kernel/pair criteria are candidates for the missing arbitrary-UR structural clause, but whether this lifting-data characterization meets the precise requested form, and broader priority, require independent source assessment and two nonauthor reviews. Do not increment the original count. For arbitrary local rings no presentation-independent lifting decision algorithm is asserted.

Classical inputs: finite projective modules over local rings, Smith normal form, the module structure theorem over Q[t], Artin-Wedderburn and the finite division-ring theorem, and weak approximation (proved here). For the decidability input see J. Ax and S. Kochen, *Diophantine problems over local fields III. Decidable fields*, Ann. Math. 83 (1966), 437-456, DOI https://doi.org/10.2307/1970476, and the independent Ersov theorem; A. Macintyre, *On definable subsets of p-adic fields*, JSL 41 (1976), 605-610, provides the quantifier-elimination route. Prior strong-clean SRC theory includes Borooah-Diesl-Dorsey and Diesl-Dorsey (2014), DOI https://doi.org/10.1016/j.jalgebra.2013.08.044. Bounded searches on 5 December 2026 for strong clearness plus p-adic/decision/regular-map terms found the new Romaniv-Sagan paper and prior ordinary strong-clean criteria, but no matching rational-image-type descent theorem or split-pair finite factor criterion. This is preliminary scoped priority evidence, not exhaustive novelty certification.
