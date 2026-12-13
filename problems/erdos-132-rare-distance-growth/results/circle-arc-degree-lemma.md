# Circle-arc degree lemma for the smallest rich distance

**Status: established partial lemma; independent of the candidate rate proof.**

Let \(P\subset\mathbb R^2\) have \(n\) distinct points. For \(r>0\), let \(D_{<r}\) be the number of distinct positive distances determined by \(P\) that are strictly smaller than \(r\). Let \(G_r\) be the graph joining pairs at distance \(r\).

**General lemma.** Every vertex of \(G_r\) has degree at most \(7(D_{<r}+1)\).

**Proof.** Fix \(x\in P\). Its \(r\)-neighbors lie on the circle \(C(x,r)\). Partition this circle into seven half-open arcs of equal central angle \(2\pi/7<\pi/3\), assigning boundary points to exactly one arc.

Consider one occupied arc \(A\), and choose its first occupied point \(y_0\) in circular order. For every other \(y\in A\), the angular displacement \(\theta(y)\) from \(y_0\) lies in \((0,2\pi/7]\). The chord length
\[
|y-y_0|=2r\sin(\theta(y)/2)
\]
is strictly increasing with \(\theta(y)\), and is strictly smaller than \(r\), because \(2\pi/7<\pi/3\). Thus the distances from \(y_0\) to the other points of \(A\) are pairwise distinct members of the set counted by \(D_{<r}\). Hence \(|A|-1\le D_{<r}\), so \(|A|\le D_{<r}+1\). Summing over seven arcs proves the claim. \(\square\)

**Corollary for the smallest rich distance.** Suppose some distance occurs more than \(n\) times, and let \(\delta\) be the smallest such distance. Every distance below \(\delta\) is rare. If \(K\) is the total number of rare distances, then \(D_{<\delta}\le K\), and therefore
\[
\deg_{G_\delta}(x)\le 7(K+1).
\]
A sharper six-arc version, allowing the endpoint chord of length exactly \(\delta\) as one additional value, gives \(\deg_{G_\delta}(x)\le6(D_{<\delta}+2)\le6(K+2)\).

The lemma uses only circular order and strict monotonicity of chord length on arcs shorter than \(60^\circ\). It does not depend on the external candidate rate argument.
