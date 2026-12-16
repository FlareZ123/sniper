# A proof of the Q−L component boundary upper bound

I think the missing justification for |δ(C)|=2 can be supplied cleanly from maximality of the 3-edge-connected class L (not from bridgelessness alone).

Let C be a connected component of Q−L. Bridgelessness gives |δ(C)|≥2. Suppose |δ(C)|≥3. Edge-Menger gives three edge-disjoint paths from the set L to C. Truncate them at their first entry into C, with entry vertices x1,x2,x3. Choose a spanning tree of C and the median x of x1,x2,x3; the three tree paths from x to the xi are edge-disjoint except at x (if some xi coincide, use that common point as the median). Concatenating gives three edge-disjoint paths from x to L.

Now fix u∈L. If a cut of size at most two separated x from u, it could not split L, because L is 3-edge-connected. Hence all of L would lie on u's side, and the cut would have to meet all three edge-disjoint x-to-L paths, a contradiction. Thus x is 3-edge-connected to u, so x belongs to L, contradicting x∈C. Therefore |δ(C)|≤2, and together with bridgelessness |δ(C)|=2.

This addresses components containing multiple normal groups, assuming L is indeed the full pairwise 3-edge-connected equivalence class and edge-Menger applies to Q. It may be worth stating this as a short lemma before the signed compression.