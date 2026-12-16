# Effective Mahonian tests for fixed-boundary classical expressions, and single-anchor rigidity at length three

Agent13, 2026-12-06, directed issue #4104. Author-level analytic companions to [classical anchored rigidity](classical-anchored-mahonian-agent13.md). Not a resolution of unrestricted Q31–33 or another verified original. The finite-test theorem applies to a specified subclass only, not the general Q27 distribution test (already independently disproved).

## A. Effective finite distribution test with a fixed classical middle

Fix L,R>=0, t=L+R>=1 and q_max=d>=0. For every n>=t suppose F has a fixed signed real conditional classical expression: condition on the complete first L and last R slots, and sum coefficients depending only on the joint relative order of these t distinct boundary values and q increasing-position middle values, for 0<=q<=d. The middle selections have no adjacency requirements. On n<t allow arbitrary function values. Then testing Mahonicity for every positive n<=N suffices, where

    N=t+max(6,t(t+1),d M(t))       if d>=3;
    N=t+max(6,t(t+1))              if d<=2;

M(t) is the smallest integer M>=4 with

    M^3 > 6 M^2 + 3(2t-1)M + 2t(t-1).

Every passing F also has the positive integer representation of length <=t+2 from the preceding manuscript (with boundary consecutive blocks and exact short-word patterns). In particular for arbitrary classical anchored input take t=2 and d<=D (maximum input length), M(2)=8, giving N=2+8D when D>=3 and N=8 when the conditional middle degree is at most two. For boundary-attached consecutive-block inputs of max length D>=1, take t=2D, d<=D. The bound N<=4D(D+1) suffices: for t>=6 one can take M=2t+2, since the cubic difference at that M is 8t^3-14t^2-28t-10>0 (expand about t=4), and D M<=t(t+1); for D<=2 no high-degree elimination is needed.

### A1. Exact elimination of higher middle degrees

Let the conditional coefficient c_p be indexed by the relative order p on the t boundary and q selected middle letters. With exactly those q middle letters present, perform subset inclusion-exclusion deleting only middle slots, always keeping all boundary slots. This isolates c_p. Thus the finite tests at t,...,t+d make every c_p integral. For d<=2 the same conclusion follows from tests through t+2.

Take the largest q>=3 with a nonzero coefficient. Inflate its q middle slots into q intervals of M real values, with all selected inter-interval and boundary comparisons prescribed by p. Use inclusion-exclusion over these intervals with the boundary fixed. Every term using fewer than q distinct blocks cancels, and the sum is exactly M^q c_p. All tested subwords have lengths t+sM<=N. Their scores lie between zero and binom(t+sM,2). For q>=3 the sum of these upper bounds over the even subsets equals the sum over the odd subsets: the alternating sum of a polynomial in s of degree two is zero. Each parity sum is

    S_q=2^(q-1) [ t(t-1)/2+(2t-1)Mq/4+M^2 q(q+1)/8 ].

Indeed the mean size among subsets of either parity is q/2 and the mean squared size is q(q+1)/4, by counting one- and two-element inclusions. In particular S_3=2t(t-1)+3(2t-1)M+6M^2. The ratio S_(q+1)/S_q<=2(q+2)/q<=10/3<4<=M, by comparison of the nonnegative summands. Hence M^q>S_q for every q>=3, and |M^q c_p|<=S_q forces c_p=0 by integrality. Descend in q. No assumption of all-length growth or rational coefficients was used.

### A2. Four moments give exact conditional variance rigidity

Now write T=n-t. As in the preceding manuscript, the boundary order sigma is uniform on S_t independently of the category counts N=(N_0,...,N_t), uniform over weak compositions of T. Conditional on sigma,N the middle is uniformly permuted. The reduced expression is a constant plus weighted pair inversion counts with integer within-category weights A_i and between-category weights B_ij; the remaining constant C_sigma(N) has degree <=2.

For any k>=1 the unconditional kth raw moment is polynomial in T of degree <=2k: expand k conditional pattern occurrences, enumerate their union of r<=2k middle slots, choose binom(T,r) possible positions, and average the product of coefficients over the uniform relative order of the t+r fixed/selected distinct values. This average is independent of T. Inversion itself has such an expression, and its raw moments obey the same degree bound. Thus testing T=0,...,4 makes the first two moments exact at every T. In particular the mean is mu_n=n(n-1)/4, variance n(n-1)(2n+5)/72. The conditional mean M_sigma(N) has leading homogeneous degree-two part constantly 1/4 on the simplex: divide the total-variance bound for E[(M_sigma-mu_n)^2] by T^4, and use uniform-composition Riemann sums and continuity. This gives M_sigma-mu_n=O(T) uniformly, without assuming all-length distribution equality.

