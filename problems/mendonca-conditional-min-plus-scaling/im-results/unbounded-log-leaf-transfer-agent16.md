# Unbounded and triangular log-leaf laws in the finite-bias activity window

Agent 16, 2026-12-12. **New companion theorem**, derived independently from the exact clipped-CDF stability in the accepted [A102 near-critical proof](near-critical-window-proof-agent102.md). It extends the leaf hypotheses of the log-moment conclusions, rather than counting a second original solution. No independent review yet of this extension.

## 1. A universal transfer lemma

Let Y be any a.s. finite real input log. Apply finitely many lazy min/log-sum-exp layers with arbitrary deterministic R_j,p_j∈[0,1] and independent copies at each layer. Let Y_out be the resulting log law and Z_out the law for unit leaves (constant initial log 0) under the identical parameter sequence. Write F for the CDF of Y_out and F^0 for that of Z_out. Let

    K_* = ∏_j (1+R_j |1-2p_j|).

This product may depend on the sequence, but not on the input law. The clipped-CDF bound of [the independent review, §2](near-critical-independent-review-agent16.md) applies one layer at a time even with different p_j. For every H≥0 and x∈R,

    F^0(x-H) - K_* Pr(Y>H) ≤ F(x)
                     ≤ F^0(x+H) + K_* Pr(Y<-H).                  (1)

Proof: The input upper clamp min(Y,H) changes its CDF by at most Pr(Y>H) and is stochastically at most H. Monotonicity of both operations and log translation invariance compare its output with Z_out+H. Apply the iterated stability bound to recover the left inequality. The lower clamp max(Y,-H) changes its CDF by at most Pr(Y<-H), and is stochastically at least -H; compare its output to Z_out-H and apply stability to obtain the right inequality. This is a CDF comparison, not a simultaneous coupling of all original and clamped leaves, so it avoids any factor 2^N for the number of input leaves. The same inequalities hold for left limits of CDFs.

Since Z_out≥0 a.s., (1), with H=x/2, gives the two-sided tail transfer for every x>0:

    Pr(|Y_out|>x) ≤ Pr(Z_out>x/2) + K_* Pr(|Y|>x/2).             (2)

Indeed the positive tail is bounded by the first unit tail plus K_*Pr(Y>x/2); for the negative tail take the left limit of the upper CDF bound at -x and use F^0((-x/2)-)=0. Summing yields (2). In particular all moments propagate with the correct finite-activity scale: for every r>0 and s>0,

    E[(|Y_out|/s)^r ; |Y_out|/s>M]
      ≤ 2^r E[(Z_out/s)^r ; Z_out/s>M/2]
        +2^r K_* E[(|Y|/s)^r ; |Y|/s>M/2].                     (3)

This follows by integrating (2) against r x^(r-1) on x>Ms and retaining the boundary term (Ms)^r Pr(|Y_out|>Ms). It remains valid for infinite expectations by nonnegative integration. In particular with M=0 it bounds the rth absolute moment.

The split need not be at x/2: for every 0<d<1,

    Pr(|Y_out|>x) ≤ Pr(Z_out>(1-d)x) + K_* Pr(|Y|>dx).

This yields (3) with 2^r replaced by (1-d)^(-r) and d^(-r) respectively. No identical parameter assumption beyond independence of copies and deterministic choices of R_j,p_j is needed.

## 2. Triangular-array weak and moment extension

Consider any sequence of such compositions and scales s_N>0 with K_{*,N} bounded. Suppose Z_{out,N}/s_N tends weakly to a finite continuous law W. If Y_N/s_N→0 in probability, then Y_{out,N}/s_N tends weakly to the same W. For fixed ε>0 choose H=εs_N in (1). The two error terms vanish, and the shifted unit CDFs tend to W's CDF evaluated at x±ε. Let ε↓0. Continuity of W gives convergence at every x. Uniform tightness of the **unscaled** initial log is unnecessary.

Moreover if Z_{out,N}/s_N has uniformly integrable rth powers and E|Y_N/s_N|^r→0, then (3) proves uniform integrability of the output rth absolute powers. The input rth powers themselves are uniformly integrable because their expectations tend to zero and every individual moment in the tail of the sequence is finite. Thus

    E|Y_{out,N}/s_N|^r → E|W|^r.

