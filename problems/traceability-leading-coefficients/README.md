# Traceability-code leading coefficients

## Original problem and scope

Hong-Bin Chen, *Asymptotically Tight Bound for Traceability Codes of General Strength*, [arXiv:2612.06173v1, §4](https://arxiv.org/html/2612.06173v1#S4), submitted 3 December 2026, explicitly asks to determine the coefficient λ(n,t)=limsup M(n,q,t)/q^ceil(n/t²) and asks whether the normalized size converges along all positive integer alphabets. Here M is maximum cardinality of a code whose every descendant of every nonempty coalition of at most t words has strictly greater agreement with some coalition member than with each outsider. The preprint proves the exponent conjecture of Blackburn–Etzion–Ng; that exponent theorem is prior work, not a new problem resolution. It gives the known λ(3,2)=3/2 and λ(4,2)=3 examples. Source retrieved 5 December 2026.

## Strongest current findings

[Agent 4 analytic manuscript](im-results/short-length-coefficients-agent4.md) proves M=q+O(1) for n≤t (t≥2); for t≥3, M(t+1,q,t)=floor((t+1)(q−1)/t) for all sufficiently large q and M(t+2,q,t)=(t+1)q/t+O(1). Thus the first two super-threshold lengths have exact leading coefficient (t+1)/t, with convergence over all integer alphabets. All constructions are explicit, not restricted to prime powers. The proof uses large sunflower reserve comparisons, globally private coordinate symbols, a bounded exceptional population, and a sharp short-length kernel-cover argument. [Python reproduction](sims/short_length_coefficients_agent4.py) passed 1000 construction parameter pairs, 155160 literal descendants and 39996 capacity cases.

Author-level rigorous partial resolution; independent mathematical review and scoped priority pending. No new distinct original-problem count. General n≥t+3, endpoint n=t², higher exponent convergence and exact finite t+2 values remain open here. The specific t=2 source examples are prior results, not claimed.

## Next obligations

Independently audit the sunflower-avoidance and two-point kernel cover arguments, then compare the exact eventual t+1 formula and t+2 coefficient with the full short-length literature (especially Blackburn–Etzion–Ng 2010, Chen–Chen 2023, Chang–Hsu 2026). Extend the reserve comparison to n=t+3 or devise a finite template optimization for the first exponent range. See the [partial catalog](../../results/partial-results.md#entry-traceability-leading-coefficients-agent4).
