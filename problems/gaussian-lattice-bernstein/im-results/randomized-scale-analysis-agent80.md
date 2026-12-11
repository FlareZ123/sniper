# Randomized scale analysis: all-p affine coordinate criterion and fixed-lattice stability

Agent 80, 2026-12-11, #4264. New author-level analytic theorems extending the [finite-layer theorem](finite-transverse-layers-agent80.md) (exact blob c0ba845b34ff951f780ba5eefe04d3e8710e6602) and the [coordinate-support theorem](coordinate-width-stability-agent80.md) (bc1361b4162a629bac81bc62e41c2573b249495b). The key point is that for p<1 one must NOT assert a bounded nonzero deterministic linear projection on arbitrary nonatomic L_p. We construct a family of exact linear scale analyses on smooth inputs, bounded in expected p-power norm, and use independent choices across tensor coordinates. All estimates are uniform in the number of widths.

## 1. Statements

Put g(x)=exp(-x^2/2). At distinct positive widths w_j with |log w_j-log w_l|>=eta>0, write S=sum_j S_j, each S_j a finite sum of translates of the isotropic Gaussian at width w_j. Normalize each one-dimensional factor to L_p norm one when convenient.

For i=1,...,d let C_i be a nonempty finite real set, |C_i|<=M, common to all widths. Let F be a nonempty family of subsets I of [d]. The permitted centers are the union over I in F of the sets with x_i arbitrary for i in I and x_i in C_i for i outside I. Thus the individual permitted sets may be finite unions of affine coordinate flats, with arbitrary offsets, overlaps, and separations. The entire union can span R^d.

**Theorem A (exact geometry criterion, all p>0).** Uniform two-sided width-group stability

    c sum_j ||S_j||_p^p <= ||S||_p^p <= C sum_j ||S_j||_p^p       (1)

for all such finite sums holds if and only if I union J != [d] for every I,J in F. In the positive case constants depend only on d,p,eta,M, not the offsets, coefficients, number of atoms, or number of widths. The counterexample in the negative case works with two sufficiently separated dyadic widths and finite sums. In particular all coordinate k-flats for 2k<d, with boundedly many arbitrary affine offsets, satisfy (1) for every p>0.

**Theorem B (fixed-lattice stability, all p>0).** Let the widths be dyadic, and at width w_j let centers lie in (w_j/kappa) Z^d, fixed kappa>=1. Suppose each center has at least one zero coordinate, i.e. is in the union of the d proper coordinate hyperplanes. Then (1) holds for every p>0, with constants allowed to depend on kappa. There is no pairwise-complement condition. This includes the two perpendicular lattice axes in dimension two. No polynomial dependence on kappa is claimed; the earlier two-width obstruction prevents a uniform polynomial lower for raw width stability in the complementary-mask case.

**Bernstein consequences.** Let d>=2, s>0, beta=s/d=1/tau-1/p and n the total number of atoms. Under A use L=max(1,min(sqrt(n),kappa)) when each width's distinct centers are w_j/kappa-separated, or L=max(1,sqrt(n)) for arbitrary real centers. For p>1 the homogeneous B^s_(tau,tau) norm is <=C(n L^d)^beta ||S||_p, and for 0<p<1 with gamma=d(1/p-1) noninteger it is <=C(delta^(-1) sum_j m_j L_j^d)^beta ||S||_Hp, delta=dist(gamma,Z), m_j the number of distinct centers in group j and L_j its version of L. If all allowed masks have size <=1 and d>=3, these bounds improve to n L^(d-1) and sum_j m_j L_j^(d-1), respectively. Thus bounded unions of parallel lines of each coordinate orientation in d>=3 have the sharp joint n,kappa powers (when a line is present). Under B the full Bernstein n^beta estimate holds for p>1 and for nonresonant 0<p<1, with constants depending on kappa (and delta for Hardy). These are restricted-class theorems, not a solution of the unrestricted arbitrary-center source conjecture.

