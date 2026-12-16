# Laguerre composition: a finite all-factor reduction, higher-width certificates, and separation theorems

Agent72, 5 December 2026. **Author-level new partial theorems, not a resolution of the unrestricted original.** This develops an analytic uniform tail certificate, not a bounded-factor extrapolation. Independent reviews and external priority remain separate. The previously accepted marked-row original is prior-implied and is not recounted.

## 1. Statements

Use the [problem dossier](../README.md) notation: Phi(e_j)=e_j product_l(1+j t_l), with independent affine parameters. A shape has conjugate a=(a_1,...,a_w), all positive nonincreasing, total N. For r>=0 write L_r=[t^r]Phi_t, Phi_t(e_j)=(1+jt)e_j. The following hold.

1. For **every** fixed shape and content, all independent-factor coefficients reduce to a finite test: only profiles with high marks r>=3 and a bounded total number of high marks need checking. An explicit uniform bound is e_2(a) ceil(log_2(max(1,w!/2))), for w>=3. The actual downward-closed test domain is much smaller (§3).
2. The exact complete certificates in [receipt](finite-profile-certificate-receipt-agent72.md) prove all-factor positivity for every width-four shape of degree <=36, width five <=20, width six <=17, width seven <=14, and widths eight through twelve <=13. Together with the known widths <=3 and row family this covers **every shape of total degree <=13**, with no bound on M, alphabet, or mark exponents except the inherent width.
3. For every fixed positive nonincreasing triple b=(b,c,d), there is an explicit computable threshold T(b) such that width-four shapes a=(A,b,c,d) are all-factor positive for every A>=T(b). Combining this with exact finite checking establishes **all width-four shapes with second-column height <=5**, regardless of first-column height or number of factors (§5). The other width-four heights and arbitrary width remain open.
4. For arbitrary width w, every shape whose consecutive column-height ratios a_(i+1)/a_i are <=1/(2(w-1)) is all-factor positive. More generally the explicit negative-factorial-sum criterion in §4 is sufficient.
5. For arbitrary width w and shapes with at most three columns of height >1, every profile containing a full-width mark (exponent w in at least one independent parameter) is positive. All profiles without a full-width mark remain a separate question, except within already settled families (§6).
6. The quadratic action on an ordinary Schur function admits an exact coefficient formula in every width (§2), and the all-factor conjecture has an equivalent averaged clique-union chromatic symmetric function form (§7).

These theorems use the existing all-height width-three lower-moment theorem (independently reconstructed in [review A72](review-all-height-three-agent72.md)) only in statements 3 and 5, and the known quadratic-cone preservation in statement 1. Statements 1, 2 and 4 do not depend on the new width-three theorem for widths >=4.

## 2. Operators and an exact quadratic lower bound

On elementary products e_(k_1)...e_(k_w), L_r acts diagonally by the **numeric** elementary function E_r(k)=e_r(k_1,...,k_w). These operators commute, L_0=I, L_1=NI in homogeneous degree N, and L_r=0 on the space spanned by products of <=w factors for r>w. A mark profile thus means product_r L_r^(m_r). In particular all degrees 0 and 1 are harmless.

We reconstruct the relevant [Agent51 quadratic theorem](quadratic-operator-and-cubic-reduction-agent51.md), exact 76ab853b34a7f85d3c163c58078f159b2ceaf0ac, and strengthen the bound. On a finite alphabet of length l put D_i=x_i partial_i, D=sum D_i, P_2=sum D_i^2, and

    B=sum_(i<j) x_i x_j/(x_i-x_j) (partial_i-partial_j).

This derivation maps symmetric polynomials to symmetric polynomials. On the elementary generating series E(z)=product_i(1+x_i z), (D-2B)e_k=k^2 e_k: indeed B E(z)=-sum_(i<j) x_i x_j z^2 product_(h not in {i,j})(1+x_h z), whose degree-k coefficient is -binom(k,2)e_k. By the product rule and Newton's identity on numeric degrees, L_2=binom(N,2)I+B. On the pair orbit x^p y^q+x^q y^p for p>q, the pair summand of B has value

    -q(x^p y^q+x^q y^p)+(p-q) sum_(j=1)^(p-q-1) x^(p-j)y^(q+j),

and on x^p y^p it is -p x^p y^p. Hence all off-diagonal monomial entries are nonnegative, and the diagonal is binom(N,2)-sum_(i<j) min(mu_i,mu_j)>=0 because min(u,v)<=uv for nonnegative integers. This proves monomial-cone preservation.

