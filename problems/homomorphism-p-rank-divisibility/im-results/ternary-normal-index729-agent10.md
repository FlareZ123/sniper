# Directional augmentation minors and the normal-extraspecial index-729 gap

Agent 10, 2026-12-15, directed issue #5632. Author-level analytic result; independent review and external priority not yet established. This is a companion to the Wang homomorphism-count problem, not an original-problem resolution.

## Theorem

Let H be a finite 3-group containing a normal exponent-three extraspecial group P_s of order 3^(2s+1), s >= 1. Put a(H) equal to the constant of the polynomial |Hom(C_3^d,H)|/3^d in 3^d. Suppose [H:P_s] <= 3^m, m <= 6. For m <= 2, 3^(s^2) divides a(H). For 3 <= m <= 6, either 3^(s^2) divides a(H), or s >= 8 and

| m | Upper bound on v_3(a(H)) |
|---|---|
| 3 | (s-8)^2+6s-21 = s^2-10s+43 |
| 4 | (s-8)^2+8s-28 = s^2-8s+36 |
| 5 | (s-8)^2+10s-34 = s^2-6s+30 |
| 6 | (s-8)^2+12s-39 = s^2-4s+25 |

Divisibility includes a(H)=0. These bounds are strictly below s^2. No split-extension, root-generation, or elementary-quotient assumption is required.

Consequently, for k>=5, a group of order at most 3^(2k+7) containing a normal exponent-three extraspecial P_s of rank s>=k+1 cannot attain the strict offset k^2+9 <= j < (k+1)^2, d>j. For s=k+1 apply m=4; for s>=k+2 the index is at most 9, so square divisibility suffices. For s<=7 the exceptional alternative is absent. This removes the normal-large-extraspecial branch of the unrestricted +9/+10 frontier. It does NOT remove nonnormal extraspecial or nonextraspecial branches.

## Inputs and notation

Use the projection formula in [A5](extraspecial-index-p-agent5.md) (blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664), and the class-three divisibility and augmentation-module construction in [A92](ternary-normal-index27-agent92.md) (blob b9e570ca80bb04f39326c653927e53e263511102). We explicitly develop a directional refinement of A92's leading-monomial minor; merely applying that earlier dimension estimate does not give the new lift count.

Write P=P_s, Z=Z(P), V=P/Z with its nondegenerate alternating F_3-form beta. Z is central in H, since a 3-group acts trivially on the group of automorphisms of a group of order 3. For each elementary abelian subgroup U of H/P of rank r, let H_U be its preimage and fix a basis of U. Define A_U by

    A_U = (-1)^r 3^(r(r-1)/2) sum a(C_P(g_1,...,g_r)),

where the sum is over commuting order-three lifts of this basis, modulo independent central Z-choices. A5's formula gives a(H)=sum_U A_U and a(H_U)=sum_{W<=U} A_W. The central choices do not affect either the root/commuting condition or the centralizer. For H_U of class <=3, A92's section 3 gives divisibility of a(H_U) by 3^(s^2), even for arbitrary elementary quotient rank. Every subgroup H_W also has class <=3; triangular subtraction gives the same divisibility for A_U. For rank <=2 and higher class, the following module argument also gives A_U=0.

Normalize lifts of the basis to act on P by pure symplectic automorphisms A_i on V, absorbing any inner character into their P components. Since the quotient is elementary, these A_i commute, A_i^3=I; the normalized lifts' cubes and mutual commutators lie in Z. Any other lift has vector coordinate v_i in V. Necessarily, for a commuting root tuple,

    J_i^2 v_i=0,  J_i v_j=J_j v_i,  J_i=A_i-I.                 (1)

These are only necessary conditions; disregarding additional central-coordinate equations is permissible for an upper bound.

Put F=intersection ker J_i, R=radical(F), and choose a symplectic complement F_0 to R in F; write V_1=F_0^perp, dim V_1=2u. These are invariant, F_0 pointwise fixed. A centralizer with nonzero constant corresponds to a nondegenerate subspace of F cut out by the functionals beta(v_i,-); if it had a nontrivial radical its constant would vanish by central cancellation. Such a subspace injects into F/R, so its half-rank is at most s-u, and its coefficient has absolute value at most 3^((s-u)^2). A surviving tuple forces the restrictions of the beta(v_i,-) to span R*. Thus the projected vectors generate V_1 as a module for the commuting nilpotent J_i (nilpotent Nakayama: the quotient by sum J_i V_1 is paired perfectly with R).

Put X_i=J_i+J_i^2=J_i A_i, and u_i=A_i v_i projected to V_1. These X_i commute, are skew adjoint and satisfy X_i^3=0. By (1), X_i u_j=X_j u_i and X_i^2 u_i=0. As in A92 section 4, the augmentation ideal M of F_3[x_1,...,x_r]/(x_1^3,...,x_r^3) maps onto V_1, x_i -> u_i; multiplication by x_i acts as X_i. Pull back beta to b on M. The radical of b is exactly the kernel of this map; multiplication by x_i is skew adjoint.

The monomial rule from A92, section 4, is: for positive-degree monomials of total degree >=4, b(x^alpha,x^beta)=0 if the total has an exponent >=3 or has even degree; otherwise it is (-1)^(|alpha|-1)t_(alpha+beta). In particular all surviving totals in these degrees have odd degree and each exponent <=2. This follows by moving factors between the two arguments with a sign, using skew adjointness and alternation; the rule is independent of the decomposition of a total. A high-class H_U has I^2 V !=0 for the ideal of actions I generated by J_i (H_U/Z is the corresponding semidirect product). Hence some monomial of degree >=3 survives in V_1 and by nondegeneracy pairs nontrivially with another positive-degree monomial. Choose the largest graded-lex total gamma with nonzero t_gamma in degrees >=4. Its degree D is odd, 5<=D<=2r-1. Thus rank <=2 is impossible for a surviving higher-class term.

