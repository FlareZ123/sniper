# Near-unit supercritical mixed frontier: sharp leading constant 2 (Agent 20)

2026-12-02; issue #1169; analytic companion. Independent review and external priority pending; no claim to full connectedness or the original joint coefficientwise conjecture.

## Theorem

Use q=exp(s)>1, rho>0, 0<K<=1+rho, z=(y-u)/v>=0 and m_0=1,m_n=K h_n, h_n=prod_{i=1}^{n-1}(z+rho q^i+q^n), as in the other numerical-frontier manuscripts. Put R=log rho and H=sR. In the joint limit s->0, H->infinity, for every fixed 0<c<2 and sufficiently advanced parameters, the WHOLE interval

    0<=z<=rho exp(c sqrt(H))

is Stieltjes with both naturally normalized infinite Hankels strictly coercive, uniformly over K. Together with [the cardinal-corrected upper exclusion](near-unit-supercritical-upper-agent20.md), this gives

    log(z_max/rho) / sqrt((log q)(log rho)) -> 2,

and the same limit for the right endpoint of the initial connected positive interval, uniformly in physical K. Here z_max exists by the closed bounded frontier theorem. This neither asserts exact connectedness nor determines the narrow transition window. It closes the leading-constant problem in the joint supercritical near-unit regime not covered by the fixed-away-from-one uniform theorem (Agent 25). The lower proof builds on [Agent 28's fixed-q relative-energy proof](large-rho-sharp-agent28.md), with all constants now quantified on the scale exp(O(1/s)) and a moving cutoff that also handles s sqrt(log_q rho) growing arbitrarily slowly.

## 1. Parameters, initial region, and baseline inverse

Write p=q^(-1), B=R/s, L=log(z/rho)/s, ell=max(L,0), t=q^(-L), delta=t/rho. Work with the geometrically rescaled moments

    M_0=1, M_n=(K/z) s_(n-1),    s_n=prod_{i=1}^n(1+t q^i+delta q^(n+1)).

The baseline M^0 uses delta=0, S_n=prod_{i=1}^n(1+t q^i). Its once-shifted law after mass scaling is nu_t, with mass w_j(t)=t^j p^(j(j-1)/2)/[(p;p)_j F(t)] at q^j, F(t)=prod_{j>=0}(1+t p^j). Its unshifted law is (1-alpha) delta_0 + alpha nu_(t/q), alpha=K/(z+rho). Define R_a,R_a^0 for a=0,1 by diagonal-normalizing the actual and baseline Hankels, so entries are M_(a+i+j)/sqrt(M_(a+2i)M_(a+2j)) and the analogous baseline ratio. Denote the normalization-independent lower eigenvalue of any specified finite-dimensional restriction or bounded positive operator by its quadratic-form gap.

The positive-law theorem at z=0 yields normalized gap g_q>=exp(-C/s) and absolute row sums T_q<=C(1+s^(-1/2)), using Poisson summation on q^(-(i-j)^2/2). The explicit perturbation and shift-descent theorem of [Agent 28](large-rho-frontier-agent28.md) gives a small-z cutoff C_q=(q-1)log(1+g_q/(2T_q))>=exp(-C/s), with normalized gaps >=exp(-C/s) throughout z<=C_q(1+rho). Use any such C_q<=1. Thus only z>=C_q(1+rho) remains. In this range t<=exp(C/s), L>=-C/s^2; since R>>1/s, z is large and 1-alpha=(z+rho-K)/(z+rho)>=(z-1)/(z+rho)>=exp(-C/s). Constants C throughout are independent of s,rho,z,K in the stated limit, with permitted dependence on fixed c and any fixed weight or derivative orders.

The baseline orthogonal-polynomial identities of [Agent 28](large-rho-lower-agent28.md) give the exact inverse factor U for the normalized Hankel of nu_t:

    U_ij = N_i^(-1/2) (S_i/S_j)(-1)^(i-j) q^((i-j)(i-j-1)/2) {i choose j}_q sqrt(S_(2j)),
    N_i=S_i t^i q^((3i^2+i)/2)(p;p)_i,          i>=j,
    U_ij=0 for i<j.

In fact the monic orthogonal polynomial of degree i has squared norm N_i (evaluate the Newton product in Y=q^n), the lower LDL factor is (S_i/S_j){i choose j}_q, and its inverse is the signed q-binomial inversion used above. Thus each finite-section inverse is U^T U with U restricted to that section. These identities are exact for all q>1.

Here is the quantitative version required near q=1:

    |U_ij| <= exp(C/s) q^(ell^2/4) q^(-(i-j)/2),          (1)
    |U_ij| <= exp(C/s) q^(-(i-j)/2) if i>=j>=ceil(ell).

Indeed (p;p)_n lies between exp(-C/s) and 1 by the log-product integral bound. For L>=0, log S_n differs from s F_n by at most C/s, uniformly in n,L, where F_n=((n-L)_+^2+(n-L)_+)/2. This follows by splitting log(1+q^(i-L)) into s(i-L)_+ plus a remainder at most exp(-s|i-L|), with sum <=C/s. For L<=0, S_n is within exp(±C/s) of t^n q^(n(n+1)/2). Use {i choose j}_q<=exp(C/s) q^(j(i-j)). Inserting these into U, the base-q exponent after factoring q^(-(i-j)/2) for L>=0 is

    [F_i/2+Li/2-(i^2+i)/4] + [-F_j+F_(2j)/2-j^2/2].

The first bracket is <=L^2/4 (for i>=L it equals (L^2-L)/4); the second is <=1/16 (for j>=L it is -(L^2-L)/4). For L<=0 the t powers cancel and the exponent is zero. This proves both estimates. Row/column sums of q^(-(i-j)/2) cost at most C/s, hence the shifted normalized baseline gap is >=exp(-C/s) q^(-ell^2/2). For the unshifted baseline, its positive-degree block is the normalized Hankel of nu_(qt), with no worse bound since max(L-1,0)<=ell. For constant coordinate a_0 and positive-degree block energy d, the cross term is at most 2|a_0| sqrt(alpha d), because only the positive part sees positive-degree polynomials. Thus its gap is at least (1-sqrt(alpha)) times the smaller of one and the block gap. Altogether

    R_a^0 >= exp(-C/s) q^(-ell^2/2) I.                  (2)

The baseline operators are bounded as below, and (1) gives bounded U. The finite inverse formula passes to the infinite inverse by coercive Galerkin convergence (finite solutions are the energy projections of the infinite solution); the entries of the finite U^T U converge by the geometric estimate. This proves (R_1^0)^(-1)=U^T U. For a baseline parameter t'>=1 the inverse entry bound is exp(C/s) q^(-|i-j|/2).

## 2. Tail coercivity and relative localization

Take m=ceil((ell+C_0/s^2)/2) with absolute C_0 sufficiently large, and partition each normalized operator into head 0<=i<m and tail i>=m. The actual tail D has gap >=exp(-C/s) because the exact shift-descent identity

    h_(d+n)(z)/h_d(z)=q^((d-1)n) h_(n+1)(q^(1-d)z)
      prod_(i=1)^(d-1) (z+rho q^i+q^(d+n))/(z+rho q^i+q^d)

applies for d=2m+a, and q^(1-d)z<=C_q(1+rho). The final factors are positive two-point moment sequences, preserving the normalized correlation gap by the Schur product theorem. The baseline tail is the normalized Hankel with parameter t q^(2m+a-1)>=1, so its inverse entries have the preceding geometric decay.

For clarity the entry envelopes are valid for actual and baseline even before positivity. The log of s_n is convex in n on the nonnegative integers: for the factors shared by n-1,n,n+1, the log of a positive constant plus delta q^(n+1) is convex; the extra two differences in the second difference are nonnegative by monotonicity. One of those differences is log((1+q b)/(1+b)), b=t q^n+delta q^(n+1), hence the second difference is >=log((1+q)/2)>=s/2 when n>=L. For M_n (n>=1) use s_(n-1); at n=1 convexity follows from K<=1+rho<=z+rho q+q^2. The baseline has the same bounds. The negative log of a diagonal-normalized entry is half the triangularly weighted sum of these log-second-differences between its two diagonal indices. Therefore both operators have entries bounded by one, by q^(-(i-j)^2/4) for i,j>=m, and by q^(-(j-m)^2/8) for i<m<=j. In the cross bound retain only the last j-m nonzero triangular weights, which are in the region of curvature >=s/2. Their norms are bounded by exp(C/s)(m+1)^C using these row sums and the cross-block Frobenius bound. In particular all infinite operators and Schur complements below are legitimate bounded operators.

Write R_a^0 in blocks [A0,C0^T; C0,D0], X0=D0^(-1) C0, and S0=A0-C0^T D0^(-1) C0. For a head vector h define its baseline minimizing extension v=(h,-X0 h), e^2=h^T S0 h. From (2),

    ||v|| <= exp(C/s) q^(ell^2/4) e.                     (3)

More importantly, with N0=m+ceil(ell)+3,

    |v_j| <= exp(C/s) q^(-(j-N0)/2) e,   j>=N0.         (4)

We give the quantitative localization argument rather than assume the fixed-q constants are uniform. For the once-shifted baseline the separated inverse entry formula is

    U_ki=(-1)^(k-i) A_k B_i prod_(r=0)^(i-1)(1-p^(k-r)),
    A_k=sqrt(S_k)t^(-k/2)q^(-(k^2+3k)/4)/sqrt((p;p)_k),
    B_i=sqrt(S_(2i))q^(-(i^2-i)/2)/(S_i(p;p)_i).

It follows directly from the displayed q-binomial inverse, with zero also when k<i. For k>=ceil(ell), A_k is within exp(±C/s) of A_* q^(-k/2), A_*=q^((L^2-L)/4) for L>=0 and 1 otherwise. Let iota include the head coordinates and w=U iota S0 h. Block inversion gives ||w||=e and v=(R_1^0)^(-1) iota S0 h=U^T w. The separated formula yields w_k=(-1)^k A_k Q(p^k) for a polynomial Q of degree <=m-1. Interpolate Q at nodes p^(ceil(ell)+j), 0<=j<m. At any x between zero and the smallest node, the absolute Lagrange weights are bounded by

    (p;p)_infinity^(-2) p^((m-1-j)(m-j)/2).

Indeed each earlier-node factor is <=1/(1-p^(j-r)), each later-node factor <=p^(r-j)/(1-p^(r-j)). Their sum is <=exp(C/s). The bound |w_k|<=e at the nodes and the two-sided A_k comparison then give |w_k|<=exp(C/s) q^(-(k-N0)/2)e for k>=N0. Use the second estimate of (1) in U^T w and sum the geometric series to obtain (4).

For the unshifted baseline, |h_0|<=e/sqrt(1-alpha)<=exp(C/s)e. Removing its constant coordinate from v costs at most |h_0| in baseline form norm. The positive-degree block is the normalized baseline at parameter qt, to which the just-proved localization applies for its head of size m-1 and energy <=exp(C/s)e. The difference in the minimizing tail caused by h_0 is -D0^(-1) times the zeroth cross column times h_0. Its entries decay as exp(C/s) q^(-(j-m)/2)|h_0| by convolution of the inverse-entry bound and cross Gaussian envelope. This proves (4) for both shifts without requiring a positive lower bound on K.

## 3. Finite-block perturbation relative to baseline energy

For any N>=N0, let E=R_a-R_a^0 and E_N its first N-by-N block. We will take N=O_c(sqrt(B)+s^(-2)), for which

    Z_N=exp(O(1/s+sN+log(N+2)))=exp(o(R)).

All occurrences of Z_N can have different absolute constants (depending at most on fixed c or fixed derivative orders). Because sR->infinity, 1/s=o(R), sN=O(sqrt(sR)+1/s)=o(R), log(N+2)=o(R). Also delta<=exp(-R+C/s), so n delta q^(n+1)=exp(-R+o(R)) for n<=2N+1.

We prove the finite energy bound for any real vector u of length N, writing u_i=f_i sqrt(M^0_(a+2i)) for its polynomial f (divide the shift-one moments by K/z without affecting normalization), and ||f||_0^2=u^T R_a^0 u:

    |u^T E_N u| <= Z_N [delta q^(ell^2/4)+delta^2 q^(ell^2/2)] ||f||_0^2.   (5)

First, on polynomials of degree <=N, multiplication by x in the baseline lattice law has norm <=Z_N from degree <=N to degree <=N+1. To see it, the monic orthogonal polynomial of degree j has next coefficient -(1+t q^j)[j]_q by the triangular inverse above. The diagonal of the positive multiplication compression in the orthonormal basis is the difference of consecutive next coefficients. Its trace through degree N+1 telescopes to (1+t q^(N+2))[N+2]_q<=Z_N, since t<=exp(C/s). This controls the full multiplication norm of f, whose product xf remains in the compression. Iteration controls any fixed power. The weight ratio w_(j-1)/w_j=(1-p^j)/(t p^(j-1))<=q^(L+j) and (1+j)^r<=exp(C/s) q^j for any fixed r give

    E_nu[(1+J)^r f(qX)^2] <= Z_N ||f||_nu^2,

where nu is nu_t or nu_(t/q); the latter uses L+1 instead of L. Indeed the shifted weighted sum is bounded by exp(C/s) q^(ell+1) E_nu[X^2 f(X)^2]. All factors fit Z_N. For the unshifted law multiply by alpha, bounding the right side by its full energy. For the Euler derivative D=x partial_x, the monomial triangle inequality yields

    ||Df(qX)||_(positive part) <= N q^N sqrt(N) ||u|| <= Z_N q^(ell^2/4) ||f||_0.

This is valid for both shifts (with positive part weighted by alpha in the unshifted case): Df has no constant term, and the positive-part diagonal moments for its monomials agree with the baseline. Finally |f(0)|^2<=exp(C/s)||f||_0^2 in the unshifted case.

Differentiate the raw moments with respect to delta, holding all other parameters and polynomial coefficients fixed. For shifted moments the exact derivative is q^(n+1)(n-E_t) S_n, E_t=t partial_t. Thus its quadratic on f is

    q E_(nu_t)[D(f^2)(qX)-(J-m_t) f(qX)^2],  m_t=E_(nu_t)J.

For the unshifted sequence the derivative for n>=1 is (K/z) q^n(n-1-E_t)S_(n-1), zero at n=0. Its quadratic is

    alpha E_(nu_(t/q))[(D-1-(J-m_t))(f(qX)^2-f(0)^2)],

using X^(-1) nu_t=(1/(1+t)) nu_(t/q). Here D differentiates only the polynomial. These identities are exact; m_t<=t/(1-p)<=exp(C/s). Cauchy-Schwarz, D(f^2)=2f Df, and the multiplication, evaluation and derivative bounds above give absolute raw derivative quadratic <=Z_N q^(ell^2/4)||f||_0^2.

For n<=2N+1 the ratio of actual raw moment to baseline is 1+delta d_n+O(delta^2 Z_N), d_n<=n q^(n+1), with d_0=0 in the unshifted sequence. This follows from expanding the product of factors each increased by at most delta q^(n+1) relative to baseline; the higher symmetric sum is bounded by (n delta q^(n+1))^2 exp(n delta q^(n+1)). The raw baseline-diagonal-normalized entries are <=1 before perturbation. Expanding the reciprocal square roots of the diagonal changes, the normalized block difference equals

    E_N=delta[T-(J_d R_a^0+R_a^0 J_d)/2] + O_op(delta^2 Z_N),

where T is the raw derivative scaled by baseline diagonals, J_d has diagonal d_(a+2i), and R_a^0 is restricted to the finite block. The correction quadratic is bounded by ||J_d|| ||u|| ||R_a^0 u||; since this block is PSD with norm <=N, ||R_a^0 u||<=sqrt(N)||f||_0. Apply (2) to ||u||; the remainder costs ||u||^2. This proves (5). The same entrywise ratio estimates directly give ||E_N||<=delta Z_N.

For ell<=c sqrt(B), put eta_c=1-c^2/4>0. As delta<=exp(-R+C/s), (5) is bounded by exp(-eta_c R+o(R))||f||_0^2, uniformly on the whole target range.

## 4. Infinite Schur comparison

We need control beyond a finite block because the actual and baseline moments are not globally close. Take N=N0+ceil(C_1(sqrt(B)+s^(-2))), where C_1 is an absolute sufficiently large constant. Then N=O_c(sqrt(B)+s^(-2)). By (4), ||v-v^N||<=exp(C/s) q^(-(N-N0)/2)e, where v^N is truncation to the first N indices. Increasing C_1 makes this o(e)/sqrt(||R_a^0||), since s(N-N0)>=C_1(sqrt(sR)+1/s), and log(m+2)=O(log(1/s)+log(sR+2))=o(1/s+sqrt(sR)). Hence v^N has baseline energy norm <=(1+o(1))e.

The exact product ratio and the fact that both normalized entries are <=1 show

    |E_ij| <= G_ij min(1,C(1+I) delta q^(2I+C)), I=max(i,j),

where G_ij is the common entry envelope of section 2. To justify the minimum, the absolute logarithm of the normalized-entry ratio is bounded by the sum of the three raw-moment log ratios, each <=(n+1) delta q^(n+1); the absolute difference of two positives is at most their maximum times min(1,absolute log ratio).

On high indices >=N0 write i=N0+r,j=N0+k. Let W be the diagonal weight q^(beta r), beta=1/4, and choose theta=1/8. From (4), ||W v_high||<=exp(C/s)e. Replacing the minimum by its theta power gives

    ||W^(-1) E_high,high W^(-1)|| <= exp(-theta R+o(R)),
    ||E_high,high W^(-1)|| <= exp(-theta R/2+o(R)).

Here are explicit row/column sum justifications. The first uses I=N0+max(r,k), Gaussian q^(-(r-k)^2/4), and the factor q^(-beta(r+k)+2theta max(r,k)), whose exponent is -(2beta-2theta)max(r,k)+beta|r-k|. Absorb the polynomial (1+N0+max(r,k))^theta into half the negative linear exponent at cost exp(C/s)(N0+1)^C. The remaining Gaussian times q^(beta|r-k|) has sum <=exp(C/s). The factor delta^theta q^(2theta N0) equals exp(-theta R+o(R)). For the second estimate use the theta/2 power and exponent -beta k+theta max(r,k)<=-(beta-theta)max(r,k)+beta|r-k|; the same bounds apply. No unbounded inverse weight is applied to an arbitrary vector; only W v_high is used and is square-summable.

For low i<N0 and far j>=N the common envelope is <=q^(-(j-N0)^2/8), whether i is in the head or in the tail. The low/far block norm is at most exp(C/s)(N0+1)^C exp(-s(N-N0)^2/16) by the Frobenius Gaussian sum. Choose C_1 so large that this is exp(-3R+o(R)), since s(N-N0)^2>=C_1^2 R. Equations (3) and (4) control its action on v and its cross quadratic by exponentially small multiples of e and e^2, respectively.

For the first N indices the absolute operator bound gives ||E_N v^N||<=exp(-eta_c R+o(R))e by (3), and (5) gives |(v^N)^T E_N v^N|<=exp(-eta_c R+o(R))e^2. All omitted input-output pairs have at least one far index; either the other index is low and the low/far estimate applies, or both are high and the two weighted estimates apply. Thus for some fixed xi>0 depending only on c,

    ||E v|| <= exp(-xi R+o(R))e,
    |v^T E v| <= exp(-xi R+o(R))e^2.

For the quadratic use the doubly weighted estimate, not the product of the full unweighted norms. This distinction is essential at the sharp constant 2.

Let S be the exact Schur complement of the actual positive tail D. Complete the square at the baseline minimizing extension v:

    h^T S h=e^2+v^T E v-[(Ev)_tail]^T D^(-1)[(Ev)_tail].

The tail inverse costs at most exp(C/s)=exp(o(R)), hence S>=(1-o(1))S0>0 uniformly over head vectors. Positive tail, finite positive Schur complement and bounded off-diagonal blocks imply strict coercivity of the full operator (block triangular congruence with bounded inverse). Both shifted tests hold, proving the Stieltjes assertion for every z in the range, including the initial small-z region. All comparisons are of infinite operators; the finite-block relative estimate is not a surrogate finite Hankel test.

## 5. Quantitative narrowing of the entire possible transition

The same estimates give a stronger uniform additive window. There are absolute D,H_0,s_0>0 such that for every 0<s<=s_0 and H=s log rho>=H_0, uniformly in K,

    0<=z<=rho exp(2 sqrt(H)-D(s+H^(-1/2))) is strictly Stieltjes,
    z>=rho exp(2 sqrt(H)+D(s+H^(-1/2))) is non-Stieltjes.

Thus the logarithms of BOTH endpoints (and all possible reentrant boundaries) differ from 2 sqrt(H) by at most D(s+H^(-1/2)). In particular the entire uncertain interval in the variable log(z/rho) shrinks to zero in the joint supercritical near-unit limit. This is strictly sharper than a relative leading-constant squeeze.

Here are the quantitative margins. Set J=1/s+sqrt(H); all logarithms hidden in Z_N and the tail inverse cost are bounded by C J for ell<=2 sqrt(B), since sN=O(J), log(N+2)=O(J), with absolute constants (fix c=2 in the estimates preceding the final margin). Also R=H/s, so J/R tends uniformly to zero as H grows with s<=1. If x=s ell<=2 sqrt(H)-D(s+H^(-1/2)), then

    R-s ell^2/4=(2 sqrt(H)-x)(2 sqrt(H)+x)/(4s)
               >= (D/2)(sqrt(H)+1/s)=(D/2)J.

Consequently both terms in (5), and the finite E_N v^N output bound, are at most exp(-(D/2-C)J) relative to their baseline energies; choose D large enough to dominate the tail inverse cost as well. The high-high and low-far estimates remain exp(-theta R+O(J)) and exp(-3R+O(J)), and hence also dominate the inverse cost for large H. The truncation estimate is unchanged. The small-z region already proved separately handles z=0. Taking H_0 large guarantees the lower endpoint is positive and the inequalities hold uniformly, not only along a particular sequence.

For the upper half use the cardinal-corrected polynomial in the companion note with k=floor((2 sqrt(H)+D(s+H^(-1/2)))/s). Here L>=k, sk->infinity as H grows, and the error Z in its estimates is bounded by exp(C J), for H large depending only on the chosen fixed D. More explicitly k=O(sqrt(H)/s), sk<=3 sqrt(H) for H sufficiently large, and log(k+2)<=C J, so C can be chosen independently of D after taking H large. The margin

    sk^2/2-2R >= 2(D-1)sqrt(H)+2D/s

follows from sk>=2 sqrt(H)+D(s+H^(-1/2))-s. Thus T_0/W<=exp(-c J) for D large enough; T_1 and T_2 are smaller still. The exact root-ratio sum for j<=k/2 is dominated by a geometric series with rate exp(-sk/4), hence tends uniformly to zero with H; the large-j part costs exp(C/s) but gains exp(-sk^2/4+O(sk)), which dominates since H is large. The remaining linear and higher-order errors cost exp(-R+C J), again small. Hence the negative value -W+o(W) persists for the entire upper range, without imposing an upper bound on L or t/s. Increase H_0 as needed.

The constants are not optimized numerically. This quantitative window will serve as the starting region for studying rank-two crossing as q decreases to one; in particular if s^3 log rho is large it confines L=log_q(z/rho) to a bounded neighborhood of 2 sqrt(B).

## Scope

Together with the companion upper proof this yields a sharp asymptotic leading constant on both the first and maximal feasible frontiers as s->0, s log rho->infinity, uniform over the physical K range. The fixed-q connectedness theorem cannot directly establish this because its constants need q>=q0>1. We do not infer connectedness from the squeeze; the quantitative result above confines every possible nontrivial reentry to an absolute O(s+H^(-1/2)) window in log(z/rho). The finite positive-H crossover, sharper offsets and the sign of a possible boundary crossing remain open. No original-problem count. Independent review and external priority pending.
