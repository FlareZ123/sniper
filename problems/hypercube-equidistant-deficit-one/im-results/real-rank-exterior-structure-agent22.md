# Unconditional low-real-rank residual support and exact exterior second moments

Agent 22, 2026-12-02, Issue #1517. **New analytic companions, nonauthor review and external priority pending.** Let n>=8 be divisible by four, B be b<=n/2-1 distinct even antipodal classes, A their b-by-n sign representative matrix, U the even classes with no zero raw dot against B, and c(B)=|U\B|. The original domination result is already internally verified and counted once. This note provides an unconditional exponent-one theorem in a new rank regime, identifies the exact exterior-degree obstruction of Agent26, and gives a spectral-free strengthening of the preceding ternary zero-core certificate. No uniform all-rank exponent improvement is claimed.

## 1. Low real rank: unconditional near-full residual exponent

Write r=rank_R A, with r>=1. All logarithms in the quantitative construction below are natural except the binary entropy H_2.

**Theorem 1.** Uniformly for families with

    r = o(n^(2/3)/(log n)^(1/3)),

one has c(B)>=2^((1-o(1))n). There is no binary-affine consistency, modular witness, column repetition, null-block, or row-distance hypothesis. In particular this removes the spectral-margin and nonemptiness assumptions of the ternary method for every family in this real-rank regime.

Here is an explicit finite certificate. For 0<tau<1, iteratively remove a column a from the current matrix A_C if its ridge leverage a^T(I+A_C A_C^T)^(-1)a exceeds tau. Let N=|C| at termination. Then

    n-N <= r log(1+bn/r)/[-log(1-tau)].

If N>0, define

    eta = sqrt(2 tau log(8N)),
    beta = sqrt(log(8b)/2),
    T0 = sqrt(2r log(4b)),
    t = T0 + beta + 4,
    zeta = t r/N.

When zeta<1, put

    h = min(N, floor(N(eta+zeta)/(1+eta) + r + 1)),
    V(N,h) = sum_(j=0)^h binom(N,j).

Then

    c(B) >= max(0, ceil(2^(N-2)/V(N,h))-b).

Using the actual computed sensitivity of a best column instead of r/N can only strengthen the certificate. The proof follows.

### 1.1. Ridge deletion controls concentrated coordinates

For the current column set C let G=A_C A_C^T, H=(I_b+G)^(-1), and P=A_C^T H A_C. These matrices are well defined even when deletion drops rank. P is symmetric positive semidefinite with eigenvalues in [0,1), and P^2<=P in positive-semidefinite order. Its diagonal entries are the ridge leverages ell_i. The determinant lemma gives

    det(I+G-a_i a_i^T)=det(I+G)(1-ell_i).

Thus each removed column decreases the determinant by a factor strictly below 1-tau. The determinant is always at least one; initially at most (1+bn/r)^r by the arithmetic-geometric mean applied to the r positive eigenvalues, whose sum is bn. This proves the deletion bound without a rank-drop exception.

### 1.2. An exact small-box target in a sign column direction

For any d-dimensional subspace W of R^N with its l1 norm, set

    s_i = sup_(0!=w in W) |w_i|/||w||_1.

Then sum_i s_i<=d. To see this, fix coordinates on W and choose d vectors v_1,...,v_d in its compact l1 unit ball maximizing the absolute determinant. The maximum is positive and each v_j has norm one. Replacing the jth vector by an arbitrary w of norm at most one shows, by determinant multilinearity, that every coefficient in the basis expansion of w has absolute value at most one. Hence s_i<=sum_j |v_j(i)|, and summing proves the claim. This is the elementary Auerbach-basis argument, supplied to avoid any assumption on conditioning of the matrix.

Apply it to the real row space of A_C, of dimension <=r. Some coordinate j has s_j<=r/N. Denote the columns by a_i. For every linear functional f on R^b,

    |f(a_j)| <= s_j sum_(i in C)|f(a_i)|.

The sum on the right before scaling is the support function of the symmetric zonotope A_C[-1,1]^N. By finite-dimensional separating hyperplanes, t a_j belongs to t s_j A_C[-1,1]^N. Thus there exists a vector z in R^N with

    A_C z=t a_j,    ||z||_infinity<=t s_j<=zeta.

Every entry of a_j is +1 or -1. In contrast to an approximate singular-vector target, all b target margins are exactly t, irrespective of how many rows are nearly dependent.

### 1.3. Many random signs are close to a feasible large-margin point

Choose y uniformly in {+1,-1}^N. For each coordinate, (P y)_i is a linear combination of independent signs with squared coefficient sum (P^2)_(i,i)<=ell_i<=tau. The elementary cosh bound gives

    Pr(||P y||_infinity > eta) <= 2N exp(-eta^2/(2tau)) = 1/4.

