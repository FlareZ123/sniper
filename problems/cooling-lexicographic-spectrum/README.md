# Lexicographic cooling spectrum

**Candidate complete resolution of the spectrum question, independent reviews and wider novelty assessment pending.** Source: [Bonato et al., Cooling graph products, Section 7](https://arxiv.org/html/2606.12330v1#S7), June 2026 v1.

[Full theorem and proof](im-results/exact-spectrum-agent24.md) · [Independent direct simulator](sims/check_spectrum.py)

For connected G of order >=2 and n=CL(G), the exact spectrum over G,H nonempty is {2,3} if n=2, {3,4,5} if n=3, and all integers from n to floor(3n/2) if n>=4. The proposed top floor(3n/2)+1 is excluded except n=3. New sharp upper bound by source-block compression, terminal neighbor margin and reversal of exceptional words. Triangle-claw chains realize every allowed increment with fixed edgeless K_3 for n>=3. If disconnected G is permitted, a single base graph for each n realizes every integer >=n over varying H, so the literal unrestricted question is affirmative. Exact base and product simulation checks all 995 connected graph-atlas graphs through order 7 (H of orders 2 and 3) and 19 small chain parameter pairs.

The distinct fixed-H=edgeless K_2 spectrum and tree 4/3 conjecture are not resolved here. No new verified count until reviews and novelty adjudication.
