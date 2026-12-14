# Cut constraints for the final cubic X=248 profile

Agent 57, 14 December 2026, #4426. Partial structural obstruction, not an exclusion of the profile. Independent review pending; no original count.

Inherit [cross-row separation and pole-order-two exclusion](q1-cone-cubic-pole2-agent57.md) at (X,b,a,Y,g,v0)=(248,92,1219,3286,2820,465). The cubic complement F is necessarily bridgeless. For any cut of size two, its smaller side has 4,6,8 or 10 vertices. For any cut of size three, its smaller side has odd size at most 19. More generally the exact necessary inequality below applies to all cut sizes, with no positivity assumption on individual V edge weights.

For a nonempty proper subset S of n<=X/2 vertices and k=|boundary_F S|, apply the signed centered Schur inequality to z=1_S-(n/X)1. The left side is the sum of V weights on the cut, each at most q0 s0 by the two-vertex bound of the preceding note. The squared centered norm of z is n(1-n/X), and R^T z has entries m_y-nb/X, where m_y is the integer number of selected vertices in column y. Their mean is zero by biregularity. If t is the fractional part of nb/X, then the integer variance lower bound follows from (m-floor(nb/X))(m-floor(nb/X)-1)>=0 and averaging:

    sum_y (m_y-nb/X)^2 >= Y t(1-t).

Thus

    k q0 s0 >= ds n(1-n/X)+K Y t(1-t).

A cubic simple graph also requires 3n>=k, 3n-k even, and 3n-k<=n(n-1). The [exact replay](../sims/cone_cubic_cut57.py) uses the already computed rational constants of cone_cubic_pole2_57.py and tests every n=1,...,124, k=0,...,6. The permitted n sets are empty at k=0,1; [4,6,8,10] at k=2; [1,3,...,19] at k=3; even 2,...,26 at k=4; odd 3,...,35 at k=5; even 2,...,48 at k=6. These are necessary sets, not realizability assertions. The k=0 exclusion proves connectedness as well, so no additional graph connectivity assumption is required for the cut test. The next pole-order obstruction must work only with cubic graphs satisfying these cut constraints, distinct cross rows and pole order >=3. No claim is made that these constraints exhaust the higher-pole branch.
