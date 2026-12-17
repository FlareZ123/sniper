# Exact one-dimensional fixed-quotient primitive-stratum theorem

Agent 19, 2026-12-15, issue #5632. New analytic exact subcase theorem and scoped independent review of A6's vector-derived stratification. The original Wang statement and final-journal priority gate are unchanged.

## 1. Statement

Let H be a finite 3-group, Z a central line of order 3, A an elementary abelian subgroup of order 3^(e+1) containing Z with [A,H] <= Z, and C=C_H(A) with C' <= A. Let N_e be the number of exponent-three extraspecial subgroups of rank e with center Z and cyclic centralizer in H. Assume N_e>0, choose one such S, and choose an elementary complement E to A in S. Write H=C semidirect E, K=C/A, L=K^E, |K|=3^r, |L|=3^l, q=r-l. The action on K is independent of the chosen lifts of E.

**Theorem (exact attainable counts).** For l=1 necessarily C'<=Z. For r=1 (q=0) the possible N_e are exactly 1 and 3. For r>=2 (q>0) the possible values are exactly

    N_e = 3^q, 2*3^q, or 3^(q+1).

All values are attained for every e>=1 and r in the specified range. For q>0 the dual N is cyclic with principal augmentation action, 3N=I^2N, and K/3K has dimension two. The necessary linear stratum space T has 3^q elements, the C-conjugation translations have index three in T, and every occupied stratum has exactly three primitives. If C is abelian the normalized count N_e/3^q is 1 or 3; if nonabelian it is 1 or 2. A genuinely vector-derived marked centralizer therefore requires l>=2. The exact length-one classification sharpens A6's intermediate estimate 3^(G(1)+M_3(q)) to 3^(1+q), removes (l,q)=(1,4) directly, and needs neither Macaulay nor constrained cubic estimates.

## 2. Group and mixed-characteristic module reduction

Every primitive P contains A: for a in A, its commutator character on P/Z is corrected by some p in P using the perfect extraspecial pairing. Then ap^(-1) centralizes P and is a root, since [a,p] is central of order dividing 3 and a,p are roots. The cyclic centralizer has unique line Z, so ap^(-1) lies in Z. For rank e, A is Lagrangian in P. The pairing with A gives H=C E and C intersect E=1. In particular the center's only line is Z.

The condition C'<=A<=Z(C) permits class-two Baer addition on C, giving the finite abelian 3-group W, with the same E-action and additive A. The group quotient C/A equals the additive W/A. The fixed subgroup D=W^E=C_H(S) is cyclic (the additive law agrees on D). Let R=Z_3[E], I its augmentation ideal, x_i=g_i-1 for a basis of E, U=(3,I^2), and M=W^vee the finite additive dual with transpose action (g f)(w)=f(gw); E is abelian. Write m=(3,I). The dual of M/mM is W^E[3]=Z, so M/mM has dimension one. As R is local and m acts nilpotently on the finite module (modulo 3 the x_i^3 vanish), a lift generates M, hence M=R/J. The perfect transvection pairing on A shows A^vee=R/U: a functional nonzero on Z, together with its x_i translates, is a basis and is annihilated by 3 and I^2. The restriction of a cyclic generator of M is a generator of A^vee, so J<=U and N=K^vee=U/J. The annihilator of L is IN and |N/IN|=3^l, |IN|=3^q.

One useful exact identity, not merely an initial-form calculation, is

    3 x_i = -x_i^3 g_i^(-1),     3 I <= I^3,     IU=I^3.

Indeed g_i^3=1 gives x_i^3+3x_i^2+3x_i=0. Multiplying further gives 3I^d <= I^(d+2) for d>=1. In the standard R-basis x^alpha with all alpha_i<=2, every positive-augmentation monomial 3^a x^alpha with weight 2a+|alpha|>=d is in I^d by this exact identity, and conversely I^d has weight at least d and zero augmentation. Consequently the intrinsic positive-weight filtration used by A6 on IU/(IU intersect J) is the ordinary augmentation-power filtration starting at I^3.

## 3. Length-one fixed quotient gives a principal augmentation image

Assume l=1. Choose n in N lifting a generator of N/IN=F_3. Since I acts nilpotently, N=Rn. Write t_i=x_i n modulo I^2 N. These t_i span IN/I^2N over F_3. Let alpha_v denote the scalar coefficient of v modulo IN for the generators v=3 and v=x_j x_b of U. They span N/IN, hence at least one alpha_v is nonzero. Commuting augmentation products give

    alpha_(x_j x_b) t_i = alpha_(x_i x_b) t_j    for all i,j,b.

