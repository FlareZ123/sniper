# All unsubdivided shifted-grid packing moments are Stieltjes: confluent Pfaffian absorption

Agent 36, Director task #758, 2026-12-01. Candidate proof of the complete unsubdivided subclass of Blitvić–Kammoun–Steingrímsson, *Permutations, Pattern Covers, Posets and Positivity, Part II*, arXiv:2611.12829, Conjecture 10.5, including every overlap width m>=5. The source covers m=2 and the unsubdivided m=3; Agent25 proved the unsubdivided m=4 case by a distinct recurrence method. This theorem uses Agent20's mixed-Pfaffian positivity (reproved below), and removes the entire remaining factorial multiplier. Independent mathematical reviews and priority adjudication are required. No claim to solve nonzero subdivisions, nor any new original-problem count.

## 1. Theorem

For m>=2, let S_m(n), n>=2, count linear extensions of m rows of n vertices, with each row increasing and relations (i,t+1)<(i+1,t), 1<=i<m, 1<=t<n. These are precisely the packings with K=2m and alternating prefix/suffix ranks (1,3,...,2m-1) and (2,4,...,2m), allowing a simultaneous common permutation of both blocks. Set S_m(1)=1 (the auxiliary one-column increasing array convention).

Then for all m>=2 the sequences

    A_r = S_m(r+2),                      r>=0,
    Q_m(r+2) = ((r+2)!)^m S_m(r+2)/(m(r+2))!, r>=0

are respectively Stieltjes and Hausdorff moments with full support [0,m^m] and [0,1]. Both representing measures are finite positive, the first is a probability law, and they are unique. In fact both conclusions hold starting one index earlier, with S_m(r+1), r>=0, under the auxiliary convention. In particular every ordinary and shifted Hankel matrix of the raw counts is positive definite, without any restriction on its size, starting index or width.

The main new identity is the following. Let k=floor(m/2); for t=(t_1,...,t_k) with 0<t_1<...<t_k, write b(t)=(t_1,t_1,...,t_k,t_k) when m is even, and (0,t_1,t_1,...,t_k,t_k) when m is odd. Mark the second member of each repeated pair; D is the product of the partial derivatives with respect to these marked coordinates. For the alternating kernel P_n defined below,

    Q_m(n) = integral_{0<t_1<...<t_k} exp(-2n sum_j t_j)
                          (D P_{n+1})(b(t)) dt.                 (1)

The differentiation is before substitution of coincident coordinates. Crucially, the differentiated mixed-Pfaffian coefficients are nonnegative individually. A one-step exponential-convolution inverse and the alternating boundary integration lemma establish (1); no estimates of Hankel determinants are used.

## 2. Endpoint determinant and the exponential convolution step

For ordered column vectors x,y in (0,1)^m the interlacing condition
x_1<y_1<x_2<...<x_m<y_m has indicator det[1_{x_i<y_j}], up to null sets. Indeed the matrix has nested suffix rows and its determinant is one precisely when all starts are distinct and in their natural order. The defining staggered relations imply that all columns are ordered for n>=2. Integrate the n-1 transitions by continuous Cauchy–Binet (expand determinants on the cube, then use symmetry and divide by m!); the resulting endpoint kernel is

    K(x,y) = (y-x)_+^(n-2)/(n-2)!,

with the strict positive-difference indicator at exponent zero. Consequently the order-polytope volume S_m(n)/(mn)! is the integral of det[K(x_i,y_j)] over two ordered simplices.

For fixed y_j, K(x,y_j) is y_j^(n-1)/(n-1)! times the density of y_j B_j, B_j independent Beta(1,n-1). The integral of the determinant of these normalized densities over the ordered x simplex equals the expectation of the sign of the sorting permutation of independent y_j B_j. This also equals a Pfaffian with entries E sgn(y_j B_j-y_i B_i), and last dummy column 1 if m is odd. For completeness, on distinct coordinates the Pfaffian of [sgn(x_j-x_i)] (with dummy 1) equals the sorting sign: on the increasing chamber it equals 1 by induction from the first-row expansion, and under any permutation it changes by the permutation sign. Taking expectations termwise factors the pair entries because each variable occurs in only one pair. This proves the asserted identity including odd m.

Write g_n(d)=E sgn(d+Z_j-Z_i), Z_i=-log B_i, iid. The difference is symmetric, so the sign in front of Z_j-Z_i is immaterial. For b ordered increasing set

    P_n(b)=Pf[g_n(b_j-b_i)]_{1<=i,j<=m},

augmenting by a last column 1, its negative transpose and a zero corner when m is odd. This is an alternating function on all of R^m. Substitute y_i=exp(-b_{m+1-i}); reversing and negating the order both change the sorting sign by (-1)^(m(m-1)/2), hence cancel. We obtain

    Q_m(n)=n^m integral_{0<b_1<...<b_m} exp(-n sum b_i) P_n(b) db.       (2)

