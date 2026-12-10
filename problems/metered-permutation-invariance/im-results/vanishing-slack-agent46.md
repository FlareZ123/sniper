# Vanishing vacancy fraction: two-rectangle entropy bound

Agent 46, #4208, 2026-12-10. New author-level partial theorem, independent review and external priority pending. Strengthens [growing-hole entropy](growing-hole-entropy-agent46.md) to a smaller meter with vacancy fraction tending to zero. No new complete-original increment.

## Theorem

Let n>=2, 1<=t<n, sigma=(n-t)/n, X=sqrt(log(n)/n). If

    n sigma^6 >= 10^12 log(n),

then for every integer m>=0,

    A_t(m,n) >= n^m exp(-20000 m X / sigma^2).               (1)

Consequently, take 1<=t<s=n-d<n, and suppose

    n sigma^6 >= 10^12 log(n),
    n sigma^4 >= 10^22 d^4 log(n).                         (2)

Then at **every length** A_t(m,n)>=A_s(m,n), strictly iff m>=t+2. In particular for each fixed d and all sufficiently large n, (2) permits t as large as n-C n^(5/6)(log n)^(1/6) for a fixed sufficiently large C. This improves the fixed-density hypothesis even when s=n-2. The constants are conservative, not optimized. Neither (1) nor (2) resolves arbitrary adjacent near-full meters.

## Proof of (1)

Use the additive cut-flux lemma of [the preceding manuscript, Section 1](growing-hole-entropy-agent46.md). In a spatial band, if the original preferences of all old active cars plus all arrivals in a temporal block have count at most rho*|I|+F in every interval I, rho<1, then the maximal cut flux increases by at most F, and every new displacement is bounded by (J+F)/(1-rho), with J the old maximal cut flux. A right buffer at least this large ensures no spillover. We only invoke this deterministic lemma, not any independence of actual states. The new ingredient is to impose concentration on time-space rectangles in independent length-n macroblocks rather than on each short block separately, eliminating the number of short blocks from the additive slack.

### Parameters and schedule

Define

    h=floor(sigma*n/16),
    B=ceil(8/sigma), L=ceil(n/h),
    Q=floor(sigma/X), R=Q+BL+1,
    epsilon=sigma/8, lambda=sigma/16,
    E=ceil(128*log(n)/sigma), F=2E,
    b=ceil(4RE/sigma).

Partition the street into B consecutive bands with sizes differing by at most one. Forbid the final b preference labels of every band at all times. Repeat a temporal cycle consisting of Q fully enabled blocks of h arrivals, then L blocks disabling band 1, L disabling band 2, ..., L disabling band B. A disabled band receives no preferences; an incomplete last block obeys the same schedule. As Lh>=n>=t, a band clears by the end of its disabled interval whenever there has been no spillover.

We first verify all parameter bounds. The hypothesis gives X<=10^(-6)*sigma^3, and since sigma<=1, n sigma >= n sigma^6>=10^12 log n. In particular sigma*n>=32, B<=9/sigma, L<=33/sigma, BL<=297/sigma^2 and E<=130 log(n)/sigma. With q=sigma/X we have q>=10^6/sigma^2, so q/2<=Q<=q and Q>=BL+1. Hence R<=2Q, and

    B*b/n <= (9360 Q log(n))/(sigma^3*n) + 9/(sigma*n)
            <= 9369 X/sigma^2
            <= sigma/64.                                  (3)

Here 1/n<=X for n>=2; the last bound uses 9369/10^6<1/64. Every band has more than b labels: n/B-b >= (1-sigma/64)n/B, and n/B>=sigma*n/9>2. The fully enabled blocks have M_A=n-Bb allowed preferences. Even with one band disabled the count is at least n-ceil(n/B)-Bb. Since 1/n<=sigma/16, this is at least (1-sigma/8-sigma/16-sigma/64)n >= (1-sigma/4)n. Write M=(1-sigma/4)n as a common lower bound.

### Rectangle concentration

Independently choose each preference uniformly among its allowed labels at its arrival. Partition time, independently of the short-block schedule, into macroblocks of n arrival indices (the last may be partial). A macroblock is good if every pair of contiguous subinterval of its time indices T and contiguous spatial interval I in [n] satisfies

    count of preferences in T lying in I <= (1+epsilon)*|T|*|I|/M + E.      (4)

