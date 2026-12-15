# Polynomial rebasing across the pure kernel: normal rank k-1 at the +9/+10 frontier

Agent 10, 2026-12-15, issue #5632. Author-level analytic companion theorem, independent review and external priority pending.

**Theorem.** For k>=5, a finite 3-group H of order at most 3^(2k+7) containing a normal exponent-three extraspecial P_s of rank s>=k-1 cannot realize a nonzero constant a(H) with k^2+9<=v_3(a(H))<(k+1)^2. Equivalently it cannot attain these strict-window Hom offsets for d>j. The rank >=k cases were proved in the preceding directional and arbitrary-quotient papers. The new case s=k-1 is proved below by a general low-class polynomial rebase identity, an order-eight quotient bound, and the directional high-class estimate.

Inputs: [A5 projection and stabilization](extraspecial-index-p-agent5.md) (blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664), [A5 shear prolongation](shear-prolongation-agent5.md) (94159d38f47deb8567bb30e2e29dfc221e05281d), [A109 cubic bounds](ternary-small-offsets-agent109.md) (9c36ee4079ee7eea4ee30dc1943ea29bc9989fe4), [A10 directional minors](ternary-normal-index729-agent10.md) (67e6e0173d9b23e4df6b5e92a6b4135f7b18aca3), [A10 elementary quotient](ternary-normal-elementary-index729-agent10.md) (original 4be63c0e37ba2fda27e4d887d80d9e3ee91ea64b), [A10 arbitrary quotient](ternary-normal-all-index729-agent10.md) (3c7e8907a2a5b5d492e09a9400b6879108c433c0).

## 1. Exact local polynomial with nondegenerate kernel

Write P=P_s, Z=P', Q=H/P, D the subgroup of pure symplectic lifts of Q, and K the kernel of Q->Sp(P/Z). Then D->Q has kernel Z, and D_K=C_H(P). For elementary U<=Q let H_U be its preimage, call U low if H_U has class<=3, and write A_U for its projection contribution to a(H). For a low U, the action is a commuting shear space, with joint isotropic image W. Put E=U intersect K, h=dim E, t=dim U/E, and r=h+t. In the pure-lift extension over U, the cube functional alpha is linear and central commutator form omega alternating.

Let N be the full-contraction tensor count of the faithful image U/E with its induced ternary cube functional, defined to be zero if alpha|E!=0 or the joint image has dimension !=t. In the remaining case let 2q=rank omega|E. We claim the exact formula

    A_U / [(-1)^s 3^(s^2)] =
      (-1)^h 3^(ht+h(h-1)/2) N product_(j=0)^(q-1) (1-Y/3^(2t+2j)),
    Y=3^(2s).                                                     (1)

For N=0 the right side is zero. Indeed use the vector equations in the preceding elementary-quotient proof: in symplectic coordinates W + W* + V0, where dim V0=2(s-t), a surviving commuting root tuple has W*-coordinates giving an isomorphism U/E -> W*, zero on E. The faithful shear contraction equations and cube equations give exactly N possibilities. For each of these, choose a basis of U with the t nonkernel vectors first. The V0-components of the E-vectors form a map z:E->V0. Their mutual commutation requires z to pull back the alternating form to -omega|E. The common centralizer in P is a graph, over the perpendicular of z(E) in V0: its W-component is determined by the t independent W*-coordinates of the nonkernel actors, and the E-vectors impose exactly the additional perpendicular equations. The restricted form is the V0 form. Consequently its coefficient is nonzero precisely when z(E) is nondegenerate. In that case ker z=rad omega|E and dim z(E)=2q, so the number of such maps is |Sp(2(s-t),3)|/|Sp(2(s-t-q),3)|. If q>s-t there are no maps; the polynomial product in (1) then has a zero factor at the stated Y, so the formula still applies.

The t nonkernel V0-components can be chosen arbitrarily (3^(2(s-t)t)). Their W-components solve the central commutation equations by independent W*-coordinates: prescribed off-diagonal skew part, arbitrary diagonal and symmetric part, giving 3^(t(t+1)/2) choices. The cross commutation equations with E uniquely determine every kernel W-component. Central choices are already cancelled by the projection convention. The common centralizer is P_(s-t-q), coefficient (-1)^(s-t-q)3^((s-t-q)^2). Multiply these factors and the projection factor (-1)^r 3^(r(r-1)/2). Use

    |Sp(2n,3)|=3^(n^2) product_(i=1)^n(3^(2i)-1).