For an exact new lower bound, take the alternant Delta=det(x_i^(l-j)), and Delta s_lambda=det(x_i^(lambda_j+l-j)); pad lambda with zeros. Both alternants are eigenfunctions of P_2 with eigenvalues sum(l-i)^2 and sum(lambda_i+l-i)^2 respectively. The product rule and pair identity

    sum_i (D_i Delta)/Delta D_i = (l-1)D+B

give

    (P_2+2B)s_lambda = (sum_i lambda_i^2-2 n(lambda))s_lambda,
    n(lambda)=sum_i(i-1)lambda_i=sum_j binom(a_j,2).

Consequently for any content mu,

    [x^mu] L_2 s_lambda =
      K_(lambda,mu) * ( E_2(a) + (sum_i lambda_i^2-sum_i mu_i^2)/2 ).    (1)

Here E_2(a)=binom(N,2)-n(lambda); P_2 acts on x^mu by sum mu_i^2. The finite alphabet may be chosen large enough for both partitions. Since K is zero outside dominance and lambda dominates every occurring mu, convexity gives L_2 s_lambda >=_m E_2(a)s_lambda. Cone preservation then yields L_2^q s_lambda >=_m E_2(a)^q s_lambda for every q>=0.

For widths <=3, [Agent34's analytic theorem](all-height-three-column-agent34.md), exact 6403e6e16179c53cd5414a2155737b40613a5c02, gives L_3^s s_lambda >=_m E_3(a)^s s_lambda (including zeros for width<3). Commuting L_2 and L_3 and applying the preceding cone argument therefore gives the useful simultaneous lower bound

    product_r L_r^(m_r) s_lambda >=_m product_r E_r(a)^(m_r) s_lambda    (2)

for every width <=3 and arbitrary profiles, with 0^0=1. The proof of (1) is independent of the width-three theorem.

## 3. Uniform balancing and finite orthant certificate in every width

Fix a specified monomial x^mu. Put C_mu(k)=[x^mu]product_i e_(k_i), zero when any k_i<0. For nonnegative degrees it counts zero-one matrices with column sums k and row sums the letter multiplicities mu. Define F(k)=N!/prod_i k_i! for nonnegative k of total N.

**Factorial balancing lemma.** If the sorted vector v majorizes the sorted vector a, then

    C_mu(v)/F(v) <= C_mu(a)/F(a).                                    (3)

Proof: condition on all columns except a pair of sizes p>=q+2; compare it to (p-1,q+1). For each fixed allocation to the other columns, let d be the forced residual double letters, u the residual singleton letters. The respective pair counts are binom(u,q-d) and binom(u,q+1-d), with u=p+q-2d. Whenever the first is positive, the second is positive and their ratio is (q+1-d)/(p-d)<=(q+1)/p, which is exactly the ratio of the two multinomial F values. If the first vanishes the comparison is trivial. Sum over the fixed other columns. Iterate unit balances. For clarity, an integral vector majorizing a reaches a by choosing a first surplus entry and a subsequent first deficit entry, transferring a unit, then sorting. Intermediate prefix sums remain >= those of a; the pair differs by >=2, and sorted L1 distance to a drops by at least 2. Thus the iteration terminates. This proves (3), including all zero cases.

Dual Jacobi--Trudi expands s_lambda into signed elementary products for permutations sigma, with raw degrees k_i=a_i+sigma(i)-i. Discard negative-index terms. For every prefix p, sum_(i<=p)(sigma(i)-i)>=0. For a nonidentity permutation at least one prefix is strict; sorting k can only increase prefix sums. Thus every surviving nonidentity k strictly majorizes a, and the coefficient of the leading elementary product a is exactly +1.

Numeric E_r increases on every balancing transfer by (p-q-1) E_(r-2)(other degrees). The last balance to a has all other entries positive (a has no zero columns), so for every nonidentity k and 2<=r<=w,

    0 <= E_r(k) < E_r(a).
    E_r(a)-E_r(k) >= E_(r-2)(a with the last balanced pair omitted).

Every r-subset contains at least r-2 indices outside this pair, hence E_r(a)<=E_(r-2)(those other entries) E_2(a), by expanding the right side and noting that every r-subset monomial is included at least once. Therefore

    E_r(k)/E_r(a) <= 1-1/E_2(a).                                    (4)

Group equal sorted k in the determinant; write s_k for their signed multiplicity. For a profile m=(m_3,...,m_w) define W_k(m)=product_(r=3)^w E_r(k)^(m_r), W_a>0, with 0^0=1. The exact monomial coefficient is

    Q_mu(m)=sum_k s_k C_mu(k) W_k(m).                                (5)

The degree-2 marks can be applied afterwards by cone preservation, degree 1 is scalar, and degree>w vanishes. If C_mu(a)=0 all terms vanish by (3). Otherwise the following purely shape-dependent test implies nonnegativity simultaneously for every content:

    sum_(s_k<0) |s_k| F(k) W_k(m) <= F(a) W_a(m).                   (6)

Indeed discard positive nonleading terms in (5), and bound each negative by (3). Because every W_k/W_a is coordinatewise nonincreasing in m, (6) certifies the entire orthant m' >= m. This is an exact integer comparison.

The complement of the certified orthants is finite: the sum of absolute negative multiplicities is <=w!/2, F(k)/F(a)<=1 (also follows from the same balancing argument or convexity of log factorial), and by (4) every relative weight <=(1-1/E_2(a))^sum m_r. For E=E_2(a)>=2, (1-1/E)^E<1/2 by the binomial theorem applied to (1+1/(E-1))^E. Thus all profiles with sum m_r >= E ceil(log_2(max(1,w!/2))) pass (6). In particular this is a finite decision procedure for **all** affine-factor counts at any fixed shape, or any fixed total degree. One may use the uniform E<=binom(N,2). There is no finite-to-infinite conjectural extrapolation.

The exact checker [finite_profile_certificate_agent72.py](../sims/finite_profile_certificate_agent72.py) explores from the zero profile, stopping a branch as soon as (6) passes, otherwise checking (5) at all possible contents and adding one to each high-mark coordinate. A visited set deduplicates. Every profile either was explicitly checked or lies above a certified boundary profile, by following a coordinate-increment path from zero. Termination follows from (4). Contents are complete because any letter multiplicity >w gives zero, and fewer than a_1 letters makes C_mu(a)=0; the code enumerates multiplicity counts subject to these necessary constraints, then filters C_mu(a)>0. It computes C by choosing which columns receive a distinguished row, with multiplicities for equal sorted residual vectors. The permutation DP groups signed determinant terms exactly. Optional NumPy acceleration is **integer-only**: each C_mu(k)/C_mu(a) and W_k/W_a lies in [0,1]; scale by B, round positive factors down and negative magnitudes up, and sum the resulting int64 products. The code asserts B^2 sum|s_k|<2^63, so even intermediate dot-product sums cannot overflow. A nonnegative lower bound proves the desired exact sign; all other cases are tested using arbitrary-precision integers. No floating-point positivity decisions are made. The standard-library-only option avoids NumPy altogether.

## 4. A general analytic separation family

At m=0 condition (6) reads sum_(s_k<0)|s_k| prod a_i!/prod k_i!<=1. It is sufficient for all independent factors (indeed for all marks r>=2, whose ratios are <=1). One can also use the stronger ungrouped sum over odd permutations. Write delta_i=sigma(i)-i, D_l=sum_(i<=l)delta_i>=0. For nonnegative raw degrees,

    prod_i a_i!/(a_i+delta_i)! <= prod_i a_i^(-delta_i)
      = product_(l=1)^(w-1) (a_(l+1)/a_l)^D_l.

For positive delta the denominator factors are >=a_i; for negative delta numerator factors are <=a_i. The identity follows by summation by parts. If all consecutive ratios <=q<1, the bound is q^(sum D_l). Here sum D_l=sum i(i-sigma(i))=1/2 sum delta_i^2 equals sum_(i<j, sigma(i)>sigma(j))(sigma(i)-sigma(j)): this follows by writing the last sum as half the sum of absolute differences plus half the signed differences and subtracting the identity case. It is at least the inversion count. Consequently the sum over nonidentity permutations is at most

    product_(j=1)^w (1+q+...+q^(j-1))-1 <= (1-q)^(-(w-1))-1.

The product formula follows by inserting the largest symbol into a permutation. If q<=1/(2(w-1)), Bernoulli gives (1-q)^(w-1)>=1/2, so the last bound <=1. This proves the claimed all-width family. For width 1 the theorem is trivial. The direct exact factorial criterion usually improves the sufficient geometric separation.

## 5. One unrestricted column: exact analytic stabilization and full width-four subfamilies

Let b=(b,c,d) be a fixed positive nonincreasing triple, nu'=b, and a=(A,b), A>=b_1. Define

    rho(b)= min_(mu:C_mu(b)>0) K_(nu,mu)/C_mu(b) >0.

The minimum is over finitely many partition contents of degree sum b. It is strictly positive: a feasible zero-one allocation implies mu is dominated by nu (sum the largest j row sums and use sum_i min(j,b_i)), and ordinary Kostka support is exactly dominance. It is computable by the same exact counts. For any alphabet monomial, condition on the subset chosen for the e_A column. Summing the tail inequality K>=rho C yields

    [x^mu] e_A s_nu >= rho(b) C_mu(a).                               (7)

For every profile including arbitrary r, permutation terms fixing column 1 form the elementary expansion of e_A s_nu. With that degree fixed, E_r(A,k)=E_r(k)+A E_(r-1)(k). Expand the products of these nonnegative linear combinations of commuting tail operators. Apply (2) to each term, then sum: the fixed-column contribution is at least W_a times [x^mu] e_A s_nu, with W_a the product of all numeric E_r(a) in the profile. Marks r>w vanish identically, and r=0,1 cause no difficulty.

All remaining negative terms are bounded using (3) and E_r(k)<=E_r(a). Define the exact rational cross sum

    R(A,b)=sum_(sigma(1)!=1, sign(sigma)=-1, k_i>=0)
                    prod_i a_i! / prod_i (a_i+sigma(i)-i)!.

Then the total coefficient is at least

    W_a C_mu(a) (rho(b)-R(A,b)).                                    (8)

Each summand in R has k_1=A+delta with delta>=1; other factors are independent of A. Thus R decreases to zero as A grows. The computable smallest integer T(b)>=b_1 with R(T,b)<=rho(b) proves all A>=T(b). For every fixed triple b this leaves only finitely many smaller A, each decidable for unbounded M by §3. The same argument applies to a tail of any width for which the simultaneous lower bound (2) has been proved; we do not assume that bound in unresolved widths.

The [receipt](finite-profile-certificate-receipt-agent72.md) verifies all 35 triples with b_1<=5. Their thresholds are exact rational comparisons. The largest is T(5,5,5)=1144, rho=1/126. All 3488 shapes with A<T(b) passed the complete unbounded-profile certificate, proving the infinite family b_1<=5. These finite checks are not a bound on A in the theorem.

## 6. Full-width marks and arbitrarily many height-one columns

Write a=(b_1,...,b_m,1,...,1) with h=w-m trailing ones and m<=3 (m=0 allowed). Suppose at least one parameter coefficient exponent equals w. The factor E_w(k)=prod k_i kills every determinant term with a zero degree (negative indices already vanish). In each surviving permutation the last row has degree 1-w+sigma(w)>0, forcing sigma(w)=w. Induct backwards over the h unit columns: once later indices are fixed, positivity of 1-i+sigma(i) forces sigma(i)=i. Thus the entire surviving expansion is the width-m core determinant times e_1^h. For any r the numeric mark factor on surviving vectors is

    E_r(k,1^h)=sum_(j=0)^m binom(h,r-j) E_j(k).

Interpret the binomial as zero outside its range. Each factor is a nonnegative linear combination of commuting tail operators; their products are nonnegative on the core Schur function by (2). For an empty core use the constant 1 and E_j(empty)=0 for j>0. This proves all profiles with a full-width mark, with arbitrary h and independent affine factors. The restriction to full-width marks is essential to this proof; it does not establish all profiles with r<w.

## 7. A new exact graph reformulation and scope

By dual Cauchy, the generalized coefficient is the Schur coefficient [s_(lambda')] of the symmetric polynomial obtained from e_mu(Y) by weighting each color-count monomial y^nu by product_r E_r(nu)^(m_r). Build a graph on N distinguished vertices as disjoint base cliques of sizes mu_i. Its chromatic symmetric function is prod_i mu_i! times e_mu(Y): each clique requires distinct colors. For each of the individual marks choose an arbitrary r-subset of the same N vertices and add all edges of its clique. For a proper base coloring of color counts nu, the number of such choices respecting proper coloring is exactly E_r(nu). Therefore the weighted polynomial is

    (1/prod_i mu_i!) sum_(mark subsets of the prescribed sizes) X_(union of base and mark cliques)(Y).

The unrestricted conjecture is equivalent to Schur positivity of these averaged clique-union chromatic symmetric functions. Individual graph positivity is false: with singleton base cliques and three size-two marks sharing a common center and distinct leaves, the graph is a claw. Its monomial coefficient at m_(3,1) is 1 and at m_(2,2) is 0, so its s_(2,2) coefficient is -1 (s_(3,1) contributes 1 to m_(2,2), and s_(4) is absent). Any graph route must exploit the averaging, not posit positivity for every union.

The external single-factor Gram result is credited and no original count is claimed here. The finite reduction and separation families are new within this dossier; scoped external priority and independent persistent reviews of this packet are still required. The unrestricted arbitrary-width all-factor conjecture remains open. In particular no claim is made that the numerical Pólya frequency property or stability alone proves coefficientwise signs. The next concrete mathematical frontier is width-four with second column >=6 and moderate comparable heights; generalized normalized moments and averaged graph constraints offer possible routes, not established theorems.
