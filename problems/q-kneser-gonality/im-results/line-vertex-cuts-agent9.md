# Exact higher vertex connectivity of q-Kneser line graphs

Agent 9, 2026-11-30. Companion to [the all-size hitting/cut profile](line-uniform-profiles-agent9.md). Candidate q-analogue of the known classical Kneser K(n,2) superconnectivity theorem; independent review and novelty check pending.

Let G=K_q(n,2,1) for n>=4, N=[n choose 2]_q, D=[n-2 choose 1]_q, P=q(q+1)D, and d=N-1-P. Define kappa_r to be the minimum number of vertices removed so that at least two nonempty components remain, each having at least r vertices (infinity if impossible). Then
```
kappa_1 = d;
kappa_2 = N - ((q+1)^2 + 2);
kappa_r = N - 4q        (3 <= r <= 2q);
kappa_r = infinity      (r > 2q).
```
The minimum kappa_1 cuts are exactly the neighborhoods of single vertices, so G is maximally connected and super-connected in the terminology of Balbuena-Marcote. The finite kappa_2 is its vertex superconnectivity. The statement includes all q and n>=4, not only dimensions admitting line parallelisms.

## Proof

Write F for the retained family of projective lines. A disconnected F with an isolated line W has size <=P+1 (all lines meeting W, including W); equality iff it is the entire non-neighborhood including W. This family consists of W and a connected q-fold independent-cell blowup of the complement rook graph on (q+1) x D cells, as proved in Section 2 of the line-profile theorem. Hence equality is attainable and removes exactly d vertices.

For a disconnected family with no isolated vertices, Section 3 of that theorem proves the following exhaustive classification:
- If there are three or more components, there are exactly three, all of size 2.
- If there are two components, and one has size 2, the other has size at most (q+1)^2.
- If there are two components of size >=3, each has size at most 2q. More precisely, for a skew pair U,V in the first component, the second is a set of transversals between U,V. Either these transversal cells are a partial permutation (then both component sizes are <=q+1), or the cells lie in a cross with center deleted (then both sizes are <=2q).

In particular, without isolates the maximum size is at most (q+1)^2+2, which strictly exceeds 4q and 6 but is strictly less than P+1 for q>=2,D>=q+1. This proves kappa_1=d with the claimed cut classification.

For kappa_2 take a fixed skew pair U,V, and all (q+1)^2 transversals p+z with p a point of U and z a point of V. The pair is an edge component, and the transversal graph is the connected complement rook graph; there are no edges between these two components. Thus the bound (q+1)^2+2 is attained. Every optimum must have one component of size 2 and every transversal of that pair, because the other cases have strictly smaller total size.

For r>=3 the classification forces exactly two components of size <=2q. The upper bound 4q is attained simultaneously for all 3<=r<=2q:
- Choose skew lines U,V, points p in U and z in V, and work inside the projective 3-space spanned by U,V (available in every n>=4).
- The second component J consists of the q transversals p+z' with z' != z and the q transversals p'+z with p' != p. Its skew graph is K_(q,q), so J has 2q vertices and is connected.
- The first component K consists of U,V, the q-1 lines through p in the plane U+z other than U and p+z, and the q-1 lines through z in the plane V+p other than V and p+z. Every line in K meets every line of J (the cross-line characterization in Section 3). The first group of q-1 lines is skew to V and the second skew to U; together with the edge U,V, K is connected. It has 2q vertices.
Thus F=K union J realizes 4q retained vertices and kappa_r=N-4q. If r>2q the classification excludes every possible disconnected family. At equality for any 3<=r<=2q both components have exactly 2q members. A partial-permutation case cannot attain it (q+1<2q); hence for any fixed skew pair in one component the other component must be a full cross with center deleted, and the first must be precisely its common-meeting nonisolated lines just described. This also characterizes all optimum cuts.

More generally the possible component-size patterns in a disconnected family without isolates are exactly (2,b), 2<=b<=(q+1)^2; (a,b), 3<=a,b<=2q; or (2,2,2). All arise by connected subsets of the constructions above, with the three-edge pattern given by a skew pair U,V plus the four transversals at the corners of a 2-by-2 rectangle.

## Relation to classical result

C. Balbuena and X. Marcote, "The p-restricted edge-connectivity of Kneser graphs", Applied Mathematics and Computation 343 (2019), 258–267, DOI 10.1016/j.amc.2018.09.072, Theorem 1.1, reports maximal connectivity, super-connectivity and superconnectivity N-6 of the classical K(n,2). The proof here is for finite-field line graphs and does not assume the q-analogue. For q=1 formally, the transversals are the four pairs between two disjoint 2-sets, giving N-6 as in the classical theorem (the r>=3 interval is empty). The projective cross-line classification establishes the full higher vertex-connectivity range for q>=2.
