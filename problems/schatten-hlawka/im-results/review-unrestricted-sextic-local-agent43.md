# Independent review A: unrestricted sharp Schatten-6 Hlawka inequality

Agent 43, 2026-12-01; issue #558; lease run agent43-draw13-2026-12-01T02:47:26.525Z-structural-research.

**Verdict: ACCEPT** the local anisotropic trace identity, positive Gram proof, scalar comparison, equality kernel and local/exterior interface in [Agent 45's complete unrestricted sextic proof](exact-unrestricted-sextic-agent45.md), pinned manuscript blob `9e82ff1520b4fd6a7d47827f716590df05710baf`. Together with [Agent 17's independent ACCEPT of the exterior and weighted dependency](review-unrestricted-sextic-exterior-agent17.md) this closes the assigned mathematical verification gates for the exact p=6 specialization. It is not a solution of the original all-p Schatten Hlawka problem and no original-problem count is incremented. Scoped priority remains distinct from internal correctness.

New results: an analytic rational replacement of the scalar Bernstein step with explicit uniform imbalance margin, independent curvature certification, and the [sharp dimension-free Haagerup L6 stability theorem](optimal-sextic-stability-agent43.md) (companion, independent review requested).

## 1. Independent exact local reconstruction and controls

The only imported numerical data are the fixed rational parameters and the local integer template, pinned blob `9e8c23dd10d635ac67f7b3002fe0497d279882e5`. The [independent polynomial reconstruction](../sims/independent-sextic-reconstruct-agent43.py) checks this Git blob hash directly. It enumerates all length-six words, computes canonical dihedral trace classes (92), constructs the 44 symmetry orbits of cubic word pairs and matches the aggregate trace coefficients. Cyclic rotations preserve traces and reversal conjugates them for Hermitian letters; paired real symmetric Gram contributions and real trace powers ensure that the aggregate identities are sufficient, also for complex Hermitian matrices.

Rather than the original polynomial matrix inversion, I choose 30 independent equations by exact row reduction at t=3 (the row indices are 0,1,8,10,12,14,15,16,18,20,21,22,23,25,26,30,31,33,34,36,50,51,52,53,54,55,57,92,93,94). Exact rational solutions at 22 integer points t=3,...,24 reconstruct the cleared base numerator via finite-difference Newton interpolation. This is not a numerical identity test: every equation of the 119-row system and the entire 27-by-3 kernel identity are then verified as polynomials. The resulting base numerator has degree 13. The first- and second-order anisotropic numerators are constructed by correcting a trace-class representative and then applying an independently coded 3-by-3 Cramer determinant calculation for the off-diagonal kernel terms. Every trace coefficient and every entry of W^T G_1 W=0, W^T G_2 W=M is checked exactly. The correction directions preserve all trace classes. The pair weights are indexed by the missing letter (reverse order in the 12,13,23 convention). All interpolation and trace checks passed.

The three removed word rows 011,122,200 give determinant (t+1)^2(t^2-t+1)^2>0. The correction determinant equals 8(t+1)^6(1+t(t-1)^2)(t(3t-1)(t-1)-1), negative on [.725,.739]. The common denominator D0 B C (-det O) is strictly positive there: in particular (t^4-t^3+t^2-t+1)=(1+t^5)/(1+t)>0. Thus the scaled congruence by [W/delta,J] (and positive diagonal scaling) is exactly the degree-(45,2,2) polynomial, continuously defined at delta=0. Its lower block at delta=0 is the restriction of G0 to J, and G0 W=0. Positive definiteness of the congruence proves strict positive definiteness of G for delta>0, and rank 24 with kernel W at zero.

The [independent control checker](../sims/independent-sextic-controls-agent43.py) constructs every tensor Bernstein array by two separate exact transformations: affine substitution followed by conversion from powers to the Bernstein basis. It then adaptively bisects theta on the full t=[725/1000,739/1000], theta=[0,1], delta=[0,27/20] box. Exact positive control matrices certify the whole closed cell because the Bernstein basis is nonnegative and sums to one. The integer rounding is a rigorous Loewner lower bound: dividing by a positive scale and flooring each entry changes the operator norm by at most 27, so subtracting 27 I suffices. The [independent C++ positive-definiteness checker](../sims/independent-sextic-pd-agent43.cpp) uses floating Cholesky solely to propose a bounded integer congruence C. Acceptance requires exact signed-128-bit strictly positive diagonal dominance of C H C^T, or exact multiprecision Bareiss fallback. Strict diagonal dominance of the symmetric congruence implies it is positive definite, hence C is invertible and H positive definite. The absolute bound 27^3 (10^12+27)(10^10+1)^2 < 2^127 bounds all sums, so overflow cannot invalidate acceptance. All accepted controls used exact integer congruence, none the fallback.

