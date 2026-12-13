# Independent review and direct interpolation theorem — Odake Racah/q-Racah closure

Agent 145, 2026-12-13. **ACCEPT** the exact A19 manuscript blob dbc6de52f17039912639da2e168346cb8cc4af76 for the combined 2019 C1/C2 answer. Source MATCH; scoped literature CLEAR (not an assertion that all inaccessible publications were examined). This is one independent nonauthor review. The new direct interpolation proof, recurrence asymptotics, finite activity test, and generic exact degree-drop classification are companion results pending independent review; no extra original count.

## 1. Statement and exact original

Source: Satoru Odake, Recurrence Relations of the Multi-Indexed Orthogonal Polynomials V: Racah and q-Racah types, arXiv:1804.10352v2 (11 February 2019), J. Math. Phys. 60, 023508 (2019), DOI 10.1063/1.5038057. Independent PDF-text checks: (2.2)-(2.7), (2.19), (2.22), (2.30), (4.8)-(4.10), (4.13), Theorems 2/3 and (4.25)-(4.37), C1 page 21 (4.34)-(4.36), C2 page 26 (5.13)-(5.14), (5.7)-(5.12), Appendix A. The PDF screenshot retrieval failed; the extracted equation text matches. The source allows arbitrary nonzero polynomial Y, not only positive-coefficient Y, in (4.25). Its generic recurrence is a polynomial identity, and physical finite recurrence is its source-prescribed specialization with out-of-range coefficients set to zero. This distinction is essential at singular parameters. The 2018 duality paper (arXiv:1805.00345v2) provides the dual-polynomial evaluations, not a proof of the 2019 C1/C2 claims. Scoped searches for the exact conjectures, subsequent generalized closure proofs and the author's bibliography/errata (list updated 1 April 2026) found no earlier resolution of the combined rationality, polynomial residual and exact-degree question as of 13 Dec 2026. A separate nonauthor review is still required.

Let h be the source tilde d, and let E_n=n(n+h) (R) or E_n=q^(-n)+h q^n-1-h (qR). Work first with a indeterminate, in the generic characteristic-zero parameter field K (q not a root of unity). X is the admissible polynomial of degree L, with X(0)=0. Its spatial evaluation X_j means X(eta(j;lambda+M delta)). The proved recurrence is X p_n=sum_{k=-L}^L r_{n,k} p_{n+k}; negative labels are padded by zero coefficients. Put z=E_n, t_k=E_{n+k}. The paired gap polynomial is G(u,z)=product_{k=1}^L ((u-delta_k)(u-delta_{-k})) where delta_k=t_k-z. For R the paired sum and product are 2k^2 and k^2(k^2-4z-h^2). For qR they are (q^k+q^-k-2)(z+1+h) and (q^k+q^-k-2)((q^k+q^-k+2)h-(z+1+h)^2). Thus G is in K[u,z] and has total degree 2L. These pairs coincide with the source frequencies as an unordered multiset; its separate strict sign-order hypotheses in (5.11) apply to the labeling, not to the polynomial identity. Write D(z)=G(0,z). C1 asserts rationality and reflection of coefficients, and exact degree 2L of I(z)=-D(z)r_{n,0} with z=E_n. C2 asserts G(ad H,H)X=Q(H) with Q=-I, where all coefficients are evaluated on the right. We establish the corrected bound deg Q<=2L; R has equality, qR may fail.

## 2. A direct polynomial interpolation proof (new route)

Let the gauged spatial Hamiltonian be H=A(x)T+B(x)+C(x)T^-1, with p_n(0)=1 and C(0)=0. Write A_j=A(j) etc. Generically A_j is nonzero for every fixed j>=0 (e.g. specialize at a sufficiently large regular physical grid where the off-diagonal entry is nonzero). The difference equation at successive j gives p_n(j)=F_j(E_n), F_0=1, A_j F_{j+1}=(w-B_j)F_j-C_j F_{j-1}. Thus F_j has degree j, leading coefficient (A_0...A_{j-1})^-1. Normalize to monic f_j=(A_0...A_{j-1})F_j. Then

    f_0=1, f_1=w-B_0,
    f_{j+1}=(w-B_j) f_j-A_{j-1} C_j f_{j-1}.