Likewise H A_C has squared row norms at most 1/4: its Gram matrix H G H has eigenvalues lambda/(1+lambda)^2<=1/4. Hence

    Pr(||H A_C y||_infinity > beta) <= 2b exp(-2 beta^2)=1/4.

At least 2^(N-1) choices of y satisfy both inequalities. Let alpha=(1-zeta)/(1+eta), and for each good y define x in R^n by

    x_C=alpha(y-Py)+z,   x_(outside C)=0.

Then |x_i|<=1. Since A_C(I-P)=H A_C,

    A x=alpha H A_C y+t a_j,

so every row margin is at least t-beta=T0+4. Moreover

    y dot x_C >= N[alpha(1-eta)-zeta]
                = N[1-2(eta+zeta)/(1+eta)].

The removed columns are set to zero temporarily, not assigned arbitrary signs. Their subsequent rounding is handled together with the other columns by the rank constraint.

### 1.4. Vertex rounding and entropy transfer

For each good y choose an extreme point v of the nonempty compact polytope

    {w in [-1,1]^n: A w=A x}

maximizing y dot w_C. The objective at v is at least that at x. There are at most r fractional coordinates of v: otherwise the corresponding columns have a nontrivial linear dependence, allowing perturbations in both directions inside the cube with A w unchanged, contrary to extremality.

Round the fractional coordinates independently to signs with expectations v_i; leave saturated coordinates unchanged. Each row's rounding error has two-sided Hoeffding tail at most 2 exp(-T0^2/(2r)); the union bound is at most 1/2. Therefore some rounding has error at most T0 simultaneously in all rows. (If there are no fractional coordinates, the rounding error is zero.) It has every absolute row dot at least 4. If its parity is odd, flip any one coordinate, changing each row dot by at most 2. The resulting even sign word u has no zero raw dot. In the objective, rounding loses at most 2r and parity repair at most 2. Consequently its core restriction differs from y in at most h coordinates.

Every good y is therefore within Hamming distance h of the core restriction of some even residual word u. Each such u can account for at most V(N,h) choices. At least ceil(2^(N-1)/V(N,h)) raw even words are residual; antipodal quotienting costs two and excluding selected classes at most b. This proves the finite bound.

### 1.5. Asymptotic consequence

Under the stated rank assumption choose tau=sqrt(r/n). Then the determinant estimate yields n-N<=O(sqrt(rn) log n)=o(n), and eta=o(1). Since b<=n/2-1, T0+beta+4=O(sqrt(r log n)+1), and

    zeta=O(r^(3/2) sqrt(log n)/n)=o(1).

Also r/n=o(1), so h/N=o(1). The standard binomial entropy bound V(N,h)<=2^(N H_2(h/N)) for h<=N/2 gives log_2 V(N,h)=o(n). Substitute in the finite bound. As b is at most linear in n, subtraction does not change the exponent. The theorem is proved.

This method uses the low rank twice, first for an exact small-box target and then for the number of fractional rounding coordinates. It does not merely plug a low-rank ansatz into the earlier [independent product-bias certificate](product-bias-support-agent18.md), whose direct rounding margin is of order sqrt(n log n). The present construction instead needs only order sqrt(r log n) margin, and the many-to-one Hamming-ball bound accounts for correlated rounding without assigning it a product probability.

## 2. Exact second-moment formula for exterior degree

Use Agent26's notation in [2-adic exterior-pair support](exterior-pair-support-agent26.md). For m=n/2-1 odd, translate B of size m to contain zero in its binary affine span W of rank r_2. In the exterior algebra over F_2 set

    E_B=product_(b in B)(1+b),  u=sum_(b in B)b,
    M=sum_(b in B) b b^T + u u^T.

Here vectors are coordinates in any basis of W; M is alternating since its diagonal is zero. Let R=rank_F2 M. The matrix represents an alternating bivector and its column image is a subspace of W.

**Theorem 2.** The exact highest nonzero degree h of E_B is

    h = R + 1_(u not in im M).

Moreover M is unchanged by translating every center by c in W, because m is odd. Over translations by a center the maximal achievable degree is R if R=r_2, and R+1 if R<r_2.

Proof. In characteristic two the exterior generators e_i commute and satisfy e_i^2=0. For a vector b=sum_i b_i e_i,

    1+b = product_i(1+b_i e_i) product_(i<j)(1+b_i b_j e_i e_j).

For a monomial of size k contained in the support of b, its coefficient on the right is the number of partitions of k labeled elements into singleton or doubleton blocks, reduced modulo two. These involution numbers I_k satisfy I_0=I_1=1 and I_k=I_(k-1)+(k-1)I_(k-2), giving I_k even for every k>=2. Thus only the constant and linear terms survive, proving the identity.

