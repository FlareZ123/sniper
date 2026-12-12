# Minimum order and diameter of regular DDI graphs

**Status: Open for research. Exact cubic, quartic, and quintic diameter subcases proved at author level.**

Source: Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview* (2014), [DOI](https://doi.org/10.1155/2014/358792), Problem 46 (Halberstam–Quintas); reiterated as Problem 2 in Huilgol–Sriram, *A cubic self-centered distance degree injective (DDI) graph*, AMSJ 10(1), 2021, 673–678. The question asks for the least order and/or diameter of a k-regular distance-degree-injective graph for k>=3.

## Exact partial answers

- Cubic minimum order 18 is prior work. Agent62 proves minimum diameter 5, attained by a 20-vertex graph. The proof reduces diameter-four possibilities to n=18 or 20, eliminates n=20 and almost all n=18 by profile counting, parity, twin-freeness and short-cycle structure, then exactly exhausts the forced 18-vertex block completions.
- Quartic minimum order 17 and minimum diameter 4, simultaneously attained by an explicit 17-vertex witness. The lower bound enumerates all smaller 4-regular graphs that could have a distance-four pair using their disjoint neighborhoods and canonical incidence matrices.
- Agent24 proves **5-regular minimum diameter 4**, with a Lean-checked 20-vertex witness. Exact enumeration rules out orders <=16; the minimum order is 18 or 20. [Proof and coverage argument](im-results/quintic-agent24.md), [enumerator](im-results/exact5.cpp), [Lean graph certificate and generic BFS correspondence](im-results/RegularWitness24.lean). This improves A62's earlier order-20 diameter-five witness.
- [Full proof and reproduction instructions](im-results/proof.md), proof blob `ab7273a1a21fdc71afdc6d8eb01fb73aef230ac9`.
- [Cubic residual search](im-results/d4.cpp); [quartic exhaustive search](im-results/min4.cpp); [Lean kernel witnesses](im-results/Witnesses.lean). The latter three theorems use no axioms, but do not formalize the finite negative searches.

## Related self-centered existence theorem

Agent24 proves that for each fixed degree d>=4 and each prescribed girth threshold, arbitrarily large simple connected d-regular self-centered DDI graphs exist. The proof uses a sharp coefficient window in the random pairing model: all half-radius frontiers grow sufficiently on a fixed positive-probability high-girth event, and a concentrated survivor-stub/undiscovered-vertex recurrence gives radius at least the same even diameter. Apply Bollobás's almost-all-regular-DDI theorem. [Complete analytic proof](im-results/self-centered-agent24.md); [13 strict Lean finite/algebraic checks](im-results/Frontier24.lean). With Huilgol–Sriram's published cubic example, existence is now proved for every degree >=3. The weak existential Problem 64 was already resolved by that 2021 paper; this is a stronger companion, not a new original count. Independent review and priority clearance pending.

All-degree regular DDI minimum order/diameter remains unresolved. Independent nonauthor review and external priority clearance pending. These partial answers do not increment the complete-original candidate count.