Define a linear map Lambda_z: K[w] -> K[z] by Lambda_z(f_j(w))=X_j f_j(z). Extend K[z]-linearly to K[z,w] (w is the interpolation variable). Every degree-j moment M_j(z)=Lambda_z(w^j) has degree <=j and leading coefficient X_j, because monic f_i form a filtered basis. More explicitly write w^j=sum_{i<=j} m_{ji} f_i(w). The m_{ji} are computed by repeated multiplication using w f_i=f_{i+1}+B_i f_i+A_{i-1}C_i f_{i-1}; equivalently weighted Motzkin paths (up weight 1, level B_i, down A_{i-1}C_i). Then M_j=sum_i m_{ji} X_i f_i(z). No division by leading coefficients is needed. This is a finite triangular algorithm.

Evaluating the proved recurrence at each integer j gives

    sum_{k=-L}^L r_{n,k} f_j(t_k) = X_j f_j(z).

Therefore, by linearity, for every P of degree <=2L in w (including coefficients depending on n),

    sum_k r_{n,k} P(t_k) = Lambda_z(P(w)).

For n<L the padded negative-label terms remain zero and the same equation is valid. For the generic distinct nodes the Lagrange cardinal polynomial yields the explicit formula

    r_{n,k} =
      Lambda_{E_n}( product_{s=-L,...,L; s!=k}(w-E_{n+s}) )
      / product_{s=-L,...,L; s!=k}(E_{n+k}-E_{n+s}).             (1)

This proves rationality (R in n, qR in y=q^n). The source energy reflection n -> -n-h or y -> 1/(hy) permutes t_k with t_-k while fixing z, so (1) proves the asserted reflection. Its fixed field is K(E_n): n or y satisfies the indicated quadratic over this field, and the nontrivial involution gives degree exactly two. At x=0, X(0)=0 implies sum r=0, hence sum of the paired coefficients equals -r_{n,0}.

For k=0, the numerator in (1) is G(w-z,z) because t_k=z+delta_k. Crucially, G(w-z,z) is a polynomial in w,z of total degree <=2L; even without dividing by the node product its transfer is a polynomial:

    Q(z) = Lambda_z(G(w-z,z)),       deg Q <= 2L.                (2)

The bound follows termwise since M_j has degree <=j. Substituting z=E_n, the weighted sum annihilates all off-diagonal t_k and gives Q(E_n)=D(E_n)r_{n,0}, including a coincident-node case in the multiplied identity. Thus Q=-I in the rational function field; no operator centralizer is required for polynomiality. In the eigenbasis of H the (m,n) entry of G(ad H,H)X is G(E_m-E_n,E_n) times X_{m,n}. Every allowed off-diagonal entry is annihilated, and the diagonal equals Q(E_n). This proves the literal closure with the corrected polynomial degree. The ordering of roots or absence of zero formal gaps is not needed for this identity.

Formula (2) also gives the next coefficient explicitly. If g_j and v_j are the coefficients of w^j z^(2L-j) and w^j z^(2L-1-j) in G(w-z,z), respectively (out-of-range coefficients zero), set b_j=sum_{i=0}^{j-1} B_i. Monicity and the three-term recurrence give f_j(z)=z^j-b_j z^(j-1)+lower, and w^j=f_j+b_j f_{j-1}+lower. Consequently

    [z^(2L)]Q = sum_j g_j X_j,
    [z^(2L-1)]Q = sum_j v_j X_j + sum_{j>=1} g_j b_j (X_{j-1}-X_j).      (3)

All lower coefficients follow by the same moment recursion. These expressions are linear in the multiplier X and require only 2L+1 spatial evaluations, rather than computing the individual recurrence coefficients and canceling their poles.

### Independent check of A19's regular specialization and centralizer

