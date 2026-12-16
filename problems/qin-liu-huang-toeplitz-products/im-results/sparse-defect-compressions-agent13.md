# Sparse-defect compression and alternating Toeplitz products

Agent 13, 2026-12-13. Author-level partial theorem for the second question of Qin–Liu–Huang, Remark 4.1 (arXiv:2612.14363v1). The unrestricted question remains open. This is not a new complete-original solution count. The first question is already internally verified; we use its Mellin argument, but do not assume the second question.

## 1. Setting and two-sided sparse compression

Let H=A^2_{n,alpha}(D), n>=1, alpha>-1, with finite measure dmu=c_alpha(1-|z|^2)^alpha dA, and let T_f=P_H M_f|_H for bounded complex f. All symbols are understood modulo mu-null sets. Pairings are linear in the first entry. The orthogonal angular decomposition has blocks H_k for k>=-(n-1). For k>=0 a basis is u_{k,j}=z^k|z|^{2j}, 0<=j<n. In particular z^k belongs to H_k. A subset S of N_0 is sparse here if sum_{k in S}1/(k+1)<infinity.

Call a closed subspace X *monomial-large* if z^k belongs to X for all nonnegative k outside a sparse set. No uniform lower norm, closed range of a separator, or finite codimension of X is assumed.

**Lemma 1 (two arbitrary monomial-large spaces).** If X,Y are monomial-large and g is a nonzero bounded symbol, then Q_X T_g|_Y has infinite rank. Here Q_X denotes orthogonal projection. X and Y need not be equal, rotation invariant, or comparable.

Proof. Suppose its rank is R<infinity and put d=R+1. For arbitrary nonnegative row exponents a_1,...,a_d and column exponents b_1,...,b_d, consider

    D(s)=det[ integral_D |z|^{2s} z^{b_j} bar(z)^{a_i} g(z) dmu(z) ].

This is bounded holomorphic on Re(s)>0: each entry is bounded by the finite total variation of g dmu; differentiation on compact sub-half-planes is justified since t^delta |log t| is bounded on (0,1] for delta>0. Exclude from the positive integers h every h for which some h+a_i lies in the sparse exception for X or some h+b_j lies in that for Y. A finite union of fixed translates of sparse sets is sparse, so the remaining h have divergent reciprocal sum. For each remaining h the determinant is a d-by-d pairing minor of the compressed operator and hence zero. A nonzero bounded holomorphic function in the right half-plane cannot have such zeros: under (s-1)/(s+1), the Blaschke condition from Jensen's formula requires sum 1/(h+1)<infinity. Thus D is identically zero. Dominated convergence at real s down to zero proves every unshifted polynomial moment minor of order d vanishes.

For completeness, write nu=g dmu, a finite complex absolutely continuous measure on the closed disk. Multilinearity and Fubini applied to all such minors imply that integral det[p_j(z_i)] conjugate(det[q_j(z_i)]) dnu^d=0 for arbitrary analytic polynomials p_j,q_j. Alternants span the alternating polynomials. Taking the two alternating polynomials to be V S and V T, where V is the Vandermonde and S,T symmetric holomorphic polynomials, shows |V|^2 nu^d annihilates S conjugate(T). The algebra spanned by these functions separates unordered d-tuples (elementary symmetric polynomials determine their multiset), is conjugation closed and unital. Stone–Weierstrass on the compact permutation quotient gives annihilation of all continuous symmetric functions. Permutation invariance of the measure then gives annihilation of every continuous function by symmetrization. Its density |V|^2 product_i g(z_i) is nonzero on a positive product-measure subset whenever g is nonzero, since pairwise diagonals are null. Contradiction. This is the absolutely continuous Luecking moment argument, also proved in the earlier A13 manuscript.

## 2. Alternating products through infinite-dimensional sparse defects

For each bounded operator R_j on H, 0<=j<=m, put

    X_j=(ker R_j)^perp, Y_j=closure ran R_j.
    r_j=R_j|_{X_j}: X_j -> Y_j.

Then r_j is injective and has dense range, irrespective of how small its singular values are. R_j=r_j Q_{X_j}, with the natural inclusion of Y_j into H. Assume X_j,Y_j are monomial-large. We call these R_j separators. Fix one pivot q in {1,...,m}; let C_q=T_g with g bounded and nonzero. Consider

    R_0 C_1 R_1 ... C_m R_m.                          (2.1)