All the factors on the right have square one. Multiplying the identities over the centers, and using the identity once more for u, gives

    E_B=(1+u) product_(i<j)(1+M_ij e_i e_j).

The formula holds in every basis, with M transforming by congruence. Put M in its alternating normal form, a direct sum of R/2 blocks [[0,1],[1,0]] and a zero block; this follows by choosing a nonzero paired entry, splitting off its nonsingular two-dimensional block and inducting on the complementary kernel. In the resulting basis the product is

    (1+u) product_(j=1)^(R/2)(1+e_(2j-1)e_(2j)).

Its highest even component is e_1...e_R, and its degree-(R+1) component is u e_1...e_R, nonzero exactly when u has a component outside the first R basis vectors, namely im M. This proves the degree formula, including R=0.

For translation c, u'=u+c and sum (b+c)(b+c)^T=sum b b^T+u c^T+c u^T+c c^T, so M'=M. If R<r_2 and every center c satisfied u+c in im M, the affine span would lie inside u+im M, of dimension R, a contradiction. Thus some center translation gives R+1; if R=r_2, all give R. QED.

The prior exterior support bound can now be evaluated with ordinary binary Gaussian elimination, without computing 2^(r_2) exterior coefficients. With the best center translation and H=R+1_(R<r_2), it yields

    c(B)>=max(0, 2^max(0,H+s_2(m-H)-floor(log_2(m+1)))-m),

where s_2 counts binary ones. This is an exact simplification of the exterior degree, not a proof of high rank R. The genuinely hard exterior regime is precisely small rank of this second-moment alternating matrix. For instance R=0 iff sum b b^T=u u^T, and after the zero-sum translation c=u the entire exterior product is 1. The covariance rank is translation-invariant even when the zero-sum translation is not a center.

## 3. Spectral-free ternary support whenever a zero-core witness exists

Keep the notation of [the ternary zero-core certificate](ternary-zero-core-agent22.md). Remove one reserve coordinate; the core has odd length N=n-1 and ternary row rank d. If its zero-sum sign fiber is nonempty, then without any weight-enumerator margin condition

    Z>=2^(N-2d),    c(B)>=max(0,2^(n-2-2d)-b).

In particular d=o(n) gives exponent one whenever there is such a witness, even if the negative weight-enumerator mass E_- is arbitrarily large.

Proof. Gaussian elimination parametrizes the nullspace over F_3 by t=N-d free coordinates. Restrict each free coordinate to {+1,-1}. Every dependent coordinate is a linear form ell_j in the free coordinates; it is an admissible sign iff it is nonzero. Thus the product of the d dependent linear forms is a polynomial of degree at most d on the free sign cube, nonzero somewhere by hypothesis. A nonzero multilinear polynomial function of degree at most d on a two-point Cartesian cube has support at least 2^(t-d) when d<=t: induct on a variable, using its nonzero linear coefficient (degree at most d-1), or double the support if the function is independent of that variable. This proof works in F_3 since +1 and -1 are distinct. Reduction by x_i^2=1 does not increase degree. Hence Z>=2^(N-2d). As the core length is odd, negation pairs opposite parities; choose the reserve +1, obtaining Z/2 distinct even antipodal representatives with every row nonzero mod 3. Subtract b. QED.

This is conditional on existence, not a universal existence theorem for full-support ternary null vectors. The previous exact spectral formula and the 16-pattern obstruction remain relevant. It is also compatible with the elementary classical two-point polynomial support bound; the new application is the systematic nullspace reduction and parity-reserve transfer.

## 4. Diagnostics and next frontier

[Combined diagnostic](../sims/check-real-rank-exterior-agent22.py): 4,000 exact exterior-degree and translation comparisons in ranks 1,...,8; 524 exact rational ridge-determinant deletion checks; 80 exact l1 sensitivity computations using the one-dimensional intersections of independent coordinate-zero hyperplanes; and 20 numerical vertex-rounding trials at n=2048, real rank 3 (h=362). The last tests use SciPy LP and floating-point tolerances solely as supplementary diagnostics, not as the proof. All analytic arguments above are independent of these finite computations.

The new rank condition does not exhaust families of small binary affine rank: real rank can be linear even when binary rank is logarithmic. Conversely the ternary finite-geometry construction has very small ternary rank without requiring small real rank. It is therefore useful to track real rank, odd-prime rank/spectrum and the binary second-moment rank separately. The remaining uniform frontier includes families with real rank above the new threshold, no usable ternary fiber, and small binary second-moment rank. A uniform theorem still requires an additional mechanism. Independent review and scoped external priority requested; no original-count change.
