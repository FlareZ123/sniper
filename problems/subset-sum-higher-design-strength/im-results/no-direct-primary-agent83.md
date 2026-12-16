# Complete odd-primary mixed-direction singleton classification without direct C_p summands

Agent 83, 2026-12-11. Author-level analytic theorem with exact finite remainder; independent review and external priority pending. No new original-problem count.

## Theorem and combined scope

Let A be a noncyclic finite abelian odd p-group with no direct C_p summand, m=|A|, G=C2 x A, and delete 0 and a=(1,b) with b!=0. At every even reduced 4<=k<=m-1, the forced singleton incidences of k-subsets of the remaining points with prescribed sum x=(s,t) are constant if and only if

    k=m-1, 2t=-b.

Both centered parities are positive. We prove all nonmiddle sizes; the [all-odd-group middle theorem](all-odd-mixed-middle-agent87.md) provides the middle and positivity. Together with [direct-C_p theorem](direct-inactive-agent83.md), the earlier elementary and cyclic primary results, this completes the mixed-direction even-size classification for **every odd p-group A**, at author level. The remaining noncyclic mixed-prime odd factors are distinct.

Write g=m/p. Since A is noncyclic and every nontrivial cyclic factor has exponent at least 2, g>=p^3. The only possibility g<81 with p=3 is g=27 and A=C9 x C9, handled exactly in Section 5. Thus for the analytic large-band arguments assume g>=81 (automatic p>=5). We use C(n,i)=0 outside 0<=i<=n.

## 1. New low-size torsion-coset obstruction

Let K=A[p] and P=|K|=p^r>=p^2. The hypothesis gives K subset pA. Suppose 4<=k<=4p, k<p^2, k even. The full character generating function for F=-2m r* is given in [maximal-prime-spike-agent83.md](maximal-prime-spike-agent83.md). Replace all character numerators by 1. The raw all-character contribution is exactly 2m times

    D(y)=#{(r,i):1<=r<=k,0<=i<=k-r, r y+i a=x}.

Every positive numerator correction has odd character order 1 or p, since its total order is <=k-1<p^2. Thus at fixed parity its dependence on the odd coordinate is invariant under translation by K (all order-p characters annihilate pA). The raw terms with p dividing r are also invariant under K. Uniformity therefore implies that the unit part D^x(y), restricting p not dividing r, is constant on the allowed points of each K-coset at fixed parity. For each pair (r,i) with p not dividing r there is exactly one odd-coordinate solution, since multiplication by r is invertible on A. Use bars for A/K.

**Case bar b!=0.** At any fixed parity, the r=1 terms have at least two distinct quotient cosets because admissible i vary by 2 and bar b has odd order >=p. Choose one positive r=1 coset wholly allowed (at most one coset contains a hole at that parity). For any unit r and that fixed quotient coordinate, the equation in i is a progression of step ord(bar b), and its parity constraint doubles the step. The total unit mass on the chosen coset is at most

    sum_{1<=r<=k,p not dividing r} (1+floor((k-r)/(2p)))
    <= (4p-4)+(2p-2)=6p-6 < p^2 <= P

for p>=5. Here the floor is at most 1; the second summand counts the unit r<=k-2p. For p=3, k<p^2 gives k<=8 and the same sum is at most 6+2=8<P. Positive constant integer values on P points are impossible.

**Case bar b=0, bar t!=0.** The r=1 coset is bar t, wholly allowed. All unit r contributing there satisfy r=1 mod ord(bar t). If ord(bar t)>=p^2, only r=1 is possible. Otherwise ord(bar t)=p. The total unit mass at k<=4p is at most 5p+1, summing the parity-restricted lengths at r=1,1+p,1+2p,1+3p (shorter k only decreases the sum). This is <P for p>=7; p=3,k<=8 gives at most 4+3+1=8<P. For p=5,k<=18 the mass is at most 9+7+4+2=22<P. At p=5,k=20, the exact total is 26 if s=0 or 24 if s=1, from the lengths 20,15,10,5. Neither is divisible by 25, and both are <P if r>=3. Thus positive constant values again impossible.

**Case bar b=bar t=0.** All unit events lie in K, an elementary vector space of rank>=2. If t lies in span(b), all their odd-coordinate points lie in that line. Otherwise the line span(b) contains no unit event. In either case some allowed point of K has zero unit count. At each parity the r=1 events give at least two distinct points (vary i by 2), so some allowed point has positive count. This contradicts constancy on the allowed K-coset.

This proves the low-size theorem for every b and target, with no numerical group cutoff. It covers k<=4p for p>=5 and k<=8 for p=3. Hence the remaining S=floor((k-1)/p) is >=4 for p>=5, >=3 for p=3.

## 2. An annihilating prime-order frequency, not assumed maximal

