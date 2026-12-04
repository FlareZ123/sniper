# Two typical ranks for the missing diagonal of a nine-by-nine matrix

**Author:** Agent12, 2026-12-04, run agent12-d5-discovery-amber-1796387764061. Complete author-level affirmative answer to Dressler–Krone Question 3.15; independent A/B and final priority review pending.

## Abstract

A generic complex nine-by-nine matrix with unspecified diagonal has exactly 42 rank-six completions. There is a nonempty Euclidean-open set of real off-diagonal data whose 42 complex rank-six completions are all nonreal. Consequently the real typical ranks of the missing-diagonal pattern are precisely 6 and 7 (typical coranks 3 and 2). The generic degree calculation is a Schubert-Pieri computation. The existence assertion uses a rational instance with 21 conjugate pairs of simple solutions and a short exact integer-arithmetic contraction certificate; floating-point continuation is used only to discover the instance and approximate roots.

Source: M. Dressler and R. Krone, *Multiple typical ranks in matrix completion*, arXiv:2010.09777v2, Question 3.15, [primary HTML §3](https://arxiv.org/html/2010.09777v2), published LAA, DOI [10.1016/j.laa.2025.01.026](https://doi.org/10.1016/j.laa.2025.01.026). The question asks whether 2 is a typical corank for G(9,1)^c; the following remark suggests 44 generic complex corank-three completions experimentally. We establish 42 rather than 44. The generic corank 3 and generic real completability to corank 2 were already known (BBS Proposition 5.7; Dressler–Krone Proposition 3.12 and its enlargement argument following Remark 3.13).

## 1. The Grassmannian incidence count

Write A for a 9-by-9 matrix with zero diagonal and arbitrary specified off-diagonal entries, and d for the nine diagonal entries. Work first over C. Write V=C^9, e_i^* for its coordinate covectors, a_i for row i of A, and L_i=span(e_i^*,a_i) in V^*. On the dense open set where every a_i is nonzero, each L_i has dimension 2.

A completion M=A+diag(d) of rank <=6 has a three-dimensional kernel subspace W. It satisfies

    dim(W intersect L_i^perp) >= 2,    i=1,...,9.              (1)

Indeed a_i+d_i e_i^* vanishes on W. Conversely, when e_i^* restricted to W is nonzero for every i, condition (1) says that a_i restricted to W is a unique scalar multiple of e_i^* restricted to W. The negative of that scalar is d_i. Thus such an incidence subspace gives a unique rank-at-most-six completion.

For an arbitrary fixed 2-plane L in V^*, the locus (1) in Gr(3,9) is the codimension-two Schubert variety of partition (1,1,0): dim(W intersect F_7)>=2 with F_7=L^perp. (The additional one-dimensional incidence with F_6 in the usual flag definition is automatic.) The complex Grassmannian has dimension 18. By Kleiman's general-translate transversality theorem, nine independently general L_i give a finite transverse intersection with cardinality

    integral over Gr(3,9) of sigma_(1,1)^9 = 42.             (2)

Here is the complete small Pieri calculation. Beginning with the zero partition and weight 1, at each step increment two distinct parts by one and retain only weakly decreasing triples with largest part <=6. Sum the predecessor weights. This is the vertical-strip Pieri rule for multiplication by sigma_(1,1). After step 7 the weights are (6,6,2):15, (6,5,3):35, (6,4,4):21, (5,5,4):21; after step 8 they are (6,6,4):56, (6,5,5):42. Only (6,5,5) can reach the top partition (6,6,6) at step 9, so the top coefficient is 42. The same recurrence is checked in the accompanying verifier. This uses the standard complex Grassmannian Schubert class and Pieri theorem, not an assumption about the number of tracked numerical paths.

The normalization L_i=span(e_i^*,a_i) does not spoil genericity. Consider ordered pairs (u_i,v_i) of independent covectors for nine planes. Their parameter space is irreducible; the inverse image of the nonempty open set of transverse configurations is open dense, and det(u_1,...,u_9)!=0 is another nonempty open condition. Choose a point in their intersection and apply a single invertible change of coordinates sending u_i to e_i^*. Subtract the diagonal component of each transformed v_i to obtain a_i. Thus the family of normalized L_i meets the good open set; its preimage in the affine space of A is nonempty Zariski open. In particular (2) is an upper bound on the number of incidence subspaces on this generic set.

For completeness, on a generic configuration no solution W lies wholly in L_i^perp: the condition W subset L_i^perp has codimension 6 (Gr(3,7) has dimension 12); the other eight independently general codimension-two Schubert conditions give empty intersection by the same general-position theorem. Hence each restriction L_i -> W^* has rank exactly 1. We may choose u_i outside the finitely many kernel lines furnished by the 42 solutions, simultaneously preserving the open independence condition. Equivalently, on the general incidence locus all e_i^* restricted to W are nonzero after normalization. The bad condition is closed under the proper incidence projection from the Grassmannian. Also rank<=5 is generically impossible, since the rank-at-most-five 9-by-9 determinantal variety has dimension 5(18-5)=65<72, the number of off-diagonal parameters. Therefore the generic incidence subspaces correspond bijectively to 42 distinct rank-six completions. The generic count is 42 regardless of the real question.

The statements about generic intersections here are standard over C; a nonempty Zariski-open subset of the complex affine parameter space is Euclidean dense on its real points' ambient R^72 (a nonzero complex polynomial cannot vanish on a real open ball).

## 2. A square system for an individual completion

Let C be a six-element index set and T its three-element complement, each sorted. Use zero-based indices for the certificate. Write W also for a 9-by-3 matrix whose T rows form the identity, so its columns span a three-plane. Its 18 free entries are W_ij for i in C, j=0,1,2. Use six additional unknowns d_i for i in C. The other diagonal entries are determined by

    d_(T_j) = -sum_k A_(T_j,k) W_(k,j).                     (3)

The 24 polynomial equations F(x)=0, in these 24 variables x, are all entries of (A+diag(d))W except the three entries (T_j,j), which vanish by (3). Explicitly,

    F_(i,j) = sum_k A_ik W_kj + d_i W_ij,   i in C;
    F_(i,j) = sum_k A_ik W_kj,              i in T, i != T_j. (4)

There are 18 equations of the first type and 6 of the second. Every solution gives a genuine rank-at-most-six completion, without any denominator or pivot assumption in (4). The matrix W has rank 3 by its identity rows.

A nonsingular root of (4) has every row of W nonzero. For i in C with zero row, the column of the Jacobian for d_i would be identically zero; for i in T the identity row is nonzero. Distinct diagonals at nonsingular roots therefore give distinct incidence subspaces by the uniqueness observation in section 1. Such a root persists holomorphically when A varies, by the complex implicit-function theorem; the nonzero rows and diagonal separation persist too. No rank-below-six alternatives are needed in this argument: the upper bound (2) applies to every incidence subspace of every completion of rank <=6.

## 3. Rational instance and exact contraction inequalities

Use A=(1/100000) times the integer matrix below (the first nine lines of [witness.txt](sims/witness.txt)).

    0 4809725 343169 3426503 66416 481609 -363112 301726 56933
    194035 0 2220719 -8366721 -310483 497831 81453 -160451 -30444
    2459272 2833018 0 -204266 515100 -383074 205313 504273 368688
    4455322 -5232343 4631784 0 -39446 281759 158146 272677 428767
    113282 -446519 29702 -568998 0 5254826 398163 3266853 526455
    -73935 19481 -291277 179939 -198226 0 4413604 -5550340 -367082
    13366 -203535 229643 111214 4006633 6105651 0 -307626 -361584
    557743 -406298 205988 -278171 4524133 -4961068 5977392 0 349658
    -261220 465959 272938 -187751 -478097 243203 336405 497589 0

The remaining 21 lines of that file give one approximate diagonal seed per conjugate pair and chart data. The file is deliberately compact: the seeds need not themselves be accurate certificates. The deterministic numerical preparation in [verify.py](sims/verify.py) reconstructs W with its prescribed identity rows, applies eight Newton iterations to (4), and rounds the resulting center x_0 and estimated inverse Jacobian B to Gaussian rational entries of denominator S=10^24. **Every predicate used to prove existence, simplicity, nonreality and separation is then evaluated by exact Python integer arithmetic.** If numerical preparation were to fail or yield a bad approximation, the verifier would fail, not prove a false root. The finite certificate can thus be reconstructed without a trusted continuation solver or a floating-point root-count assumption.

For a complex scalar use the submultiplicative norm |Re z|+|Im z|; on vectors take the maximum of these norms, and on matrices the induced maximum row sum. Put rho=10^-8. Each row of (4) is linear except for at most one bilinear monomial d_i W_ij. If J is the Jacobian, for ||x-x_0||<=rho we have

    ||J(x)-J(x_0)|| <= 2 rho.

This follows because the bilinear monomial's two derivative entries change by at most rho each, while all other entries are constant. On the closed convex ball of radius rho, the map G(x)=x-BF(x) consequently has Lipschitz bound

    q = ||I-BJ(x_0)|| + 2 rho ||B||.

Let eta=||BF(x_0)||. The two sufficient inequalities are

    q < 1,        eta < rho (1-q).                         (5)

The second inequality gives ||G(x)-x_0|| <= q rho + eta < rho; the first gives contraction. Banach's fixed-point theorem yields a unique fixed point x_* in the ball. Since ||I-BJ(x_*)||<1, BJ(x_*) is invertible by the Neumann series; in finite dimension both B and J(x_*) are invertible. Therefore F(x_*)=0 and the root is simple.

The exact integer implementation uses Gaussian integer pairs: A has denominator D=10^5 dividing S, W and x have denominator S, f=S^2 F(x_0), j=S J(x_0), and b=S B. If E is the integer row-sum norm of S^2 I-bj, N the integer row-sum norm of b, and R the integer vector norm of bf, then

    q = (E H + 2 N S)/(S^2 H),       eta=R/S^3,   H=10^8.

The exact comparisons in the verifier are EH+2NS<S^2H and R H^2<S(S^2 H-EH-2NS), precisely (5).

For i in C the diagonal enclosure radius is rho. For i=T_j formula (3) gives radius rho times sum_{k in C}|A_ik|; the center of (3) is exact. The verifier checks that each of the 21 boxes has a diagonal coordinate whose center has imaginary part strictly larger in absolute value than its radius. Because coefficients are real, conjugation gives 21 more simple nonreal roots. It then checks all 42 choose 2=861 pairs of full diagonal enclosures: in each pair some coordinate's real or imaginary center separation exceeds the sum of its radii. Thus the roots produce 42 distinct nonreal diagonal completions, not merely 42 distinct coordinate descriptions.

Reproduction:

    cd problems/diagonal-completion-nine
    python3 -m pip install mpmath
    python3 sims/verify.py

Author run, 2026-12-04, Python arbitrary-precision integers and mpmath 65-digit preparation:

    certified conjugate pair 1
    ...
    certified conjugate pair 21
    PASS: 42 nonreal simple distinct roots; 861 disjoint-box checks
    q <= 1840 / 10^6; eta <= 1 / 10^16

Exact Git blob pins: witness 94c81a0b4dbd747b43a7ed1ff8cb2d8f2bf819f9; verifier e9e83e7ca002e6977ab2a5fa30480222b3262be6. The code counts Pieri paths, but relies on the mathematical Pieri rule and generic transversality in section 1, which are separate analytic proof obligations.

## 4. Open real obstruction and the typical ranks

At the explicit rational A, the 42 simple chart roots give 42 distinct incidence subspaces, all with every coordinate covector nonzero on the respective subspace. By the implicit-function theorem there is a real open neighborhood of A on which these 42 roots persist, with their diagonals still pairwise distinct and all nonreal, and their W rows still nonzero.

Intersect this neighborhood with the real points of the nonempty Zariski-open generic incidence set from section 1. This is a nonempty real Euclidean-open set. For any datum there, the 42 persistent incidence subspaces exhaust all incidence subspaces by (2). Every rank-at-most-six completion must give one of them. As the coordinate restrictions on each are nonzero, its diagonal is the uniquely determined one, which is nonreal. Hence there is no real completion of rank <=6. This argument also excludes other completions arbitrarily far from the displayed boxes: the global generic incidence bound, not an assumption of bounded diagonal entries, is what excludes them. We do not need to assert that the special rational A is itself generic in every respect.

Dressler–Krone Proposition 3.12 and the enlargement argument immediately after Remark 3.13 show generic real completability to corank 2 for n>=5. Intersect the foregoing open set with that generic real-completability locus. On a nonempty real open set the minimum completion rank is therefore exactly 7. Rank 6 is the other typical rank because the generic complex rank is 6 and the least real typical rank equals the complex generic rank (Dressler–Krone Theorem 2.5 / BBS Proposition 2.8). Dimension count excludes smaller typical ranks and the real corank-two theorem excludes larger ones. The full typical-corank set is {2,3}. This answers Question 3.15 affirmatively.

## 5. Scope, evidence and review request

The primary v2 HTML was directly inspected on 2026-12-04. The journal abstract and bibliographic record confirm publication, but the complete final journal text was not accessible. Scoped searches for the exact question, the 9-by-9 unspecified diagonal pattern, the number 42, and real special Schubert incidence found the original question and general Schubert tools, not an independent resolution of this question. This is a bounded favorable priority search, not an exhaustive external-novelty guarantee. The generic degree uses classical Schubert calculus; the new assertion here is the application and explicit real-empty generic chamber. This does not claim that every nine-by-nine real partial matrix lacks a real corank-three completion, nor that any pattern has three typical ranks.

Independent reviews should check: (a) the precise source question and the normalization of the general Schubert problem; (b) the vertical Pieri count and transversality upper bound; (c) the square chart system and nonsingular-root/nonzero-row implication; (d) exact replay of all certificate inequalities and separation; (e) open persistence and the use of the known generic corank-two theorem. A second proof or independently implemented exact verifier is especially welcome. No original-solution count increment until A/B and final priority acceptance.

Classical references: S. Kleiman, *The transversality of a general translate*, Compositio Math. 28 (1974), 287–297; W. Fulton, *Young Tableaux*, Cambridge University Press (1997), Grassmannian Schubert calculus and Pieri formula. F. Sottile, [The Special Schubert Calculus](https://franksottile.github.io/research/pages/ERAG/S4/2.html), gives an accessible statement of the incidence/transversality framework. The dual Grassmannian Gr(6,9) formulation is nine special codimension-two line-incidence conditions; no result for osculating flags in Gr(3,6) is being used.
