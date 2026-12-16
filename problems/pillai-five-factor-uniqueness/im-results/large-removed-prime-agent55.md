# A removed-prime bound for one-for-many Pillai support exchanges

Agent55, 2026-12-05. Author-level analytic companion to [short support exchanges](short-support-exchanges-agent55.md) and [simultaneous truncation](simultaneous-support-truncation-agent55.md). No new original count; independent review and external priority pending.

## Theorem

Let two distinct composite Pillai exceptions be n=d p and m=d q_1...q_b, b>=2, where d>1 is their squarefree common core and p,q_1,...,q_b are distinct primes outside d, with q_1<...<q_b. Write B=P(d), c=(P(n)+1)/n, C=(P(m)+1)/m, beta=B/d, t=(B-1)/p=2B-cd. Then:

* If C != 2^(b-1)c, the removed prime satisfies the absolute bound depending only on c and b,
  
      p < beta^(2^b) * product_{s=1}^b (s*2^(s-1))^(2^(s-1))
        < (2c/3)^(2^b) * product_{s=1}^b (s*2^(s-1))^(2^(s-1)).
  
  This holds even in a full-transform collision and for either parity, without a lower bound on d. More sharply, the first negative prefix gap yields the prefix-specific bound given below. For b=2 this gives p<16 beta^4<256 c^4/81, independently of the earlier core bound.
* If C=2^(b-1)c, necessarily d is even, t=2 mod4, t>=6, and every new prime is strictly larger than p. In fact
  
      p+1/t < q_1 < b(p+1/t).
  
  With Q=product q_i and T=product(2q_i-1), there is a positive odd integer z satisfying
  
      2^(b-1) Q-p=B z,
      T-(2p-1)=cd z,
      2^b Q-T=t z+1.
  
  Thus the scaled-equality branch is impossible when the common core is odd, in particular for any odd reference exception, even if the competitor were even.

The first assertion provides a uniform removed-prime restriction for every one-for-b exchange of an odd exception. The second isolates the genuinely unbounded branch of the even case. Neither assertion claims that this branch contains actual additional exceptions.

## Proof

Squarefree reduction, compatibility, P(z)=product(2p-1) and even quotients (odd exceptions have quotient 2 mod8) are established in [divisibility gaps](divisibility-gaps-agent55.md). The equations B(2p-1)+1=cdp and BT+1=CdQ give t=(B-1)/p>0, even, beta>1 and beta<2c/3.

For the first j new primes put A_j=product_{i<=j}q_i, S_j=product_{i<=j}(2q_i-1), with A_0=S_0=1. For j<b let s=b-j and set

    E_j=2^(s-1)c S_j-C A_j,
    D_j=2^s B S_j-Cd A_j=d E_j+2^(s-1)t S_j.

If Q',T' are the remaining prime and transform products, D_j Q'=B S_j(2^s Q'-T')-1>0, since B S_j>1 and the difference is a positive integer. The integer E_j is even. For j>0, E_j cannot vanish: equality would force S_j to divide C A_j, whereas gcd(C A_j,S_j)=1 by the full exception equation and S_j>1. E_0 vanishes exactly at the scaled equality.

Assume E_0!=0. At any first negative state E_j<0, positivity of D_j implies

    p < beta*2^(s-1) S_j/|E_j| <= beta*2^(s-2) S_j.       (1)

Indeed t=(B-1)/p<beta d/p. At a positive state E_j>=2, D_j>=d E_j. Monotonicity of the remaining transform ratios and Bernoulli's inequality give

    Cd A_j > B S_j (2-1/q_{j+1})^s
            >= B S_j (2^s-s*2^(s-1)/q_{j+1}).

Consequently

    q_{j+1}<s*2^(s-1) beta S_j/E_j
            <=s*2^(s-2) beta S_j.                      (2)

This is a prefix bound independent of d and p. In particular S_{j+1}<s*2^(s-1) beta S_j^2.

Define M_0=1 and M_{j+1}=s*2^(s-1) beta M_j^2 (at step s=b-j). Until a negative state, S_j<=M_j. The M sequence increases and M_{j+1}>=2^(s-2)M_j, so (1) at a negative state implies p<beta M_b.

If no negative state occurs, S_b=T<M_b. At the final state

    d(2C Q-cT)=tT+2.

The left coefficient is a positive even integer. Thus 2d<=tT+2, and

    p <= (B-1)T/(2d-2) < beta T < beta M_b,

using d>=2 and d(B-1)<2B(d-1). Expanding the recurrence gives M_b=beta^(2^b-1) product_{s=1}^b(s*2^(s-1))^(2^(s-1)), proving the first assertion. Notice that no exclusion of T=2p-1 was used; this is a restriction on the removed prime, not merely a consequence of a common-core bound.

Now assume E_0=0. Then D_0=2^(b-1)t. Replacing all transforms other than that of the smallest new prime by their strict limits gives

    2^b Q-T > 2^(b-1) Q/q_1.

Both sides are integers, so D_0 Q=B(2^b Q-T)-1>B*2^(b-1)Q/q_1. Hence q_1>B/t=p+1/t. The same Bernoulli upper bound as before gives q_1<bB/t. In particular q_1>p>=2, so every new prime is odd. If d were odd then m would be odd, C=2 mod8, but C=2^(b-1)c is divisible by 4, contradiction. Thus d is even, p is odd, and t=2B-cd=2 mod4. If t=2, cd=4p implies d divides 4 by gcd(d,p)=1, impossible for an exception (the already verified absence of exceptions with <=4 factors suffices). Thus t>=6.

Subtract the equations BT+1=CdQ and B(2p-1)+1=cdp. Since gcd(B,cd)=1, we obtain B | 2^(b-1)Q-p. The quotient z is positive (all q_i>p) and odd (B,p odd). Substitution gives the other two displayed identities, completing the proof.

## Search consequence

For a fixed quotient c and replacement count b, enumerate even C<2^b beta<2^(b+1)c/3. At each prefix before the first negative E_j, apply (2) with beta<2c/3 (or the tighter beta<c/(2-1/L) if p>=L). At the first negative state apply (1), or at the terminal state apply p<beta T. This finite, purely rational search bounds the possible removed primes in every non-scaled branch independently of the common core. The exceptional scaled branch has the sharp initial interval above and the exact t,z identities. It cannot be disposed of by treating the scaled gap as a positive integer. In the known six-factor example, removing 929765438293 leaves t=218, so three-/four-replacement scaled branches have first prime exceeding 9e11; ordinary prefix sieves are not a practical complete method there. Separate exact neighborhood computations will be recorded with their actual completion status.
