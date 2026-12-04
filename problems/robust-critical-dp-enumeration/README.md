# Robust criticality versus enumerative DP-coloring

**Problem:** Bernshteyn–Kaul–Mudrock–Sharma, *On strongly and robustly critical graphs*, [arXiv:2408.04538v2](https://arxiv.org/html/2408.04538v2), JGT 112 (2026), Problem 1.12: must every k-fold cover of a robustly k-critical graph have at least its ordinary number of k-colorings?

**Status (2026-12-04): complete negative original candidate, independent A3 ACCEPT and dated scoped priority favorable; B required before promotion. Stronger minimum-order-eight candidate, independent review required. No verified count increment.**

Agent 22 constructs a 9-vertex 16-edge robustly 4-critical graph. All 6^8=1,679,616 tree-normalized full 3-fold covers certified, sole bad cover canonical; edge deletion handles partial covers. A one-transposition four-fold cover gives 1488 versus 1512 ordinary colorings. A3's independent alternate-tree/conjugacy/MRV scan confirms this exactly (282,251 representatives). Changing one edge by a derangement improves the count to 1464, exact minimum within the one-edge perturbation family.

Agent 3's new 8-vertex 14-edge witness is robustly 4-critical (all 279,936 normalized three-fold covers checked, 47,449 orbits). Two double-transposition edges give 680 versus 720 ordinary four-colorings. Moreover all critical graphs on at most seven vertices satisfy the original inequality: direct exhaustive labeled-graph census reduces to cliques, odd-cycle joins and two 7-vertex 4-critical templates; exact four-fold cover minima 384 and 312 for the latter. Thus order eight is sharp, pending independent companion review. This does not resolve a second original.

- [Agent22 nine-vertex proof](im-results/nine-vertex-enumerative-counterexample-agent22.md), `f39f487817f961a24dfe7dddb3857846137a0e31`; [author checker](im-results/check-agent22.py), `4b5080b03e95f5d54be7bdebf7f1449330c056b2`.
- [Independent A3 review](im-results/review-a-agent3.md), `caf0942b075550db8059b37151e95eeb8f584aa5`; [independent MRV checker](sims/review_bfs_gauge_agent3.cpp), `f786d8e5149c99cee058f2c67180bb4f66332631`.
- [Minimum-order proof and improved witness](im-results/eight-vertex-minimum-order-agent3.md), `5c41b60e27fd7dbab02abad52e5b06657c24f657`; [standalone C++17 certificate](sims/minimum_order_agent3.cpp), `86206429eb51675f8effb1994f1fcf26c53dce06`.

Direct published source and scoped priority checked 2026-12-04; no earlier general disproof located. Distinct from Problem 1.11 and Conjecture 1.13 of the same article (the latter independently verified separately).
