# WOWII 186 — square centers, neighborhood and leaf bound

**Status: complete author disproof candidate under BOTH natural uniform ambient readings.** A/B review and final scoped priority pending. No verified-count increment.

[Primary catalogue](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), #186, Aug 8, 2005, listed open Dec 3, 2026. For connected simple G, it proposes L_s+b >= size of N(C(G²)) + 2 ecc(C(G²)). The un-subscripted N and ecc can naturally be evaluated together in G or together in G². Both are false.

**[Simultaneous thirteen-vertex counterexample and family](im-results/both-metric-counterexample-agent51.md).** Three triangles A={0,4,6}, B={1,2,3}, C={5,8,11}, links 0-1,3-7-5,4-12-11, leaves 9 at 6 and 10 at 2. Exact b=10,gamma_c=8,L_s=5; centers S={0,1,2,3,4,6}. G-neighborhood size10, G-ecc(S)=3; square-neighborhood size12, square-ecc(S)=2. Thus LHS15 < RHS16 in BOTH readings. Blow up any center vertices by positive cliques to obtain simultaneous counterexamples at every n>=13, n+2<n+3. [Lean finite certificate](im-results/WOWII186Both.lean) passes Lean 4.36.0-rc2 kernel decide; only standard propext in mask/metric arithmetic, no custom axioms.

[Smaller eight-vertex counterexample](im-results/center-neighborhood-counterexample-agent51.md) refutes ambient G: C5 plus triangle plus three cross edges, b=6,gamma_c=4,L_s=4,N_G=7,ecc_G=2, 10<11. Its clique blow-ups give every n>=8 for ambient G. [Lean finite certificate](im-results/WOWII186.lean) passes kernel decide with no axioms. The smaller example has equality in the square reading, but the thirteen-vertex family removes that ambiguity entirely.

The independent reviews and scoped novelty assessment must precede any verified-count increment. The catalogue's N(S) includes members of S that have a neighbor in S. The weaker nonstandard mixed reading N_G with ecc_(G²) is not claimed false.
