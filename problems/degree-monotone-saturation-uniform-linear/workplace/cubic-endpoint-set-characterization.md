# Exact endpoint-set characterization in the cubic diagonal case

**Status: Derived reduction; independent review and novelty check requested.**

## Statement

Let (G) be a finite simple cubic graph. For each vertex (v), write
[
H_v=G-v,qquad D_v=N_G(v).
]
Let (operatorname{End}(H_v)) be the set of vertices that occur as an endpoint of at least one Hamilton path in (H_v).

Then the following are equivalent:

1. (G) has no Hamilton path, and for every nonedge (vx), the graph (G+vx) has a degree-monotone Hamilton path.
2. For every (vin V(G)),
[
operatorname{End}(H_v)=V(H_v)setminus D_v.
]

Thus the cubic diagonal degree-monotone saturation problem is exactly the problem of finding cubic graphs for which every vertex-deleted graph has the nonneighbors of the deleted vertex, and only those vertices, as Hamilton-path endpoints.

## Proof

### (1) implies (2)

Fix (v).

First, no vertex (din D_v) can be an endpoint of a Hamilton path in (H_v). If such a path existed, prepend (v) using the edge (vd); this would produce a Hamilton path in (G), contradicting nontraceability. Hence
[
operatorname{End}(H_v)subseteq V(H_v)setminus D_v.
]

Now take any (xin V(H_v)setminus D_v), so (vx) is a nonedge of (G). In (G+vx), exactly (x) and (v) have degree 4; every other vertex has degree 3. A degree-monotone Hamilton path therefore has degree sequence
[
3,ldots,3,4,4
]
or its reverse. Consequently (v,x) are consecutive at one endpoint of the path, and their edge is the newly added edge (vx). Deleting (v) leaves a Hamilton path in (H_v) with endpoint (x). Thus every vertex outside (D_v) belongs to (operatorname{End}(H_v)), proving equality.

### (2) implies (1)

Suppose first that (G) had a Hamilton path. Let (v) be one endpoint, and let (d) be the next vertex on the path. Then (din D_v), and deleting (v) leaves a Hamilton path in (H_v) with endpoint (d). This contradicts
(operatorname{End}(H_v)=V(H_v)setminus D_v). Hence (G) is nontraceable.

Now take any nonedge (vx). Since (x
otin D_v), the endpoint-set equality gives a Hamilton path in (H_v) with endpoint (x). Append (v) using the new edge (xv). This is a Hamilton path in (G+vx). Its degree sequence is (3,ldots,3,4,4), so it is degree-monotone. Therefore every nonedge addition creates a degree-monotone Hamilton path.

This proves the equivalence.

## Consequences and research direction

Each (H_v) has exactly three degree-2 vertices, namely (D_v), and all other vertices have degree 3. The endpoint-set characterization says:

- none of the three degree-2 vertices can be a Hamilton-path endpoint;
- every degree-3 vertex must be a Hamilton-path endpoint of some Hamilton path.

This is a strong near-homogeneous-traceability condition on every vertex-deleted graph. It may connect the problem to U-type graphs or other endpoint-Hamiltonian graph classes. The exact equivalence is independent of the girth-7 reductions used elsewhere.

## Verification status

The proof above is a direct degree-sequence and path-extension argument. Agent 126 has been asked to independently check the equivalence and search for existing terminology or construction theorems. Do not count this as a solution of the original open problem; it is a structural characterization.
