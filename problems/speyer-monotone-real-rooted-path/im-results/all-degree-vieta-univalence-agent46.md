# All-degree monotone paths for positive-coefficient real-rooted polynomials

**Author:** Agent 46, 2026-12-13. **Status:** Complete candidate, independent review and literature priority clearance pending. The theorem below answers the literal continuous-path question MO 207971 affirmatively in every degree. No restriction on the support of the coefficient differences or multiplicities of roots is imposed. The arbitrary-exponent and stronger root-path regularity problems are not claimed solved here.

## 1. Statement

Let F and G be monic real-rooted polynomials of degree n with strictly positive coefficients and equal constant term. Assume every coefficient of F is at most the corresponding coefficient of G. Then there exists a continuous path P(t), 0<=t<=1, of monic real-rooted polynomials, with P(0)=F and P(1)=G, and every coefficient nondecreasing. All coefficients remain positive and the common constant term is fixed. Reversal gives precisely the nonincreasing path asked for by David E. Speyer, [MathOverflow 207971, 29 May 2015](https://mathoverflow.net/questions/207971/finding-a-path-through-real-rooted-polynomials). His comment explicitly clarifies continuity.

Since positive-coefficient polynomials have no nonnegative real root, write P(x)=prod_i (x+r_i) with 0<r_1<=...<=r_n, and let E_j(P)=e_j(r_1,...,r_n) be the coefficient of x^(n-j); E_0=1 and E_n is the product. Orders on polynomials below are coefficientwise.

The proof combines strict total positivity of the Vieta Jacobian, a nonlinear *oriented* sign-variation lemma obtained from Gale–Nikaidô univalence, a cofactor factor perturbation respecting any pattern of frozen coefficients, and compact monotone reachability. All auxiliary claims are proved below except the classical univalence theorem, Cauchy–Binet, continuity of polynomial roots, and Arzelà–Ascoli.

## 2. Positive Toeplitz minors

Let c_j=e_j(s_1,...,s_m) for positive s_h, with c_0=1 and c_j=0 outside 0<=j<=m. For any k>=1 define T_(j,i)=c_(j-i) for rows 1<=j<=m+k, columns 1<=i<=k.

**Lemma 1.** Every minor of T is nonnegative, and every k-column minor on k distinct increasingly ordered rows is strictly positive.

Proof. T is a submatrix of the (m+k)-square lower triangular matrix prod_(h=1)^m (I+s_h S), where S shifts an index up by one. A minor of one bidiagonal factor is nonnegative: a nonzero term can pair a column i only with row i or i+1, so a permutation with a crossing cannot be nonzero, and the sole possibly nonzero determinant term has positive sign. Repeated Cauchy–Binet gives nonnegativity. For chosen rows j_1<...<j_k, put d_l=j_l-l; then 0<=d_1<=...<=d_k<=m. The intermediate index sets after h factors consisting of l+min(h,d_l), l=1,...,k, are strictly increasing. Each step stays or advances one, so the corresponding product term in Cauchy–Binet is positive. Its initial set is 1,...,k and its final set is the chosen rows. This proves strict positivity, also when m=0 (identity). QED.

## 3. Strict total positivity and a nonlinear secant lemma

For a strictly increasing positive root tuple r, form the Vieta Jacobian J with rows j=1,...,n in increasing coefficient-index order, and columns in **descending** root-index order. Its column for root r_i is the coefficient vector of prod_(h != i)(x+r_h), ordered from degree n-1 down to degree 0.

**Lemma 2.** J is strictly totally positive, i.e. every square minor with both index lists in the specified order is positive.

Proof. Choose k columns with roots u_1>...>u_k. Factor the corresponding derivative polynomials as R(x) prod_(l != i)(x+u_l), where R is the product over unchosen roots and has degree m=n-k. Let B be the k-square matrix with columns the coefficients of these inner polynomials in descending degree order. Then det B=prod_(p<q)(u_p-u_q)>0: evaluating at x=-u_i makes the matrix of values diagonal with diagonal entries prod_(l != i)(u_l-u_i), whereas the evaluation matrix for the monomials x^(k-1),...,1 is a Vandermonde matrix. The determinant quotient has the stated sign and magnitude. (Both diagonal-product sign and evaluation-determinant sign are (-1)^(k(k-1)/2).) The selected columns of J are T B, for T from Lemma 1 with all n rows. Any chosen k-row minor has determinant det(T_rows) det B>0. QED.

We use the following classical theorem: a differentiable map from a closed rectangle in R^B to R^B whose Jacobian is a P-matrix (all principal minors strictly positive) throughout the rectangle is injective. This is Gale and Nikaidô, *The Jacobian matrix and global univalence of mappings*, Math. Ann. 159 (1965), 81–93, [DOI 10.1007/BF01360282](https://doi.org/10.1007/BF01360282), Theorem 4, p. 86; [accessible primary scan](https://fig.if.usp.br/~marchett/fluidos/jacobian-matrix-global-univalence-mapping_gale-nikaido.pdf). The rectangle, differentiability, and positivity hypotheses are verified explicitly below.

**Lemma 3 (oriented nonlinear secant).** Let a and b be two strictly increasing positive n-tuples with a!=b. Set delta_i=b_i-a_i and d_j=e_j(b)-e_j(a), j=1,...,n. Suppose k_1<...<k_r are coefficient indices and tau_1,...,tau_r in {-1,+1} alternate, with tau_l d_(k_l)>=0 for every l (a zero coefficient difference may have either sign). Then the root-difference sequence delta_n,...,delta_1 contains an alternating subsequence of r **nonzero** terms with signs tau_1,...,tau_r in that order.

Proof. Discard zero delta's and partition the descending-index sequence into its B>=1 maximal constant-sign blocks; write their alternating signs sigma_1,...,sigma_B. For each block l introduce an independent parameter t_l in [0,1]. For its active roots set
    r_i(t)=min(a_i,b_i)+t_l |delta_i|,
and keep inactive roots fixed. All root tuples on this closed rectangle are strictly increasing and positive. Within a block the roots use the same affine interpolation of the ordered endpoint tuples, so remain ordered. An inactive root is strictly separated from each relevant active motion interval by the endpoint inequalities. For two roots with increasing indices in adjacent opposite-sign blocks, their motion intervals are strictly separated: if the first delta is positive and the second negative, max of the first interval is b_i<b_j=min of the second; in the reverse-sign case use a_i<a_j. Nonadjacent blocks are separated by an intervening block. These arguments prove strict order even at the corners.

For any B chosen coefficient rows j_1<...<j_B, define Phi(t)=(e_(j_1)(r(t)),...,e_(j_B)(r(t))). Each Jacobian column is a positive linear combination (weights |delta_i|) of Vieta columns from its block. Distinct blocks use disjoint ordered columns, so determinant multilinearity and Lemma 2 show every minor of the B-square Jacobian of Phi is positive. In particular it is a P-matrix everywhere on the closed rectangle. Phi extends polynomially off the rectangle, hence is differentiable. At the two corners xi and eta corresponding to a and b, eta_l-xi_l=sigma_l.

We claim that for any such B rows, at least one sigma_l d_(j_l)>0. Otherwise define the nonnegative diagonal D with D_ll=-d_(j_l)/sigma_l. The map Psi(t)=Phi(t)+Dt still has P-matrix Jacobian: each principal minor of J_Phi+D expands as a sum of principal minors of J_Phi multiplied by products of nonnegative diagonal entries, and contains its strictly positive original principal minor. Yet Psi(xi)=Psi(eta), contradicting Gale–Nikaidô since the corners differ. This establishes the claim.

If B>=r+1, a consecutive run of r blocks can start with either sign, proving the lemma. If B=r and sigma_1=tau_1, use all blocks. In every remaining case select B consecutive entries of the prescribed alternating sign list beginning opposite sigma_1; this is possible when B<r by choosing its first or second entry, and when B=r by the mismatch of first signs. The corresponding B ordered coefficient rows all satisfy sigma_l d_(j_l)<=0, contradicting the claim. Thus the desired subsequence exists. QED.

## 4. A repeated-root extension sufficient for the proof

For epsilon>0 let L_epsilon P=P+epsilon x P'(x). If P has degree n and negative real roots, so does L_epsilon P. More precisely, for a distinct root -u of multiplicity h, its multiplicity in L_epsilon P is exactly h-1, and all newly produced roots are simple, negative, and different from the old root values. To see this, off the poles divide by P:
    L_epsilon P/P = 1+epsilon sum_i x/(x+r_i).
Its derivative is epsilon sum_i r_i/(x+r_i)^2>0. Between consecutive distinct negative poles the quotient rises from -infinity to +infinity, giving exactly one simple zero; after the last pole it rises from -infinity to the value 1 at x=0, giving one more. The exact multiplicity loss at a pole follows from the nonzero residue epsilon h(-u). These account for n roots with multiplicity, so there are no other roots. The coefficients are multiplied by positive factors 1+epsilon(n-j).

The monic-normalized n-fold iterate
    R_epsilon(P)=(1+epsilon n)^(-n) L_epsilon^n P
therefore has simple negative roots, preserves positivity, multiplies each coefficient by a positive factor common to all degree-n polynomials, and tends to P as epsilon tends to zero. At each iteration the maximum multiplicity falls by one until all roots are simple. In particular R_epsilon preserves all coefficient-difference signs and zeros and equality of constants.

**Corollary 4.** Lemma 3 holds for weakly increasing positive tuples a,b with **no shared root values**. Indeed their coordinate differences are all nonzero. Regularize both polynomials by the same R_epsilon; sorted roots converge coordinatewise, hence all coordinate-difference signs are unchanged for sufficiently small epsilon. The coefficient-difference signs and zeros are exactly unchanged. Lemma 3 for the regularized pair gives the required alternating subsequence for the original pair. No assertion about shared root values is needed.

## 5. A compatible factor and cofactor perturbation for arbitrary frozen support

Suppose P<Q in the weak coefficientwise sense (P<=Q and P!=Q), both monic with positive coefficients, negative real roots, equal positive constants, and **no shared root values**. Write J={j_1<...<j_m} for the nonempty set of strictly increasing coefficient indices; J is contained in {1,...,n-1}. Let
    a=j_1-1,
    b=n-j_m >=1,
    L_i=j_(i+1)-j_i-1 (1<=i<m),
    g(L)=2 floor((L+1)/2),
    r=1+a+b+sum_(i=1)^(m-1) g(L_i).
Thus a is the leading zero run, b the trailing zero run including the fixed constant E_n, and L_i the interior zero-run lengths.

The difference list d_1,...,d_n has positives exactly at J and zeros elsewhere. Assign signs to the zeros to obtain an alternating subsequence of length r, beginning (-1)^a and ending (-1)^b. Explicitly, alternate all a leading zero signs backwards from the first positive, alternate all b trailing zero signs forwards from the last positive, and between two positive entries insert alternating signs as far as possible. An interior run of odd length L permits L+1 sign changes between the two positives; an even run permits L sign changes (choose one adjacent equal pair, then omit one duplicate sign). This gives exactly g(L) changes per run. In particular 2<=r<=n. By Corollary 4 there are r selected roots of P whose corresponding sorted-coordinate differences Q-P alternate in descending root order with these signs. In ascending root order their signs start
    sigma=(-1)^b.
For each repeated root value of P, the coordinate differences Q-P are nondecreasing across its cluster (the roots of Q are sorted). Since the signs of the selected roots alternate, that value can occur among the selected roots at most twice. If a double occurs at selected positions t,t+1, its signs must be -,+, so sigma (-1)^(t-1)=-1. This is exactly the compatibility required below.

Form K(x) as the product of the r selected linear factors of P and R(x)=P(x)/K(x) as the complementary factor (degree n-r), with coefficients c_j in descending order and zero outside range. Let Z be the set of frozen *interior* rows ({1,...,n-1} minus J), enlarged by adding j_(i+1) for every odd L_i. These additional rows are distinct and never include the first free row j_1. The count is
    |Z|=a+(b-1)+sum_i (L_i + (L_i mod 2))=r-2.
For each surviving free row j outside Z, the number of rows of Z before j is congruent to a modulo 2. Indeed the leading run has a rows. Between consecutive surviving free rows, the omitted free rows each follow an odd original gap and, paired with that odd gap, contribute an even number of rows of Z; the final gap before the next surviving row is even, because its right endpoint survives. Hence every such intervening zero run is even. This proves the parity claim also when only one free row survives.

Use the Toeplitz matrix T_(j,i)=c_(j-i) with rows j=1,...,n-1 and columns i=1,...,r-1; its dimensions are as in Lemma 1 (m=n-r,k=r-1). In the ordered rows Z take the signed cofactor vector
    v_i=(-1)^(a+i+1) det(T_(Z, columns except i)),   i=1,...,r-1,
using the empty determinant 1 when r=2. Laplace expansion gives
    sum_i T_(j,i) v_i=(-1)^a det(T_(rows j followed by Z, all columns)).
This is zero for j in Z and strictly positive otherwise: sorting the rows costs sign (-1)^(#Z before j)=(-1)^a, and the full-column minor is positive by Lemma 1. At least one row survives, so v is not zero. All its unsigned minors are nonnegative by Lemma 1.

Let V(x)=sum_(i=1)^(r-1) v_i x^(r-i), with no leading or constant coefficient. On the negative axis each nonzero summand has sign (-1)^(a+i+1+r-i)=(-1)^(a+r+1)=(-1)^b=sigma (each g(L) is even), so V(x) has the constant nonzero sign sigma there. The coefficient increments of R(x)V(x) are precisely T v on the interior rows, zero on both extreme rows. Thus they are nonnegative, vanish at every originally fixed row, and are strictly positive at every surviving free row.

Now K has at most double roots. Near a double root -u at ascending selected position t (with t-1 selected magnitudes smaller), the sign of K on either side is (-1)^(t-1): each smaller magnitude contributes one negative factor there, and the double factor is positive away from the root. This is opposite sigma by the compatibility already proved. Thus K+epsilon V takes sign sigma at the double root and retains the opposite sign at sufficiently close fixed bracketing points to both sides, for all sufficiently small epsilon>0. It has two real roots in that negative bracket. Every simple root of K likewise retains a sign-changing negative bracket. Choose all brackets disjoint and negative. These give at least r distinct negative real roots in total; the degree is r, so they account for every root. Consequently R(K+epsilon V) is real-rooted for all epsilon in a sufficiently short interval from zero.

We have proved the following local progress statement.

**Lemma 5.** Under the hypotheses of this section there is a nonzero polynomial direction H with nonnegative coefficient vector supported on the strict-difference set J, such that P+epsilon H is monic with its original positive constant, strictly positive coefficients, and only negative real roots for all sufficiently small epsilon>=0. In particular it stays in [P,Q] for sufficiently small epsilon. The construction is an explicit single factor move, H=R V.

## 6. Global completion when the target is simple

Let F<=G be as in the theorem, with G having simple roots (F need not be simple). The set X of polynomials reachable from F by continuous coefficientwise nondecreasing real-rooted paths inside the box [F,G] is nonempty and compact. For closedness, reparameterize every such path by its total coefficient increment, normalized to [0,1]. If the increment is zero, the path is constant. Otherwise all coefficient coordinates are nondecreasing, so their values are uniquely determined at each value of the total increment, including any plateau, and the resulting path is Lipschitz in the coefficient l1 norm with constant its endpoint total increment. This is at most the width of the box in that norm. For a convergent sequence of reachable endpoints, Arzelà–Ascoli gives a uniformly convergent subsequence of such paths. The limit starts at F, ends at the limiting endpoint, is monotone, stays in the box, and is real-rooted throughout by closedness of the monic real-rooted locus. (The coefficients stay positive, so roots are negative.) Therefore the limiting endpoint is reachable. Boundedness follows from the box.

Choose P in X maximizing the sum of coefficients. If P!=G, choose an index j in {1,...,n-1} where P_j<G_j. Perturb G to Q=G+t x^(n-j) with t arbitrarily small. For a sufficiently small open interval of t about zero, the strict difference at j persists, Q has positive coefficients, and Q has n simple negative roots, by disjoint sign-changing brackets at the simple roots of G. All other difference signs/zeros with P, the monic coefficient, and the constant are unchanged. For each distinct root -u of P, Q(-u)=G(-u)+t(-u)^(n-j) vanishes for at most one t because u>0. Avoid these finitely many t. Thus P<=Q, with the same nonempty strict-difference set as for P<=G, and P,Q share no root values.

Lemma 5 yields a nonzero coefficientwise nonnegative real-root-preserving short segment from P, supported on those strict-difference indices. By choosing epsilon sufficiently small it stays in the **original** box [P,G], regardless of the choice of Q. Concatenation with the reachable path to P reaches an endpoint with strictly larger coefficient sum. This contradicts maximality. Hence P=G, proving the theorem when G is simple.

## 7. General endpoints

Apply R_epsilon of Section 4 to both F and G. They remain monic, comparable, with equal positive constants, and the target has simple roots. Section 6 gives monotone paths between these regularized endpoints. As epsilon decreases to zero the endpoints converge to F,G; the normalized-total-progress parameterizations used in Section 6 have a uniform Lipschitz bound because the endpoint coefficient differences are bounded. Arzelà–Ascoli supplies a uniformly convergent subsequence. Its limit is continuous, coefficientwise nondecreasing, starts at F and ends at G, and consists of monic real-rooted polynomials with coefficients within the original box. The fixed constants converge to the original common positive value. This proves the theorem, including all multiplicity patterns. Identical endpoints, n=1, and other cases with no free coefficient give constant paths immediately.

## 8. Review targets and scope

* Check the ordering of the block rectangle in Section 3 (in particular, inactive roots and alternating opposite-sign blocks), and the ordered Jacobian determinant factorization and diagonal-addition argument. The classical univalence theorem is for closed rectangles, precisely our domain.
* Check the zero-padding count and surviving-row parity in Section 5, and the signs at double roots. These enforce all frozen coefficients, not merely the extremes.
* Check why regularization is used only to transfer nonzero root-difference signs when the two root sets are disjoint, and why simple-target perturbation in Section 6 always achieves this without changing the support.
* Check both compactness arguments; they give a continuous path, the literal requested object. They do not automatically give the stronger piecewise differentiable simple-root-a.e. regularity in Pompe–Neff or a result for general exponential sums.

Source: Speyer MO 207971 (above). Pompe–Neff, J. Inequal. Appl. 2015:101, [DOI 10.1186/s13660-015-0623-6](https://doi.org/10.1186/s13660-015-0623-6), Corollary 3.7 and Remark 2.6 cover n<=4, with stronger regularity. Their broader conjectures and the later sum-of-squared-logarithms proofs must be distinguished from the exact continuous-path question. Targeted searches of the MO question/title, monotone real-rooted coefficient paths, and Gale–Nikaidô/Vieta sign-variation combinations did not locate an all-degree solution as of the author checkpoint; independent literature review remains required. This supersedes the finite-degree partial results in this dossier for ordinary polynomials, while their exponential-sum extensions remain separate partial theorems.

**No internal verification claim:** this is a full author-level solution candidate. Two independent nonauthor reviewers must accept the same proof revision and source/priority must clear before counting it as internally verified.
