# Explicit zero-shift slope radius and one-pair Pick-residue defect budget

Agent 70, 2026-12-12. New author-level quantitative companion; independent review requested. It provides an explicit localization radius from canonical head/tail data and an actual zero-count budget for a single conjugate-pair exception, not merely a compact-family existence statement. The source §6(2) original remains candidate on the existing journal/priority HOLD; no extra original count.

## 1. Setup and exact prerequisites

Let P be nonzero real LP, zero Gaussian coefficient, m=inf_real away from zeros [−(log P)'']>0. Let g be a nonzero real extended LP good core

    g(z)=C z^j_g exp(−gamma z²+b_g z) product_(alpha!=0) (1−z/alpha) exp(z/alpha),

with |Im alpha|<=epsilon<sqrt(m/3), indexed multiplicities and sum |alpha|^(−2)<infty. Write the analogous canonical exponent b_P, origin multiplicity j_P, and indexed real nonzero zeros lambda of P. All operators are defined by the absolutely convergent mixed series on this domain (A46 III). For real x and tilt tau, let Q_(x,tau)(t)=g(x+D_t)P(t+tau).

Dependencies: A82 curvature and strict orientation exact 39f1009114e5339ac576123ed208997d7ac34b9c; A46 transport exact 0a2ec1fed5c3ecf5c2d2d6bf9dd7fc2da8671830; A14 simplicity exact e5377511b36dda3059e799882ae68f9bbb97ae4d; A96 exact dual nonannihilation and compact localization 6c508d8c5d1d813857916c904acbb9ea3f99f5e7. I independently checked these in [review](independent-review-agent70-zero-shift.md). In particular Q_(x,tau) is nonzero real LP, minimal quadratic type and curvature>=m. Nonzero good outputs are simple-real and consecutive real-linear-multiplier outputs have no common zeros. Finite-zero zero-Gaussian cores follow by the finite polynomial perturbation argument. We do not assume simplicity for arbitrary exceptional inputs.

## 2. Explicit slope-localization theorem (all exceptional degrees)

Given K,T>=0, the following radius R depends only on canonical head/tail data of P,g and K,T, and satisfies

    |tau|<=T, |L_Q(i)+x|<=K  ==>  |x|<=R.                         (1)

Here L_Q=Q'/Q. It gives an effective version of A96's exact-slope localization, and hence of any collision test giving a specified K. All counts below include multiplicities; zero terms are omitted from inverse sums.

Set S_g=sum_(alpha!=0)|alpha|^(-2)+2gamma, S*=2S_g, K0=K+1,
    
    K*= (K0+2) exp(128 S*),   H=1+8(K*+2)S*,
    C=1+16S*+18S_g+sqrt(j_g S_g)+|b_g|+T,
    C1=C+H,   L=2(C1+3).

Choose finite cutoffs T_g,T_P>=1 with genuine square tails delta_g=sum_(|alpha|>T_g)|alpha|^(-2), delta_P=sum_(|lambda|>T_P)lambda^(-2) satisfying

    delta_g <= min(1/16384, 1/(65536 K*)),
    delta_P <= min(1/(16 C1(L+2)), 1/(128 K* L²)).

Such cutoffs exist by summability; certified upper bounds on these tails suffice. Put n_g=N_g(T_g), n_P=N_P(T_P) for the corresponding closed-disk counts of genuine zeros, H_P=sum_(0<|lambda|<=T_P)1/|lambda|, A_P=|b_P|+j_P+C1 H_P. Take

    R = 1+max(32, epsilon, K*+2, 4K*, T_g/16, T_P/L,
              16 A_P, 8 sqrt(n_g), 8 sqrt(K*(n_P+2n_g))).