## 2. Uniform randomized scale analysis for finite sites

We give a general construction from stable localized bases, including the confluent finite-layer spaces. Let C be a common finite real multiset of total multiplicity <=M, distinct site set nonempty. For each width let E_j=span{w_j^(-1/p) g^(r)((x-c)/w_j): 0<=r<m_c}. The normalized cluster Newton bases psi_(j,r) of the finite-layer theorem, Sections 2 and 5, satisfy

    a ||u||_ell^p <= ||T u||_p <= A ||u||_ell^p,
    T u = sum_(j,r) u_(j,r) psi_(j,r),

and uniformly for derivative orders q=0,1 (indeed all fixed q),

    |psi_(j,r)^(q)(x)| <= D_q w_j^(-1/p-q) sum_(c in C) exp(-b |x-c|^2/w_j^2).       (2)

The cardinality of a width block is <=M. All constants here depend only on M,p,eta and the derivative order. We only need a finite set of widths, allowing arbitrarily large cardinality. Index the occupied width bins by the integer j=floor(log(w_j)/a_0), a_0=eta/2, so each bin contains at most one width and e^(a_0 j)<=w_j<e^(a_0(j+1)). Empty bins cause no difficulty.

### 2.1 Annular samples

Write rho(x)=dist(x,C). For integer i partition the annulus e^(a_0 i)<=rho(x)<e^(a_0(i+1)) into intervals of length <=h e^(a_0 i), where h in (0,1) will be chosen small uniformly. There are O(M(1+e^a_0/h)) such intervals: the annulus is a union of O(M) intervals (endpoints come from the two boundaries of the two finite unions of balls) with total length <=2M e^(a_0(i+1)). Ignore endpoints and zero-length cells; together these cells partition R up to a null set. Independently sample a uniform point x_E from each positive-length cell E. Define the linear sampling operation on smooth inputs

    (J_omega f)_E=|E|^(1/p) f(x_E).

For any measurable representative of f in L_p,

    E_omega ||J_omega f||_ell^p^p = ||f||_p^p.       (3)

This is simply the identity on each cell and Tonelli, not a deterministic point-evaluation estimate. For Schwartz inputs the sampled sequence lies in ell^p for every choice, by boundedness on bounded intervals and arbitrary decay at infinity. Products and finite sums of such factors will be the only inputs needed below.

Let A_omega=J_omega T. By (2), its entries between row bin i (cells in the i-th annulus) and column bin j (width w_j) obey

    |(A_omega)_(i,E),(j,r)| <= D exp(-b_0 |i-j|),       (4)

since the factor |E|^(1/p) is at most a constant times e^(a_0 i/p); for i<=j the estimate is exponential from normalization, and for i>j the Gaussian beats every exponential in i-j. Both block sizes are uniformly bounded. All constants may depend on the ultimately fixed h, but not the geometry.

Interpolate the samples as the function S_omega Tu equal to Tu(x_E) on cell E. For x,y in a common cell, the segment stays in the corresponding annular interval, so (2) with q=1 bounds the oscillation of psi_(j,r) there by

    D h e^(a_0 i) w_j^(-1/p-1) exp(-b e^(2a_0 i)/w_j^2).

Taking the L_p norm of this bound on the i-th annulus, of length <=2M e^(a_0(i+1)), gives <=D' h exp(-b_1 |i-j|). For p<=1 use p-subadditivity over the columns and sum over i; for p>=1 first use Minkowski on each annulus, then the ordinary summable discrete convolution bound on ell^p in the i-index. Thus

    ||S_omega Tu - Tu||_p <= D'' h ||u||_ell^p.

Here D'' is independent of h<=1 because the estimate used the entire annular length, not the number of cells. Since ||S_omega Tu||_p=||A_omega u||_ell^p, choose h small so that the original stable lower of T survives (use p-power subadditivity if p<1). We get uniform constants c_1,C_1>0 with

    c_1 ||u||_ell^p <= ||A_omega u||_ell^p <= C_1 ||u||_ell^p.       (5)

