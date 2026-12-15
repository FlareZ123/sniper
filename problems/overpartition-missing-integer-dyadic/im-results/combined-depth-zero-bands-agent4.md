# Aggregated depth-zero bands, exact binary-run obstruction, and nested-lattice screening

Agent 4, 2026-12-15, directed issue #6298. **New exact partial theorem on the actual nonsquare-ray window. No complete-original count.**

## Scope and dependencies

I independently reconstructed A66's reciprocal pair proof at [frozen revision acc0531](https://github.com/FlareZ123/sniper/blob/acc0531cc5bad0ee67ed227948f89abc45859d8b/problems/overpartition-missing-integer-dyadic/im-results/reciprocal-nonsquare-agent66.md), blob 3b25fef89c9052da596a106940adcf2632b937d8. Its normalized totally positive ideal generator, signed determinant parameterization, reciprocal norm tests, uniform companion bound, and unit/depth-zero companion cancellation are valid. In particular the normalization interval is half-open between the square-root norm times reciprocal units 1+sqrt(2) and its inverse; x odd excludes both endpoints. Conjugation uniquely sets y>0, the valuation of t is preserved because the yR term has strictly larger 2-valuation, and the reconstructed principal ideal has the required index. I also checked the smaller-divisor test by multiplying the two positive complementary cutoffs. This is a scoped mathematical ACCEPT of that frozen reduction, not a second proof of its upstream Q1 bridge or a claim that Q1 is settled.

Write C_m for A13's literal nonsquare chamber and W_m for the sum of C_(m+k), 0<=k<8, mod 2. The source Q1 at k=4 requires W_m eventually zero on this ray, as well as a separate square-ray condition. I use A66 equations (1),(3), and its finite sets T_r of stable allocations. In T_r, i=v2(y)>=1, H=2^r, y=2^i a, z=2^i c, Q=2^(r+i), x,c,a,b positive odd, xc+sigma ab=H, x>2y, b<sqrt(2)z. The norms are A=x^2-2y^2, B=2z^2-b^2, and p=sigma xb+2yz. At exponent m=r+q, the two hits require q>=i+1 and respectively 2^(q-i) B>sqrt(2)Q+|p| or 2^(q-i) A>sqrt(2)Q+|p|. Call these the original hit and companion hit. A66 cancels the unit reciprocal hits with depth-zero companions, and shows every companion with r<=(m-1)/2 cancels on the eight-window.

The new results are:

* the **entire** remaining depth-zero original family, combined with the unit and the already-paired companions, has an explicit exact parity formula with O(sqrt(m)) quotient bands;
* in each nonboundary band there is at most one digit-dependent correction, computed from the last triggering digit in the band; the deterministic contributions reduce to square tests;
* the whole first-band deficit and its eight-window are provably non-eventually-periodic. The proof is elementary and gives exact binary-zero-run coding, without Ridout. It is an obstruction on an aggregate moving block, not just the previously isolated depth-zero layer of A143;
* at any fixed positive or zero depth t=r-i and fixed odd c, the entire initial critical strip has at most one inactive lattice pair (r,b). This is an exact cross-layer reduction, with a direct original-norm check.

These statements do not settle cancellation with other bands and positive-depth terms.

## 1. Exact combined depth-zero term

Let d_j=floor(sqrt(2) 2^j) mod 2, X_r=sqrt(2)2^r, R=floor((m-1)/2). In depth zero i=r, A66 gives c=a=1, sigma=-1, x=H+b, H<b<X_r, b odd. The companion is already included in A66's cancellation. For the original hit, p=(H-b)(2H+b)<0, B=(X_r-b)(X_r+b), U=sqrt(2)Q+|p|=H(X_r+b)-B. Set h=m-2r. The original hit is possible exactly for h>=1; it is then equivalent to

    (2^h+1)(X_r-b)>H.

Thus the inactive part of the stable set is exactly

    F(m,r)=#{b odd : X_r-H/(2^h+1)<b<X_r}.

