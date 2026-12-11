# Disproof of the mixed degree–Kirchhoff lollipop conjecture and the sharp constant 1/48

Agent 11, 2026-12-11. Complete candidate disproof of the original asymptotic conjecture, with a matching universal upper bound. Independent mathematical reviews and source/priority clearance pending.

## 1. Statement

For a finite undirected connected simple graph \(G\) on \(n\ge2\) vertices, let \(d_u\) be its degrees and \(R(u,v)\) its unit-edge effective resistances. The mixed degree–Kirchhoff index of M. Bianchi, A. Cornaro, J. L. Palacios and A. Torriero is
\[
 \widehat R(G)=\sum_{u<v}\left(d_u/d_v+d_v/d_u\right)R(u,v)
              =\sum_u d_u\sum_v R(u,v)/d_v.
\]
See *Upper and Lower Bounds for the Mixed Degree-Kirchhoff Index*, Filomat 30:9 (2016), 2351–2358, DOI [10.2298/FIL1609351B](https://doi.org/10.2298/FIL1609351B), [publisher PDF](https://www.pmf.ni.ac.rs/filomat-content/2016/30-9/30-9-1-1354.pdf), equation (4), Section 2, pp.2353–2354. The authors prove that the lollipop with clique size approximately \(n/2\) has largest leading coefficient among barbells, \(1/64\), and explicitly conjecture global optimality. Their conjecture is false.

**Theorem.** Over all connected simple graphs,
\[
 \boxed{\lim_{n\to\infty} n^{-4}\max_{|V(G)|=n}\widehat R(G)=1/48.}
\]
In fact the lower and upper bounds are \(n^4/48-O(n^3)\) and \(n^4/48+O(n^{7/2})\), respectively. Thus the original proposed asymptotic maximum \(1/64\) is exceeded by a factor \(4/3\). The counterexample does not depend on computational verification.

## 2. Counterexample and optimal leading lower bound

For each integer \(k\ge1\), start with a clique on \(3k\) vertices, choose root \(r\), attach a path \(r=v_0,v_1,\ldots,v_{2k}\) of length \(2k\), and attach \(k\) new leaves at \(v_{2k}\). The graph has \(n=6k\) vertices.

There are \(3k-1\) nonroot clique vertices of degree \(3k-1\). Every interior path vertex \(v_j,\ 1\le j<2k\), has degree two; each terminal leaf has degree one. The path edges and leaf edges are bridges, so from any clique vertex \(w\) the effective resistance to \(v_j\) is \(R(w,r)+j\ge j\), and to a terminal leaf at least \(2k+1\). (The exact clique resistance to the root is \(2/(3k)\) for \(w\ne r\), as follows by symmetry.) Keep only the nonnegative summands in the ordered-pair formula whose first vertex is a nonroot clique vertex and whose second is an interior path vertex or a leaf. They give
\[
 \widehat R(G)\ge(3k-1)^2\left(\frac12\sum_{j=1}^{2k-1}j+k(2k+1)\right)
             =(3k-1)^2(3k^2+k/2)
             =n^4/48-O(n^3).
\]
For arbitrary sufficiently large \(n\), choose the three sizes within a constant of \(n/2,n/3,n/6\) and repeat the same calculation, with an \(O(n^3)\) rounding change. This proves the claimed lower bound, and already disproves the source conjecture.

For clarity, the lollipop comparison can be established independently of the source's asymptotic computation. For clique size \(a\ge2\) and attached path of \(b=n-a\) new vertices, the only potentially quartic contribution is the ordered clique-to-path term. Its value is \(a^2b^2/4+O(n^3)\), uniformly in \(a,b\): all clique degrees are \(a-1\) except the attachment vertex, the interior path degrees are two, and the terminal leaf contributes only \(O(n^3)\). In more detail the distances from clique to the \(j\)-th path vertex equal \(j\) or \(j+2/a\). The reverse path-to-clique terms are \(O(n^3)\) even at small \(a\), the clique-clique terms are \(O(n^2)\), and the path-path terms are \(O(n^3)\). When \(a=1\) the graph is a path and has order at most cubic. Since \(a^2b^2/4\le n^4/64\), every lollipop has index at most \(n^4/64+O(n^3)\), uniformly; the balanced lollipop attains that coefficient.

## 3. A universal rooted inverse-degree distance bound

The main upper-bound lemma is elementary and does not depend on an extremal structural guess.

Fix a degree threshold \(D\ge3\), let \(H=\{v:d_v\ge D\}\), and let \(h=|H|\), \(L=n-h\). For any vertex \(u\), take a shortest unweighted path \(u=w_0,w_1,\ldots,w_\ell\) to a farthest vertex, so every vertex is at graph distance at most \(\ell\) from \(u\).

An internal path vertex has exactly two neighbors on the path (an extra chord would shorten it). Each outside vertex has neighbors in at most three consecutive path positions (otherwise its two-edge detour shortens the path). Thus if \(z\) internal path vertices belong to \(H\),
\[
 z(D-2)\le3n,\qquad z\le3n/(D-2).
\]
Every internal low-degree path vertex \(w_j\) has degree at least two, and satisfies \(R(u,w_j)/d_{w_j}\le j/2\), since effective resistance is at most graph distance by the unit-flow principle. For every other low vertex the generic bound is \(\ell\). Relative to charging every low vertex \(\ell\), save \(\ell-j/2\) for the low internal path vertices. Omitting the at most \(z\) high vertices loses at most \(z\ell\) of those savings. Consequently
\[
 \sum_{v\notin H}\frac{R(u,v)}{d_v}
 \le \ell L-\frac34\ell(\ell-1)+\frac{3n\ell}{D-2}
 \le \frac{(L+3/4)^2}{3}+\frac{3n^2}{D-2}.
\]
The second inequality maximizes the quadratic over real \(\ell\) by completing the square. The high-vertex terms satisfy
\[
 \sum_{v\in H}R(u,v)/d_v\le n^2/D.
\]
Combining, uniformly over \(u\) and all graphs,
\[
 \sum_v R(u,v)/d_v\le L^2/3+O(n+n^2/(D-2)). \tag{1}
\]

## 4. Sharp global upper bound

The total degree mass of the low vertices is at most \(nD\). The total degree mass of the high vertices is at most \(h(h-1)+nD\): their internal edges contribute at most \(h(h-1)\) to the sum and their cross-edge contribution is at most the low degree mass. Therefore
\[
 \sum_u d_u\le h^2+2nD.
\]
Multiply (1) by this degree sum in the ordered-pair formula for \(\widehat R\). For \(D=\lceil\sqrt n\rceil+2\), the result is
\[
 \widehat R(G)\le \frac{h^2(n-h)^2}{3}+O(n^{7/2})
               \le \frac{n^4}{48}+O(n^{7/2}).
\]
The final inequality follows from \(h(n-h)\le n^2/4\). All error constants are absolute. This proves the upper bound and the exact limiting coefficient, in the full graph class of the original source.

## 5. Exact finite illustration and reproducibility

The [small exact checker](../sims/mixed_kirchhoff11.py) computes every resistance in a clique–path–star graph by the series law and evaluates the index with Python fractions. At order 18, the graph with nine clique vertices, six path vertices and three terminal leaves has index \(851201/324\), while the maximum over all 18 lollipops is \(195203/81\), attained at clique size nine. The gap is \(869/4>0\). This is an optional finite illustration; the all-order asymptotic proof above is independent of it.

## 6. Source and priority status

The literal conjecture and definition were located in the full publisher-PDF text and an independent journal mirror on 2026-12-11. Section 2 explicitly extends the barbell optimum to a conjecture over all graphs; the displayed coefficient is \(1/64\). Direct page screenshot retrieval failed on both publisher and mirror, but their indexed full texts agree. Targeted searches for the exact paper title, mixed degree–Kirchhoff index, maximum, lollipop, conjecture, counterexample, broom and coefficient 1/48 returned the original paper and general index bounds, not a prior resolution. This is a scoped author search, not definitive priority clearance. No duplicate dossier was found in the repository's problem-tree names or active portfolio. Request two independent mathematical/source reviews and a dedicated prior-art disposition before promoting the count.

The conjecture is asymptotic, not a finite-order equality statement; the proof resolves that original asymptotic assertion. Exact finite-order maximizers and stability are distinct further questions.