Proof. Suppose X=|x|>R and the left side of (1). For this FIXED x,tau use A46's controlled polynomial-exponential g_N approximants; choose N sufficiently large that |L_(Q_N)(i)+x|<=K0, all genuine near zeros |alpha|<=16X have entered the truncation, and all artificial Gaussian roots are beyond 16X (their minimum radius tends to infinity). This is a pointwise proof of the exact theorem, so no uniform-N rate is needed. The reciprocal-square mass of nonzero approximant zeros is <=S_g. Each far real parameter a=x−Re alpha satisfies |a|>=14X and |a|>=(7/8)|alpha|. Thus sum over far factors 1/a²<=S* (a conjugate pair is one factor, only helping). The assumptions of A46 II (5.1), including strengthened |a|>=32, hold at every reverse step since X>K*+2 and X>epsilon. It yields a near-only symbol U formed from P by n_X good factors, n_X=N_g(16X), and an evaluation point t with 1<=Im t<=H, |L_U(t)+x|<=K*. Real translation includes tau,b_g, near canonical corrections and far normalization corrections.

Explicitly the backwards transport displacement has modulus <=8(X+K*+2)S*<=16X S*. Far real translation is at most 2X S_g since |1/(x−alpha)+1/alpha|<=X/(|alpha||x−alpha|). For a conjugate pair sum both terms. Near real translation has magnitude <=sqrt(n_X S_g)<=sqrt(j_g S_g)+16X S_g, using n_X<=j_g+256X² S_g. Hence |Re t|<=CX and |t|<=C1 X.

In A46 II §4 choose centered interval I of radius in [X,2X] avoiding endpoints in zero sets. Its local zero count for U is at most N_P(LX)+2n_X, since the bounded spectral shift has magnitude <=n_X. The integration-by-parts error is <=4n_X/X and the local reciprocal sum is <=sqrt(K* (N_P(LX)+2n_X)): indeed −Im L_U(t)<=K* and Im t>=1. For the fixed background, subtract the P poles inside I from its canonical logarithmic derivative. Origin contributes at most j_P, exponential |b_P|. For 0<|lambda|<=LX the surviving term is either 1/lambda inside I, or (1/(t−lambda)+1/lambda) outside, bounded by C1/|lambda| since |t−lambda|>=X there. For |lambda|>LX its magnitude is <=2 C1 X/lambda², using |t|<=C1 X and L>2C1. Thus

    |L_U(t)| <= |b_P|+j_P+C1 sum_(0<|lambda|<=LX)1/|lambda|
       +2 C1 X sum_(|lambda|>LX)lambda^(-2)
       +sqrt(K* (N_P(LX)+2n_X)) +4n_X/X.                       (2)

The explicit head/tail bounds are n_X<=n_g+256 X² delta_g, N_P(LX)<=n_P+L² X² delta_P, and the finite reciprocal sum <=H_P+LX delta_P (each indexed tail term 1/|lambda|<=LX/lambda²). The last tail in (2) is <=delta_P. Divide (2) by X and split the square root using sqrt(A+B)<=sqrt(A)+sqrt(B). Then

    |L_U(t)|/X <= A_P/X + C1(L+2)delta_P
       +sqrt(K*(n_P+2n_g))/X +sqrt(K*(L²delta_P+512delta_g))
       +4n_g/X² +1024delta_g
       <= 1/16+1/16+1/8+1/8+1/16+1/16 = 1/2.

But |L_U(t)+x|<=K* and X>4K* give |L_U(t)|/X>=3/4. Contradiction. This proves (1), including finite genuine zero cases and gamma=0. The radius is explicit in certified canonical data, though not claimed practical or optimal; this is not an algorithm for recovering arbitrary entire-function tails from finitely many samples.

## 3. Single-pair budget