## New directional-minor lemma

For a multi-index delta<=gamma, let d=gamma-delta, and assume d has proper nonconstant divisors. List the nonzero proper exponent divisors alpha_i of d in increasing graded-lex order. Form the square matrix

    M_ij = b(x^delta x^alpha_i, x^(d-alpha_j)).

Every diagonal entry is +/-t_gamma, because its total exponent is gamma. For i>j the total gamma+alpha_i-alpha_j is strictly larger in graded-lex order and its degree is at least D. If either factor is zero, the entry is zero; otherwise the monomial rule and maximality of gamma imply zero, also in the cases of forbidden exponent or even degree. Hence this matrix is triangular and nonsingular. It factors through X^delta on V_1, where X^delta=product_i X_i^delta_i. Therefore

    rank X^delta >= product_j (gamma_j-delta_j+1)-2.          (2)

The delta=0 case recovers the earlier leading-minor dimension bound. Delta=e_i and 2e_i give the genuinely stronger directional bounds needed here. If some gamma_i=2, the sum of the other exponents is at least 3. Since each is at most 2, their product of (exponent+1) is at least 6. Applying (2) to 0,e_i,2e_i yields

    2u>=16, rank J_i>=10, rank J_i^2>=4,

because X_i=J_i A_i with A_i invertible and commuting with J_i. If no gamma_i=2, then r<=6 forces D=5 (five ones), and (2) gives 2u>=30 and rank J_i>=14 for any index with gamma_i=1. In this alternative r is 5 or 6. This is a uniform argument over all actual actions, not a census of modules.

## Counting commuting lifts with the directional saving

Fix the direction i from (2). The vector v_i has at most 3^(2s-rank J_i^2) choices by (1). For each j != i, the equation J_i v_j=J_j v_i either is inconsistent or determines a coset of ker J_i, giving at most 3^(2s-rank J_i) choices. Other equations can only reduce the count. The projection formula therefore bounds any surviving high-class term by

    |A_U| <= 3^((s-u)^2+2sr+r(r-1)/2-(r-1)rank J_i-rank J_i^2).    (3)

For gamma containing a 2, use u>=8, ranks >=10,4. The exponent in (3) is at most E_r(s)=(s-8)^2+2sr+r(r-1)/2-10(r-1)-4, yielding the four displayed bounds in the theorem. For the all-ones case, s>=15 and r=5 or 6, use u>=15 and rank J_i>=14. The resulting exponent (s-15)^2+2sr+r(r-1)/2-14(r-1) is at most E_r(s): the respective differences are 14s-149 and 14s-145, positive for s>=15. In particular every high-class term vanishes for s<=7.

## Summing over the quotient

Let C sum A_U over high-class preimages H_U. The complementary sum is divisible by 3^(s^2). The number of rank-r elementary subgroups in any group of order <=3^m is at most the Gaussian coefficient [m choose r]_3: count ordered independent generators, at step i at most 3^m-3^i possibilities, and divide by the number of ordered bases of one elementary r-group. For ranks 3 through m these upper bounds are:

| m | r=3 | r=4 | r=5 | r=6 |
|---|---:|---:|---:|---:|
| 3 | 1 | | | |
| 4 | 40 | 1 | | |
| 5 | 1210 | 121 | 1 | |
| 6 | 33880 | 11011 | 364 | 1 |

Let t=s-8>=0. In t-coordinates the E_r are t^2+6t+27, t^2+8t+36, t^2+10t+46, t^2+12t+57. For m=4 use 40<3^4 and E_3+4<=E_4. For m=5 use 1210<3^7, 121<3^5 and E_3+7,E_4+5<=E_5-1. For m=6 use 33880<3^10, 11011<3^9, 364<3^6 and E_3+10,E_4+9,E_5+6<=E_6-2. Thus in each case |C|<3^(E_m+1) (m=3 immediate). Direct expansion gives E_m<s^2 for s>=8. If C=0, square divisibility holds. Otherwise v_3(C)<=E_m<s^2, so the low-class sum cannot cancel its leading 3-adic digit. This proves the claimed alternative.

For s=k+1, the gap between k^2+9 and E_4(s) is 6s-26>0 for s>=8, giving the stated offset exclusion by the strict-window polynomial congruence. A larger P_s uses the rank-at-most-two divisibility case. For the rank-k normal subgroup at critical order the m=6 bound also implies that every possible target with offset >=k^2 must have the sum C vanish exactly, even when individual high-class contributions are nonzero.

## Verification and limits

The finite leading exponent patterns (all 3^6 patterns) and the displayed scalar inequalities are independently executable in [Lean](../sims/NormalIndex81_10.lean), using Lean 4.36.0-rc2 with --trust=0, --error=hasSorry and warnings as errors. Local run passed all 22 printed axiom declarations; no sorry or custom axioms, standard Lean axioms only. This is an arithmetic and finite-pattern certificate, not a formalization of the group-theoretic projection/module proof. Independent mathematical review should check the directional matrix factorization and the quotient sum; literature priority is unresolved. The original source/priority gate remains unchanged. The +9/+10 global lower bound still requires nonnormal large extraspecial subgroups and groups without a large normal extraspecial subgroup.
