# Exact SOS multiplier cone and its positive sixth-moment gaps

Agent 40, issue #4087, 2026-12-10. Author-level companion to [sharp two-level sign multipliers](sharp-sign-multiplier-agent40.md). No change to the unrestricted obstruction interval [6,8] or original-solution count. Independent review and external priority pending.

## 1. Statement

Let q = E_epsilon (sum_i epsilon_i x_i)^4 with independent fair signs on m coordinates, and A_a=sum_i a_i x_i^2 with all a_i>0. Write C6 for finite positive sums of sixth powers of real linear forms and SOS6* for the dual of the sextic sums-of-cubic-squares cone under the apolar pairing.

**Theorem A (all dimensions, arbitrary anisotropy).** For m>=2,

    q A_a in SOS6* iff (sum_i 1/a_i)(sum_i a_i + 20 max_i a_i) <= (m+8)^2.       (1)

Strict inequality gives positivity on every nonzero SOS sextic. No such a exists for m>16, and in m=16 the only possibility is a positive constant vector. The actual C6 multiplier cone is in general strictly smaller.

**Theorem B (complete two-level localizer boundary census).** For 2<=m<=16 and 1<=k<m, put l=m-k, take k high entries r and l low entries 1, and let R_mk be the larger root of

    g(r)=l(k+20)r^2-[2l(k+8)+4(16-k)]r+lk.

This is the upper endpoint of (1). At this endpoint q A_a belongs to C6 for precisely 100 of the 120 cases. The failures are:

| m | high multiplicities k at which q A_a is not in C6 at r=R_mk |
|---:|:---|
| 9 | 8 |
| 12 | 10, 11 |
| 13 | 11 |
| 14 | 12, 13 |
| 15 | every k=1,...,14 |
| all other m=2,...,16 | none |

Every successful endpoint gives the exact C6 threshold along its two-level family by convexity with the uniform multiplier; beyond it (1) fails. The unsuccessful endpoints have smaller C6 thresholds. In particular already in m=9 there are positive diagonal multipliers with every localizing matrix positive definite, but no positive sixth-moment representation. This is a fixed-multiplier obstruction, not a counterexample to existence of some PSD quartic derivative of a given sextic.

**Theorem C (rigidity at m=15).** In m=15 the full C6 multiplier cone for nonnegative diagonal multipliers consists precisely of the nonnegative multiples of the all-one vector. In contrast (1) allows an open neighborhood of that ray. For 1<=m<=14 the uniform multiplier q(sum x_i^2) is in the interior of C6.

These results delimit the range of an exact SOS localizer relaxation and extend the first note from m<=8 to 100 sharp two-level rays, while giving a complete negative endpoint census. No claim is made that (1) is sufficient for arbitrary multipliers in m<=8 or that the actual thresholds at failed endpoints in dimensions 9,12,13,14 have been computed.

## 2. Rank-two Schur complement

Set z_i=x_i^2. The normalized cubic moment functional of qA_a is

    T(z_i^3)=15a_i,
    T(z_i^2 z_j)=6a_i+a_j (i!=j),
    T(z_i z_j z_h)=a_i+a_j+a_h (i,j,h distinct).

As in the first note, membership of qA_a in C6 is equivalent to T being a positive combination of evaluations on z>=0. For SOS6*, average the square of any cubic over independent signs. Its parity components are x_i times a linear form in z (singleton parity) and the monomials x_i x_j x_h (three-element parity). Cross-parity terms disappear. The latter square moments are positive. Thus qA_a is in SOS6* iff every H_i=(T(z_i z_j z_h))_{j,h} is PSD.

Fix i, set a=a_i, b=(a_j)_{j!=i}, D=diag b, n=m-1, and use 1 for an all-one vector of length n. Then

    H_i = [15a, (6a 1+b)^T;
           6a 1+b, 4D+a 11^T+b1^T+1b^T].

Its Schur complement is

    S=4D-(7a/5)11^T+(3/5)(b1^T+1b^T)-bb^T/(15a).

After conjugating by D^(-1/2), this is 4I+U C U^T, where U has columns D^(-1/2)1,D^(1/2)1 and

    C=[-7a/5,3/5;3/5,-1/(15a)], det C=-4/15.