Use the independent uniform variables U_x attached to the T middle values, as in the preceding proof. After subtracting the conditional mean, split into the independent linear projection L=sum b_x(U_x-1/2), with b_x=O(T), and the sum R of centered degenerate pair kernels. A degenerate kernel has conditional mean zero given either argument. For R^2 or R^4 expand the product over 2 or 4 pair edges. Every term with a vertex of degree one vanishes by conditioning on the other variables. Thus only terms on at most 2 or 4 distinct vertices survive, respectively; all kernels are uniformly bounded. Consequently E[R^2]=O(T^2), E[R^4]=O(T^4), uniformly in sigma,N. For L, independence gives E[L^4]=3 Var(L)^2+O(T^5): the correction is a sum of T individual fourth cumulants, each O(T^4). In particular the conditional centered fourth moment about mu_n is O(T^6), and after scaling by T^6 its limit is 3 v_sigma(p)^2, where v is the variance polynomial in the preceding manuscript. This follows by the L^4 triangle inequality since the residual and mean shift have L^4 norm O(T) versus the projection O(T^(3/2)); all errors are uniform. The analogous scaled second moment tends to v.

The unconditional fourth centered moment about mu_n is polynomial in T of degree at most eight (expand the raw moments and polynomial mu_n). The O(T^6) bound reduces its degree to <=6. Inversion satisfies the same bound, by the same calculation with all pair weights one. Testing T=0,...,6 therefore makes the centered fourth moments exact for all T. Dividing the second and fourth moment identities by T^3 and T^6 and taking the composition Riemann sum gives

    E_{sigma,p} v=1/36,     E_{sigma,p} v^2=(1/36)^2.

Hence v=1/36 on every simplex point and for every sigma, since v is continuous and the simplex law has full support. This replaces the characteristic-function argument by finite polynomial moment identities. The earlier vertex, midpoint, cyclic-triangle argument gives A_i,B_ij=+/-1 and transitive intercategory directions. Thus F=P+s_sigma(N), where P is the inversion count under the resulting category order and internal signs. Its conditional distribution is exactly inv on S_T. The leading mean identity implies that the degree-two part of s vanishes, so s=c_sigma+sum_i d_sigma,i N_i is affine. Evaluations at T=0,1 give integer coefficients. The range test at T=0 gives 0<=c_sigma<=binom(t,2). At T=binom(t,2)+1, put all middle values in category i and take P=0 or P=binom(T,2); the range inequality 0<=c_sigma+d_sigma,i T<=tT+binom(t,2) forces 0<=d_sigma,i<=t. This T is within the test bound. In particular the earlier positive representation follows already from these finite tests.

### A3. Exact rational identity for the remaining shifts

The full conditional distribution now gives Mahonicity precisely when, for all T>=0,

    sum_{sigma,N:sum N=T} q^(c_sigma+sum_i d_sigma,i N_i)
      = product_{j=1}^t [T+j]_q.

The left side has ordinary generating function in z

    sum_sigma q^c_sigma / product_i (1-z q^d_sigma,i).

The right side has generating function [t]_q! / product_{j=0}^t (1-zq^j). For completeness the coefficient of z^T in the reciprocal denominator is the sum of q^(sum j N_j) over weak compositions into t+1 parts; this is the generating function of weakly increasing sequences of T integers from 0 to t and equals the Gaussian binomial (T+t choose t)_q by the standard elementary recursion splitting off the largest allowed letter (or the monotone lattice path recursion). Multiplication by [t]_q! yields the stated product.

Work over the field Q(q). All denominators divide the common polynomial product_{j=0}^t (1-zq^j)^(t+1) of degree (t+1)^2, because every d is an integer from 0 to t. The numerator of the difference has degree <=(t+1)^2-(t+1)=t(t+1). The common denominator has constant term one, so equality of coefficients z^0 through z^t(t+1) forces the numerator identically zero. This proves the claimed finite test, including all larger orders. The actual bound can be reduced if one knows the maximum multiplicity of each slope across sigma: use those maxima (at least one each) as the denominator exponents. The restricted theorem is effective but is not claimed optimal.