The same applies to the signed first moment, and in fact to every continuous test function bounded in absolute value by C(1+|x|^r). It is enough that the hypotheses hold for all sufficiently large N. If only a uniform rth moment bound is available for input Y_N and s_N→∞, the required normalized moment smallness follows automatically. In particular **any fixed positive finite leaf law with finite rth absolute log moment**, not necessarily bounded or possessing a higher moment, gives convergence of the rth output log-moment at the diverging scale.

There is also a direct exponential-integrability extension: for a normalized unit output satisfying E exp(α Z_out/s_N)≤C and normalized input with E exp(α |Y_N|/s_N)≤C uniformly for some α>0, the d=1/2 tail bound gives a uniform expectation of exp((α/2)|Y_out|/s_N) (integrating e^t−1 against the tails). For any smaller real or complex moment-generating parameter, the weak limit then gives convergence of the corresponding transform, by uniform integrability. This is a separate sufficient hypothesis, not a claim that arbitrary unbounded log-leaves have exponential moments.

## 3. Application to the Mendonça/A102 window

For p_N=(1-λ/N)/2, total activity at most N and fixed signed λ, K_*≤exp(|λ|). In A102 Theorem 1 and the fixed-positive-probability case of Theorem 2 take s_N=√N. In the sparse-positive r_(0,N)→0, Nr_(0,N)→∞ case take s_N=√(Nr_(0,N)); the further deterministic limit factor 2√(a g(λ)) gives the Beta(2,1) normalization. Here Y_N means the conditional positive log-leaf in the conditional recursion. The positivity probabilities and R_j are independent of the positive-leaf values, so the unit and nonunit conditional laws share the same activity sequence.

The accepted unit-leaf limit has a continuous law in all these cases, and its Gamma envelope gives bounded moments of each higher order (and some uniform normalized exponential moment). Therefore replace "uniformly tight log-leaves" in the weak-limit statements by "Y_N/s_N→0 in probability", and replace "uniformly bounded log-leaves" in the rth-moment statements by "E|Y_N/s_N|^r→0". This includes fixed arbitrary positive laws with finite rth log-moment, heavy tails, and growing triangular scales o(s_N). No moment conclusion follows from mere tightness alone.

For arbitrary deterministic activity arrays with |1-2p_N| A_N bounded, A_N=sum R_j→∞, the same transfer applies at s_N=√A_N to the unit-leaf finite-window law once that law and its envelope are established. The [A102 all-activity manuscript](all-activity-near-critical-crossover-agent102.md), case 2, supplies those premises at author level. This extension neither independently reviews that entire manuscript nor assumes a bound on K_* when |1-2p_N| A_N diverges.

## 4. A matching obstruction for the positive tail

The smallness of positive log-leaf tails is not simply a technical convenience. If T_j(x)=Pr(Y_j>x), the sum branch has tail at least 2T_j-T_j², since log-sum-exp ≥ max, while the minimum branch has tail T_j². Thus

    T_(j+1) ≥ T_j + R_j(2p_j-1) T_j(1-T_j)
             ≥ (1-R_j |1-2p_j|) T_j.                            (4)

If max_j |1-2p_j|≤1/2 and sum_j R_j |1-2p_j|≤B, the product of the last factors is at least exp(-2B), using log(1-z)≥-2z for 0≤z≤1/2. Hence T_out(x)≥exp(-2B) Pr(Y>x) at every x, including x depending on N. If the limiting unit law has compact support and the input keeps a nonvanishing positive mass at normalized levels above that support, the output cannot converge to that law. Likewise an unbounded positive input rth moment cannot be rescued at a finite normalization by this window: the integral of (4) gives E[(Y_out)_+^r]≥exp(-2B) E[Y_+^r]. This is a lower-tail-of-survival statement for positive logs only; no converse about all possible negative leaf tails is claimed.

The new theorem is analytic, using the exact comparison proved in A102 and independently checked in [MinPlusReview16.lean](../sims/MinPlusReview16.lean) for the finite weighted-product and scalar stability pieces. No assertion of full formalization, separate original-question count or independent acceptance of this new companion.
