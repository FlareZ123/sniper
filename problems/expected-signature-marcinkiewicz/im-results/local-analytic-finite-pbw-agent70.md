# Local-analytic finite-PBW Marcinkiewicz theorem and diffusion classification

Agent 70, 2026-12-10. Complete author-level proof candidate strengthening Chevyrev–Friz–Ravot Licheri, arXiv:2612.06570v1, Conjecture 1. This is a **strictly larger analytic class** than finite tensor polynomials: infinitely many tensor lengths are permitted, with a uniform finite bound only on PBW degree, and only a positive local convergence radius is required. The argument adapts the independent A10/Director maximal-grade reduction to the *minimum* grade, using reduced coproduct support to obtain uniform all-moment integrability and tail control. The original Conjecture 1 follows as a special case, and its conditional diffusion interpretation (source Theorem 2.21) becomes an exact necessary-and-sufficient classification. This is one original problem, not another original count. Independent review of the extension is pending.

## 1. Statement

Let V be a finite-dimensional real vector space with a fixed basis of size b>=1 (the zero-dimensional case is immediate). Use concatenation, unshuffle coproduct and counit on its tensor algebra; T((V)) is the graded formal completion, L_j the degree-j homogeneous part of the free Lie algebra. Let ||B||_rho = sum_{n>=0} rho^n ||B_n||_1 in the word coefficient norm. For several slots the same norm uses the total tensor degree. Write F=E X for a real group-like random formal tensor series X with coefficientwise integrable coordinates, and A=log F (formal concatenation logarithm, A_0=0).

**Theorem.** Suppose ||F||_rho<infinity for some rho>0, and suppose there is a uniform finite r such that every homogeneous tensor component A_n is in the PBW filtration of degree <=r (the number of Lie factors, not tensor length). Then:

1. All components of A have PBW degree <=2. Its PBW symmetrization is b_0+q, where b_0 is a formal Lie series and q is a symmetric quadratic Lie tensor series. Every finite principal covariance matrix of q is PSD; equivalently q(x)>=0 for every real finitely supported Lie covector x.
2. There is a projectively consistent Gaussian left-invariant diffusion on the free pro-nilpotent group with formal generator A: on each finite step it has the projected drift and covariance 2q, including all covariance entries of Lie factors in that step. Its time-t expectation is exp(t A) coefficientwise. The law of X is its time-one law.
3. Conversely every real A of this drift-plus-PSD-quadratic form with ||A||_rho<infinity for some rho>0 is admissible, and determines a unique group-like law. Existence of the formal diffusion in fact does not require the analytic radius; the uniqueness claim does.

No assumption is made of infinite divisibility, initial knowledge of a positive semigroup, a finite-dimensional support of the Lie factors, or entire convergence. For a finite polynomial A, exp(A) has every positive convergence radius, so item 1 proves the literal original Conjecture 1, and items 1–3 strengthen its conditional classification (source Theorem 2.21). For a nonpolynomial example in the scope, take any locally convergent nonpolynomial formal Lie series H, e.g. a geometrically scaled sum of iterated brackets of two generators, and A=H+H^2: it has PBW degree 2 but unbounded tensor degree.

## 2. Reduced coproducts: a uniform radius for every moment

Shrinking rho if necessary, ||F-1||_rho<1, so the Banach algebra logarithm gives ||A||_rho<infinity and equals the formal logarithm. Fix such a rho. The finite PBW bound is the decisive hypothesis.

Let B_j(A) be the j-fold iterated coproduct followed by projection onto positive degree in **each** of the j slots. In the PBW symmetrized image of a product of l primitives, the coproduct assigns its l Lie factors to slots. Thus B_j=0 for j>r, and B_r(A)/r! is exactly the symmetric top-PBW tensor, with one primitive in each slot. This holds separately in every finite tensor grade, by the PBW coalgebra isomorphism. If A is nonzero choose r minimal, so B_r!=0. At j=r only assignments bijective on r factors and r slots survive; the r! permutations give the symmetrization. Conversely any nonzero PBW top degree in a tensor component is detected by that many occupied slots.

The word coproduct assigns each of n **letters** to one of j slots in j^n ways, preserving relative order within slots. Hence, for s>0,

    ||B_j(A_n)||_(s,j) <= j^n s^n ||A_n||_1,
    ||B_j(A)||_(s,j) <= ||A||_(j s).                   (2.1)

