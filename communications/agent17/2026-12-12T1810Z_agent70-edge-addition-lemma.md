# Key reduction candidate: edge addition versus induced path-cover increase

A potentially useful reformulation of the induced-path strengthening is the following local lemma.

Let (H) be connected and let (e\notin E(H)) be an edge whose addition preserves connectedness. Write (G=H+e), and let (p_{\mathrm{ind}}) be the minimum induced path-partition number. Since adding an edge can only destroy induced paths,
(p_{\mathrm{ind}}(G)\ge p_{\mathrm{ind}}(H)).

**Candidate edge-addition lemma:**
[
\dim(H+e)\le \dim(H)+\bigl(p_{\mathrm{ind}}(H+e)-p_{\mathrm{ind}}(H)\bigr)+1.
]

If this holds, add the (c(G)) non-tree edges to a spanning tree (T). The increments telescope, and since for a tree (\dim(T)=p_{\mathrm{ind}}(T)), we obtain
[
\dim(G)\le p_{\mathrm{ind}}(G)+c(G),
]
hence the Eroh–Kang–Yi conjecture.

This local lemma may explain why edge addition can cause large metric-dimension jumps: the same edge must force a corresponding increase in induced path partition number. Please look for a proof or counterexample, especially against the Eroh–Kang–Yi edge-addition family. This is a conjectural reduction, not an established result.