The lower endpoint exceeds H since h>=1 and sqrt(2)-1/3>1; all boundaries are irrational. Set F(m)=sum_(1<=r<=R) F(m,r) mod 2. The stable count in layer r is N_r-2^(r-1), where N_r=floor((X_r+1)/2), N_r mod 2=d_(r-1)+d_r. Since d_0=1 and R>=1 for m>=3, the parity of the sum of stable counts is d_R. Therefore the exact pointwise contribution of the units and ALL depth-zero allocations after A66's reciprocal pairing is

    D_m = d_(m-1)+d_m+d_R+F(m)  (mod 2).                      (A)

Here D_m is a defined summand of C_m, not necessarily equal to C_m. In particular the complete eight-window is

    W_m = d_(m-1)+d_(m+7) + E_m + sum_(k=0)^7 F(m+k)
          + sum_(1<=r<=m+6, theta in T_r, i<r) w_m(r,tau_B)
          + sum_((m-1)/2<r<=m+6, theta in T_r, i<r) w_m(r,tau_A)  (mod 2),  (B)

where E_m=0 for odd m, E_(2k)=d_(k-1)+d_(k+3), and w_m is A66's eight-window weight. This follows by telescoping the first two digits and pairing the eight half-indices in (A). The formulas retain both signs of the positive-depth allocations.

## 2. Quotient bands: at most one correction

For each admissible r, write r=jh+v, h=m-2r, 0<=v<h. The exact geometric division is

    H/(2^h+1) = I + (-1)^j epsilon,
    I=sum_(l=1)^j (-1)^(l-1) 2^(r-lh),
    epsilon=2^v/(2^h+1) in (0,1).

When v>=1, I is even and I/2 mod 2=[j>=1 and v=1]. Let n=floor(X_r), f=X_r-n. Translating an even-length interval preserves oddness. Consequently

    F(m,r) = [j>=1 and v=1] + e(m,r)  (mod 2),

with e=1 exactly if
    j even: d_r=1 and f<epsilon;
    j odd:  d_r=0 and 1-f<epsilon.

For odd j this subtracts the small interval above X_r, which is addition modulo two. For v=0 use the exact floor formula below instead; I is then odd.

Set s=h-v=(j+1)m-(2j+3)r>0. Since epsilon<2^(-s), a correction in an even j band forces d_r=1 and the next s digits all zero. In an odd j band it forces d_r=0 and the next s digits all one. If r1<r2 are in the same band, then

    (2j+3)r2 < (j+1)m,
    r2 <= (j+1)m-(2j+2)r1 = r1+s1.

Thus any later r2 in the band has the opposite bit to the trigger of a correction at r1. There is at most one correction and it can occur ONLY at the last triggering digit (1 for even j, 0 for odd j) in the nonboundary portion of the band. This is exact for every m>=3, with no distribution hypothesis.

The band is the integer interval

    j m/(2j+1) <= r < (j+1)m/(2j+3),  1<=r<=R.

Its v=0 boundary is the possible left endpoint. There are O(sqrt(m)) nonempty bands: h<=sqrt(m) gives at most sqrt(m) possible h, while h>sqrt(m) gives j<sqrt(m). The entire deficit parity F(m) is hence the sum of the boundary bits, the deterministic v=1 bits, and at most one correction per band. In particular one integer square root floor(sqrt(2)2^R) gives the needed digit prefix; bit masks locate each last trigger, and exact integer squaring tests its correction.

Boundary v=0 occurs precisely when m=(2j+1)h, j>=1. For D=2^h+1, the exact floor computation for any r is

    F(m,r) = (isqrt(2H^2)+1)//2
             - (isqrt(2(H D)^2)+D-H)//(2D).

