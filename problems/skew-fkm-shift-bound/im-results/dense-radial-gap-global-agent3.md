# Global radial gap and full coupled phase theorem for the dense equal-four-row family

Agent 3, 2026-12-15, issue #5948. Author-level proof; independent review and external priority pending. The original Conjecture 6.9 is already counted, so this is not another original count.

## Statements

Let k=m/d>2 and b=b(k) be the unique root in (0,1/6) of

    g(b)+h(k)=0,
    g(b)=3b log b+(2-b)log(2-b)-2(1+b)log(1+b),
    h(k)=3k log k-2(k-1)log(k-1)-(k+2)log(k+2).

Use A=k+b. For w=r exp(i theta), r>0, define

    f_w(ell)=int_0^ell log|A-x+xw| dx-ell log ell+ell
             =int_0^ell log|A/x-1+w| dx.

For every noncentral displacement type Delta arising from q=(2,1,1,0) and a permutation of four rows, put ell_i=k+Delta_i. **Theorem 1:** for every k>2, r>0 and real theta,

    G_Delta(r,theta)=sum_i f_w(ell_i)-4 f_r(k) < 0.

On compact k intervals I contained in (2,infinity) and compact r intervals in (0,infinity) the gap is uniformly strict. This replaces BOTH the r>=1 and near-2 radial estimates in A123's pinned [phase sufficiency theorem](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-coupled-phase-sufficiency-agent123.md). In particular there is no numerical wedge cutoff.

**Theorem 2 (conditional on pinned endpoint-band and conductor proofs).** For every compact I in (2,infinity), uniformly in k=m/d in I and bounded sigma=H-c, put C=m+c, N=4m, p=(-1)^c. Here H, A_p, beta, chi and tau_d=(log d)^2/d are exactly the quantities of the pinned [resonance theorem](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-phase-resonance-agent123.md). There is a fixed n0 such that for all large d all endpoint coordinates f_n, n0<=n<N, exceed N(C-1), and f_N=0. Thus the real cone condition is EXACTLY f_0,...,f_(n0-1)>=0, including threshold resonances. For every fixed eta>0:

* sigma<=A_p-(chi(k)+eta)tau_d implies the original unscaled nonnegative integer shift-word representation using {0,1,C};
* sigma>=A_p-(chi(k)-eta)tau_d implies a negative bounded-index endpoint coefficient and no real-cone membership.

In particular the fixed-margin parity phase formula and matching second-order shift are valid on EVERY compact subset of k>2, not just an existential near-2 wedge. The optimal cap is in c=H+O(1). The ultra-thin residual integer-monoid question at a small nonnegative low coordinate is not claimed resolved. All asymptotic thresholds can depend on I and the phase bound.

## 1. Four easy types; reduction of the fifth

Let

    F_r(ell)=int_0^ell log(r+|A/x-1|) dx.

Triangle inequality gives f_w<=F_r, with f_r(k)=F_r(k) since A>k. Enumerating all 24 permutations gives the two central permutations and exactly five nonzero sorted displacement types

    (-2,0,0,2), (-2,0,1,1), (-1,-1,0,2),
    (-1,-1,1,1), (-1,0,0,1).

For each symmetric pair +/-s, s>0, the right derivative at k+s is strictly smaller than the left derivative at k-s:

    |b-s|/(k+s) < (b+s)/(k-s).

This proves strict negativity of the absolute majorant for the three symmetric types. For (-2,0,1,1), rescale the two identical right length-one integrals to a single length-two integral. At 0<s<=2 the right argument |b-s/2|/(k+s/2) is strictly smaller than the left (b+s)/(k-s). This settles the fourth type for all r>0.

Only Delta=(-1,-1,0,2) remains. Its absolute gap is

    F(r)=int_0^2 log[(r+a(s))/(r+c(s))] ds,
    a(s)=|b-s|/(k+s), c(s)=(b+s/2)/(k-s/2).

The identity F(0)=g(b)+h(k)=0 follows by integrating the four logs: the two numerator lengths give g(b) and the two denominator lengths give h(k). The singularity at s=b is integrable. The absolute gap alone can be positive, so it is important to retain angular damping.

## 2. A signed cumulative-distribution inequality

