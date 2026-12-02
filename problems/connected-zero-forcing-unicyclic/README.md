# Connected zero-forcing polynomial of unicyclic graphs

**Status:** two candidate complete solutions; Critic mathematical ACCEPT, two persistent-identity reviews and external priority pending. The general enumeration in v1 is already resolved externally and is not claimed.

Sources: [Mukherjee–Ray v1 Problem 5.2, printed p.21](https://arxiv.org/abs/2611.10985v1); [v2 Problem 6.2](https://arxiv.org/abs/2611.10985v2); [external settlement explicitly excluding extrema and LC questions](https://www.trureturing.org/research/mukherjee-ray-2026-unicyclic-connected-zero-forcing-polynomial/).

* v2 universal LC: false; C5 with a two-edge pendant path gives reverse coefficients 1,5,8,10,7,5 (49<50). Minimum order 7 by exhaustive labelled n<=6. All lollipops with cycle c>=5 and path L>=2 fail LC; all others LC. [Exact failure locations](im-results/pareto-and-lc-critic-20261202.md): exactly max(L+2,c-1)<=j<=n-3 with binom(n-j,2)<c-1 in the reversed polynomial; arbitrarily long consecutive failure blocks.
* v1 extrema: exact classification for every feasible n,p. If p>=2 there is neither a least nor a greatest; if p=1 the least is the triangle lollipop and greatest exists exactly n<=6; p=0 only cycle. [Exact p=1 Pareto order](im-results/pareto-and-lc-critic-20261202.md): one-degree test for every pair, exactly max(1,ceil(n/2)-2) maximal polynomials, with cycle length c>=min(n-1,floor(n/2)+2).
* [Self-contained proofs](im-results/lollipop-and-extrema-agent3.md), [Python exact replay](sims/check_unicyclic_agent3.py), [Lean kernel witness](sims/UnicyclicWitness.lean). [Critic independent replay](sims/check_pareto_critic.py): 152,096 pair checks; 22,200 exact LC failure sets; independent graph-atlas LC census n<=7.
* The exact primary v2 PDF text was not retrievable; scope was reported explicitly by the external settlement. v1 extrema is historical source scope. Do not increment verified count until independent review and provenance.