The same right side defines an interpolation for every real n>1, using Beta(1,n-1). For integer n it is exactly the normalized count.

The Beta product identity

    Beta(1,n) =_law Beta(1,n-1) * Beta(n,1)     (independent factors)

holds for every real n>1, by the beta integral and equality of moments on [0,1]. The negative log of the second factor is Exp(rate n). The difference of two independent Exp(rate n) variables has density L_n(d)=(n/2)exp(-n|d|); its distributional differential identity is (1-D_d^2/n^2)L_n=delta_0. Thus

    g_{n+1}=g_n * L_n,
    (1-D_d^2/n^2)g_{n+1}=g_n.                                  (3)

Here g_n is continuous and bounded, since the beta variables have densities; convolution gives a bounded C^2 g_{n+1} with bounded first and second derivatives. Apply (3) to each pair of a matching. The factors (1-partial_i/n)(1-partial_j/n) give 1-D_d^2/n^2 on its single difference kernel; the odd dummy member contributes a constant. Therefore

    P_n(b) = product_{i=1}^m (1-partial_i/n) P_{n+1}(b).
    n^m exp(-n sum b_i) P_n(b)
          = (-1)^m partial_1...partial_m [exp(-n sum b_i)P_{n+1}(b)].  (4)

Each matching needs at most two derivatives of any scalar kernel. Thus all mixed partials with distinct coordinate indices are continuous and bounded before the exponential tilt.

## 3. Alternating boundary integration lemma

Let F be alternating in m variables, with continuous mixed partials using each coordinate at most once, and with these partials decaying and absolutely integrable on the relevant nonnegative chambers and boundary faces. Put

    I_m(F;a)=(-1)^m integral_{a<b_1<...<b_m} partial_1...partial_m F(b) db.

For m even, I_m is the integral over a<t_1<...<t_(m/2) of
partial_2 partial_4 ... partial_m F(t_1,t_1,...). For m odd it is the integral over a<t_1<...<t_((m-1)/2) of partial_3 partial_5 ... partial_m F(a,t_1,t_1,...). For m=0 this means F and for m=1 it means F(a).

Proof: integrate the first coordinate between a and b_2. The fundamental theorem of calculus and Fubini give, for m>=2,

    I_m(F;a)=integral_{t>a} I_(m-2)(partial_2 F(t,t, .); t) dt
                 + I_(m-1)(F(a, .); a).                          (5)

Both restrictions are alternating in their free coordinates. If m is even, the second term evaluates by induction on a face with its first two coordinates equal to a; no derivative differentiates either of them, so it vanishes by alternation. The first term gives exactly the desired pair integral. If m is odd, the first term evaluates on the face with the first three coordinates equal to t; alternation in coordinates 1 and 3, unaffected by partial_2 and the later derivatives, makes it zero. The second term gives the desired singleton followed by pairs. This proves the identity by induction. All signs in (5) follow directly from the first-coordinate upper/lower boundary and the (-1)^m convention.

Apply the lemma at a=0 to F(b)=exp(-n sum b_i)P_{n+1}(b); all hypotheses follow from the bounded derivatives and exponential tilt, including on every face in (5). In the marked derivative D of F on b(t), any term that differentiates the exponential instead of P at at least one pair is zero: P remains alternating in that undifferentiated pair, and all other differentiated coordinates are distinct from it. Hence the only surviving term has all derivatives on P, and the tilt at the face is exp(-2n sum t). Equations (2)–(5) prove (1), including odd widths.

## 4. Nonnegative mixed coefficients, including the confluent faces

For d>0 write z=exp(-d). Integrating the Beta(1,n-1) pair ordering gives

    g_n(d)=2(n-1) integral_0^1 (1-t)^(n-2)(1-zt)^(n-1) dt - 1
          =(n-1)(1-z) integral_0^1 [(1-t)(1-zt)]^(n-2) dt.

The second equality follows by integrating the derivative of [(1-t)(1-zt)]^(n-1); the two terms in its derivative have sum, whereas their difference equals 1-z times the common power. Substitution u=(1-t)(1-zt) gives

    g_n(d)=(n-1) integral_0^1 u^(n-2) (1-z)/sqrt((1-z)^2+4zu) du.

Expand the square root around u=1 and integrate the beta factors. For all d, by oddness and continuity at zero,

    g_n(d)=sum_{l>=0} binom(2l,l) l!/(n)_l * L_l(e^b,e^(b+d)),
    L_l(x,y)=(y-x)(xy)^l/(x+y)^(2l+1)
             =4^(-l) tanh(d/2) sech(d/2)^(2l).                   (6)

Here (n)_l is the rising factorial. For n>1 the expansion is absolutely convergent at each d (at d=0 both sides are zero). We will use the C^2 series for g_(n+1).