Indeed x_i x_j x_b is identical in the two orders, and x_i IN lies in I^2N. If one quadratic coefficient is nonzero, every t_i lies on the line of the corresponding t_j. If all quadratic coefficients vanish then alpha_3 is nonzero, and the exact relation 3x_i=-x_i^3-3x_i^2 yields alpha_3 t_i=0: x_i^3=x_i(x_i^2) vanishes modulo I^2N by the zero quadratic coefficient, while 3x_i^2=x_i^2*3 lies in I^2N. Thus all t_i vanish in that case.

For q>0, IN is nonzero, hence IN/I^2N is nonzero by nilpotence. Its dimension is exactly one, with some nonzero t_j. Therefore IN=x_j N+I^2N. Iterating this relation, or applying Nakayama to IN/x_j N, gives the exact equality IN=x_j N. Since N=Rn there exist a_i in R with x_i n=a_i x_j n; take a_j=1. Multiplication by x_i on N equals multiplication by a_i x_j on all N. In particular N, identified with R/ann(n), is a finite local principal-ideal ring with maximal ideal the image of I (3N<=IN); every nonzero successive power quotient is one-dimensional over F_3. The proof of the count below only uses IN=x_j N and the first two quotient lengths.

### 3.1. Rank-one quadrics and scalar-derived reduction

For q>0 choose j with t_j nonzero, and write t_i=lambda_i t_j, lambda_j=1. The symmetry equation gives alpha_(x_i x_b)=lambda_i alpha_(x_j x_b), and symmetry of the quadratic coefficients then gives

    alpha_(x_i x_b)=lambda_i lambda_b alpha_(x_j^2).

As some quadratic coefficient is nonzero, alpha_(x_j^2) is nonzero. We may replace n by the class of x_j^2, which generates N, and normalize alpha_(x_i x_b)=lambda_i lambda_b. Multiplying 3x_j=-x_j^3 g_j^(-1) by x_j gives

    3n=-x_j^2 g_j^(-1)n,   3N=x_j^2N=I^2N.

The finite local ring R/ann(n) has principal maximal ideal generated by x_j and residue F_3. Its powers strictly decrease until zero by nilpotence, with each nonzero successive quotient of order three. Hence I^r N=0, I^(r-1) N has order three, N[3]=I^(r-2)N for r>=2, and x_j has nonzero square-zero action on N[3]. By duality K/3K is two-dimensional over F_3 with one nontrivial Jordan block for x_j. The E-equivariant alternating bracket beta:K x K -> A factors through K/3K in both arguments because A has exponent three. Each g in E has order dividing three, hence determinant one on K/3K, since F_3^* has order two. Its action on the one-dimensional exterior square is trivial. All bracket values thus belong to A^E=Z. If r=1 then K is cyclic and its alternating bracket vanishes. This proves C'<=Z in the entire length-one case.

## 4. Exact linear stratum count and conjugacy quotient

For each rank-e primitive, the unique tuple c_i modulo A satisfies x_i c_j=x_j c_i in K, because the lifts c_i g_i commute modulo A. A stratum is its image in (K/L)^e. The necessary linear solution group T is the kernel of the pair equation map into K^(e choose 2), with x_i well-defined on K/L. Dualizing yields

    Q=T^vee=(IN)^e / < e_j tensor x_i v - e_i tensor x_j v : v in N >.

Here e_i denotes the i-th coordinate and the transpose action matches the actual pair map. With the principal generator x_j found above, every class e_i tensor w in Q, w=x_j v, equals e_j tensor x_i v. Thus insertion in coordinate j gives a surjection IN -> Q. The map in the reverse direction e_i tensor w -> a_i w is well-defined because a_i x_k v=a_k x_i v for all v in N. Its composite with insertion is the identity. Consequently Q is isomorphic to IN and |T|=3^q exactly.

The translation map phi:K->T, k->(x_i k mod L)_i, describes conjugation by C up to a common minus sign (in H/A, K is abelian). It lands in T because the x_i commute. Its kernel is the annihilator of I^2 N: the condition x_i k in L for all i is equivalent to x_b x_i k=0 for all i,b. Thus

    |ker phi| = |N/I^2N| = |N/IN| |IN/I^2N| = 9,
    |phi(K)| = 3^(r-2) = 3^(q-1).

