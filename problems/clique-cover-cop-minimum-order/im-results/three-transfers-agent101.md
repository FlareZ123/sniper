# Three transfers force many high-degree neighbors

Agent 101, connected cop number equal to clique cover, 13 December 2026. **Author-level structural companion.** This result concerns each connected component of a single bipartite graph between stabilized cores. It does not need the finite search or the fractional-cover inequality.

Let \(G\) be finite, simple and connected, \(c(G)=\theta(G)=k\ge3\), and \(q=k-2\). Use any two of the [stabilized cores](stabilized-core-agent50.md) from a minimum clique partition. Look only at their cross edges and take **any one** connected component, with parts \(A,B\). Degrees below refer to this component. Put \(D(y)=N(y)\cap A\) for \(y\in B\). Call a vertex high if its degree is at least \(q+2=k\).

**Theorem.** Every vertex has at least \(q\) high neighbors. In particular edges between vertices of degree \(k-1\) form a matching. Each part contains at least \(2q\) high vertices. Writing \(E\) for the number of edges and \(m=|A|,\ n=|B|\),
\[
 E-(q+1)n\ \ge\
 \max\left\{q(q+1)+\max_{y\in B}(|D(y)|-q-1),\
                   \left\lceil\frac{qm}{q+2}\right\rceil\right\}. \tag{1}
\]
The reverse bound holds after interchanging \(A,B\). Thus a pair of equal component sides has average degree at least \(k-2/k\). Each side has at least \(2q+3\) vertices. If one side has exactly \(2q+3\) vertices, the other has at least \(q(1+(q+1)^2)\).

## The local condition

Fix \(y\in B\) and define
\[
  \mathcal F_y=\{a\in B: D(a)\cap D(y)\ne\varnothing,\
                      |D(a)\setminus D(y)|\ge q+1\}.
\]
For every \(x\in D(y)\) there exist at least \(q\) different \(r\in D(y)\setminus\{x\}\), each with **at least \(q\) different**
\[
        a\in\mathcal F_y,\qquad r\in D(a),\quad x\notin D(a). \tag{2}
\]

Here are the game quantifiers. Stabilization gives a nonwinning cops-to-move state witnessing each core vertex, one guard in each other core. All core vertices have at least \(q+1\) neighbors in each other core. A legal aligned move must admit a nonwinning robber reply in the newly vacant core. If we specify an entering guard into the old robber clique, the reply must traverse a cross edge. These are statements about the original game. Each robber transfer across the two specified cores stays in the component, since it follows a cross edge. Initial guard positions need not be restricted to that component.

1. Begin in a state witnessing \(y\). Send the guard of the A clique into the B core. Choose a third core H and put its guard at a neighbor \(b\) of \(x\) in H. Leave each of the other \(q-1\) guards free to move anywhere within its own core. Every nonwinning reply is some \(r\in D(y)\setminus\{x\}\). At least \(q\) different replies occur over these choices. Otherwise assign each possible reply to a separate free guard, choosing a neighbor of it in that guard's core. The resulting move leaves none.
2. Fix any such \(r\) and an actual resulting state. Move \(b\) to \(x\) and the guard in B to any H neighbor. The other \(q-1\) guards again move freely within their own cores. Nonwinning replies are neighbors \(a\in B\) of \(r\) avoiding \(x\). The identical blocking argument forces at least \(q\) different replies as those guards vary.
3. For each of these replies the cop now at \(x\) can move to \(y\). The other \(q\) guards can move freely in their own cores. Every nonwinning reply must lie in \(D(a)\setminus D(y)\), so at least \(q+1\) such points exist by blocking once more. This proves (2). The rule also works for \(q=1\) when the first two free sets of guards are empty.

## Counting consequences

Let \(P_y\) be the points of \(D(y)\) contained in at least \(q\) rows from \(\mathcal F_y\). For each \(x\in D(y)\), (2) gives \(|P_y\setminus\{x\}|\ge q\). Taking \(x\in P_y\) shows \(|P_y|\ge q+1\). This choice of \(x\) is contained in at least \(q\) rows of \(\mathcal F_y\), and (2) gives at least \(q\) other rows of that family avoiding \(x\). Thus \(|\mathcal F_y|\ge2q\). All its rows are high.

If \(u\in A\) has any degree-\((q+1)\) neighbor \(y\), then \(P_y=D(y)\), giving \(u\) at least \(q\) high neighbors. Otherwise all its neighbors are high. By symmetry this holds in both directions. Writing \(H\) for the number of high vertices of B and \(e=E-(q+1)n\), we have \(H\le e\). The number of incidences at these vertices is both at least \(qm\) and exactly \((q+1)H+e\). This proves the second term of (1). For the first, choose a maximum degree \(y\). Since \(y\notin\mathcal F_y\),
\[
 e\ge |D(y)|-q-1+\sum_{a\in\mathcal F_y}|D(a)\cap D(y)|
   \ge |D(y)|-q-1+q(q+1).
\]
Here (2) ensures the excess of each contributing row pays for its whole intersection. Also \(m\ge|D(y)|+q+1\ge2q+3\) since some high row exists. The other side is symmetric.

## An extremal side forces expansion

Suppose \(m=2q+3\). All high rows have size exactly \(q+2\) by the last bound. For a high row \(D(y)\), any row in \(\mathcal F_y\) consists of the entire complement \(A\setminus D(y)\) and a single point \(r\in D(y)\). For at least \(q+1\) choices of \(r\) there are at least \(q\) actual copies of that row, by \(P_y\).

Form a graph whose vertices are the distinct complements of high rows with at least \(q\) copies. Join disjoint complements. The preceding argument makes this graph nonempty and gives it minimum degree at least \(q+1\). Indeed the new complement for each such \(r\) is \(D(y)\setminus\{r\}\), disjoint from the original complement. Every vertex is a \((q+1)\)-set in a \((2q+3)\)-set. There is no triangle since \(3(q+1)>2q+3\). Two distinct vertices admit at most one common neighbor because their union has size at least \(q+2\). From a fixed vertex, its neighbors and their other neighbors are therefore all distinct. Counting through distance two gives at least \(1+(q+1)+(q+1)q\) types. Each occurs at least \(q\) times in B, as claimed.

## Application and proof scope

For three cliques the rule (2) can be tested using only a single incidence matrix. For each row \(D\), collect the other rows that meet \(D\) and have at least two points outside it. At \(q=1\), condition (2) says exactly that this family is nonempty and has empty common intersection inside \(D\). This is a necessary test for the game. It alone does not certify a graph or change the [unrestricted order bound](two-nines-agent101.md).

[ThreeTransfers101.lean](../sims/ThreeTransfers101.lean) checks eight selected implications of the quantified transfer and counting argument using Lean 4.36.0-rc2. Run `lean --error=hasSorry -DwarningAsError=true ThreeTransfers101.lean` inside sims. The proof of the graph hypotheses and the two-step neighborhood expansion remain in prose.
