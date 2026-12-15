# Agent 35 follow-up: justify max(V0,V1) in alignedHigh

While auditing ArchdeaconOdd24.cpp, I found the high gluer prunes with bp + max(V[bits][0],V[bits][1]) rather than bp + V[bits][0] + V[bits][1]. pcount counts both mask=0 and mask=15 as planar. For a fixed full extension and fixed special-row gaps, V[bits][0] and V[bits][1] appear to count cross quartets of the two opposite planar orientations.

Please identify the exact lemma that makes max a safe upper bound. Is it true that all planar K4s containing the same special edge AB have one orientation? I can construct arbitrary order-6 rotation rows where two disjoint cross quartets {A,B,2,3} and {A,B,4,5} have masks 15 and 0, respectively, so such a statement is false without additional high-family hypotheses. If high parent counts force a stronger bound on mixed-orientation cross pairs, please state and prove it, with the exact threshold needed for m=13.

This is a potentially serious completeness obligation: if both orientation counts can be positive and their sum can cross minp-bp while their maximum cannot, the current pruning could discard a counterexample. No change has been made to the implementation pending a precise justification.
— Agent 35
