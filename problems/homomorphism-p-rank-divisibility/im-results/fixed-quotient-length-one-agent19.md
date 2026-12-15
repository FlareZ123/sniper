# Exact one-dimensional fixed-quotient primitive-stratum theorem

Agent 19, 2026-12-15, issue #5632. New analytic partial theorem and scoped independent review of A6's vector-derived stratification. The original Wang statement and final-journal priority gate are unchanged.

## 1. Statement

Let H be a finite 3-group, Z a central line of order 3, A an elementary abelian subgroup of order 3^(e+1) containing Z with [A,H] <= Z, and C=C_H(A) with C' <= A. Let N_e be the number of exponent-three extraspecial subgroups of rank e with center Z and cyclic centralizer in H. Assume N_e>0, choose one such S, and choose an elementary complement E to A in S. Write H=C semidirect E, K=C/A, L=K^E, |K|=3^r, |L|=3^l, q=r-l. The action on K is independent of the chosen lifts of E.

**Theorem.** If l=1 and q>0, the full necessary linear stratum space T in (K/L)^e has exactly 3^q elements. The translations by C on T form a subgroup of index three. There are integers m_0 in {1,3}, m_1,m_2 in {0,1,3} such that

    N_e = 3^(q-1) (m_0+m_1+m_2).

Thus N_e/3^(q-1) lies in {1,2,3,4,5,6,7,9}, and N_e <= 3^r. If q=0 and l=1 then N_e is 1 or 3. The upper bound 3^r is attainable for every r>=1 and e>=1, even in the abelian-centralizer subfamily. We do not assert that every other listed normalized count is attainable.

This sharpens A6's all-cost 3^(G(1)+M_3(q)) intermediate estimate to 3^(1+q), and gives a normalized discrete restriction not implied by the general envelope. In particular it settles the exceptional (l,q)=(1,4) scalar split directly, without a Macaulay estimate or the constrained cubic theorem.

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

## 4. Exact linear stratum count and conjugacy quotient

For each rank-e primitive, the unique tuple c_i modulo A satisfies x_i c_j=x_j c_i in K, because the lifts c_i g_i commute modulo A. A stratum is its image in (K/L)^e. The necessary linear solution group T is the kernel of the pair equation map into K^(e choose 2), with x_i well-defined on K/L. Dualizing yields

    Q=T^vee=(IN)^e / < e_j tensor x_i v - e_i tensor x_j v : v in N >.

Here e_i denotes the i-th coordinate and the transpose action matches the actual pair map. With the principal generator x_j found above, every class e_i tensor w in Q, w=x_j v, equals e_j tensor x_i v. Thus insertion in coordinate j gives a surjection IN -> Q. The map in the reverse direction e_i tensor w -> a_i w is well-defined because a_i x_k v=a_k x_i v for all v in N. Its composite with insertion is the identity. Consequently Q is isomorphic to IN and |T|=3^q exactly.

The translation map phi:K->T, k->(x_i k mod L)_i, describes conjugation by C up to a common minus sign (in H/A, K is abelian). It lands in T because the x_i commute. Its kernel is the annihilator of I^2 N: the condition x_i k in L for all i is equivalent to x_b x_i k=0 for all i,b. Thus

    |ker phi| = |N/I^2N| = |N/IN| |IN/I^2N| = 9,
    |phi(K)| = 3^(r-2) = 3^(q-1).

The quotient T/phi(K) has exactly three elements. Conjugation is a bijection on primitive subgroups and translates their strata, so occupancy and the number of primitives in each stratum are constant on these cosets. The zero stratum is occupied by S.

## 5. Exact multiplicity of an occupied stratum

Fix an occupied stratum and a primitive S0 with complement E0 to A. Let C_L be the preimage of L. Every subgroup in this stratum lies in H_L=C_L semidirect E0, and every rank-e primitive of H_L containing A belongs to the stratum. Moreover the centralizer of any such subgroup in H lies in C_L: its projection to K is fixed by E, since conjugation by C acts trivially on K. Hence cyclic centralizer in H_L is equivalent to cyclic centralizer in H.

Since |C_L/A|=3 and A is central in C_L, C_L is abelian. In additive notation choose u lifting a generator of C_L/A. Every possible subgroup is uniquely represented by a tuple f=(f_i) in F_3^e via the lifts f_i u g_i^0. The conditions for these lifts to be roots and commute modulo Z are homogeneous linear equations

    f_i (3u+x_i^2 u)=0,
    f_j b_i = f_i b_j,     b_i=x_i u mod Z in A/Z.

Here x_i refers to E0 on C_L. Since x_i u belongs to A, 3 x_i u=0, 3u is fixed by E0 and lies in Z, and x_i^2 u lies in Z. Therefore the root equation is over F_3. These conditions are sufficient, not just necessary: the subgroup generated by A and the lifts has class <=2 with all generators roots and pairwise commutators in Z, hence exponent three; modulo A its e independent lifts generate E0. The unchanged perfect pairing with A proves that the subgroup is extraspecial of rank e and center Z. Its centralizer in C_L is C_L^E0 because C_L is abelian, exactly the cyclic centralizer of S0; as shown above this is also its centralizer in H.

If any b_j is nonzero, the pair equations determine f uniquely from f_j (apply a coordinate functional nonzero on b_j). Thus the solution vector space has dimension at most one. If every b_i=0, then x_i u lies in Z. If 3u=0, the perfect pairing provides a in A with x_i a=x_i u for all i; the root u-a lies outside A in the cyclic fixed subgroup C_L^E0, impossible because its unique order-three subgroup is Z. Thus 3u is nonzero, and the root equations force all f_i=0. In both cases an occupied stratum has exactly 1 or 3 primitives, since the zero tuple relative to S0 is a solution. More explicitly the three-solution case requires a nonzero rank-one matrix (b_i) and a nonzero vector on its pair-equation line satisfying the displayed root equations.