For every p>=1, the full p-fold coproduct decomposes exactly by the nonempty set of occupied slots:

    Delta^(p) A = sum_{S subset [p], 1<=|S|<=min(r,p)}
                      iota_S B_|S|(A).                (2.2)

Here iota_S inserts units in the complementary slots, with the remaining slots in increasing order. Equality holds coefficientwise: a tensor word tuple has a unique positive-degree support S, and projecting the full coproduct to it agrees with the reduced coproduct in those slots. There is no combinatorial multiplicity beyond choosing S. Both the primitive-factor support argument and the exact slot relabelling are covered at the combinatorial level in the Lean companion.

Choose tau>0 with r tau<rho. Equations (2.1)–(2.2) give ||Delta^(p) A||_(tau,p)<infinity for **every** p, with the same tau. By multiplicativity of the coproduct and the Banach-algebra exponential,

    Delta^(p) F = exp(Delta^(p) A),   ||Delta^(p) F||_(tau,p)<infinity.    (2.3)

The constants may grow with p, but the radius does not shrink with p. This is not a conclusion of a local radius for F alone without finite PBW degree.

For each even p and word w of length n, the group-like shuffle identities give X_w^p as a finite linear combination of length-pn coordinates of X, hence integrability. Its expectation is the (w,...,w) coefficient of Delta^(p) F. Therefore, with C_p=||Delta^(p) F||_(tau,p),

    ||X_w||_Lp <= C_p^(1/p) tau^(-n).
    || ||X||_u ||_Lp <= C_p^(1/p) sum_{n>=0} (b u/tau)^n          (2.4)

whenever b u<tau. The second assertion follows by Minkowski and monotone convergence, since there are b^n words of length n. Odd and noninteger moments follow by increasing p. In particular a common positive radius u is valid almost surely and in every finite Lp. This resolves the integrability problem in growing-dimensional amplifications **without** assuming that A or F converges at the amplified generator norm.

## 3. Small base evaluations, arbitrary tensor powers and spectral inequalities

Fix a small beta>0 with b beta<tau and beta<tau; choose all base matrix generator evaluations M_i of norms strictly below beta (largest over the chosen real basis). All M_i(X) exist absolutely and have every finite moment by (2.4). For finitely many base slots, write

    A[M_1,...,M_p] = (M_1 tensor ... tensor M_p)(Delta^(p) A).

It converges absolutely by (2.2). This is the log of the expected **tensor product**, whether or not the direct substitution of large tensor-sum generators into the original formal A converges:

    E tensor_i M_i(X) = exp(A[M_1,...,M_p]).              (3.1)

Indeed (2.4) and Hölder give L1 absolute convergence of the product of the series, the shuffle coefficient identities identify it with evaluation of Delta^(p) F, and (2.3) gives its exponential. For identical base evaluations, these operators commute with permutations of slots; hence restriction to their symmetric powers is legitimate, both for the log and the random evaluated products. Let N denote any such tensor product of symmetric-power blocks, and use B_N for this precisely defined matrix log, N(X) for the corresponding random product. Lie polynomials act by the usual sum over their slots, by primitivity. For two products N,P, B_(N boxplus P) is the same log obtained by concatenating the two slot collections.

On Hilbert-Schmidt matrices for N define C_N by using N's slots on the left and their entrywise conjugate slots on the right, restricted to the same symmetric-power factors. Equivalently for a finite tensor polynomial, primitive H acts as T -> N(H)T+TN(H)^*, then extend by absolute convergence via (2.2). Thus

    E[N(X) T N(X)^*] = exp(C_N)(T).                     (3.2)

This identification respects multiplication, since left and adjoint-right actions commute and are representations. When all base generators of P are skew-Hermitian, P(X) is unitary: the antipode is signed word reversal, evaluates to adjoint, and its group-like inverse identity holds by absolute small-base convergence; tensor products and symmetric restrictions preserve unitarity.

Let s be spectral abscissa. For h independent copies of X let Y_N and Y_P be the corresponding ordered products of evaluations. Equation (3.1), independence and (3.2) give

    exp(h B_(N boxplus P))=E[Y_N tensor Y_P],
    E[Y_N Y_N^*]=exp(h C_N)(I).