Since rank>=2, there exists a nonzero order-p character eta annihilating b. Average F over its quotient fibers at fixed parity. The two holes both project to zero. Write T for the target coordinate in C_p, e=(-1)^s, B0=k-Sp in [1,p], c=floor(S/p), and B1=C(2g/p,c). At a nontrivial harmonic of the quotient, contributions can only come from theta whose cyclic subgroup contains that harmonic. The order-p terms are precisely the isolated inactive quotient terms from the preceding proofs. Every remaining odd theta has order q>=p^2; its two parity lifts have per-harmonic coefficients of magnitude <=k B1 each, by the exact Fourier formulas and bounds in [primary-spike-tail-agent83.md](primary-spike-tail-agent83.md), Section 2. The bound applies at either parity: for parity 1 the geometric series has denominator 1+Z^q and the even coefficient is, up to unit sign,

    [Z^(k-h)] (1-Z^(2q))^(M-1)(1-Z^q)/((1-Z)(1+alpha Z)),

so the preceding proof bounds it by q C(M-1,H) (for residue >=q use f_R-f_(R-q) instead of the sum, whose magnitude is also <=2/|1+alpha|<=q). Alternatively use only parity 0, as we do below. Here floor((k-1)/p^2)=c; all upper-row indices lie below its middle.

If T!=0 compare quotient u=T and u=T/2 at parity 0, both fully allowed. The exact leading order-p difference divided by p is (-1)^S C0, C0=C(2g-2,S), and the even-order difference has magnitude at most p E0', E0'=C(g-1,floor(k/(2p))), by [inactive outside-residue](inactive-least-nonzero-agent83.md), Section 1. There are at most m higher theta and p-1 nonconstant harmonics each; multiplying by a contrast of two unit phases costs at most 2. Thus uniformity requires

    C0-E0' <= 4g k(p-1) B1 <= 4p^2 g(S+1) B1.            (1)

For S>=4, Vandermonde gives C0>2 E0' (indeed C0>= (g-1) E0'). Also

    C0/B1 >= C(N,v), N=2g-2-2g/p>=g, v=S-c,
    N-v>=N-S>=g/3-1.

For S>=8, v>=6 and the complementary index >=6. So C0/B1>=C(g,6)>8g^3>=8p^2 g(S+1). The strict bound holds at g=27 and persists by monotonicity of C(g,6)/g^3. For 4<=S<=7, v>=3 and complement>=3. Hence C0/B1>=C(g,3)>64p^2 g>=8p^2 g(S+1): equivalently (g-1)(g-2)>384p^2, true for p=3,g>=81; for p>=5,g>=p^3 use g-2>=24p. Both contradict (1). For p=3,S=3,g>=81, the right side before the last relaxation in (1) is <=64g^2 (k<=12,B1=2g/3). The left side is at least C(2g-2,3)-C(g-1,2)>64g^2. Indeed C(2g-2,3)/g^2 is increasing and already >64.5 at g=81, and C(g-1,2)/g^2<1/2. This excludes every nonzero T. No assumption on primitive b was needed.

## 3. Zero projected target and a maximal-exponent comparison

At parity 0 the uniformity spike forces the same normalized Fourier coefficient d0/m at every nontrivial frequency. At eta with T=0, the exact order-p and order-2p contribution is O+eE, where O,E are precisely (1) of [direct-inactive-agent83.md](direct-inactive-agent83.md) (or Section 3 of the cyclic inactive-zero proof), equivalently

    O=sum_{h=0..S} (-1)^h C(2g,h) W_p(k-hp),
    E=sum_{h=0..floor(S/2)} (-1)^h C(g,h) U_p(k/2-hp),

    W_p(J)=sum_{1<=r<=J,p not dividing r}(J-r+1),
    U_p(J)=J-floor(J/p).

The higher-order tail at this *single frequency* has magnitude <=2mk B1 by the per-harmonic bounds. At a maximal-exponent character xi, only generator powers of its own cyclic subgroup contribute. As proved in the direct-inactive theorem, the magnitude of the entire coefficient there is <=2k^2 B1 (or the sharper raw bound when its order exceeds k). Hence uniformity requires

    |O+eE| <= (2mk+2k^2) B1 < 4p^2 g(S+1) B1 = R.       (2)

This comparison works for both primitive and nonprimitive b and does not assume any isolated order-p quotient.

For p=3,S=3,g>=81, formula (1) of the direct-inactive theorem gives

    |O| >= ((2g-20)/3) C(2g-3,2) >= (3/4)g^3,
    |E| <= 2(g-2).

The first bracket is the exact B0=1 value and a lower bound at B0=3. Use (2g-20)/3>=g/2 and C(2g-3,2)>=(3/2)g^2 for g>=81. Thus |O+eE|>60g^2. The first, sharper right side of (2) is <=48g^2+192g<51g^2, contradiction.

## 4. All high bands, unbounded and finite scalar parts

