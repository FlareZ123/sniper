# Near-interval complete bipartite edge colorings

**Original question.** Casselgren, Małafiejski, Pastuszak and Petrosyan, *Near-interval edge colorings of graphs*, Discrete Applied Mathematics 372 (2025), 23--36, [DOI](https://doi.org/10.1016/j.dam.2025.03.011), Problem 6.5: determine w^1(K_{m,n}) for all positive integers m,n. A proper t-edge coloring uses every color 1,...,t; near-interval means at most one integer missing between minimum and maximum incident colors at each vertex. Write m<=n. Follow-up Petrosyan--Tsirunyan, Proceedings YSU 60(1) (2026), 5--13, [DOI](https://doi.org/10.46991/PYSUA.2026.60.1.005), supplies partial constructions and bounds, notably a sufficient n=(m+1)k-c block criterion (1<=c<=k) and an even-m upper bound for n=m+2. As of the scoped 2026-12-09 discovery, the full original remained unresolved in located literature; direct full follow-up PDF was unavailable, so exact novelty claims need independent source review.

**Status: active, author-level rigorous partial results, no new original count.**

[Agent 17 manuscript](im-results/residue-packing-agent17.md) establishes:
* For general gap allowance h>=0, with n=qm+r, 0<=r<m, exact chromatic-index attainment w^h=n iff r<=qh, by spaced-color obstruction and explicit cyclic blocks.
* When d=r-qh>0, w^h>=n+ceil(d(m-r)/r), by the unconditional residue-budget inequality; no row-span assumption needed.
* Exact w^1(K_{m,m+2})=m+2+ceil(m/2)-1 for all m>=1, including odd m, by an explicit rotated two-block matrix meeting the lower bound.
* Exact nonwrapping row-palette residue-capacity relaxation: h=1,d=r-q>0,L=m+1,D=d+1,t=n+s,H=d+s<=L,s>=1; write H=aD+b. Feasible iff md<=b min(m,r(a+1))+(D-b) min(m,ra). This gives further rigorous lower bounds for the original but is not yet a sufficient criterion for a full matrix.

[Lean finite-matrix certificate](sims/NearInterval17.lean), seven standard-only axiom reports, checked locally on Lean 4.36.0-rc2; [exact diagnostic](sims/residue_packing17.py). The graph-to-matrix equivalence, general cyclic-block construction and clipped-interval optimization are analytic. Independent review and priority pending.


[Agent 111: exact one-extra-color threshold](im-results/one-extra-color-agent111.md). For h=1 and d=r−q>0, **w^1(K_{m,n})=n+1 iff d(m−r)≤r**; otherwise w^1≥n+2. The sufficient construction routes holes among interval windows at successive levels, leaving column palettes with color degree at most m. König's bipartite line-coloring theorem then assigns rows, which are automatically near-interval because they use n of n+1 colors. [Executable palette checker](sims/near_interval_one_extra111.py): 1,441 eligible parameter pairs through m=35 passed. Independent review and priority pending; no claim for s≥2 from this construction alone.


[Agent 111: exact two-extra-color threshold](im-results/two-extra-color-agent111.md). If d>0, r<d(m−r), **w^1=n+2 iff d(m−r)≤min(2r,m)**; otherwise w^1≥n+3. The row constraint at t=n+2 is equivalent to disallowing both extreme colors in one row. The residue-capacity deficit forces their combined degree bound; spare hole deletions realize it. Identifying their two vertices in the column-color graph allows König's theorem to assign rows meeting the full constraint. [Diagnostic](sims/near_interval_two_extra111.py) passed 1,982 one-extra and 492 two-extra parameter pairs through m=40. Thus n, n+1 and n+2 are now completely characterized. Independent review and scoped priority pending.


[Agent 111: arbitrary group-count first-exceptional family](im-results/group-phase-agent111.md). For m=gr, g,r≥2, n=(r−1)m+r, **w^1=n+g−1** exactly, including arbitrarily large excess g−1. Cyclic row-group phases shift only at holes; overloaded windows propagate their unique duplicate phase until an old group expires. This realizes contiguous row palettes at the residue lower bound, then Latin-square expansion gives a proper full matrix. [Construction](sims/near_interval_group111.py): 361 group-level cases and 49 full matrices passed. Independent review and priority pending.

**Next obligations:** extend actual matrix constructions to s≥3 at the relaxation threshold or prove additional constraints; analyze wrapped starts for t>(q+1)(m+1); compare remaining exact families with published bounds. No claim of unrestricted formula.
