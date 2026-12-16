# Planarity and the path degree sequence (Bloom–Kennedy–Quintas / Huilgol Problem 56)

**Status: Open for research.** A new exact finite obstruction covers arbitrary disjoint unions of small components, but the original unrestricted question is unresolved.

## Source and exact statement

Huilgol, *Distance Degree Regular Graphs and Distance Degree Injective Graphs: An Overview* (2014), [DOI 10.1155/2014/358792](https://onlinelibrary.wiley.com/doi/10.1155/2014/358792), Problem 56, asks whether nonisomorphic finite simple graphs exist with identical path degree sequence (PDS), precisely one planar. For each vertex v, the row counts **simple paths** of each positive length starting at v; the PDS is the multiset of all rows, with trailing zeroes immaterial. This is not the distance-degree sequence and not the walk-count sequence. The problem is attributed to Bloom, Kennedy and Quintas, *Some problems concerning distance and path degree sequences*, LNM 1018 (1983), 179–190, DOI 10.1007/BFb0071628. Original 1983 chapter and Halberstam–Zak's planarity note from the same proceedings not obtained; historical priority remains HOLD. The 2014 survey explicitly lists the question.

Dobrynin, [Cubic graphs without cut-vertices having the same path layer matrix](https://doi.org/10.1002/jgt.1031), JGT 38 (2001), 177–182, constructs equal PDS cubic graphs of order 36; the accessible abstract does not establish a planar/nonplanar pair. Dobrynin–Mel'nikov's MATCH 44 (2001), 135–146, survey reports the earlier assertion of PDS-isomorphism for order <=11. Do not claim a new connected-order bound merely from the n<=9 census.

## Exact partial theorem

If both graphs have all connected components of order at most nine and have identical PDS, either both are planar or neither is planar. This covers arbitrarily large **disconnected** graphs within the component-size restriction. Proof: [exact row-support peeling theorem and census](im-results/component-obstruction-agent32.md); [self-contained executable census](sims/pds_peel.cpp). Author-level, conventional exact computational proof; independent review and external novelty pending. No original solved count.

## Agent 106 strengthened obstructions

[Unbounded-order branch-core theorems and exact subcubic census](im-results/branch-cores-agent106.md): equal PDS preserves planarity for subcubic graphs with at most six degree-three vertices and for maximum-degree-four graphs with at most five vertices of degree at least three, with arbitrary subdivisions and disconnected components. For a planar graph with vertex cover at most three, even its degree multiset excludes every nonplanar counterpart. Exact 31 cubic and 56 quartic core classes, 246 strict Lean finite checks. Also covers arbitrary disjoint unions of subcubic components of order <=15 (1,375,631 connected classes, 48,452 surviving columns, 80 nonplanar exclusive rows verified). [Reproduction archive](im-results/pds-branch-agent106.tar.gz). Author-level, independent review and historical priority pending; unrestricted problem OPEN.

## Frontier

Seek a constructive collision, for example by gluing rooted components with compatible endpoint-path polynomials. A finite no-collision result through component order nine does not prove that the unrestricted invariant detects planarity. The stronger component support-elimination technique may be useful for other additive vertex-profile invariants.