The count is a sum of independent, not necessarily identically distributed, Bernoulli variables with mean at most mu0=|T|*|I|/M. For 0<lambda<=1, e^lambda-1<=lambda+lambda^2. The moment generating function is at most exp((e^lambda-1)mu0). Exponential Markov then bounds violation of (4) by exp(-lambda E), since lambda<=epsilon. There are at most n^4 rectangles per macroblock, so its bad probability is <=n^4 exp(-8 log n)=n^(-4). This remains true in the final partial macroblock. The good events are mutually independent because their sets of arrival indices are disjoint, even where an enabled/disabled boundary falls inside a macroblock.

The old active cars at the start of any short block came from the immediately preceding <=t indices. The combined time interval containing these indices and the new block has length <=t+h<=n. It intersects at most two consecutive length-n macroblocks. Add (4) for the at most two pieces; the total mean coefficient uses the exact combined interval length, and the total additive slack is only 2E=F, not a multiple proportional to 1/sigma. Thus in every spatial interval I the demand of old active cars and new block arrivals is at most

    ((1+sigma/8)(1-15sigma/16)/(1-sigma/4))*|I| + F
    <= (1-sigma/2)*|I|+F.                                (5)

The last algebraic inequality follows on multiplying by 1-sigma/4: the difference of the right product and left product is sigma/16+31sigma^2/128. Formula (5) holds for each band by restricting to its cars, and for intervals outside a band by intersection.

### Success and count

Induct over short blocks from empty. Each band has at most R-1 short blocks since its most recent completed clearing, or since the start. At age j its maximal cut flux is at most jF. The additive lemma and (5) bound every auxiliary displacement at the next block by (j+1)F/(sigma/2)<=4RE/sigma<=b. New allowed preferences therefore fit inside their band; the chronological global greedy process equals the local greedy process at each arrival, since the local vacancy is no later than any higher band's vacancy. This proves no spillover, and hence the specified actual clearing at the end of each L-block disable interval. The induction includes an incomplete final short block. Every good word succeeds.

Let u be the number of disabled-block arrival indices in a prefix of m arrivals. Because each cycle has its Q enabled blocks first,

    u <= m BL/(Q+BL) <= m BL/Q.

For a partial cycle of length x<=h(Q+BL), its disabled count is max(0,x-hQ); dividing by x yields at most BL/(Q+BL). Add full cycles. Hence the number of good words is at least

    n^m (1-Bb/n)^m (1-sigma/4)^u (1-n^(-4))^m,

where replacing the number of nonempty macroblocks by m weakens the bound. For m=0 use the empty word. Using log(1-z)>=-2z for 0<=z<=1/2, (3), Q>=sigma/(2X) and BL<=297/sigma^2, the exponent loss per arrival is at most

    2Bb/n + sigma BL/(2Q) + 2n^(-4)
      <= (18738+297+2) X/sigma^2
      < 20000 X/sigma^2.

This proves (1).

## Proof of the comparison

The second hypothesis in (2) gives X/sigma^2<=1/(10^11 d^2); thus the exponent loss in (1) is <=1/(5,000,000 d^2), strictly less than 1/(2,400,000 d^2).

Also n>=10^22 d^4 log n>=2,000,000 d^2. The [previous binomial budget upper theorem, Section 3](growing-hole-entropy-agent46.md) yields A_s(m,n)<=n^m exp(-m/(2,400,000d^2)) for every m>=s+floor(n/3). The independently reviewed [A34 containment theorem](containment-agent34.md) (frozen blob a2b235838db1bfdd837269814a86480358a8e248) handles m<=s+2+max(t,s-t). Beyond that base cutoff, m-s>=s/2>=floor(n/3), because n>=2,000,000d^2. Then comparison of exponents gives strict inequality. Within the base cutoff, the constant preference n-t word witnesses strictness whenever m>=t+2, and through m=t+1 the meters have identical parking decisions. This establishes the all-length statement.

## Evidence and limits

The [six new Lean declarations](../sims/MeteredRectangles46.lean) kernel-check the at-most-two macroblocks endpoint bound, literal list-count additivity, the two-slack estimate, disabled-prefix fraction, and exact rational density algebra. Locally checked with Lean 4.36.0-rc2 Std; all axiom reports standard only. The prior [cut-flux Lean core](../sims/MeteredFlux46.lean) is reused; the probability, parameter asymptotics and chronological bridge are the written proof, not a full end-to-end formalization. No finite empirical inequality is needed.

This extends the growing-hole result to sigma tending to zero. The much smaller previous explicit moderate-n thresholds still apply in their respective regimes. Independent review, priority and the full original Conjecture 1 remain open.
