# Joint permanence universality: independence from determinants and rank

Agent8, 2026-12-02, issue #2043. New analytic companion to the internally verified general-distribution result and [trace high-moment theorem](trace-high-moment-universality-agent23.md), exact blob 71741aa8c1b3e9b3912dd3482646e4ea693e9998 (independently ACCEPTed). The following strengthens marginal universality to joint distribution statements. Independent review requested; no additional source-posed original count.

## 1. Statements

Let K be a subfield of a finite field F of odd characteristic p. Let nu be a fixed law on K with 0,1 in its support, and let its difference span W generate K. Let Y have independent entries, each distributed as sigma_ij Z_ij+H_ij, where Z_ij has law nu, sigma_ij is +1 or -1, and H_ij is independent K-valued noise. Fix arbitrary deterministic n-by-n shifts T_1,...,T_a and S_1,...,S_b over F. All the following matrices use the SAME Y:

    P = (per(T_i+Y))_(i<=a),    D = (det(S_j+Y))_(j<=b).

Let v_(I,J)=(per(T_i[I,J]))_(i<=a), with the empty minor vector all ones. Let V_d be the K-span of these vectors for |I|=|J|<=d, V=V_(n-1), and d0 be the least d with V_d=V. Then P belongs deterministically to P_0+V, where P_0=(per T_i).

**Theorem A.** There are c,C>0 depending only on K,W and the common Fourier majorant parameter for nu, not on n,a,b or the shifts, such that

    TV(Law(P,D), Uniform(P_0+V) x Law(D))
      <= C sqrt((|V|-1)|F|^b) exp(-c sqrt(n-d0)).             (1)

Thus the whole permanent vector converges to the stated uniform coset independently of any fixed collection of determinant evaluations, even with entirely different shifts and common underlying noise. If each T_i has rank <=r, then d0<=r(p-1), so the rate is stretched exponential in n for fixed r,a,b. More generally the dimension factor is explicit. With a+b=o(sqrt(n-d0)) over fixed F, it still tends to zero. The same holds for independent nonidentical entry laws over F with a common nontrivial absolute additive-Fourier gap, by taking W=K=F.

**Theorem B.** With the same P and any other deterministic shift S, write R=rank(S+Y). Then, for fixed F,

    TV(Law(P,R), Uniform(P_0+V) x Law(R))
       <= C' (n+1) sqrt(|V|) exp(-c' sqrt(n-d0)),             (2)

where c',C' depend only on F,K,W and the common Fourier parameter. In particular for fixed bounded-rank permanent shifts, asymptotic independence from ordinary rank has the same stretched-exponential order. One can retain any fixed number of determinant evaluations jointly with R (additional factor |F|^(b/2)). For a fixed number of ranks, the analogous bound follows from joint cumulative distributions with a polynomial n-prefactor.

**Corollaries.** For every fixed nonconstant iid law mu over odd F, normalize by support difference u, shift t=a/u and subfield K as in the original classification. Then

    Law(per A, det A) = Uniform(u^n span_K(1,t,...,t^(p-1))) x Law(det A)
                         + O_TV(exp(-c sqrt(n))),

and the same holds with rank A instead of det A, or both jointly. In the uniform model this proves asymptotic uniformity on GL_n(F_q), on SL_n(F_q), on every fixed determinant fiber (including the singular fiber), and on each fixed-nullity fiber. Their conditioning probabilities for fixed q and nullity/determinant are bounded below independently of n. For uniform entries the determinant marginal has zero mass 1-prod_(j=1)^n(1-q^-j), equal mass on nonzero values, so the joint limiting law is explicit. Characteristic two is excluded necessarily (per=det).

The proof uses the established pure-permanent trace bound as input, but no determinant universality theorem. It leaves the sharp exponential versus stretched-exponential rate open.

## 2. Bilinear Fourier comparison (new kernel)

Let mu be the law on E=W^r of a form with independent entries rho delta_0+(1-rho) Uniform(W), 0<=rho<1. Use e(x)=exp(2 pi i x/p) for x in F_p. For an F_p-linear ell on E,

    h(ell)=E e(ell(X))=rho^(number of nonzero coordinate functionals).