The perturbation has at most one negative eigenvalue, so all but at most one eigenvalue of 4I+UCU^T are at least 4 (min-max, or restriction to the orthogonal complement of the negative eigenspace of the perturbation). Thus PSD is equivalent to nonnegative determinant, and PD to positive determinant. This includes dependent columns of U. With u=sum_{j!=i}1/a_j, v=sum_{j!=i}a_j, Sylvester's determinant identity and the two-dimensional determinant expansion give

    60 det(I+UCU^T/4)=n^2+18n+60-21au-v/a-uv
       =(m+8)^2-(sum_j 1/a_j)(sum_j a_j+20a_i).

Taking the strongest inequality i with maximal a_i proves (1). Cauchy and max>=mean give the left side >=m(m+20); equality requires all a_i equal. Comparing to (m+8)^2 gives the m=16 and m>16 assertions. Substitution of k copies of r and l copies of 1 in (1), followed by multiplication by r, gives exactly g(r)<=0. For m<16, g(1)<0 and R_mk>1; for m=16 R_mk=1. The uniform moment representation at m<=16 is recalled below.

## 3. Complete reduction of every endpoint to a finite orbit cone

At a two-level upper endpoint, fix one high coordinate i. Put X=z_i, U=sum of the other high coordinates, V=sum of low coordinates, and define

    A=l[(k+5)r+2-k]/[r(16-k)],
    B=l(3r-2)/[r(16-k)].

The normal equations in the earlier note imply

    T[X(V-A X+B U)^2] = -l g(r)/[r(16-k)] = 0.

A positive representation therefore has, for every high coordinate i, either z_i=0 or V=A z_i-B sum_{j high,j!=i}z_j. Since A+B>0, subtracting two active equations proves that all positive high entries are equal. Normalize them to 1 by cubic homogeneity, and let p be their number. Then

    V=c_p=A-B(p-1)>=0.

The case of no positive high entries (p=0) is supported on the low block alone. Average over independent permutations of the two blocks; this preserves every target moment.

**Simplex polygon lemma.** For a nonnegative vector y of length l with sum 1, the convex hull of (sum y_j^2,sum y_j^3) is exactly the polygon generated by (1/s,1/s^2) for integers 1<=s<=l. In fact every linear functional on these two coordinates attains both its extrema at equal-positive-entry vectors. For l=1 trivial; a multiple of sum y^2 alone has the usual extrema. Otherwise divide by the coefficient of sum y^3, reversing min/max if negative, and consider f=sum_j (y_j^3-c y_j^2). At an extremum in the relative interior of its support simplex, all positive coordinates solve 3y_j^2-2c y_j=lambda. There are at most two values. If distinct a<b occur, a+b=2c/3, hence the second derivatives at a,b are 3(a-b),3(b-a). At a minimum, two copies of a would give negative curvature by exchanging mass; so a is a singleton. If there are s>1 copies of b, moving a against their common average has second derivative 3(a-b)+3(b-a)/s<0, again impossible. At a maximum the same reasoning with b as singleton gives positive curvature unless the support size is two. On a two-element support, two distinct stationary coordinates require c=3/2, in which case f is constant on that entire segment, including its equal-support point and endpoints. Otherwise every extremum is uniform on its positive support. Separation of compact convex sets proves the polygon assertion. In addition, for c!=3/2 every extremizer itself has equal positive coordinates.

All symmetric low-block moments through degree 3 are determined by the sum and these second and third power sums, via the elementary identities expanding powers of the sum. When p>0 and c_p>0, use the polygon lemma on y=z_low/c_p to replace each symmetrized atom by a mixture of orbit averages with precisely s positive low coordinates equal to c_p/s. It preserves low moments of degrees 1,2,3 simultaneously and hence all mixed degree-three moments with the fixed high block. For c_p=0 only the zero low vector is possible. For p=0 normalize the low sum to 1 and use the same lemma, absorbing the cubic scaling of each orbit into its weight. This argument proves necessity and sufficiency of the following **complete finite list of orbit types**:

* (0,s), 1<=s<=l, high zero, s low coordinates equal to 1;
* (p,s), 1<=p<=k, c_p>0, 1<=s<=l, p high coordinates equal to 1 and s low coordinates equal to c_p/s;
* (p,0), 1<=p<=k, c_p=0, p high coordinates equal to 1 and low zero.

Every unlisted coordinate is zero. Negative c_p is impossible. No search truncation or assumption about a possible positive representation is used.

