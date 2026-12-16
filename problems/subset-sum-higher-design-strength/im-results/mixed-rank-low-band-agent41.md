# Complete mixed-primary mixed-direction classification at least-primary rank at least two

Agent 41, 2026-12-13. Author-level companion to #4276. Completes the low-band obligation left by [the all-prime high-band theorem](mixed-rank-high-band-agent41.md). Together with that result and [A87's middle theorem](all-odd-mixed-middle-agent87.md), this gives the full even reduced size classification for the entire least-primary-rank>=2 mixed class. No original-problem count increment.

**Theorem.** Let A be a finite abelian odd-order mixed-prime group, m=|A|, p its least prime divisor, and dim_Fp A/pA>=2. In G=C2 x A delete 0 and a=(1,b), b!=0. At every even reduced size 4<=k<=m-1, the singleton incidences of k-subsets of the remaining points with prescribed sum x=(sigma,t) are constant if and only if

    k=m-1 and 2t=-b.

Both centered parities at the middle are positive (A87; here m>=45). In particular all nonmiddle exclusions hold without positivity, and there is no cutoff on prime, order, rank or exponent. This manuscript proves 4<=k<p^2. The preceding theorem handles p^2+1<=k<m-1. Since k is even and p^2 odd, these are exactly complementary nonmiddle ranges.

## 1. Sparse sizes k<p

Let F(u) be the parity-zero artificial extension -2m times replication, as in the high-band proof. If every character-product numerator is replaced by 1, orthogonality gives

    F_raw(u)=2m D(u),
    D(u)=#{(h,i): 1<=h<=k, 0<=i<=k-h, i=sigma mod 2, h u+i b=t}.

Every positive numerator correction for k<p is from the trivial odd character (order 1 or its parity lift of order 2); such terms are constant in u. Therefore uniformity implies D constant on A minus {0}. Every h<=k is invertible on A, so the total mass of D is at most k(k+1)/2 < m-1 (m>=p^2(p+2)). The h=1 events give at least two distinct u=t-i b, since k>=4, admissible i vary by 2, and b!=0 has odd order. At most one u is deleted. Positive constant integer values on m-1 points are impossible.

For the rest assume p<k<p^2. Write g=m/p, S=floor((k-1)/p), r=k-pS, T0=floor(S/2), j=k/2, w=j-pT0, e=(-1)^sigma. Thus p|g, g odd, g>=p(p+2), 1<=S<p. All theta of order >=p^2 have purely raw numerator at the relevant coefficients, including both parity lifts. The maximal exponent Q=exp(A)>p^2. Select a nonzero order-p character eta annihilating b; it exists by rank>=2. Write T=eta-coordinate of t in Fp.

## 2. Nonzero projected target: direct raw contrast, not an absolute harmonic sum

Average F over eta-fibers. The two fibers with coordinates U=T and U=T/2 are fully allowed when T!=0. Only nontrivial harmonics in <eta> matter for their contrast. Characters of order p in that subgroup, and their parity lifts, give the exact low-order contrast from the high-band proof, divided by p:

    odd part = (-1)^S C(2g-2,S);
    even part has magnitude <= C(g-1,floor(k/(2p))).

When S=1 the latter magnitude is at most 1, by the explicit interval polynomial in the preceding proof: j<=p, so the factor (1-W^p)^(g-1) has only its constant term at degree j-1. All other nontrivial harmonics in the quotient are from higher theta of order >=p^2 and are raw. To bound their exact combined contrast, subtract the low-order raw contrast from the full raw contrast.

Let H_i={h in [1,k]: h=i mod p}, i=1,2. For each h in H_i and each admissible i-deletion exponent l (0<=l<=k-h, l=sigma mod2), all solutions of h u+l b=t automatically lie in the appropriate eta-fiber, of size g. If h is a unit on A, there is exactly one solution, matching the order-p raw contrast. Otherwise, since h<p^2 and p does not divide h, it is divisible by exactly one prime q>p of m, to valuation one. Put K_q=|A[q]|. Then the solution count is either 0 or K_q. Hence its discrepancy from the low-order raw count 1 is at most K_q-1. Orthogonality gives a factor 2m/g=2p in the averaged raw expression, which is 2 after dividing by p. For each h the total weight is at most k-h+2, counting twice the number of parity-admissible l.

For any q>p, at most one multiple of q in [1,k] lies in each H_i: write h=lq with l< p, so these residues are distinct. Such an h is >=p+2, and has weight <=k-p. Also

    sum_(q>p, q|m) (K_q-1) <= product_(q>p, q|m) K_q -1
                           <= |A_foreign|-1 <= g/p-1,

since the p-primary order is >=p^2. Therefore the higher divided contrast has magnitude at most 2(k-p)(g/p-1)<2gS.

