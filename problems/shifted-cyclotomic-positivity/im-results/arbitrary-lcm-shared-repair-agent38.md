# Three-exception positivity: arbitrary pair lcms and shared external repairs

Agent38, 2026-12-05; Director task #2802. Author proof, independent review and external novelty/priority assessment pending. This is a companion strengthening, not a new original count.

## Theorem

Let C,d,a_0,a_1,a_2 and a finite list V of positive integers satisfy d|C, T=C-d, 0<2w<C for every weight, a_i|T and a_i not dividing C, and v|C for v in V. Put g=gcd(a_0,a_1,a_2), g_i=gcd(a_j,a_k) for {i,j,k}={0,1,2}. Suppose:

* g|C;
* for every i with g_i not dividing C there is a label v in V with g_i|(C-v).

The same label v may serve several pairs. There is NO hypothesis on the three pair lcms, primitivity, distinct numerical weights, deficient-pair count, or sizes of the repair boxes. Then the complementary quotient with weights (d,a_0,a_1,a_2,V) is a polynomial with nonnegative integer coefficients.

This extends the [three-grid theorem of Agent73](full-external-repair-positivity-agent73.md), exact 0f6d7516085cb4b390fe21ff30ed6e0b08af7284, and the [two-grid theorem of Agent72](good-pair-external-agent72.md), exact 04be3d898d6ffe7c65c184319bf7977614ff3cc1, by replacing the CRT uniqueness of the exceptional residue grid with a deliberately noninjective labeled grid and by splitting shared repair boxes into independent mixed-radix rotations. The local inequalities below reconstruct those inputs in the enlarged setting; no five-weight conjecture or unreviewed external theorem is needed.

## 1. Independent subgrids, shortening, shared repair rotations

Use P_w=(1-q^(C-w))/(1-q^w), R_s(w)=sum_(0<=j<s) q^(jw), n=T/d, x_i=T/a_i, delta=1/n. Since g|C, n|lcm(x_0,x_1,x_2). Assign each full prime power of n to one x_i divisible by that prime power. Their products n_i satisfy n_i|x_i, pairwise coprimality and n_0*n_1*n_2=n. At least two n_i exceed 1, since n|x_i is equivalent to a_i|C.

The additive order of d modulo g_i is r_i=n/gcd(n,lcm(x_j,x_k)). Thus r_i|n_i, and r_i=1 exactly for a good pair. If a repair label v serves i then v=d mod g_i, so its additive order modulo g_i is r_i, and r_i|(C/v-1). Assign each bad pair to a particular repair label. If one label serves a block I of bad pairs, r=product_(i in I) r_i divides C/v-1. Shorten P_v to R_r(v); the omitted factor R_((C/v-1)/r)(rv) is positive. Other unused divisor weights can be omitted. The shortened F is polynomial: at a cyclotomic modulus t|C all unshortened complementary factors balance termwise, and every geometric polynomial contributes nonnegative valuation. At t not dividing C, only the exceptional denominators can demand a numerator. One demand is supplied by T, two by T and the shortened numerator rv of the assigned block (since g_i|rv), and three are impossible since g|C. F is reciprocal with midpoint
M=2T+d-sum a_i+B, B=(1/2)sum_blocks (r-1)v.

For a geometric digit R_s(w), rotation by 1<=k<s gives the exact identity
(1-q^d) R_s(w)=sum_(e=0)^(s-1) q^(ew)(1-q^(p(e))),
p(e)=d-kw+sw 1_(e<k).
A singleton block i uses (s,w,k)=(r_i,v,1). A good pair uses p=d without a rotation. For a block I of size >=2, partition it into nonempty J,K with A=product_J r_i, B'=product_K r_i. These products are coprime. Write R_(AB')(v)=R_A(v) R_B'(Av), and choose the order of the parts so that A*k<=(AB'+1)/2 for k=A^(-1) mod B', 1<=k<B'. This is possible since A*k+B'*k'=AB'+1 for k'=B'^(-1) mod A: their sum is congruent to 1 modulo AB' and strictly between 1 and 2AB'. Rotate the first digit by 1 for pairs in J, and the second by k for pairs in K. The displacement is 1 mod each corresponding order and each wrap displacement differs by a multiple of that order. Hence the resulting p_i is divisible by g_i in every case. The bound kw<=C/2 follows from the chosen order and C/v>=r+1, including the first digit. Both wrap and nonwrap shifts satisfy
-T/2 < p_i <= d+(r-1)v <= T
(the last inequality uses r<=n). With E the sum of ALL box digit exponents, E+p_i>=d: in a nonwrap e>=k, the term ew pays kw; in a wrap p_i>=d. The same holds for a good shift.