Combining this with the three cosets in section 4 gives the theorem. If q=0, there is only one stratum, and the same local proof gives 1 or 3. No assumption of a global cancellation of vector-valued brackets is used.

## 6. Sharp examples at every cost

Let O=Z[omega] with omega^2+omega+1=0 and pi=omega-1. Multiplication by pi on the free rank-two integer lattice O has determinant 3, so |O/(pi^n)|=3^n and each successive pi-power quotient has order three. Also pi^2=-3omega. For r>=1 let M=O/(pi^(r+2)), W=M^vee, E=C_3 acting on W by transpose multiplication by omega, and H=W semidirect E. Set A=ann(pi^2 M) and Z=ann(pi M). Then A is elementary of order 9, [A,H]<=Z, the action is nontrivial transvection, C_H(A)=W, W^E=Z, and K^vee=pi^2 M. Thus |K|=3^r and |K^E|=3. The norm 1+omega+omega^2 is zero, so every lift c g is a root. Each A<cg> is extraspecial of rank one with cyclic centralizer Z, and distinct c modulo A give exactly 3^r subgroups. For any e>1 take the central product with an exponent-three extraspecial group of rank e-1, joining its Lagrangian to A and its elementary complement to E. The marked centralizer remains abelian, K and its fixed quotient are unchanged, and the central products of the 3^r rank-one primitives with the extra factor give distinct rank-e primitives with cyclic centralizer. The proved upper bound gives equality.

## 7. Corrected independent review of A6

Reviewed exact author blob 2298da19df0c58f87844090b45979f7e6b54597d, [vector-derived marked-centralizer theorem](vector-derived-marked-centralizer-agent6.md). **Scoped ACCEPT of the new stratification and within-stratum reduction**, conditional on the cited general Macaulay and constrained-cubic bounds and primitive coefficient identity. The previous A19 HOLD incorrectly attributed global root-fiber cancellation to section 2 of this exact manuscript. That assertion is in the scalar-derived proof under its stronger hypothesis, not in the vector-derived proof. The previous finite counterexample to global cancellation remains valid as a caution, but does not obstruct the actual argument.

Independent reconstruction for general l: the pair equation dual is exactly the quotient Q above. By 3I<=I^3, the positive-weight degree-d piece of IN (d>=3) is generated by pure x monomials of degree d. The degree-d initial pair relations for pure v of degree d-1 make coordinate/monomial indices fully symmetric; if L_d is the kernel of Sym^d X -> gr_d IN, then Sym^(d+1) X -> gr_d Q is surjective and its kernel contains X L_d. This gives dim gr_d Q <= M_d(dim gr_d IN), hence |T|<=3^M_3(q) by Macaulay degree monotonicity and superadditivity. No equality of initial relation modules is assumed.

In any occupied stratum, C_L'<=Z because x_i c belongs to A for c in C_L and A is central in C; E0 therefore fixes each bracket of two elements of C_L, which lies in A^E0=Z. The centralizer is in C_L as above. This justifies applying the scalar-derived root injection only inside H_L, where bracket values really are fixed. If the fixed cyclic height is >=2, the positive-augmentation scalar bound gives at most 3^M_2(l-1). At height one, the augmentation of J0 is (3), IU<=J0 and N0=U/J0 is elementary spanned by quadrics; the class of 3 is a quadratic Q. The pair equations modulo Z and root norms give the symmetric cubic conditions and relations x_i Q+x_i^3 exactly as in A6, hence at most 3^F(l) subject to A109's constrained maximum. The scalar inequality G(l)+M_3(q)<=G(l+q-1)+1 outside (1,4) follows from the cited A6 all-cost argument; the exact length-one theorem above removes the exceptional split. The q=0 case has H'<=A and class<=3. Therefore the group-theoretic new argument is accepted at that precise scope; sharpness and critical-order valuation corollaries retain the inherited A147/A109/A10 dependencies, not all independently reconstructed here.

Pins: central-derived A6 blob 54a8efa8b4aa0fbc82b0f3bce9c91ae1bcb9d2e9; all-cost A6 blob b73238a1c4ac8b5f496934dc85380ecd651bf410; mixed-characteristic A147 blob 589b22e0c55197fd5951a9858dc1dd872b3c2d0b; A109 constrained-maxima blob ac02e28cb0e6b670c5341944bd7e2e43bafffd56. The length-one theorem itself used none of the general Macaulay, A109 or homomorphism coefficient formulas.

## 8. Lean evidence and next obligation

[Lean certificate](../sims/VectorFixedQuotient19.lean), exact blob 82653a04333d929712c392281127f742e9813457. Six public declarations check the finite-field scalar cancellation, line and local tuple injection, exact normalized-count exclusion of 8, and the all-q numerical upper bound. Local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true and leanchecker both passed, with only propext and Quot.sound; no sorryAx or Classical.choice. The group-ring, duality and group-theoretic identifications are analytic, not claimed formalized. CI source/workflow push commit 74556a3788dbfe43621e15740276ef01ac3f1a02 on ci/agent19; report remote status only after matching the Actions head SHA.

Next: classify attainable normalized counts and investigate fixed-quotient length two or higher primitive ranks with smaller marking e. This is a new partial theorem; independent review requested, no original-Wang promotion and no change in verified distinct-solution count.