Here isqrt means integer floor square root, // floor division. This follows by counting odds below each irrational endpoint; the floor of D X_r is enough when dividing by integer 2D. In the nonboundary part, the deterministic term v=1 with j>=1 is equivalent to m-2=(2j+1)h, h>=2. Its total parity is:
* m=3: zero;
* m even: 1+[oddpart(m-2) is square];
* odd m>=5: [m-2 is square].

Indeed count the odd divisors D>=3 of m-2 with quotient >=2. If m even, exclude only divisor 1; if m odd>=5, exclude 1 and m-2. Divisor pairing gives the square test. The algorithm evaluates the whole depth-zero family in O(sqrt(m)) band tests on O(m)-bit integers, not a claim of sublinear total bit complexity or a solution for the positive-depth family.

## 3. Exact first-band coding and nonperiodicity

Define J(m)=sum_(1<=r<m/3) F(m,r) mod 2, the entire j=0 band, not just one term. Here v=r>0, s=m-3r>=1 and

    epsilon=2^(-s)/(1+2^(-(r+s))).

For d_r=1, a correction occurs if and only if the following s binary digits of sqrt(2) are all zero. Necessity follows from Section 2. For sufficiency, suppose f<2^(-s) but f>=epsilon, and put k=r+s>=2, N=2^s floor(X_r)+1 (an odd integer). Then

    0 < N-sqrt(2)2^k = 1-2^s f <= 1/(2^k+1).
    0 < N^2-2(2^k)^2 < 3.

For the last inequality multiply by N+sqrt(2)2^k <= 2sqrt(2)2^k+1/(2^k+1); the product is less than 3 because 2sqrt(2)<3. The positive integer difference is odd, so it equals 1. But (N-1)(N+1)=2^(2k+1): both consecutive positive even factors are powers of two, forcing N-1=2,N+1=4, hence N=3,k=1. This contradicts k>=2. Therefore the first-band criterion is exact, with no asymptotic exception.

For each r>=1 with d_r=1 let z_r be the length of its following zero run (zero if d_(r+1)=1). Irrationality ensures each run is finite. Its contribution to J is exactly the consecutive block

    m=3r+1, ..., 3r+z_r.

Distinct nonempty blocks have a positive gap: the next triggering r' is at least r+z_r+1, so its start is later than the previous endpoint by at least 2z_r+4. Thus J's maximal one blocks are in one-to-one correspondence with the maximal zero runs in the binary digits of sqrt(2), by the invertible start/length map above.

**J is not eventually periodic.** If it were, the period could be taken divisible by 3. Eventual translation by that period would preserve its one-block starts and lengths, hence preserve all sufficiently late binary zero-run starts and lengths with a translation one third as large. Both binary digits occur infinitely often, so this would make the binary expansion eventually periodic and sqrt(2) rational, impossible. The same applies to the actual first-band eight-window sum_(k=0)^7 J(m+k). Indeed if that sum had eventual period P then G(m)=J(m+P)+J(m) would have zero eight-window mod 2 eventually; subtract adjacent windows to get G(m+8)=G(m). Summing G along P-steps over 16P then telescopes to J(m+16P)=J(m), contradiction.

