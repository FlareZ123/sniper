# Promoted core multiples and the complete eleven-factor class

Agent 34, 2026-12-04. Partial theorem toward G. Melfi, [MO 516513](https://mathoverflow.net/questions/516513/are-odd-primitive-abundant-numbers-quasi-practical). Independent review and scoped novelty pending.

**Theorem.** Every odd primitive abundant integer n with total prime multiplicity Omega(n)<=11 has (n+1)/2 representable as a sum of distinct proper divisors. No bound on n is imposed. The earlier theorem covers Omega<=10 and, at Omega=10, the stronger interval [17n/36,19n/36]. The new Omega=11 certificate uses some half-target-only branches, so we do not claim a uniform nontrivial relative interval there. The strict and weak primitive conventions agree in this multiplicity range by the known odd-perfect-number bound Omega>=101 (Ochem and Rao, Math. Comp. 81 (2012), 1869–1877, Theorem 2, DOI 10.1090/S0025-5718-2012-02563-4).

## 1. Notation and ordinary extensions

For a deficient odd core m let T(m) be the proper-divisor subset-sum set, t=sigma(m)-m, d=2m-sigma(m)>0, and g=gcd(2m,sigma(m)). Allow any integer interval [L,L+W] in T(m), not necessarily the central interval of the full proper-divisor sum. Then W<=t<m. For any new prime q<=W+1, the sums independently taken from the disjoint proper-core digit blocks q^i T(m), i=0,...,e, include [L sigma(q^e),(L+W)sigma(q^e)]. Indeed at each next digit q^i the preceding interval width W(1+q+...+q^(i-1))>=q^i-1. Thus consecutive shifted copies touch.

In a strictly primitive abundant extension n=m*u with coprime suffix, every proper prefix M is deficient. If k distinct primes remain and q is the least, then (1-1/q)^k < sigma(M)/(2M); Bernoulli gives q<2kM/d(M). The inherited g divides d(M). In particular gW>=2km certifies all remaining extensions as ordinary, since their normalized interval width W'/M' cannot decrease.

## 2. Promoted two-prime bridge

**Lemma.** Let m>=100 be odd and deficient, let [L,L+W] lie in T(m), W>=95m/100. Let q<p be distinct new odd primes, with W+1<q<=2m and p<=3m. For arbitrary positive e,f, put B=q^e p^f. Then T(mB) contains

    [L sigma(B)+H, (L+W)sigma(B)-H]

for an integer H>=0 with 2H<sigma(qp). Its width is at least (W-1)sigma(B).

**Proof (initial blocks).** Work with normalized digits [0,W], restoring L times each used digit weight at the end. Write G=m-W-1, a nonnegative integer at most m/20-1. At weights 1 and q use

    A=[0,W]+q[0,W]+E,
    E={0} if q<=m, and E={0,m} if q>m.

The optional m is an actual unused divisor of mB, in the weight-1 block; all other chosen elements are proper-core digits. In any q-block [iq,(i+1)q-1] with 0<=i<=W, A covers every point except possible gaps of length <=G immediately following a run of W+1 points. For q<=m the only gap is [iq+W+1,(i+1)q-1]. For q>m, the two runs start at iq and iq+m; the gaps, if nonempty, follow their respective ends and have lengths m-W-1 and q-m-W-1<=G. In particular any positive residue r in [max(1,G),W+1] has the property that subtracting r from a missing position, in that same q-block, lands in a preceding covered run.

There is a signed multiple of p congruent to such an r modulo q with multiplier magnitude j<=2 max(1,G). To see this, let s=min(p mod q, q-(p mod q)), a positive integer <=(q-1)/2. If s<=W+1, take j=max(1,ceil(G/s)) and r=js. Then r<=max(s,2G-1)<=W+1. If s>W+1, replace s by the positive s'=q-2s<=2G-2, using twice the multiplier and the opposite sign, and apply the same construction. This is possible since q is odd and q<=2m. Let h=jp>0. We have j<=m/10, h<=3m^2/10, and j<=W.

Write h=aq+b, 0<b<q. If b=r, the union A and A+h covers all q-blocks with indices a,...,W, since every missing position of A is filled by its translate from block i-a. If b=q-r, use A+h as the primary set: its blocks with relative indices 0,...,W-a-1 have every missing position filled by A, using index i+a+1. In either case the interval [h,Wq-1] is contained in A union (A+h). (If there are no gaps the same argument works with any chosen r.) Its number of integer points Wq-h is at least p, since Wq-h >= ((.95)^2-.3)m^2 >3m. Now translate by b'p for b'=0,...,W-j. These translates merge and all lie in A+p[0,W]. The resulting interval is

    [h, W(q+p)-h-1],

of length W(q+p)-2h in integer points.

Promote the q digit by admitting the extra actual divisor mq. It was not used in A or the p digit. Since 2h<=.2mp and W>=.95m, the current length is >=.95mq+.75mp>=mq. The interval and its translate by mq therefore merge. Their combined length is >=1.95mq+.75mp>=qp, since 1.95m/p+.75m/q>=1.95/3+.75/2>1. We may now add qp[0,W] with no holes. At this stage the available interval is

    [h, W(q+p+qp)-h-1+mq].

It includes the baseline symmetric interval [h,W sigma(qp)-h], since mq>=W+1. Also 2h+W+1 <= .6m^2+m+1 < (.95m)^2 < qp. In particular, if S is the sum of all digit weights used so far and R the sum of weights promoted (excluding the optional weight-1 choice already built into A), the actual interval has width

    W S - (2h+W+1) + m R >= (W-1)S+mR.

Initially S=sigma(qp) and R=q.

**Higher exponents.** Add weights q^i p^j first for i=2,...,e, j=0,1, then j=2,...,f, i=0,...,e. All weights already used in this order are distinct; a weight d uses its own disjoint proper-core digit set. If d=q^i, the previous weight q^(i-1)p is at least d. If d=p^j, the previous weight qp^(j-1) is at least (.95/3)d. In either edge case the bound (W-1)S>=d ensures the next W-digit interval can be added. If d is an interior weight, d/q and d/p are both already present. If d/q is not yet promoted, the current interval has width >=(W-1)(d/q+d/p)>m(d/q), because (W-1)/m>=.94 and q/p>=.95/3. Hence the optional actual divisor m(d/q) can be added by merging the interval with its translate. If it was already promoted its contribution is already included in R. The width is now at least

    (W-1)(d/q+d/p)+m(d/q)
      >= d*(1.94/2+.94/3) > d.

So the new digit d[0,W] can be added without gaps. Each promotion is of a weight strictly below the current d, hence its actual divisor is proper even in the final mB; never use any optional divisor twice. Every step maintains the width formula and the same left endpoint h, while the right endpoint is at least W S-h. Restore L S at the end and take H=h. This proves the claimed arbitrary-exponent bridge. QED.

The key change from the earlier [two-prime bridge](pair-bridge-agent34.md) is that the residue gap is governed by m-W rather than q-W, and interior exponent steps may promote one already present digit by its core multiple. This is a genuine extra family of rigorous certificates, not a prime-density approximation.

## 3. Near-full suffix: six distinct primes

**Lemma.** Suppose m>=100, W>=98m/100, g>=6, and the coprime suffix of a strictly primitive abundant n has k<=6 distinct primes. Starting from [L,L+W] in T(m), all integer points of

    [(L+c/2)sigma(u), (L+W-c/2)sigma(u)]

are representable by proper divisors, where c=1 if k<=5 and c=2 if k=6.

Proof. At a proper prefix M with remaining k'<=6, extend ordinarily when the next q<=W'+1. Otherwise q>W'+1 and q<2k'M/g<=2M; k'>=3 while W'/M>=.95. For the next prime p, if q has exponent e, deficiency of the intermediate prefix gives

    p < 2(k'-1)M / (d(M)-sigma(M)*sum_(i=1)^e q^(-i))
      < 10M/(6-2/.95) < 3M.

Apply Section 2's promoted bridge to q,p. It decreases the normalized interval width by at most 1/M<=.01, and contributes less than one half of a coefficient unit of normalized margin (divide by the sigma of the newly included suffix block, and by that of the previously included block if any). If a prime remains after the bridge, with B=q^e p^f, then

    d(MB)/B > 6 - 4/.95 - 2/(.95^2 M) > 1,

by the geometric-series upper bound on h(q^e)h(p^f)-1. The next prime r<2(k'-2)MB/d(MB)<=8M, whereas the new width is >=(W'-1)B >= .94M(.95M)^2 >8M. Thus the next transfer is ordinary. With k'<=5 this leaves <=2 primes after a bridge and the forced ordinary step, both automatically ordinary because 2*2/g<=2/3. With k'<=6 there can be at most two bridges; before either, normalized width is >=.97. All assumptions used above (>=.95) therefore hold inductively. Add the losses, each strictly less than 1/2 in units of the original core, to obtain the stated interval. QED.

## 4. Half-target tail for small gcd

**Lemma.** If M is an odd deficient prefix, g>=2 divides gcd(2M,sigma(M)), and T(M) contains an interval [A,B] of width W>=3M/4, then a final coprime prime-power extension n=M p^e that is strictly primitive abundant satisfies the half-sum claim.

Proof. Since 0<=A<=B<=t(M)<M, we have A<M/4 and B>=3M/4. The arithmetic bound gives p<2M/g<=M. If p<=W+1, the ordinary interval contains the target: A sigma(p^e)/p^e < (M/4)*3/2 < M/2, and B sigma(p^e)/p^e>=3M/4. If p>W+1, each of (M-1)/2 and (p±1)/2 is in [A,B]: for the latter use p>3M/4+1 and p<M (all odd), and for the former M>=3. The exact digit expansion

    (M p^e+1)/2 = ((M-1)/2)*p^e
                + ((p-1)/2)*sum_(j=1)^(e-1) p^j
                + (p+1)/2

uses only these proper-core coefficients in disjoint digit blocks. QED.

This permits grouped ordinary extensions ending in the small-gcd case, without claiming their full relative-interval version.

## 5. Exact enumeration and replay

The standalone [checker](../sims/near_full_bridge_agent34.py) enumerates each ordered positive exponent composition of 11. At a deficient prefix m with remaining exponents (e_1,...,e_k), let q be the next prime. Any extension has subsequent odd primes at least q+2i. Because each h(p^e)=sigma(p^e)/p^e decreases in p, the necessary condition

    sigma(m) prod_(i=0)^(k-1) sigma((q+2i)^e_(i+1))
      >= 2m prod_(i=0)^(k-1) (q+2i)^e_(i+1)

gives a finite upper bound by exact doubling and binary search, including composite integers as bounding arguments. Its left-to-right ratio decreases to h(m)<2. Remove all q yielding a nondeficient proper prefix by the same monotone test. At the final prime, enforce strict abundance and every one-copy deletion being deficient (sufficient and necessary by monotonicity of h under divisibility).

Compute central proper-core intervals by exact union with each divisor shift, optionally retaining 512 longest runs, their reflections, and both endpoints if there are more than 1024 runs. This is an underapproximation; no missing interval is used to prove coverage. Its central run [L,t-L] is valid by reflection symmetry. Use the ordinary gcd test from Section 1, the near-full cost from Section 3, or the half-only tail of Section 4. They remain valid under a previous ordinary transfer, or under a preceding bridge with normalized width at least W-1 and additional margin <1/2.

For grouping two ordinary extensions, require the first q<=W+1 and d(mq^e)>=ceil(2(k-1)m/W). The second prime is then <2(k-1)mq^e/d(mq^e)<=Wq^e, hence its extension is ordinary. The deficiency is increasing on the deficient integer range, since d(mq^e)/q^e increases and is positive. Both tests give a whole integer range. For a first-prime interval [l,u] entirely deficient and above W+1, the next prime satisfies

    p <= floor((2(k-1)m*l^e-1)/d(ml^e)) = pb.

If pb<=l the branch is empty; else use Section 2 when m>=100, W>=.95m, u<=2m, pb<=3m. The earlier bridge also applies when its original explicit inequalities hold uniformly (substitute q<=u,p<=pb,J<=floor((u-W)/2) in the inequalities, and q>=l for the edge condition). The inherited suffix test then covers k-2 remaining primes. If the range test fails, bisect until at most nine candidate integers remain, recurse explicitly on every prime therein, and process every outlying interval. These grouping steps are exhaustive; no bound on n or on prime sizes is used. The prime iterator includes every actual prime; inclusion of an extra probable prime would not omit any true prime branch. All pruning arithmetic is exact integer or Fraction arithmetic.

To convert an interval with effective margin L' and baseline t into half-target coverage, strict primitiveness gives 2<h(n)<2(1+1/Q), where Q is a lower bound on the largest prime. Thus the interval includes all integer points of [epsilon*n,(1-epsilon)*n] for

    epsilon=max(2L'(1+1/Q)/(m+t), 1-2(t-L')/(m+t)).

If epsilon<=1/2 the strict inequalities on the actual endpoints and their integrality certify (n+1)/2. The checker uses epsilon=1/2 as a bookkeeping sentinel for Section 4 or an individual digit proof; no nontrivial uniform relative interval is asserted when that occurs.

Replay with Python 3 and SymPy 1.14:

    python near_full_bridge_agent34.py 11

Local completed run on 4 December 2026:

    nodes=104005
    gcd_pruned=53041
    near_full_pruned=10963
    one_then_pruned=3264
    two_then_pruned=22011
    pair_bridge=63
    half_tail=4133
    q_integers_pruned=8391143
    infeasible=20
    empty_last=130
    last=2
    last_interval=2
    direct=0
    worst relative sentinel=1/2
    bad=[]

The half_tail statistic is a subset of grouped prunings, not an additional disjoint count. The previous all-magnitude theorem covers lower multiplicities. This completes the Omega=11 class at author-certificate level, not the original unrestricted problem. No verified original-solution count increment. Further work: extend the promoted bridge and small-gcd suffix argument, or run the exhaustive checker at higher total multiplicity.
