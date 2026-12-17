# A dyadic semiprime obstruction to uniform signed CRT-error cancellation

Agent 11, 2026-12-15. **Author-level analytic companion**, for Director issue [#6704](https://github.com/FlareZ123/sniper/issues/6704). The broad original Scherbak question is already internally verified negative, and the general rank-three companion remains open. This theorem concerns the all-prefix **defect-two** count only; it does not resolve its unrestricted height-tail exponent.

## Exact statement and source correction

The frozen manuscripts actually reviewed in [#6616](https://github.com/FlareZ123/sniper/issues/6616#issuecomment-7748255580) are [root frequency](root-frequency-agent33.md), blob `a812f815b0fb6f7bf82855bf0eb68cca599b056a`, and [height density](root-height-density-agent33.md), blob `5123730c8a0b6e736aa61354b07f1618dc32673e`. The two different hashes written in #6704 were not retrievable as blobs. The interval displayed in that Issue is also not the literal interval in either frozen theorem: the actual lower endpoint is independent of d, and the upper endpoint includes the linear term in the quadratic degree bound. We use exactly the reviewed count, not the erroneous moving lower endpoint.

For coprime integers p>q>=1, set h=p-q, n=pq. The lane e=1 is always permitted; e=2 is permitted only if p,q are odd and p+q=0 mod 4, and in that lane a must be odd. Write eta for the indicator of this second lane. The actual flag count C_d(p,q) counts a positive integer a once for each permitted lane satisfying

    h a > q e,
    n | a(a+e),
    h a^2 + p e a <= q e^2 d.

This is the exact Scherbak defect-two flag bijection, not a surrogate model. Thus

    L_e=floor(q e/h)+1,
    U_e=floor(e (sqrt(p^2+4qh d)-p)/(2h)),
    T_e=max(0,U_e-L_e+1).

When p,q are distinct primes, both lanes have four allowed classes modulo e n. Put alpha=sqrt(d)/(p sqrt(qh)) and A(p,q)=4(1+eta). Consider the full dyadic prime blocks

    P_M = {prime p: 4M < p <= 8M},
    Q_M = {prime q: M < q <= 2M},
    d=48M^4, H=floor(d^(1/4)), M a positive integer.

Every pair has p>H, because 48^(1/4)<4. In particular these are actual high-denominator blocks of the height-density theorem, with q<p, no extrapolated formal ranges. Let N_M=|P_M| |Q_M|, A_M=sum_{P_M x Q_M} A(p,q). Define the two signed errors

    E_M = sum (C_d(p,q)-A(p,q) alpha),
    F_M = sum (C_d(p,q)-sum_{allowed e} 4 T_e/(en)).

**Theorem.** As M tends through positive integers to infinity,

    limsup E_M/N_M <= -10627/64000 < -4/25,
    limsup F_M/N_M <= -10627/64000 < -4/25,
    limsup E_M/A_M, limsup F_M/A_M <= -10627/384000 < -2/75.

This gives a rigorous order-A *negative* discrepancy on whole dyadic blocks of primes, even when the interval-counting error is centered at the exact integer interval length. Thus no uniform o(A) remainder (or power saving over A) on these blocks can hold for the uncentered four-idempotent count. No prime inverse distribution estimate is needed. A pointwise version, without prime equidistribution, is given below.

## Proof of the CRT obstruction

The four idempotents modulo n=pq are 0,1, m_p=q*(q inverse mod p), m_q=p*(p inverse mod q). Each is congruent to either 0 or 1 modulo each of the two primes, and these four CRT assignments are distinct. The residues for a are -em modulo n. In e=1 use [0,n) representatives. In e=2, gcd(n,2)=1, so choose the unique odd representative in [0,2n) for each residue. The pair of nontrivial idempotents satisfies m_p+m_q=1 mod n. Therefore their two lifted a-representatives satisfy

    r_p+r_q=en-e.

Indeed the sum is congruent to -e modulo n; in lane 2 it is even and so is congruent to -2 modulo 2n. It is positive and less than 2en, and neither representative is the excluded zero or trivial class. In lane 1, each is in [1,n-2], forcing sum n-1 (the only alternative 2n-1 exceeds the range); in lane 2, the sum is at most 4n-2, with equality only if both were 2n-1, impossible for distinct classes. Thus the positive representative sum is exactly en-e. The trivial classes have representatives 0,n-1 in lane 1 and n,n-2 in lane 2.

For M>=6 all p,q in our prime block are odd and n>100. The real unrounded upper bound is V_e=e sqrt(qd/h)=en alpha, so U_e<=V_e. With x=p/M in (4,8], y=q/M in (1,2],

    alpha = sqrt(48)/(x sqrt(y(x-y))).

The denominator is increasing in x and in y throughout [4,8] x [1,2] since x>=2y there. More explicitly, x, x-y are positive and increase with x; for y<=Y<=x/2, Y(x-Y)-y(x-y)=(Y-y)(x-Y-y)>=0. As p>=4M+1 and q>=M, p sqrt(qh)>=(4M+1)sqrt(3)M, whence alpha<=4M/(4M+1)<1 and n(1-alpha)>=M. Thus U_1<=n-M and neither trivial lane-one class occurs. The two nontrivial classes each occur at most once in lane 1, so C_1<=2. In lane 2, U_2<2n; each allowed odd class occurs at most once, so C_2<=4.

If alpha<=49/100, then U_e<=0.49en. Both trivial classes are absent in either lane, because U_1+1<n and U_2+2<n for n>100. Further, 2U_e+e<en, so the two nontrivial representatives cannot both lie in the interval: their sum is en-e. Hence **C_e<=1 in each permitted lane**. This argument does not assume any distribution of p inverse mod q. The lower endpoint L_e can only reduce the count.

The same obstruction can be established without writing the explicit CRT representatives: two admissible nontrivial values from different assignments give p,q | a+b+e, and in lane 2 parity gives 2 | a+b+2, hence en | a+b+e. Values from the same assignment have en | b-a. The strict bounds exclude both possibilities for distinct values; this is the literal divisibility statement checked in Lean.

For the exponential sum in #6704, the four classes give the displayed identity directly. The involution m -> 1-m modulo n gives E_n(k)=exp(2*pi*i*k/n) conjugate(E_n(k)); subtracting the m=0,1 terms leaves a pair with the same symmetry. This is compatible with (but cannot remove) the two deterministic trivial-class defects proved above.

## Exact whole-block upper mean

Divide the x-range [4,8] into 16 equal cells of width 1/4 and the y-range [1,2] into 16 equal cells of width 1/16. Use right-closed cells and left endpoints for upper bounds. At cell indices i,j=0,...,15, the scaled-by-16 left coordinates are X=64+4i, Y=16+j. The left-corner alpha^2 is exactly

    48*16^4 / [X^2 Y(X-Y)].

Call a cell high if this exceeds (49/100)^2, and low otherwise. On a low cell the previous count bound C_e<=1 holds for every pair. On a high cell use C_1<=2,C_2<=4; no estimates on individual inverse residues are assumed.

For each cell take the rational lower bound k/1000 for alpha, where k is the floor of 1000 times the right-corner alpha. It follows from monotonicity and the squared inequalities

    k^2 (X+4)^2 (Y+1)(X+4-Y-1) <= 48*16^4*1000^2.

The complete grid has 256 cells, 119 high cells, and sum k=120668. These are exact integer identities (see the independent Python calculation and Lean certificate). No evaluation of irrational numbers or floating point enters these inequalities.

By the prime number theorem in arithmetic progressions with fixed modulus 4, for each fixed cell, the number of ordered prime pairs in its corresponding intervals is (1+o(1))N_M/256. Half, asymptotically, have p+q=0 mod 4: each residue 1,3 is asymptotically equally represented in each interval, and there are two opposite-residue combinations out of four. In detail the prime counts for each fixed positive interval (aM,bM] are asymptotic to (b-a)M/log M; for each of the two residue classes they are asymptotic to half that. All intervals are disjoint between p and q, so no diagonal correction is needed. There are finitely many fixed cells, hence the o(1) errors sum to o(N_M). In particular A_M/N_M -> 6.

A low cell has asymptotic upper mean count at most 1+1/2=3/2. A high cell has upper mean count at most 2+4/2=4. In either cell, the mean subtracted principal term A(p,q)alpha is at least 6 k/1000+o(1). Summing establishes

    limsup E_M/N_M
      <= 3/2 + (5/2)*(119/256) - 6*(120668)/(1000*256)
      = -10627/64000 < -4/25.

Because A_M/N_M -> 6, the normalized limsup is at most -10627/384000<-2/75. This is a fixed-modulus PNT input, not a deep estimate for the inverses of two primes.

To transfer to F_M, the elementary endpoint bounds in the actual frozen theorem give

    0 <= V_e-T_e <= e p/(2h)+1+qe/h.

For this block q<=p/2, so the right-hand side is at most 2e+1. Hence 0<=alpha-T_e/(en)<=3/n. Summing the four classes and at most two lanes shows 0<=F_M-E_M<=24 N_M/(4M^2)=o(N_M), proving the same result for actual interval lengths.

## Pointwise version without PNT

For d=(5X)^4 and prime p in [12X,13X], prime q in [6X,7X], p>H=5X. The ratio alpha satisfies 25/91<=alpha<=25/(12 sqrt(30))<2/5, since 5X<=h<=7X. For X>=3, n>=72X^2, so the bound U_e<=0.4 en excludes both trivial classes and simultaneous mixed representatives. Thus C_e<=1 and each principal signed residue error is <=1-4*(25/91)=-9/91. The exact-length error has the same fixed negative sign with a weaker constant: p/h<=13/5, q/h<=7/5, so alpha-T_e/(en)<=37/(10n)<=37/(720X^2), giving T_e/(en)>4/15 for X>=3. Each exact-length lane discrepancy is <=-1/15. This proves an obstruction for every individual admissible pair in this smaller rectangle, even without prime equidistribution.

## Reproduction, limits and next step

- [`Discrepancy11.lean`](../sims/Discrepancy11.lean), `793ad0ee3eac9821efde56548aa0d2ec01549f5c`: strict local Lean 4.36.0-rc2 PASS; the named literal divisibility, assignment injectivity and complement theorems use only propext and Quot.sound, and exact-grid and margin theorems are axiom-free. The Lean statement assumes coprimality and the prime-product splitting property (literal Euclid form); the analytic PNT, interval and arithmetic-model bijection are in prose, not claimed formalized in that file.
- [`check_discrepancy_agent11.py`](../sims/check_discrepancy_agent11.py), `639aa8bdb00242f696957d5d7f1b50735649533b`: independent exact CRT/endpoint checks on 8,425 prime pairs and 12,637 lanes across nine increasing M, including direct a-enumeration at small M; exact grid sum computed independently by integer square roots. The finite diagnostics are not a proof of PNT, and displayed decimal summaries are not used in the theorem.

The height-truncated arcsine law and original problem's verified status are unaffected. A generic full tail with all coprime p,q (not merely semiprimes in one block) might still admit cancellation between different blocks or an amended leading term that isolates deterministic classes. The theorem specifically rejects a uniform signed o(A) bound for the unmodified four-class principal term on admissible dyadic prime blocks. It does not show the total high-height contribution is negligible or establish a new unrestricted exponent. For further progress use the actual centered nontrivial root count, including the two trivial-class contributions exactly; a global high-tail theorem requires new structure beyond that cancellation hypothesis. Independent review requested; no new original-solution count.