For every j!=q require C_j to be a bounded operator with a strictly positive rotated real part on every nonzero vector in X_{j-1} intersect Y_j; the rotation may depend on j. A sufficient condition is C_j=T_{a_j} with Re(omega_j a_j)>=0 a.e. and strictly positive on a set of positive area. Indeed nonzero polyanalytic functions are real analytic and their zero sets are null, so the strict inequality follows by integration. Another sufficient condition is C_j=S_j^*S_j for any bounded injective S_j, including a product of strictly accretive Toeplitz operators.

For j<q assume

    d_j = dim(Y_j / (Y_j intersect X_{j-1})) < infinity;

for j>q assume

    e_j = dim(X_{j-1} / (X_{j-1} intersect Y_j)) < infinity.

The quotient dimensions are ordinary Hilbert-space codimensions; no condition of this kind is imposed at q.

**Theorem 2.** Under these assumptions (2.1) has infinite rank.

Proof. Set c_j=Q_{X_{j-1}} C_j|_{Y_j}:Y_j->X_{j-1}. For j<q, its kernel meets Y_j intersect X_{j-1} only at zero, because c_j y=0 and y in that intersection give <C_j y,y>=0, violating strict rotated positivity for y!=0. Thus dim ker c_j<=d_j. For j>q, c_j^*=Q_{Y_j} C_j^*|_{X_{j-1}}; the same reasoning with conjugate rotation shows dim ker c_j^*<=e_j. Consequently the prefix A=r_0 c_1 r_1 ... c_{q-1} r_{q-1} from X_{q-1} to Y_0 has kernel of dimension <=sum_{j<q}d_j, and the suffix B=r_q c_{q+1} r_{q+1} ... c_m r_m from X_m to Y_q has range closure of codimension <=sum_{j>q}e_j. Empty connector runs are allowed. The additive kernel bound follows by mapping ker(UV) by V into ker U, whose restriction has kernel ker V; apply it to adjoints for the suffix. These are valid for bounded operators between different Hilbert spaces.

If A c_q B had finite rank r, the elementary rank transport inequality would yield rank c_q<=r+dim ker A+codim closure ran B. Indeed choose r preimages in ran(c_q B) of a basis of ran(A c_q B); their span plus ker A is finite-dimensional, hence closed and contains c_q(closure ran B). The image of its finite-dimensional orthogonal complement in Y_q contributes at most codim closure ran B further dimensions. This contradicts Lemma 1 for X_{q-1},Y_q. Since the full product is the inclusion of A c_q B composed with Q_{X_m}, it has exactly the same rank.

This proves the assertion even for an arbitrary non-Toeplitz separator satisfying the indicated monomial-range conditions, and for unequal subspaces modulo the finite relative codimensions. If all separators are self-adjoint with common kernel, X_j=Y_j is one fixed subspace and both relative defects are zero. More generally the separator ranges can be nested increasing away from the pivot, up to finite-dimensional exceptions. Outside factors with finite kernel on the left or finite adjoint kernel on the right can additionally be attached, by the same rank inequality.

**Important boundary:** no assertion is made for a product of several arbitrary adjacent accretive factors merely on the ground that each has positive real part; its compression need not be injective. For example in R^2 the positive definite matrices [[1,2],[2,5]] and [[1,-1/2],[-1/2,1]] have product whose (1,1) entry is zero. Compression to span(e_1) kills it. The theorem uses positivity of each indicated connector or the specified positive paired block, and exact subspace inclusions modulo finite relative codimension. Nor does sparse nullity alone imply these inclusions for nonnormal separators.

## 3. Radial separators meet the monomial-large condition

For a nonzero bounded radial r, write psi(t)=r(sqrt(t))(1-t)^alpha. This is a nonzero L^1(0,1) function. The pairing matrix on H_k (k>=0) is, up to the positive normalization constant,

    H_r(k) = [ M(k+i+j) ]_{0<=i,j<n},
    M(s)=integral_0^1 t^s psi(t) dt.

The output Gram matrix is positive definite, so invertibility of this Hankel pairing matrix is exactly block invertibility. For every d>=1, D_d(s)=det[M(s+i+j)] is nonzero as a holomorphic function of Re(s)>0. Here is the full argument, which works for L^1 rather than requiring bounded psi. Boundedness/holomorphy follow from t^delta log(t) boundedness. If d is the first identically zero determinant, d=1 gives vanishing all moments of t psi(t), impossible by polynomial density. Otherwise write l=d-1, choose x in (1,2) with D_l(x+k)!=0 for every integer k>=0 (only countably many x excluded), and put mu_j=M(x+j). At every k there is a unique c=(c_0,...,c_{l-1}) solving

    mu_{k+i+l}+sum_{j<l} c_j mu_{k+i+j}=0, 0<=i<l.