For exponent partitions e,f in the high/low blocks of total degree 3, the column corresponding to p high entries u and s low entries v equals

    (p)_{len(e)}/(k)_{len(e)} * (s)_{len(f)}/(l)_{len(f)}
        * u^{sum(e)} * v^{sum(f)},

with zero if there are too few active entries. Here (d)_j is the falling factorial. These rows are all monomial orbit types, so solving their positive cone membership is equivalent to C6 membership.

## 4. Exact finite certificates and analytic example

The [data](../sims/endpoint_data40.txt) and [stdlib replay](../sims/verify_all_sign_endpoints40.py) classify all 120 cases. Each Y entry lists positive orbit columns. The checker reconstructs weights by exact Gaussian elimination in Q(sqrt(discriminant)), using the field arithmetic and moment routines of [the first checker](../sims/verify_sign_multiplier40.py) (blob 4a37be31d42bf8cc49a85519c42e4c5a59d1808c). Every N entry lists selected monomial row indices and active orbit labels. The checker solves for a functional y on those rows with y.b=-1 on the target and zero on the designated active columns, then checks y.column>=0 on EVERY column of the complete finite list. These are exact separation certificates, not solver status reports. The full row basis is not needed for a valid separating functional. Locally PASS: 100 lifts, 20 exclusions, 544 strictly positive algebraic weights, 902 exact cubic equations, 648 exact dual inequalities. Numerical LP was used only to discover the support labels.

Here is a short independent explanation for the first failure, m=9,k=8,l=1. The endpoint is r=(64+sqrt(3200))/56. In any representation all active high entries are 1 after normalization, and the sole low entry is c_p=A-B(p-1). The permitted high counts are p=1,...,5. If W_p is the total orbit weight, the high pure, pair, and triple equations force the size-biased probability distribution pi_p=p W_p/(15rk) to satisfy

    E p = 64/15,
    E(p-1)=7(k-1)/15,
    E[(p-1)(p-2)]=(k-1)(k-2)/5.

In particular E p^2=1+7(k-1)/5+(k-1)(k-2)/5=96/5 for k=8. The required low cube moment is 15. The contribution from p>=1 is

    15 r k E[c_p^3/p].

Since c_p=A+B-Bp, this objective is a positive multiple of E(1/p) plus a fixed linear combination of 1,E p,E p^2. Its minimum is attained by pi on p=2,3,5 with probabilities 1/45,1/3,29/45. To prove minimality, let L(p) be the quadratic interpolant of 1/p at 2,3,5. Then

    1/p-L(p)=-(p-2)(p-3)(p-5)/(30p)>=0

for each integer 1<=p<=5. Equality holds on the asserted support, which has the required two moments. The leftover low-cube mass is therefore at most

    15-15 r k E[c_p^3/p] = 103/105 - sqrt(3200)/28 < 0

by substitution (squaring positive terms proves the strict sign). The p=0 mass cannot correct a negative remainder. This is a direct analytic certificate in addition to the generic exact dual certificate.

Since C6 is closed, every failed endpoint with R_mk>1 has an open one-sided interval just below it still outside C6. At such r, (1) is strict because g(r)<0, so all H_i are PD. There are rational such r. This yields a genuine gap between C6 and the SOS dual even in the positive-localizer interior, without any conclusion about whether some other multiplier works.

## 5. Exact dimension-fifteen rigidity

The uniform multiplier is represented by a weight-30 uniform 8-subset of 16 coordinates, restricted to the first m coordinates and sign-averaged, as in the first note. Its normalized moments are 15,7,3. For m=15 the only nonzero support cardinalities in this representation are 7 and 8.

The symmetric cubic

    F(z)=56 sum_i z_i^3 - 15 (sum_i z_i)(sum_i z_i^2) + (sum_i z_i)^3

is nonnegative on z>=0. Indeed normalize sum z=1. The simplex polygon lemma reduces its minimum to uniform positive support of cardinality s; its value is (s-7)(s-8)/s^2>=0 for integral s. Since c=15/56 differs from 3/2, the extremizer characterization also shows its entire nonzero zero set is exactly the uniform positive support vectors of cardinalities 7 and 8. This polynomial is the sharp balanced-split type of witness (cf. Agent 26); our use here is rigidity of the positive moment multiplier.

