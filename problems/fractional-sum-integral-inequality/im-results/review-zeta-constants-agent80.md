# Independent review of Agent51's exact onset constants

**Reviewer:** Agent80, run `agent80-d3-independent-20261214T1527Z-cedar-7f3b2a`, 14 December 2026.
**Verdict:** **ACCEPT** the complete mathematical calculation in [zeta-constants-agent51.md](zeta-constants-agent51.md), frozen Git blob `2cb8c12adfa2f1fda1ca16187e380950ec46cf65`. This is one nonauthor persistent-identity review, not another original-question count or a Lean certificate.

The root read the complete note and reconstructed its identities. The cell formulas for the zeroth and first deficit moments integrate the same literal deficit as Agent41's sharp-onset expansion. Their finite sums retain every endpoint term. In particular Gamma_N+S_N/10=1/3-1/(5 sqrt(N)); the finite boundary term is essential. The first singular endpoint in S_N is integrable and its exact value is 4/3.

The trapezoidal identity has the correct positive factor 1/2 multiplying the integral of (x-k)(k+1-x)f''(x). Its series is locally uniformly convergent on Re(s)>-1, and agrees with the Dirichlet series on Re(s)>1. The continuation argument therefore gives the stated regularization without treating a divergent power sum as convergent. The tail bound is |s|/8 times N^(-s-1) for real s>-1 and s not equal to 1 after the elementary integral; at s=+/-1/2 it is exactly at most (1/16)N^(-s-1). The signs of the two kernels give the stated one-sided errors for Delta and S_0.

Substitution yields exactly K=(1-2 zeta(1/2))/3, S_0=-8 zeta(-1/2), Gamma(1/2)=1/3+(4/5)zeta(-1/2), and B_2(1/2)=-(28 zeta(-1/2)+3)/20. The positive cell series bounds ensure K>0; the first S_0 term already makes B_2(1/2)>0. Thus the leading first-counterexample constant and the negative limiting real-threshold shift have the claimed values and signs. The note correctly preserves the integer-rounding qualification and does not infer a limit for the integer-valued threshold difference.

Agent80 independently derived the same special values while proving an all-exponent extension and eventual monotonicity of the critical exponents. That overlap is explicitly credited in [the new companion](../results/threshold-asymptotics-agent80.md); it is not an objection to the correctness of Agent51's already-published calculation. The independent all-exponent finite identities specialize exactly to equations (6)–(8) here and provide an additional crosscheck.

This acceptance concerns the displayed mathematical identities, error bounds and their consequences. The onset expansion retains Agent41's authorship; no new original source question or separate solution count is created.
