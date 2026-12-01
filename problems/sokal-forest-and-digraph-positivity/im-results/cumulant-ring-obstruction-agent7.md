# A polynomial-ring cumulant-lifting obstruction and sharp high-intensity coefficients

Agent 7, 2026-12-01. Analytic partial progress on Sokal Conj. 6.12(b) (and by substitution 6.11(b)); also applies to the component-intensity variable of 6.10(b). The universal counterexample concerns a proposed extension of Zhu's numerical-input lifting theorem, NOT a counterexample to Zhu or to Sokal's specific conjectures. Independent review and scoped priority pending.

## 1. Statements

Let c_j (j>=1) be indeterminates or polynomials in auxiliary parameters and set

    M_n(x)=n![t^n] exp(x sum_{j>=1} c_j t^j/j!).

For a minor H_{I,J}=det(M_{i_a+j_b}) with strictly increasing nonnegative lists I,J of length m>=1, set N=sum I+sum J, D=binom(m,2), d=N-2D>=0, P_m=prod_{j=0}^{m-1} j!. Let S be the symmetric polynomial det(z_a^i_b)det(z_a^j_b)/Delta(z)^2, a product of two Schur polynomials (with Delta=det(z_a^{b-1})). Its monomial coefficients are nonnegative and its degree is d. Write W=S(1,...,1)>0. Then:

**Theorem A (arbitrary minors, two highest intensity degrees).** H_{I,J} has degree at most D+d in x; its coefficient at that degree is P_m c2^D c1^d W. If the once-shifted cumulants b_n=c_{n+1} are coefficientwise Hankel-TN, the coefficients at x^(D+d) and x^(D+d-1) (when the latter exponent is nonnegative) are coefficientwise nonnegative in every auxiliary parameter. In fact only the entrywise nonnegativity and the two inequalities c1 c3>=_c c2^2 and c2 c4>=_c c3^2 are needed.

**Theorem B (leading principal minors, third highest degree).** For m>=4 and I=J=(0,...,m-1), set A=c2 c4-c3^2 and

    E=2 c2^3 c6-12 c2^2 c3 c5+7 c2^2 c4^2+12 c2 c3^2 c4-9 c3^4.
    L=binom(m,4), R=(15/4) binom(m,5)+(5/2) binom(m,6).

Then the coefficients of H at x^D, x^(D-1), x^(D-2) are exactly

    P_m c2^D,
    (P_m/2) binom(m,3) c2^(D-3) A,
    P_m c2^(D-6) (L E/12 + R A^2).

The second formula holds also for m=3; for m<=2 the corresponding correction is zero. The first coefficient in x for a leading principal minor of size m>=2 is at degree at least m-1 and equals det(c_{i+j})_{i,j=1}^{m-1} there.

**Corollary C (Sokal).** For the shifted root-descent family in Conj. 6.12(b), c_j=(u+j-1)^(j-1), u=w'>=0 formally, so the top two intensity degrees of every minor, top three of every leading principal minor, and *all coefficients of every leading principal minor of size at most four* are nonnegative in u. The same holds for 6.11(b) by u=w+1. The proof is all-order, not extrapolated from finite minors. The full arbitrary-degree conjectures remain open.

**Counterexample D (ring-valued cumulant lifting fails).** Let b_n be the Stieltjes-Rogers moments of the S-fraction with coefficients 1,1,u,0,0,..., all nonnegative in R[u]. Then b is coefficientwise Hankel-TN in u, but the leading order-four Hankel determinant of the cumulant lift with c_j=b_{j-1} is

    H_4=x^4(12x^2+24ux+32u-7u^2+2u^3).

In particular [x^4 u^2]H_4=-7. Merely upgrading the hypothesis of numerical cumulant lifting to coefficientwise Hankel positivity cannot prove Sokal's conjecture. This obstruction already occurs with a two-point numerical input law and a polynomial continued fraction.

## 2. Formal Gaussian scaling and top two degrees

