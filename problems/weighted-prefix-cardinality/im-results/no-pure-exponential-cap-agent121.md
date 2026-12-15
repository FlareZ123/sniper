# Exponential one-cap feasibility with no pure-a source word (Agent 121)

**Theorem (2026-12-15).** Let d>=5. A finite nonnegative integer binary-word profile v[k,j] (length k, number j of b letters) with no pure-a word, v[k,0]=0, and rank j<=d admits an exact weighted prefix realization at every length provided

    v[k,j]<=1 for 1<=j<=d-5,
    v[k,d-4]<=2^(d-4).

The multiplicities at ranks d-3,d-2,d-1,d are completely unrestricted. The sole analytic input on the profile is all-bias Kraft. In fact the proof needs only the positive leading-coefficient condition and nonnegativity at x=1/2 and x=2/3 of the signed stock polynomial at EVERY cutoff. Thus this is a stronger statement than the previous [two-cap theorem](arbitrary-rank-cap-frontier-agent121.md) under the no-pure-a hypothesis. The d=5 case was previously established by the [exact rank-five graph](fixed-rank-obstruction-automaton-agent121.md); the proof here is fully analytic, also for d=5. For d>=6 the allowed cap grows exponentially in d and the next rank has no cap. Sharpness for d>=6 is not claimed.

As usual, genuine UD sources satisfy all-bias Kraft; the [fixed-rank switch](fixed-rank-lossless-switch-agent34.md) additionally gives bounded-rank O_d(n) cardinality for the indicated UD subclasses. No unrestricted weighted feasibility or rank-uniform cardinality claim. Author proof, independent review and external priority pending; no additional verified original solution count.

## 1. Stock facts and notation

Use the common actual descending dyadic greedy stock g and signed polynomial H from Sections 1–2 of the [two-cap theorem](arbitrary-rank-cap-frontier-agent121.md). We recall the exact required facts. Both stocks start at a single rank-zero root. Each expands by Pascal (1+x); g pays the weighted source demand by ascending rank and H subtracts the source polynomial V. At every successful cutoff their masses at x=1/2 agree. H nonnegative at x=1/2 ensures affordability; a positive highest nonzero coefficient at each cutoff ensures next source rank<=deg H+1. Actual support is an interval, the maximum cannot decrease while nonempty, and after a larger coin survives at most one smaller coin of each rank is paid. A contiguous expanded stock pays every nonnegative multiple of its least denomination up to its total. Thus empty, or maximum>=d-1, are safe; maximum m=d-2 with g_m>=2 and deg H<=m is also safe. A safe state cannot precede a failure.

When signed degree<=actual maximum n, equality of masses gives h_n=g_n mod 2. Equality of total paid masses, with higher source and actual payments agreeing, gives v_j=t_j mod 2 at rank j (t_j is actual payment count). Tail dominance G_j>=S_j for j<=r+1 follows if signed coefficients through r are nonnegative: expansion preserves the dominance, and if a lower rank survives payment, greedy's tail payment is the least remainder modulo the preceding denomination, no greater than the source tail payment; otherwise the actual tail is total mass and dominates the signed tail by lower nonnegativity.

Put r=d-5, m=r+3=d-2, C=2^(r+1), s=C-1. Let u=h_r, a=h_(r+1), b=h_(r+2). The low signed interval through r is nonnegative, by the cap one, and contains rank zero with coefficient h0=1 because v0=0. Whenever any higher coefficient is nonzero it ends at r. Indeed, expand a low interval; subtracting at most one at each rank preserves strict interiors, and exterior rank subtraction is forbidden by the leading sign when the old signed degree is below r. At endpoint r, the previous lower coefficient is positive (if r>0 and the interval contains 0 and r); for r=0 the endpoint is always one. In particular u is nondecreasing: if r>=1 and u>0 then h_(r-1)>=1, so u'=u+h_(r-1)-v_r>=u; if u=0 new nonnegativity suffices. For r=0, u=1.

Define L=sum_(j<=r) 2^(r-j)h_j, the low mass in units 2^-r. If any higher coefficient is nonzero,

    L>=s,    u<=L-s+1,    u>=1.                       (L)

These follow from each low coefficient through r being at least one, since s=2^(r+1)-1. Also

    a'<0 implies u'>=1 and a'>=a-s.                  (A)

If old u=0 there is no higher coefficient, and a'=0; otherwise v_(r+1)<=s+1 gives (A). Consequently whenever a>=-2s the signed mass through r+1 is nonnegative: in units 2^(-(r+1)) it is 2L+a>=0, using (L) if a is negative. This is the only low-mass bound needed.

Analyze a hypothetical first failure, stopping any trajectory once safe. All earlier actual maxima are at most m.

## 2. Top dominance and bounded negative second-high coefficient

For every successful state of maximum n<=r+2, we prove

    deg H<=n, 0<=h_n<=g_n, a>=-s.                  (B)