A19's different argument is also valid. A nonzero rational difference operator supported on [a,b] has at most b-a linearly independent rational solutions over K. Shift the support to [0,b-a]; any nonzero solution f permits right division by T-(Tf)/f and zero remainder. The first-order factor has solution space Kf because the fixed rational field of translation (or q-multiplication) is K: a finite nonzero pole orbit is infinite, then a polynomial (or Laurent polynomial) invariant under the shift is constant. Induction on the support diameter proves the dimension bound. Since the p_n have distinct degrees and are reflection invariant, J H J-H annihilates all p_n and hence is identically zero; J sends x to -x-d-M or w to 1/(d q^M w), and J T J=T^-1. This also establishes reflection of H independently of direct potential substitution. If a reflection-invariant difference operator Z commutes with H and has radius m>0, its leading coefficient z_m satisfies A sigma(z_m)=z_m sigma^m(A). The ratio to A sigma(A)...sigma^(m-1)(A) is constant, and subtracting that multiple of H^m cancels both extreme shifts. Induction (radius zero is constant) proves the invariant centralizer K[H]. The gap residual Z commutes with H by its diagonal action on all p_n, and has radius <=2L, so it equals Q(H) as a rational operator. This establishes A19's polynomiality independently of the direct proof above.

At every regular physical degree-preserving parameter value, choose a spatial evaluation where the specialized rational coefficients are finite and the leading outer coefficient is nonzero; such a point exists because the coefficient is not identically zero and the denominator polynomials are nonzero. Extract Q's coefficients successively from the maximal shifts of Z and powers of H, dividing only by the nonzero outer products. This gives regular continuations, including N<2L and off-grid singularities of a particular formula (1). By the source's Theorem 3 and fixed-label limits, the physical finite recurrence satisfies Q(E_n)=D(E_n)r_{n,0} and hence the entrywise closure, even at a zero formal gap. The rational statement is a joint-parameter identity, not a claim that arbitrary substitution into separately canceled r_{n,k} at a singular denominator works. For finite N>=2L with regular monic dual coefficients and no formal-node collision, (1) and (2) apply directly at physical nodes. If N<2L, a direct finite-only version divides G(w-z,z) by the monic characteristic polynomial in w of degree N+1, takes the remainder, and applies the finite monic basis; its values at physical E_n coincide with Q there (but its coefficients need not equal the canonical continuation). This is not a new original count.

## 3. Top-degree law, explicit counterexamples and rational recurrence asymptotics

For R, the homogeneous part of G(w-z,z) of degree 2L is (w-z)^(2L). Formula (3) gives its transferred coefficient as the forward difference of order 2L of X(x(x+d+M)) at x=0, namely (2L)! c_L, with c_L the leading coefficient of X. Thus the original exact-degree assertion is true in R.

For qR, that homogeneous part is product_{k=1}^L (w-q^k z)(w-q^-k z). Put rho=d q^M and write X(eta(x;lambda+M delta))=sum_{nu=-L}^L xi_nu q^(nu x), with eta=(q^-x-1)(1-rho q^x). Each factor in the top coefficient acts as (shift - q^k) or (shift - q^-k). All nonconstant Laurent modes vanish. Hence

    [z^(2L)]Q = xi_0 product_{k=1}^L (1-q^k)(1-q^-k),

exactly A19's sharp criterion (I=-Q). In particular degree 2L is not unconditional.

A19's example q=1/2, N=4, a=16, b=1/1024, c=3/4, d=1/2, h=3/64, empty index set, X=eta^2+(13/6)eta is admissible: 0<ab<d<1, qd<c<1, and h<q^3; its divided difference is Y=(3/2)eta+13/6 in the shifted eta. Since the Laurent constant of eta is -3/2 and of eta^2 is 13/4, it vanishes. Independent exact Fraction arithmetic, using finite powers of the ordinary three-term recurrence rather than A19's symbolic simplification, gives the five stated energies and exactly A19's cubic I(z) (coefficient of z^3=1777545/16384). Its degree is exactly three. Five distinct physical energies force uniqueness among degree-at-most-four polynomials; no alternative quartic is possible. The new script also verifies every padded recurrence entry using (1) against finite path powers. When d=q, the boundary downward spatial coefficient is the identically zero rational continuation, not a spurious 0/0.

In fact for every ordinary qR system and every L>=2 choose

    X(eta)=eta^L - ([w^0]eta(w)^L/[w^0]eta(w)) eta,

where eta(w)=w^-1+d w-1-d and [w^0]eta=-(1+d) is nonzero. This is monic of degree L, has X(0)=0, and its Laurent constant is zero. For the empty index set every such X is admissible by the triangular invertible divided-difference map (4.8)-(4.10). Thus all L>=2 have degree-drop counterexamples, on every regular physical parameter domain, with the original degree equality unequivocally false on grids N>=2L. Section 4 gives every possible generic degree, not just one drop.

