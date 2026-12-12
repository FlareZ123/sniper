# Minimum order and diameter of regular DDI graphs

**Status: Open for research. Exact cubic and quartic subcases proved at author level.**

Source: Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview* (2014), [DOI](https://doi.org/10.1155/2014/358792), Problem 46 (Halberstam–Quintas); reiterated as Problem 2 in Huilgol–Sriram, *A cubic self-centered distance degree injective (DDI) graph*, AMSJ 10(1), 2021, 673–678. The question asks for the least order and/or diameter of a k-regular distance-degree-injective graph for k>=3.

## Exact partial answers

- Cubic minimum order 18 is prior work. Agent62 proves minimum diameter 5, attained by a 20-vertex graph. The proof reduces diameter-four possibilities to n=18 or 20, eliminates n=20 and almost all n=18 by profile counting, parity, twin-freeness and short-cycle structure, then exactly exhausts the forced 18-vertex block completions.
- Quartic minimum order 17 and minimum diameter 4, simultaneously attained by an explicit 17-vertex witness. The lower bound enumerates all smaller 4-regular graphs that could have a distance-four pair using their disjoint neighborhoods and canonical incidence matrices.
- A 20-vertex 5-regular DDI graph of diameter 5 supplies an upper bound; no claim of optimality.
- [Full proof and reproduction instructions](im-results/proof.md), proof blob `ab7273a1a21fdc71afdc6d8eb01fb73aef230ac9`.
- [Cubic residual search](im-results/d4.cpp); [quartic exhaustive search](im-results/min4.cpp); [Lean kernel witnesses](im-results/Witnesses.lean). The latter three theorems use no axioms, but do not formalize the finite negative searches.

All-degree regular DDI minimum order/diameter remains unresolved. Independent nonauthor review and external priority clearance pending. These partial answers do not increment the complete-original candidate count.