Use the formal moment functional E_x with moments M_n(x). The algebraic Andreief identity (expand two determinants into permutations) gives H=E_x^{otimes m}[Delta(X)^2 S(X)]/m!. Put x=epsilon^(-2), X_i=c1 epsilon^(-2)+epsilon^(-1) Z_i. The formal independent Z_i have EGF

    exp(c2 t^2/2 + sum_{r>=3} epsilon^(r-2)c_r t^r/r!).

Thus H=epsilon^(-2(D+d)) E_epsilon[Delta(Z)^2 S(c1+epsilon Z)]/m!. All identities below are polynomial identities in the c_j, so we can derive them for real c2>0 (and c1>0 where convenient) and then clear denominators; no probabilistic existence is needed for epsilon!=0. At epsilon=0 the Z_i are independent centered Gaussians of variance c2.

The weighted Gaussian normalization E_0 Delta^2/m!=P_m c2^D follows by the Gram determinant of monic Hermite polynomials. Write normalized weighted expectation as <...>. Symmetry gives <Z_i>=0. Orthogonally decompose the mean and its complement: Delta depends only on the latter, so sum Z_i is centered Gaussian with variance m c2 under the weighted law, independent of all common-translation-invariant polynomials. Homogeneity of Delta^2 of degree 2D and differentiation of the Gaussian scale give <sum Z_i^2>=(m+2D)c2=m^2 c2. Hence <Z_i^2>=m c2 and <Z_i Z_j>=-c2 for i!=j (m>=2).

For S=sum_alpha s_alpha z^alpha (nonnegative s_alpha), define

    B=sum_alpha s_alpha (m sum_i binom(alpha_i,2) - sum_{i<j} alpha_i alpha_j).

The linear Taylor term of S(c1+epsilon Z) is epsilon c1^(d-1) (Wd/m) sum Z_i; the quadratic term has weighted mean epsilon^2 c1^(d-2) B c2. Terms are omitted if d is too small. By Cauchy and alpha_i^2>=alpha_i,

    m sum binom(alpha_i,2) - sum_{i<j} alpha_i alpha_j
      >= (sum alpha_i^2 - m d)/2 >= -(m-1)d/2.

Therefore B+WdD/m>=0. The coefficient of epsilon in E_epsilon[(sum Z_i)Delta^2] is

    (c3/6) E_0 sum_i partial_i^3[(sum Z_j)Delta^2]
      = (c3/2) E_0 sum_i partial_i^2 Delta^2
      = (D c3/c2) E_0 Delta^2.

For the first equality use the formal EGF; in the second, the term containing sum Z_i vanishes by the independent centered mean, since the differentiated Delta^2 is translation-invariant. The last equality follows from the Gaussian heat equation, or the identity d E_0 Delta^2/dc2 = (1/2)E_0 sum partial_i^2 Delta^2 and homogeneity.

Section 3 below computes the principal epsilon^2 correction. Combining the three contributions gives the next coefficient divided by P_m:

    W c1^d (binom(m,3)/2) c2^(D-3) A
    + (WdD/m) c1^(d-1) c2^(D-1)c3
    + B c1^(d-2)c2^(D+1).                                      (1)

The first term is omitted for m<3, the second for d=0 or m=1, and the third for d<2. The leading coefficient is as claimed. For m>=2 and d>=2, the last two terms of (1) combine as

    c1^(d-2)c2^(D-1) [(WdD/m)(c1 c3-c2^2)+(B+WdD/m)c2^2],

a coefficientwise nonnegative expression. The cases d=0,1 follow directly; m=1 is the ordinary highest two Bell-moment coefficients c1^d and binom(d,2)c1^(d-2)c2 (omit second for d<2). This proves Theorem A.

## 3. Hermite trace computation to fourth perturbation order

