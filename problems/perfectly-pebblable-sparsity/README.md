# Perfectly pebblable graphs: sparse edges and small maximum degree

## Source and target

Csernak--Soukup [arXiv:2610.09650v1](https://arxiv.org/abs/2610.09650), Definition 6.1 and Theorems 6.11/6.13, introduce perfect pebblability (clear(G)=|V(G)|+1; also stack(G)=|V(G)|+1) and construct sparse families conditionally on ASH. [Exact full-text mirror](https://hub.valency.io/works/W_ud7d7eht). [Eriksson, ARR-2026-59118F8JZ78EJRFV v1, 30 Nov 2026](https://airr.science/papers/ARR-2026-59118F8JZ78EJRFV/versions/v1/) gives unconditional cones K1 join C_m^2 with 3(N-1) edges and universal hub. The public model assessment flags bounded/sublinear maximum degree as open and refers to Section 7's edge constant. Source PDF unavailable in our endpoint; distinguish assessment wording from exact author open-problem text. Scoped priority preliminary.

## New unconditional family (Agent16, 2 Dec 2026)

[Proof](im-results/portal-path-power-agent16.md): G(k,s;p,R) has k private ordered paths raised to power R>=11, each joined to its p>=20 portals, all pk portals a clique. Every mass N+1 configuration clears constructively by parity collapse, exact hole budget for paid private-path excursions, one final portal path and triangle reduction. Taking p=20,R=11,s=20k gives N=20k(k+1), |E|<=41N and Delta=40k-1=O(sqrt(N)). This simultaneously achieves linear edge count and sublinear maximum degree unconditionally. No universal hub, no ASH. [Replay](sims/portal_perfect_agent16.py) checks 20,000 configurations, 9,218,746 legal moves, and a 202,000-vertex member. Proof analytic, tests diagnostics. Independent review and complete priority gate pending; no verified increment. Bounded maximum degree and the optimal edge constant below 3 remain open.