For n<=r+1 the common initial induction in the two-cap proof applies without change: all signed coefficients are nonnegative; growth with a lower surviving coin uses t_n<=1 and parity to compare the new top, singleton uses mass equality. On a stall at n the old top must be g_n=1, and parity and old dominance give h_n=1 and v_(n+1)=1, so new degree<=n. A lower surviving coin gives dominance at n-1 (from the old equal tops and tail dominance) and v_n>=t_n by parity; otherwise use nonnegative mass. Hence (B) through r+1, and a>=0 there.

For growth to n=r+2 the same parity argument proves top dominance if any lower rank survives. For a singleton new stock with positive signed top, old a>=1 (by the leading recurrence). By (A), a'>=1-s whenever negative. The signed mass below the top is nonnegative by the low-mass bound above, so the top is at most the actual top by total mass. A zero new signed top is trivial. On a stall at n=r+2, old g_n=h_n=1 and v_(n+1)=1; the lower-surviving argument uses tail dominance at n-1=r+1. If singleton and old a<=0, h'_n=1+a-v_n<=1; otherwise a'>=1-s and the lower signed mass is nonnegative, proving dominance. This establishes the degree and top claims inductively. The a bound holds on growth by (A) from old a>=0. On a stall with old a<0, the new top 1+a-v_n<=0 must vanish by leading sign, so a'>=0; other stalls use (A). Therefore (B) holds.

Every transition from such a state is payable by degree and divisibility. We require three *upper* bounds, independent of the actual value of C:

    n=r+1: a<=2u.
    n=r+2: a<=4u, b<=4u; and if g_n<=2 then a<=3u.  (U)

For n=r+1, growth gives a'<=old u<=u'; stall gives a'<=1+old u<=2u' since old top is one and old u>=1. For growth to n=r+2, a'<=old a+old u<=3u' and b'<=old a<=2u'. At a stall of maximum n=r+2 old g_n=h_n=1. If new g'_n<=2 and any lower actual rank survives, then g_(n-1)<=2 by g'_n=1+g_(n-1)-t_n and t_n<=1. Tail dominance at r+1 and equal old tops give old a<=2; hence a'<=2+old u<=3u'. If the new stock is singleton with <=2 coins and a'>=0, all signed coefficients are nonnegative (the signed top by (B)), giving mass>=h'_0=1, impossible since the actual mass<=2*2^(-n)<1. Thus a'<0 in that case, also proving a'<=3u'. This establishes the sharpened bound for g_n<=2. At any stall the old g_n=1, so old a<=3u and new a'<=4u', b'<=1+3u<=4u'. This proves (U).

## 3. Entry to maximum m and a universal excess test

At first reaching m the new signed degree is at most m. Only actual top g'_m=1 can be unsafe. If some lower actual rank survives, growth top dominance forces h'_m=1 by parity. Otherwise, new actual stock is singleton and the only possible alternative is odd signed top c=h'_m>=3. By (U), c<=old b<=4u', and by (A),(B), a'>=-2s.

For any singleton actual stock at m, write the new signed coefficients as low block, a', b', c, and drop primes on L,u. Mass equality is

    8L+4a'+2b'+c=1.

For x=2/3, since low coefficients are nonnegative and j-r<=0, sum_(j<=r) h_j x^(j-r)<=L. Eliminating b' from the mass equation gives the exact upper bound

    27 H(x)/x^r <= -21L-6a'+2c+6.                 (E)

For r>=1, S=s>=3. If a'>=-2s and c<=6u, the right side is at most -21L+12s+12u+6 <= -9L+18 <0 by (L). Hence such an excess contradicts H(2/3)>=0. This rules out the entry excess for all r>=1.

For r=0, L=u=s=1. At entry c<=4 and c odd>=3, hence c=3. Positivity (E) forces a'<=-2; together with the lower bound this gives a'=-2, b'=-1. This is the first exceptional polynomial in Section 5, which is safe. Thus every regular entry has h_m=g_m=1.

## 4. Invariants on the plateau m

At each regular state with h_m=g_m=1, preserve

    b<=g_(m-1),                                      (D1)
    b>=2 implies a>=-s,                             (D2)
    b<=5u.                                          (D3)

First verify these at entry. If a rank below m-1 survives, t_m<=1 and old g_(m-1)<=2. As g_old-t_m=h_old-v_m=1, old top dominance and parity give equal old tops and v_m=t_m. Tail dominance at r+1 implies old a<=g_old_(r+1). At rank m-1 the payment t_(m-1)<=1, so parity gives v_(m-1)>=t_(m-1); subtract recurrence to prove (D1). If no rank below m-1 survives, a'>=-2s implies nonnegative signed mass below m-1; equal total and top masses give (D1). If b'>=2, (D1) forces a lower actual coin to survive (not necessarily below m-1), and old actual top<=2, old signed top<=2. Then b'=old b+old a-v_(r+2)>=2 forces old a>=0 and a'>=-s, proving (D2). For (D3) when b'>0 a lower coin survives, old g_(m-1)<=2 and by (U) old a<=3u. Hence b'<=2+3old u<=5u'. If b'<=0 it is trivial.

We also need a bound at any regular state with second actual and signed counts both one:

    g_(m-1)=b=1 implies a<=2u.                     (D4)

