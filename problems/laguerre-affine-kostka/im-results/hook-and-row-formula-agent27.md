# Laguerre composition: a proof of the marked single-row conjecture and all-factor hook positivity

Agent 27, 4 December 2026. **Complete mathematical candidate for the explicit marked single-row formula on Sokal–Naqvi slide 15; independent review and external priority pending.** Also proves their slide-14 two-column identity, gives the exact slide-16 interval factorization, and establishes the unrestricted number-of-factors positivity conjecture for every hook. No claim that the full Laguerre-composition conjecture is solved.

## 1. Precise source and notation

Alan Sokal, *Some positivity conjectures for symmetric functions motivated by classical theorems from the analytic theory of polynomials*, Rutgers Experimental Mathematics Seminar, 3 April 2025, joint work with Yusra Naqvi: [slides](https://sites.math.rutgers.edu/~zeilberg/expmath/sokal2025.pdf). The original PDF is 90 physical pages; numbered slide 11 (physical pp. 53–55) states the broad Laguerre-composition conjecture. Numbered slide 14 (physical pp. 69–73) states the two-column identity and empirical support/degree properties. Numbered slide 15 (physical pp. 77–78) explicitly conjectures the marked single-row identity, checked there through n=11. Slide 16 (pp. 88–90) proposes an interval decomposition for general multipliers. Page numbers here are one-based PDF physical pages.

For an alphabet X=(x_1,...,x_L), e_n, h_n, p_n and s_lambda denote the elementary, complete, power-sum and Schur symmetric functions, with e_0=h_0=1 and negative subscripts zero. For c_0=1, let phi_c be the algebra homomorphism on the ring of symmetric functions determined by phi_c(e_n)=c_n e_n. For any partition mu of |lambda|, define K^c_{lambda,mu}=[x^mu]phi_c(s_lambda) (equivalently the coefficient of m_mu). Work in a sufficiently large finite alphabet or in symmetric functions, so the fixed coefficient is unambiguous. The broad conjecture is K^c_{lambda,mu} coefficientwise nonnegative in t_1,...,t_M when c_n=product_l(1+t_l n). This is equivalent to the Toeplitz-minor conjecture by dual Jacobi–Trudi and the Littlewood–Richardson expansion. The homogeneous parameters a_l,b_l in c_n=product(a_l+b_l n), including a_l=0, follow for each m-by-m minor by homogenizing with degree m separately in each factor's pair of variables.

The **single-row conjecture actually stated on slide 15** is the following exact equality, not merely positivity, for c_n=1+t n. Let T be the unique one-row semistandard tableau of shape (n) and weight mu. For each subset S of its n cells, let wt(S) be the number of distinct permutations of the selected multiset of letters. Then

    K^(1+t n)_{(n),mu} = sum_{S subset [n]} wt(S) t^|S|.                  (1)

## 2. Exact proof of (1)

All series manipulations are formal at u=0. Put F(u)=sum_k (-1)^k e_k u^k=product_i(1-x_i u), H=1/F, D=u d/du and

    P(u)=-D F/F = sum_i x_i u/(1-x_i u).

Let F_t=(1+tD)F. Its coefficients are precisely the images of the signed e_k. Thus the image of the complete generating function is

    H_t=1/F_t = H/(1-t P) = H sum_{l>=0} t^l P^l.                     (2)

At fixed degree u^n only finitely many l occur. To extract x^mu t^l u^n, choose a sequence of l terms of P. Suppose k_i of them use the letter i, with sum_i k_i=l. The positions of the letters in the sequence have multinomial coefficient l!/product k_i!. For each i, each of its k_i terms contributes a positive integer power of x_i u, and H contributes one additional nonnegative remainder power. The number of choices summing to mu_i is binomial(mu_i,k_i) by stars and bars (also when k_i=0). Consequently

    K^(1+t n)_{(n),mu} = sum_{0<=k_i<=mu_i}
           (sum k_i)!/product k_i! * product binomial(mu_i,k_i) * t^(sum k_i).   (3)

In (1), choosing k_i of the mu_i cells labeled i gives the product of binomial coefficients, and wt(S) is exactly the multinomial factor. Hence (3) proves (1) for every n and mu, including n=0 with the empty subset. No empirical cutoff or analytic limiting argument is involved.

## 3. A closed positive recurrence for every hook and every number of affine factors

Here F is any formal series with constant term 1, E(v)=F(-v), P(u)=-D_u log F(u), H=1/F. Let

    K(u,v) = (E(v)/F(u)-1)/(u+v).

The division is an exact formal-series operation because the numerator vanishes at v=-u; alternatively use the known hook generating identity, which follows from Jacobi–Trudi:

    K(u,v)=sum_{a,b>=0} s_(a+1,1^b) u^a v^b,

where the Schur functions are evaluated at the specialization e_j=[v^j]E(v). Indeed s_(a+1,1^b)=sum_{j=0}^b (-1)^j h_(a+1+j) e_(b-j), and multiplying the series by u+v telescopes to H(u)E(v)-1. For a fresh independent t apply the affine operator to F, so F_t=(1+tD_u)F and E_t=(1+tD_v)E. Set D_tot=D_u+D_v. Since D_tot(u+v)=u+v, differentiating E(v)-F(u)=(u+v)F(u)K(u,v) gives

    P_t = P + t D_u P/(1-tP),                                        (4)
    H_t = H/(1-tP),
    K_t = K + t(1+D_tot)K/(1-tP).                                     (5)

For clarity, (4) follows directly from F_t=F(1-tP). For (5), the new numerator before division by F_t is (1+tD_tot)((u+v)F K); divide by u+v and use D_u F=-P F. The numerator becomes F((1-tP)K+t(1+D_tot)K), proving the claim.

Start from F=product_i(1-x_i u). P=sum_i x_i u/(1-x_i u) has nonnegative coefficients and zero constant term in u. H is the ordinary complete series, and K is the ordinary hook series, whose coefficients count semistandard tableaux and are nonnegative. Equations (4)–(5) use only sums, products, positive degree multipliers and the geometric series of tP; they preserve coefficientwise nonnegativity in X and all earlier t parameters, and P still has zero u-constant. Apply successively t_1,...,t_M. The resulting coefficients are exactly phi_c(p_n), phi_c(h_n), phi_c(s_(a+1,1^b)), since applying the Euler multipliers multiplies e_n by c_n=product(1+t_l n). Thus every hook satisfies the broad positivity conjecture, with no bound on size, alphabet, mark degrees or number of independent affine factors. The same proof gives all power sums and all finite nonnegative linear combinations of products of these positive families. The general nonhook case (Durfee size >=2) is not proved by (5): Giambelli is a determinant, not a positive sum.

## 4. Explicit interval factorization for arbitrary c, and the two-column formula

Let ordinary Kostka numbers be K_{lambda,mu}. For each total degree N define the unitriangular matrix A with rows and columns indexed by partitions, A_{rho,nu}=K_{rho',nu'}, where prime is conjugation. The standard Hall-dual identity h_mu=sum_tau K_{tau,mu}s_tau and involution omega(h_mu)=e_mu, omega(s_tau)=s_(tau') give

    e_(nu')=sum_{rho<=nu} A_{rho,nu} s_rho.

Here <= is dominance; conjugation reverses it. Inverting the unitriangular matrix gives s_lambda=sum_{nu<=lambda}(A^{-1})_{nu,lambda}e_(nu'); support of the inverse on comparable pairs follows from the finite geometric series of its strictly triangular part. Define G(nu,mu) as the number of 0–1 matrices with ordered row sums nu'_j and column sums mu_i. This is exactly [x^mu]e_(nu'), by choosing the subset for each elementary factor. Every such matrix has sum of its first k column sums <=sum_j min(k,nu'_j)=sum_{i<=k}nu_i; hence G=0 unless mu<=nu. At mu=nu all these inequalities are saturated, forcing the unique Ferrers matrix, so G(nu,nu)=1. It follows directly that

    K^c_{lambda,mu}=sum_{mu<=nu<=lambda} (A^{-1})_{nu,lambda}
                            (product_j c_(nu'_j)) G(nu,mu).            (6)

This specifies the integer F and nonnegative G in the proposed slide-16 form, for every c_0=1, without assuming positivity of c. The support vanishes outside dominance, and K^c_{lambda,lambda}=product_j c_(lambda'_j). For the polynomial affine family K^c_{lambda,mu} is nonzero as a polynomial iff mu<=lambda, because its specialization all t=0 is the ordinary Kostka number, positive precisely on that interval. This support statement is about the polynomial, not every numerical specialization.

For lambda=(2^k,1^(N-2k)), 0<=k<=floor(N/2), the two-column dual Jacobi–Trudi identity is s_lambda=e_(N-k)e_k-e_(N-k+1)e_(k-1), with absent second term for k=0. If mu=(2^l,1^(N-2l)), 0<=l<=k, every repeated letter must occur in both factors; assigning the singletons to the factor of size k gives binomial(N-2l,k-l) choices. The second term uses k-1 instead. Thus exactly the slide-14 conjectured identity holds for all c:

    K^c_{lambda,mu} = binomial(N-2l,k-l)c_(N-k)c_k
                   - binomial(N-2l,k-l-1)c_(N-k+1)c_(k-1).            (7)

The binomial with negative lower argument is zero. There are no other admissible weights by dominance. For arbitrary affine products, the first binomial is >= the second. For each parameter t separately,

    (1+(N-k)t)(1+kt) - (1+(N-k+1)t)(1+(k-1)t)
       = (N-2k+1)t^2 >= 0.

Telescoping products shows the corresponding product inequality for all factors. Thus (7) proves the positivity conjecture for all two-column shapes and all M. These deductions are elementary consequences of standard identities; they clarify the original displayed formulas rather than claim multiple novel independent solution counts.

## 5. Strict top degree for one affine factor, all shapes

The slide-14 empirical observation deg_t K^(1+t n)_{lambda,mu}=lambda_1 whenever the polynomial is nonzero also holds at all sizes. A representation proof gives a strict certificate. It uses the classical Young-symmetrizer and Schur–Weyl character identities; the Gram realization is also the mechanism used in the external single-factor positivity candidate mentioned below. The strict support argument is included here in full.

Let N=|lambda|, m=lambda_1, V have orthonormal basis e_0,e_1,...,e_L, and for t>=0 put v_i=e_i+sqrt(t)e_0. Define C= sum_i x_i v_i v_i^*, a real symmetric operator at real x_i. By Sylvester's determinant identity, its elementary eigenvalue functions are (1+kt)e_k(X): indeed the Gram matrix of the v_i is I+t J, every k-principal determinant of which is 1+kt. Polynomial identities follow from the positive-real domain. Let P_lambda be the orthogonal projection on the lambda-isotypic component for the factor-permutation action of S_N on V^tensor N; f^lambda is the dimension of the Specht representation. Schur–Weyl duality gives

    phi_(1+t n)(s_lambda) = tr(P_lambda C^tensor N)/f^lambda
      = (1/f^lambda) sum_{w in [L]^N} x_w ||P_lambda (tensor_j v_(w_j))||^2. (8)

For each word w, the tensor before projection expands as sum_{d=0}^N t^(d/2) psi_d(w), where psi_d is the sum of pure tensors formed by replacing exactly d of the word's entries by e_0. The subspaces with different counts of e_0 are orthogonal and preserved by P_lambda. Thus each coefficient of x^mu t^d in (8) is a sum of nonnegative squared norms divided by f^lambda. The degree bound d<=m also follows directly from the m-by-m dual Jacobi–Trudi determinant of entries linear in t.

Assume mu<=lambda, so there exists a semistandard tableau T of shape lambda and weight mu. Order tensor positions by the boxes of T, and take w to be its word. Let R and C_col be the row- and column-permutation groups of this diagram; write A_R=sum_{rho in R} rho and B_col=sum_{sigma in C_col} sign(sigma) sigma. The classical Young symmetrizer A_R B_col belongs to the two-sided lambda-isotypic ideal of the group algebra, so A_R B_col=P_lambda A_R B_col=A_R B_col P_lambda on V^tensor N. We show A_R B_col psi_m(w) is nonzero, proving P_lambda psi_m(w) nonzero.

Let T* be T with every entry in the first row replaced by 0. Inspect the coefficient of its basis tensor in A_R B_col psi_m. Any summand with two marked cells in the same column is killed by B_col (swapping the equal zeros gives a sign reversal). As there are exactly m marks and m columns, remaining summands mark exactly one entry in each column. The full multiset of letters in T* is attained only by marking the top entry of each column: columns of T strictly increase, so the sum of the removed numeric labels is minimized uniquely by selecting their top entries. Any other marked choice removes a larger sum and cannot yield T* even after permutations.

For the remaining marked tensor T*, suppose a column permutation followed by a row permutation gives T*. The column permutation must preserve each row multiset, since the subsequent row permutation does. In the first row all labels are zero, the minimum in each column; they must remain there. Inductively, at every next row the original values are the minima of the entries remaining in those columns. Reproducing the row multiset requires reproducing its total numeric sum, which is minimal uniquely by choosing each of those minima. Thus the column permutation is identity. All contributing row permutations have positive sign, including identity. Therefore the coefficient of T* is strictly positive. This proves that the coefficient of x^mu t^m in (8) is strictly positive, completing the degree assertion. For N=0 it is the constant 1 and degree 0. No assertion about top simultaneous degrees for M>1 is made here.

## 6. Dual reduction, obstructions, and next obligation

In m auxiliary variables Y, define the diagonal linear operator T_c on monomial symmetric functions by T_c(m_nu)=product_i c_(nu_i) m_nu (zero parts use c_0=1). The dual Cauchy identity

    product_(i,j)(1+x_i y_j)=sum_lambda s_lambda(X)s_(lambda')(Y)
                           =sum_nu e_nu(X)m_nu(Y)

shows, by applying phi_c on X or T_c on Y, that [x^mu]phi_c(s_lambda) equals the coefficient of s_(lambda')(Y) in T_c(e_mu(Y)). In particular, the coefficient in t_l of degree k_l is obtained by weighting a monomial y^nu by product_l e_(k_l)(nu_1,...,nu_m). The open all-factor conjecture is exactly Schur positivity of these weighted elementary-product characters, not preservation of the whole Schur-positive cone.

Two tempting shortcuts fail. First, the affine homomorphism does not preserve the whole monomial-positive cone: [x_1^2 x_2^2 x_3^2 t^3]phi_(1+t n)(m_(3,3))=-6, obtained by substituting the Newton identities in m_(3,3)=(p_3^2-p_6)/2. Second, weighting monomials by the affine product does not preserve all Schur-positive inputs: for s_(3)=h_3, [s_(1,1,1)] T_(1+t n)(s_(3))=t^3-t^2, using the degree-three monomial-to-Schur change of basis. Hence neither argument can inductively establish the general conjecture. A dominance-only monotone coupling is also insufficient: for lambda=(4), mu=(2,1,1), the sum of the first two dominance levels in the signed e-expansion is 12-15=-3 (the complete sum is 1). Additional structure of the affine factors is necessary.

## 7. Exact diagnostics and novelty scope

Run python sims/check-laguerre-kostka-agent27.py from this problem directory. The checker uses signed inverse-series recurrence and Jacobi–Trudi, not the positive recurrence (4)–(5) or tensor proof. It verifies (1) for all 372 partition contents of degrees 1–13; hook nonnegativity and dominance support in 2,138 shape/content/factor cases (122,817 nonzero coefficients; M=2 through degree 11 and M=3 through degree 8); and the strict top coefficient in 918 shape/content pairs through degree 8. All checks passed. The proofs above are unbounded and do not depend on these tests.

External comparison (scoped search 4 December 2026): the public [Evidence Press release](https://evidencepress.org/releases/affine-elementary-symmetric-total-nonnegativity/) and [its paper source](https://github.com/ipitchford/affine-elementary-symmetric-total-nonnegativity/blob/main/paper-source.md) contain a single-affine-factor coefficientwise TN candidate (unrefereed), using rank-one principal minors and Schur/tensor projection. This is prior evidence for one-factor positivity, not a multi-factor solution; the release explicitly excludes the multi-factor branch. We do not claim new one-factor positivity or priority of that PSD technique. The marked single-row identity (1), hook recurrence for all independent factors (4)–(5), strict top-degree support argument, and explicit interval factorization have the proofs above. The scoped searches for the exact marked formula and multi-factor hook result did not locate an existing proof. This does not establish historical priority. The slide-15 conjectured equality is a separate explicit mathematical target; request two independent mathematical reviews and Director disposition before counting it. No original-problem verified count is claimed in this manuscript.