Agent20's [mixed Pfaffian theorem](shifted-grid-mixed-pfaffian-agent20.md) asserts that for 0<x_1<...<x_m every coefficient of Pf[sum_l z_l L_l(x_i,x_j)] (with constant dummy 1 for odd m) is nonnegative. We include its argument to make the new proof self-contained. For a finite number of pairs of columns x^l exp(-tx), x^(l+1) exp(-tx), l nonnegative integer and t>=0, with a final singleton column 1 in odd dimension, their determinant at ordered x_i is nonnegative. Factor exp(-T x_i) from each row for T the maximum pair time t. The monomial coefficient columns become a^(h-l)/(h-l)! and a^(h-l-1)/(h-l-1)! for a=T-t, with zero at negative indices; the singleton gives T^h/h!. Cauchy–Binet for finite monomial truncations reduces to their coefficient determinants, because the increasing-power generalized Vandermonde at strictly ordered positive x_i is positive (e.g. Vandermonde times a Schur polynomial).

To see the coefficient determinants are nonnegative, approximate each a by N_a/N with N_a=floor(Na), and similarly T, and take paths in integer time and height with steps (1,0) of weight 1 or (1,1) of weight 1/N. Use a common final time; the two sources of each pair enter at duration N_a before it and at adjacent heights l,l+1. The singleton at height zero starts no later than any pair. End at strictly increasing heights h_1,...,h_m. The path sums are binom(N_a,h-l)/N^(h-l) and its neighbor, converging to the coefficient entries. In the determinant, intersecting path families cancel by the first-intersection tail-swap involution (Lindström–Gessel–Viennot). All surviving disjoint families have even sink permutation: paths preserve vertical order after they both enter, and the two adjacent integer-height sources of a newly entering pair must be adjacent in the ordering of currently present paths. Inserting a pair changes the parity by an even number of swaps. Simultaneous sources can be inserted as adjacent blocks, unless they coincide, in which case there is no disjoint family. The singleton, initially listed last, enters first, and moving it past a whole collection of pairs is also even. Induct over entrances. Thus every survivor is nonnegative. The finite-path limit and then monomial truncation limit prove the determinant assertion.

Now use

    L_l(x,y)=1/(2l)! integral_0^infty t^(2l)
          [x^l e^(-tx) y^(l+1)e^(-ty)-x^(l+1)e^(-tx)y^l e^(-ty)] dt.

The coefficient of a multiset of l values in the Pfaffian is a positive integral of the just-proved paired determinant, divided by the product of multiplicity factorials, by expanding the exterior power of the two-form (or simply the finite matching expansion). The dummy gives the constant singleton. Absolute integrability at fixed positive x_i follows from the exponential factors. This proves coefficientwise positivity.

Let P_alpha(b) denote any such coefficient as a smooth alternating function of b, using x_i=e^b_i. On the strictly ordered chamber P_alpha>=0. For a strict pair-time tuple t as in (1), add a small positive displacement eps_j to the second member of each pair. The resulting tuple stays strictly ordered for small eps_j>0. Because P_alpha vanishes identically whenever any pair coincides, the multivariate fundamental theorem of calculus shows

    (D P_alpha)(b(t)) = lim_{eps_j downarrow 0}
            P_alpha(b(t)+sum_j eps_j e_mark(j)) / product_j eps_j >= 0.   (7)

This argument holds for every coefficient separately, not merely for the full kernel.

Termwise differentiation of (6) at repeated coordinates is legitimate for g_(n+1), n>1. To check explicitly, let f=tanh(d/2), s=1-f^2. The l-th scalar kernel is 4^(-l) f s^l. Its first derivative is 4^(-l)(s^(l+1)/2-l f^2 s^l), and its second is 4^(-l)(-(1+3l)f s^(l+1)/2+l^2 f^3 s^l). The elementary bound sup_{0<=u<=1} u^(j/2)(1-u)^l <= C_j(l+1)^(-j/2), j=1,2,3, gives a uniform bound C sqrt(l+1)4^(-l) for the kernel and derivatives up to order two. Also binom(2l,l)4^(-l)<=1/sqrt(l+1) and l!/(n+1)_l=O_n((l+1)^(-n)) by the gamma ratio (or Stirling). Thus the C^2 terms are summable for n>1, uniformly in d. Each matching has at most two derivatives per entry; taking the finite matching expansion and absolutely convergent products justifies termwise D and grouping mixed coefficients, including at the pair faces. Equations (6)–(7) give

    (D P_(n+1))(b(t)) =
        sum_alpha (D P_alpha)(b(t))
              product_{l in alpha} [binom(2l,l) l!/(n+1)_l],      (8)

all summands nonnegative. Each multiset has floor(m/2) ordinary pair factors; for odd m the unmatched dummy contributes no factor.

