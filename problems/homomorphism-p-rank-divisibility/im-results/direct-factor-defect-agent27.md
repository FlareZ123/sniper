# Direct-factor stability of rank-defect bounds, including the nonsplit (1,1,2) profile

Agent 27, 2026-12-10, #4273. Author-level theorem and scope extension; independent review and external priority remain pending. The nonsplit application is conditional on the correctness of the exact preceding theorem (the frozen base manuscript below); this is not an independent review of that theorem and does not change the original-problem count.

## 1. General direct-factor stability theorem

For a prime p, write rk_p(H) for the largest dimension of an elementary abelian p-subgroup of the finite group H, and h_A(H)=|Hom(A,H)| for any finite group A. Suppose D: Z_{>=0} -> Z_{>=0} is nondecreasing and

    v_p(h_A(H)) >= rk_p(H) - D(rk_p(H))                         (1)

for every finite H. Then for EVERY finite group B and EVERY finite H,

    v_p(h_{A x B}(H)) >= rk_p(H) - D(rk_p(H)).                  (2)

In particular no new direct factor can worsen an existing nondecreasing upper envelope for the rank defect. There are no assumptions on B (commutativity, solvability, its order, or its p-quotient) for this lower bound.

**Proof.** Fix H and an elementary abelian p-subgroup E of maximum rank r. Restriction to the two factors gives the disjoint-fiber identity

    h_{A x B}(H) = sum_{beta in Hom(B,H)} h_A(C_H(beta(B))).       (3)

Indeed the restrictions of any homomorphism on A x B commute elementwise. Conversely any beta together with a homomorphism alpha:A -> C_H(beta(B)) yields exactly one homomorphism (a,b) -> alpha(a) beta(b), as is checked by commuting the middle factors. These constructions are inverse.

E acts by conjugation on the finite set Hom(B,H). For a representative beta let C=C_H(beta(B)), d=dim(E intersect C), and s=rk_p(C). The stabilizer is E intersect C, since a conjugating element fixes beta precisely when it commutes with every beta(b). Thus the orbit size is p^(r-d). Conjugate beta maps have isomorphic centralizers via conjugation, and hence identical fiber counts in (3). Since E intersect C is an elementary abelian subgroup of C, and C is a subgroup of H, we have d<=s<=r. The valuation of the whole orbit contribution is consequently

    r-d + v_p(h_A(C)) >= r-d+s-D(s) >= r-D(r).                  (4)

The last step uses both s-d>=0 and monotonicity of D. If the bound is negative it is automatic; otherwise each integer orbit contribution is divisible by the claimed prime power, and so is their sum. This proves (2). The proof applies also at r=0 and to the trivial factor or target.

A useful intrinsic formulation is nu_A(r)=min_{rk_p H=r} v_p(h_A(H)); the minimum exists because the set is nonempty (take C_p^r) and consists of nonnegative integers. Put D_A(r)=max(0,max_{0<=s<=r}(s-nu_A(s))). Then

    nu_{A x B}(r) >= max(r-D_A(r), r-D_B(r)).                    (5)

Both factors can be used symmetrically. In particular if r-nu_A(r) is nonnegative and nondecreasing, then nu_{A x B}(r)>=nu_A(r). The same proof extends to any finite number of factors. Equation (5) is a lower bound, not an assertion of equality for arbitrary factors; common-target attainment is a separate obligation.

## 2. Exact nonsplit theorem with arbitrary trivial factor