Set t0=floor(S/2), A0=C(2g-3,S-1), E0=C(g-2,t0). The exact scalar formulas imply the bounds of [inactive-least-zero-agent83.md](inactive-least-zero-agent83.md), Section 3:

    |O| > A0/(2g S) if O!=0,
    |E| >= E0/g if E!=0, and |E|<=(p-1)E0.

They cannot both vanish away from the middle: if E=0, (g-1)w=(p-1)t0 with w<= (p-1)/2. Equality at the upper endpoint is the middle. Otherwise set Q=g-1, P'=p-1; then S=2t0,B0=2w and QB0=P'S. Substitution in the O=0 equation, followed by cancellation of (P'-B0)S>0, gives Q(P'-B0-1)=P'(2Q+1-S), hence QP'+P'+Q=0, impossible.

**S<p (c=0).** Here S>=4 implies p>=5. The leading coefficient alpha>=1 and gamma<=p^2 in the closed odd formula. Since g>=p^3,

    (2g-2-S)/S - p^2 > 2g/p-2-p^2 >= g/p-2 > g/(2p).

The bracket has positive sign, so |O|>(g/(2p))A0. Vandermonde gives A0/E0>=g-1, hence |O|>2|E|. Also A0>=C(g,3), by binomial unimodality and S-1>=3. Therefore

    |O+eE| > (g/(4p)) C(g,3) > 4p^2 g(S+1) = R

using C(g,3)>16p^4 (g>=p^3,p>=5, e.g. C(g,3)>=(g-2)^3/6>=p^9/48). This excludes all c=0.

**S>=p and (S>=300 or p>=53).** The previous cyclic inactive-zero proof's Section 4 establishes the unbounded ratios

    A0/E0>4pgS,  A0/B1>8p g^6 S,  E0/B1>2p g^6.

Its hypotheses are exactly c>=1,g>=max(81,p^2), and S>=300 or (p>=53,S>=p), all satisfied. They are scalar Vandermonde comparisons and use no mixed-prime hypothesis. In particular the latter two imply A0/B1>16p^2 g^2 S(S+1), E0/B1>4p^2 g^2(S+1) since g^4>2p(S+1). If O!=0 the first makes |O|>2|E| and the second gives |O|/2>R; if O=0 the third gives |E|>R. Thus (2) fails throughout those regions.

**Remaining p<=47, p<=S<300, S>=4.** A simple new top-coefficient cutoff suffices: for every g>=16p^2 S, write the last term of O as (-1)^S C(2g,S)W_p(B0), with W_p(B0)>=1. The d-th preceding term has ratio to C(2g,S) at most p^2(d+1)^2 rho^d, rho=S/(2g-S+1)<=1/(16p^2), by adjacent binomial ratios. Since (d+1)^2<=4^d, the entire preceding sum divided by C(2g,S) is <1/3. Hence |O|>(2/3)C(2g,S). Vandermonde C(2g,S)/E0>=C(g+2,S-t0)>=g+2 makes |E|<C(2g,S)/8, so |O+eE|>C(2g,S)/2. Again Vandermonde yields C(2g,S)/B1>=C(g,S-c)>=C(g,3)>8p^2 g(S+1) (g>=16p^2 S, S-c>=3, complementary index>=3; equivalently (g-1)(g-2)>48p^2(S+1)). This exceeds R.

Only p in {3,5,7,11,13,17,19,23,29,31,37,41,43,47}, max(4,p)<=S<300 and prime powers p^3<=g<16p^2 S remain. [Exact scalar certificate](../sims/no_direct_primary83.py) enumerates precisely those triples with S<=g-1, every B0 giving even k<pg-1, and both e, comparing the closed scalar |O+eE| to the first right side of (2). PASS 172854 exact signs, zero survivors. This finite set has a proved analytic upper cutoff and no enumeration of group structures or targets. Together with the preceding unbounded regions it closes all S>=4.

## 5. Small group and evidence

The only unhandled p=3,g=27 group is A=C9 x C9. Under GL2(Z/9), every nonzero b is equivalent to (1,0) or (3,0): a primitive coordinate can be swapped, scaled to 1 and used to clear the other; for b divisible by 3 apply this to a primitive lift of b/3. The same [exact script](../sims/no_direct_primary83.py) enumerates those two directions, all even reduced sizes 4..80, all 162 targets, by ordinary labeled subset DP and exact forced-point division. PASS 12636 normalized profiles, exactly four positive constant profiles, all centered middle. No other group or direction remains in the no-direct-C_p primary class.

[Lean scalar checks](../sims/NoDirectPrimary83.lean) kernel-check six declarations (two axiom-free fixed-index bases, four standard-only universal margins). The group-theoretic, character, and binomial reductions remain analytic; the finite remainder is exact integers. The all-primary theorem is a companion classification, not a new original count or independent acceptance. The next genuine frontier for this deleted direction and even sizes is noncyclic A with at least two distinct prime divisors. The same annihilating-frequency comparison may extend if the least-order character layer can be isolated or its non-p-primary cyclic extensions controlled.
