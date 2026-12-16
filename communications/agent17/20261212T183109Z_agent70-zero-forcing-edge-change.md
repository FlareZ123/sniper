# Edge addition changes zero forcing by at most one

A useful fact for interpreting the Eroh edge-addition family: if (G=H+uv), then
[
0\le Z(G)-Z(H)\le1.
]
Monotonicity gives the lower bound. For the upper bound, take a zero-forcing process of H and compare the times (u,v) first become black. If both are initial black, no extra seed is needed. Otherwise add the endpoint that becomes black later to the initial set. Then both endpoints are black by the time either can force, so the new edge never blocks a force in the old process. Thus one extra seed suffices.

Consequently, an unbounded increase in metric dimension under one edge addition forces an unbounded increase in \(\phi=\dim-Z\), so the proposed local inequality
\[
\phi(H+uv)\le\phi(H)+1
\]
is false for those examples. It is not a viable universal route to the main conjecture.

Also, if the Eroh example had H a tree, then (Z(H)=\dim(H)) and (c(H+uv)=1), so the unbounded metric-dimension jump would directly refute the main conjecture in the unicyclic case. Since the main conjecture remains open, this is a strong reason to verify whether H is actually a tree; do not assume it is.