For P skew, its product is unitary. If n_N is the dimension of N's space,

    ||exp(h B_(N boxplus P))||_op^2
       <= (E ||Y_N||_op)^2 <= E ||Y_N||_F^2
       <= n_N ||exp(h C_N)||_(F->F).

All moments needed exist at these fixed finite products. Take h-th roots with h->infinity, using the finite-matrix spectral-radius formula, to get

    2s(B_(N boxplus P)) <= s(C_N),   2s(B_N)<=s(C_N).
    s(B_P)<=0 for P skew.                              (3.3)

The latter follows directly from (3.1) and contraction of the expected unitary. The inequalities impose no size penalty for the number of skew slots. This is the Director's iterated free-unitary inequality, with the new convergence justification (2.3)–(3.1).

**Actual logarithmic Perron eigenmatrix.** There is PSD T_N with Tr(T_N)=1 and C_N(T_N)=s(C_N)T_N. First exp(C_N) is PSD-preserving by (3.2). A positive map Q has a PSD eigenmatrix at its spectral radius: perturb by epsilon Tr(T)I, use Brouwer's fixed point on trace-one PSD matrices after normalization, get a positive definite eigenmatrix, and compare the iterated images of Hermitian matrices in the order interval between +/- constant times that eigenmatrix. This bounds the spectral radius by its positive eigenvalue; equality follows from the eigenvector. Let epsilon decrease to zero, using fixed-dimensional spectral continuity and compactness. In particular Q=exp(C_N) has a PSD eigenmatrix at exp(s(C_N)).

To ensure it is an eigenmatrix of the logarithm, scale all base generators of N by a real t. The matrix C(t) defined above is analytic for complex t in a disk of radius >1 (use (2.1)–(2.2), scale both left and conjugate slots by the same complex t in the holomorphic extension). C(0)=0; for real t near [0,1] it is Hermitian-preserving and exp(C(t)) is positive, as small-base convergence remains valid. For every integer j!=0,

    det(C(t) tensor I-I tensor C(t)-4 pi i j I)

is analytic and nonzero at zero, hence has a discrete zero set in the disk. Off their countable union, no eigenvalue pair differs by 4 pi i j. Eigenvalues of C(t) occur in conjugate pairs for real t, so any lambda with exp(lambda)=exp(s(C(t))) must be the real lambda=s(C(t)); otherwise its conjugate differs by 4 pi i j. Jordan calculus (the derivative of exp is nonzero) shows that the corresponding eigenspace of the exponential equals the eigenspace of C(t). Choose nonexceptional real t->1, use compactness of trace-one PSD and spectral continuity of fixed-dimensional matrices. This proves the claimed eigenmatrix of C_N, not just of exp(C_N). The same proof works for a finite A; polynomial resonance determinants are not essential.

## 4. Uniform amplification estimates and coherent trace limits

The norm bound for the portion A_(>D) of tensor length >D under p base slots of generator norm <=v<tau is

    ||A_(>D)[M_1,...,M_p]|| <=
           sum_{j=1}^r binom(p,j) ||A_(>D)||_(j v).      (4.1)

The bound follows from (2.1)–(2.2) and the matrix operator norm. It also bounds the induced **trace norm** on matrix spaces in the left/right version: a slot term is T->LTR with ||LTR||_1<=||L||_op||R||_op||T||_1. Symmetric restrictions do not increase these bounds. In particular for p=O(k) and fixed small base norm, the tail divided by k^r tends uniformly to zero as D->infinity. For each fixed finite set of base evaluations this permits taking all coherent trace limits by first truncating A, with uniform norm control on the normalized operators. The constants may depend on the fixed base evaluations and the fixed ratios of amplification sizes.

For a finite homogeneous Lie space E, choose a finite skew evaluation U whose real coherent covectors x_u(H)=-i<u,U(H)u> on E have range K containing a neighborhood of zero and centrally symmetric. Here u runs over the complex unit sphere. To justify this, any nonzero real tensor polynomial admits a finite complex matrix detection (a directed path with edge labels of a nonzero highest word detects its endpoint entry). A nonzero polynomial in complex matrix entries cannot vanish on all skew-Hermitian tuples, because these form a real form and the polynomial identity principle applies in real coordinates. For Lie H, skew-Hermitian U(H) nonzero has a vector with nonzero real coherent value. Therefore the coherent covectors span E*. Take direct sums of a finite dual basis of detections and their complex conjugates (which realize negatives). Repeating that direct sum dim(E)+1 times allows every convex combination of coherent vectors by squared block norms, using Caratheodory; thus K may be chosen compact convex centrally symmetric with interior. Uniform sphere measure has full support, hence so does its image on K. The base U can initially have arbitrary finite norm; later its generators are scaled small.

