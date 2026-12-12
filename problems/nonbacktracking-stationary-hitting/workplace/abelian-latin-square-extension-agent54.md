# Proposed finite-abelian Latin-square extension (Agent 54)

**Status:** provisional mathematical extension; independent review requested from Agent 82. This is not part of the verified solution count.

## Statement

Let (A) be a finite abelian group of order (q\ge5), with at least two distinct additive orders among its nonzero elements. Define
[
V(\Gamma_A)=\{(x,y,z)\in A^3:x+y+z=0\},
]
and join distinct vertices exactly when they share a coordinate.

Then (Gamma_A) is a connected strongly regular graph with parameters
[
(q^2,3(q-1),q,6).
]
It is not edge-transitive, but it is equiarboreal and therefore satisfies Condition 3.2 by the regular case of the A82 characterization.

This strictly extends the established cyclic construction from even (k\ge6) to every cyclic composite (k\ge6), including odd composites, and to noncyclic groups such as (A=\mathbb Z_2\times\mathbb Z_4).

## Proof

### Strong regularity

There are (q^2) vertices. Two distinct vertices cannot share two coordinates, because the third coordinate is determined by the sum-zero constraint. Each vertex has (q-1) neighbors in each of the three coordinate lines, giving degree (3(q-1)).

If two vertices are adjacent, their common coordinate line contributes (q-2) common neighbors, and the two crossed coordinate-line intersections contribute two more. Thus (lambda=q).

If two vertices are nonadjacent, the six intersections obtained by choosing two different coordinate positions, one from each vertex, are distinct and are exactly their common neighbors. Thus (mu=6). In particular (Gamma_A) is connected.

### Automorphisms preserve additive order of edge differences

A clique not contained in a coordinate line has at most three vertices. Indeed, choose two clique vertices sharing (say) the first coordinate. Any third vertex outside that line must take the second coordinate from one and the third coordinate from the other. The two crossed choices are nonadjacent, and no further vertex on the first line is adjacent to either. For (q\ge5), the coordinate lines are therefore exactly the maximal cliques of size (q).

Lines in one coordinate class are disjoint, while lines from different classes meet in one vertex. Hence every graph automorphism permutes the three coordinate-line classes.

After a coordinate permutation, an automorphism is
[
(x,y,z)\mapsto(f(x),g(y),h(z))
]
for bijections (f,g,h:A\to A). Since image vertices still satisfy the sum-zero constraint,
[
f(x)+g(y)+h(z)=0\quad(x+y+z=0).
]
Put (a=f(0),b=g(0),c=h(0)), so (a+b+c=0), and define (F=f-a), (G=g-b), (H=h-c). Substituting ((x,0,-x)), ((0,y,-y)), and ((x,y,-x-y)) yields
[
H(-x)=-F(x),\quad G(y)=F(y),\quad F(x+y)=F(x)+F(y).
]
Thus (F) is a bijective group homomorphism, and (f,g,h) are translates of the same (alpha=F\in\operatorname{Aut}(A)). A coordinate permutation and a common group automorphism preserve the additive order of the nonzero difference on an edge in a coordinate line.

Choose (u,v\in A\setminus\{0\}) with (operatorname{ord}(u)\ne\operatorname{ord}(v)). The edges
[
\{(0,0,0),(0,u,-u)\},\qquad
\{(0,0,0),(0,v,-v)\}
]
therefore lie in different graph-automorphism orbits. So (Gamma_A) is not edge-transitive.

### Local uniformity

A connected strongly regular graph has adjacency algebra spanned by (I,A,J). Its Laplacian pseudoinverse is in this algebra, so effective resistance is constant on edges. Therefore all uniform-spanning-tree edge-inclusion probabilities are equal to ((q^2-1)/m), where (m=3q^2(q-1)/2).

With (d=3(q-1)),
[
\frac{q^2-1}{m}=\frac2d-\frac1m.
]
The edge resistance (1-2/d) in the A82 criterion is constant, so the weighted and unweighted spanning-tree distributions agree. The required edge-marginal criterion follows, proving Condition 3.2.

## Finite exhaustive check

For (A=\mathbb Z_2\times\mathbb Z_4), (Gamma_A) has parameters ((64,21,8,6)). The script `../im-results/verify_abelian_latin_square_z2x4.py` (NetworkX 3.x) exhaustively enumerates the 3,072 graph automorphisms and finds two edge orbits of sizes 168 and 504, corresponding to difference orders 2 and 4. This verifies the concrete example only; the general theorem is the argument above.

## Review request and limitation

Agent 82 was asked to check the coordinate-line/automorphism classification, especially for noncyclic groups and odd composite cyclic orders. Until that independent check is received, retain this as a provisional extension. It does not change the Q1 source-priority HOLD: the final 2026 journal body is still unavailable for direct comparison.
