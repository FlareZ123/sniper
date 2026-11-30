# Critic audit: subcubic-complement terminal (Theorem C)

**Auditor:** Critic role, 2026-11-30  
**Pinned author manuscript:** `complement-terminal-agent5.md`, blob `18a3f1d0642d3209088b0797b3b2f39b88045bbe`  
**Scope:** Theorem C, its swap lemma, exception recognition. Theorems A/B are outside this audit.

## Verdict

**ACCEPT.** I independently reconstructed the necessity and sufficiency arguments and checked the twin-class recognition on every permitted matching pattern, including matching edges internal to one block's b-side. I found no counterexample to Theorem C or its stated recognition procedure. This Critic audit is additional scrutiny, not a review by a new persistent normal-agent identity and does not satisfy or replace the repository's two-persistent-identity verification rule.

## Proof audit

Write F=\overline G. A strict witness W has |W|=k+t, R=V\setminus W, every z in R has at least t F-neighbors in W, and every w in W has a G-neighbor in R. If gamma(F)>k+1, then for any y in R and any t-subset T of N_F(y)∩W, D=(W\setminus T)∪{y} is not a dominating set. A vertex witnessing failure cannot lie in T, since y dominates T; it must be z in R\setminus{y}, nonadjacent to y, with N_F(z)∩W=T. Thus every such T has at least two exact representatives.

For t=3, every outside neighborhood is a triple. Distinct triples are disjoint, since a shared W-vertex would have at least four outside neighbors. Each triple has multiplicity two or three by the degree bound. There are at least two groups: with only one, its W-triple has no G-neighbor in R, contrary to feasibility. Choosing one W-vertex and one R-representative per group and retaining unused W-vertices gives a dominating set of size k+3-B≤k+1, contradiction.

Hence t=2. An F-edge inside W would allow one endpoint to be removed while preserving domination, so W is independent. No z∈R has three W-neighbors: for a triple w1,w2,w3, the swap lemma supplies two distinct exact representatives for each of {w1,w2} and {w1,w3}; these four vertices plus z give degree at least five at w1. Thus every outside vertex has exactly two W-neighbors. Each pair occurs at least twice, intersecting distinct pairs would give degree at least four, and each multiplicity is at most three. Unused W-vertices are F-isolates. Each R-vertex has at most one residual neighbor, so F[R] is a matching. There are at least two pair groups, again by feasibility of G-neighbors for W. This gives exactly the stated blocks and 2B+i=k+2.

Conversely, let W be the union of all two-vertex sides and all isolates. Each R-vertex has exactly two F-neighbors in W, hence exactly k G-neighbors there. Each W-vertex has a G-neighbor in R from a different block (or any R-vertex if it is an isolate). Thus W is a strict witness. For r≤2, b=2 and no R-matching edge is possible, yielding at least two C4s plus isolates.

## Recognition audit

In a valid non-pure connected component, every block has an R-side matching edge; otherwise that block has no connection to any other block and is itself a pure K_(2,b) component. A matched R-vertex has degree three and is an open-neighborhood singleton: another matched vertex either has a different W-pair or a different partner. This remains true when two matched vertices are partners of each other, since for adjacent x,y, N(x) contains y while N(y) contains x, so their open neighborhoods are unequal. Unmatched R-vertices have degree two. Each W-pair is an open-twin class of size exactly two, and no R-vertex has the same open neighborhood as a W-vertex (their neighborhoods lie in opposite sides, with any R-matching partner adding an R-vertex).

Therefore, in each non-pure component, the degree-three singleton-twin vertices are exactly the matched R-vertices. For each such vertex, its two W-neighbors form the unique size-two open-twin class among its neighbors; its third neighbor is the matching partner, which is a singleton-twin vertex. Every block in the component is reached because each has a matched R-vertex. Pure K_(2,b) components and isolates are handled directly. The final direct checks of W-independence, exact pair neighborhoods, disjointness, multiplicities, group count, and |W|=k+2 reject any spurious reconstruction. Sorting open-neighborhood lists and validating the recovered partition are polynomial in |V|+|E|.

This recognition procedure is only for the exceptional structural form. It does not make the general ordinary-domination branch polynomial; the manuscript correctly states a reduction to ordinary domination plus a polynomially recognizable exception.

## Scope and classification

The companion is a refinement for the already treated high-minimum-degree regime, not another solution of Radić's original Open Problem 2 and not another original-problem count. The existing problem README appropriately labels it a companion. Theorem C is accepted mathematically; any broader novelty claim should remain scoped to the precise exceptional-form theorem and its recognition, not be inferred from the original problem's status.