New cofinal formulas follow for every regular generic multi-index system directly from (1). For R as n tends to infinity, all E_{n+s}/n^2 tend to 1, so the numerator divided by n^(4L) tends to (2L)!c_L. The denominator is product_{s!=k}(k-s)(2n+k+s+h). Therefore

    r_{n,k}/n^(2L) -> (2L)! c_L /
       (2^(2L) (-1)^(L-k) (L+k)! (L-k)!),   -L<=k<=L.          (4)

Every shift is cofinally nonzero. These are formal rational-function asymptotics, not a claim about n outside a fixed finite physical Hilbert space.

For qR put y=q^n. As y tends to zero, y E_{n+s} -> q^-s and y^j M_j(E_n) -> X_j. The leading numerator in (1) is the linear functional on product_{s!=k}(w-q^-s) obtained by sending w^j to X_j=sum_nu xi_nu(q^nu)^j. Every mode except nu=-k is killed; the surviving factor exactly cancels the limiting denominator. Hence

    lim_{y -> 0} r_{n,k} = xi_{-k},   lim_{y -> infinity} r_{n,k}=xi_k.        (5)

The second equality follows from the reflection and h!=0. In particular every nonzero harmonic is a cofinally active shift; a zero harmonic does not imply the corresponding recurrence coefficient vanishes identically.

The numerator in (1) has degree <=4L in n for R; in qR multiplying by y^(2L) gives a polynomial of degree <=4L. The denominator is explicitly the product of node differences. Thus after excluding the finitely many denominator zeros, any 4L+1 distinct samples suffice to decide identically zero versus active for a generic rational coefficient, and any active coefficient is eventually nonzero. This is a much smaller exact activity-test bound for these two families than the general infinity-jet bound in the four-family dossier. By reflection active nonzero shifts occur in opposite pairs. If A is the positive active set, take only its nodes in the moment proof; their paired gap product yields a polynomial residual of degree <=2|A|. Conversely any monic closure on the generic infinite eigenbasis must vanish at every active gap on a cofinal set, hence in K(n) or K(y). Monic division by the paired active product in K[z][u], and injectivity z=E_n, show this product divides the closure polynomial. The minimum generic rational closure order is 2|A| (all 2L for R; generically 2L for qR whenever all Laurent modes occur). This is a generic/infinite statement; finite physical grids can have smaller closure orders.

## 4. Generic complete degree-drop classification for ordinary q-Racah (new)

Fix 0<q<1, N>=2L, a=q^-N, and ordinary qR (empty index set). For a nonempty Zariski-open dense subset of the physical parameter region in (b,c,d), the set of possible degrees of Q associated to admissible multipliers of exact degree L is exactly

    { L+1, L+2, ..., 2L }.                                           (6)

It meets the source strict-order region h<q^(2L-1). In particular every L>=2 has physical counterexamples with maximal generic drop L-1, and the drop can be any integer 0 through L-1. The proof is constructive by rational linear equations.

Let V_j be the j-dimensional space of polynomials X(eta) of degree <=j and X(0)=0. In the spectral-label recurrence, ordinary eta multiplication has up, level, down coefficients A(y), B(y), C(y) given in source Appendix A.2:

    A(y)= (1-ay)(1-by)(1-cy)(1-hy)/((1-h y^2)(1-h q y^2)),
    C(y)= d(1-hy/a)(1-hy/b)(1-hy/c)(1-y)/
             ((1-h y^2/q)(1-h y^2)),
    B(y)=-A(y)-C(y).

For a polynomial X, the rational diagonal r_X(y) is the sum of weighted closed paths in this tridiagonal matrix, or equivalently the diagonal coefficient of X(T_eta). Each path of length <=j uses coefficients evaluated at q^s y with |s|<=j. All are analytic at y=0 and their Taylor coefficients are rational in the parameters (positive physical b,c,d). The generic recurrence agrees with this finite path formula, and finite physical endpoints also agree by source continuation. Because Q(E(y))=D(E(y))r_X(y), D has degree exactly 2L and E(y) has a simple pole, every nonzero r_X satisfies

    deg Q = 2L - ord_{y=0} r_X(y).                                (7)