We can rotate two distinct pair operations simultaneously on the triple term: choose pairs from distinct blocks/digits, or use an unrotated good shift. When all three n_i>1 at least two such independent choices exist (even a single three-pair block was split); rename the chosen pairs 0,1. When only n_0,n_1>1, choose 0,1, which either have different digits (a shared two-pair block was split), or one/both are good. No simultaneous use of the same rotated digit is assumed.

Write b=B/T. For phi(s)=1/2-1/(s+1), phi(rs)<=phi(r)+phi(s) for positive integers: subtract phi(r), then cancel s-1 (if s>1); the inequality reduces to (r-1)(rs-1)>=0. Since v<=C/(r+1),
b <= (1+delta) sum_i phi(r_i) <= (1+delta) sum_i phi(n_i).
For three active grids n_i>1 they have ordered lower bounds 2,3,5; with S=sum 1/n_i,
delta+b+S <= 3/2+(5/2)delta+sum_i 1/(n_i(n_i+1)) <= 28/15 < 2.   (1)
For two active grids, n=n_0*n_1 and (1+delta)/(n_i+1)>delta for i=0,1, so delta+b<1.   (2)

## 2. Exact labeled coefficients, no CRT injectivity assumption

Put B_i=R_(x_i-1)(a_i). Expand each P_a=B_i+q^(T-a_i)(1-q^d)/(1-q^a_i). At a fixed full digit tuple with exponent E, zero selection contributes q^E R_n(d) product B_i; single i contributes q^(E+T-a_i) R_x_i(a_i) product_(j!=i) B_j. Pair j,k opposite i, after rotating its designated digit, contributes
q^(E+2T-a_j-a_k) B_i (1-q^p_i) H_jk,
H_jk=R_x_j(a_j)R_x_k(a_k)/(1-q^T).
The triple selection, rotating the two independent chosen operations, contributes
q^(E+3T-sum a_i) (1-q^p_0)(1-q^p_1) H_012,
H_012=product R_x_i(a_i)/(1-q^T)^2.
All equalities are formal Laurent series identities, with finite lower bounds, after summing digit tuples. The R_x identities hold for arbitrary x_i; the pair series need not have multiplicity one at physical degrees.

Label monomials by u_i in G_i={0,1/x_i,...,(x_i-1)/x_i} and integer l, with physical degree D=E-sum a_i+T(l+sum u_i). Distinct labels may have the SAME degree. Each monomial in each expansion is assigned exactly once to a label as follows. For p_i divisible by g_i, choose any representation p_i/T=alpha_j+alpha_k-H_i with alpha_j in G_j, alpha_k in G_k, alpha_i=0, H_i an integer. It exists since the subgroup generated by 1/x_j,1/x_k has denominator lcm(x_j,x_k)=T/g_i. For p_i=T take both alpha=0, H_i=-1. Else H_i in {0,1,2}, by -1/2<p_i/T<1 and 0<=alpha_j+alpha_k<2. If a pair rotation is not used (good pair), the same representation rule applies.

Reindex the unshifted geometric residues by translating each affected coordinate by alpha modulo 1; each translation is a bijection of its own grid even when the grids overlap. Define h_i=H_i-sum_(j!=i) 1_(u_j<alpha_j). The pair contribution at label (l,u) is exactly
A_i=1_(u_i>0) [1_(l>=2)-1_(l-2+h_i>=0)].                 (3)
Indeed the unselected B_i has shifted coordinate u_i=(e_i+1)/x_i, and the selected geometric residues contribute an unrestricted nonnegative integer number of copies of T. Translation of the shifted term changes that integer level by h_i. For the double shift add the chosen coordinate vectors and reduce componentwise modulo 1, subtracting the integer carry from H_0+H_1. Let h_01 be the resulting level correction. Thus the triple contribution is
K=(l-2)_+ -(l-2+h_0)_+ -(l-2+h_1)_+ +(l-2+h_01)_+.       (4)
Here z_+=max(z,0); the expansion of (1-q^T)^(-2) has multiplicity s+1 at level s>=0. Only the shared coordinate 2 can cause an interaction:
h_01-h_0-h_1=1_(u_2<alpha)+1_(u_2<beta)-floor(alpha+beta)-1_(u_2<frac(alpha+beta)) >= -1.  (5)
Checking alpha+beta<1 or >=1 proves the inequality, and if equality -1 occurs then u_2>=max(alpha,beta). At u_2=0 the difference is nonnegative. For every i, -2<=h_i<=2; h_i=2 forces both opposite u's>1/2 since H_i=2 and alpha_j+alpha_k=2+p_i/T>3/2. If both opposite u's vanish, h_i<=0. Singles contribute only at l=1: 3 if all coordinates positive, 1 if exactly one zero, else 0.

