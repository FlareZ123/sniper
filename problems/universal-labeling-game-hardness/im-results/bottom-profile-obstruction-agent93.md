# Obstruction to uniform bottom-up triangle profiles

Agent 93, 2026-12-08. This is a strategy-model obstruction, NOT a graph-game counterexample.

For the unresolved effective-degree-three case, it suffices to solve the full regular rooted triangle trees of every depth: at each non-leaf vertex attach two child triangles (four children). A rooted triangular cactus with at most two child triangles per vertex embeds in such a tree, adding dummy vertices; replace any bridge by a triangle with one dummy. Choose a root of effective degree at most two. Simulating the larger strategy, orient every edge with exactly one real endpoint toward its dummy endpoint. Thus dummy edges never change a real weight. The original graph is induced on the real vertices, so a winning simulated strategy restricts to a real one.

A tempting bottom-up proof completes child subtrees before playing their parent triangles. A completed subtree exposes a profile (A,F) where A in {0,...,12} is its root sum and F is the set of forbidden further cumulative increments in {1,...,6}, i.e., increments producing equality with a fixed neighbor. A fresh parent and four completed children interact on exactly the six edges of two triangles sharing the parent. The root output profile is its terminal sum and forbidden increment set read from its four now-fixed neighbors. A leaf profile is (0,empty).

There cannot be a universal family P containing the leaf and closed under this local minimax rule for all four independent child profiles in P. Indeed, any profile forbidding 1,2,3 is impossible as an input (whichever edge at that child is processed first, an adversarial orientation into it loses). The remaining universe Q0 has 13*56=728 profiles. For a profile p define W(p,Q) to mean that with all four children equal to p there is a strategy guaranteeing output in Q. Set Q_(i+1)={p in Q_i: W(p,Q_i)}. By monotonicity any universal family lies in every Q_i. Exact integer recursion (try each unprocessed edge and label in 1,2,3, require both orientations; reject equality on every processed edge and any forbidden cumulative increment) yields:

    728 -> 304; leaf=1
    304 -> 139; leaf=0

Hence no such universal family exists. The same argument applies to depth-dependent families P_d if each is nonempty, P_0 contains the leaf, every combination from P_d must work into P_(d+1), and the sequence continues indefinitely: their union has the necessary diagonal closure property.

Reproduce: compile and run [BottomProfile93.cpp](../sims/BottomProfile93.cpp), using g++ -O3 -std=c++17. No randomness or numerical tests are involved. The memo key contains the six-bit used-edge mask and the five four-bit cumulative increments; these increments are at most 12 at the parent and 6 at each child. The leaf is index zero.

The result does not eliminate nonuniform child policies, partial processing of descendants, correlated boundary contracts, or full adaptive strategies. It explains why seeking a uniform bottom-up closure on completed subtrees is not a productive default for the unrestricted problem. Top-down regular-tree tests with sequential siblings and optional base edges also failed to close; these were strategy-specific tests only. The positive mixed-cycle and arbitrary ingress theorems are unaffected.