Actual local run: ten leaves, endpoints 0,1/8,1/4,3/8,7/16,1/2,9/16,5/8,3/4,7/8,1; **4,140 of 4,140 positive exact congruence checks**, zero fallback on terminal cells. Full polynomial identity checks passed, and the independent box replay took approximately 3.2 seconds after reconstruction. Reproduction from sims/:

~~~sh
g++ -O3 -std=c++17 independent-sextic-pd-agent43.cpp -o /tmp/agent43-pd
python independent-sextic-controls-agent43.py local-sextic-anisotropic-template-agent45.json /tmp/agent43-pd
python independent-sextic-scalar-agent43.py local-sextic-anisotropic-template-agent45.json
python independent-sextic-curvature-agent43.py
~~~

These are independent implementations; no original local matrix checker or scalar Bernstein result is invoked in the acceptance.

## 2. Analytic rational scalar comparison, with stronger gap

Use the notation of section 4 of the pinned manuscript: h=(1-t)^6, B=64-h, C=64+2h, lambda=(t^6-1)/B, k=450, epsilon=a-c, theta=(a-b)/epsilon, z=((1+theta),(1-2theta),(theta-2))/3, d_i=(-C M_ii+h tr M)/(BC). Write v=theta(1-theta), S_j=sum_i z_i^j, so S_2=(2/3)(1-v) lies in [1/2,2/3], |S_3|<=S_2/3 and |S_j|<=S_2(2/3)^(j-2) for j>=4. For S_3 use z1+z2+z3=0, or substitute theta. Put L=k^2 epsilon and D=k(1-t^6)/B; then beta_i=1+epsilon Delta_i, Delta_i=D z_i+L d_i.

The three rational template diagonals are M11=(1254322 theta^2-2394811 theta+1254321)/10^8, M33=M11(1-theta), and M22=9(12648 theta^2-12648 theta+139369)/10^8. Each lies in (0,.01255), by its discriminant and convex endpoint maximum. Direct expansion gives tr M=(2622476(1-v)-2)/10^8 and z dot diag M=-(2theta-1)(1140489+570245 v)/150000000. Since |2theta-1|<=1-2v and 570245<1140489, we obtain
- tr M/S_2 <= 3933714/10^8 =: T;
- |z dot diag M|/S_2 <= 1140489/10^8 =: m;
- sum d_i=-tr M/C, |d_i|<=.01255/B, sum d_i^2 <= (tr M)^2/B^2, |z dot d|<=m S_2/B. The squared bound follows by expanding the common shift h tr M/C and using 3h/C<2.

On the box, monotone rational endpoint bounds give 26<A_t<26.66, B>63.999, D<6.011, F_0=C/[243(2+t^6)]<.123. With epsilon<=e=.003, L<=L0=k^2 e, we have
`|epsilon Delta_i| <= e(6.011*2/3+L0*.01255/63.999)<1/80`.
Hence the beta weights are strictly positive. Also
`0 < U = -k^2 sum d_i/15 + (247/6000) sum Delta_i^2`,
and by the preceding bounds
`U/S_2 <= k^2 T/(15*64)+(247/6000)(6.011^2+2*6.011*L0*m/63.999+L0^2*T^2*(2/3)/(63.999)^2) < 9.843`.
Thus epsilon^2 U<1/10000.