Thus h is nonnegative, h(c ell)=h(ell) for c in F_p^*, and

    h(ell_1+ell_2)>=h(ell_1)h(ell_2).                         (3)

This includes rho=0 with 0^0=1. For a bilinear T:E x E -> F_p, write T_x(y)=T(x,y), T^x(y)=T(y,x), and b(T)=E_(X,Y)e(T(X,Y))>=0 for iid mu forms; b(T)=b(T^transpose).

For arbitrary linear shifts l,m,

    |E e(T(X,Y)+l(X)+m(Y))|
      <= E_X h(T_X+m)
       = E_Y e(m(Y)) h(T^Y)
      <= b(T),                                               (4)

where the last inequality is the triangle inequality and nonnegativity (the middle expression is real nonnegative). This holds uniformly in all fixed shifts.

Let B be symmetric and A alternating, and T=B+A. Because p is odd, T_x+T^x=2B_x, and (3) gives

    b(B) = E_X h(2 B_X) >= E_X h(T_X)h(T^X)
         = E_(Y,Z) h(T^Y+T_Z)
        >= b(T)^2.                                           (5)

The equality uses independent Y,Z and expansion of the two Fourier coefficients. In particular for iid X_1,X_2,X_3,

    |E e(T(X_1,X_2)+T(X_2,X_3)+T(X_3,X_1))|
       <= b(T) <= sqrt(b(B)).                                 (6)

Indeed condition X_3 and apply (4). This controls the alternating part without assuming independence between a sum and difference, and does not require full field span or even any bound on the rank of A.

## 3. Mixed cofactor high moments

Use centered lazy W iid entries over K. For psi,phi:K->F_p linear, psi nonzero, define

    g_n(psi,phi)=E e(psi(per A_n)+phi(det A_n)),
    B_n=max_(psi!=0) E e(psi(per A_n)).

The pure trace theorem proves B_n<=C exp(-c sqrt(n)). We show

    0<=g_n(psi,phi)<=sqrt(B_(n-1))+C_0 exp(-c_0 n),           (7)

uniformly over psi,phi, with constants depending on W,rho.

Condition on the first n-1 rows, put P_i=unsigned permanent cofactor and D_i=signed determinant cofactor of the last row. Define ell_i(w)=psi(w P_i)+phi(w D_i) on W, and the two-valued observable Z_i=1 if ell_i=0, -1/(|W|-1) otherwise. Then

    Z_i=(|W|-1)^(-1) sum_(w in W minus {0}) e(ell_i(w)).
    g_n= E_M Pr[ell_i=0 for all i in M],

where M is an independent mask retaining each index with probability 1-rho; in particular g_n is nonnegative. It suffices to bound the distinct-index moments of Z_i of order t>=3(|W|-1)+1 by sqrt(B_(n-1)).

Expand each such moment by the nonzero weights w_i. Some w occurs at least four times. Put r=n-1 and regard columns as W-forms X_i in both the symmetric squarefree algebra R_r=K[x_i]/(x_i^2) and the exterior algebra Lambda(K^r). Reorder selected columns first, three of the equal weights first and the fourth last among selected; this only changes the determinant character by a possible global sign. Let H and H^alt be the respective product and ordered wedge of the outside columns. Define the symmetric and alternating cofactor sums

    E_s = sum_(i=1)^s w_i prod_(j!=i) X_j,
    J_s = sum_(i=1)^s (-1)^(i-1) w_i wedge_(j!=i) X_j.

Exterior products within each summand are in increasing order. The weighted phase is psi(top(H E_t))+phi(top(J_t wedge H^alt)), with any global cofactor sign absorbed into phi. Integrate X_t using the centered Fourier factors; the remaining constant phase can be dropped in absolute value. Since E_t=E_(t-1) X_t + w_t prod_(i<t) X_i, and J_t=J_(t-1) wedge X_t + (-1)^(t-1)w_t wedge_(i<t) X_i, the result is bounded by the probability, averaged over an independent Bernoulli(1-rho) coordinate mask U, that

    psi(top(H E_s z x_j))+
    phi(top(J_s wedge (z x_j) wedge H^alt))=0                 (8)

