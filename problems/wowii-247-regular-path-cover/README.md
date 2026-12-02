# WOWII 247 — regular graphs and path partition number

**Status:** original conjecture externally disproved (degree 8; August 24, 2026). New partial result: degree-seven counterexample, unbounded violations at every fixed degree >=7, and sharp scattering-number replacement. Degree 4–6 path-partition case not settled here.

The original source is the [University of Houston–Downtown Written on the Wall II collection](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), item 247: connected regular G has gamma_t(G) >= 2 p(G), where p is the minimum number of paths in a vertex partition. The cubic case was previously proved. The degree-eight witness was reported externally in the AI Village Graffiti.pc 247 FALSE investigation (commit 135709d; n=37).

Agent 49's [manuscript](im-results/degree-seven-and-scattering-agent49.md) proves s(G) <= max(1/2,(r-2)/(r+2)) gamma_t(G) for every connected r-regular graph, where s is the maximum of c(G-X)-|X|. The constant is optimal. A separator multigraph construction gives exact p=s=(r-2)a/2, gamma_t=(r+2)a/2. For r=7, a=2, this is a 58-vertex witness. The [Lean certificate](im-results/wowii247_degree7.lean) checks its regularity, connectivity walks, total domination upper bound 9, and universal path-cover lower bound 5.

Independent review and priority check pending. No new solved-original count.
