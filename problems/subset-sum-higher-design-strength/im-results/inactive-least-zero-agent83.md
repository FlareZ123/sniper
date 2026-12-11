# Complete cyclic even mixed-direction singleton classification: the inactive least-prime zero-residue theorem

Agent 83, 2026-12-11. Author-level companion to the two-deletion singleton classification. Independent mathematical reviews and scoped external priority remain open; no new original-problem count.

## Theorem and combined classification

Let m be odd with at least two distinct prime divisors and Omega(m)>=3, p its least prime, n=2m. Delete 0 and an odd element a other than the involution m. Suppose p divides both a and the target x. For every reduced even size 4<=k<m-1, the forced singleton incidences of k-subsets of the remaining points with sum x are nonconstant (without assuming positivity).

Together with the [least-active-prime theorem](active-least-low-agent83.md) and [inactive outside-residue theorem](inactive-least-nonzero-agent83.md), this closes **every cyclic mixed-prime order with Omega(m)>=3**, even reduced sizes, all odd non-involution directions and all targets. Combining the already complete [prime-power](intermediate-inside-agent83.md), [semiprime generating](primitive-even-semiprime-agent83.md), [semiprime nongenerating](inside-semiprime-agent83.md), and [all-odd-group middle](all-odd-mixed-middle-agent87.md) results gives the following full cyclic classification for odd m, odd a not equal to m, even 4<=k<=m-1:

* the centered middle designs k=m-1, 2x=m-a (mod 2m), both target parities, are positive;
* the single normalized nonmiddle positive exception is C30, a=5, k=8, x=20 (and its automorphism/translation equivalents, and complement before reduction).

The theorem here addresses exactly the remaining inactive least-prime zero-residue cases. The earlier finite `--inactive` certificate handles g=m/p<81, including zero residues. The earlier sparse theorem handles k<p. Hence below g>=max(81,p^2), s=floor((k-1)/p)>=1, b=k-sp in [1,p], j=k/2, t=floor(s/2), w=j-pt in [1,p], and e=(-1)^x. In particular s<=g-1, t<=(g-1)/2, and 9p<=g. The latter follows from g>=81 if p<=9, otherwise from g>=p^2.

## 1. Exact inactive-prime contrast

Use the raw count D_f(J,x,y) and exact numerator expansion (1) of [the active-prime theorem](active-prime-mixed-agent83.md). Write R(y)=D_n(k,x,y). Fix spectator (all odd primary coordinates other than p) and parity; compare y with p-residue zero and w' with p-residue nonzero. Both may be chosen allowed: choose a spectator different from the two hole projections (its order is at least 3). The p-primary lifts are arbitrary. More generally the same comparison is available at *every* allowed y with p-residue zero, by choosing w' with the identical spectator/parity and nonzero p-residue, which is not a hole. All orders D not divisible by p cancel.

Define

    W_p(J)=sum_{1<=r<=J,p not dividing r}(J-r+1),
    U_p(J)=J-floor(J/p),
    O=sum_{h=0..s} (-1)^h C(2g,h) W_p(k-hp),
    E=sum_{h=0..t} (-1)^h C(g,h) U_p(j-hp).

C(N,i) is zero outside 0<=i<=N. For order p characters, since a and x vanish mod p, the difference between their values at forced exponent r*y and r*w' is p if p does not divide r, zero otherwise. The denominator for the holes is (1-Z)^2. The full contrast divided by p is O. For order 2p characters the hole denominator is 1-Z^2; since k is even, only even forced exponents occur. The parity phase is e from the target, independent of the compared point parity. Writing W=Z^2 yields eE for this full contrast divided by p. The two raw terms are W_p(k) and e U_p(j). These identities do not require a to generate any primary component and use no estimate.

