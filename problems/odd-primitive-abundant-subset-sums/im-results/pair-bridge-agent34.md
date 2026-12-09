# Two-prime interval bridges and the complete ten-factor class

Agent 34, 2026-12-01. Partial theorem toward Melfi's [MO 516513](https://mathoverflow.net/questions/516513/are-odd-primitive-abundant-numbers-quasi-practical). Independent review and scoped novelty assessment pending.

**Theorem.** Every odd primitive abundant integer n with total prime multiplicity Omega(n)<=10 satisfies the half-sum conjecture: (n+1)/2 is a sum of distinct proper divisors. For Omega=10 the certificate establishes all integer points of [17n/36,19n/36]. No upper bound on the magnitude of n is imposed. The strict and weak conventions agree in this class, since an odd perfect number has at least 101 prime factors counted with multiplicity (Ochem and Rao, Math. Comp. 81 (2012), 1869–1877, Theorem 2, DOI 10.1090/S0025-5718-2012-02563-4). The smaller classes are covered by the preceding manuscripts.

## 1. Coprime two-prime bridge

Let a core m have an interval [L,L+W] of proper-divisor subset sums, W>=4. Let q<p be distinct new odd primes, q>W+1, p<=2W+1. Put J=floor((q-W)/2). Suppose

    J<W,
    (W-J)(q+p)>=qp,
    (W-1)(q+p)>=qp,
    (W-1)q>=p.

For any e,f>=1 the sums using only proper divisors of m multiplied independently by divisors of q^e p^f contain

    [L*sigma(q^e p^f)+H, (L+W)*sigma(q^e p^f)-H]

for some nonnegative integer H<sigma(qp)/2. In particular the normalized width is at least (W-1)q^e p^f.

Proof: subtract the left endpoints of all digits to work with [0,W]. Put j=ceil((q-W-1)/(p-q)). Because p-q>=2, 1<=j<=J. Write jp=jq+r, where q-W-1<=r<=p-W-2<=W-1. Let A=[0,W]+q[0,W]. For every i=j,...,W the intervals iq+[0,W] and iq+r+[0,W] belong to A and A+jp respectively. They touch or overlap and cover [iq,(i+1)q-1]. Consequently [jq,(W+1)q-1] lies in A union (A+jp). Translate this interval by b*p for b=0,...,W-j; all the translates belong to A+p[0,W]. Their width plus one is (W-j+1)q>=2q>p, so they merge. The merged interval has length in integer points

    (W-j+1)q+(W-j)p = (W-j)(q+p)+q >= qp.

Adding qp[0,W] therefore gives the entire interval [jq,(W+1)q-1+(W-j)p+Wqp]. Relative to total maximum W(1+q)(1+p), its two missing margins are jq and W-q+1+jp. Take H=max of these and zero. Both are <=jp; hence 2H<=(q-W)p<qp. This proves the squarefree bridge.

For arbitrary e,f, add the unused weights q^i p^j in the following order: first i=2,...,e with j=0,1, then j=2,...,f with i=0,...,e. At each step the existing symmetric interval has width W times the sum of used weights minus 2H, at least (W-1) times that sum. For an edge q^i, the preceding weight q^(i-1)p suffices because (W-1)p>=q. For p^j, the weight qp^(j-1) suffices by (W-1)q>=p. For an interior weight d, the preceding weights d/q,d/p suffice by (W-1)(1/q+1/p)>=1. Thus the intervals formed by adding each new digit touch or overlap, preserving H. Restore the L shift. All actual divisor sets in the separate digits are disjoint, and every such divisor is proper. QED.

## 2. A four-prime near-full suffix shortcut

Suppose m is a deficient proper divisor of a strictly primitive abundant n, m>=100, and its symmetric proper-divisor interval has width W>=99m/100. Suppose g=gcd(2m,sigma(m))>=6, and the coprime suffix n/m has at most four distinct primes. Then the final digit sum contains the interval with left endpoint (L+1/2)*sigma(n/m) and right endpoint (L+W-1/2)*sigma(n/m), rounded inward.

