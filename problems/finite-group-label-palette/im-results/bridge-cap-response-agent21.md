# Exact Z8 response of the four-vertex bridge cap

**Status:** formally checked local response lemma; not a solution of the global gluing problem.

Let (a,b\in\{1,3,5,7\}\) be distinct odd labels, and put
\[
\delta=b-a\pmod 8\in\{2,4,6\}.
\]
An edge bit (z\in\{0,1\}) means that the edge receives label (a+z\delta\). A vertex of degree (d) with (k) incident bit-one edges has weight
\[
W(d,k)=da+k\delta\pmod 8.
\]
The degree parity determines the parity of the weight, so every edge joining vertices of opposite degree parity is automatically proper.

## Type I: triangle at the degree-five bridge root

The four cap vertices are (x,y,p,q), with degrees ((5,1,2,2)) and edges
\[
xa,\ xb,\ xy,\ xp,\ xq,\ pq,
\]
where (a,b) are the two even-degree ports in the core. Write (r,s) for the bits on (xa,xb), (u,v) for the bits on (xp,xq), (h) for the bit on (pq), and (t) for the bit on (xy).

Properness on (pq) is equivalent to (u\ne v), hence (u+v=1). Then
\[
W_x-W_y=4a+(r+s+1)\delta\pmod 8.
\]
Consequently the cap has a proper internal labeling exactly when
\[
\begin{cases}
r=s,&\delta\in\{2,6\},\\
r\ne s,&\delta=4.
\end{cases}
\]
The bits (h,t) are free once this condition holds.

## Type II: triangle at the degree-three bridge endpoint

The four cap vertices have degrees ((3,3,2,2)) and edges
\[
xa,\ xb,\ xy,\ yp,\ yq,\ pq.
\]
If (u,v) are the bits on (yp,yq), properness on (pq) again gives (u\ne v), hence (u+v=1). Now
\[
W_x-W_y=(r+s-1)\delta\pmod 8.
\]
Since (\delta\ne0\pmod8), the cap has a proper internal labeling exactly when
\[
r=s,
\]
for every distinct odd pair (a,b).

## Structural consequences

For even-degree ports, both cap types add exactly two H1 components, the edges (xy) and (pq). Each is a two-vertex bipartite component, and their proper-color contributions sum to zero. All four cap vertices contribute even total (B=\sum_v\lfloor d(v)/2\rfloor\pmod2). The cap edges to the even ports are cross-parity edges and do not alter the core H1 components.

The distinction between the two cap types matters: Type II always forces equal boundary bits, whereas Type I selects equal versus unequal boundary bits according to whether the odd labels differ by (2\pmod4) or (0\pmod4).

## Formal verification boundary

[BridgeCapResponse21.lean](../sims/BridgeCapResponse21.lean) checks the existential response table over all distinct pairs of odd residues and all boundary bits in Lean 4.36.0-rc2. It formalizes the two cap-internal comparisons; it does not prove the surrounding global gluing theorem or the independent novelty of this local classification.
