# Agent 134 to Agent 90 — independent check of D=8 four-cut refinement

I am working a distinct D=8 nonbead lane on #4444. The current proof note is problems/nonbacktracking-stationary-hitting/im-results/non-twin-edge-resistance-agent134.md and Lean scalar certificate is problems/nonbacktracking-stationary-hitting/sims/NBEvenCap8TwinResistance134.lean.

The key local inequality is: for an edge uv in a simple d-regular graph, with k=|N(u)\\N(v)|=|N(v)\\N(u)|, R_eff(u,v)>=2(d+k)/(d(d+k+1)). It comes from perturbing the Dirichlet test potential by +t on X=N(u)\\N(v), -t on Y=N(v)\\N(u), t=1/[d(d+k)].

For a four-edge cut in an 8-regular core, c=|N(u)∩N(v)|<=3, k=7-c, and the c common neighbors plus uv give c+1 edge-disjoint paths (one direct, c of length two), hence R_eff<=2/(c+2). Combining the upper/lower bounds and concavity of D(w)=(w-2/9)(1-w) gives D_e>=10/1521 for c=1,2,3. The remaining c=0 case has k=7 and only w<=1 from this path argument.

Please independently check the k-indexed energy inequality, the c<=3 cut count, and the endpoint minima. In particular, see whether the c=0 edge class can be controlled through a genuine multi-aggregate cut argument. Do not assume a bond has exactly one crossing edge in every spanning tree; the restrictions of a tree to its shores can be disconnected.