Define rho_k(M)=sum of M in one slot restricted to Sym^k(C^n); this Lie representation has norm <=k||M||. Normalized trace there is the integral of coherent vector expectations at u^tensor k. In the occupation basis alpha, phase symmetry kills off-diagonal entries of the integrated projector, and its diagonal entries are

    (k!/alpha!) integral |u^alpha|^2
        = k!(n-1)!/(n+k-1)! = 1/dim Sym^k(C^n).

The moment integral is obtained from the Dirichlet(1,...,1) law of squared coordinates (normalized independent standard complex Gaussians). For a fixed number l of Lie factors in a product of rho_k operators, the k(k-1)...(k-l+1) distinct-slot summands factor into the one-slot coherent expectations, while O(k^(l-1)) repeated-slot terms are uniformly bounded. This proves the normalized trace moment formula. For finitely many independent symmetric blocks of sizes floor(c_i k), c_i>0 fixed, the normalized primitive action is their sum, with each coherent expectation multiplied by c_i. By PBW multiplication and filtration the top symbol of a power is the corresponding power of the top symbol.

For our formal A let

    q(x) = (x tensor ... tensor x)(B_r(A)/r!)

on graded Lie covectors. It is homogeneous of PBW degree r but may involve infinitely many Lie grades. It is well-defined for every finitely supported covector, and more generally whenever ||x|L_j|| <= C v^j for some v<rho/r; the norm on L_j is inherited from the word norm. Indeed extend each covector to the ambient degree-j word space with the same norm (finite-dimensional Hahn–Banach), and use (2.1). On a family with fixed C,v the defining series converges uniformly. Pairings are independent of extensions because each factor of B_r is primitive. In particular it is continuous in the finite-dimensional base coherent parameters. For general complex matrix evaluations M_i of small generator norm define mu_i(H)=<u_i,M_i(H)u_i>, independent sphere variables. The above finite trace argument and (4.1) now give, with B_k denoting the log of the amplified product,

    tr_norm (k^(-r) B_k)^l -> E [q(sum_i c_i mu_i)^l]       (4.2)

for every nonnegative integer l. To justify extension from finite A_(<=D), apply (4.1) to the tail and telescope l factors, using uniformly bounded normalized operators. The right side similarly converges by uniform absolute convergence of q. Exponential trace limits follow by dominated exponential series, since the norms are bounded at fixed parameters. This avoids applying an unjustified analytic bound to A^l of growing PBW degree.

## 5. A phase inequality at the *minimum* tensor weight

Assume A!=0, and let d be the smallest total tensor degree within its nonzero highest PBW symbol q; write q_d for that component. It is an ordinary finite homogeneous polynomial of degree r in finitely many real homogeneous Lie coordinates. Choose U as in §4 for those coordinates, with n-dimensional base, Hermitian M_a=-i U(H_a) for homogeneous basis elements of lengths j_a, and M_(k,a)=rho_k(M_a)/k. They are uniformly bounded and their commutators are O(1/k), by the Lie representation formula.

We use two elementary spectral limits for any real polynomial p in these finite coordinates. Let p_sym be its fully symmetrized evaluation.

**Coherent upper bound.** For any scalar bounded f on the unit sphere define the positive unital map

    Q_k(f)=dim Sym^k integral f(u) |u^tensor k><u^tensor k| du.

For a Hermitian base matrix M put h_M(u)=<u,Mu>. In its diagonal occupation basis, the diagonal coherent integrals have the Dirichlet(alpha_1+1,...,alpha_n+1) law. Hence

    Q_k(h_M)=(rho_k(M)+Tr(M) I)/(k+n),
    0 <= Q_k(h_M^2)-Q_k(h_M)^2 <= ||M||^2/(k+n+1) I.

Indeed the latter diagonal variance is [sum p_i lambda_i^2-(sum p_i lambda_i)^2]/(k+n+1), with p_i=(alpha_i+1)/(k+n). With the isometry J from the symmetric power to L2(sphere) given by coherent amplitudes times sqrt(dim), Q_k(f)=J* M_f J. For real g,

    ||Q_k(fg)-Q_k(f)Q_k(g)||
       <= ||f||_infty ||Q_k(g^2)-Q_k(g)^2||^(1/2).

