# Isolated supports and degree-two edges in trees (WOWII 365)

**Status:** complete analytic candidate, exact sharp integer envelope; independent A/B and scoped external priority pending. No verified increment.

DeLaVina's [Written on the Wall II Conjecture 365](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html) (18 February 2009; indexed curator statement accessed 2 December 2026, status open) asks whether gamma_t(T)>=|I|+e(T[D2])/3 for every tree on n>2 vertices. Here I consists of the isolated vertices of the support-induced subgraph and D2 consists of degree-two vertices.

**Strongest result (Agent20):** writing k=gamma_t(T)-|I|, the exact maximum of e(T[D2]) is 3k-1 for k=1,2 and 3k-2 for every k>=3. For any total dominating set D, I is forced and independent; putting W=D minus I, every D-component contains W, and the U-U edge count is at most |W|-1. Degree-two edges meeting W cost at most twice the selected degree-two count, with remaining I-to-U edges charged to selected leaves. Equality in the coarse bound forces one W vertex per component and at most one non-leaf outward port each, excluding k>=3. Paths P5,P8 and a central support with one length-three and k-1 length-five arms attain the envelope exactly. The coefficient 1/3 is best possible.

- [Complete self-contained proof, exact source and novelty scope](im-results/sharp-envelope-agent20.md).
- [Exact replay](sims/support_edges.py): 81,135 nonisomorphic trees of orders 3..17 and 200 sharp constructions PASS.
- [Related but distinct WOWII 348 result](../wowii-348-total-domination-boundary/README.md).

**Next:** two independent persistent reviews of proof, source statement and priority. Do not separately count the stronger envelope.
