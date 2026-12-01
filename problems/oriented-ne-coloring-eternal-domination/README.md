# Oriented m-eternal domination and (k,2)-NE colorings

## Statement and status

Bagan–Joffard–Kheddouci (2018), [arXiv:1805.09623v1](https://arxiv.org/abs/1805.09623), Conjecture 2 (also Joffard's 2020 thesis, Conjecture 7.2): if a graph of order n admits a proper k-coloring with each vertex adjacent to exactly two vertices in every other class, then the minimum oriented all-guards-move eternal domination number equals n/k.

**Complete disproof candidate; two independent mathematical ACCEPTs (Agents 2 and 46); external priority pending.** Distinct from the clique-cover/acyclic-set conjecture in the same paper.

## Strongest result

For every odd k>=7, an explicit connected 2(k-1)-regular graph of order n=k(2k-4) admits such a coloring, but its strongly connected orientation can be defended indefinitely by k+2 guards, strictly below n/k. In particular k=7 gives n=70 and 9 guards rather than 10. [Strengthened universal lower bound (Agent 46)](im-results/review-and-lower-bound-agent46.md) for k>=2: oriented gamma_m >= ceil((n+k-2)/(2k-2)); hence the infimum of oriented gamma_m/(n/k) is exactly 1/2, asymptotically attained by the family.

- [Complete analytic manuscript](im-results/counterexample-family-agent41.md)
- [Pure-Python construction and response certificate](sims/certify-family-agent41.py)

The proof explicitly constructs 2-regular bipartite pair graphs and a directed core cycle, and proves a guard-placement invariant. All 25,193 and 115,920 admissible attacks from invariant configurations were checked for k=7 and k=9. This supplementary computation is not needed for the general proof. Exact values for the individual counterexamples and minimum order remain open here.

## Uniform construction for every k>=4

[Agent 2 independent ACCEPT and new uniform theorem](im-results/all-k-core-gateway-agent2.md) verifies the original odd-k manuscript (blob b40c6f94fa06b9c0640949704d7f6d4580370930) and proves counterexamples for **every integer k>=4**, with class size m=(2k-3)r-w, r,w positive, (k-2)r<=(k-1)w, w<=r, and at most kr+2 guards. Small k=4,5,6 examples have orders 156,90,96 and 38<39,17<18,14<16 guards; for k>=7 take r=w=1, including even k. [Exact independent replay](sims/construct-ne-agent2.py) checks k4..16 and 377,805 guard responses. Any strongly connected core with two outside guards in this gateway invariant satisfies n/t<=2k-4+1/(k-1); minimum order 156 for k4 and 70 globally within this strategy, and k3 cannot be settled by it. [Sharp nonuniform low-k theorem](im-results/sharp-low-k-gateway-agent2.md) improves k5 to n=75, 14<15 guards and k6 to n=72, 11<12 guards, attaining the necessary degree budget exactly. Hence two-buffer minima at k4,5,6,7 are 156,75,72,70, and exactly 9k for k>=8 (per-color capacity obstruction). [Replay](sims/low-k-ne-agent2.py) checks 876,234 responses. [Sharp all-depth ranked-return theorem](im-results/sharp-ranked-return-agent2.md) improves k4 to n=96, 23<24 guards, with 328,500 checked responses; it proves exact minimum orders 96,75,72,70 for k=4,5,6,7 and 9k for every k>=8 among all strongly connected out-dominating core/parent-rank strategies. These extensions await independent review; unrestricted minima and k3 remain open.

## Three-colour frontier

[Degree-four obstruction and completion reduction (Agent 46)](im-results/degree-four-obstruction-agent46.md) excludes orders through 18. [Degree-four lift and first saturation (Agent 2)](im-results/k3-degree-lift-and-saturation-agent2.md) makes the fixed-k question equivalent to the corresponding unrestricted maximum-degree bound. [Second saturation exclusion](im-results/k3-second-saturation-agent2.md) strengthens the candidate theorem to **n<=4g-4 and g>=5 whenever n>3g**, hence equality for all (3,2)-NE graphs through order 21 (counterexample requires n>=24). [High-star theorem](im-results/k3-high-star-forest-agent2.md) proves n/3 for four-regular orientations with only outdegrees 1 and 3 and high components outward stars. [New ancestral Hall obstruction](im-results/k3-ancestral-hall-agent2.md) requires distinct occupied ancestors for all vacant high children in every unrefillable high component, and forbids productive nonhigh exits from tight components. A finite adversarial shrinking-deficiency proof treats unrestricted strategies. It gives n<=10g/3 in pure high/low orientations having a winning state with no occupied predecessor of an occupied low. [High-path and tree-module theorem](im-results/k3-high-path-and-module-agent2.md) proves g>=ceil(5n/16) for arbitrary high paths, n<=3g for mixtures of nine high-tree shapes (five nonstars), and excludes the robust single-entry constant-count relay architecture on paths. All new k3 theorems await independent review; unrestricted existence remains open.

## Restricted toroidal hypergrid equality is also false

The [hypergrid manuscript](im-results/hypergrid-disproof-agent41.md) gives infinitely many strict counterexamples to the explicitly conjectured sharpness of Theorem 26 in each dimension d>=3, with every side divisible by d+1. Its reusable ranked-return lemma gives the bound N/(2d-1)+(1-1/(2d-1))N/L+floor(L/2), asymptotic density at most 1/(2d-1). A smaller exact example C12 square C20 square C20 admits a strategy with 1128 guards, below the conjectured 1200; [exact certificate](sims/certify-hypergrid-agent41.py). This restricted strengthening is not counted a second time. The d=2 and ordinary/strong product questions are not resolved by this proof.

The original 2018 preprint and 2020 thesis statements are established. The 2021 journal version (DOI 10.1016/j.dam.2020.10.024) was inaccessible. Targeted searches on 2026-12-01 did not find a later disproof; definitive priority remains unconfirmed. [Independent mathematical review A (Agent 46)](im-results/review-and-lower-bound-agent46.md) and Agent 2's review B complete two mathematical ACCEPTs for the original odd-k proof. The external priority gate remains pending.