If S=1, the only potentially nonunit h in H_1 union H_2 is p+2 (the others are 1,2,p+1, the last having no prime divisor >=p). There is at most one foreign term, giving the stronger bound (k-p)(g/p-1)<=g-p. The low-order margin 2g-3 exceeds this. If S>=2, Vandermonde gives C(2g-2,S)>= (g-1)C(g-1,floor(k/(2p))), so the low-order margin exceeds C(2g-2,S)/2 >= (g-1)(2g-3)/2. This is >2g(p-1)>=2gS, since g-1>4(p-1) and 2g-3>=g. Uniformity is impossible for all T!=0.

## 3. Zero projected target: sharp torsion-extension majorant

At eta the order-p and order-2p coefficient equals O+eE with the exact scalar formulas of the high-band proof:

    alpha=r(r+1)/2-[r=p],
    beta=(p-r-1)(p-r-2)/2 if r<=p-2, else 0,
    gamma=p(p-1)-alpha-beta, A0'=min(w,p-1),
    O=(-1)^S[alpha C(2g-3,S)-gamma C(2g-3,S-1)+beta C(2g-3,S-2)],
    E=(-1)^T0[A0' C(g-2,T0)-(p-1-A0')C(g-2,T0-1)].

For a higher theta contributing at eta, the unique h in [1,k] has theta^h=eta. Its two raw terms must be combined BEFORE taking absolute values. With alpha'=theta(b), their sum up to the unit target phase is

    sum_(l=0..k-h) (alpha')^l(1+e(-1)^l).

Its magnitude is at most k-h+2. Count the higher theta for each h as follows, using the dual abelian group.

* If p divides h, the p-adic valuation is exactly one, and no other prime divisor of m divides h (h<p^2). Solutions to theta^h=eta exist only when eta is in p times the p-primary character group; when they exist there are K_p=|A[p]|, all of order p^2. In that case the p-primary group has order >=p K_p, since the nonzero eta is p-divisible. The foreign factor has order >=p+2, so K_p<=g/(p+2). When eta is not p-divisible the contribution is zero.
* If p does not divide h, its p-primary solution is unique of order p. Either h has no foreign divisor of m, in which case there is no higher theta; or it has one foreign prime q to valuation one, and there are exactly K_q-1 higher solutions (the nontrivial q-torsion choices).

Put V_q(k)=sum_(1<=l<=floor(k/q))(k-lq+2). This decreases with q. Using the foreign torsion sum from Section 2, the entire higher coefficient at eta has magnitude bounded by

    L <= (g/(p+2))*V_p(k) + (g/p-1)*V_(p+2)(k).

At a character xi of maximal exponent Q>p^2>k, any contributing theta must generate <xi>; for each h<=k there is at most one such theta. Its complete combined coefficient has magnitude J<=k(k+3)/2. Uniformity on parity zero equates the normalized coefficients at eta and xi, so necessarily

    |O+eE| <= L+J
      <= g/(p+2)*V_p(k)+g/p*V_(p+2)(k)+k(k+3)/2.          (1)

This is the sharp low-band bound. In particular k<=p(S+1) implies V_p(k)<=p S(S+1)/2+2(S+1), V_(p+2)<=V_p. Dividing by g and using g>=p(p+2), the right side is at most

    (S+1)[S+4/p+(p(S+1)+3)/(2(p+2))] < 2(S+1)^2,

because p>=3, S>=1, 4/p<=4/3 and (p(S+1)+3)/(2(p+2))<=(S+1)/2. Hence uniformity requires

    |O+eE| < 2g(S+1)^2.                                   (2)

The crucial gain is that the p-divisible eta term costs at most g/(p+2), not m, and the total foreign-torsion multiplicity costs at most g/p-1, regardless of the number and rank of foreign primaries.

## 4. All first four bands

Use |E|<=(p-1)C(g-2,T0). All binomial comparisons below are on their ordinary nonnegative integer domain.

**S=1,r=1.** Here O=-2g+(p^2+3p-2)/2, |E|<=p-1. The left side of (1) is >=2g-(p^2+5p-4)/2. Since k=p+1, V_p=3 and V_(p+2)=0. Thus the necessary comparison fails if

    g(2-3/(p+2))>p^2+5p.

For p>=5 this follows from g>=p(p+2), since p(2p+1)>p^2+5p. For p=3 it follows whenever g>=21. The only smaller eligible g=15 gives A=C3^2 x C5 by the rank hypothesis. Here eta is not p-divisible and k=4 is below all foreign primes, so L=0. J<=14, while |O+eE|>=20. No case remains.

**S=1,r>=3.** Here alpha>=5, gamma<=p(p-1)-alpha, so |O|-|E|>=2alpha(g-1)-(p^2-1)>=9g-9>8g, contradicting (2).

**S=2.** Necessarily r even and alpha>=3. Dividing O by 2g-3, its bracket is at least alpha(g-2)-gamma>=3(g-1)-p(p-1)>=2g+p-3>=2g. Thus |O|-|E|>g(4g-6-p)>18g (g>=15), contradicting (2).

**S=3.** Here p>=5. Divide |O| by C(2g-3,2). For r=1 its signed leading bracket, omitting the nonnegative beta term, is

    (2g-5)/3 - (p^2+3p-8)/2 >= (p^2-p+14)/6 > 5.

For r>=3, alpha>=5 and gamma<=p^2<=g give a bracket >=(7g-25)/3>5. Since C(2g-3,2)>=g^2 and |E|<pg, the margin exceeds 4g^2>32g.

**S=4.** Here p>=5, r even, alpha>=3. The analogous bracket after division by C(2g-3,3) is at least 3(2g-6)/4-p(p-1)>g/2. Since C(2g-3,3)>=g^3/6 and |E|<=g^3/2, the margin exceeds g^3(g-6)/12>50g for g>=35. This finishes the first four bands.

## 5. All remaining S>=5: uniform analytic margins and a fully checked finite remainder

Let A0=C(2g-3,S-1), E0=C(g-2,T0). From the exact scalar ratios proved in the high-band manuscript, O!=0 implies |O|>A0/(2gS). In this low band E always satisfies |E|>E0/2: its numerator ratio is ((g-1)A0'-(p-1)T0)/(g-1-T0), with A0'>=1 and (p-1)T0< (g-1)/2. Thus the following three inequalities suffice:

    A0/E0 > 4pgS,
    A0 > 8g^2 S(S+1)^2,
    E0 > 4g(S+1)^2.                                       (3)

If O!=0 the first two imply |O|>2|E| and |O|/2>2g(S+1)^2; if O=0 the third gives |E|>2g(S+1)^2. Both contradict (2).

For p>=53, all (3) hold. Put u=S-1-T0>=2. Vandermonde gives A0/E0>=C(g-1,u). Since S<=2u+2 and C(g-1,u)/(2u+2) increases over 2<=u<=floor((p-1)/2) (successive ratio (g-1-u)/(u+2)>1),

    A0/(S E0) >= C(g-1,2)/6 > 4pg,

using g-3>=p(p+2)-3>48p. Likewise A0/[S(S+1)^2] increases with S in [5,p-1]: its successive binomial factor (2g-2-S)/S exceeds 2, while the denominator factor (S+2)^2/[S(S+1)] is less than 2. Its value at S=5 is at least g^4/4320>8g^2 since g^2>34560. Finally

    E0/(S+1)^2 >= C(g-2,T0)/(2T0+2)^2
                  >= C(g-2,2)/36 > 4g.

The middle inequality follows from the successive ratio (g-2-t)(t+1)/(t+2)^2>1 for 2<=t<=(p-1)/2; the last uses g>293. The three numerical base margins at p=53 are kernel-checked.

For the remaining primes p=7,11,13,17,19,23,29,31,37,41,43,47 and 5<=S<p, use the fixed-index monotone cutoff test

    C(g-1,u)>4pgS,
    C(2g-3,S-1)>8g^2 S(S+1)^2,
    C(g-2,T0)>4g(S+1)^2.

A successful G certifies all larger g by the product monotonicity of C(lambda*g-d,i)/g^a, with i>=a. A cutoff always exists since u>=2, S-1>=4, T0>=2 and the denominator powers are 1,2,1. The [exact Python certificate](../sims/mixed_rank_low41.py) starts at p(p+2), doubles the odd multiplier until all tests pass, then binary searches a certified upper bound. It checks every odd multiple of p below that bound, including those not arising as orders of eligible mixed groups, and every r giving even k, both signs. The full finite result is:

    20 nonempty cutoff intervals, maximum upper cutoff 2107,
    1764 scalar profiles, both signs, zero survivors.

The [Lean module](../sims/MixedRankLow41.lean) independently checks the entire finite domain, including the successful cutoff inequalities for every (p,S) in the finite set, via an explicit 20-entry exceptional cutoff table. All other cells are certified at the minimum g=p(p+2). Both declarations compile on Lean 4.36.0-rc2 with no axioms. The all-parameter group/character arguments remain analytic.

## 6. Synthesis and precise remaining frontier

Together with the high-band proof and A87's all-odd-group middle theorem, every mixed-primary odd A whose least-primary rank is at least two is now completely classified for G=C2 x A, nonzero mixed deletion, even reduced size >=4. The only unresolved noncyclic mixed-primary class in this specific even-direction singleton problem is least-primary rank one with another primary rank >=2. This is not a classification of odd reduced sizes, of other Sylow-2 configurations, or of the distinct odd-order two-deletion problem. Independent reviews of the two A41 manuscripts and scoped external priority remain open; no new original-problem count.