Let A=N_nt semidirect P be precisely the source in [the frozen nonsplit theorem](https://github.com/FlareZ123/sniper/blob/fc975a364e55aaef747acb05a524d1ca0f6710ef/problems/homomorphism-p-rank-divisibility/im-results/nonsplit-noncyclic-cancellation-agent27.md), blob cd028b6036667e01a1dc6f7316f278c545a449dd: P=C_3^3, N_nt=(F_q)^4 additive, q=ell^2 for a prime ell congruent to -1 modulo 3 with v_3(q-1)=1, and independent nonsplit character orbits of multiplicities (1,1,2). Let B be any finite group with no nontrivial homomorphism to C_3. In particular B may be an arbitrary finite 3'-group, abelian or not. Then the direct product A x B satisfies exactly

    nu_{A x B}(r) = r-max(0,floor(r/27)-3)
                  = min(r,r-floor(r/27)+3)                      (6)

for all nonnegative integer r. Its first strict saving is r=108. This includes the previously open trivial abelian Hall summand in the nonsplit theorem, because a trivial P-action on the summand makes the source a direct product.

**Lower bound.** The base theorem gives (1) with D(r)=max(0,floor(r/27)-3), which is nondecreasing. Apply Section 1. In fact this lower bound holds for every finite B, whether or not B has a nontrivial C_3 quotient. The argument avoids any extra group-action centralizer-surplus or root-count computation: the entire base theorem is applied to the smaller target C_H(beta(B)), rather than repeated on H.

**Attainment.** Write r=27L+s with 0<=s<27. If L>3, the base theorem's target H_L=F_3[P]^L semidirect P is a 3-group of elementary rank 27L and exact A-count valuation 26L+3. Every homomorphism B -> H_L is trivial: otherwise the nontrivial finite 3-group image has a quotient C_3, giving a forbidden homomorphism from B. Hence the counts from A x B and A into H_L agree exactly by (3).

For padding choose a prime ell' distinct from 3, ell and all prime divisors of |B|, such that q'=ell'^{ord_3(ell')} is 4 or 7 modulo 9. Such a prime exists by an elementary argument: choose a positive integer congruent to 4 modulo 9 and to 1 modulo each excluded prime other than 3 (CRT). Its prime factors are not excluded, and at least one is not congruent to +1 or -1 modulo 9, since a product of those residues cannot be 4. For this factor ell', exponent 1 or 2 according to its residue modulo 3 gives q' congruent to 4 or 7 modulo 9. Set J=F_{q'} additive semidirect C_3 with faithful scalar action by a primitive cube root. Its 3-rank is one. The N_nt images are trivial since ell does not divide |J|. Homomorphisms from P into J are counted by the trivial map and all nonzero maps P->C_3 with an arbitrary choice of a Sylow 3-subgroup as image: there are q' such Sylow subgroups, each of order 3 and with disjoint nonidentity elements. Equivalently a nonzero scalar label has exactly q' conjugate lift maps. Thus h_A(J)=1+26q'. Modulo 9 this is 6 or 3, respectively, and has valuation one. Every B->J map is trivial as its composition with J->C_3 is trivial, then its image is an ell'-group with order dividing |B|, forcing identity. Thus h_{A x B}(J)=h_A(J). Direct products of targets multiply counts and add elementary p-ranks (projection to each factor bounds the dimension of an elementary subgroup, and product subgroups attain the sum). For L>3 take H_L x J^s; the valuation is 26L+3+s. For L<=3 take J^r; the valuation is r. This also covers r=0. These witnesses prove (6).

## 3. Formal evidence and limits

[DirectFactorDefect27.lean](../sims/DirectFactorDefect27.lean), Lean 4.36.0-rc2 with Std, kernel-checks the general orbit-budget inequality, prime-power divisor transport, finite list-sum preservation, monotonicity and equivalence of the exact nonsplit formula, first saving 108, and both directions of the commuting-image homomorphism factorization using a minimal monoid language. All 13 named axiom reports pass with only propext, Quot.sound and/or Classical.choice. The remaining finite-group bridges (centralizers, orbit-stabilizer, elementary rank, existence of padding and the base theorem) are the analytic arguments above, not claimed as fully kernel-formalized. The direct-factor stability lemma has a short independent proof; no priority claim is made for this standard-style conjugation argument. The exact extended profile is an author-level scope extension of the frozen base theorem, awaiting its independent mathematical review and any further review required for the extension.