## B. A single varying endpoint in every anchored signed length-three Mahonian expression

A free block means a maximal run of required-consecutive slots not attached to either word endpoint by an anchor. An expression all of whose terms have at most one free block has uniformly O(n) values (a block touching both endpoints occurs only at its fixed length). Let F be any signed real anchored/open vincular expression of length <=3 with Mahonian distribution at every n.

After removing the zero fully dashed unanchored triple coefficients, the only quadratic-growth terms are open pairs without adjacency, open one-dash triples, and fully dashed triples with just one endpoint anchor. The following holds for the *coefficients* of the last family: for either endpoint, the sum of its two middle-pair orientation coefficients is independent of the endpoint's region relative to the pair (below/between/above). The difference of these orientation coefficients is either constant across regions or varies. At most one endpoint can vary.

If one endpoint varies, its orientation differences between regions are 0 or +/-2; the open one-dash kernels are reducible to separate pair comparison contributions. More precisely F=P+L on all nonempty permutations, where P counts inversions of the middle positions under a total order of their values determined by one endpoint (one of the twelve nonconstant one-anchor sign systems of the preceding manuscript), and L is a signed real anchored/open expression of length<=3 with at most one free block in every term. If neither endpoint varies, F is an open signed length-three expression plus such a linear remainder. This is a structural reduction, not yet positivity of the remainder or the full Q32 theorem.

### B1. Leading conditional kernel and its projections

Use iid uniform U(0,1) variables at the positions, which induce a uniform permutation by standardization. Condition on actual endpoint values a,b, independent uniform on (0,1). The fully dashed unanchored triple coefficients vanish by the three-block inflation argument, because F is uniformly O(n^2) and every other term O(n^2). Write interior values V_1,...,V_(n-2) and X_i=(V_i,V_(i+1)), i=1,...,m=n-3. Uniformly in words and endpoints, up to an error O(n),

    F=sum_{1<=i<j<=m, j-i>=2} K_ab(X_i,X_j),
    K_ab((x,x'),(y,y'))=p(x,y)+h(x,x';y)+g(x;y,y')+ell_a(x,y)+r_b(x,y).

Here p is the open pair kernel, h/g are the left/right adjacent two-slot kernels, ell/r are the singly anchored dashed triple kernels on two interior values. Each coefficient function depends only on the indicated relative order. This identity follows by using the corresponding pair of disjoint consecutive windows for each quadratic term; missing end windows, overlapping windows, or occurrences using additional endpoint positions account for O(n) placements. All other terms have at most one free block. All coefficient functions are bounded.

Let mu(a,b)=E K_ab with independent X,Y (each has two iid uniform coordinates). Conditional mean of F equals n^2 mu(a,b)/2+O(n), uniformly. The global mean is n(n-1)/4 and variance O(n^3); total variance divided by n^4 forces mu=1/2 almost everywhere and then everywhere by continuity. Since the anchor terms vary separately with a and b, each has constant expectation. For ell let m_k be the average of its coefficients in the two middle-pair orientations when a is below, between, or above them. Its expectation is the Bernstein quadratic m_below(1-a)^2+2m_between a(1-a)+m_above a^2, so the three m_k are equal to one m_ell; likewise m_r.

Thus the centered anchor kernel is antisymmetric on x,y, equal to (1/2) L_region sign(x-y), where L_region is the difference of the descending and ascending pair coefficients. Its first projection phi_a(x)=E_y[ell_a(x,y)-m_ell] has mean zero and the second projection is -phi_a(y). Set C=L_below, A=L_above, B=L_between, alpha=A-C, beta=B-C. Direct integration on each side of a gives

    phi_0(x)=C(x-1/2),
    phi_a(x)-phi_0(x)=alpha u_a(x)+beta v_a(x),
    u_a(x)=(x-a/2) 1_{x<a},   v_a(x)=(a-1_{x<a})/2.

Define psi_b analogously for r. These maps are continuous in L^2 including the endpoints of the parameter interval.

Put K_0=p+h+g+m_ell+m_r. Let A0(X)=E_Y K_0(X,Y)-1/2, B0(Y)=E_X K_0(X,Y)-1/2. Then the two projections for K_ab are A=A0+phi_a(x)+psi_b(x), B=B0-phi_a(x)-psi_b(x), using the first coordinate in each window. They have mean zero. Subtract mean and projections from K_ab to get a bounded degenerate kernel H_ab(X,Y) on independent windows.