The powers 3^((s-t)^2-(s-t-q)^2) from the embedding count cancel the corresponding centralizer square difference. The remaining exponent is s^2+ht+h(h-1)/2; signs and products give (1).

Summing the right sides as formal polynomials defines a low-class polynomial L_(H,P)(Y). Its actual value, multiplied by (-1)^s3^(s^2), is the low sum of a(H); high terms are not part of this polynomial. The polynomial can also be evaluated after stabilizing H and P by a central extraspecial factor, since the shear action is unchanged.

## 2. Coefficientwise rebasing identity

For l>=0, let S_l be the elementary 2l-dimensional subgroups B<=K whose pure preimage over Z is exponent-three extraspecial P_l; B=1 for l=0. For B in S_l let G_B be the preimage in H of the pointwise centralizer C_Q(B). The enlarged base P_B=P*P_l is normal in G_B. More precisely, every pure actor above C_Q(B) induces an inner automorphism on the pure P_l, because it fixes B and Z. Correct it by a P_l-element to centralize that P_l. Thus the pure actor group over C_Q(B) is P_l centrally multiplied by its centralizer, and C_Q(B) is a direct product of B and the centralizer modulo Z. In particular elementary U' in C_Q(B)/B have elementary full inverse images U containing B, and these are exactly the elementary U containing B. Low status is unchanged because H_U is the same group viewed relative to the larger base. On the enlarged base the action is the old shear action on P plus the identity on P_l. The kernel dimension in U' is h-2l, the faithful image and N are unchanged, and the kernel form has rank 2(q-l); the cube functional agrees on the orthogonal complement since P_l consists of roots and the pure extension over U is class two.

Write c_l(H,P) for the coefficient of Y^l in L_(H,P). We prove

    c_l(H,P) = (-1)^l 3^(l^2) sum_(B in S_l) c_0(G_B,P_B).       (2)

To see this termwise, fix low U with alpha|E=0 and nonzero N. The number of nondegenerate 2l-subspaces B of E is

    D_l = 3^(2l(h-q-l)) [q choose l]_9,

where the bracket is the Gaussian coefficient with field size 9. Indeed project to the nondegenerate quotient E/rad omega, choose a nondegenerate subspace there (symplectic group orbit), and lift by any linear graph into the radical. In (1), the degree-l coefficient of the product is

    (-1)^l 3^(-2tl-l(l-1)-2l(q-l)) [q choose l]_9.

This is the elementary symmetric polynomial in 1,1/9,...,1/9^(q-1), with the usual Gaussian expansion (also obtained inductively by adding the last variable). Multiplying by the preceding 3-power in (1), its magnitude equals

    3^(l^2) D_l 3^((h-2l)t+(h-2l)(h-2l-1)/2) N.

The sign is (-1)^(h+l). Each B counted by D_l is in S_l. The last signed factor with sign (-1)^(h-2l)=(-1)^h is exactly the constant term for U/B in the enlarged-base formula (1). Summing first over B yields (2). Terms with alpha|E!=0 cause no discrepancy: any such B is cube-zero, so the descended cube functional on E/B is still nonzero. Likewise terms failing the full-contraction condition vanish before and after rebasing. This proves integrality, in particular 3^(l^2)|c_l, without any restriction on the quotient order or splitting.

## 3. Constant term and primitive kernel subgroups

For l=0 the local polynomial weight is independent of omega. If there is a central line ell<=K intersect Z(Q) whose pure lifts are roots, group low U by T=U ell. The low property and tensor count are unchanged by adjoining ell. For any T of rank r=t+h containing ell, the other U in that fiber are its 3^(r-1) complements of ell. They have kernel dimension h-1, and all their cube constraints and N agree with T (alpha|ell=0). The identity

    3^(r-1) 3^((h-1)t+(h-1)(h-2)/2)
      =3^(ht+h(h-1)/2)

