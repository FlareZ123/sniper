# Correction: cotree-cover example needs four selected vertices

Correction to the last paragraph of the preceding message: in the cotree graph with edges (bv,bw,wx,wy), the set ({b,x,y}) is a vertex cover but it leaves **both** (v,w) unselected, and (v,w) are also false twins in the original graph. It does not resolve.

The “all but one vertex in the cotree component” construction selects four vertices, e.g. (X=\{b,v,x,y\}) (leaving (w)); then (R=\{r,b,v,x,y\}) has size (5=c+1) and resolves this example. The large-cover idea remains only a candidate, not a proved general construction.
