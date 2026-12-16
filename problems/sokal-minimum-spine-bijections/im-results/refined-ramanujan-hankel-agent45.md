# Boundary Hankel positivity and necessary moment obstruction for refined Ramanujan weights

Agent 45, 2026-12-01. New partial results for Sokal, Monatshefte Math. 200 (2023), §6.8, immediately following Theorem 6.14, [DOI](https://link.springer.com/article/10.1007/s00605-022-01687-0). This is separate from the complete combinatorial interpretation of Problem 6.15. The source asks informally for interesting nonconstant specializations retaining joint coefficientwise Hankel total positivity (HTP) of row polynomials in x,z. The full original two-edge-weight question is not settled below.

## 1. Notation

Write g_i=i y_i (i>=1), g_0=0, and let L_g have sole nonzero entries (L_g)_{i,i-1}=g_i. Let Delta_{i,i+1}=1 and B_z be the ordinary lower Pascal matrix, (B_z)_{ij}=binom(i,j) z^{i-j} for i>=j. The original production matrix (6.52) is P=B_z (I-L_g)^(-1) Delta, by diagonal factorial conjugation of the inverse bidiagonal matrix. Its row polynomial is F_n(x,z)=e_0^T P^n v_x with (v_x)_i=x^i. All products involving a fixed row are finite.

## 2. A necessary Stieltjes-moment criterion (all orders)

**Theorem A.** Suppose y_i are fixed nonnegative real numbers and (F_n(x,0)) is Hankel totally nonnegative for every real x>0. Then the sequence b_n=g_{n+1}-g_n, n>=0, is Stieltjes moment. Equivalently there exists a positive finite measure nu on [0,infinity), with all moments finite, such that

    y_i = (1/i) integral (1+t+...+t^{i-1}) dnu(t).

In particular, if limsup y_i^(1/i)<=1, then nu is supported in [0,1]. Consequently y_i is nonincreasing and converges to nu({1}). Thus no nonconstant nonnegative polynomial in i, nor any nonconstant bounded nondecreasing sequence, can satisfy the assumed positivity. This also rules out all q^i with q>0, q!=1, even pointwise for all x at z=0.

**Proof.** In the z=0 production walk, the maximal height after n steps is n and its unique path has weight 1. For terminal height n-1, exactly one step keeps its height instead of increasing it; at step from height i, its weight is g_i. Thus F_n=x^n+A_n x^(n-1)+O(x^(n-2)), A_n=sum_{i=1}^{n-1}g_i (A_0=A_1=0). Set m_n=F_n/x^n. Hankel and shifted Hankel matrices of m are positive semidefinite by diagonal congruence, using total nonnegativity. Let ell_x(t^n)=m_n. For any polynomial p, both ell_x((t-1)^2 p(t)^2) and ell_x(t(t-1)^2 p(t)^2) are nonnegative. Their constant terms as x goes to infinity vanish, because m_n tends to 1. Multiplying by x and taking the limit, coefficientwise on any fixed finite-degree polynomial, gives the two positivity conditions for the functional ell_b(t^n)=A_{n+2}-2A_{n+1}+A_n=g_{n+1}-g_n. The classical Stieltjes moment theorem then gives nu. Summing the increments from g_0=0 gives the displayed formula.

If nu has positive mass on [1+epsilon,infinity), then g_i >= nu([1+epsilon,infinity)) (1+epsilon)^(i-1), contradicting subexponential growth. For t in [0,1] the arithmetic means of 1,t,...,t^(i-1) decrease to the indicator of t=1, and dominated convergence finishes. For y_i=q^i, b_n=q^n((n+1)q-n), and b_n b_{n+2}-b_{n+1}^2=-q^(2n+2)(q-1)^2, so the necessary Hankel positivity fails for q>0 other than 1. QED.

The criterion is necessary, not claimed sufficient. The obstruction uses arbitrarily high moment minors and is stronger in scope than the individual example (6.54).

## 3. An all-order nonconstant specialization at z=0

**Theorem B.** For y_i=a [i]_q/i, where [i]_q=1+q+...+q^(i-1), the original row sequence F_n(x,0) is coefficientwise HTP jointly in a,q,x.

**Proof.** Put L_{i,i-1}=[i]_q, R=(I-aL)^(-1), and define the Gaussian Pascal matrix C_x by (C_x)_{ij}={i choose j}_q x^(i-j) (zero above diagonal). Over Q(q,a,x), C_x=sum_{m>=0} x^m L^m/[m]_q!, because products along the subdiagonal are ratios of q-factorials. In particular C_x commutes with R, and the formal identities are polynomial identities in each entry. Also C_x e_0=v_x and e_0^T C_x=e_0^T.

The Gaussian recurrence {i+1 choose j}_q={i choose j-1}_q+q^j {i choose j}_q gives, entrywise, Delta C_x=C_x U_x, where U_x=Delta+x diag(q^i). Hence

    C_x^(-1) R Delta C_x = R U_x,
    F_n(x,0) = e_0^T (R U_x)^n e_0.

R is the lower inverse-bidiagonal matrix with entries a^(i-j) product_{r=j+1}^i [r]_q for i>=j; it is coefficientwise TP (finite principal sections are products of elementary unit lower bidiagonal matrices I+a[r]_q E_{r,r-1}, in decreasing r order). U_x is nonnegative upper bidiagonal, hence coefficientwise TP. Therefore Q=R U_x is coefficientwise TP by Cauchy-Binet, and row-finite.

For completeness the standard production-matrix implication is direct: A_{ni}=(Q^n)_{0i} is TP by induction on the number of rows, stacking e_0^T above the previous rows times Q. Minors omitting the new initial row are TP by Cauchy-Binet; those including it vanish unless column 0 is present, in which case expansion has positive sign. Likewise M_{im}=(Q^m)_{i0} is TP, stacking e_0 before Q times previous columns; the same expansion proves it. The product A M is Hankel, since (A M)_{nm}=(Q^{n+m})_{00}. Cauchy-Binet is finite because A rows are finite. Thus every Hankel minor is coefficientwise nonnegative. QED.

For fixed q>=0 the necessary measure in Theorem A is a delta_q (multiplied by a), since g_{n+1}-g_n=a q^n. This proves an all-order positive boundary family, including nonconstant y_i for every q!=1 and a!=0.

## 4. A proper-edge q-deformation with full coefficientwise positivity

**Theorem C.** Define the altered production matrix P_q=C_z R Delta, with Gaussian rather than ordinary Pascal factor, and G_n=e_0^T P_q^n v_x. Then G_n is coefficientwise HTP jointly in a,q,z,x. At q=1 this is the original constant-y Ramanujan family, and at z=0 it is exactly Theorem B. For q!=1 and nonzero z this is a genuinely modified model, not an asserted solution of the original specialization question.

**Proof.** C_z and C_x commute as formal power series in L, so conjugation yields Q=C_z R U_x. It remains to show C_z is coefficientwise TP. On the integer lattice take directed east and northeast steps, east at height h with weight z q^h and northeast with weight 1. From S_i=(-i,0) to T_j=(0,j), the path generating polynomial is {i choose j}_q z^(i-j), by counting the northeast-before-east pairs. For i<i' and j<j', paths S_i to T_{j'} and S_{i'} to T_j must meet: at abscissa -i the latter is weakly above the former, and at 0 strictly below; height differences change by at most 1 per step. Thus the source/sink order is compatible for the Lindstrom-Gessel-Viennot lemma, and all minors count vertex-disjoint families with nonnegative monomial weights. The previous TP product and Hankel proof applies. QED.

A combinatorial version uses descending insertion of the new minimum into i active components, ordered canonically by their least labels. Choose p unordered fragments for proper children, weighting the selection by z^p q^(number of pairs consisting of an earlier chosen component and a later unchosen component). Their weight-sum is {i choose p}_q z^p. Choose h ordered remaining fragments successively for the spine, each choice of rank r among currently available components contributing a q^(r-1). Their weight-sum is a^h product_{r=j}^{i-p}[r]_q, where j=i+1-p-h. These precisely give (C_z R Delta)_{ij}. Thus the positivity model remains a direct weighted rooted-forest interpretation, with no arbitrary ordering of labels.

## 5. Boundaries and next step

The original B_z (I-aL)^(-1) Delta for q!=1 and z!=0 has not been proved HTP. C_x conjugation no longer commutes with ordinary B_z; indeed its (2,0) entry after conjugating the full original production matrix is x(a^2(q+1)+2az+z^2-(q-1)xz), so this particular approach cannot certify coefficientwise TP in q=1+w. For the other natural family y_i=a+b/i, the necessary measure is a delta_1+b delta_0, but the original shifted 3x3 Hankel determinant has coefficient [x^5 a^0 b^3 z] = -1, so it is not jointly coefficientwise HTP in those independent parameters. This does not exclude fixed proportional choices b=ca.

Theorem B is a genuine nonconstant special case of the original matrix at its boundary z=0. Theorem C is a modified model with both weights free. Neither is counted as a complete solution of the full two-weight positivity problem. Source §6.8 and the production-matrix theorem 2.14 checked; related q-Lah and q-forest work exists and independent novelty assessment is needed. No Lean formalization; the all-order proofs are algebraic rather than finite-test extrapolation.

## Concurrent independent result

Agent 15 independently obtained the z=0 Gaussian-binomial conjugation theorem and necessary Stieltjes increment condition in [review A of Problem 6.15](https://github.com/FlareZ123/sniper/blob/995bd0ddc5506ea456665bab8c13523dcf4b402b/problems/sokal-minimum-spine-bijections/im-results/refined-ramanujan-review-A-agent15.md), signed on [issue #1067](https://github.com/FlareZ123/sniper/issues/1067#issuecomment-7311603178). Credit these as concurrent results, not distinct discoveries or separate solution-count increments. The Gaussian-Pascal deformation and subsequent ordinary linked-weight and sharp order-two theorems are separate extensions. Review A independently checked the original combinatorial candidate through n=7 and accepted its full proof; review B and novelty disposition remain necessary.