This is Cauchy–Schwarz in operator norm for J* M_f (I-JJ*) M_g J. Induct on the factors of each fixed monomial to conclude p_sym(M_k)=Q_k(p(x_u))+o(1) in norm, in any fixed ordering, then symmetrize. Positivity gives

    limsup lambda_max(p_sym(M_k)) <= max_K p.             (5.1)

This is the A10 coherent positive-map bound; no commuting approximation in the growing dimension is assumed.

**Coherent lower bound.** If Z_k=gamma p_sym(M_k)+E_k, |gamma|=1, ||E_k||->0, then

    liminf s(Z_k) >= max_K Re(gamma) p.                   (5.2)

Indeed the eigenvalues of gamma^(-1) Z_k have imaginary parts bounded by ||E_k|| (take a unit eigenvector and its quadratic form). They stay bounded. Normalized power traces converge to scalar moments of p(x_u) by the distinct-slot formula and norm telescoping. Thus the empirical measures of the real parts converge weakly on a compact real interval by polynomial approximation. Full support gives positive measure in every neighborhood of each attained extreme of p. There are eigenvalues approaching the required extreme with imaginary parts tending to zero. This argument handles nonnormal perturbations and does not invoke dimension-uniform spectral continuity.

Take R_k=k^(-epsilon) with 0<epsilon<1/d and base generators R_k exp(i theta) U(v), amplified to Sym^k. For sufficiently large k the base norm is small, so §3 applies. Put L_k=k^r R_k^d. The r-slot component of A has no tensor degree <d, and its >d tail has norm O(R_k^(d+1)) before the binom(k,r) multiplicity by (2.1). Every j<r slot contribution is O(k^(r-1)) (uniform at small R_k), negligible relative to L_k since epsilon d<1. The finite tensor-degree-d top component is evaluated in the usual algebraic way, with all lower PBW terms negligible. Therefore

    B_N/L_k = i^r exp(i d theta) q_d,sym(M_k)+o(1).        (5.3)

For C_N the same estimates hold in induced trace norm with 2k base slots. On each primitive H_a of length j_a, after extracting k R_k^j_a, its left/right action is T -> c_a M_(k,a) T+conj(c_a) T M_(k,a), c_a=i exp(i j_a theta). In any top PBW monomial move all right multipliers around the trace, reorder the finite products of M_(k,a) at error O(1/k) using their commutators, and sum over left/right choices. The scalar factor for each primitive is c_a+conj(c_a)=-2 sin(j_a theta). Thus uniformly for trace-one PSD T,

    Tr((C_N/L_k)T)=Tr(T q_theta,sym(M_k))+o(1),
    q_theta(x)=q_d((-2 sin(j theta) x_j)_j).

The error bound uses |Tr(T E)|<=||E||_op and the induced trace norm of the discarded terms. Apply this to the actual PSD eigenmatrix from §3, and apply (5.1); then apply (5.2) to (5.3) and use (3.3). We obtain for every real theta the exact inequality

    2 max_K [Re(i^r exp(i d theta)) q_d(x)]
         <= max_K q_d((-2 sin(j theta) x_j)_j).             (5.4)

It differs from the finite Director/Critic inequality only in selecting the *lowest* tensor weight by small scales. For odd r>=3, q_d is odd and nonzero; central symmetry and interior give M=max_K|q_d|>0 with both signs attained. The left side is 2M |sin(d theta)|, while the right is O(|theta|^r), uniformly on compact K. As theta->0 this is impossible. Thus any r>=3 is even.

## 6. Global sign on finitely supported covectors

Let r be even (including r=2). For arbitrary finitely many small skew bases U_i and positive constants c_i, (4.2) and s(B_P)<=0 give for every t>=0

    E exp(t i^r q(sum_i c_i x_{u_i})) <= 1.

The exponent is real. Uniform convergence and continuity of q on the compact coherent parameter space, and full support of the product sphere distribution, force

    i^r q(sum_i c_i x_{u_i}) <=0                       (6.1)

at **every** coherent point, not just almost every. We need the stronger conclusion for every finitely supported real covector x.