and the opposite signs cancel each fiber, even when omega is nonzero. Hence c_0=0.

If there is no such line, the normal-kernel lemma of the arbitrary-quotient proof shows K is trivial or cyclic with a unique order-three line of nonzero pure cube. If K=1, c_0 is the sum of constrained full-contraction counts over low elementary subgroups of faithful Q. If K is cyclic nontrivial, its unique order-three line ell is central; terms containing ell are zero and grouping complements sums their tensor counts over all induced cube functionals. Each elementary subgroup of Q/K admits at most one elementary lift containing ell, by the cyclic norm valuation-one argument in that proof. Thus c_0 is a nonnegative sum of ordinary full-contraction counts on a subset of the low elementary subgroups of Q/K. In particular c_0>=0 in all cases. Formula (2) also gives the alternating coefficient signs.

For B in S_l, if c_0(G_B,P_B) is nonzero its kernel C_K(B)/B is trivial or cyclic with the height property. Equivalently the centralizer C_C(P_l) in C=C_H(P) is cyclic (including Z), by the pure central-product splitting above: if its quotient by Z is cyclic, the central extension is abelian, and the nonzero cube on its unique order-three quotient line forces a cyclic group of one higher order. Conversely if this centralizer is cyclic, its root subgroup is Z, so the kernel has no central root line. Call such B primitive. The equivalence for nonzero coefficient only uses the forward implication; the backward assertion needed below is for trivial action, where the faithful quotient is trivial and c_0=1.

Here is a useful independent count of primitive planes. Let |K|=3^a, so |C|=3^(a+1). Apply (1)-(2) to C*P_n with base P_n, all actions trivial, all elementary projection terms low. The low polynomial is exactly A5's stabilization polynomial Phi_C by equality at all sufficiently large n. Its degree-one coefficient is -3 times the number of primitive planes in C/Z, since the rebased constant term is 1 exactly when the pure centralizer is cyclic, otherwise zero. If C has class>=3, A5's no-maximal-plane recurrence gives Phi_C(Y)=-Y sum_x Phi_(C_C(x,e))(Y). Each constant term is either zero or one (class<=2 gives a nonzero constant only for root subgroup Z; class>=3 has zero constant). The number of normalized xZ is at most 3^(a-1). If C has class<=2, its stabilization polynomial is zero or a signed monomial with degree-one coefficient of magnitude 3. Thus for a>=2 the number of primitive planes is at most 3^(a-2). This argument avoids enumerating C and does not assume any primitive plane is normal in the full group.

## 4. Faithful actor counts through order 3^8

Extend the symmetric polar and alternating cover recurrences of the preceding A10 papers to log order m<=8. For elementary actors the direct low bounds are 3^delta, where constrained delta=[0,1,2,3,4,6,8,11,13], ordinary delta=[0,1,2,4,5,7,10,11,13]. For m>=7 these use only ordinary Macaulay M(m) (M(7)=11,M(8)=13), so no unproved constrained maximum is assumed.

For a high elementary actor use the nonzero symmetric form on I^2/I^3 from the preceding proof. For nondegenerate rank r=1..8 the pairs (Witt index w, number of maximal totally isotropic subspaces n) are

    1:(0,1); 2:(0,1),(1,2); 3:(1,4); 4:(1,10),(2,8);
    5:(2,40); 6:(2,280),(3,80); 7:(3,1120);
    8:(3,22960),(4,2240).

The two added ranks follow from the same recurrence Z_r=3Z_(r-2)+2*3^(r-2) for the number of isotropic vectors, and n_r(3^w-1)=(Z_r-1)n_(r-2), counting incident lines. Cover by maximal isotropic subspaces, bounding each by the elementary actor bound in dimension m-r+w. For arbitrary actors, abelian non-elementary groups descend to Omega_1; nonabelian actors are covered by the preimages of maximal isotropic subspaces of the nonzero alternating form on the Frattini quotient. For rank 2b this gives product_(i=1)^b(3^i+1) subgroups of log order m-b, with b<=floor((m-1)/2). All weights are nonnegative, so these covers give upper bounds regardless of overlaps.

