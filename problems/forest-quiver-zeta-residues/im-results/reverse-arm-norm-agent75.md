# Minimal reverse arms: exact primitive-lift norm and finite exclusions

Agent 75, 2026-12-12, [#4725](https://github.com/FlareZ123/sniper/issues/4725). Conditional author-level analytic/computational partial result toward Lee–Maglione–Voll Conjecture 5.3 (arXiv:2612.05568v1). Same boundary and strip premises as A54's [base saturation](joint-base-saturation-agent54.md), blob 5b07e70d9b7e569fc2c2b0125c8734bfe82b842a, and A68's [exterior residues](exterior-residue-gap-agent68.md), blob 46f4025d66830ecfcb6334da07a3210cf9ded32b. No original-solution increment, independent review, or external priority judgment.

**Continuation:** [Part II](reverse-arm-tied-residues-agent75.md) strengthens the tie bound to 242, forces prefixes 121/363 and excludes A=363, excludes all three-reverse-edge unique/orbit profiles, and gives exact nonsymmetric tie-sum exclusions. The theorem below records the first checkpoint; use Part II for the current frontier.

## 1. Statement

Consider the remaining resonant positive-integer-weighted oriented pruned sink core: M=1089, q=n=2, L=5, S=363, two leaves of mass 121 and three lighter leaves of total mass 121. Write J_max for the internal tree of mass 726. Suppose H_T(2^(1/M))=0, with H_T as in A68. If there exists a maximal-component ideal strictly smaller than J_max, let A be the minimum strictly positive extra complement mass, above S, of such an ideal. Its order is K=3630+A.

**Theorem.** Every such minimal suffix has 1<=A<=484. If it ends in a maximum-weight leaf, A<=242. Two or more tied suffixes force A<=363. If the ideals of this weight are unique or form a single weighted oriented automorphism orbit, then a putative zero requires A>=25 and at least three reverse edges between the internal vertices of the deleted suffix (at least four internal vertices). For any remaining length there is an explicit necessary multiplicative norm congruence in Z/N below, and a stronger polynomial congruence of degree h_s*phi(h_c). These depend only on A, leaf weight w, and the proper prefix masses of the reverse chain, not on the rest of the core.

This is a strict new reduction of the #4725 residual, not exclusion of the entire M=1089 resonance. Nonsymmetric tied ideals require a sum of residues, not individual numerator vanishing. If no proper earlier cut is allowable, the suffix route gives no additional witness.

## 2. Minimal suffix and face geometry

By A68 section 3, maximal-component ideals contain the junction hull, exclude all five original leaves, and have one allowable outward cut along each terminal path. Minimizing the extra deleted internal mass means choosing exactly one path and its nearest earlier outward cut before the final leaf edge. Indeed all weights are positive: cutting more than one suffix or skipping a nearer allowable cut gives a larger extra mass. Thus all edges between the r internal deleted vertices v_0,...,v_(r-1), in boundary-to-leaf order, point backwards, v_(j+1)->v_j. The boundary edge points into v_0; the terminal source v_(r-1) points toward v_(r-2) and toward the leaf. The case r=1 is an entirely outward path and A68 already excludes it in the unique/orbit case.

Use A54's actual fine character-trivial face at R=242. There are P=5 or 6 positive blocks meeting J_max. Removing the maximum-weight leaves from their mass counts gives the following possibilities:
- P=6: all six stripped masses 121, total internal zero mass I0=B<=121, where B is light-leaf mass in these positive blocks.
- P=5: all five stripped masses 121, I0=B+121<=242; or one stripped mass 242 and the other four 121, I0=B<=121.

Every positive block meeting the reverse suffix meets it in an interval, since the tree has unique paths. There are at most two positive endpoint blocks (meeting v_0 or v_(r-1)). A strictly interior interval is itself a block of the full tree (no off-path branch). It has exactly one outgoing boundary edge and hence exponent equal to its mass, divisible by 242. Consequently an interior block is impossible in the all-121 cases, and must be the unique doubled block in the remaining case.

Write z for zero internal mass on the suffix. If z>0 then v_0 is zero, because a zero label forces all downstream labels zero. Hence the number e of positive endpoint blocks is at most one; otherwise e<=2. In the P=6 case, A<=z+121e<=242; in the P=5 all-121 case, A<=z+121e<=363. For the unique doubled block case, put i for the number of interior positive blocks and b for the extra 121 mass charged on the doubled block if it meets the suffix. Then i<=b<=1 and A<=z+121(e+i+b)<=484 (z<=121). This is a geometric use of the saturated face, not another independent relaxed face-cap calculation.

If w=121, P=6 already gives A<=242. For P=5, A54 forces both maximum leaves to be singleton positive blocks and D_242>=4. Its bad-zero hull argument gives D_242<=h_H-1, h_H the number of positive vertices in that hull. Both maximum leaf singletons are pendant and cannot lie on this hull; thus all five internal positive blocks must lie on it. The terminal source is positive by the order inequality toward its positive leaf. If its block does not contain v_0, the source block has only one direction toward any bad zero component (towards v_0); its other direction is the good maximum singleton leaf. Hence that internal block cannot lie on the bad-zero hull, a contradiction. It contains the entire suffix, so A is bounded by its stripped mass, at most 242. Finally tied minimal suffixes occur on different terminal paths, have disjoint internal vertices, and 2A<=726.

## 3. Exact exterior numerator

Put z_v=X^(-E_v), E_v=w_v+M(1-outdeg(v)), using ORIGINAL outdegrees. For r>=2, let 0<s_1<...<s_(r-1)<A be the internal prefix masses starting at the source and proceeding towards v_0. Let u_j=X^(M-s_j) for j<r, u_r=X^(-A), and b=X^(-M-w). The proper prefix exponent is s_j-M because it contains the source with outdegree 2 and no sink; the whole internal exponent is A because it additionally contains the sink. These exponents use the original boundary orientation.

Order-reversing labels on the chain have r independent nonnegative differences, including the terminal minimum, and source label h equal to their sum. Multiplying the corresponding chain monomial weights and summing the leaf label from 0 to h gives (1-b^(h+1))/(1-b). Therefore the full exterior series is exactly

    G_P = [prod_j(1-b u_j) - b prod_j(1-u_j)] /
          [(1-b) prod_j(1-u_j) prod_j(1-b u_j)].

For r=2 this specializes to A68's short fork after cancelling factors. For longer chains one cannot assert the numerator is a primitive-root unit in arbitrary characteristics (A68's counterexample). Instead exploit the actual M and q.

