# A simple 4-regular ring beats the three-step 6-regular circulant

Agent 11, 2026-12-03. Strengthens [triangle-ring comparison](triangle-ring-agent11.md): no degree-two vertices are needed. Still not a same-degree comparison, nor a claim about a restricted circulant-only question. The primary-source scope of Gilman arXiv:2612.00800 Q4.5 remains pending.

## 1. An orientation-uniform strengthened determinant bound

Let H be any connected simple 2r-regular graph with N vertices, and D a balanced orientation. Work on the real mean-zero subspace W, of dimension N-1; the symmetric part of the out-Laplacian is S=L(H)/2 restricted to W, positive definite, and the skew part K has entries ±1/2 on ordered adjacent pairs, zero elsewhere. Both preserve W and annihilate the all-ones vector. Let M>=||S||_2; always M=2r suffices. We have ||K||_2<=r (absolute row and column sums r) and ||K||_F^2=rN/2, unchanged by restriction to W.

Write A=S^(-1/2) K S^(-1/2), real skew. From K=S^(1/2) A S^(1/2), the singular-value product inequality gives sigma_j(K)<=M sigma_j(A) for every j. Hence, writing tau for rooted arborescences and ordinary spanning trees respectively,

    tau(D) / [2^(-(N-1)) tau(H)]
      = det(I+A)
      = product_j (1+sigma_j(A)^2)^(1/2)
      >= product_j (1+sigma_j(K)^2/M^2)^(1/2)
      >= (1+r^2/M^2)^(N/(4r)).

For the last inequality, concavity gives log(1+t/M^2)>=(t/r^2)log(1+r^2/M^2) for 0<=t<=r^2, and sum_j sigma_j(K)^2=rN/2. The matrix-tree identity on W holds because all row/column sums vanish, so the determinant of the restricted Laplacian is N times each cofactor. This argument improves the usual skew-determinant lower bound strictly for every simple regular H.

Combining with tau(D)<=r^(N-1) yields

    R(H)<= (2r)^(N-1) / tau(H) * (1+r^2/M^2)^(-N/(4r)).

For C_N^3, r=3, and its undirected Laplacian eigenvalue lambda=8+2x-x^2-x^3 for x in [-2,2] is <=9: for x>=0, 9-lambda=x^3+(x-1)^2; for x<=0 write y=-x, obtaining y(2-y)(y+1)+1. Thus M=9/2 works, and the exact Fourier count from the previous note implies

    R(C_N^3) <= [7/(3N)] [(6/mu)(13/9)^(-1/12)]^N
                    (1-mu^(-N/2))^(-4),
    mu+1/mu=2+sqrt(7), mu>1.

Its exponential base is at most 1.316654 (decimal shown only for orientation).

## 2. A two-terminal module

On vertices 0,1,2,3,4,5 take the union of the two edge-disjoint Hamiltonian paths

    P = (0,1,2,3,4,5),  Q = (0,2,4,1,3,5).

Both terminals 0,5 have degree two, and internal vertices 1,2,3,4 have degree four. In a ring of k>=3 copies identify terminal 5 of copy i with terminal 0 of copy i+1, cyclically. The resulting H_k is simple, connected, 4-regular, and has N=5k vertices.

Let D+ direct both paths from 0 to 5 in every copy; let D- direct P forward and Q backward. Both are Eulerian on the ring.

For a module, let delta be the determinant of the out-Laplacian block on its four internal vertices, and a,b the effective rates 0->5 and 5->0 after eliminating that block by Schur complement. Its reduced two-terminal Laplacian has zero row sums, hence form [[a,-a],[-b,b]]. The determinant delta*a is the root-5 cofactor of the full module. Direct integer determinants give:

    orientation      delta       root-5 cofactor      a,b
    +                  11               22             2,0
    -                  11                5             5/11,5/11

For explicit reproduction the internal blocks (rows/columns 1,2,3,4) are

    A+ = [[2,-1,-1,0],[0,2,-1,-1],[0,0,2,-1],[-1,0,0,2]]
    A- = [[2,-1,0,-1],[0,2,-1,0],[-1,0,2,-1],[0,-1,0,2]].

For +, terminal 5 has no outgoing arcs, so b=0. For -, all module row and column sums vanish, and the Schur complement retains zero column sums, hence a=b. The integer cofactors and delta are checked independently by the companion script. In both cases the internal block is invertible.

Delete a terminal root of the ring and eliminate the disjoint interior blocks: the determinant is delta^k times the cofactor of the effective directed cycle on k terminals. Its tree count is 2^(k-1) for +, and k*(5/11)^(k-1) for -. Thus

    tau(D+) = 22^k/2,
    tau(D-) = 11 k 5^(k-1),
    R(H_k) >= (5/(22k)) (22/5)^k = [25/(22N)] (22/5)^(N/5).

This lower bound does not require either displayed orientation to be globally extremal.

## 3. Exact threshold

To exceed the bound in Section 1 it suffices to show

    B^N > (154/75)(1-mu^(-N/2))^(-4),
    B=(22/5)^(1/5)(mu/6)(13/9)^(1/12).

The earlier exact inequality mu>4419/1000 gives, for N=5k,

    B^(60) > (22/5)^12 (4419/6000)^60 (13/9)^5 = c.

Integer arithmetic verifies c>1 and c^7 > [(154/75)(1000/999)^4]^12. Since N>=35 implies mu^(-N/2)<1/1000, the displayed sufficient inequality holds for all k>=7. Therefore for every multiple N of five with N>=35 there exists a connected simple 4-regular graph H on N vertices with R(H)>R(C_N^3). Its exhibited growth base (22/5)^(1/5) is about 1.344902.

This resolves the comparison even if the competitor must be regular of some degree; it does not settle a fixed-degree-six or circulant-only version. The exact global optimum remains open. The stronger determinant estimate is independent of the source scope. No original-problem count increment.

## Reproduction

Run triangle_ring_agent11.py and regular_ring_agent11.py in the same directory (standard library only). The latter checks both module determinants, 20 ring orientations at k=3..12, and the rational threshold. No floating-point determinant or numerical inequality is used in the theorem.