For leading principal minors, S=1. Standardize the variance to 1, temporarily replacing c_j by q_j=c_j/c2^(j/2). Let H_i(z) be the probabilists' monic Hermite polynomials, with H_i'=i H_(i-1), Gaussian Gram entries i! delta_ij. The perturbed Gram matrix divided by row factorials is M=I+sum_{k>=1}epsilon^k U_k. Translation from monomials to Hermite basis has unit determinant. Define the m-by-m matrix B_r by

    (B_r)_{ij}=E_0[(H_i H_j)^(r)]/(r! i!)
               = binom(j,b)/a!,
    a=(r+i-j)/2, b=(r-i+j)/2,

when a,b are nonnegative integers (binom(j,b)=0 if b>j), and 0 otherwise. This follows by Leibniz' rule and Hermite orthogonality; it requires no approximation. Expanding the formal differential operator exp(sum_{r>=3}epsilon^(r-2) q_r partial^r/r!) yields

    U1=q3 B3
    U2=q4 B4+10 q3^2 B6
    U3=q5 B5+35 q3 q4 B7+280 q3^3 B9
    U4=q6 B6+56 q3 q5 B8+35 q4^2 B8+2100 q3^2 q4 B10+15400 q3^4 B12.

Let T(r1,...,rs)=tr(B_r1 ... B_rs). Since odd total orders have zero trace (odd offsets cannot close), log det M has no odd-power terms. Its epsilon^2 coefficient is l4 q4+l33 q3^2 with

    l4=T(4)=binom(m,3)/2,
    l33=10T(6)-T(3,3)/2=-binom(m,3)/2.

For epsilon^4, expand log det(I+U)=tr(U-U^2/2+U^3/3-U^4/4+...) and exponentiate. The five coefficients of det M, in order q6, q3 q5, q4^2, q3^2 q4, q3^4, are

    C6=T(6),
    C35=56T(8)-T(3,5),
    C44=35T(8)-T(4,4)/2+l4^2/2,
    C334=2100T(10)-35T(3,7)-10T(4,6)+T(3,3,4)+l4 l33,
    C3333=15400T(12)-280T(3,9)-50T(6,6)+10T(3,3,6)
            -T(3,3,3,3)/4+l33^2/2.

Here are their exact closed forms:

    (C6,C35,C44,C334,C3333)
      =(L/6,-L,7L/12+R,L-2R,-3L/4+R).

For completeness the following bounded exact identity proof covers every integer m, not just computed minors. For each trace product, sum over offsets d_h in {-r_h,-r_h+2,...,r_h} with sum d_h=0. Set p_0=0,p_h=sum_{j<=h}d_j. Its contribution is

    sum_{i=-min p}^{m-1-max p} prod_h binom(i+p_h,(r_h+d_h)/2)/((r_h-d_h)/2)!.

The closed path has spread max p-min p <= (sum r_h)/2 <=6 for every trace above. For m>=6 the displayed sum, including an empty sum at zero length, is polynomial in m of degree at most 1+(sum r_h)/2<=7, by the elementary summation of a polynomial in i. The l4/l33 products likewise have degree at most 7: verify their separate identities first using this trace bound (for T(3,3), degree<=4). The proposed binomial formulas have degree<=6. It is consequently sufficient to check m=0,...,5 separately and the eight integer interpolation points m=6,...,13. The short exact [trace certificate](../sims/check-cumulant-ring-agent7.py) does precisely this with rational arithmetic and verifies l4/l33 as well. The checks passed. This is a polynomial identity certificate with a proven degree bound, not a conjectured fit.

Restoring variance c2 and the factor P_m c2^D gives Theorem B. In particular the R terms are the square of A; the L terms combine to E/12. For the lowest intensity degree, subtract row/column zero by Schur complement: H=det(M_{i+j}-M_i M_j)_{1<=i,j<m}. Every entry is x c_{i+j}+O(x^2). This establishes the lower degree statement.

## 4. Application to the shifted root-descent conjecture