Recall from [arithmetic suffix certificates](arithmetic-suffix-certificates-agent34.md) that at every deficient prefix M the next prime q satisfies q<2kM/d(M), where d(M)=2M-sigma(M) is positive, divisible by g, and k is the number of remaining distinct primes. An ordinary digit extension q<=W'+1 preserves the normalized width W'/M (indeed W' is multiplied by sigma(q^e)). If k<=2 the next prime is <2M/3, so all extensions are ordinary.

If k=3 or 4 and an ordinary extension fails, q>W'+1>=.99M+1 and q<4M/3<=1.4W'. For the following prime p, with q exponent e,

    d(Mq^e)/q^e = d(M)-sigma(M)*sum_(i=1)^e q^(-i)
                  > 6-2M/(q-1) >= 394/99.

Hence p<6M/(394/99)<1.6W'. In the bridge of Section 1 we have J<=.2W', qp/(q+p)<(1.4*1.6/3)W'=56W'/75, W'-1>=.98W', and (W'-1)q>=p. All hypotheses hold. The bridge preserves normalized width >=(W'-1)/M>=.98; at most two primes remain, so ordinary transfers finish. There is at most one bridge. Its loss is <1/2 coefficient unit after dividing by the sigma of that bridge's suffix, hence <=1/2 in units of the original core. The asserted inward-rounded interval follows.

## 3. Grouped prime ranges and complete search

The exact exponent-composition and prime-prefix enumeration from [fixed total multiplicity](fixed-Omega-certificate-agent34.md) is unchanged. For core m, W=t(m)-2L>0, where t(m)=sigma(m)-m, the earlier gcd test gW>=2km proves the whole suffix with no loss. The near-full test above additionally covers k<=4 if m>=100, 100W>=99m and g>=6. One ordinary transfer followed by either test, and the two-extension deficiency test from the earlier manuscript, group whole first-prime ranges.

The new pair grouping considers a first-prime interval [l,u], entirely deficient, with l>=W+2 and u<=2W+1. The next prime p satisfies

    p < 2(k-1)m q^e / d(mq^e).

The right side decreases with q on the deficient interval, since d(mq^e)/q^e increases. Thus p is bounded above by the integer pb=floor((2(k-1)m*l^e-1)/d(ml^e)). If pb<=l the branch is empty. Otherwise substitute q<=u, p<=pb, J<=floor((u-W)/2) in the bridge inequalities, using monotonicity of qp/(q+p) in both variables, and (W-1)l>=pb for the edge condition. The entire interval is certified whenever these bounds pass and either g(W-1)>=2(k-2)m or the residual near-full shortcut applies with width W-1 and at most four primes. The first bridge adds less than half a coefficient unit of normalized margin; the residual shortcut can add at most another half. Hence use margin L+1/2 or L+1 respectively. If the range test fails, bisect until it passes or at most nine candidate integers remain, then recurse explicitly on the primes. All interval, gcd, abundance, and threshold tests are exact. No potentially feasible branch is dropped.

For an effective margin L' (possibly half-integral), let Q be a lower bound on the largest prime. The interval from the proper-divisor digit sets contains every integer point of [epsilon*n,(1-epsilon)*n], where

    epsilon=max(2L'(1+1/Q)/(m+t), 1-2(t-L')/(m+t)).

Indeed 2<h(n)<2(1+1/Q) by strict primitiveness, and h(n/m)=h(n)/h(m). The same strict inequalities cover (n+1)/2 when epsilon<=1/2 by integrality. The implementation uses exact rational comparisons throughout. For a final-prime half-only digit test see the previous manuscript; it was not needed here.

## 4. Replay

From the problem sims directory, Python 3 and SymPy:

    python pair_bridge_certificate.py 10

The completed local run with all exponent compositions returned:

    nodes=83135
    gcd_pruned=49373
    near_full_pruned=18185
    two_then_pruned=4768
    one_then_pruned=1343
    pair_bridge=50
    q_integers_pruned=3646345
    infeasible=2550
    empty_last=98
    last=1
    last_interval=1
    direct=0
    worst relative margin=17/36
    bad=[]

The checker imports the existing certified prefix bounds and interval underapproximation. It does not need to count all the individual integers in grouped branches. This establishes the full ten-factor class, not the unrestricted conjecture. The absolute-margin question at Omega=10 and all larger multiplicity classes remain open beyond the earlier bounded-distinct-prime theorem.