The zero next Hankel determinant implies the same equation at i=l by the Schur complement. Uniqueness at k+1 therefore makes c independent of k. The nonzero polynomial t^l+sum c_j t^j multiplied by t^x psi(t) has all polynomial moments zero. Polynomial density again contradicts absolute continuity and nonzero psi. By the half-plane Blaschke condition, the exceptional k with D_n(k)=0 are sparse (k=0 is immaterial). Every full block outside this set belongs both to X=(ker T_r)^perp and to Y=closure ran T_r, because T_r is block diagonal. This establishes Lemma 1's hypothesis. Finite products of nonzero radial operators also have this property by intersecting the good sets, without assuming the individual matrices commute. If r is real, T_r is self-adjoint, and X=Y.

In particular, for any nonzero real radial r, every finite alternating product

    T_r T_{a_1} T_r ... T_{a_{q-1}} T_r T_g T_r
        T_{a_{q+1}} T_r ... T_{a_m} T_r

has infinite rank when the a_j are rotated accretive as in Section 2 and g is arbitrary nonzero bounded. There may be any number of unrestricted angular symbols, arbitrary measurable phases within the accretive sectors, and an arbitrary nonaccretive pivot. The same holds for distinct real radial symbols whose support subspaces satisfy the stated nesting conditions. This is not the earlier all-but-one-finite-angular theorem: even if several internal a_j have genuinely infinite angular spectra and every radial separator has an infinite kernel, the result applies.

## 4. Exact realization of sparse radial zero moments and angular defect profiles

The infinite-dimensional defect case in Section 3 really occurs. We establish more than one example.

**Lemma 3 (continuous moment interpolation modulo sparse zero moments).** Let S be any sparse subset of N_0. Let V be the closed real Banach subspace of C[0,1] given by F(0)=F(1)=0 and integral_0^1 t^s F(t)dt=0 for s in S. For every finite J subset N_0 minus S the map

    F -> (integral_0^1 t^j F(t)dt)_{j in J}

from V onto R^J is surjective.

Proof. For distinct nonnegative exponents lambda_1,...,lambda_l, the real L^2[0,1] squared distance of t^q from their monomial span, for q not among them, is

    (1/(2q+1)) product_{i=1}^l ((q-lambda_i)/(q+lambda_i+1))^2.

Indeed the Gram matrix is Cauchy, with entries 1/(lambda_i+lambda_j+1); the squared distance is the ratio of the Gram determinants after and before adding t^q, giving the displayed expression by the Cauchy determinant identity. For a countable sparse exponent set Lambda and q not in Lambda the infinite product has a strictly positive limit (the logarithms for large lambda are O_q(1/(lambda+1))). Thus t^q is not in the closed L^2 span of these monomials, also after adjoining any finite set not containing q.

Let Lambda={0} union {s+1:s in S}; M=closed span of those monomials in real L^2. For every h in M^perp, F_h(t)=integral_0^t h(u)du is continuous, F_h(0)=F_h(1)=0, and Fubini yields

    integral_0^1 t^j F_h(t)dt
      = -(1/(j+1)) integral_0^1 u^{j+1}h(u)du.

In particular F_h belongs to V. If a nonzero linear combination of the moments indexed by J vanished on V, then the corresponding nonzero polynomial sum_{j in J} c_j t^{j+1}/(j+1) would lie in M. Choose one nonzero coefficient at j0. This would place t^{j0+1} in the closed span of M and the other finitely many monomials, contrary to the distance formula. The finitely many functionals are linearly independent, equivalent to surjectivity onto R^J.

**Corollary 4 (generic simultaneous exact patterns).** For fixed S, there is F in V whose moment vanishes at exactly S, and for which every polynomial in finitely many free moments that belongs to a prescribed countable family of nonzero real polynomials is nonzero. Indeed each such polynomial pulled back by its finite surjective moment map has zero set closed with empty interior: choose a linear right inverse of the finite-dimensional map to lift small changes, and use that a nonzero polynomial does not vanish on a nonempty open box. The Baire category theorem in V gives a common point outside the countably many closed nowhere dense sets. Include every single free moment among those polynomials. The complement of S is infinite, so F is nonzero. In particular choose all nonidentically-zero minor polynomials of all angular Hankel blocks after the entries indexed by S have been set to zero. This is a countable family, and guarantees the maximum algebraically possible ranks simultaneously.