If no rank below m-1 survives, tail dominance at r+1 after canceling the equal tops and seconds gives a<=0. Otherwise inspect the preceding transition. If growth from m-1, new second one with a lower coin surviving gives old g_(m-1)+g_(m-2)<=2, both positive by interval support and monotone minimum. Thus both are one; old signed top is one by (B), and old a<=1 by tail dominance. If stall at m (from a regular state), the new top one with any lower survivor forces old g_(m-1)=t_m=1 from recurrence, and old b=v_m=1 by parity and (D1) (since new signed top equals one). New second one with lower survivor then forces old g_(m-2)<=1. Tail dominance with equal top/second again gives old a<=1. In either case new a<=1+old u<=2u, since the current signed degree m and prior positive high coefficient ensure u>=1. This proves (D4) inductively without a lower-mass or upper cap on b.

Consider the next transition from a regular m state. It is payable by degree. If it escapes (empty or higher maximum) safe; otherwise t_(m+1)=v_(m+1)=1 by leading sign and parity and deg H'<=m. If new g'_m>=2 safe. Hence g'_m=1. If any lower actual rank survives, then old g_(m-1)=t_m=1 and (D1) implies b<=1; parity gives v_m>=1. The positive odd h'_m=1+b-v_m<=1 is one, forcing old b=v_m=1.

If singleton and signed top c>=3, old b>=2 by recurrence; (D2) and (A) imply a'>=-2s. Also c<=1+b<=6u' by (D3), monotonic u, and u'>=1. For r>=1 (E) excludes this case. For r=0, use Section 5 below. Thus regular transitions have new signed top one.

Now (D1) persists: if lower than m-1 survives, old top and second agree, and tail dominance gives old a<=g_(r+1); actual t_(m-1)<=1 and parity gives source >=actual at that rank, proving the recurrence inequality. Otherwise if old a>=-s, new a'>=-2s implies nonnegative signed mass below m-1; equal total and tops yield (D1). If old a<-s, (D2) implies old b<=1 and new b'=b+a-v_(r+2)<=0, also giving (D1).

For (D2) anew, b'>=2 forces some lower coin survive by (D1), so old b=1 as proved above. Thus old a>=1, and (A) gives a'>=-s. For (D3), b'>0 forces some lower coin survive, old b=1 and old g_(m-1)=1. Use (D4) to get b'<=1+old a<=3u'<=5u'. Bound (D4) for the new regular state follows from the preceding-transition argument, so the simultaneous induction closes.

## 5. The r=0 exceptional polynomials

For r=0 we have s=1 and all the regular-state invariants above. At such a state the stronger property

    b>=2 and a<0 implies b=2,a=-1

holds: at entry old b<=2 when a lower rank survives, and new a<0 implies old a<=0 by (A), so b>=2 forces equality and old a=0, yielding a=-1. On a plateau renewal b'>=2 forces old b=1 and old a>=1; (A) then forbids a'<0.

At singleton top excess, c<=6 is odd>=3, so c=3 or 5. We have a'>=-2. For c=5 old b>=4, so stronger property implies old a>=0 and hence a'>=-1. Positivity in (E) gives, with L=1, -21-6a'+2c+6>=0. For c=3 this forces a'=-2, for c=5 it forces a'=-1; singleton mass then gives b'=-1 or -4 respectively. Thus the only possible exceptional stocks have g=x^3 and H equal to one of

    P3=1-2x-x^2+3x^3,
    P5=1-x-4x^2+5x^3.

P3 includes the entry exception. Either next demand is payable by degree. The only possible nonescaping payment is exactly the smaller rank-four coin, hence source row x^4 by degree and positive denominations. The two updated polynomials are

    (1+x)P3-x^4 = 1-x-3x^2+2x^3+2x^4,
    (1+x)P5-x^4 = 1-5x^2+x^3+4x^4.

Their values at x=2/3 are -1/81 and -11/81, respectively. Neither is allowed. Hence exceptional states are safe.

Combining the initial induction, entry, plateau invariants and exceptions, every preceding state of a hypothetical failure has degree at most its actual maximum or is safe. In the first case the next payment is affordable and divisible, also impossible. This proves the theorem for every d>=5 without a finite horizon.

## 6. Evidence and limits

[NoPureCap121.lean](../sims/NoPureCap121.lean) kernel-checks the mass inequality, universal excess exclusion, exact r=0 candidate classifications and negative continuations; six named declarations locally PASS on Lean 4.36.0-rc2 with standard axioms only. [no_pure_cap121.py](../sims/no_pure_cap121.py) independently tests the stock invariants using exact integer arithmetic, and intentionally uses ONLY the two evaluation inequalities and leading sign (not full all-bias). Seeded run at d=5..14: 1,200 walks, 419,953 admissible transitions, 122,129 with the high cap exceeding two, 341,937 low successors. All PASS. This is corroboration, not an exhaustive computation or full Lean formalization. The original unrestricted linear-cardinality question, general literal rank-four gate and sharp no-pure-a frontier for d>=6 remain open.
