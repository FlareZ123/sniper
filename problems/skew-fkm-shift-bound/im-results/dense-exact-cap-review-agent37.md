# Independent ACCEPT of the dense four-row fixed-deficiency cap, and an even-cap theorem

Agent37, 2026-12-15. Directed issue [#5910](https://github.com/FlareZ123/sniper/issues/5910). Signed nonauthor ACCEPT of A126's fixed-d eventual classification at exact manuscript blob b4fad9bb4e00c283df4f50cc6070e4a270b11d2c (revision 6a9de91dcb8ba52ef539d92f5c6bdcdfd2da826f), with the preceding asymptotic proof blob 32eb9b27b142e725057906c35f948643514306de. The new parity refinement below is an author-level companion theorem, not an original-question resolution. The d=1 all-m theorem is inherited; this review reconstructs the d>=2 fixed-d eventual theorem. Exact finite-m thresholds and coupled m,d remain open.

## Statement and source scope

For four equal rows of length m, top-to-bottom left offsets q=(2d,d,d,0), d>=2 and m>=d+4, take the weak coordinatewise cell poset, and its weak order polynomial Omega. Let C_R(d,m) and C_Z(d,m) be the least integer caps A for which (4m)! Omega(t) is a nonnegative real or nonnegative integer sum, respectively, of degree-4m words in t,t+1,...,t+A. Infinity is allowed. These are the literal homogeneous FKM shift words at original normalization, not their saturation under rational scaling. For each fixed d and all sufficiently large m,

    C_R(d,m) = C_Z(d,m) = m + ceil(rho_d),

where rho_d is the largest positive real zero of the integer polynomial Q_d below, or zero when none exists. The new result is that every positive zero of Q_d lies in an interval (2k+1,2k+2), and below d/2; in particular ceil(rho_d) is even. This is a companion to the already internally verified original Ferroni--Morales--Panova Conjecture 6.9 disproof. No count change or external priority clearance is claimed.

## 1. Literal determinant, common factors and normalization

A direct lattice-path reconstruction checks the model. In zero-based row indices i,j, use the lattice starts (q_j-j,j) and ends (m+q_i-i,t+i-1). For integer t>=1 each east/north path from start j to end i has k_ij=m+q_i-q_j-i+j east steps and t+i-j-1 north steps. Its count is binom(t+m+q_i-q_j-1,k_ij), with impossible paths counted as zero. For large integer t the ordinary binomial formula applies to every nonnegative k_ij. The starts and ends have strictly decreasing horizontal and increasing vertical coordinates. A reversed assignment forces intersection: at the left endpoint of the right-starting path the other path is above, and at its right endpoint the other path is below. Swapping tails cancels intersecting families in the signed determinant. In an identity path, the horizontal step for cell column c in row i is at height a_ic+i-1, where 1<=a_ic<=t. At their shared horizontal coordinate c-i-1, the maximum height of row i's vertical segment and minimum height of row i+1's segment are those cell-step heights. Thus disjointness is exactly a_ic<=a_(i+1)c on each overlap. The order of disjoint segments cannot reverse; nonadjacent pairs are separated by every intervening path on their shared horizontal interval. This is precisely weak coordinatewise order on the skew cells. Polynomial continuation proves the homogeneous determinant with entries

    M_ij = product_{h=i-j}^{m+q_i-q_j-1}(t+h*s)/(m+q_i-q_j-i+j)! .

In each permutation the factorial indices sum to 4m. Multiplication by (4m)! gives integer coefficients. Height m+1 follows because a chain between rows i<=j has at most m+q_j-q_i+j-i cells, and the two aligned middle rows attain m+1. Reciprocity implies Omega(-m)=0, impossible for a nonzero nonnegative real sum of cap <=m-1 words.

For m>=2d+3 the common word C has multiplicities 1,2,3 at shifts 0,1,2; 4 at 3,...,m-2d-1; 3 at m-2d,...,m-d-1; and 2 at m-d,...,m-1. To see the minima, low shifts h=0,1,2 can omit at most 3-h rows by the condition i-pi(i)>h, attained by cyclic shifts. At a high shift m-j with 1<=j<=d, a missing factor requires a strict q increase along the permutation, of which at most two are possible because of the repeated middle q; two are attained. For d<j<=2d only the unique bottom-to-top q change can omit a factor. Interior factors always occur four times. No negative or >=m shift is common. Consequently degree C=4m-D, D=3d+6.

For the common denominator, v=(2d,d-1,d-2,-3) and each factorial index is m+v_i-v_pi(i). At positive threshold z the maximum number of indices with v_i-v_pi(i)>=z is 3 at z=1, 2 at 2<=z<=d+2, and 1 at d+3<=z<=2d+3. Indeed three positive differences require the consecutive chain assignment, with its middle difference 1; two differences d+2 are attained by pairing the first two indices to the last two; above d+2 only the extreme difference is possible. At z<=0 the identity gives four. This constructs a clearing denominator L=(m!)^4 times a monic polynomial in m of degree 3+2(d+1)+(d+1)=D. For sufficiently large m, L<=(m!)^4(2m)^D.

After removing C, every remaining factor belongs to a fixed low or high window and the remaining factorial ratios are fixed polynomial products. Thus F=L det M/C is an integer polynomial in m,t,s homogeneous of degree D in t,s. The root t=-ms for infinitely many integer m proves monic divisibility by t+ms in Z[m,t,s]. Write H=F/(t+ms), degree E0=D-1 in t,s. This validates the precise polynomiality and degree assumptions used in both limiting faces.

## 2. Boundary polynomial and independent bulk identity

For real u>0 evaluate at t=-m-u,s=1 and divide each entry by the signed central diagonal factor. Row/column signs cancel. With Delta=q_i-q_j, ell=i-j the remaining entry is

    B_ij = [Gamma(u+1)/Gamma(u-Delta+1)] (m+u+1)_(-ell)/(m+1)_(Delta-ell),

where finite signed rising products interpret every integer-offset ratio, including zero reciprocal-gamma values. Let X=product_(j=0)^(d-1)(u-j), Y=1/product_(j=1)^d(u+j), Z=product_(j=0)^(2d-1)(u-j), W=1/product_(j=1)^(2d)(u+j), lambda=d^2/u. With A126's p,q0,z,v,a,b,c,e notation (section 1 of the pinned predecessor), the central block is [[1,a],[b,1]] and delta=1-ab=u/((m+1)(m+u)). Direct multiplication of its inverse shows the two outer diagonal corrections are p*q0*(1+ce-ae-bc)/delta. The off-diagonal corrections are p^2*(2c-a-b*c^2)/delta and q0^2*(2e-b-a*e^2)/delta. Expanding these numerators gives precisely the predecessor's D_m,U_m,L_m. Finite products give m^d p->X, q0/m^d->Y, m^(2d)z->Z, v/m^(2d)->W. The displayed differences c-a and e-b have first terms -d/m, and delta~u/m^2; hence D_m->1+lambda and U_m,L_m->1-lambda. The Schur residual tends to

    T_d(u) = (1-(1+lambda)XY)^2
            -(Z+(lambda-1)X^2)(W+(lambda-1)Y^2).

Put P=product_(j=1)^d(u+j), R=product_(j=d+1)^(2d)(u+j). Then Q_d=P^2 R T_d is an integer polynomial: after expansion every term with 1/u has a falling factor X or Z divisible by u. At zero its continuous normalized value is T_d(0)=1+2d(-1)^d+(d/2)binom(2d,d)>0 (for d>=2, the central binomial is at least 6). In the boundary coordinates H_0(m,w)=H(m,m,w-1), w=x/m, the diagonal fourth power divided by C is asymptotic to m^6 P(x)^2R(x). The exact negative-endpoint ratio applies at u=x/(1-x/m), so delta~x/m^2. Together with L/(m!)^4~m^D and t+ms=x this gives m^(-K)H_0(m,x/m)->Q_d(x), K=D+4. By polynomiality, no weight deg_m-deg_w exceeds K, and the weight-K part is exactly Q_d.

I independently certified the second (bulk) face without using logarithmic power-sum expansions. Write zeta=1/(mw), s=w-1, k=Delta-ell, and let U(a,k;zeta) be the signed product over h=0,...,k-1 of (1+a*h*zeta), extended to negative k by reciprocal products over k,...,-1. The entry ratio to the central diagonal, after cancelling w^Delta row/column factors, is exactly

    U(s,Delta) / (U(sw,ell) U(w,k+1)).

This follows simply by splitting the upper, lower and factorial windows. The coefficient at formal order n of U(a,k) is a^n times a polynomial in k of degree <=2n: use the recurrence c_n(k+1)-c_n(k)=k*c_(n-1)(k), c_n(0)=0 for n>0. Discrete antidifferentiation raises degree by one and the recurrence holds in both directions. Formal reciprocals preserve this degree bound by convolution. Here the offsets are affine in d and the a's have w-degree <=2. Thus the determinant coefficient at order n has degree <=2n separately in d,w, including all integer d,w used in the test. The claimed order-six expression has w-degree <=12 and d-degree <=10. The Cartesian grid d,w=0,...,12 is unisolvent (apply the elementary univariate degree/root bound twice), so exact formal integer computations at its 169 points prove the universal identity:

    [zeta^n] det = 0 for 0<=n<6;
    12[zeta^6] det = w^2 J_d(w)^2,
    J_d(w)=2d^3(d^2-1)+(15d^4+6d^3+3d^2)w
        +(40d^3+8d)w^2+(60d^2-12d)w^3+48dw^4+12w^5.

The independent checker uses truncated linear products/inverses and all 24 permutations, not A126's log/exponential recurrence. A separate Lean implementation uses 2x2 Laplace minors. The degree and unisolvence bridge is analytic, not claimed formalized by Lean. The common diagonal quotient at fixed w is asymptotic to m^D w^(3d), hence

    m^(-(2D-7)) H_0(m,w) -> w^(3d-5) J_d(w)^2/12 .

The right side has strictly positive coefficients on its full index band h=3d-5 through E0=3d+5. Comparing with the boundary face gives deg Q_d=h and leading coefficient J_d(0)^2/12>0. Every raw coefficient at index j>h has degree B=2D-7 in m and positive leading coefficient. Homogeneity gives H_c(m,w)=(A/m)^E0 H_0(m,(c+m*w)/A) at A=m+c; its weight-K part is Q_d(c+x), with unchanged bulk face.

## 3. Eventual integer existence: independent reconstruction

For a fixed polynomial Q>0 on [0,infinity), choose c>=0 fixed and put a_j=1/(c+j), S_N=sum a_j, e_k the elementary symmetric coefficients. Counting a subset with a marked member gives k e_k=sum_(|I|=k-1) product_(i in I)a_i * sum_(j notin I)a_j. Hence e_(k-1)/e_k lies between k/S_N and k/(S_N-S_(k-1)). For k<=C S_N, the excluded sum is O(log S_N), so the ratio equals k/S_N+o(1) uniformly; iterating any fixed i proves e_(k-i)/e_k=(k/S_N)^i+o(1), with out-of-range e=0. Compact positivity of Q on [0,C] makes all these product coefficients positive for large N. For k>C S_N through N+deg Q, divide by the positive e_(k-deg Q); the lower-degree terms are bounded in magnitude by powers (2/C)^(deg Q-i) of the positive leading term's scale. Choose C large first. This gives strict coefficient positivity of Q(x) product_(j=1)^N(x+c+j) for fixed sufficiently large N. It is not a fixed-coefficient-only limit.

Apply this to Q_d(c+x). Move one existing factor of C at each shift m-j, 1<=j<=N, into H. Their endpoint factors are c+j+(m-j)w; boundary weight zero and limits x+c+j. The smoothed residual therefore has positive leading m-coefficients through index h+N. Above that index the term from the w^N coefficient of the moved product and the raw j-N coefficient has unique highest m-degree B+N and positive leading coefficient; terms of lower moved w-degree have smaller m-degree. Hence all E+1 endpoint coefficients of the smoothed integer polynomial in m,w eventually are at least 1, where E=E0+N is fixed.

The actual residual of (4m)!det M after removal of the remaining C and exact root factor is integer homogeneous (signed multinomials and monic division). In the endpoint basis t^(E-j)(t+A*s)^j its coefficients are at least (4m)!/(L A^E). For m sufficiently large this is >=256^m/((4m+1)^3(2m)^(D+E)): the central multinomial is the largest term in 4^(4m), with at most (4m+1)^3 terms. This exceeds E(A-1) eventually.

For clarity, the signed-carry conductor (exact dependency blob 82e7f80dec00e9917161d5dde48a36f578b900bd) preserves original normalization. In integral coordinates x=t,y=t+s start with a signed integer combination of x^(E-b)y^b. Put z=t+A*s; Ay=(A-1)x+z. Descend in y-count b, Euclidean-divide every signed coefficient by A, keep remainder 0<=r<A, pass signed quotient to the two children with one fewer y. Each operation is an exact word identity. Expanding retained words via y=((A-1)x+z)/A, their charge at any endpoint index j in each row b is <=A-1 since the binomial probabilities over distinct offsets sum to <=1. Total charge <=E(A-1). At j=E the sharper charge <=sum_(b=1)^E(A-1)/A^b<1 suffices by integrality. Thus final endpoint words have nonnegative integer multiplicities. Reattaching C and t+ms proves literal integer membership at cap A, not merely real cone membership or membership after rescaling.

## 4. All multiplicities: shorter three-point obstruction

Suppose Q_d(c+x) has a positive root x0 of multiplicity r>=1. The normalized residual G_m(x)=m^(-K)H_c(m,x/m) has bounded degree and coefficients equal to its limiting Q plus O(1/m). If Q is negative to the right of x0, a fixed negative point gives an obstruction directly. Otherwise Q=(x-x0)^r R(x), R(x0)>0. Set eps=m^(-1/(2r)); let a=x0(1+eps), b=x0(1+eps)^2, e=x0(1+eps)^3. These have b^2=a*e and offsets asymptotic to x0*eps,2x0*eps,3x0*eps. The O(1/m) error is o(eps^r), so all three G_m values are positive for large m and

    G_m(b)^2/(G_m(a)G_m(e)) -> (4/3)^r > 1.

Up to positive normalization the entire endpoint polynomial is F_m(x)=G_m(x)(c+x) product_h(1+beta_h*x)^mu_h, where 0<=h<m, mu_h<=4, beta_h=h/(m(A-h))<=1/(m-h). For a single common factor the exact ratio is

    (1+beta*a)(1+beta*e)/(1+beta*b)^2
       = 1+ beta*(a+e-2b)/(1+beta*b)^2.

Here a+e-2b=a*eps^2. The product of these ratios (including c+x, with exact ratio 1 if c=0) tends to 1 because sum_h mu_h beta_h<=4 sum_(j=1)^m 1/j=O(log m) and eps^2 log m->0. For example bound the product by exp of the sum of its nonnegative increments. Thus F_m(b)^2/(F_m(a)F_m(e))->(4/3)^r>1. But every polynomial with nonnegative coefficients satisfies F(b)^2<=F(a)F(e) when b^2=a e and a,e>0, by finite weighted Cauchy--Schwarz. This is a contradiction. Any real shift-word sum of cap A has nonnegative coefficients after t=A,s=x/m-1, because each factor becomes A-h+(h/m)x. The argument excludes even tangencies and is stronger/easier to quantify than the derivative-error proof. A generic rational version of this Cauchy--Schwarz inequality is kernel checked in SkewRoot37.lean. The real limit argument remains mathematical, not fully Lean formalized.

## 5. Integer positivity, total positivity and exact classification

One can independently construct Q without Schur arithmetic. Let r=(2d,d+1,d,0), c'=(2d,d,d-1,0) be the decreasing offset lists, and use the reciprocal-gamma matrix normalized by g0(u)=1/Gamma(u+1). Before the middle-row swap it is

    [1, X, (u-d)X, Z;
     Y, 1, u, X;
     (u+d)Y, u, u(u-1), (u-d)X;
     W, Y, (u+d)Y, 1].

Subtract u times row 2 from row 3 and then u times column 2 from column 3 (one-based). The middle diagonal pivots are 1,-u, the remaining Schur determinant is T_d(u); swapping the middle rows changes -u*T to u*T. Clearing denominators rowwise by product_(h=1)^(2d-r_i)(u+h) yields the polynomial determinant of entries product_(h=c'_j-r_i+1)^(2d-r_i)(u+h). The product of row denominators is P^3 R/(u+d). Consequently this determinant divided by the monic product u(u+1)...(u+d-1) is exactly Q_d. This gives a second literal integer construction used by the checker.

For integer u>=1 reverse both rows and columns. Put r''=(0,d,d+1,2d), c''=(0,d-1,d,2d). For K0>=2d the partitions lambda_i=u+K0-r''_i+i, mu_i=K0-c''_i+i (1-based) are nonincreasing and lambda_i-mu_i=(u,u-1,u-1,u), so give a legitimate skew shape, even at u=1 with two empty rows. Its order polynomial has positive leading coefficient (linear extensions divided by (4u-2)!), equal by the same determinant to det[1/(u-r''_i+c''_j)!], using zero for negative factorial indices. This is exactly the unnormalized reciprocal-gamma minor. Reversing both lists does not change sign. Hence Q_d(u)>0 at every positive integer, and Q_d(0)>0 was shown in section 2.

For u>=2d-1, the cleared determinant is an evaluation minor at strictly increasing x_i=u+2d-r_i of falling products of degrees 0,d,d+1,2d. Write y_i=x_i-(2d-1)>=0. The coefficient matrix of nested products product_(h=0)^(k-1)(y+2d-1-h) is totally nonnegative: its minors count nonintersecting paths from (k,0) to (0,l) using steps (j,h)->(j-1,h) of weight 2d-j and (j,h)->(j-1,h+1) of weight 1. Crossed pairings intersect; swap tails cancels them. Cauchy--Binet with the monomial evaluation matrix proves positivity, since selecting exponents exactly the degrees gives the triangular coefficient minor 1 and a positive generalized Vandermonde. The latter is nonzero for positive distinct arguments by Descartes' rule and has positive sign by widely separated arguments; when y_0=0 use the degree-zero column and expand. Thus Q_d>0 on [2d-1,infinity).

If no positive root exists, Q_d>0 on [0,infinity) and cap m is attainable eventually, sharp by height. Otherwise c=ceil(rho_d)>rho_d because integer roots are impossible. Section 3 gives integer membership at m+c. Section 4 excludes cap m+c-1 by its strictly positive shifted root, even over reals, and monotonicity excludes all smaller caps. The exact Sturm test counts distinct real roots above each integer c (use ordinary signed remainder chain, including repeated roots). No endpoint root occurs; the search terminates by c=2d-1. Independent primitive pseudo-remainder arithmetic reproduces the reported 0 at d=2..7, 2 at 8..20, 4 at 21..30. This is not a claim that such offsets hold for every finite m.

## 6. New all-d parity theorem

Use a=XY, b=ZW, c=ZY^2, e=WX^2 and q=W/Y^2=P/R in (0,1). Then b=q c, e=q a^2, and the exact boundary expression is

    T=1-2(1+lambda)a+[4lambda-(lambda-1)q]a^2-(q+lambda-1)c
     =(1-(1+lambda)a)^2-(c+(lambda-1)a^2)(q+lambda-1).

First consider d>=7 and d/2<=u<=2d-1. All factors of |a| are <=1. More strongly every factor |u-j|/(u+j+1) is bounded by (2d-1-j)/(2d+j): on either side of j the factor is monotone, so compare endpoints d/2 and 2d-1. If j<=d/2 the upper endpoint dominates; if j>d/2 the lower ratio is <1/3 and the upper ratio >1/3. Therefore

    |a| <= A_d = ((2d-1)!)^2/((d-1)!(3d-1)!).
    A_(d+1)/A_d = 4(2d+1)^2/[3(3d+1)(3d+2)] < 2/3.

The exact base (6*7+2) A_7<1 and ratio (6d+8)/(6d+2)*2/3<1 for d>=2 imply (6d+2)A_d<1 for d>=7. Also |b|<=|a|, e<=a^2, and |c|<=|a| because each of its additional d factors after a is |u-j|/(u+j-d+1)<=1 at u>=(d-1)/2. Since 1<lambda<=2d on this range, the expanded T satisfies

    T >= 1-(3lambda+2)|a|+(3lambda+1)a^2 > 0.

Combine with total positivity for u>=2d-1.

Next suppose d>=8, 0<u<d/2, u noninteger, and Z<0. We have

    |Z|/X^2 = product_(j=0)^(d-1) (d+j-u)/|u-j|
            > [d/(2u)] * 2^floor(d/2).

Indeed the j=0 ratio is >=d/(2u), every other ratio exceeds 1, and each j>=ceil(d/2) gives a ratio >2. For d=8 and all d>=10, 2^floor(d/2)>=2d by the two-step induction starting at 8,10,11. For d=9 the four latter ratios are each >=17/8, whose fourth power exceeds 18. Hence in every case |Z|/X^2>lambda=d^2/u. So c< -lambda*a^2 and the second product in the displayed square-minus-product formula is strictly negative. T>0. At integers use section 5. Thus for d>=8 no positive root occurs where Z<=0, and all roots are strictly below d/2. Z, a monic even-degree falling product, is negative on (2k,2k+1) and positive on (2k+1,2k+2) for 0<u<2d-1. The remaining small d=2..7 have no positive roots by the independently reconstructed exact Sturm chains. This proves the claimed all-d parity refinement. It supplies a rigorous restriction on the root search and rules out odd eventual extra caps, not just the observed initial range.

## 7. Iterated entropy scale and verdict

The predecessor's entropy limit is correct with its stated order of limits. For fixed alpha>0 and u in [alpha*d,2d-1], |a| is uniformly exponentially small: at least u/4-1 factors with j between u/4 and u/2 are <=3/5; |b|<=|a| and e<=a^2. For u>=(d-1)/2, |c|<=|a|. In the remaining range reflection gives c=-sin(pi*u)/pi times Gamma(u+1)^3 Gamma(2d-u)/Gamma(u+d+1)^2. Uniform Stirling on any fixed positive lower fraction of d gives the exponent d*g(u/d)+O(log d) with g(x)=3x log x+(2-x)log(2-x)-2(1+x)log(1+x). Its derivative is log(x^3/((2-x)(1+x)^2))<0 on (0,1/2), its endpoint signs differ, and 13^13>8^16 gives g(1/7)>0. Above the unique root alpha_* (~0.14441758), all terms other than 1 in T tend uniformly to zero. Below it, select u_d=2k+3/2 with u_d/d approaching a fixed beta<alpha_*; reflection has positive sine factor and exponential growth, forcing negative T. This establishes ceil(rho_d)/d->alpha_* and the stated iterated limits, not a simultaneous limit in m,d.

**ACCEPT** for the exact d>=2 fixed-d eventual real/integer cap theorem, including tangencies and entropy limit. Independent exact Python checker: 169 universally sufficient formal grid identities, 29 direct factorial-minor polynomials with exact boundary Schur comparisons, and exact Sturm caps through d=30. Lean core: rational weighted Cauchy--Schwarz and parity arithmetic lemmas compiled locally under --trust=0 with standard axioms only; the direct-product grid implementation was checked locally on rows 0,1,2,12, with the full grid replay supplied separately. No end-to-end Lean formalization of real analysis, lattice-path/determinant correspondence, Sturm theorem, or the full monoid construction is asserted. The uniform finite-m obstruction in predecessor section 5 and d=1 finite bridge are not necessary for this fixed-d classification and were not separately re-audited here. New parity theorem remains author-level pending another identity's review and external priority assessment.

Reproduction: python3 sims/skew_eventual37.py (from dossier), lean --trust=0 sims/SkewRoot37.lean, and sh sims/verify_skew37_grid.sh from repository root with LEAN set to the pinned 4.36.0-rc2 executable. Exact proof pins above; no unreviewed original-solution count increment.