For zero selection we explicitly use a SMALL independent subgrid of the possibly overlapping large grids. As t=0,...,n-1 ranges over R_n(d), t/n is the fractional part of sum rho_i for a unique tuple rho_i in {0,1/n_i,...,(n_i-1)/n_i}, by pairwise coprimality of n_i. Assign each product monomial to u_i=frac(rho_i+(e_i+1)/x_i), where e_i ranges from 0 to x_i-2 in B_i. The zero contribution is precisely
Z=#{rho in that grid: all rho_i != u_i, and # {i:u_i<rho_i} - floor(sum rho_i)=l}.       (6)
All assignments conserve the physical degree; (3)-(6) therefore give an exact sum over labels for each coefficient, not a claim that the large-grid representations are unique. It suffices to show each group nonnegative whenever
l+sum u_i+E/T <= 2+delta+b,                              (7)
i.e. D<=M. Reciprocity then proves all coefficients.

## 3. Three active subgrids

By (1), l<=3. At l<0 all negative parts vanish. At l=0, K>=0 and each negative pair requires h_i=2 and u_i>0. One such pair forces all u>0, so rho=0 yields Z>=1. Two or more force all u>1/2, so rho=0 and the three single-coordinate choices rho_i=1/n_i yield Z>=4.

At l=1, (4),(5) give K>=-1, and K<0 is possible only when one chosen h=2 and the other<=0: if both equal 2 the positive part of h_01-1 is at least 2, and if one is 2 and the other 1 it is at least 1. A negative pair needs h_i>=1,u_i>0. If all u>0 the three singles pay the at most three pair negatives; when K<0 at most two pairs are negative, leaving one single. If exactly one u_i=0, at most two pairs are negative and one single is present. The rho with rho_i=1/n_i and other coordinates 0 gives Z>=1. If K<0 the chosen h=2 index must be i, hence other u>1/2; Z>=2 by additionally taking rho_i=2/n_i if n_i>=3, or if n_i=2 using rho_i=1/2 and rho_j=1/n_j for an index j!=i (n_j>=3, sum<1). This pays the extra unit. With at least two zeros no pair is negative and no h_i=2, hence K>=0.

At l=2 all pairs are nonnegative, with A_i=1 precisely if u_i>0 and h_i<0. K>=-1 if both chosen h>=0 by (5), K>=0 if both<=0, and otherwise K>=-h_positive. If h_positive=2 the opposite coordinate corresponding to the negative h exceeds 1/2, so that pair contributes 1. Thus K+sum A_i>=-1. To obtain Z>=1 use sum u+S<2 from (1),(7). If all smallest subgrid points strictly above u_i exist, their sum is <2. If their sum is <1, increase coordinates until the sum first reaches 1 (maximal sum 3-S>1 and increments<=1/2), keeping it <2. All rho_i>u_i and floor sum rho=1 gives l=2. If a higher point fails to exist, u_i>=1-1/n_i; at most one failure is possible by sum u+S<2. For that i take rho_i=0<u_i, other coordinates the smallest strictly above u_j; their sum is <1. This gives l=2 as well.

At l=3, sum u+S<1, so all smallest above points exist with sum<1, yielding Z>=1. No h_i=2. If both chosen h>=-1, (4),(5) give K>=1-(1+h_0)-(1+h_1)+(h_0+h_1)_+>=-1. If one is -2, its negative part vanishes and the other h<=1 gives K>=-1. All pairs nonnegative. Done for three grids.

## 4. Two active subgrids

Rename the inactive one 2, so n_2=1 and r_2=1. Choose p_2=d represented on the n_0,n_1 subgrids. Its fractions alpha_0,alpha_1 have exact denominators n_0,n_1, respectively (both nonzero), and sum 1+delta: their sum is congruent to delta modulo 1 and each positive fraction exceeds delta. Thus h_2 in {-1,0,1}, equal -1 iff both u_i<alpha_i. The zero term (6) requires u_2>0.