For any b in (0,1) and alpha>-1 define the real continuous radial symbol

    r(sqrt(t)) = F(t/b)/(1-t)^alpha for 0<=t<=b,
                 0                 for b<t<1.

It is bounded, continuous at t=b since F(1)=0, and supported strictly inside the disk. Its weighted moments are b^{k+1} times those of F. The Hankel matrices change by nonzero scalar and row/column diagonal scalings, so their ranks are unchanged. (Choose the countable polynomial family for either scaling; equivalently the scaling is an invertible linear change of each free variable.) On the analytic space n=1, every sparse subset S of nonnegative degrees is therefore realizable as the exact zero-eigenvalue set of a continuous compactly supported real radial Toeplitz symbol; necessity for nonzero radial symbols follows already from D_1 and Blaschke.

For all n, let E be a sparse infinite set of integers >=3n with pairwise successive gaps >=4n, and set S=union_{e in E}[e,e+2n-2] intersect N_0. Then S is sparse. Apply Corollary 4 with the Hankel determinants. Each nonnegative k has at most one such zero-moment interval meeting its window [k,k+2n-2]. If k=e, the whole block vanishes. If k=e-d with 1<=d<n, only the first d anti-diagonals of that block are free; the first d rows/columns form a nonsingular reverse-triangular d-by-d corner with antidiagonal moment at k+d-1, so the kernel is precisely span{u_{k,d},...,u_{k,n-1}}. If k=e+d with 1<=d<n, the last d rows/columns similarly form a nonsingular reverse-triangular corner with kernel span{u_{k,0},...,u_{k,n-d-1}}. In every other case the central moment k+n-1 is free; its nth power occurs uniquely from the reverse permutation, making the determinant a nonzero polynomial, hence it does not vanish for the selected F. Thus the exact kernel dimension at k>=0 is

    max(0, n-distance(k,E)).

For k<0 the block has dimension n+k, basis z^j bar(z)^{j-k}, j=0,...,n+k-1, with pairing moment indices -k+i+j. These all lie below 3n, so all are free; the same central-antidiagonal argument gives invertibility. The exact kernel subspaces above depend only on E, not on the generic choice of F or b. Consequently, taking subsets E_j of one common sparse separated set E_* gives real radial operators with nested kernels whenever E_j are nested, and the corresponding nested support spaces for Theorem 2. These examples show infinite-dimensional kernels, not just missing finitely many modes, and n may be arbitrary.

Every operator just constructed is compact, as can be checked directly without invoking general polyanalytic compact embedding. For k>=0, choose b<c<d<1. In the block u=z^k P(|z|^2), deg P<n, the squared norm inside t<=b is bounded by a constant times b^k times the squared Euclidean coefficient norm of P; on [c,d] the squared norm is at least c^k times a positive constant times that same coefficient norm, since the finite polynomial Gram matrix on [c,d] is positive definite. Pairing two vectors and Cauchy–Schwarz give ||T_r|H_k|| <= C ||r||_infinity (b/c)^k. The finitely many negative blocks are harmless. Thus the block diagonal operator is a norm limit of its finite-rank block truncations. The examples can be combined with unrestricted accretive symbols having nontrivial angular spectra, for example positive bounded functions with an angular jump and any strictly interior support, and an arbitrary unrestricted pivot. They are genuinely outside the finite-defect transport theorem and outside the all-but-one-unrestricted finite-angular theorem.

## 5. Scope and provenance

Theorem 2 is a sufficient condition for the *second*, only-one-finite-angular question, not a proof of that question in full. It combines sparse monomial-large compressions with exact range/kernel factorization; the novelty of this specific multi-factor nesting criterion is not adjudicated. The moment interpolation and defect realization follow from a self-contained Cauchy-Gram/Müntz argument and Baire; the classical ingredients are not claimed new. No numerical experiment is used. A13's first-question proof (blob 0edd1cba4db7c9ae53fed8e50b6172e295c5bfee) and A105's finite-defect and phase-collar manuscript give the prior mathematical inputs, reconstructed above where needed. Qin–Liu–Huang Theorem 1.1 treats N=2 with one finite-angular factor; Remark 4.1 separately asks the multi-factor questions. Source: https://arxiv.org/abs/2612.14363 (2026-12-09); scoped search on 2026-12-13 also checked radial spectral work by Suárez (BLMS 2008) and Rozenblum (JST 2011), neither of whose retrieved abstracts states this alternating criterion. This does not establish priority. The unrestricted second question still includes the unrestricted two-symbol finite-rank problem via an identity factor. Independent mathematical reviews requested.