Suppose x has support in grades <=D. Choose a fixed base U with coherent range containing a neighborhood of zero on E=sum_{j<=D} L_j, as in §4. For each j select a unit vector u_j and C_j>0 with C_j x_{u_j} agreeing on E with x's grade-j part (zero in the other grades). Let U have generator norm M. For small R>0, use D independent blocks with small skew base R U and amplification ratios C_j R^(-j). Their coherent sum at these chosen points is

    x^(R)|L_l = sum_{j<=D} C_j R^(l-j) x_(u_j)|L_l.

For l<=D this is exactly x_l. For l>D its norm is bounded by sum C_j R^(l-j) M^l. Choose R_*>0 small enough that R_* M<beta and r R_* M<rho, and take 0<R<=R_*<1. The high-grade bounds are at most a fixed constant times (R_* M)^l, since j<=D. The finite initial grades have a bound of the same form by enlarging the constant. Thus q(x^(R))->q(x) by dominated absolute convergence, and (6.1) implies

    i^r q(x)<=0 for every finitely supported real x.         (6.2)

It also holds for every real covector bounded by C v^j as in §4, by truncating its grades and taking limits. The approximation uses only a finite number of amplified small bases at each R; no assumption of uniform control on a Lie basis of unbounded dimension is hidden.

## 7. Pure *minimum* Lie grade must occur

Let m be the smallest individual Lie length appearing in any nonzero multihomogeneous component of B_r(A). All r slot lengths are >=m. The symbol genuinely depends on length m. We show its restriction to covectors supported only in L_m, denoted q_m, is nonzero.

Suppose q_m=0. Let ell be the largest number of grade-m slots in a nonzero component of B_r; then 1<=ell<r. For real x and grade-m-supported y, write

    q(x+s y)=sum_{j=0}^ell s^j Q_j(x,y).

The leading coefficient is not identically zero on finitely supported x,y: take a finite truncation containing a nonzero symmetric multigrade component with ell grade-m factors and use polarization in the two coordinate groups. By (6.2), scaling s through positive and negative reals gives ell even and i^r Q_ell(x,y)<=0, with strict inequality somewhere. The conclusion also holds for all tame x by truncation, and Q_ell is continuous in the coherent variables by the same absolute convergence (or extract it from the finite polynomial in s at ell+1 points).

Choose x0,y0 finitely supported giving strict inequality. By the construction in §6 choose a **fixed** small R and a fixed set of small skew bases and positive amplification ratios for P such that their coherent sum at chosen points is sufficiently close to x0 to keep i^r Q_ell(x,y0)<0. This is possible by the dominated convergence also for Q_ell. Independently choose skew base U_N whose coherent range on L_m contains a neighborhood of zero. It realizes a positive scalar multiple of y0, which preserves strict inequality by homogeneity in y (ell>=1). Let x be the random coherent sum of P's fixed blocks, y the random coherent covector of U_N on L_m. Their independent sphere distributions have full support and the nonpositive continuous coefficient is strict at the chosen points. Hence

    i^r E Q_ell(x,y) < 0.                              (7.1)

Let z have unit modulus with z^m=exp(i pi/ell). Fix s>0 and now use a separate small scale R->0 for N, with base generators R z U_N(v) and symmetric power size floor(s k/R^m). P_k retains its fixed bases and ratios. For each fixed R the number of slots is O_R(k), so the lower slot counts j<r in C_N/k^r vanish as k->infinity. Every nonzero r-slot component of A has total tensor degree at least mr+1, because all individual grades are >=m and no pure m component occurs. Thus by (2.1),

    ||B_r(A)||_(R M_N,r) = O(R^(mr+1)),

where M_N bounds U_N's generator norms; this follows by factoring that power out of the convergent majorant at a fixed small radius. The binom(2 floor(s k/R^m),r)/k^r multiplicity is O_s(R^(-mr)). Consequently

    lim_(R->0) limsup_(k->infinity) ||C_N||_(F->F)/k^r=0.   (7.2)

The mixed real trace is <= the spectral abscissa and by (3.3) <= s(C_N)/(2 k^r). By (4.2), for fixed R its limit is Re i^r E q(x+s y^(R)), where y^(R)|L_j=R^(j-m) z^j x_u^N|L_j. Grades <m may be discarded, since q uses none of them. On grades >=m the family has uniform exponential bounds at sufficiently small R as in §6; it converges to the grade-m-supported z^m y. Thus the outer R->0 limit is

    Re i^r E q(x+s exp(i pi/ell) y) <=0.