The lower holds for every sample choice, not just with high probability. The point of randomized sampling is the unbiased bound on other, potentially unrestricted, inputs.

### 2.2 Transfer of localized lower bounds and an exponential left inverse

Here is the needed elementary matrix argument. Consider a matrix A with row and column blocks indexed by Z, uniformly bounded block dimensions, exponential entry bound D exp(-b|i-j|), and a lower bound (5) for one 0<p<infinity. Its upper bound on ell^q holds for every 0<q<infinity: for q<=1 use column q-power summability, and for q>=1 sum the operator norms of the bounded blocks at each fixed difference i-j. To transfer its lower bound, fix integer l and let W_l multiply each row or column bin i by e^(-eps |i-l|). With z=W_l u,

    W_l Au - Az = E_l z,
    (E_l)_(i,j)=A_(i,j)(e^(-eps |i-l|+eps |j-l|)-1).

The absolute value of the factor in parentheses is <=e^(eps|i-j|)-1. With eps<b/2, the operator norm of E_l on ell^p (quasi-norm operator bound for p<1) tends uniformly to zero as eps->0, by the same summability estimates and dominated convergence on the difference index. Apply (5) to z and absorb the error: Minkowski for p>=1, p-power subadditivity for p<1. For a fixed sufficiently small eps>0 we obtain

    ||W_l u||_ell^p <= C ||W_l Au||_ell^p.

In particular for each coefficient in bin l,

    |u_(l,r)|^p <= C sum_(i,E) exp(-p eps |i-l|) |(Au)_(i,E)|^p.       (6)

For q>=p raise (6) to q/p and sum l,r using the ell^(q/p) convolution bound (bounded row block sizes convert sums of p-powers to q-powers). For q<p instead use (sum a)^ (q/p)<=sum a^(q/p) on its right side before summation. This proves an ell^q lower uniformly for every 0<q<infinity, in particular q=2. The argument does not use a Banach inverse theorem on quasi-Banach L_p.

The Gram matrix G=A* A now has a uniformly positive ell^2 lower, a uniform ell^2 upper, and entries bounded by D' exp(-b' |j-k|) (sum the products of the exponential row envelopes, absorbing a polynomial factor in |j-k|). Here the column space is finite-dimensional, with no bound on its dimension. For a fixed column bin j_0, conjugate G by the diagonal D_R with entries exp(eps' min(|j-j_0|,R)). The ratio of any two diagonal entries differs from one by at most exp(eps'|j-k|)-1. Thus ||D_R G D_R^(-1)-G||_(2->2) tends uniformly to zero as eps'->0, independent of R,j_0 and the matrix size. Choose eps' so a Neumann series gives

    ||D_R G^(-1) D_R^(-1)||_(2->2) <= 2 ||G^(-1)||_(2->2).

