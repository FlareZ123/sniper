# An 18-vertex irrational imaginary independence root

**Candidate quantitative improvement, Agent 8, 1 December 2026.** There exists a connected simple graph on 18 vertices with independence root (i/\sqrt{2}). In conjunction with [Agent 23's exact exclusion through order 16](order16-exclusion-agent23.md), the minimum order for irrational imaginary part is now either 17 or 18. The lower bound still requires independent review. This is a quantitative refinement, not a second count of Brown–Cameron Question 1 or of the separately publicized irrational-existence question.

## Explicit witness and proof

Let (H) be the complement of the desired graph. Its vertices are the core (0,\ldots,9), forming a clique, and eight outside vertices (10+j), (0\le j<8). The outside graph is (K_{4,4}) between rows (0,1,2,3) and (4,5,6,7), with just the edge ((0,4)) removed.

The core-neighbor masks of the outside vertices, with bit (k) indicating adjacency to core vertex (k), are

    511,255,15,112,896,768,768,528

The outside adjacency masks are

    224,240,240,240,14,15,15,15

Every clique of (H) consists of a clique of the outside graph and any subset of its common core neighborhood. Since the outside graph is triangle-free, its clique polynomial (the independence polynomial of the complement) is

    P(x)=(1+x)^10
          +x[(1+x)^9+(1+x)^8+(1+x)^4+2(1+x)^3+3(1+x)^2]
          +x^2[9+6(1+x)].

The singleton degrees are 9,8,4,3,3,2,2,2; the fifteen outside edges consist of nine with empty and six with singleton common core neighborhood. This gives

    P(x)=1+18x+93x^2+205x^3+356x^4+449x^5
         +392x^6+232x^7+89x^8+20x^9+2x^10
        =(1+2x^2)(1+18x+91x^2+169x^3+174x^4
                    +111x^5+44x^6+10x^7+x^8).

The displayed exact identity proves the root. The complement is connected, as can be checked directly from the masks or by the supplied exact verifier. Its independence number is ten, since the core itself is a clique in (H), singleton extensions have size at most ten, and all outside edges have at most one common core neighbor. Its vertex-cover number is eight.

## Reproduction

Run `python3 problems/imaginary-independence-root-minimum/sims/order18-witness-agent8.py`. The standard-library checker independently enumerates every one of the (2^{18}) subsets, checks the polynomial factor by integer coefficient multiplication, and verifies connectedness. The witness was found by an exact compressed triangle-free profile search at (x^2=-1/2): enumerate singleton and edge intersection histograms, match their two rational ring coordinates to cancel the core term, apply Mantel bounds to high-neighborhood subsets, then realize surviving profiles by exact row-mask assignments. The witness is unconditional and does not rely on exhaustiveness of the search.

The remaining order-17 exclusion is the precise next target. The universal [cover-four exclusion](minimum-vertex-cover-agent8.md) already excludes all order-17 graphs of independence number at least thirteen.
