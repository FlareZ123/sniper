# All-depth narrow-deficit aggregate for the actual nonsquare chamber

Agent 59, 2026-12-15, issue #6351. New exact partial theorem; no claim of an eventual full cancellation or new original count.

## Scope and notation

Use Agent66's exact reciprocal chart, [reciprocal-nonsquare-agent66.md](reciprocal-nonsquare-agent66.md), frozen blob 3b25fef89c9052da596a106940adcf2632b937d8, and Agent4's [combined-depth-zero-bands-agent4.md](https://github.com/FlareZ123/sniper/blob/63a730c8935b72ee395911868be8970d0581469a/problems/overpartition-missing-integer-dyadic/im-results/combined-depth-zero-bands-agent4.md), frozen blob a2e9bdf5b794a2a905446aa9d35272daf38194a5. In particular C_m is the actual chamber count at 2^(2m+1), W_m = sum_{k=0}^7 C_(m+k) modulo two, and Q1 at k=4 requires eventual vanishing of W_m on this ray and the separate square ray. All results below are on the actual stable allocations of A66, not hypothetical digit sequences.

For r>=i>=1, set t=r-i, H=2^r, z=c*2^i, X=sqrt(2)*z, a0=sigma*a a signed odd integer. The chart has positive odd c,b, 0<b<X, and x=(H-a0*b)/c a positive odd integer with x>2^(i+1)*|a0|. Equivalently

    gcd(b,c)=1, b*a0 == H (mod c),
    -H/(2z-b)<a0<H/(2z+b), a0 odd.                (1)

The coprimality is forced by the determinant and H a power of two. Conversely the congruence and oddness make x integral and odd; the strict interval is exactly the x bound. Write y=2^i*|a0|, A=x^2-2y^2, B=2z^2-b^2, p=sigma*x*b+2yz and Q=2^(r+i).

The new narrow region is

    s=m-2r-i >= 1.                               (2)

It strictly contains the whole moving first band 3r<m (and includes additional positive-depth allocations beyond it). Let F(m,r,i) count stable original allocations whose original B threshold is not yet active. All such allocations in (2) are admissible, since h=m-r-i=r+s>=i+1. Define

    E(m,M)=sum_{1<=i<=r<=M, 2r+i<m} F(m,r,i).

We prove an exact all-depth formula for E, including all odd c, with polynomial bit complexity in m, not merely a fixed-(t,c) screen.

## 1. Complete signed-parameter elimination in the narrow region

For any stable allocation in (2),

    original B hit is INACTIVE iff
    0 < c*2^s*(X-b) < 1.                          (3)

In particular this criterion is independent of a0, and a qualifying reduced b/c is a lower regular continued-fraction convergent of sqrt(2)*2^i. The claim is exact, with no exception at finite indices.

Proof. From (1),

    |a0|c < 2^t/(2-sqrt(2)) < 2^(t+1),
    a0>0 implies a0*c < 2^(t-1).                 (4)

Thus c<=floor(2^t/(2-sqrt(2))). A66's threshold is 2^h*B>sqrt(2)*Q+|p|. As in A4, multiplying by c and using c|p|=|Hb+a0 B| gives the two simultaneous requirements

    (S-a0)(X-b)>H, (S+a0)(X+b)>H,
    S=c*2^h=c*2^(i+t+s).

The second is automatic: S>=4c*2^t, |a0|<2^(t+1)/c and X+b>sqrt(2)c*2^i. The coefficients are positive. All cutoffs here are irrational, so equality cannot occur. Let

    D=c*2^s*(X-b), Y=c^2*2^(i+s), N=c*2^s*b+1.

Inactivity is D(1-a0/S)<1, whereas the nominal test is D<1. Also sqrt(2)Y-N=D-1; Y is divisible by four and N is odd.

If a0<0, put u=|a0|/S. Disagreement requires 1/(1+u)<D<1, so 0<N-sqrt(2)Y<u/(1+u)<u. Since uY<2 by (4) and Y>=4, u<1/2. Hence

    0<N^2-2Y^2<2 sqrt(2)Y*u+u^2<4 sqrt(2)+1/4<7.

The integer on the left is 1 modulo eight, so equals 1. But N=1 modulo b forces b | 2Y^2. Since b is odd and gcd(b,c)=1, this forces b=1, impossible for D<1 because X>=2sqrt(2), c*2^s>=2.

If a0>0, put u=a0/S. Disagreement requires 1<D<1/(1-u), so 0<sqrt(2)Y-N<u/(1-u). Here uY<1/2 and u<1/8 by (4). Since N>0,

    0<2Y^2-N^2<2 sqrt(2)Y*u/(1-u)<8 sqrt(2)/7<7.

The integer is 7 modulo eight, a contradiction. This proves (3). For the continued-fraction statement, divide (3) by c^2*2^s to get 0<sqrt(2)*2^i-b/c<1/(c^2*2^s)<=1/(2c^2). Apply the classical Legendre convergent criterion to the reduced fraction.

A useful further cutoff is automatic: B is a positive integer 7 modulo eight, since z is even and b odd. Under (3),

    7<=B=(X-b)(X+b)<2 sqrt(2)*2^(i-s).

Thus i>=s+2, equivalently 2t<=4r-m-2. In particular no narrow deficit exists for 4r<m+2. This is a uniform depth-dependent bound, without a fixed-modulus restriction.

## 2. Telescoping every determinant layer at a fixed i

For positive integer H and fixed reduced b,c and z=c*2^i, let L(H) be the number of ALL signed integers u (including zero and evens) satisfying

    -H/(2z-b)<u<H/(2z+b), b*u==H mod c.

With lo=-floor((H-1)/(2z-b)), hi=floor((H-1)/(2z+b)) and v=H*b^{-1} mod c (v=0 for c=1),

    L(H)=floor((hi-v)/c)-floor((lo-1-v)/c).       (5)

For even H, the even members are exactly twice the members of L(H/2): both interval inequalities scale by two, and 2 is invertible modulo odd c. Therefore the number of odd members is L(H)-L(H/2). No nonzero or sign exception arises.

For each i<=M put

    T=min(M-i, floor((m-3i-1)/2)).

Skip negative T. List all positive odd numerator/denominator convergents b/c of sqrt(2)*2^i with

    c<=floor(2^T/(2-sqrt(2))),
    0<c*2^(m-3i-2T)*(X-b)<1.                    (6)

Every candidate at any t in [0,T] occurs in this list: both denominator cap and threshold become weaker as t increases. For each listed pair find by binary search the least t0 in [0,T] for which the nominal cutoff (3) holds (with s=m-3i-2t). Then its total contribution over all t is exactly

    L(2^(i+T))-L(2^(i+t0-1)).                    (7)

This follows by summing the odd count L(2^(i+t))-L(2^(i+t-1)). One need not impose a separate lower cap on t: if c is too large for a stable odd member, the corresponding difference is automatically zero. Equation (7) remains valid at t0=0 because i>=1.

Sum (7) over i and the candidate list to obtain E(m,M) as an INTEGER, not just modulo two. Regular convergent denominators grow at least at Fibonacci rate over pairs of steps; the cap is O(2^T). The exact quadratic-surd recurrence uses O(m)-bit integers and O(m^2) total CF steps across i, followed by logarithmically many threshold tests and a constant number of AP counts per surviving candidate. All comparisons are integer squares: with k=c*2^s, (3) is exactly b^2<2z^2 and 2(zk)^2<(bk+1)^2. Thus this is a polynomial-bit-time evaluation of the entire narrow block, without b enumeration, determinant-layer enumeration, or assumptions about digit distribution.

## 3. Entire moving first band, all depths

Put R=floor((m-1)/3), so E(m,R) is precisely the sum of ALL first-band deficits, extending A4's depth-zero J(m). For each i<=R, T=R-i and s_R=m-2R-i>=T+1. At most ONE reduced pair b,c occurs in (6). Indeed for two distinct lower approximants b/c,b'/c' with c<=c', their distance is at least 1/(cc') but strictly less than 1/(c^2*2^s_R), so c'/c>2^s_R. This contradicts c'<=floor(2^T/(2-sqrt(2)))<2^(T+1)<=2^s_R. Thus the whole moving first band needs at most R candidates and at most two AP counts per candidate.

There is also an exact simplification of the stable interval for each qualifying pair in this first band:

    -2^t/(c(2-sqrt(2))) < a0 < 2^t/(c(2+sqrt(2))).    (8)

To prove equivalence of (1) and (8) under (3), take an odd congruent a0 satisfying either of the two stable intervals; then |a0|c<2^(t+1). Compare the odd integer x=(H-a0*b)/c with x*=(H-a0*X)/c at the even threshold 2^(i+1)|a0|. Their absolute difference is

    |a0|(X-b)/c < 2^(t+1)/(c^3*2^s) <=1,

since 3r<m gives s>=t+1. The integer x is at least unit distance from the even threshold; thus x and x* lie on the same strict side. This proves equivalence.

For c=1 the interval (8) has irrational endpoints and exact length 2^(t+1), because 1/(2-sqrt(2))+1/(2+sqrt(2))=2. It contains exactly 2^t odd integers. Consequently **every positive-depth modulus-one first-band deficit is even**, for all m,r,i, and the entire c=1 parity in E(m,R) is exactly A4's J(m). This is an actual all-depth sector cancellation, not an isolated aperiodicity observation.

The remaining c>=3 contribution is not automatically even. For example, at m=274, R=91, the exact algorithm gives precisely two odd candidate contributions:
* i=88, t=3, c=5, b=2188389491202583590575466337, t0=T=3, contribution 1;
* i=91, t=0, c=1, b=3501423185924133744920746139, t0=T=0, contribution 1.

The first has the signed allocation a0=-1. All other candidates contribute even counts. Thus J(274)=1 mod2 but E(274,91)=0 mod2. This is an exact finite cancellation inside the combined first band; it is not an eventual assertion.

## 4. Insertion into the actual eight-window

Let L0=floor((m-1)/2). For r<=L0 all original allocations are admissible at every n=m,...,m+7 and the stable baseline sums to eight times its count. A66's reciprocal companions for those r also vanish from the window. Hence A66 equation (1) gives the exact residual, modulo two:

    W_m = d_(m-1)+d_(m+7)
          + sum_{k=0}^7 E(m+k,L0)
          + sum_{k=0}^7 sum_{i<=r<=L0, 2r+i>=m+k} F(m+k,r,i)
          + sum_{r>L0, theta in T_r} w_m(r,tau_B)
          + sum_{r>L0, theta in T_r, i<r} w_m(r,tau_A).

Here r<=m+6 in the last two sums and d_j=floor(sqrt(2)*2^j) mod2. For m>=15, every moving first-band r<(m+k)/3 lies in the shared r<=L0 range. Thus E includes all first-band depth-zero and positive-depth deficits together, and additionally removes every narrow positive-depth region 2r+i<m+k within the shared block from exponential enumeration. The remaining broad deficits have r>=(m+k)/3 and i>=m+k-2r, while the top layers retain the original and reciprocal activation weights. No part of those remaining sums is silently discarded.

This is a new exact decomposition and actual cancellation theorem. It does NOT prove that the all-depth first-band parity is eventually periodic or nonperiodic, nor that the full W_m ever vanishes eventually. The broad deficits and top-layer contributions remain the central unresolved proof obligations. The finite m=274 example shows why treating aperiodic depth-zero J in isolation cannot settle even its first-band complement.

## 5. Reproduction

Run python3 sims/narrow_deficit59.py from the dossier. Exact local PASS: 2,439 literal stable allocations; 35,187 independent original norm-threshold comparisons, including every stable signed a0; 280 aggregate checks; 28 larger telescoped/untelescoped CF comparisons through m=777, including the complete first-band modulus-one parity and m=274 cancellation. No floating point.

Lean sims/NarrowDeficit59.lean with Lean 4.36.0-rc2, --trust=0 --error=hasSorry -DwarningAsError=true: nine strict declarations PASS with only propext, Classical.choice, Quot.sound. In particular the odd-square residue, both near-Pell residue alternatives, coprime numerator exclusion, actual signed interval/congruence doubling, monotone exponent and integer rational gap are kernel checked. The real inequalities, CF theorem, finite-set counting and entire source bridge remain mathematical prose, not end-to-end formalized.

Independent mathematical review and scoped external priority assessment remain pending. No new complete-original result count.