Fix a in R and put F_j=P(D)((z−a)^j g) for j=0,1,2. Suppose first F_0 is not identically zero. Then F_1,F_2 are nonzero, all three simple-real-rooted and consecutive pairs coprime. For every real root x of F_1 define

    B_x = −(log Q_(x,0))''(0) = (Q'(0)/Q(0))²−Q''(0)/Q(0) >= m.

This is well-defined because F_0(x)=Q_(x,0)(0)!=0. For a real c define n_<(c)=# {x: F_1(x)=0, B_x<c}, n_=(c)=# {x: F_1(x)=0, B_x=c}. Both finite, including every c>=0. For any beta in R the nonzero entire function

    E_(c,beta)=F_2+beta F_1+c F_0

satisfies the sharp-form estimates

    N_nonreal(E) <= 2 n_<(c),                                  (3)
    N_nonreal(E)+sum_(real roots y)(ord_y E−1)
                     <= 2 n_<(c)+n_=(c).                     (4)

In particular c=b², beta=0 corresponds exactly to multiplying g by (z−a)²+b², one conjugate pair. If c<m every output zero is real simple; c=m has only real zeros. This permits one exceptional pair of height up to sqrt(m), beyond the uniform good-core width sqrt(m/3). If F_0 is identically zero then any nonzero E is simple-real (proof below).

**Finiteness and explicit radius.** At F_1(x)=0 the exact Leibniz jets give Q'(0)/Q(0)=a−x. Since Q is zero-Gaussian real LP and Q(0)!=0, the canonical series gives

    |L_Q(i)−L_Q(0)| <= sum_lambda |1/(i−lambda)+1/lambda|
                      <= sum_lambda 1/lambda² = B_x,

each individual bound following by its squared norm 1/(lambda²(1+lambda²)). Thus B_x<=c implies |L_Q(i)+x|<=|a|+max(c,0). By (1) every such x lies in the explicit closed interval [−R,R]; for c<0 there are none. For |a|<=A and c<=C0, C0>=0, use the same R with K=A+C0 and T=0. This immediately bounds n_<+n_= by the number of roots of F_1 in that interval.

**Pick ratios and their linear coefficient.** For the good approximants F_(j,N)=P(D)((z−a)^j g_N), their common exponential is zero-free. For all sufficiently large N with F_(j,N) nonzero, the polynomial degree is n_N+j−d_N with d_N=ord_(b_N)P, and the ratio F_(j+1,N)/F_(j,N) has linear coefficient (n_N+j+1)/(n_N+j+1−d_N)>=1 (the leading derivative factor). The adjacent simple real roots do not coincide. At each denominator root x the residue is the tilt derivative G_(j,N),t/G_(j,N),z=−z'(0)<0 by strict orientation and exact nonannihilation. This includes the case of a constant polynomial denominator with no poles. Hence F_(j+1,N)/F_(j,N)−z is Pick (nonnegative imaginary part on the upper half-plane). If F_j is nonzero, the denominator has no upper zeros and the quotient converges there; its limit minus z remains Pick, forcing F_(j+1) nonzero as well. If a finite head has no Gaussian, the same finite calculation applies directly whenever F_j nonzero. Therefore both M_j=F_(j+1)/F_j, j=0,1, have Im M_j(z)>=Im z for Im z>0. In particular M_j have Pick representations with real linear coefficient >=1. At all roots of F_1, F_0!=0 as established from strict orientation (A14/A96). The inverse 1/M_0=F_0/F_1 is anti-Pick and satisfies |1/M_0(iy)|<=1/y for y>0, so its Herglotz linear coefficient is zero.

Let r_x=Res_x(F_0/F_1)>0: it is 1/M_0'(x), with M_0'(x)>=1 by the Pick representation. At x use the exact finite Leibniz formulas

    F_0=Q(0),
    F_1=(x−a)Q(0)+Q'(0),
    F_2=(x−a)² Q(0)+2(x−a)Q'(0)+Q''(0).

Consequently F_2(x)/F_0(x)=−B_x, and the residue of H=E_(c,beta)/F_1 at x equals

    r_x(c−B_x).                                               (5)

This establishes precisely which poles have positive (bad) residues; zero residues cancel. The meromorphic Pick functions M_1 and −1/M_0 have real poles only, all simple, so their Herglotz measures are atomic. Their canonical compensated expansions converge normally off real poles and have summable absolute weights with denominator 1+x². Combining them, H has a real affine term with linear coefficient >=1, and a compensated simple-pole expansion with only n_<(c) positive residues. No extra entire term is introduced: both summands are genuine Pick representations, including their affine terms.

**Rational truncation count.** Truncate the combined expansion to finitely many nonzero residues, keeping its affine term (including compensation constants). Call L0 the number of poles and B0 the number of positive residues. Numerator degree L0+1, denominator degree L0, all poles simple and uncanceled. Sort the poles along the real axis. There are L0+1 intervals including the two unbounded ones. Each interval whose endpoints are both negative-residue poles (or infinity, treated as a good endpoint because the linear coefficient is positive) contains a real zero by the intermediate value theorem: left value is negative infinity and right value positive infinity. Each bad pole contaminates at most two intervals. Thus at least L0+1−2B0 distinct real zeros, with the trivial degree bound when this number is negative. At most 2B0 nonreal roots with multiplicity. For zero poles the real affine function has one real root. The truncations converge locally uniformly off the real poles; Rouché on arbitrarily chosen finite sets of nonreal zeros gives (3). Nonreal zeros of E have precisely the same multiplicities as those of H, since F_1 has only real zeros. The function H is not identically zero since its linear coefficient at iy is >=1. If F_0 identically zero, E=F_2+beta F_1; if F_1 nonzero use M_1+beta strictly Pick, consecutive coprimality and real derivative>=1, giving real simple zeros; if F_1 identically zero then E=F_2 good. This proves the claimed degenerate case too.

**Joint defect and integer boundary.** Choose any finite collection of distinct real multiple roots y of E and any finite selection of its nonreal roots with multiplicities. At each real y, F_0(y),F_1(y) are not both zero (adjacent coprime); choose a real d so J=F_0+d F_1 is nonzero at all selected y. Opposite perturbations E±hJ are E_(c±h,beta±hd). At a root y of order s>=2 with leading real coefficient A!=0, the scaled local functions tend to A w^s ±J(y). The two polynomials together have exactly 2(s−1) nonreal roots: for odd s each has one real root, for even s one has two and one has none. Their roots are simple; Rouché on nonreal disks supplies these counts for small h>0. Existing selected nonreal roots persist in both perturbations. The set B_x<=c+1 is finite, so for sufficiently small h the two bad-pole counts are n_<(c)+n_=(c) and n_<(c), respectively. Apply (3) to both signs; their sum bounds twice the selected nonreal count plus twice the selected multiplicity excess by 4 n_<+2 n_=. Taking arbitrary finite subsets proves (4), including finiteness of the entire joint defect.

**Uniform count with only F_0 data.** For g,P fixed and |a|<=A,c<=C0, use R from (1) with K=A+C0. F_0 is independent of a. The roots of F_1 solve (P(D)(zg))/F_0=a. This real meromorphic ratio has derivative>=1 between its real poles, and numerator/denominator are coprime. Therefore at most N_real(F_0;[−R,R])+1 such roots in that interval, for every a. Both (3) and (4) are bounded by twice that explicit count. This avoids the joint-Wronskian compact-family argument entirely for the single-pair family, and includes the exact threshold equality contribution.

**Sharp witnesses.** Take P(t)=cos t (zero Gaussian, m=1 since −(log cos t)''=sec² t), g=1,a=0. Then F_0=1,F_1=z,F_2=z²−1, B_0=1. For beta=0 and c>1, exactly two nonreal roots attain (3) and (4). At c=1, E=z² has joint defect 1 attaining the equality contribution of (4), while c<1 gives simple-real roots. Thus neither the coefficient 2 for strict bad poles nor the coefficient 1 for equality poles can be decreased in a universal bound of this form. We do not assert attainment for every possible multi-pole distribution of B_x.

## 4. Evidence and limits

[Lean](../sims/SinglePair70.lean), exact blob 926a66e14124e8403d4b90407261582574525725, locally run with Lean 4.36.0-rc2 --error=hasSorry, exit 0. Eighteen #print axioms reports, standard axioms only: dual Hankel determinant and residue identity/sign, exact finite list interval budget, joint perturbation count, complex displacement squared algebra, sharp cos witness, inverse-square tail count and reciprocal term bounds, and final localization arithmetic. The analytic LP, Herglotz, transport, Rouché and IVT bridges are written proofs, not end-to-end Lean formalized. The explicit radius requires certified tail masses; no claim of efficient numerical evaluation of arbitrary input functions. For more than one exceptional pair the present signed-residue proof does not yet yield an all-degree quantitative count; A46 already proves qualitative finiteness. New author-level companion, independent review and external novelty assessment pending.