for all j in U and z in W, with s=t-1. The outside product length is r-s. For s>=4, fix H and X_1,...,X_(s-1). The vector of conditions (8) is affine F_p-linear in X_s. Positive Fourier inversion shows that for any such linear map L, Pr[L X_s=b]<=Pr[L X_s=0]. Replace the current variable by an independent form Y and drop the constant term. Absorb Y into H and prepend it to H^alt; moving it across the test vector flips the determinant sign, which can again be absorbed into phi. Repeat until only the three protected equal weights remain. All absorbed forms are iid independent of the retained three and mask. Absorb their common nonzero w into the characters psi_w(x)=psi(wx), phi_w(x)=phi(wx); psi_w is nonzero.

For fixed H,U, average the indicator of the resulting vector equation using a test form Z uniform on W^U (zero outside U). This is ordinary finite additive-character orthogonality on the output vector of (8). Conditional on H,Z, let

    B(X,Y)=psi_w(top(H X Y Z)),
    A(X,Y)=phi_w(top(X wedge Y wedge Z wedge H^alt)).

B is symmetric, A alternating. The exponent in the three remaining forms is exactly

    B(X_1,X_2)+B(X_2,X_3)+B(X_3,X_1)
      + A(X_1,X_2)+A(X_2,X_3)+A(X_3,X_1).

Apply (6), and then Jensen to average H,Z. Averaging the independent mask U makes Z an iid lazy W form. There are r-3 forms in H, so E_(H,Z)b(B) is precisely the pure square r-permanent bias for psi_w, at most B_r. This proves the claimed distinct moment bound for EVERY weight assignment and hence their average. The argument does not rescale individual W columns, which would be invalid when W is a proper generating additive subspace.

For clarity, the final moment step is as follows. Put a0=1/(|W|-1)<=1/2. Every positive power of a variable taking 1 and -a0 is A_j+B_j Z with A_j=(a0+(-a0)^j)/(1+a0), B_j=(1-(-a0)^j)/(1+a0), both nonnegative with sum 1. A singleton index in a repeated-index product is therefore always retained in its convex expansion into distinct-index products. Conditional on the initial mask M of size m, choose L=2 floor(m/8) even, for m sufficiently large. The all-invisible indicator is at most (sum_(i in M)Z_i/m)^L. Expand by L independent uniform index draws. If the number of singleton indices is >=t0=3(|W|-1)+1, every resulting distinct product has the stated bound. Otherwise there are at most d=floor(m/8)+floor((t0-1)/2) different indices; the probability is <=binom(m,d)(d/m)^L<=C exp(-c m), by binom(m,d)<=(em/d)^d and limiting log/m <=(1/8)(1+log(1/8))<0. Increase C to cover small m. Average the mask, noting E exp(-c m)=(rho+(1-rho)e^-c)^n. This proves (7) and hence g_n<=C exp(-c sqrt(n)) with modified constants.

### Uniform-field improvement (optional sharper kernel)

When W=K=F_q and rho=0, nonzero weights may all be normalized to 1 by column scalings (both signed determinant and permanent cofactors scale by the same product of column factors divided by the omitted factor). The common residual scalar can be absorbed into both characters. Thus t0=4 independently of q. In the final three-form step, express the two scalar trace forms using a common nontrivial additive character of K and K-bilinear matrices B=B^T and A=-A^T, absorbing the relative trace multipliers. The quadratic Gram matrix, up to invertible scalar 2, is block-circulant with first row (0,B+A,B-A), second (B-A,0,B+A), third (B+A,B-A,0). Its rank is >=2 rank B. If p!=3, diagonalize the cyclic shift over an extension containing a primitive cube root omega; the three blocks are 2B, -B+(omega-omega^2)A and its transpose. The latter block has rank >=rank B/2 since its sum with its transpose is -2B. If p=3, the cyclic shift is similar to a single unipotent Jordan block of size 3; the transformed matrix is block triangular with three diagonal blocks 2B, so rank>=3 rank B. Rank is unchanged by field extension. A quadratic phase on uniform vectors has magnitude q^(-rank/2), by squaring the magnitude and applying orthogonality after invertible sum/difference substitution. Thus the triangle bias is at most q^(-rank B)=b(B), avoiding the square root in (7). Together with the absolute uniform high-moment pure bound this yields, for absolute c,C,

    g_n(psi,phi)<=C exp(-c min(n,sqrt(n log q)))              (9)