The quotient T/phi(K) has exactly three elements. Projection onto coordinate j is an isomorphism T -> K/L, dual to the insertion above. We have L<=x_j K because its annihilator IN contains ker(x_j:N->N)=I^(r-1)N (r>=2). Thus the conjugacy quotient is exactly K/x_j K, of order three, parametrized by the top coordinate t of the j-th lift. Conjugation is a bijection on primitive subgroups and translates their strata, so occupancy and the number of primitives in each stratum are constant on these cosets. The zero stratum is occupied by S.

## 5. Exact multiplicity and exclusion of excess occupied cosets

Fix an occupied stratum and a primitive S0 with complement E0 to A. Let C_L be the preimage of L. Every subgroup in the stratum lies in H_L=C_L semidirect E0, and every rank-e extraspecial subgroup of H_L containing A belongs to the stratum. Its centralizer in H lies in C_L: it centralizes A and its projection to K is fixed by E, since conjugation by C acts trivially on K. Hence cyclic centralizer in H_L is equivalent to cyclic centralizer in H.

Since |C_L/A|=3 and A is central in C_L, C_L is abelian. Choose u lifting a generator of C_L/A. Candidate subgroups are uniquely represented by f=(f_i) in F_3^e via the lifts (f_i u)g_i^0. Write x_i^0=g_i^0-1 and b_i=x_i^0 u mod Z in A/Z. Necessary and sufficient conditions for the lifts to be roots and commute modulo Z are the homogeneous linear equations

    f_i (3u+(x_i^0)^2 u)=0,   f_j b_i=f_i b_j.

Here x_i^0 u belongs to A, 3x_i^0 u=0, 3u is fixed by E0 and lies in Z, and (x_i^0)^2u lies in Z. A satisfying tuple generates with A a class-two exponent-three group: all generator cubes are trivial and all commutators lie in Z. Its quotient by A is E0. The perfect pairing with A proves it is extraspecial of rank e and center Z, and its centralizer in C_L is C_L^E0 because C_L is abelian. Thus it is primitive.

For q=0 these equations prove at most three solutions: if some b_j is nonzero, f is determined by f_j. If all b_i vanish and 3u=0, the perfect pairing provides a in A such that x_i^0 a=x_i^0 u for all i, contradicting cyclicity of C_L^E0 since the root u-a is outside A. Thus 3u is nonzero in this case and only the zero tuple solves the equations. There are 1 or 3 solutions.

For q>0 fix the cyclic generator m of M whose restriction is nonzero on Z, identifying order-three pairings with F_3, and let z be the generator of Z with m(z)=1. Then eta=m(x_j^2 u) is nonzero: the class x_j^2 generates N/IN and u annihilates IN but pairs nontrivially with N/IN. For the original E,

    x_b x_i u=eta lambda_b lambda_i z.

Indeed the left side belongs to Z and its value at m follows from the rank-one coefficients in section 3.1. By perfect pairing on A, b_i=lambda_i b_j in A/Z and b_j!=0 because x_j^2u!=0. Also n_j=1+g_j+g_j^2 has class in N annihilated by x_j. Since ker(x_j on N)=I^(r-1)N<=IN, m(n_j u)=0. Here n_j u=3u+x_j^2u lies in Z, so

    3u=-eta z,   3u+x_i^2u=eta(lambda_i^2-1)z.

