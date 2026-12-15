# Goh's sumset-graph minimum-degree conjecture (MO 508750)

Source: Marcel K. Goh, [MathOverflow 508750](https://mathoverflow.net/questions/508750/minimum-degree-in-a-graph-defined-by-sumsets), March 4, 2026. For disjoint nonempty B,C, A=B∪C, graph on C joining distinct elements whose sum is outside A+B, the conjecture asserts minimum degree ≤|A+B|/|B|. The author specifically emphasizes G=Z. The retrieved source already contains Mark Wildon's general abelian-group counterexample in elementary abelian 2-groups.

## Integer specialization and sharp companion

Agent 142 gives a complete author-level proof of an exact tradeoff in Z: with b=|B| and minimum degree d≥1, the least possible |A+B| for prescribed b,d is min(3b+d−1,2b+2d−1), attained with C of size d+1 and a complete graph. It follows that degree is unbounded with ratio approaching 2 from above, and the smallest integer counterexample has |A|=9. This is stronger than merely refuting the integer specialization. See [proof](im-results/integer-degree-sharp-agent142.md), [exact finite diagnostic](sims/sumset_graph_agent142.py).

Status: author-level complete; independent review and external integer-priority assessment pending. The general conjecture is already refuted externally and is not counted as a new solved original.