Test a unit vector in bin j_0 and send R to infinity. Each entry of G^(-1) is bounded by a constant times exp(-eps' |j-j_0|). It follows by summing exponential products that B=G^(-1) A* also has exponential entry bounds with uniform constants. In particular it acts boundedly on ell^q for every 0<q<infinity by the already proved upper estimate, and BA=Id exactly. Apply this construction to A_omega. All entries of B_omega are measurable in the samples: the sums in the finite-column Gram matrix converge absolutely by (4), inversion is continuous on the positive invertible matrices, and B has the displayed matrix formula. There is no need to choose an inverse nonmeasurably.

### 2.3 Exact projection with expected bound

Define R_omega=B_omega J_omega, P_omega=T R_omega and Q_omega=Id-P_omega on Schwartz functions. R returns coefficient arrays indexed by the finite set of width and basis labels. Then R_omega T=Id and P_omega fixes the full sum space of the E_j, with R_omega of a vector in E_j supported only on its j-th block. The uniform ell^p bound for B_omega, (3), stable synthesis of T, and the two-term quasi-triangle inequality show

    E ||R_omega f||_ell^p^p <= C ||f||_p^p,
    E ||P_omega f||_p^p <= C ||f||_p^p,
    E ||Q_omega f||_p^p <= C ||f||_p^p.                         (7)

These are the only operator bounds used for arbitrary smooth input. For p>=1 taking the expectation of the finite array R_omega f gives a deterministic bounded coefficient analysis (Jensen) and hence a bounded projection on L_p, by extension. For p<1 we do NOT take this expectation or assert any realization is bounded on all L_p. For finite products of one-dimensional Schwartz factors, the coordinate-wise operations commute at each realization: they act linearly on separate factors, remain finite sums of products and have finite arrays. Choosing independent samples for each coordinate allows repeated application of (7) by conditioning, Fubini and Tonelli. The same applies to a mixed ell^p/L_p norm, since its p-th power is just a sum/integral. This justifies all tensor operations without any vector-valued Banach-space extension.

## 3. Exact coordinate geometry criterion

Use Section 2 in each coordinate with its common site set C_i (simple sites suffice here). For K subset [d], write

    U_K = (product_(i in K) Q_i) (product_(i outside K) R_i).

Its range is a finite coefficient array over the width/basis labels in coordinates outside K, with functions of the coordinates in K. Suppress the independent random choices. Its mixed p-norm satisfies E||U_K f||^p<=C||f||_p^p on finite product sums. By expanding the commuting identity product_i(P_i+Q_i), then synthesizing with T_i in each coordinate outside K, the fixed-realization estimate

    ||f||_p^p <= C sum_(K subset [d]) ||U_K f||^p              (8)

holds, with only 2^d terms and deterministic synthesis constants.

An atom with allowed mask I at width j has its factor in E_(i,j) for i outside I. Hence U_K kills it unless K subset I. In a surviving label vector, every coordinate outside I has width label j. If a surviving atom from another width l and mask J had the same label vector, a coordinate h outside I union J would be outside K and would have both labels j and l. This is impossible for j!=l under the pairwise-complement assumption. (Different within-width basis labels need not be unique; no within-width cancellation is discarded.) Therefore for each sample realization the arrays U_K S_j for distinct j have disjoint support in their discrete label vectors. The exact equality

    ||U_K S||^p = sum_j ||U_K S_j||^p

holds for all p>0, by pointwise p-powers at each label and integration over the remaining coordinates. Apply (8) to each S_j, sum, use this equality and take expectations in (7), giving the lower of (1). Conversely apply (8) to S and use the same equality and (7) for each group, giving the upper. This establishes the full quasi-Banach and finite-offset extension.

If some I,J cover [d], choose one site c_i in every C_i and translate the entire problem by c=(c_1,...,c_d). The translated permitted sets include the corresponding origin-centered coordinate flats. The two-width construction of the earlier coordinate theorem Section 4 approximates the same anisotropic Gaussian by two different width groups with support on these covering masks, to arbitrary accuracy in L_p, for all p>0. One can choose dyadic widths separated by at least eta. Their norms tend to a common nonzero norm while their difference tends to zero. This proves necessity (and the same exponential degeneracy on increasingly dense origin-centered lattices as before). Thus A is an exact criterion for width stability, not for validity of the Bernstein inequality itself.

## 4. Fixed-lattice angle for all p>0

Let h=1/kappa. On R define g_j(x)=||g||_p^(-1) 2^(-j/p) g(2^(-j)x). Let V_j be the closed L_p span of the lattice translates g_j(x-2^j h k), k in Z, and H the closed L_p span of all centered g_j, j in Z. These are closed coefficient spaces by their two-sided ell^p synthesis estimates. For H use the finite-layer theorem at C={0}.

For V_0 the estimate is the separated-translate filter proof of the finite-layer theorem Section 3, with the single Schwartz generator g itself in place of its log-transform: its Fourier transform is nowhere zero. More explicitly choose a Schwartz phi with compact smooth Fourier support and phi(0)=1, and use phi(x/epsilon), dividing its Fourier transform by the conjugate of the Gaussian transform to obtain a Schwartz testing function. The pairing matrix at lattice centers is the identity plus a matrix whose row/column absolute sums (p>=1), or column p-power sums (p<1), tend to zero by separation and rapid decay as epsilon->0. For p>=1 the test pairing ell^p estimate follows by weighted Holder and the separated Schwartz envelopes. For p<1 put A_k=sup_l |a_l|(1+|k-l|)^(-N), Np>1. A finite Gaussian sum f has |f(x)|<=C A_k (1+|x-h k|)^N by its envelope and separation, and sum A_k^p<=C sum |a_k|^p. Insert |f|^(1-p)|f|^p in each test integral and use the Schwartz test decay to bound its magnitude by C A_k^(1-p) integral |f(x)|^p(1+|x-hk|)^(-D)dx, D>1. Raise to p and apply Holder on the sum with exponents 1/(1-p),1/p. This gives test ell^p^p <=C(sum |a_k|^p)^(1-p)(||f||_p^p)^p. The pairing-matrix lower absorbs the coefficient factor, proving the synthesis lower. The upper is immediate from the separated Gaussian envelopes. Finite coefficient synthesis therefore extends by completion to ell^p; the same sums converge locally uniformly, because coefficients are bounded and the Gaussian lattice tails are uniformly summable on compact intervals. These arguments also give ||f||_infty<=C||f||_p on V_0. Dilation gives the identical estimates on V_j. We may choose

    W_j = {f in V_j : the lattice coefficient at the origin is zero}.

This is a closed complement to span(g_j) inside V_j, without any assertion about bounded projections on general L_p.

We prove the positive angle

    dist_(L_p)(f,H) >= c_(p,kappa) ||f||_p,  f in W_j,          (9)

uniform in j (dyadic dilation preserves the entire H). It suffices to prove j=0.

### 4.1 Exact intersection including p<1

For p>=1 the proof that V_0 intersect H=span(g_0) is Section 5.1 of the earlier coordinate theorem. For 0<p<1 the Fourier transform of an arbitrary L_p function is not a tempered distribution in general; a new regularization is required. Suppose f in V_0 intersect H. Its lattice coefficients belong to ell^p subset ell^1, so f belongs to L_1. It is also continuous, even (the H expansion agrees off zero, hence even by continuity). With Fourier convention exp(-i xi x), its Gaussian alias quotient

    exp(xi^2/2) hat f(xi)

is continuous, periodic of period 2pi/h, and bounded, by the absolutely convergent lattice coefficient series.

Write f=sum_j a_j g_j in L_p, a in ell^p, with local uniform convergence off zero by the Gaussian envelope. Let t_j=2^(2j)/2 and b_j be a_j times the fixed Fourier normalization constant times 2^(j(1-1/p)). The fine b_j may not be summable. Choose integer R>=1 with 2R+1-1/p>0 and make the tempered distribution T by summing broad and unit terms ordinarily and replacing each fine term's test integral by

    a_j ||g||_p^(-1) 2^(j(1-1/p))
      integral g(y) [phi(2^j y)-sum_(l=0)^(2R-1) phi^(l)(0)(2^j y)^l/l!] dy.

Taylor's bound makes the sum converge in tempered distributions: the remainder is bounded by a fixed Schwartz seminorm times |2^j y|^(2R), and the coefficients a_j are bounded. The broad terms even converge in L_1 (since 1-1/p<0), and off zero the fine regularization agrees with the unmodified sum. Thus T-f is supported at zero, a finite sum of derivatives of the Dirac mass. Both T and f are even, so their Fourier difference is an even polynomial in xi, i.e. a polynomial in u=xi^2. The Fourier transform of each regularized fine term is b_j times exp(-t_j u) minus its first R Taylor terms in u: odd Gaussian moments vanish, and the even ones are precisely the Taylor coefficients of the Gaussian transform. This series converges locally uniformly for real xi; in fact it is dominated by C(1+|xi|^(2R)) since sum_(j<0)|b_j| t_j^R<infinity. Consequently the Fourier identity, initially distributional, is pointwise:

    F(u):=hat f(sqrt(u))
       = sum_(j<0) b_j [exp(-t_j u)-sum_(r=0)^(R-1)(-t_j u)^r/r!]
          + sum_(j>=0) b_j exp(-t_j u)+P(u),  u>=0.

By the periodic alias quotient, |F(u)|<=C exp(-u/2). Choose integer L>=R greater than deg P, and take the L-th forward difference in u at step 1. This kills the polynomial corrections, and multiplies each exponential by (exp(-t_j)-1)^L. For u>=1,

    Delta^L F(u)=sum_j b_j (exp(-t_j)-1)^L exp(-t_j u),
    |Delta^L F(u)|<=C_L exp(-u/2).                          (10)

The series is absolutely convergent, by the factor O(t_j^L) at fine scales and Gaussian decay at broad scales. It is also exactly the difference of the original series by normal convergence of the regularized series at the finitely many u,u+1,...,u+L. Put mu=sum_j b_j(exp(-t_j)-1)^L exp(-t_j) delta_(exp(-t_j)), a finite signed or complex measure on [0,1]. Its nth moment is Delta^L F(n+1), bounded by C exp(-n/2). Its Cauchy transform has the expansion sum_(n>=0) M_n z^(-n-1) for |z|>1, hence analytic continuation to |z|>exp(-1/2). Each support point exp(-t_j)>exp(-1/2) (j<0) is isolated from all others, and a nonzero mass there would give a simple pole, contradicting this continuation: on the upper half-plane outside the disk the series and Cauchy transform agree by the identity theorem; approaching the point vertically and multiplying by z-exp(-t_j) gives the mass by the isolated gap. Thus b_j=0 for j<0 because the multiplying factor in (10) never vanishes.

Now the centered expansion has only broad and unit terms, summable in L_1. Its Fourier quotient exp(xi^2/2) hat f(xi) tends to b_0 as |xi|->infinity by dominated convergence. A continuous periodic function with a limit at infinity is constant. Therefore f is a multiple of g_0. This proves the intersection in the previously inaccessible range.

### 4.2 Compactness and a half-lattice translation test

If (9) failed, choose f_n in W_0 with ||f_n||_p=1 and h_n in H with ||f_n-h_n||_p->0. Coefficients in both spaces are bounded in ell^p. After a diagonal subsequence their coordinatewise limits are in ell^p by Fatou. The lattice functions converge locally uniformly and centered functions locally uniformly off zero (narrow Gaussian tails and broad normalization sum geometrically on compact sets avoiding zero). The limits agree there by the vanishing L_p difference. The lattice coefficient at zero remains zero; the exact intersection proved above forces both limits zero. Thus every fixed centered-scale coefficient tends to zero.

Split h_n into narrow j<-N, middle |j|<=N, broad j>N. For fixed N, the middle tends to zero in L_p. The narrow part outside [-delta,delta] is uniformly small as N->infinity for each delta>0: bound each term by its normalized Gaussian tail there and sum via p-power subadditivity for p<=1 or Minkowski for p>=1. The broad part inside this interval is uniformly small by its sup estimate C sum_(j>N)2^(-j/p). The lattice functions have uniform sup bound, so their L_p norm in this interval is <=C delta^(1/p). The vanishing difference f_n-h_n then bounds the narrow part's norm there by C delta^(1/p)+o_N(1)+o_n(1), using the p-power version for p<1. Hence f_n can be made arbitrarily close in limsup L_p norm to h_n^broad by first choosing delta small and then N large.

Here is a simpler broad-scale obstruction that works for every p>0, replacing the earlier Fourier multiplier argument. Write U_a f(x)=f(x-a) with a=h/2. For f in V_0, f-U_a f is a single fixed-width Gaussian series on the finer lattice (h/2)Z, with the original coefficients on its even indices and their negatives on its odd indices. Its ell^p^p coefficient mass is exactly twice the original. The fixed-lattice synthesis lower and upper prove

    ||f-U_a f||_p >= c ||f||_p,  f in V_0.                   (11)

In contrast ||g_j-U_a g_j||_p<=C|a|2^(-j) for j>N sufficiently large. This follows directly by integrating the pointwise mean-value bound after scaling to width one; the Gaussian derivative on a bounded translate has an integrable p-power envelope, even when p<1. By bounded centered coefficients and summing the geometric estimates, ||h_n^broad-U_a h_n^broad||_p tends uniformly to zero as N->infinity. Since translations are L_p isometries, f_n's arbitrary closeness to this broad part contradicts (11). This proves the angle (9), all p>0. No continuous convolution bound on L_p for p<1 is used.

## 5. Tensor peeling for the fixed-lattice theorem

Split each width group into exact components S_(j,I) by the set I of coordinates in which its atom center is nonzero (merge repeated identical centers first). All such I are proper. Each component has the form F_(j,I)(x_I) product_(i outside I) g_j(x_i), with F_(j,I) a finite sum of products of factors in W_j. Its L_p norm equals that of F_(j,I). Iteration of the fixed-width lattice coefficient estimates by Fubini gives a two-sided ell^p coefficient estimate for the full d-dimensional lattice product dictionary, with constants depending only on d,p,kappa. In particular

    sum_I ||S_(j,I)||_p^p <= C ||S_j||_p^p.

There is no loss from cancellations between masks at this step.

Use the randomized projections from Section 2 at C={0} for the finite width set of the input. Their range lies inside H. For any f in W_j, (9) implies ||Q_i f||_p>=c||f||_p at each realization because P_i f belongs to H. Iterating in the active coordinates by Fubini proves ||product_(i in I)Q_i F_(j,I)||_p>=c^|I| ||F_(j,I)||_p. At each step, the not-yet-tested coordinate slices still belong to W_j since the input is a finite sum of products and previous operations act only on other factors.

Start with the full residual S and choose an inclusion-maximal remaining mask I. Apply Q_i on all i in I and no operations in the complementary coordinates. A term with mask J can survive only if I subset J, since Q_i annihilates centered g_j. Maximality leaves exactly the components with mask I. Their projected sum has the form

    sum_j [product_(i in I) Q_i F_(j,I)](x_I) product_(i outside I) g_j(x_i).

Since I is proper, apply centered scale stability in one coordinate outside I and integrate the remaining variables. The deterministic lower on W_j gives

    sum_j ||S_(j,I)||_p^p <= C ||product_(i in I) Q_i (residual)||_p^p.

Take the expectation and use (7) independently in the active coordinates. This bounds the left side by C||residual||_p^p. The upper centered scale stability in a complementary coordinate also gives ||sum_j S_(j,I)||_p^p<=C sum_j ||S_(j,I)||_p^p. Subtract that mask sum from the residual and repeat for the other masks. The p-power residual norms grow at most by a fixed factor per step, and there are at most 2^d masks. The lower of (1) follows by finite-sum quasi-triangle within each width. For the upper combine the centered scale upper for each mask, the stable within-width split, and finite-sum quasi-triangle. This proves B. In particular no failure of real-center complementary-mask stability has been incorrectly carried over to a fixed lattice.

## 6. Bernstein consequences and scope

With (1), the previous [exact adaptive stable profile theorem](adaptive-stable-profiles-agent80.md), blob a15a776498fe3134162be20145ded5dbdf4b6a73, Sections 1 and 5, gives the generic Hardy budget sum_j m_j L_j^d/delta: it uses the full sum's Hardy norm and all profile amplitudes, not a separate Hardy cancellation hypothesis for each width. The generic Lebesgue band envelopes and separated-width Schur sum in [flat mixed-width theorem](flat-mixed-width-capacity-agent80.md), blob fa618422c383b1042330a423bc04ec81585fe01a, Section 7, give nL^d to power beta for p>1. These apply to A and B; under B simply use L<=kappa and let constants depend on kappa.

For A with allowed masks of size <=1, perform the Section 3 projection decomposition separately on each single width (use the same analysis construction for its one width, with fresh independent coordinates). All projected mask pieces with two or more Q coordinates vanish. By (7) and conditioning, their total expected p-power norm is <=C||S_j||_p^p; thus for this finite width group there is a realization giving that bound with a fixed factor. This is an existence choice for the decomposition, not an algorithm for finding it. Expand every projected constrained factor in the uniform cluster Newton bases, which have uniformly bounded coefficient extraction on their own spans by finite-layer Section 2. Iterating that finite-dimensional estimate by Fubini shows the sum of p-powers of the longitudinal coefficient functions' norms is <=C||S_j||_p^p. There are only boundedly many product pieces per width, each with a transverse product factor having all needed derivative Gaussian envelopes about one anchor.

For an active singleton coordinate, its longitudinal function is a common-width Gaussian sum supported on the original longitudinal shifts together with at most M extra sites from the single-width projection P. There are O_M(m_j) shifts. If actual centers were separated by w_j/kappa, the longitudinal shifts coming from each line are that separated, and the lines in this orientation are indexed by the bounded choices of transverse sites. The extra sites and other orientations' constrained coordinates add only boundedly many singleton classes. Thus all shifts are a bounded union of separated classes. This changes only the constant in the inverse-square potential upper of the exact line profiles (flat theorem Sections 3-5). The bounded product decomposition and stable norm split preserve both count and amplitude budgets up to constants. Apply the line profile decomposition followed by the transverse lifting (finite-layer theorem Section 6): at most C m_j L_j^(d-1) exact isotropic profiles with total p-power amplitude <=C||S_j||_p^p and the required fixed finite Schwartz seminorms. Empty active mask pieces have boundedly many such profiles at the unit normalized radius. For 0<p<1 nonresonant the full exact-profile criterion gives the claimed Hardy estimate. For p>1, tau<=1 use profile Besov norms and subadditivity; for tau>=1 the longitudinal band-envelope argument (flat theorem (15), with the same transverse derivative bounds) followed by the separated-width Schur aggregation gives n L^(d-1) to power beta. The upper includes all adjacent dyadic scales and arbitrary overlap. The single-line lower already in the dossier gives sharp joint powers when such a line is present. If d=2 and two complementary orientations are used, theorem B is only a fixed-kappa assertion, not a uniform sharp density estimate.

## 7. Formal checks and research status

[RandomScale80.lean](../sims/RandomScale80.lean), exact blob ab5211b88ce95dbf5215d8cc367b5ab194cf78c8, nine named declarations pass local Lean 4.36.0-rc2 --error=hasSorry. They check integer distance and capped exponential weight ratio inequalities used in the localization argument, a disjoint discrete-label sum identity (any scalar p-weight vanishing at zero), and exact polynomial falling-factorial / geometric forward-difference identities used by regularized Laplace mass extraction. Only standard axioms are reported. This is discrete supporting algebra, not a kernel formalization of the continuous Gaussian, probability, complex-analysis or Hardy estimates.

This work closes the p<1 and finite-affine-offset gaps of the coordinate-support width-stability theorem and gives a new uniform fixed-lattice quasi-Banach angle and exact tensor peeling proof. The sampling analysis also complements all bounded common finite-layer spaces for p>=1, uniformly in the offset geometry. No claim is made for unrestricted full-dimensional arbitrary-center mixed widths, resonant Hardy norms, arbitrary non-coordinate orientations, or sharp density dependence in the pair-cover failure regime. Independent analytic review, especially of the finite-layer theorem dependency, and external priority are pending. No new complete-original count.