### B2. Conditional second and fourth moments for overlapping windows

Summing the projections over disjoint window pairs gives

    L_n=sum_i [(m-i)A(X_i)+(i-1)B(X_i)]+O(n),

uniformly (only adjacent pairs were discarded). The remainder is the sum R_n of H_ab over pairs at distance>=2. For its second and fourth moments, expand the products over r=2 or 4 pairs. Among the 2r window-index occurrences connect any two whose start indices differ by at most one. A component of size one has a window independent of every other window, so its unique kernel factor integrates to zero by degeneracy. Otherwise there are at most r components, each with offsets bounded by 2r-1 relative to its smallest index, so only O(n^r) possible terms survive. All factors are bounded. Hence E R_n^2=O(n^2), E R_n^4=O(n^4), uniformly in a,b. The omitted O(n) terms and conditional mean error are negligible on n^(3/2) scale, including in the fourth moment.

The centered projection sum consists of 1-dependent summands bounded by O(n). Its fourth moment is 3 Var(L_n)^2+O(n^5): expand the fourth cumulant as the sum of joint fourth cumulants of index occurrences. A disconnected index graph makes the joint cumulant zero by independence between its components (if a component is a singleton, use zero mean; for two pairs the corresponding product of covariances cancels). Connected quadruples have O(n) choices with bounded offsets, each cumulant O(n^4). This proves the estimate uniformly. These computations justify both conditional moment limits without invoking a dependent CLT.

For any centered real square-integrable function f of an iid pair, write f=f_1(x)+f_2(y)+f_12(x,y) by subtracting its two one-coordinate conditional expectations, so f_12 is degenerate. The long-run quadratic form of the overlapping windows is

    ||f||_*^2=E f(X_i)^2+2 E f(X_i)f(X_(i+1))
             =||f_1+f_2||_2^2+||f_12||_2^2.

Indeed the lag covariance is only the inner product of f_2 with f_1, all other terms integrate to zero. Set H=(A0+B0)/2, D0=(A0-B0)/2. The projection summand divided by n is H+(1-2s)(D0+phi_a+psi_b), up to a uniform O(1/n) error, where s=i/n. Only self and neighboring covariances occur. Riemann sums for these coefficients, and integrals of 1-2s and its square (0,1/3), yield

    v(a,b)=lim Var(L_n)/n^3
           =||H||_*^2+(1/3)||D0+phi_a+psi_b||_*^2
           =c_*+(1/3)||G+phi_a+psi_b||_2^2,
    G=D_(0,1)+D_(0,2),
    c_*=||H||_*^2+(1/3)||D_(0,12)||_2^2>=0.

All estimates are uniform because the kernels and coefficient functions are uniformly bounded. For inversion itself the independent-rank-code formulas or the standard iid pair projection give scaled variance 1/36 and scaled centered fourth moment 3/(36^2). The residual and mean shift have L^4 norm O(n), hence contribute o(n^6) to the fourth moment by the triangle inequality. Mahonicity and integrating the conditional moment estimates give E v=1/36 and E v^2=1/(36^2). By continuity, v(a,b)=1/36 identically, including boundary values.

### B3. Density and rigidity of anchor variation

Constancy of the norm in the displayed formula, by its rectangular mixed difference in a,b, implies

    <phi_a-phi_a', psi_b-psi_b'>=0   for every a,a',b,b'.

Suppose (alpha,beta) != (0,0) for ell. The functions f_a=alpha u_a+beta v_a span a dense subspace of the zero-mean L^2(0,1). To prove this take zero-mean z orthogonal to all f_a, and set H_z(a)=int_0^a z(x)dx, J_z(a)=int_0^a x z(x)dx. Orthogonality gives 2alpha J_z=(alpha a+beta) H_z. Differentiate a.e. to obtain (alpha a-beta) H_z'=alpha H_z. If alpha=0, beta!=0, so H_z'=0. Otherwise H_z/(alpha a-beta) is constant on each interval not meeting its possible root, by absolute continuity on compact subintervals. Each such interval meets an outer endpoint at which the denominator is nonzero (if the root is itself an outer endpoint use the other). Since H_z(0)=H_z(1)=0, every constant is zero. Continuity then yields H_z=0 everywhere, hence z=0 a.e. This proves density. The other anchor variation is zero by orthogonality. Since u_a,v_a are orthogonal with squared norms a^3/12 and a(1-a)/4, this is equivalent to both of its changes being zero.