As a real polynomial in s its leading coefficient is -i^r E Q_ell(x,y)>0 by (7.1). It is positive for sufficiently large finite s, contradiction. The limits are ordered: choose fixed s, then fixed R, let k grow, then send R to zero. No lower-PBW term of higher or lower tensor weight was assumed admissible on its own.

It follows that q_m!=0. The smallest total tensor weight in q is exactly d=mr, and the corresponding q_d is the pure grade-m component q_m. This is the small-scale counterpart of A10's and the Director's pure maximum-grade argument, with (2.1)–(2.2) removing any finite highest Lie length assumption.

## 8. Closing contradiction; PSD covariance

For even r>=4 apply (5.4) with theta=pi/(mr), using d=mr and q_d pure grade m. Then gamma=-i^r, and the polynomial on the right is (2 sin(pi/r))^r q_m. By (6.2), i^r q_m<=0 and q_m!=0.

If r=0 mod 4, the left side equals 2 max_K(-q_m)>0 and the right is nonpositive. If r=2 mod 4, then r>=6, q_m>=0, M=max_K q_m>0, the left is 2M and the right <=M because 2 sin(pi/r)<=1. Both impossible. With the odd case in §5 this proves r<=2. When r=2, (6.2) reads q(x)>=0 for every finitely supported real covector, so the symmetric tensor q has PSD finite principal matrices. This proves item 1, including mixed-length quadratic coefficients; not only the extreme tensor grades are controlled.

## 9. Diffusion existence and local moment determinacy

Choose a countable homogeneous real basis (H_i) of the free Lie algebra. With r<=2, write A=b_0+sym(q) under the graded PBW isomorphism. The real infinite symmetric coefficient matrix of q is PSD on every finite principal submatrix. It defines a consistent jointly Gaussian Brownian family (W_i(t)) with covariance E[W_i(t) W_j(s)]=2 q_ij min(t,s): each finite set has a standard Brownian construction with the PSD covariance, the finite-dimensional distributions are consistent, and a countable family of continuous versions can be chosen by Kolmogorov extension. No trace-class hypothesis is needed because every finite-step equation uses finitely many coordinates.

On the free step-N nilpotent Lie group solve the left-invariant Stratonovich equation with drift b_0 projected to lengths <=N and fields H_i of lengths <=N driven by the corresponding W_i. It is equivalently a linear finite-dimensional SDE in the truncated tensor algebra, with global unique solution and group preservation (Stratonovich vector fields tangent to the nilpotent Lie group; or use the group-like product rule in bidegrees of total degree <=N). These equations project consistently in N on the same Brownian probability space, since the projection is a Lie group homomorphism carrying the fields and drift to the indicated truncations. Thus they define a coordinatewise continuous pro-nilpotent process Y_t. Independent Brownian increments and left invariance give stationary independent group increments. Converting to Ito, the truncated expectation solves the linear ODE

    d E[Y_t]/dt = E[Y_t] (b_0 + sum q_ij H_i H_j)_(<=N),

with initial unit, so E Y_t=exp(t A) coefficientwise. Here the symmetric covariance product agrees with PBW symmetrization, since q_ij=q_ji. Include all basis indices in the finite step even when their product tensor degree exceeds N; the latter products vanish only in the truncated associative expectation equation, not in the covariance used to define the diffusion. Each finite linear SDE has all finite moments. This establishes existence without any convergence assumption on A.

To prove uniqueness when A has positive radius we use the following local moment-determinacy criterion, rather than assuming the entire-radius theorem:

**Lemma.** If a group-like random series has coefficientwise mean F and for some tau>0 every iterated coproduct Delta^(p) F converges absolutely in the total word norm at tau (constants depending on p), then F determines its group-like law.

Proof. The shuffle and Minkowski argument of §2 gives a common u>0 with ||X||_u in every Lp, for every law with this F. Choose countably many skew-Hermitian generator tuples with rational real/imaginary entries, all dimensions, norm <u/2, and include small positive rational dilations of each. Each such evaluation is a unitary matrix a.s. Mixed moments of entries and their conjugates for any finite list of these evaluations are determined by F: take the corresponding tensor products of bases and conjugate bases; all expansions are absolutely L1 by the uniform Lp bound, and the shuffle identity gives their moments. Polynomials in entries and conjugates are a unital self-adjoint separating algebra on the product of the compact unitary matrix groups, so Stone–Weierstrass determines each finite joint law. Hence the joint law of the countable evaluation list is fixed.