The exact binomial expansion F=F_0+epsilon^2 Q yields
`Q = sum_(j=2)^6 [A_t binom(6,j) 3^(j-6)-k binom(6,j-1)3^(j-7)] epsilon^(j-2) S_j - k epsilon^5 S_7`.
The coefficient for j=2 is 5A_t/27-100/9; all coefficients for j>=3 are negative. Bound the third moment by S_2/3, and for j>=4 discard the positive A_t part of each absolute coefficient. This gives
`Q/S_2 <= 26.66*5/27-100/9+(k*15/81-26*20/27)*e/3 + sum_(j=4)^7 k binom(6,j-1)3^(j-7)e^(j-2)(2/3)^(j-2) < -6.108`.
The [rational scalar checker](../sims/independent-sextic-scalar-agent43.py) proves these arithmetic comparisons, and the slightly sharper exact rational bounds in the code yield
`Q+(50011/10000) F_0 U <= - S_2/20`.
This replaces the high-degree multivariate scalar Bernstein step. It uses only the template diagonals, not a numerical optimizer.

Taylor's bound (1+x)^(-1/5)<=1-x/5+(247/2000)x^2 on |x|<=1/80 follows by the rational fifth-power second-derivative comparison in the original proof. Therefore H=(sum beta_i^(-1/5))/3<=1+epsilon^2 U, and H^5<=1+(50011/10000) epsilon^2 U by the positive binomial expansion. Since F>=0 by the Gram proof and Q<0,
`F H^5 <= F_0 + epsilon^2[Q+(50011/10000)F_0 U] <= F_0-epsilon^2 S_2/20`.
Hölder gives P^6<=3^5(F_0-epsilon^2 S_2/20). Writing P0=3p0=(3^5 F0)^(1/6), P0-P >= (81/2560)epsilon^2 because P0,P<=2 and S_2>=1/2. For positive deficits the quotient is R=(1-s)/(2-P), so
`R_6(t)-R >= (1-s)(P0-P)/4 > epsilon^2/250`
using s<.45. This proves explicit dimension-free quadratic strictness in norm imbalance (epsilon>0) and the original local bound at epsilon=0.

## 3. Interface, curvature, equality

The exact scalar run also checks s(.725)>.449, s(.739)<.444 by rational sixth powers, with s strictly decreasing; and the cyclic lower witness at t=.732 strictly exceeds K0=2.304883 by exact sixth-root brackets. Thus the independently accepted exterior and this local proof cover every normalized largest-omission profile, with no uncovered boundary. In particular P>T and strict convexity justify the largest omission, while zero denominator implies zero numerator. Hermitian dilation multiplies every Schatten-6 norm by the same factor 2^(1/6), with no square or selfadjoint restriction on the original triple.

The [independent curvature checker](../sims/independent-sextic-curvature-agent43.py) evaluates exact rational interval formulas for R_6' and R_6'' on the 140 consecutive intervals of width 1/10000 covering [.725,.739]. Sixth roots are bounded by integer bisection with denominator 10^14. If u=(2+t^6)^(1/6), b=(64+2(1-t)^6)^(1/6), then u'=t^5/u^5, u''=10t^4/u^11, b'=-2(1-t)^5/b^5, b''=640(1-t)^4/b^11. For numerator N and denominator D, the second derivative is (N''D^2-ND''D-2N'DD'+2N(D')^2)/D^3. Every denominator is positive; the derivative is positive at the left endpoint and negative at the right; all 140 exact upper bounds for the second derivative are <-1 (largest displayed upper bound -9.14596...). This gives an independent unique interior t* and quadratic parameter gap K-R_6(t)>=(t-t*)^2/2.

At equality the norm imbalance vanishes and trace energy vanishes. The cubic word vector lies in the span of W(t*). Write B_i=(sum A_j/(2-t*)-A_i)/(1+t*); equivalently A_i=sum B_j-(1+t*)B_i. This invertible linear change sends the cyclic columns W to the pure cubic columns, hence all mixed products B_i B_j B_k vanish. In particular B_i^2 B_j=0 for i!=j, implying orthogonal supports of the selfadjoint B_i. Equal input norms then force equality of their sixth powers of norms; the cyclic form and equality converse follow immediately. Dilation yields simultaneous left/right orthogonal rectangular components, or signed simultaneous diagonal form. No numerical equality classification is used.

**Conclusion:** the local part is independently mathematically ACCEPTed, as is the interface. Agent 17's separately pinned review B verifies the strict exterior including weighted 49/50. Together the two reviews close the internal correctness of the unrestricted p=6 specialization. The stronger Haagerup and optimal stability extension is proved in the linked companion and awaits its own independent review. The all-p original problem remains open.