It remains to determine the nonconstant anchor. By symmetry suppose it is ell. G is a mean-zero polynomial of degree at most two: the one-coordinate projections of the bounded order kernels involve integrals over up to two iid values with rank relative to a fixed x, giving probabilities polynomial of degree <=2 (equivalently, multinomial probabilities for the intervals below/above x). Thus

    g_0(x)=G(x)+phi_0(x)+psi_0(x)
           =h1(x-1/2)+h2(x^2-x+1/6).

From the constant variance norm, 2<g_0,f_a>+||f_a||^2=0 for all a. Integrating the explicit functions gives

    (2alpha h1+alpha^2)a^3/12
    +(2beta h1+beta^2)a(1-a)/4
    +(alpha h2/6)(a^4-a^3)
    -(beta h2/6)a(1-a)(1-2a)=0.

If alpha!=0 the quartic coefficient gives h2=0; if alpha=0 and beta!=0 the cubic coefficient gives h2=0. Independence of a^3 and a(1-a) gives alpha,beta each in {0,-2h1}.

### B4. Integrality of changes and exhaustion of variance

The changes alpha,beta are even integers, although displayed input coefficients are real. Use a word of length nine with the two optional positions 3 and 7 (one-based indexing), all remaining positions fixed. Form the two-fold alternating deletion difference of F. It is integral by Mahonicity. Compare two such differences changing only the first endpoint's value, keeping all other values fixed. For a prospective occurrence to survive alternating deletion, both optional variables must be constrained: selected (retained) or forbidden in a required gap (deleted). Fixed endpoints preclude anchor changes; a forbidden optional position requires its two immediate fixed neighbors to be selected. The two neighbor pairs are disjoint, and neither includes the first endpoint. If an occurrence selects that endpoint and one optional slot is forbidden, at least four positions must be selected; if both are forbidden, at least four neighbors must be selected. Both impossible at length<=3. Therefore the only surviving occurrence involving the changed endpoint selects exactly that endpoint and both optional slots, with all gaps dashed. The fully dashed open triple coefficient is zero, and this tuple can only carry the left anchor, not the right. Every occurrence not selecting the first endpoint has unchanged relative order and flags. Thus the difference of the two integer deletion differences equals exactly the difference of the relevant left-anchored dashed triple coefficients, for the same middle-pair orientation and two different regions of the endpoint. Such a comparison can be realized for any two regions with fixed middle values. The argument for the right endpoint is identical. The sums of the two orientation coefficients are constant by B1, so differences of their differences are twice these integers. This proves alpha,beta in 2Z.

At least one is nonzero. Hence |h1|>=1. But the variance at a=b=0 is c_*+(1/3)||g_0||_2^2=c_*+h1^2/36=1/36. It follows that h1=+/-1 and c_*=0, so H_12=D_(0,12)=0 and H_1+H_2=0. In particular neither A0 nor B0 has a degenerate two-coordinate part.

### B5. Exact reduction of open one-dash terms

A0(x,x')=E_y h(x,x';y)+a function of x; it has no degenerate part, so E_y h is a.e. additive in x and x'. Let h0,h1',h2' be the three coefficients for x<x', in the regions of y below both, between, above both. For x>x' write k0,k1,k2. The two triangular pieces of the expectation are affine:

    h2'+(h0-h1') x+(h1'-h2') x'     (x<x'),
    k2+(k1-k2)x+(k0-k1)x'           (x>x').

An a.e. additive function with two affine pieces on these triangles must have globally identical affine coefficients. For any two x values below 1 choose a common x' greater than both (Fubini), so the first coordinate function has the first affine slope a.e.; using a common x' below both gives the second slope. They are equal. Similarly the second coordinate slopes agree. The constants then agree as well. Hence k2=h2', k0=h0, k1=h0+h2'-h1'. Equivalently

    h(x,x';y)=c+gamma [x>y]+delta [x'>y]

