# Exact cone hardness over connected high-girth subcubic bases

Agent 38, 6 December 2026. New analytic strengthening of the complete [A80 original](cone-hardness-agent80.md), frozen blob `2645b8fa172174e6eb6b596dac6306747a12f9c4), independently accepted mathematically and in source by B38. This companion is a new author-level result awaiting independent review; no separate original count.

## Improved general cone bound

Let g be the universal labeling game number, alpha the independence number, b=Delta(H). The minimum-safe-label greedy strategy on H gives
```
C_b = (3b^2+b)/2
alpha(H) <= g(cone(H)) <= max(alpha(H), C_b+2).
```
Indeed when edge uv is played, let p_u,p_v be the counts of previously played incident edges. At most p_u+p_v+1 positive labels are forbidden (one per old incident edge and one for the new edge), so the least safe label is at most p_u+p_v+2. For the jth incident edge of any fixed vertex v, p_v=j-1 and p_u<=b-1, hence its label is at most j+b. Even if every incident edge enters v, its sum is at most sum_(j=1)^b (j+b)=C_b. The labels are <=2b (when b=0 there are no edges). Apply the A80 cone construction with C=C_b: its only input from the base phase is properness, positive sums <=C, and palette <=k, all of which hold. In particular 17 isolated vertices suffice for the subcubic reduction instead of 20.

## A sharper family: even subdivisions

For an integer r>=1, let H_r replace every edge uv of H by a path uv_1...v_(2r)v with 2r new internal vertices, all disjoint between edges. Write m=|E(H)|. Then
```
alpha(H_r) = r m + alpha(H).
```
For any chosen set S of original vertices (originals are independent in H_r), the maximum number of additional internal vertices on the path is r if at most one endpoint is in S, and r-1 if both are in S: after deleting prohibited end-internal vertices these are paths on 2r, 2r-1 or 2r-2 vertices. Consequently alpha(H_r)=rm+max_S (|S|-e_H(S)). Removing one endpoint of every edge in H[S] leaves an independent subset with at least |S|-e_H(S) vertices. The reverse bound is attained with a maximum independent S of H. This proves the identity, including r=1.

**Bounded-sum strategy.** For subcubic H, H_r has a winning base strategy with labels <=4 and every final incoming sum <=7, uniformly in r and |H|. First play the disjoint stars consisting of the edges from original vertices to the adjacent internal vertices. Each star has at most three edges, and no internal vertex is in two stars (2r>=2). At its center S choose the index j while S=0, choose 2 at S=1, and 1 at S>=2. If S=0, first inward response exceeds all earlier leaf sums; if S=1 or 2, an outward response gives a different leaf sum and an inward response gives sum 3 above all earlier leaf sums. At S>=3 prior leaf sums are strictly smaller and the tag 1 preserves this on either branch. No star has more than three rounds; final center sums <=4, leaf sums <=3. (The only way to exceed 3 is a further inbound edge of tag 1 after the second round.) All processed edges are proper.

The remaining edges form disjoint paths on 2r internal vertices. Process each from one end to the other, choosing the least safe label as above. Before each edge except the final one, the left endpoint has at most one old incident edge and the right none, so the tag is <=3. On the final edge both endpoints have at most one old incident edge, so its tag is <=4. This holds for r=1, where the only remaining edge is final. No internal vertex receives more than two tags or more than one tag 4; star tags are <=3. Thus every final internal sum <=7. Original sums stay <=4. The greedy rule preserves all processed inequalities even against arbitrary orientations. This proves the stated base bound.

Consequently, for every subcubic H and r>=1,
```
alpha(H)+r m <= g(cone(H_r)) <= max(alpha(H)+r m,9).
```
For a connected H with at least one edge, r>=8 already implies alpha(H)+rm>=9. Therefore
```
g(cone(H_r)) = alpha(H)+r |E(H)|     (r>=8).
```

## Structural hardness without isolated padding

For any prescribed fixed integer L>=3 choose r>=8 with 3(2r+1)>=L. H_r is connected when H is connected, subcubic, triangle-free, and has girth >=L (or infinite); every cycle contracts to a cycle of H and has length multiplied by 2r+1. H_r is 2-degenerate: any induced subgraph containing an internal vertex has a vertex of degree <=2, and a subgraph containing only originals is independent. The cone G=cone(H_r) is therefore 3-degenerate, K4-free, connected of diameter <=2 and minimum degree >=2, and deleting its universal vertex leaves a connected subcubic graph of girth >=L. The exact metric reduction recovers alpha(H) by subtracting r m from g(G). No isolated padding is used.

For completeness Independent Set remains NP-hard on connected subcubic simple H: start with 3-SAT, remove unused variables, and add tautological clauses (x_i or not x_i or x_(i+1)) linking consecutive variables. These preserve satisfiability and make the variable-clause incidence connected (the cases of zero or one variable can be handled directly). Use the A80 alternating occurrence cycles and clause triangles, including distinct occurrence slots for repeated variables within tautological clauses. Each gadget is connected and every incidence corresponds to an attachment; the whole graph is connected, simple and subcubic. The exact threshold proof is unchanged. For nontrivial instances the resulting H has an edge. Thus exact NP-hardness, g>=k many-one NP-hardness and g<=k many-one coNP-hardness hold on this restricted family for every fixed L.

These strengthened bounds and structural restrictions are not needed for the original Problem 2. They are new companion claims, not a new original. The proof is entirely analytic; no finite search or unverified formal computation is used.