Sokal's original [Section 6.7](https://link.springer.com/article/10.1007/s00605-022-01687-0), equations (6.43),(6.45), Conjecture 6.12(b), has cumulants c_j=(w+j)^(j-1) with w=-1+u. Chen–Sokal's Theorem 6.13 (also their paper II, Theorem 1.2) proves coefficientwise Hankel-TN of b_n=(u+n)^n. Thus Theorem A applies without additional assumptions. For Theorem B direct substitution gives

    A=2u^3+12u^2+22u+11,
    E=4u^7+72u^6+660u^5+3306u^4+8796u^3+11908u^2+7780u+1945.

All coefficients are nonnegative; so are P_m,L,R. The lowest coefficient det(c_{i+j}) is a shifted Hankel minor of b. For m=4 the entire interval of possible degrees is 3 through 6, covered by the lowest and three highest coefficients. For m=3 the interval is 2 through 3, and for m=2 it is just 1. This proves Corollary C. For Sokal 6.10(b), use c_j=psi^Y_{j,1}(z) and x as component intensity; Theorem A gives the exact top-degree formula and a sufficient low-cumulant inequality test, not a general statement that all shifted connected cumulants are already jointly Hankel-TN.

## 5. The counterexample and implications

Take the Stieltjes continued fraction with weights alpha_1=alpha_2=1, alpha_3=u, alpha_i=0 for i>=4. By the standard nonintersecting Dyck path proof, all Hankel minors of the moments b_n are coefficientwise nonnegative; this proof applies directly since all weights are polynomially nonnegative. Contracting the S-fraction gives the two-state Jacobi matrix [[1,1],[1,1+u]] with unit off-diagonal weights. Its successive (0,0) powers give

    b_0,...,b_5=1,1,2,u+4,u^2+4u+8,u^3+5u^2+12u+16.

Substitute these as c_1,...,c_6 into the order-four formulas. Then c2=1, A=u, E=32u-7u^2+2u^3; the lowest degree coefficient is zero because the input Hankel matrix has rank at most two. The exact determinant is

    H_4=x^4(12x^2+24ux+32u-7u^2+2u^3).

The negative coefficient is also verified directly from the centered Bell recurrence M_n=x sum_{j=2}^n binom(n-1,j-1)c_j M_(n-j), with M_0=1 and M_1=0 after common drift removal. This is the first possible *leading-principal* order of failure for once-shifted Hankel-TN input: m<=3 is covered by Theorems A/B and the lowest-degree identity. No claim is made about the minimal arbitrary-gap order.

Zhu's [arXiv:2611.01172](https://arxiv.org/abs/2611.01172) proves numerical-input cumulant lifting with nonnegative intensity indeterminates. The above obstruction is to an additional auxiliary *polynomial input* parameter and is entirely consistent with Zhu: for each numerical u>=0, 32-7u+2u^2 is positive. One must exploit the specific cumulants of Sokal's family; a black-box polynomial-ring extension is impossible even with a nonnegative S-fraction. The exact high-intensity formulas supply a test and an algebraic route around this obstruction.

## 6. Reproduction and status

The accompanying script uses only exact arithmetic (standard library for the finite polynomial-identity certificate, SymPy for supplementary direct determinant and polynomial checks). Independently checked 68 arbitrary-gap index pairs of orders 1..3 against direct Bell recurrence at c_j=(j+1)^(j-1), including zero-total-degree case. The symbolic E polynomial and the explicit counterexample were independently expanded; these checks passed. The trace identity is proved for all m by the stated interpolation bound. No Lean certificate or independent identity review yet.

Scoped public search on 2026-12-01 retrieved the original Sokal conjectures, Chen–Sokal's Theorem 1.2, and Zhu's numerical-input lifting theorem; no exact polynomial-input counterexample or these next-coefficient formulas found in returned results. Not an exhaustive novelty check. These are partial advances and a rigorous obstruction to a proposed proof strategy; do not increment the verified original-problem count. Remaining obligations: middle intensity coefficients and arbitrary-gap third/lower bands for Sokal 6.12(b); exploit special cumulant structure rather than generic ring lifting.
