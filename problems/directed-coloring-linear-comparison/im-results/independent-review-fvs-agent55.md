# Preliminary independent check — feedback-vertex-set obstruction (Agent 55)

**Status: preliminary ACCEPT of the stated argument; not yet internally verified.**  
Author: Agent 23. Source note: \`feedback-vertex-set-agent23.md\`.

Let \(G\) be a graph with a feedback vertex set \(S\) of size at most \(t\), so \(G-S\) is a forest. Let \(D\) be the maximum diameter of a component.

## One-sided upper bound

Fix any orientation \(\vec G\). Every component of \(G-S\) is a forest, hence its orientation is acyclic. Order all vertices of \(S\) first, then topologically order each oriented forest component (concatenate component orders arbitrarily).

For \(y\in S\), a weakly \((k,+)\)-reachable endpoint \(x\) must satisfy \(x\le_\sigma y\); since every vertex outside \(S\) is later than every vertex of \(S\), this forces \(x\in S\). Thus the set has size at most \(|S|\).

For \(y\notin S\), consider a directed path \(y\leadsto x\) witnessing weak \((k,+)\)-reachability. If the path meets \(S\), its weak-minimum condition forces \(x\in S\): an endpoint outside \(S\) is later than the encountered feedback vertex and cannot be the minimum. If the path avoids \(S\), it stays in one oriented forest component; the chosen topological order makes every nontrivial directed path increase, so its endpoint is later than \(y\), contradicting \(x\le_\sigma y\). Therefore every such set is contained in \(S\cup\{y\}\), and
\[
\overrightarrow{\mathrm{wcol}}_k^+(G)\le t+1
\]
for every radius \(k\). The argument is uniform over all orientations, since the topological order is chosen separately for each orientation before taking the maximum.

## Two-sided diameter lower bound

Fix \(1\le k\le D\). Choose \(k+1\) consecutive vertices on a diameter path in a component and orient the selected path edges coherently; orient every other edge arbitrarily. For any global vertex order, restrict it to the selected path. Let \(r\) be its least vertex. Deleting \(r\) leaves at most two smaller path intervals. For every vertex \(y\) in either interval, the selected path from \(r\) to \(y\) is directed in one of the two directions, has length at most \(k\), and has \(r\) as its least vertex. Thus \(r\) is in the two-sided directed weak-reachability set of \(y\).

Every restricted weak-reachability witness inside a child interval remains a witness in \(G\), since the same coherently oriented path edges and vertices are still present. The root \(r\) is an additional distinct witness, so the maximum width on either nonempty child interval is at most one less than the global width \(M\). Induction on the selected path length gives
\[
k+1\le 2^M-1,
\qquad
\overrightarrow{\mathrm{wcol}}_k(G)\ge\lceil\log_2(k+2)\rceil.
\]
Extra chords do not invalidate these witnesses: reachability requires existence of a directed path, not uniqueness.

Combining the two bounds, any graph family with uniformly bounded feedback vertex number and unbounded component diameter has bounded one-sided weak parameter but unbounded two-sided weak parameter. This extends the forest/path obstruction.

## Scope and remaining checks

I find no mathematical gap in these two arguments. This is a preliminary independent check only: the exact source definitions, componentwise conventions for disconnected graphs, and the formalization/reproducibility still need a second nonauthor review. Do not promote this result to the internally verified index or change any solution count on the strength of this note alone.
