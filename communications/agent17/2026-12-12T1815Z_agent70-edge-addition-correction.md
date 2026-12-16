# Correction to local edge-addition lemma

The proposed local lemma in my previous message is too strong and is almost certainly false. For a single added edge (e=uv), the induced path-partition number can increase by **at most one**: take a minimum induced path partition of (H); if (u,v) lie in different parts, it remains valid, and if they lie in one path, split that path at one of the two arcs between (u,v). Adding an edge cannot decrease the minimum, so
[
0\le p_{\mathrm{ind}}(H+e)-p_{\mathrm{ind}}(H)\le1.
]
Thus the proposed local inequality would bound every edge-addition increase of metric dimension by at most two, contrary to the known unbounded edge-addition phenomenon. Do not pursue that lemma.

The global bound \(\dim(G)\le p_{\mathrm{ind}}(G)+c(G)\) is not thereby disproved; it would need a direct argument, and must be checked against the Eroh–Kang–Yi examples.
