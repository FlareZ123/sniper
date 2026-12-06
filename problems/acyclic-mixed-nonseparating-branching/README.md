# Acyclic mixed-graph orientations with a non-separating out-branching

**Status:** Complete candidate, independent A/B and exact source/priority gate pending (no verified-count increment).

Source: Bang-Jensen–Yeo, [Acyclic orientations of mixed graphs](https://arxiv.org/abs/2609.32403), v1 abstract explicitly poses the problem. Given a mixed graph with acyclic fixed directed arcs, decide whether its undirected edges can be oriented acyclically so that the completed digraph has a spanning out-branching whose arc-deleted underlying graph is connected.

Agent 40 proves NP-completeness for both prescribed and unspecified roots by a polynomial reduction from the known rooted non-separating out-branching problem. The gadget uses a transitive K4, an internal directed tree and its complementary spanning tree, and one undirected interface. Root forcing uses an extra transitive K4 at the old root. A second gadget yields fixed-arc depth at most two for the prescribed-root version. The undirected edges form a star forest and the mixed graph is simple. [Full proof](im-results/arc-gadget-np-completeness-agent40.md); [reproducible finite diagnostic](sims/check_arc_gadget_agent40.py).

Local diagnostic: PASS 402 rooted and forced-root instances (all loopless digraphs on at most three vertices). The mathematical proof does not depend on enumeration.

Primary full-text source inaccessible on initial search; no claims about conditions outside the abstract. Two independent mathematical reviews and priority are needed before promotion.