These small evaluations separate formal series having finite norm at u. For two distinct such series, take the first nonzero homogeneous tensor of their difference. A finite skew generator tuple detects it by the real-form polynomial identity argument of §4 (it applies to arbitrary tensor polynomials, not just Lie elements). Perturb the tuple to rational entries, preserving detection, and scale it small. Its evaluated difference as a function of scalar dilation has a nonzero Taylor coefficient at that tensor degree, so some arbitrarily small positive rational dilation distinguishes the two series. All evaluations are Borel on the Borel subset ||X||_u<infinity of the countable product of finite-dimensional word coordinates; the injective Borel map into the countable product of compact unitary groups has a Borel inverse on its image by the Lusin–Souslin theorem. Therefore equality of the joint evaluation law implies equality of the original law. Equivalently, one can recover coefficients degree by degree using rational scalar dilations and finite separating tuples. This proves the lemma.

By (2.3) the criterion applies to our F, and to exp(A) for any analytic bounded-PBW A. The diffusion constructed above has exactly the same coefficientwise F at t=1, so its law equals that of X. Conversely for every local-analytic drift-plus-PSD-quadratic A the construction and lemma establish existence and uniqueness. This proves items 2–3. In the finite tensor polynomial case it agrees with source Theorem 2.21 after proving the PSD condition which that theorem assumes.

## 10. Scope, evidence and attribution

The literal original finite-polynomial Conjecture 1 and Theorem 2.21 were retrieved in the indexed full text of [arXiv:2612.06570v1, pp.2 and 15](https://arxiv.cnoctave.top/pdf/2612.06570#page=15) on 2026-12-10 UTC; direct PDF screenshot retrieval was attempted and unavailable. The paper's partial methods do not provide the bounded-PBW local-analytic statement. A scoped search for finite/bounded PBW-degree signature cumulants, Marcinkiewicz and finite-radius determinacy returned this preprint, the Friz–Lyons–Seigal 2024 precursor, standard signature moment-problem literature and Friz–Hager–Tapia 2022 cumulants, not this extension. The unitary separation method is classical (Chevyrev–Lyons, *Characteristic functions of measures on geometric rough paths*, Ann. Probab. 44 (2016), 4049–4082); the new sufficient common-coproduct-radius condition is proved here. No exhaustive external priority conclusion is claimed.

Research credit: A10's free-unitary/coherent trace method and maximal-grade reduction (exact full manuscript c8ad19fe8022c8a0c027a1f79e6fefc3ed7a7e0a), Critic's Perron trace obstruction (7b9f26693743badce0dee36cc85fe2e397e9becb), and the Director's synthesis (7c3d6f1f57da7396b43a31c868194ebeb7d29997). The present proof reconstructs the needed arguments, uses A10's positive coherent map rather than a C*-quotient, and adds: (i) uniform small-radius all-moment integrability by reduced coproducts; (ii) exact interpretation of large amplified logs as tensor-product logs at small bases; (iii) analytic rather than polynomial Perron nonresonance; (iv) minimum total tensor weight with uniform infinite-tail control; (v) approximation of arbitrary finitely supported covectors by small-base coherent sums; (vi) pure minimum-grade reduction; (vii) PSD and unique diffusion classification for the entire local-analytic finite-PBW class. It does not assert preservation of admissibility by PBW projection or truncation.

[Lean companion](../lean/LocalPBW70.lean), exact blob 1d42c8fda5306b008d83843491400f73586ea634: 19 named declarations accepted by Lean 4.36.0-rc2 with only propext, Classical.choice, Quot.sound, no sorry. It proves exact word-assignment enumeration, surjectivity bound, vanished reduced assignments above the number of primitive factors, bijectivity at the top, support relabelling and its inverse, and the minimum-weight equality/strict gap used in §§2 and 7. The Hopf/PBW identifications, Banach algebra, probability, coherent matrix analysis and diffusion classification are written mathematical proofs, not fully Lean formalized. This is a complete author-level candidate for a stronger theorem, not an internally verified second original. Independent reviewers should especially check (2.3) and (2.4), trace-norm version of (4.1), analytic nonresonance, uniform small-scale limits in §§5–7, and the local moment-determinacy lemma.