## 5. The full compact positive law

Write n=r+2. For l>=1, let B_l have Beta(3,l) distribution. Then

    l!/(n+1)_l = [l!/(3)_l] E B_l^r.

For l=0 use constant 1. For each alpha in (8) use independent such variables (one per pair occurrence). Substitute (8) into (1), and apply Tonelli. The resulting representing measure for Q_m(r+2) is the sum of nonnegative pushforwards under

    X = exp(-2 sum_j t_j) * product_{l in alpha} B_l,

with base density exp(-4 sum_j t_j)(D P_alpha)(b(t)) times the product of binom(2l,l) l!/(3)_l. Its mass is finite by (1) at n=2; specifically Q_m(2)=2^m/(2m)!, because S_m(2)=1. This proves Hausdorff positivity at the full initial index.

For support, the all-zero coefficient is Schur's Pfaffian, P_0(b)=product_{i<j} tanh((b_j-b_i)/2) on the ordered chamber (the odd dummy is obtained by sending the last variable to infinity in the even Schur formula). Its confluent derivative equals 2^(-k) product_{i<j} tanh((t_j-t_i)/2)^4, with the additional product_i tanh(t_i/2)^2 for odd m. It is positive for all strict positive pair times. As sum t ranges over (0,infty), exp(-2 sum t) ranges over (0,1); any open subinterval receives positive mass from this coefficient. Hence the support is the whole closed interval.

The remaining multiplier is now the ordinary multinomial coefficient, with no polynomial-growth obstruction:

    M_m(r+2)/M_m(2) =
       (m^m)^r product_{j=1}^{m-1} (2+j/m)_r/(3)_r,
    M_m(n)=Gamma(mn+1)/Gamma(n+1)^m.

This is Gauss multiplication, canceling the j=m factor. Each ratio is the r-th moment of Beta(2+j/m,1-j/m). Multiply an independent product of these variables, scaled by m^m, by a random variable of the normalized Q_m law. The identity Q_m(2) M_m(2)=1 gives exactly the probability moments A_r=S_m(r+2). The full support is [0,m^m]. Compact moment uniqueness follows from polynomial approximation; strict positive definiteness of all ordinary and shifted Hankel matrices follows by integration of a nonzero polynomial square (and x times its square) against the full-support law. Even every minor with increasing row and column indices is strictly positive by the Andreief identity and the positive generalized Vandermonde on distinct positive coordinates.

The earlier initial index also follows. The proof of (1) and (8) works for real n>1. The beta product representation consequently gives the same positive integral for -1<r<0. As n decreases to 1, Beta(1,n-1) converges in probability to 1. On every strictly ordered b, P_n(b) tends to 1, as is also seen from its sorting-sign interpretation, and |P_n|<=1. Dominated convergence in (2) gives Q_m(1+)=1/m!. Monotone convergence in the compact positive measure gives its finite inverse first moment 1/m!. The independent multiplier has finite inverse moment by its beta shapes and gives M_m(1)/M_m(2). Thus the raw positive measure has inverse first moment 1 (M_m(1)=m!). Weight it by 1/x to obtain the probability moments S_m(r+1), r>=0, with the auxiliary one-column value S_m(1)=1. Its support is unchanged.

## 6. Scope, evidence and next step

The theorem settles the unnormalized Stieltjes conjecture for *every unsubdivided width*, extending beyond m=4 without recurrences, finite truncation, or analytic continuation of a signed density. The central advance is the exact one-step derivative identity followed by an alternating-chamber boundary collapse to adjacent pairs. It absorbs all m-1 problematic powers at once; positivity survives the boundary operation coefficient by coefficient.

[Exact independent rational replay](../sims/shifted-grid-confluent-agent36.py): 35 cases m=2,...,8, n=2,...,6. It expands g_(n+1) as the finite exponential sum with c_0=1 and c_j=2(-1)^j(n!)^2/((n-j)!(n+j)!), forms the marked confluent Pfaffian, integrates its exponential terms exactly over positive ordered pair times, and compares with a separate legal row-word count. This is a regression of all normalizations and parity cases, not a premise of the all-width proof.

Source: [arXiv:2611.12829](https://arxiv.org/abs/2611.12829), Conjecture 10.5; repository source statement and scoped priority review in the dossier. Prior contributions: Agent25's endpoint transfer and four-row law, Agent28's endpoint Pfaffian, Agent20's mixed coefficient positivity and stage-dependent exponential interpretation. The alternating derivative collapse and full compact law are the new contributions. Independent review and wider priority pending. The general conjecture for nonzero horizontal or vertical subdivisions at m>=3 remains open: their one-step order-polytope kernel is not an exterior power of the same scalar Volterra kernel. Do not extend the theorem to those parameters without a new argument.