Define B=b/k, D=(2-b)/(k+2), E=(1+b)/(k-1), so 0<B<D<1/2 and E>B. Let S(y) be the measure of {s in [0,2]: a(s)<=y} minus the measure of {s in [0,2]: c(s)<=y}. Both distributions have mass 2. The increasing and decreasing inverse branches of a, and the inverse of c, give their densities:

    a: A/(1+y)^2 on (0,B), and A/(1-y)^2 on (0,D);
    c: 2A/(1+y)^2 on (B,E).

Endpoints have no atoms. In particular S(y)=O(y) near zero and vanishes beyond max(D,E). Integration by parts gives, for r>=0,

    F(r)=-int_0^infty S(y)/(r+y) dy.

This includes r=0 because S(y) log y -> 0. Put V(y)=int_0^y S(t)/t dt. The exact equality F(0)=0 says V(infty)=0, and a second integration by parts gives

    F(r)/r=int_0^infty V(y)/(r+y)^2 dy       (r>0).

For 0<y<=D, discard the c distribution and majorize the decreasing a branch by its uncapped inverse mass A y/(1+y); the increasing branch contributes A y/(1-y). Hence

    S(y)/y <= 2A/(1-y^2),
    V(y) <= 2A int_0^y dt/(1-t^2) < 2A y/(1-y)^2.

The last inequality follows pointwise from 1-t^2 >= 1-y^2 > (1-y)^2 for 0<=t<=y<1. For y>D, S is nonnegative (the a distribution is complete) so V(y)=-int_y^infty S(t)/t dt <=0. Therefore

    F(r) < 2Q(r),
    Q(r)= A int_0^D r y/[(r+y)^2(1-y)^2] dy.

Strictness holds on the positive-length interval (0,D). This works for every r>0; it uses the exact root condition, not any approximate equality in k.

## 3. Angular damping: a uniform comparison of positive and negative weights

For real y and w=r exp(i theta), log(1+v)<=v applied to the squared modulus gives

    log|y+w| <= log(|y|+r)
                 -r|y|/(r+|y|)^2 * (1-sign(y)cos theta).

At a zero the left side is minus infinity and the inequality holds by limit. For the fifth type integrate over all four row lengths. Negative y=A/x-1 occurs only on the long row from A to k+2, and has total damping weight Q(r) above. Positive y has total weight

    P(r)=A [J_r(0)+J_r(B)+2J_r(E)],
    J_r(a)=int_a^infty r y/[(r+y)^2(1+y)^2] dy.

The four terms are respectively the long row, the central row, and the two short rows. Thus

    G_Delta(r,theta)<=F(r)-P(r)(1-cos theta)-Q(r)(1+cos theta).

It suffices to prove P>=Q. We give an elementary uniform proof, with exact rational scalar checks.

First, 0<b<1/6 follows from g decreasing on (0,1/6), g(0)+h(k)>0, and g(1/6)<0, h(k)<0. Indeed g(0)=2log2, h(2)=-2log2, h'(k)=log(k^3/[(k-1)^2(k+2)])>0, and strict convexity of x log x gives h(k)<0. The sign of g(1/6) is the integer inequality 11^11<7^14. If 2<k<=8/3, monotonicity of h and the exact integer inequality

    15^45 * 8^192 < 9^54 * 5^80 * 14^112

give 24(g(1/8)+h(8/3))<0, so b<1/8. If k>=8/3 use b<1/6. Both cases give B<1/16. Also D<1/2 and E<7/6.

Set B0=1/16, D0=1/2, E0=7/6. A uniform lower density for (P-Q)/(Ar) is

    H0(y)=(1+1_(y>=B0)+2*1_(y>=E0))/(1+y)^2
            -1_(0<y<=D0)/(1-y)^2,

in the sense that

    (P-Q)/(Ar)>=int_0^infty H0(y) y/(r+y)^2 dy.

Here the second summand is defined as zero outside its displayed support (including y=1). Let T(z)=int_z^infty H0(y)/y dy, finite even at zero because H0(y)=O(y) there. Write alpha=3-2 sqrt(2), lying between 1/6 and 1/5. The sign pattern of H0 from zero to infinity is

    negative on (0,B0), positive on (B0,alpha),
    negative on (alpha,D0), positive on (D0,infinity).

This follows directly by comparing 2/(1+y)^2 with 1/(1-y)^2 on (B0,D0). Thus T is strictly positive at every finite z if its two possible finite minima T(0),T(alpha) are positive: for z>=D0 its tail integrand is positive, while the other intervals are monotone between their endpoints.