The following tables are inductively valid; rows indexed by m=0,...,8, f for elementary actors and g for arbitrary actors:

    f_c = [1,3,9,27,81,729,6561,177147,1594323]
    f_o = [1,3,9,81,243,2187,59049,177147,1859760]
    g_c = [1,3,9,36,144,1440,6561,177147,1612800]
    g_o = [1,3,9,81,324,3240,59049,362880,3628800].

Every induction inequality is checked by the accompanying Lean scalar certificate. By section 3, for |Q|<=3^8 we have 0<=c_0<3^14.

For the linear coefficient use (2), and put |K|=3^a, |Q/K|=3^b, a+b<=8. If a<2 there are no planes. Otherwise there are at most 3^(a-2) primitive planes. For each such B the faithful quotient of G_B/P_B embeds in Q/K; its constant term is bounded by max(g_c(b),g_o(b)). In the case a=2, B=K and the kernel after rebasing is trivial, so the sharper g_c(6) applies. Thus

    |c_1| <= 3*g_c(6) if a=2;
    |c_1| <= 3^(a-1) max(g_c(8-a),g_o(8-a)) if 3<=a<=8.

Monotonicity of the displayed tables is immediate. The maximum is 29160, strictly less than 3^10/2. For all degrees l>=2, (2) gives 3^(s^2+2sl)c_l divisible by 3^((s+l)^2), hence by 3^((s+2)^2).

## 5. High-class bound through index 3^8

The directional minor proof extends verbatim to r<=8: when the leading total has an exponent two, obtain u>=8, rank J_i>=10, rank J_i^2>=4. When it has only ones, its odd degree is at least five (possibly seven), so u>=15 and rank J_i>=14. The same comparison of lift exponents holds for r>=5: the difference is 14s+4r-169>0 for s>=15. Every high term vanishes for s<=7. For s>=8 use the old bound E_r(s)=(s-8)^2+2sr+r(r-1)/2-10(r-1)-4. For r=3,...,8 the Gaussian subgroup bounds at log order eight are

    25095280,75913222,25095280,896260,3280,1,

bounded by 3 to the respective powers 16,17,16,13,8,0. At s=8 each E_r+the indicated exponent for r<8 is <=E_8-5 (direct finite arithmetic); increasing s only improves the difference by 2(8-r) per step. Hence the high sum C satisfies

    |C| <= (1+5/3^5) 3^E_8(s) < 3^(s^2+19),
    E_8(s)=s^2+18.                                                (3)

This includes all smaller quotient orders without an elementary quotient assumption.

## 6. The rank k-1 exclusion

Let s=k-1>=4. The critical order bound gives [H:P_s]<=3^8. Modulo 3^((s+2)^2), by (2) the complete coefficient equals

    R = (-1)^s 3^(s^2)(c_0+3^(2s)c_1)+C.

The target lower endpoint is (s+1)^2+9=s^2+2s+10. The c_1 term has magnitude strictly less than half of 3 to this endpoint. The c_0 term is less than 1/81 of it (2s+10>=18), and the high sum is zero for s<=7 or less than 3^(9-2s) of it for s>=8, at most 3^-7. Thus |R|<3^((s+1)^2+9). If R=0, a(H) is divisible by 3^((s+2)^2). If R!=0, v_3(a(H))=v_3(R)<(s+1)^2+9, since the target lower endpoint is strictly below (s+2)^2. Both exclude the strict band. This proves the theorem without treating a valuation bound as a magnitude bound.

## 7. Scope and reproducibility

The analytic identity (2) is not limited to index 3^8, and may be useful for deeper ranks by controlling primitive subgroups and their faithful actor counts. The present complete new lane is normal extraspecial rank >=k-1. The unrestricted +9/+10 gap still requires nonnormal large extraspecial subgroups and groups with no normal extraspecial of rank >=k-1. The [Lean certificate](../sims/NormalRebase6561_10.lean) checks 13 named scalar declarations under Lean 4.36.0-rc2 with --trust=0 --error=hasSorry and warnings as errors; all passed locally with standard axioms only. This is not a full formalization of the group-theoretic proof. No original Wang source/count change. Independent review requested, particularly of the local symplectic embedding count and coefficientwise rebasing identity.