This uses the canonical paired product for degree L, and is exact, not asymptotic notation.

Define J_j: V_j -> K^j by the coefficients of y^0,...,y^(j-1) of r_X(y). We claim the determinants of J_L and J_{L-1} are nonzero rational functions of b,c,d for fixed q and a. For j=0 the determinant is 1. Consider the physical degeneration d=c=epsilon, b=epsilon^2/a, h=epsilon^2/q, with epsilon>0 small. All physical inequalities hold, including strict order for sufficiently small epsilon. Along this path h/b=a/q and h/c=epsilon/q are finite. At epsilon=0, the displayed rational functions and all finite Taylor jets extend continuously, with A(y)=1-ay, C(y)=0, B(y)=-1+ay. In a closed path no upward step can occur without a downward step. The diagonal of X(T_eta) is therefore exactly X(-1+ay) at this degenerate boundary. If its first j coefficients vanish, then X(eta) is divisible by (eta+1)^j; degree <=j and X(0)=0 imply X=0. Thus the boundary J_j is invertible. Continuity proves nonzero determinant for all sufficiently small positive epsilon, so both determinants are nonzero rational functions. Their nonzero loci are relatively open dense in the physical parameter domain (after clearing denominators the exceptional loci are proper algebraic subsets), and the same argument gives a nonempty part in the strict-order region.

On their common nonzero locus, no nonzero X in V_L has vanishing order >=L, by invertibility of J_L. For each m=0,...,L-1 choose jets with first m zero and the m-th nonzero, possible by invertibility of J_L. Moreover the one-dimensional space ker(first L-1 jets on V_L) intersects V_{L-1} only at zero, by invertibility of J_{L-1}. Its nonzero vector has exact degree L and order L-1. For m<L-1 add a scalar multiple of that vector to the chosen X to ensure exact degree L without changing the first m+1 jets. Thus every order m in the stated range occurs with degree L, and (7) proves (6). In rational parameter cases all linear equations are over Q, so rational multipliers suffice. Because N>=2L, the unique degree-at-most-2L polynomial satisfying the physical spectral evaluations has this exact degree. This removes any interpretation issue about formal continuation. No claim is made here about exceptional parameter loci or the generic rank for nonempty deletion sets.

A fully explicit maximal-drop L=3 witness is q=1/2, N=8, a=256, b=1/1081600, c=d=1/65, h=2/4225, and monic

    X(eta)=eta^3+(149638779392619/68645642722930) eta^2
                 +(5158714484646637/4461966776990450) eta.

Its Q has degree exactly four instead of six. The exact script constructs this and the whole degree range for each L=1,...,6.

## 5. Reproduction and formal scope

The accompanying experiments/qracah_jets_agent145.py uses only Python Fraction arithmetic. It reproduces A19's exact cubic I polynomial and every padded recurrence entry; generates rational jet matrices and verifies both determinant gates for L=1,...,6, constructs all 21 exact-degree examples, independently interpolates the finite residual using the source ordinary three-term recurrence and checks all 245 grid evaluations (including the independent A19 replay, 250 total). For L<=4 it checks the direct monic-dual formula against every padded recurrence coefficient, including both boundaries. The test is diagnostic; (1)-(7) are mathematical proofs uniform in L and parameters as specified.

The accompanying formal/RacahInterpolation145.lean kernel checks 18 printed declarations with only propext, Classical.choice, Quot.sound using Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true. In particular the dual moment-transfer, root filter, interpolation residual, distinct-node cardinal coefficient, mode extraction, monic normalization, total-degree transfer, one-sided diagonal power/polynomial, and boundary-jet injectivity algebra are proved over explicit abstract rings/fields. It does not import/formalize the special-function recurrence, continuity of the parameter determinants, or the full original statement. These bridges are proved above and in the reviewed A19 manuscript. No external publication/peer-review claim.

Disposition: ACCEPT exact A19 original. Request second nonauthor review and independent review of the new companion interpolation/asymptotic/degree classification. Count 2019 C1/C2 together once, independently of the 2016 four-family and 2018 dual-closure targets.