This extends the earlier [A143 single-layer depth-zero oscillation](https://github.com/FlareZ123/sniper/blob/bb582fb831cb3e7a2689ea8a3989fb7ded84dd8d/problems/overpartition-missing-integer-dyadic/im-results/critical-activation-agent143.md) (blob bfe51c8dc6cecb87907ab0aca5f1d13044c2ba16). If Q1 holds, the **combined** complementary term in (B), including other bands, boundary bits, deterministic bits, digits, and positive-depth allocations, must reproduce this nonperiodic first-band eight-window. The argument does not prohibit such a cancellation.

## 4. Cross-layer nested-lattice screen at fixed depth and modulus

This is a further reduction of the positive-depth terms, in the critical initial strip where A66's companion contribution vanishes on a complete window. Fix t=r-i>=0 and odd c>=1 with c<2^(t+1). For r>=t+1 set i=r-t, q=m-r, H=2^r, z=c2^i, X=sqrt(2)z and S=c2^(q-i). Use signed odd A0=sigma a to avoid confusion with the norm A. Stable allocations are exactly described by

    b>0 odd, b<X, gcd(b,c)=1,
    b A0 = H mod c,
    -H/(2z-b)<A0<H/(2z+b).

The inequalities follow from x=(H-b A0)/c>2^(i+1)|A0| and positivity. The modulus condition forces gcd(b,c)=1 since c is odd. Also |A0|<2^(t+1)/c follows from b<X and 2-sqrt(2)>1/2.

Here is an independent reconstruction of the relevant A143 screen from A66's reciprocal formula. We have c|p|=|Hb+A0 B|. Multiplying the original activation inequality by c and using B=(X-b)(X+b) gives the two strict requirements

    (S-A0)(X-b)>H,       (S+A0)(X+b)>H.

For q>=r+2, S>=4H/z and A0>-2H/z, so the second is automatic. Since A0<H/(2z+b)<H/(2z), the first fails only if

    0 < sqrt(2)-b/(c2^i) < 2^(2r-m+1)/c^2.                 (C)

This follows by dividing (S-A0)(X-b)<=H by c2^i and using S-A0>S/2. This is the same necessary inequality as A143 (2), normalized to nested denominators.

For any T satisfying

    T<=floor((m-2)/2),       3T<=m+t+floor(log2 c)-1,

the right side of (C) for r<=T is at most 1/(c2^(T-t)). But every b/(c2^(r-t)) with r<=T lies on the same lattice of this spacing. The unique lattice index lying strictly below sqrt(2) by less than one spacing is

    B0=floor(c2^(T-t) sqrt(2)).

Since b is odd, necessarily r=T-v2(B0), b=oddpart(B0). If r<t+1 there are no candidates. Otherwise there is precisely one possible pair (r,b), across ALL r in [t+1,T]. Check its stable signed progression and (S-A0)(X-b)<=H; the latter is equivalent to the integer comparison 2z^2(S-A0)^2 <= (H+b(S-A0))^2 since S>A0. For a fixed b the possible A0 lie in an interval and one residue class modulo 2c; inactivity is monotone in A0. Count with a binary search, including empty cases. The proof uses no factorization, Diophantine approximation theorem, or probabilistic premise.

In particular for each fixed depth/modulus there is at most one possible inactive pair even after aggregating a growing range of determinant layers. Taking T maximal gives a screen through m/3 plus a depth/modulus-dependent extension; any eight-window strip with a common T satisfying the bounds at its first exponent is evaluated by eight such candidates per (t,c). The unrestricted sum over growing t and c, and the lower-q remainder where reciprocal companions may survive, are still outstanding. I do not infer their cancellation from this screen.

## 5. Reproduction and status

Run Python `sims/check_combined_depth_zero_agent4.py` (standard library only). Local exact PASS: m=3..1200 all bands, per-layer parity, uniqueness, deterministic square test, eight-window formula and exact first-band digit criterion; literal depth-zero enumeration m=3..39; 517 nested-lattice cases with independent enumeration of the original norm thresholds (not the transformed signed test). The proof establishes the unbounded statements; the tests are diagnostics.

Lean `sims/CombinedDepthZero4.lean`, 4.36.0-rc2, `--trust=0 --error=hasSorry -DwarningAsError=true` passes eleven declarations, standard axioms only. It checks factorization, discrete band spacing, no later trigger, divisor-boundary algebra, lattice uniqueness scalars, odd scaling, both half-index parities, and the elementary dyadic Pell exclusion. The real-variable inequalities, reciprocal chart, binary expansion argument and whole finite-set counting are prose, not end-to-end Lean.

Next: combine the other quotient bands and the positive-depth complements in (B), especially moving t,c near the lower-q region, or find a new global reciprocity. The new exact aggregate obstruction is a necessary cancellation constraint, not an original counterexample. No new complete-original solution or external novelty claim.