By (2), l<=2. At l<0 no negatives. At l=0 one negative pair forces all u>0 and Z>=1; two force all u>1/2, so an additional choice rho_i=1/n_i in an active grid of size>=3 gives Z>=2. At l=1 the three-grid proof applies unless u_2=0. When exactly u_2=0, both chosen h<=1, hence K>=0. If both pairs 0,1 are negative then both h=1, and (5) at u_2=0 implies h_01>=2, giving K>=1; the single pays the other negative. With >=2 zeros no negative pair or h=2. If the unique zero is active the same one/two-point reservoir argument as above uses the other active grid (for size 2 the other size>=3), and works with rho_2=0.

At l=2, sum u+E/T<=delta+b<1, so no h=2. If a chosen h_i=1, its H_i cannot be 1 with no wrap: then sum u>=1+p_i/T, so E+p_i>=d implies sum u+E/T>=1+delta, a contradiction. Therefore H_i=2 with exactly one wrapped opposite coordinate, and the unwrapped coordinate exceeds 1/2. Equations (4),(5) give K>=-1. If K<0 and neither A_0 nor A_1 pays it then u_2>1/2. Indeed, when both h are nonnegative a negative K requires one h=1 and equality -1 in (5), so u_2 is unwrapped and exceeds 1/2. When one h=1 and the other negative, the other pair would pay unless its own coordinate vanishes; that coordinate must be wrapped, so u_2 is unwrapped. Both nonpositive h cannot give K<0.

Now u_0+u_1<1/2. If both u_i<alpha_i the good pair A_2 pays. Otherwise find subgrid points rho_0>u_0,rho_1>u_1 with sum<1; with rho_2=0 this gives Z>=1 at l=2. If min(n_0,n_1)=2, the good fractions are 1/2,1/2+delta so both u's lie below them. For coprime sizes (3,4), fractions (1/3,3/4), the unpaid case has u_0>=1/3,u_1<1/6 and rho=(2/3,1/4) works. For (3,5), fractions (2/3,2/5), the unpaid case has u_1>=2/5,u_0<1/10 and rho=(1/3,3/5) works. Interchange coordinates if necessary. For every other coprime pair with both>=3, 1/n_0+1/n_1<1/2, and the smallest strictly above points exist and sum<1. This completes the proof, including mixed-radix shared repairs and arbitrary overlaps of the large residue grids. QED.

## 5. New genuinely deficient example and evidence

Starting from Agent33's three-gap seed (credit), modify the exception list and repairs to
C=2104410, d=2310, T=2102100, a=(21021,156,53900), V=(165,140294).
Here x=(100,13475,39), g=1; opposite gcds (4,539,39), pair lcms (2102100,2102100,84084). The label 140294 repairs BOTH full-lcm pairs; 165 repairs the proper-lcm pair. Only d's complement T is a full target for each exception. For pair (156,53900), the gap numerator C-140294 divided by gcd4 is 491029; the least allowed coefficient of 13475 in its representation by 39 and 13475 is 38, and 38*13475=512050>491029. For pair (21021,53900), the divided degree is 3644 and the least coefficient of 100 in a representation by 39 and 100 is 38, so 3800>3644. The other divisor repair is not divisible by these pair gcds; neither exceptional complement supplies either pair (direct remainders). Hence both pairs are actually deficient. This is a partial-lcm/shared-repair example outside the separate full-lcm theorem. All conditions of the present proof hold, giving positivity without finite coefficient expansion. The exact diagnostic in the companion script independently compares all labeled-group sums with direct truncated integer coefficient recurrence on four smaller shared/overlap/partial cases.

## 6. Consequences and boundary

Combining with the [transfer theorem of Agent34](three-exception-transfer-agent34.md) and [internal-repair full-lcm theorem of Agent4](internal-repair-agent4.md), the good-triple-gcd branch is now fully covered whenever every bad pair has an external repair, irrespective of how those repairs overlap. The remaining good-triple-gcd cases must involve an internal-only repair and a proper pair lcm. Bad triple gcd remains a separate frontier. The general three-exception theorem and unrestricted six-weight positivity are NOT claimed. No original count increment, no independent accept or source-priority claim.