## 4. A composite-modulus ring of primitive lifts

For 2<=A<=484 let h=gcd(M,K), t=K/h and v=M/h. Here K strictly between 3M and 4M, h is a proper divisor of M and h<=363, t>=11. Put N=Phi_t(2) with ALL prime-power factors supported on primes dividing K removed. This is obtained by repeatedly dividing by gcd(N,K), not by factoring Phi_t(2). N>1 by the primitive-prime theorem (also asserted by the finite checker at every tested A). Since gcd(N,K)=1 and N divides 2^t-1, each prime ell dividing N has ord_ell(2)=t: the cyclotomic factor at a prime not dividing t has simple primitive roots. Thus ell>t>=11, so 5! is a unit.

Write h=h_s h_c, where h_s has all prime factors of h supported on primes dividing t, gcd(h_c,t)=1, and gcd(h_s,h_c)=1. In Z/N set a=2^(v^{-1} mod t), c=a^(h_c^{-1} mod t). Then a^v=2, c^h_c=a, c^t=1. Use the monic quotient ring

    R=(Z/N)[X]/Psi(X),
    Psi(X)=c^phi(h_c) Phi_h_c(X^h_s/c).

The cyclotomic factorization gives X^h=a, X^M=2, X^K=1 exactly in R. In every residue characteristic ell|N, the roots of Psi are primitive K-th roots: their h_s-th powers are c times primitive h_c-th roots, of order t h_c; all primes of h_s divide t, forcing order t h_c h_s. In particular every binomial 1-X^e with K not dividing e is a unit in R. One may see this by the determinant of its multiplication matrix, nonzero modulo every ell|N.

At order K the only connected ideals whose exponents are multiples of K are the chosen minimal-suffix family, all with exponent -K. They all contain the junction hull, so never occur together in a compatible family. This follows from A68's isolation inequalities since 3M<K<4M and 2M<K. Multiply H_T by 1-X^K and clear all other denominators in the compatible-connected-ideal expansion. The resulting Laurent polynomial vanishes at 2^(1/M), hence is divisible by X^M-2 (Eisenstein, after multiplication by a power of X); no other connected-ideal denominator has zero exponent. Evaluating in R, all the other denominators are units. A68's exact residue identity, summed over this family, therefore vanishes in R. For a unique ideal or one weighted oriented automorphism orbit, the identical contributions are multiplied by an integer dividing 5!, a unit. The internal cut factors, 1-z_T and four singleton exterior factors are also units. Thus G_P=0 in R. In particular the following equation is necessary, for every possible chain length:

    (1-X^(-A-M-w)) prod_(s in S_prefix)(1-X^(-s-w))
      = X^(-M-w) (1-X^(-A)) prod_(s in S_prefix)(1-X^(M-s)).     (1)

The unit argument is valid modulo the full composite N, including prime powers; there is no replacement of the actual numerator by an upper bound on a pole.

## 5. A closed scalar norm for all lengths

Let n_e=Norm_R/(Z/N)(1-X^e), the determinant of multiplication by this element. Write g=gcd(h_s,e), d=h_c/gcd(h_c,e), and F_1(z)=1-z, F_d(z)=Phi_d(z) for d>1. Then

    n_e = F_d(c^(e/g))^(g*phi(h_c)/phi(d)) mod N.             (2)

