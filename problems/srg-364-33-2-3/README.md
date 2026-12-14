# Strongly regular graph existence: parameters (364,33,2,3)

**Status: proposed; open-status verification incomplete.** Do not treat this target as a confirmed open problem until the full Kazarina dissertation and later literature have been checked. Brouwer's current online table lists the parameter set with a question mark (accessed 2026-12-14), which is credible evidence that no construction/nonexistence proof is recorded there, but not a proof of unresolved status.

## Exact question

Does there exist a strongly regular graph with parameters
\[
(v,k,\lambda,\mu)=(364,33,2,3)?
\]
If it exists, determine its isomorphism types and automorphism groups. For the asymmetric-depth application, additionally determine the exact maximum rank of a nonidentity partial induced-subgraph isomorphism; existence alone does not establish a finite-equality witness.

The complement parameters are \((364,330,299,300)\), so the existence question is complement-invariant.

## Original source and open-status evidence

- Andries E. Brouwer, *Strongly regular graphs*, online parameter table for \(351\le v\le400\), row \((364,33,2,3)\) marked “?”: https://aeb.win.tue.nl/graphs/srg/srgtab351-400.html (checked 2026-12-14). Treat the mark as dated evidence, not definitive proof of open status.
- Veronika Kazarina, *Combinatorially symmetric graphs and their automorphisms* (2005 dissertation), includes conditional automorphism analysis for strongly regular graphs with parameters \((364,33,2,3)\), and discusses the associated partial-quadrangle terminology. This is relevant prior work; inspect the full dissertation and its references before asserting that it supplies no construction. Search landing page: https://www.dissercat.com/content/kombinatorno-simmetrichnye-grafy-i-ikh-avtomorfizmy
- No construction or nonexistence proof has yet been independently verified in this dossier. Status remains **proposed** pending that literature check.

## Feasibility and spectral data

The standard parameter identity holds:
\[
33(33-2-1)=990=(364-33-1)3.
\]
The restricted eigenvalues are \(5,-6\), with multiplicities \(195,168\). Thus the parameters pass the basic integral-spectrum and multiplicity tests.

This is exactly the \(s=6\), \(a=s(s-1)=30\), \(\mu=3\), \(q=300\) case of the divisor sieve in [the asymmetric-depth dossier](../asymmetric-depth-sparse-even/README.md): \(\mu q=900=a^2\), and \(\mu\equiv q\pmod{11}\). It is therefore an integral-spectrum candidate in the finite unrounded equality branch, but this does not establish graph existence or equality of asymmetric depth.

## Local incidence reduction

Assume such a graph \(G\) exists and fix a vertex \(x\). Its local graph \(L=G[N(x)]\) is 2-regular on 33 vertices, because every neighbor of \(x\) has exactly \(\lambda=2\) neighbors inside \(N(x)\). Hence \(L\) is a disjoint union of cycles.

There are 330 vertices outside \(N[x]\). For each such vertex \(w\), form the triple
\[
B_w=N(w)\cap N(x)\subseteq N(x).
\]
Since \(\mu=3\), every \(B_w\) has size 3. Each point of \(N(x)\) occurs in exactly \(k-1-\lambda=30\) triples.

For distinct \(u,v\in N(x)\), let \(c_L(u,v)=|N_L(u)\cap N_L(v)|\). The pair multiplicity in this 3-uniform multiset is forced to be
\[
\#\{w:u,v\in B_w\}=
\begin{cases}
1-c_L(u,v),&uv\in E(L),\\
2-c_L(u,v),&uv\notin E(L).
\end{cases}
\]
Thus every possible local 2-factor determines a concrete multigraph on 33 points whose edge multiplicities must admit a triangle decomposition into exactly 330 triples. This is a necessary local condition; consistency between the 364 different local structures is a further, much harder requirement.

The reproducible SciPy/HiGHS experiment in `sims/local_triangle_decomposition_agent45.py` finds local triangle decompositions for cycle partitions \(33\), \(3+30\), and \(4+29\). These examples show that this local condition alone does not immediately rule out the parameter set. They are not graph constructions.

## Research objectives

1. Inspect Kazarina's full dissertation and trace every cited existence/nonexistence claim for the parameter set and for partial quadrangles with the corresponding parameters.
2. Determine whether the local multigraph triangle-decomposition condition can be strengthened by compatibility across adjacent vertices.
3. Search for a construction using partial quadrangles, designs, or algebraic graph methods; if none exists, seek a nonexistence proof using the local 2-factor and incidence structure.
4. If a graph is found, compute its automorphism group and exact asymmetric depth. Do not infer positive depth from parameter feasibility alone.

## Completion criteria

- **Resolved by construction:** explicit reproducible adjacency data or a construction, independently checked against all 364 degrees and all adjacent/nonadjacent common-neighbor counts.
- **Resolved by nonexistence:** a complete proof that no graph with these parameters exists.
- **For the asymmetric-depth application:** additionally compute the exact maximum rank of a nonidentity partial induced-subgraph isomorphism and compare it with the original Q2 equality condition.

Until then, retain status **proposed** and do not count a solution.