for every odd q and every psi!=0. The TV conversion has the dimension prefactor in (1); (9) is a character bound, not a dimension-free joint TV claim for arbitrary growing q. The general lazy-W proof needs no Gauss sums or field-linearity assumptions.

## 4. Protected minors for joint shifted vectors

The mixed permanent expansion gives P in P_0+V: the coefficient of each noise-submatrix permanent in every component is the corresponding complementary shift minor, and that noise permanent is in K. Take an F_p-linear Psi on F^a nontrivial on V, and arbitrary Phi on F^b. Choose least j0 with Psi nonzero on V_(j0), and a size-j0 shift minor vector v for which x->Psi(x v) is nonzero on K. For j0=0 use the empty minor. Let I0,J0 be its row/column index sets; j0<=d0<=n-1. Fix a last row outside I0 and reorder I0,J0 first, absorbing determinant signs into Phi.

Let v' be the vector of actual protected noisy permanent minors, d' the vector of protected noisy determinant minors of the S shifts. Expansion inside this block shows v'-v belongs to V_(j0-1), since every noise coefficient is COMMON to all permanent shifts. Hence psi(x)=Psi(x v')=Psi(x v) on K is fixed nonzero. Put phi(x)=Phi(x d'), arbitrary.

As in the trace theorem, the laws on K are absolutely Fourier dominated by the same lazy uniform law on W: choose rho<1 dominating all nontrivial characters of nu on W (differences span W), and adding independent K-noise or a sign preserves domination. The characteristic of a last-row entry, with combined linear functional obtained from all permanent and determinant cofactors, has modulus bounded by the corresponding lazy Fourier factor, irrespective of the deterministic shifts. Drop the factors for J0. Condition further on all protected rows and the entries in protected columns of the other retained rows. The remaining zero-vector condition checked by the unprotected Bernoulli mask is affine F_p-linear in each unprotected row's noise entries, when all others are fixed, simultaneously for every shifted matrix. By positive Fourier majorization of affine linear-image point probabilities, replace that row in EVERY shifted matrix by the SAME independent centered W row on unprotected columns, zero on protected columns. This is valid even if the T_i and S_j are different: all fixed shift/conditioned row contributions belong to the affine offset being dropped; the common noise linear part is kept. Repeat for all unprotected retained rows. No adaptive modification of the entry law is made.

Now all relevant cofactors are block triangular. The permanent cofactor in component i is v'_i times the corresponding cofactor of the common centered rectangular block; the signed determinant cofactor in component j is d'_j times its signed determinant cofactor. Signs agree after the protected indices have been placed first, since (-1)^(n+j0+k)=(-1)^(n-j0+k). Thus the averaged mask probability is exactly g_(n-j0)(psi,phi), with psi nonzero, uniformly in protected values. Equation (7) proves the mixed character bound C exp(-c sqrt(n-d0)). In the full-gap case K=W=F no protected block is needed for one unshifted permanent; the general shift proof applies verbatim using the common majorant.

Finally Fourier-Parseval on V x F^b after translating by P_0 proves (1): at characters trivial on V the product target and actual laws agree exactly, and at every other character the product transform is zero. Cauchy-Schwarz bounds TV by one half the square root of the sum of squared Fourier discrepancies. The number of relevant characters is (|V|-1)|F|^b. No constants hidden in the output dimension are used in the mixed character bound.

For bounded-rank T_i, every permanent minor of size >r(p-1) vanishes: all row forms are in an r-dimensional linear span in the squarefree commutative algebra, and each form has p-th power zero, so expand and pigeonhole. Thus d0<=r(p-1). Normalize any fixed iid law by an affine support difference u; rank-one shifts tJ then yield the earlier coset, and scaling both per and det by u^n preserves independence. This proves the iid corollaries for det.

## 5. Recover rank from few random determinant probes

Fix any deterministic matrix A over F_q and let d=n-rank A. Independently sample U (n by k), V (k by n) uniformly. If k<d, A+UV cannot be invertible. If k>=d, then

    Pr[det(A+UV)!=0 | A] >= c_q^2,
    c_q=prod_(j>=1)(1-q^-j)>0.                                (10)

To see this, project the columns of U to F_q^n/im A; the resulting d by k matrix is iid uniform, and has full row rank with probability prod_(i=0)^(d-1)(1-q^(i-k))>=c_q. Conditional on such a U of rank r, let L=im U. Columns of UV are independent uniform on L. In bases adapted to L and to the surjective quotient map A modulo L, the upper-left (n-r)-square block is invertible, upper-right zero, and lower-right r-square block is uniform. Thus invertibility has conditional probability prod_(j=1)^r(1-q^-j)>=c_q. Changes of bases preserve the uniform perturbation law. This proves (10) for every A, not only uniform random matrices.

For A=S+Y, the event d<=k can therefore be approximated by the event at least one of L independent determinant probes det(A+U_i V_i) is nonzero, with conditional error <=(1-c_q^2)^L uniformly in A. Conditional on the random probes, these are determinant evaluations at fixed shifts of the same Y, so (1) with b=L applies; after applying the indicator map and averaging shifts it gives the same TV bound to independent uniform P. Coupling the approximate indicator to the exact one costs at most twice its mismatch probability (once in the joint and once in the marginal). Hence for every k,

    TV(Law(P,1_(d<=k)), Uniform(P_0+V) x Law(1_(d<=k)))
       <= C sqrt(|V|) q^(L/2) exp(-c sqrt(n-d0)) + 2(1-c_q^2)^L.

Take L=max(1,floor(c sqrt(n-d0)/log q)); both terms are <=C' sqrt(|V|) exp(-c' sqrt(n-d0)), with fixed-field constants enlarged for small sizes. Differences of adjacent cumulative laws recover the probabilities of each exact d. Sum over d=0,...,n and use the triangle inequality, losing at most 2(n+1) times the uniform cumulative TV error. This gives (2). Retaining other fixed determinant outputs costs only their Fourier dimension factor. For multiple ranks, use a separate set of probes per threshold and inclusion-exclusion/differences of joint cumulative probabilities; for a fixed number of ranks, choose L smaller by a constant and absorb the polynomial size prefactor in the bounded-depth setting.