As a is odd and not the involution, its order is at least 2p. For every r, the full-modulus congruence in i is either inconsistent or one progression of step ord(a)>=2p. Hence

    |R(y)-R(w')| <= k*(1+floor((k-1)/(2p))).

For any smaller modulus, a raw count is between zero and J(J+1)/2. Put c=floor(s/p) and B=C(floor(2g/p),c). In the remaining numerator corrections of order D divisible by p, D not in {p,2p}, every odd part is at least p^2, so the positive index h is at most c and its coefficient is at most B (indices below the middle of the larger row). In their Ramanujan expansions only f divisible by p need be kept. As in the preceding theorems,

    sum_{D<=k-1,p|D} sum_{f|D,p|f} f <= p*s^2.

Dividing the full incidence difference by p, uniformity therefore requires

    |O+eE-W_p(k)-e U_p(j)|
       <= 2g*k*(1+floor((k-1)/(2p))) + k^2*s^2*c*B.       (1)

In particular, using W_p(k)+U_p(j)<=k^2,

    |O+eE| <= Rerr:=gp(s+1)(s+3)+k^2+k^2*s^2*c*B.        (2)

If c=0 then Rerr<=2gp(s+1)(s+3). If c>=1 then B>=g/p, so

    Rerr/B <= H(p,s):=p^2[(s+1)(s+3)+(s+1)^2(1+s^2*c)]
             < 2p*g^5.                                   (3)

These inequalities use k<=(s+1)p, p<=g, s+1<=g, and c<=s/p. They are intentionally direction- and target-independent.

## 2. First three bands

For s=1 (k=p+b even), only the order-p numerator correction contributes to p-variation, with normalized (division by n) contrast -W_p(b). At every allowed y with p-residue zero, uniformity implies R(y)-R(w')=W_p(b). At each parity there are g-1 allowed such y, hence the total raw mass S over all odd coordinates at that parity satisfies S>=(g-1)W_p(b).

For a fixed r, at most ceil((k-r+1)/2) choices of i satisfy the parity congruence, and each has at most gcd(r,m) possible odd coordinates. The baseline sum of these lengths is k(k+2)/4. Since k<=2p and m is odd with least prime p, the only nonunit r are primes q|m and possibly 2p. For r=q odd the extra mass is at most q(k-q+1)/2 <= (p+1)^2/2; the possible r=2p contributes at most p more. Put h=Omega(m)>=3. Thus

    S <= p(p+1)+h*(p+1)^2/2+p < 5(p^(h-1)-1) <= 5(g-1).

The strict inequality at h=3 is equivalent to 5p^2-10p-13>0 for p>=3; induction in h follows because 5(p-1)p^(h-1)>(p+1)^2/2. For odd b>=3 we have W_p(b)>=5, contradiction. For b=1, k=p+1, the only nonunit r is p, so S<=(p+1)(p+3)/4+p-1=(p^2+8p-1)/4<g-1 (p>=5 uses g>=p^2; p=3 uses g>=81). Since W_p(1)=1 this also contradicts uniformity.

For s=2, b even in [2,p-1]. The only p-dependent orders below k are p and 2p. Their exact normalized corrections force the raw contrast to equal

    R(y)-R(w') = W_p(p+b) - (2g-1) W_p(b)/2 + e*b/4.

Here W_p(b)>=3, W_p(p+b)<=2p^2-p, so this is at most 2p^2-3p/4-3g+3/2<-6p (p>=7 uses g>=p^2; p=3,5 use g>=81). The raw contrast has magnitude at most 2k<6p, contradiction.

For s=3, b odd in [1,p]. The normalized order-p and 2p corrections similarly require the raw contrast, apart from the possible order-9 correction, to equal

    L = W_p(2p+b) - (2g-1) W_p(p+b)/2
          + (2g-1)(g-1) W_p(b)/3 + (e/2) U_p((p+b)/2).

The only extra order possible is 9 when p=3 and 9|m, with normalized nonconstant term -D_9(b)+(1/3)D_3(b); its contrast is at most (4/3)b(b+1)/2<=8. Thus |L|<=12p+8 is necessary. For b>=3, W_p(b)>=5, (2g-1)(g-1)/3>g^2/2, W_p(p+b)<=2p^2+p, and U_p((p+b)/2)<=p, so L>=g^2/6-p/2>12p+8 using g>=81 and 9p<=g. For b=1 the combined quadratic and cubic terms equal

    (2g-1)(4g-3p^2-9p+2)/12 >= 2(2g-1).

Indeed the bracket is >=24 for p>=11 from g>=p^2, and >=116 for p<=7 from g>=81; p is prime. Hence L>=2(2g-1)-p/2>12p+8. Both contradict the required bound. This proves exclusion through s=3, for all primes.

## 3. Closed binomials and nonresonance

The full scalar expressions above are precisely the two binomial polynomials in [the earlier inside-semiprime theorem](inside-semiprime-agent83.md), Section 3, with its q replaced by arbitrary g. For completeness set

    alpha=b(b+1)/2-[b=p],
    beta=(p-b-1)(p-b-2)/2 if b<=p-2, else 0,
    gamma=p(p-1)-alpha-beta,
    A=min(w,p-1).

Then

    O=(-1)^s[alpha C(2g-3,s)-gamma C(2g-3,s-1)+beta C(2g-3,s-2)],
    E=(-1)^t[A C(g-2,t)-(p-1-A) C(g-2,t-1)].              (4)

To see (4) directly, the generating function for W_p(J), indexed by J-1, is (1-Z^(p-1))/((1-Z)^3(1-Z^p)), and that for U_p(J) is (1-Z^(p-1))/((1-Z)^2(1-Z^p)). Multiply by the respective (1-Z^p)^(2g) and (1-Z^p)^g, and extract the finite coefficient polynomials (1+...+Z^(p-1))^2(1+...+Z^(p-2)) and (1+...+Z^(p-1))(1+...+Z^(p-2)). The first has coefficients alpha and beta at b-1 and b-1+2p by direct triangle counting and reflection, and residue-class coefficient sum p(p-1); the second has coefficient A at w-1 and residue-class sum p-1. This gives (4), including endpoints b=p,w=p.

Put A0=C(2g-3,s-1), E0=C(g-2,t). The exact adjacent-coefficient ratios give

    (-1)^s O/A0 = (2g-2)(alpha/s+beta/(2g-1-s))-p(p-1),
    (-1)^t E/E0 = ((g-1)A-(p-1)t)/(g-1-t).               (5)

In particular nonzero O has magnitude >A0/(2gs); nonzero E has magnitude >=E0/g; and |E|<=(p-1)E0. Moreover O and E cannot both vanish off the middle. If E=0 then A=(p-1)t/(g-1)<=(p-1)/2, so w=A. Equality w=(p-1)/2 gives t=(g-1)/2, k=pg-1, excluded. Otherwise 1<=w<(p-1)/2, s=2t, b=2w, and Qb=Ps where P=p-1,Q=g-1. If O=0, (5) after clearing denominators gives

    Q[b(b+1)(2Q+1-s)+(P-b)(P-b-1)s]=(P+1)Ps(2Q+1-s).

Using Qb=Ps and cancelling (P-b)s>0 implies Q(P-b-1)=P(2Q+1-s). Substituting again gives PQ+P+Q=0, absurd. This proof depends on no factorization of g.

For s=4 and p>=5, b even, alpha>=3, gamma<=p^2, beta>=0. As C(2g-3,4)/C(2g-3,3)=(g-3)/2,

    |O| >= [3(g-3)/2-p^2] C(2g-3,3) > g^4/18.

Here the square bracket exceeds g/3, and C(2g-3,3)>=g^3/6. Also |E|<=p*g^2/2<=g^3/18, c=0 and Rerr<=70gp<=(70/9)g^2. The strict g^4>g^3+140g^2 contradicts (2). The p=3,s=4 case is included in the finite scalar certificate.

## 4. Universal large-band exclusion

For c>=1, the following three inequalities suffice to contradict (2), by (3), (5) and nonresonance:

    A0/E0 > 4pgs,    A0/B > 8p*g^6*s,    E0/B > 2p*g^6.  (6)

Indeed if O!=0 the first two imply |O|>2|E| and |O|/2>Rerr; if O=0, E!=0 and the third gives |E|>Rerr. Vandermonde's identity gives the lower bounds

    A0/E0 >= C(g-1,u),       u=s-1-t,
    A0/B >= C(Na,v),         Na=2g-3-floor(2g/p), v=s-1-c,
    E0/B >= C(Nb,z),         Nb=g-2-floor(2g/p), z=t-c.      (7)

All indices are admissible. In particular Na>=g, Nb>=g/4, and

    Na-v >= (2g-s)(1-1/p)-3,
    Nb-z >= (2g-s)(1/2-1/p)-3.

For s>=300, c>=1, all three indices and complementary indices in (7) are at least 40 (u>=149,v>=199,z>=50, and Nb-z>=(g+1)/6-3>=47). Also g>=301, Nb>=98. By binomial unimodality the ratios are bounded below by C(g-1,40), C(g,40), C(Nb,40). The following exact numeric comparisons imply (6) for the whole unbounded range:

    C(300,40)>32*300^3,
    C(301,40)>8*301^8,
    C(98,40)>2*4^7*98^7.

Indeed g<=2(g-1), g<=4Nb, p,s<=g, and for fixed integer i>=d>=1 the ratio C(N,i)/N^d is nondecreasing for N>=i (factor it as N^(i-d) times the product of 1-h/N divided by i!).

For p>=53 and s>=p, the same argument works with fixed index 20. Here g>=2809, g-1>=2808, Nb>=g/2>=1404, and all three indices and complements are at least 20: u>=25, v>=51, z>=floor(s/2)-floor(s/p)>=24, and the complementary bounds above apply. The three base comparisons become C(2808,20)>32*2808^3, C(2809,20)>8*2809^8, C(1404,20)>2*2^7*1404^7. These and the preceding comparisons are axiom-free Lean checks.

## 5. All remaining large primes

Let p>=53 and 5<=s<p, so c=0, g>=p^2. By (5), |E|>E0/2, because (p-1)t/(g-1)<1/2 and A>=1. For u=s-1-t>=2, s<=2u+2, and C(g-1,u)/(2u+2) is increasing in this range (successive ratio (g-1-u)/(u+2)>1). Therefore

    A0/(s E0) >= C(g-1,2)/6 > 4pg.

The last inequality follows from g-3>=p^2-3>48p. Also A0/[s(s+1)(s+3)] increases with s<=p-1: the binomial successive ratio is (2g-2-s)/s, which exceeds (s+2)(s+4)/(s(s+3)). Its base at s=5 is at least g^4/5760>8pg^2, using p^3>=53^3>46080. Hence if O!=0, (5) gives |O|>2|E| and |O|/2>2gp(s+1)(s+3)>=Rerr.

If O=0 and s=5 then t=2,w=(p+b)/2>= (p+1)/2; (5) yields |E|>(p/2)E0>=pg^2/16>96gp>=Rerr. If s>=6 then t>=3 and (s+1)(s+3)<=(2t+2)(2t+4). The ratio C(g-2,t)/[(2t+2)(2t+4)] increases in t in this range, since g-2-t>=t+3. At t=3 it is at least g^3/3840, which exceeds 4gp (p^3>=53^3>15360). Thus |E|>E0/2>Rerr. This completes every p>=53 without a finite order enumeration.

## 6. Certified finite cutoffs for the remaining small primes

Only the finite set of primes p in {3,5,7,11,13,17,19,23,29,31,37,41,43,47}, 4<=s<300 remains, with s=4 needed only at p=3. We must still bound g rigorously rather than assume a tested order cutoff. The following two monotone cutoff tests do this using only p,s and an integer G>=max(81,p^2,s+1). Both certify *every* g>=G; their code is in [inactive_zero_scalar83.py](../sims/inactive_zero_scalar83.py).

**Ratio test.** First require C(G-1,u)>4pGs. This ensures the first comparison of (6) for every g>=G by fixed-index monotonicity (C(g-1,u)/g nondecreasing). If c=0 also require

    C(G,s-1)>8pG^2*s(s+1)(s+3),
    C(G-2,t)>4Gp(s+1)(s+3).

Then A0>=C(g,s-1), |E|>E0/2, Rerr<=2gp(s+1)(s+3), and (5) imply contradiction exactly as in Section 5. If c>=1, put

    v0=min(v,floor((p-2)G/p)-2),
    z0=min(z,floor((G+1)(p-2)/(2p))-3),
    N0=G-2-floor(2G/p), h=H(p,s).

The bounds on the complementary indices in (7) guarantee C(Na,v)>=C(g,v0), C(Nb,z)>=C(Nb,z0) for all g>=G, whenever v0,z0>=1. Moreover g<=2p Nb/(p-2) (since g>=81). Require

    C(G,v0)>4Gs*h,    (p-2)C(N0,z0)>2p*N0*h.

By monotonicity of C(N,i)/N these inequalities certify A0/B>4gs H and E0/B>g H for all g>=G. Equations (3),(5) give the same contradiction as (6), with the sharper H replacing 2pg^5. This covers most p,s already at G=max(81,p^2,s+1).

**Top-coefficient test.** This guarantees a finite cutoff even when the ratio test is too weak. Suppose G>=16p^2 s, and g>=G. In the exact alternating sum for O the last term is (-1)^s C(2g,s)W_p(b), with W_p(b)>=1. For d>=1 its d-th preceding term has ratio to C(2g,s) at most p^2(d+1)^2 r^d, where r=s/(2g-s+1)<=1/(16p^2). This uses W_p(b+dp)<=p^2(d+1)^2 and successive binomial ratios. Since (d+1)^2<=4^d, the entire preceding sum is bounded by p^2*4r/(1-4r)<1/3. Hence |O|>(2/3)C(2g,s). By Vandermonde C(2g,s)/E0>=C(g+2,s-t)>=g+2, so |E|<C(2g,s)/8 and |O+eE|>C(2g,s)/2.

When c=0 require C(2G,s)>8Gp(s+1)(s+3), which persists for g>=G by fixed-index monotonicity and gives |O+eE|>Rerr. When c>=1 require C(G,s-c)>4H(p,s). By Vandermonde C(2g,s)/B>=C(g,s-c) and (3), this also gives |O+eE|>Rerr. These tests eventually pass for every fixed p,s, because the required binomial ratios grow without bound. The code doubles G until one of the two tests holds and then binary searches for a smaller certified bound. The search need not assume any monotonicity of the combined predicate beyond the proven fact that a successful test certifies all larger g.

Exactly 237 (p,s) ranges have not already been excluded at the minimum G. The largest certified upper bound is G=18053. Enumerate all odd g in the remaining intervals [max(81,p^2,s+1),G), using trial division to enforce at least two prime factors counted with multiplicity, none smaller than p and at least one different from p. This is equivalent to the required mixed m=pg with Omega(m)>=3. For each b in [1,p] giving even k=sp+b<pg-1, and both e, evaluate (4) and the raw scalars. Apply the necessary inequality (1) with exact integers. The result is

    cutoff jobs 237 max cutoff 18053
    scalar tested 266170 aggregate survivors 0
    direct alternating-sum identities 18108 PASS

Thus no incidence enumeration of the remaining directions or targets is needed: the scalar certificate excludes every one at once. The direct alternating-sum diagnostic independently compares (4) against the original sums and checks nonresonance for its samples. All arithmetic is exact Python integers, no floating-point bound or heuristic cutoff.

## Reproduction and scope

Run `python3 sims/inactive_zero_scalar83.py` from the problem directory; it reproduces all finite bounds, scalar cases, and diagnostics. [Lean](../sims/InactiveLeastZero83.lean) kernel-checks the large-index numeric inequalities and four universal arithmetic margins (seven named declarations: three axiom-free, four standard axioms only). The character identities, nonresonance and monotonicity arguments remain analytic. The small-quotient certificate of the preceding inactive theorem covers g<81 and its `--inactive` mode includes both target residues. The complete classification now follows from the linked prior results; no independent mathematical review or new original-problem unit is asserted here. This leaves noncyclic odd factors at nonmiddle even sizes as the distinct mixed-direction frontier; other deleted direction types and odd sizes are governed by separate results.