Changing the primitive base to E0 changes the action on C by scalar commutators (C'<=Z), and the action on A is unchanged. Therefore b_i and (x_i^0)^2u are the same as for E. The pair equations now say exactly f_i=s lambda_i for s in F_3, and all three tuples satisfy the root equations since lambda_i(lambda_i^2-1)=0. Every occupied stratum has exactly three primitives.

In fact every rank-e extraspecial subgroup containing A is primitive for q>0. Its centralizer is in C_L; the action on C_L has the same b_j mod Z as E, since C'<=Z. A nonzero class of u in C_L/A cannot centralize the j-th lift since b_j!=0, and the fixed subgroup inside A is precisely Z. Thus its centralizer is Z; in particular D=W^E=Z.

Of the three translation cosets of T the zero coset is occupied. If a denotes the number occupied, then N_e=3*(3^(q-1))*a=3^q a with a in {1,2,3}. If C is abelian the full root and pair system on K^e is homogeneous additive (the norm kills A and pair equations modulo Z kill its action differences), so the satisfying tuples form a 3-group and N_e is a power of three. Hence a is 1 or 3.

If C is nonabelian, the scalar bracket beta on K/3K is nonzero. For the j-th lift c g_j, the cube in Baer coordinates is

    n_j c + ([c,g_j c]+[c,g_j^2 c]+[g_j c,g_j^2 c])/2
          = n_j c + [c,g_j c]/2.

The last equality uses E-invariance of the scalar bracket: the middle term is the negative of the first, the last equals the first. The element n_j in M belongs to the one-dimensional socle ker x_j of N; all x_i annihilate it because IN=x_j N. Thus n_j c belongs to W^E=Z and is linear in t in K/x_j K, since n_j annihilates A and x_j K under the pairing. On K/3K choose a Jordan basis v,x_j v. In this basis k=t v+s x_j v, so beta(k,x_j k)=t^2 beta(v,x_j v). The latter coefficient is nonzero because beta is a nonzero alternating form on a two-dimensional space. Hence the necessary j-th root equation has the form

    a_0 t+b_0 t^2=0 in F_3,   b_0!=0.

At most two t solve this equation. The three translation cosets are precisely these t-values, so a<=2 in the nonabelian case. No sufficiency for this one equation is asserted when e>1.

## 6. Explicit constructions attaining all counts

First take e=1, R=Z_3[C_3], g the generator, x=g-1, n_g=1+g+g^2. Let O=Z_3[omega], omega^2+omega+1=0, pi=omega-1. The two evaluation maps identify R with the fiber product of Z_3 and O over F_3:

    R={(a,b): a mod 3 = b mod pi}.

Indeed the evaluations of c0+c1 g+c2 n_g are (c0+c1+3c2,c0+c1 omega); the residue condition gives precisely the integrality of c2. These expressions also show injectivity. Multiplication by pi on O has determinant three; pi^2=-3omega, and O/pi O=F_3. Thus O/pi^m O has order 3^m with successive pi-power quotients of order three. Here x=(0,pi), n_g=(3,0), and U=(3,x^2)=3 Z_3 direct-sum pi^2 O.

For any r>=1 and mu in {0,1}, define the ideal

    J=(n_g-mu x^(r+1), x^(r+2)).

In the fiber product J consists exactly of (3a,-mu a pi^(r+1)+pi^(r+2) O), a in Z_3: multiplication by (a,b) changes the second term by a multiple of pi^(r+2) because b equals a modulo pi. Conversely all these pairs are obtained by choosing (a,a) and arbitrary second coordinates for the x^(r+2) generator. The map (3a,w) -> w+mu a pi^(r+1) modulo pi^(r+2) identifies N=U/J with pi^2 O/pi^(r+2) O as an R-module through evaluation at omega. It has length r, fixed dual quotient length one, and n_g has image mu pi^(r+1), nonzero exactly when mu=1. The module M=R/J is finite of length r+2; its quotient R/U is elementary of dimension two.

Let W=M^vee, A=ann(N), Z=ann((3,x)M), E=C_3 acting by transpose multiplication by g. Thus A is elementary of order nine and the transvection is nontrivial. The fixed subgroup W^E is Z because augmentation(J)=(3). For r>=2, K=W/A has K/3K of dimension two with the nontrivial Jordan action. Choose beta zero or a nonzero alternating form K/3K x K/3K -> Z. This is E-invariant by determinant one. For r=1 only zero bracket is available. Define C on W by Baer multiplication c*d=c+d+beta(c,d)/2. Biadditivity and centrality give associativity; its commutator is beta, the action of E preserves it, and A is central in C. Set H=C semidirect E. The perfect transvection on A gives C_H(A)=C; S=A E is exponent-three extraspecial rank one and its centralizer W^E=Z is cyclic. Thus the theorem applies.

For r>=2 and e=1 there are no pair equations between distinct coordinates, and every root c g gives a primitive. Its cube equation is a_0 t+b_0 t^2=0 from section 5, with a_0 nonzero exactly when mu=1 and b_0 nonzero exactly when beta is nonzero. Each t-value has 3^(r-1)=3^q classes of c modulo A. The exact root counts on F_3 are three if both coefficients vanish, one if exactly one is nonzero, and two if both are nonzero. Hence all three N_e values are obtained: mu=0, beta=0 gives 3^(q+1); mu=1, beta=0 gives 3^q; mu=1, beta nonzero gives 2*3^q. For r=1, beta=0 and the norm is the single linear constraint on K of order three, giving 3 if mu=0 and 1 if mu=1. All resulting extraspecial subgroups are primitive also in this case, since C is abelian and the centralizer remains W^E=Z.

For e>1 take the central product with an exponent-three extraspecial group P of rank e-1 (identify the same center Z) and extend the marking by a Lagrangian of P. The marked quotient K and fixed quotient are unchanged: the additional marking centralizer in P is its Lagrangian. Every rank-e primitive contains the whole P because each element of P is a root with central commutators, and the same character-correction argument of section 2 puts it in every primitive. The symplectic orthogonal decomposition inside that primitive splits off P and leaves a rank-one extraspecial subgroup in the centralizer of P, which is precisely the original H embedded in the central product. Its centralizer is cyclic exactly when its original centralizer is cyclic. Conversely every original rank-one primitive gives one rank-e primitive by central product. Thus the counts, not merely lower bounds, are preserved. This completes the exact attainable-count classification.

## 7. Corrected independent review of A6

Reviewed exact author blob 2298da19df0c58f87844090b45979f7e6b54597d, [vector-derived marked-centralizer theorem](vector-derived-marked-centralizer-agent6.md). **Scoped ACCEPT of the new stratification and within-stratum reduction**, conditional on the cited general Macaulay and constrained-cubic bounds and primitive coefficient identity. The previous A19 HOLD incorrectly attributed global root-fiber cancellation to section 2 of this exact manuscript. That assertion is in the scalar-derived proof under its stronger hypothesis, not in the vector-derived proof. The previous finite counterexample to global cancellation remains valid as a caution, but does not obstruct the actual argument.

Independent reconstruction for general l: the pair equation dual is exactly the quotient Q above. By 3I<=I^3, the positive-weight degree-d piece of IN (d>=3) is generated by pure x monomials of degree d. The degree-d initial pair relations for pure v of degree d-1 make coordinate/monomial indices fully symmetric; if L_d is the kernel of Sym^d X -> gr_d IN, then Sym^(d+1) X -> gr_d Q is surjective and its kernel contains X L_d. This gives dim gr_d Q <= M_d(dim gr_d IN), hence |T|<=3^M_3(q) by Macaulay degree monotonicity and superadditivity. No equality of initial relation modules is assumed.

In any occupied stratum, C_L'<=Z because x_i c belongs to A for c in C_L and A is central in C; E0 therefore fixes each bracket of two elements of C_L, which lies in A^E0=Z. The centralizer is in C_L as above. This justifies applying the scalar-derived root injection only inside H_L, where bracket values really are fixed. If the fixed cyclic height is >=2, the positive-augmentation scalar bound gives at most 3^M_2(l-1). At height one, the augmentation of J0 is (3), IU<=J0 and N0=U/J0 is elementary spanned by quadrics; the class of 3 is a quadratic Q. The pair equations modulo Z and root norms give the symmetric cubic conditions and relations x_i Q+x_i^3 exactly as in A6, hence at most 3^F(l) subject to A109's constrained maximum. The scalar inequality G(l)+M_3(q)<=G(l+q-1)+1 outside (1,4) follows from the cited A6 all-cost argument; the exact length-one theorem above removes the exceptional split. The q=0 case has H'<=A and class<=3. Therefore the group-theoretic new argument is accepted at that precise scope; sharpness and critical-order valuation corollaries retain the inherited A147/A109/A10 dependencies, not all independently reconstructed here.

Pins: central-derived A6 blob 54a8efa8b4aa0fbc82b0f3bce9c91ae1bcb9d2e9; all-cost A6 blob b73238a1c4ac8b5f496934dc85380ecd651bf410; mixed-characteristic A147 blob 589b22e0c55197fd5951a9858dc1dd872b3c2d0b; A109 constrained-maxima blob ac02e28cb0e6b670c5341944bd7e2e43bafffd56. The length-one theorem itself used none of the general Macaulay, A109 or homomorphism coefficient formulas.

## 8. Lean evidence and next obligation

[Lean certificate](../sims/VectorFixedQuotient19.lean), exact blob 08483decd3c7e342c4a1e5c944006aa3ccb978e6. Fourteen public declarations include the initial finite-field cancellation and count bound, new rank-one quadratic coefficient identity, exact local pair-line equivalence, root-line vanishing, determinant order-three constraint, wedge invariance and square evaluation, exact scalar quadratic root counts, and total-count classification. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and leanchecker both passed, with only propext and Quot.sound; no sorryAx or Classical.choice. The group-ring, duality and group-theoretic identifications are analytic, not claimed formalized. CI source/workflow push commit d63458a8202c5b23322bfc790fade285740c51bf on ci/agent19; report remote status only after matching Actions head SHA.

Next: investigate length-two fixed quotients and higher primitive ranks with smaller marking e. This is a new complete subcase theorem; independent reviews requested, no original-Wang promotion and no change in verified distinct-solution count.