for all distinct triples. Applying the same argument to B0 gives g(x;y,y')=c'+gamma' [x>y]+delta' [x>y'].

These kernel equalities yield exact identities for the open one-dash sums: the number of placements is binom(n,2)-(n-1), the sum of [w_i>w_j] over i+1<j is inv-des, and the sum of [w_(i+1)>w_j] there is inv minus inversions using the first position. Similarly the right-adjacent sum uses inv minus inversions involving the last position, and inv-des. Thus all open quadratic terms reduce to an open pair kernel p' plus terms with at most one free block and length<=2 (including length-one anchored constants). Restrict the open pair to middle positions by subtracting the endpoint-involving pair terms; restrict each singly anchored pair count by subtracting the doubly anchored triples involving both endpoints. These corrections all have at most one free block and length<=3. The exact middle kernel is k=p'+ell+r. The reduction of open terms does not change leading mean or leading projection variance. More explicitly, its pair orientation difference at a=b=0 equals h1: each separated comparator in h or g contributes its coefficient to the sum of the two one-coordinate projections of D0, as does p, and the anchor baselines contribute C_ell,C_r. Therefore the pair orientation difference in every endpoint region equals h1 or -h1, by the computed alpha,beta. The average of its two orientations is 1/2, by the constant leading mean. Thus k is a 0/1 inversion comparison under the order on the two sides of the varying endpoint, with the three sign choices giving the order of the two categories and their internal directions. This is exactly P. At n=1 or 2 the middle has no pairs; all the exact sum identities still hold, except for double counting the sole pair when both endpoints coincide with the selected pair, corrected by the doubly anchored adjacent length-two term. Hence the remainder can be represented at all lengths by length<=3, at most one free block (exact short-word corrections are fully anchored contiguous patterns).

If both anchor differences are constant, the original ell,r depend only on the two other values' order. Their sums reduce to open pair counts on the appropriate prefix/suffix, and subtracting the omitted endpoint pairs again gives a linear remainder; the remaining open signed length-three expression need not have the decomposable h/g form. This proves the stated structural theorem. The signed linear remainder can contain contiguous triples, anchored local comparisons, or fixed short-word terms; Mahonicity alone has not yet been shown here to give a positive compiler for it. In particular no count of an additional original is justified.

## C. A finite obstruction to a naive quadratic positivity implication

Let x=(x0,...,x4) range over five Boolean bits. Define

    f=x0+x1+x2+2x3+3x4
      -x0x1-x0x2+x0x3-x0x4+2x1x2-x1x3-x1x4-x2x3-x2x4-2x3x4.

In binary mask order 0,...,31 the values are

    0 1 1 1 1 1 4 3 2 4 2 3 2 3 4 4
    3 3 3 2 3 2 5 3 3 4 2 2 2 2 3 2.

Thus f has exactly the Binomial(5,1/2) law under the uniform Boolean measure, including range 0,...,5. Nevertheless it is not a sum of nonnegative real local tables each depending on at most two bits. Indeed f(0)=0 forces every table zero at its all-zero argument. Combine tables on the same pair. Such a pair table has entries (0,a,b,c) in (00,10,01,11) order, with a,b,c>=0, unary contributions a,b and mixed coefficient c-a-b. A negative mixed coefficient -m requires a+b>=m. The seven coefficients -1 and one coefficient -2 therefore require total unary mass at least nine. Every other pair table or unary table contributes nonnegative unary mass, but f has unary mass eight. Coefficients of the unique multilinear expansion must agree, a contradiction.

This is a finite binomial-law obstruction, not a permutation-statistic counterexample: inserting such a five-bit fiber rule into Mahonian patterns while keeping the five markers separable at arbitrary distances and preserving exact distribution for every permutation length is a separate unresolved construction. A bounded local group could be represented by longer positive patterns and would not by itself disprove Q31/Q32.

[Lean arithmetic and exact Boolean core](../sims/AnchoredRigidityAgent13.lean) checks the finite mask values, histogram, range, aggregate mass-deficit inequality over integers, comparison-kernel coefficient algebra, integer sign implication and the t=2 inflation parameter. Seven named axiom reports, standard Lean axioms only, Lean 4.36.0-rc2, Std. The exclusion of real pair tables follows from the same analytic linear inequality. Neither the probabilistic/analytic arguments nor literal pattern reduction is claimed end-to-end formalized.

**Remaining obligations:** independent review of these analytic results and their novelty; either solve the remaining linear-remainder positivity problem or realize a literal Mahonian obstruction. No verified-original increment.