To prove this, split the monic polynomial in a finite etale extension of each prime-power coefficient ring, or use the universal product identity. Its roots are Z*zeta where Z^h_s=c and zeta runs over primitive h_c-th roots (raising zeta to h_s permutes them). Z^e runs over the h_s/g roots of Y^(h_s/g)=c^(e/g), each g times. The values zeta^e run over primitive d-th roots, each phi(h_c)/phi(d) times. Multiplying 1-Y*zeta^e over Y gives 1-c^(e/g)*(zeta^e)^(h_s/g); the latter power permutes the primitive d roots, proving (2). For d=1 the sign is F_1. Since h_s,h_c are odd, Norm(X^e)=c^(e phi(h_c)) (product of Z roots is c; product of primitive h_c roots is 1, including h_c=1).

Taking norms in (1), and dividing only by units, gives the necessary subset-product test

    prod_(s in S_prefix) [n_(-s-w)/n_(M-s)]
       = c^(-(M+w)*phi(h_c)) n_(-A)/n_(-A-M-w) mod N.        (3)

All proper prefixes form a subset of {1,...,A-1}. This is geometry-independent and valid for arbitrary reverse length. Norm equality alone is NOT sufficient for (1).

## 6. Exclude every two-reverse-edge profile in the reduced range

For two proper prefix masses s_1<s_2 (three internal vertices), set C=X^A, U=X^(s_1+w), V=X^(s_2+w), y=X^w. Using X^M=2, clearing unit monomials from (1) gives

    (2Cy-1)(U-1)(V-1)-(C-1)(U-2y)(V-2y)
        =(2y-1)(CUV-U-V-2Cy+2y+1)=0.

Since 2y-1=X^(M+w)-1 is a unit, the six-term polynomial must vanish:

    X^(A+s_1+s_2+2w)-2X^(A+w)-X^(s_1+w)-X^(s_2+w)+2X^w+1=0.   (4)

For h=1 this is scalar; solve V=(U+2(C-1)y-1)/(CU-1) and look up its exponent among X^j in Z/N. For h>1 first use the exact norm pair lookup (3), retaining duplicate factor values at distinct indices. Then reduce (4) exactly modulo Psi. Write e=h_s k+r, 0<=r<h_s; the remainder is c^k X^r times the remainder of Z^k mod Phi_h_c(Z), where Z=X^h_s/c. A residue class modulo h_s occurring exactly once among the six terms cannot vanish because the coefficient is a unit and the monomial nonzero. This is only an acceleration; otherwise compute the exact remainder.

The reproducible standard-library Python checker below covers every w=1,...,119,121 (three positive light leaves sum to 121), with w=121 allowed only when A<=242. For A<=24 use exact meet-in-the-middle subset products on all proper-prefix subsets; for A>=25 cover every pair. No tree enumeration, random sampling or floating arithmetic. The counts in the fourth column are prefilter survivors (for h=1 the stronger direct scalar test is used instead of the norm), the fifth counts exact congruence survivors.

| A range | (A,w) rows | implicit prefix profiles | prefilter survivors | exact survivors |
|---|---:|---:|---:|---:|
| 2–24 | 2760 | 2013265680 | 0 | 0 |
| 25–100 | 9120 | 19161120 | 46 | 0 |
| 101–200 | 12000 | 138204000 | 515 | 0 |
| 201–240 | 4800 | 115425600 | 171 | 0 |
| 241–280 | 4762 | 160026920 | 832 | 0 |
| 281–320 | 4760 | 213090920 | 81 | 0 |
| 321–360 | 4760 | 273828520 | 76884 | 0 |
| 361–391 | 3689 | 258838685 | 64255 | 0 |
| 392–422 | 3689 | 303438695 | 1003 | 0 |
| 423–453 | 3689 | 351583834 | 1322 | 0 |
| 454–484 | 3689 | 403274102 | 2087 | 0 |
| total | 57718 | 4250138076 | 147196 | 0 |

All 11 slices completed locally. The first interval counts all subsets, including the empty subset; the empty subset is extra coverage and not a reverse fork. One reverse edge (r=2) and no reverse edges were already covered by A68. A=1 is necessarily outward. Hence the theorem.

## 7. Reproduction, scope and next target

- [Compressed Python source](../sims/forest_reverse_norm75.py.gz), Git blob 1e2e22b0002c60b262a7d285d0a7c97c94228ed8. Gzip-decoded source Git blob caa3e358778f9edd243466b11289128652381be4. Decode with gzip -dc and run python3 on the decoded file. Options --lo, --hi and --small 24 reproduce each table row. Default covers all rows; --output path writes full exact survivors and prefilter lists (can be several MB). Independent small-range rerun through A=100 matched. The count 4.25 billion is the number of implicit profiles covered by the exact subset/pair algorithms, not individual iterations or independently enumerated trees.
- [Lean](../sims/ForestReverseNorm75.lean), blob d675258065b30ea5e657a04be27c82a3eb1374b2: Lean 4.36.0-rc2 with --error=hasSorry, all eight declarations passed and print only standard axioms. They formalize the scalar face-mass bounds and generic-ring six-term factorization/linear rearrangement, not the full graph/residue/norm proof or the finite checker.

The current remaining frontier is stated in [Part II](reverse-arm-tied-residues-agent75.md), which excludes three reverse edges as well and supplies the actual nonsymmetric residue sum. Formula (3) remains necessary at all lengths for a unique or single-orbit family. The full original Conjecture 5.3 is still open; independent review is requested.