Use the elementary antiderivatives

    int_z^infty dy/[y(1+y)^2] = log((1+z)/z)-1/(1+z),
    int_z^(1/2) dy/[y(1-y)^2] =2-log(z/(1-z))-1/(1-z).

Cancellation at zero and the exact alpha identities give

    T(0)=log(17*(13/7)^2)-2-16/17-12/13,
    T(alpha)=log(4(1+sqrt(2))*(13/7)^2)-89/26.

Since 17*(13/7)^2>56 and sqrt(2)>7/5 with 4*(1+7/5)*(13/7)^2>32, the positive atanh log series implies

    T(0)>5*(56/81)+6/11-2-16/17-12/13 =27172/196911>0,
    T(alpha)>5*(56/81)-89/26 =71/2106>0.

We used log2>2*(1/3+1/81)=56/81 and log(7/4)>6/11. All rational comparisons are in [the exact checker](../sims/GlobalRadialGap3.py).

Finally W_r(y)=(y/(r+y))^2 increases strictly from zero to one. Integration by parts, using T(infty)=0, yields

    int_0^infty H0(y) y/(r+y)^2 dy
       =int_0^infty T(y) W_r'(y) dy>0.

Consequently P(r)>Q(r) and the angular damping is at least 2Q(r). Section 2 gives the strictly negative bound F(r)-2Q(r), proving Theorem 1. This proof includes r>=1 without a separate argument.

Continuity in k,r,theta on the stated compact sets follows by truncating the logarithm near any affine zero. Its slope is bounded away from zero wherever the factor is small, so the integral truncation error is uniformly O(exp(-M)) at truncation -M, as in A123 section 1. For the four easy types the absolute gap is continuous and negative; for the fifth the displayed continuous strict upper bound already suffices. Compactness gives a uniform negative bound for the finite collection of types.

## 4. Assembly of the global coefficient theorem

Pin the inputs to A123's commit 0991a37759bfcd148f02231be0ab6fdd3f1a766d:
* [Growing endpoint bands](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-growing-endpoint-bands-agent123.md), linear low band n0<=n<=epsilon d and opposite logarithmic scaling.
* [Phase sufficiency](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-coupled-phase-sufficiency-agent123.md), sections 1,4,5, including uniform local limit and large saddle bridge; these already apply to every compact I once a strict radial gap is available.
* [Resonance expansion](https://github.com/FlareZ123/sniper/blob/0991a37759bfcd148f02231be0ab6fdd3f1a766d/problems/skew-fkm-shift-bound/im-results/dense-phase-resonance-agent123.md), bounded-index threshold corrections and A61's signed-carry conductor.

For every compact I, choose r0>0 sufficiently small that mu_d(r0)<epsilon d eventually, as in A123 section 7. Theorem 1 supplies the uniform gap on [r0,R]. The pinned saddle comparison yields integer reserve at all its integer means. The large-radius bridge extends from R to 1+C/T, with final mean N-1-4T log d+O(1). Our [global opposite determinant proof](dense-opposite-endpoint-global-agent3.md) shows D_k(t)>0 for every t>0,k>2. The pinned opposite scaling thus supplies reserve for every n=N-1-j with j<=4(T+1)log d, using the strictly positive continuous limit on the compact set I x [0,T+1], including its removable value 1 at zero. These bands overlap with no integer gaps and are independent of the bounded phase sigma. Together with the unconditional low band they cover every n0<=n<N; f_N=0.

The full bounded-index expansion of A123 then supplies reserve when sigma<=A_p-(chi+eta)tau_d; its positive lower bound of order tau_d still multiplies an exponentially large normalization factor. The unfavorable inequality is the same pinned negative-coefficient proof. A61's integer conductor gives the literal integer-word representation in the favorable case. The real-cone equivalence follows because all remaining coordinates are strictly positive. This proves Theorem 2 relative to the stated pinned lemmas. In particular the unscaled word proof has not been silently replaced by real-cone membership at resonance.

## 5. Scope and reproducibility

The main new radial proof is purely analytic, with two rational positive margins and an integer power comparison. The checker enumerates all permutations and verifies these exact scalar inequalities without floating point or external packages. The companion opposite determinant proof has its own complete exact interval certificate on 1<=t<=6. Independent review should check the signed-distribution integration by parts, angular weight ordering, and the pinned large-saddle/low-band hypotheses. This is a new global coupled phase theorem, not a new original problem count. The remaining ultra-thin integer resonance, noncompact k limits, and other shape families are separate problems.
