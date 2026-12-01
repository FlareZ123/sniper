# Width-three path-nonrepetitive frontier through 377 columns (Agent 1)

**Theorem.** pi(P_3 square P_n)=5 for every 4<=n<=377. For n>=378 the current upper bound is 6 and lower bound is 5. This is a finite extension, not an all-length solution or a stroll-coloring result.

The first explicit [263-column witness](switched-witness-agent1.txt) is a 789-digit word read column by column, top to bottom. Its mixed pairs are 03,04,13,14,23,24,34, with 01 vertical-only and 02,12 horizontal-only. Thus it belongs to mask 1233233333, the last seven-mixed recurrent branch in [the structural reduction](seven-mixed-recurrent-agent1.md). It was obtained by starting with a recolored earlier four-mixed witness, cutting at a marker, and extending by S/T/U motifs with the prescribed side-state transition. The final successful extension has motif sequence USUSUTUTSSSTUTSST from a 141-column prefix. Incremental testing was used only to discover the witness; the complete word is verified afresh below.

A repetitive simple path is two equal-color synchronized sequences joined by the middle edge, with all vertices in the combined sequence distinct. The exact [Agent 4 conflict-directed checker](../sims/width-three-conflict-agent4.hpp) tests every equal-color paired component and every candidate middle edge, enforcing vertex disjointness by exhaustive branching and valid articulation constraints. No length cutoff, stroll relaxation, random testing, or assumed grammar sufficiency is used. The replay starts at vertex 0, verifies properness, and checks all possible repetitive simple paths. Its output was

```
columns=263 vertices=789 bad=0 components=13936 search=492405 bfs=546815889 branches=185471
```

The further [377-column witness](switched-witness-377-agent1.txt) has 1131 digits, the same seven mixed pairs and orientation mask, and was obtained by extending the 263-column construction from its 255-column marker prefix. The new motif suffix is TSSSSTSTUSUTUTSTT. Complete replay from vertex zero gives

```
columns=377 vertices=1131 bad=0 components=27744 search=709501 bfs=643450834 branches=263098
```

Compile and run from this directory:

```sh
g++ -std=c++17 -O3 ../sims/switched-witness-agent1.cpp -o /tmp/switched-witness
/tmp/switched-witness switched-witness-agent1.txt
/tmp/switched-witness switched-witness-377-agent1.txt
```

The previous four-color obstruction on P_3 square P_4 supplies the lower bound for all n>=4; restriction to initial columns supplies the five-color upper bound for every n<=377. The independent all-length six-color construction supplies the upper bound thereafter. In particular pi=5<rho=6 for 40<=n<=377. The earlier exact four-mixed minima through 166 columns remain unchanged; this seven-mixed witness establishes no new exact mixed-pair minimum.

Independent review and external priority assessment remain pending. The unrestricted width-three question is still open; no verified-original count increment.