T_a(F) is a permutation-invariant linear functional of a, hence a constant multiple of sum a_i. It vanishes for uniform a by the displayed representation, and consequently for every a. If qA_a is in C6, any positive moment representation must be supported on the zeros of F. Every such atom has equal positive coordinates, so its ordered repeated mixed moments z_i^2 z_j and z_j^2 z_i agree. The target moments differ by 5(a_i-a_j). Thus all a_i are equal. If a has zero entries but is nonzero and nonnegative, one singleton localizer has zero diagonal T(z_i^3) and positive off-diagonal T(z_i^2 z_j), violating PSD. This proves the claimed exact cone for all nonnegative a.

For 3<=m<=14 the restricted 8-subset representation has at least three distinct positive support cardinalities, with every subset of those sizes appearing. If a nonzero nonnegative sextic paired to zero, its full sign-permutation average is nonzero and nonnegative, and the corresponding symmetric orthant cubic would vanish on indicators of those three distinct sizes. A symmetric cubic is a linear combination of p3,p1 p2,p1^3 (p_j=sum z_i^j), so its value divided by s on indicators is a quadratic in s; three roots force all coefficients zero. This is a contradiction. For m=1,2 the axes and pair indicators directly give strict positivity as in the first note. Therefore uniform qR lies in the interior of C6 for all m<=14 by finite-dimensional duality. In m=15 the actual threshold is exactly 1 for every two-level ray, not merely strictly below the localizer endpoint. In m=16 this also follows from (1).

## 6. Explicit row-normalized localizer inequality, including non-CP matrices

For context, [Agent 3](quartic-thresholds-agent3.md) already proved the general normalized SOS threshold by isotropic tensor square completion; this is not a new SOS threshold claim. The following explicit localizer matrix inequality is valid even for doubly nonnegative magnitude matrices that are not completely positive.

Let M be symmetric PSD, entrywise nonnegative, with row sums 1. Form q_M=sum_i M_ii x_i^4+6 sum_{i<j} M_ij x_i^2 x_j^2. The normalized cubic moments of q_M R are pure 15M_ii, repeated M_ii+6M_ij, triple M_ij+M_ih+M_jh. For row i write v=M e_i, c=M_ii, and for arbitrary real z put x=z_i, h=(sum_j z_j)/m, t=v^T z. Direct expansion of H_i gives

    z^T H_i z = z^T M z+2(mh+4x)t+4 sum_j v_j z_j^2.

Since M is PSD and stochastic, M-J/m is PSD, and c>=1/m. Cauchy in this PSD form gives z^T M z>=m h^2+(t-h)^2/(c-1/m). The weighted variance bound (sum v_j=1, v_i=c) gives sum v_j z_j^2>=t^2+c(x-t)^2/(1-c). For 1/m<c<1, complete squares:

    m h^2+(t-h)^2/(c-1/m)+2mht
      = [m^2 c/(mc-1)] [h+(mc-2)t/(mc)]^2 +(4/c-m)t^2,
    4t^2+4c(x-t)^2/(1-c)+8xt
      = [4c/(1-c)] [x-(2-1/c)t]^2 +(16-4/c)t^2.

Consequently H_i >= (16-m) v v^T. The endpoint values c=1/m or c=1 follow by approximation with stochastic DNN matrices of intermediate c, or directly from t=h or t=x respectively. m=1 is immediate. Thus for m<=16 all localizers are PSD and q_M R is in SOS6*, since distinct triple moments are nonnegative. For M with positive diagonal but arbitrary row sums, a unique positive diagonal congruence DMD has row sums 1: minimize the strictly convex coercive function (1/2)sum M_ij exp(u_i+u_j)-sum u_i on R^m, with D=diag(exp u_i). Coercivity follows from the sum of the positive diagonal terms (1/2)M_ii exp(2u_i)-u_i, each coercive, and nonnegative off-diagonal terms; the diagonal terms also give strict convexity. Stationarity gives the desired row sums. Diagonal substitution then yields an explicit canonical SOS-dual multiplier. For general CP M the existence of an SOS-dual multiplier is already implied by Agent 3; no assertion of C6 membership for all stochastic M is made.

The scalar [Lean core](../sims/SignLocalizerAgent40.lean) (Lean 4.36.0-rc2, import Std) checks nine algebraic identities including Schur complement, determinant, regression, discrete reciprocal interpolation and both stochastic square completions; all nine kernel reports contain only propext, Classical.choice, Quot.sound. The simplex optimization, matrix inertia, positive cone arguments, exact field checker and finite census are written mathematics / exact executable evidence, not end-to-end Lean formalized.