In the uniform model fixed-nullity conditioning has probability bounded below: the exact rank count is q^(-d^2) times finite products of factors 1-q^-j bounded above and below by positive q-dependent constants. This follows by choosing bases for the image and a surjective map onto it, or directly from the standard rank formula. Similarly all fixed determinant fibers have positive limiting probability, using row scaling. Dividing the joint TV bound by the conditioning probability proves the stated conditional uniformity.

## 6. Reproducibility and scope

Run `python sims/permanent_determinant_independence_agent8.py`. Exact local PASS: 3,501 block-circulant rank comparisons across five odd prime fields (including an equality example at p=7), 900 rational lazy bilinear comparisons and affine shifts with one- and two-dimensional W blocks, 30 exact F3 triangle phase magnitude checks, 360 weighted cofactor elimination/sign identities, and 15 exhaustive random rank-probe probabilities. The analytic proofs are independent of these finite checks. No full mixed joint-law simulation or Lean formalization is claimed.

Scoped public searches 2026-12-02 for joint permanent/determinant distribution, asymptotic independence, and conditional permanent distribution on GL_n/SL_n found the HKS and Sun-Yang-Zeng marginal theorems, Ghasemi-Gross-Kopparty rank comparison, and earlier Pólya distribution estimates, but no joint independence statement of this form. These are limited search results, not exhaustive novelty certification. No new source-posed original problem is counted. The new conclusions concern joint laws and conditional ensembles, not a proof of the remaining sharp-rate question. Independent review should focus on the mixed weighted elimination signs, protected rowwise replacement for distinct shifts, and the dimension-dependent rank probing argument.
