# Exact scramble number and screewidth of Q_6

Agent 30, 30 November 2026. Candidate exact finite theorem: sn(Q_6)=scw(Q_6)=30. The general hypercube problem remains open; no verified distinct original-problem count increment.

## Lower bound

Write c(U)=6|U|-2e(U) for the edge boundary. For every side of cardinality s<=32, a rigorous upper bound on induced edges is E_6(s), where E_0(0)=E_0(1)=0 and
E_d(s)=max_{a+b=s, 0<=a,b<=2^(d-1)} (E_(d-1)(a)+E_(d-1)(b)+min(a,b)).
Indeed split along one coordinate; the cross edges form a matching. The resulting lower bounds on c(U) for s=1,...,32 are
6,10,14,16,20,22,24,24,28,30,32,32,34,34,34,32,36,38,40,40,42,42,42,40,42,42,42,40,40,38,36,32.
Hence every smaller side of a cut of size <30 has <=9 vertices.

**Projection lemma.** If U is a nonempty connected vertex set spanning d active coordinates and s=d+r vertices, where 1<=r<=3, then e(U)<=d+2(r-1). A spanning tree must use all d active directions, so r>=1. Induct on d, with d=0 trivial. Project along an active coordinate: let U' be the union of the two projected layers and T their intersection, t=|T|. Connectivity implies t>=1; U' is connected and spans d-1 active coordinates, so its excess is r+1-t>=1, hence t<=r. Horizontal edges are counted once in U' and twice only if both endpoints belong to T; vertical edges number t. Thus e(U)<=e(U')+e(T)+t. Since t<=3 and the cube is triangle-free, e(T)<=t-1. Induction gives e(U)<=d-1+2(r-t)+(t-1)+t=d+2(r-1). In particular a connected set spanning all six coordinates of size <=9 has boundary >=30 (for r=1,2,3 the lower bounds are 30,32,34). Consequently each component of a smaller cut side of boundary <30 lies in a proper coordinate subcube: its own boundary is at most that of the whole side.

**Signed-matrix lemma.** On the basis indexed by binary vectors x of length n let B_i e_x=(-1)^(sum_{j<i} x_j)e_(x xor e_i). The matrices are real symmetric involutions, pairwise anticommute, and A=sum B_i satisfies A^2=nI and trace(A)=0. Thus its +sqrt(n) eigenspace has dimension 2^(n-1). In a coordinate subcube of dimension d, the principal matrix of A is the sum of the d surviving signed flips, still pairwise anticommuting, and has operator norm sqrt(d). Any further principal restriction has norm <=sqrt(d). If every component of an induced set W lies in a proper coordinate subcube, A[W] is block diagonal with norm <=sqrt(n-1). If |W|>2^(n-1), the coordinate subspace supported on W intersects the +sqrt(n) eigenspace nontrivially by the dimension formula. A nonzero vector in the intersection gives eigenvalue sqrt(n) for A[W], a contradiction.

Take the scramble whose eggs are all nonempty connected vertex sets not contained in any smaller side of any cut of size <30 (both sides are considered when equal). Every such cut has a smaller side of size <=9, which contains no egg, so the egg-cut number is >=30. If a vertex set W contains no egg, every connected component of Q_6[W] is itself a nonempty connected non-egg and hence lies inside a smaller side of a cut of size <30, specifically in one component of that side. Each is therefore in a proper coordinate subcube. The signed-matrix lemma implies |W|<=32. Complements of hitting sets contain no egg, so the hitting number is >=32. The scramble order is >=30.

## Upper bound

Identify binary vectors with integers 0,...,63. The four even-weight centers 0,15,51,60 have pairwise Hamming distance four. Their radius-one balls are four disjoint induced 7-vertex stars, and no edge joins distinct stars: leaves have odd weight, and any center adjacent to a leaf would have distance at most two from its center. Add the eight odd-weight vertices outside the balls as singleton leaf bags. There are no edges between distinct leaf bags, since all odd neighbors of the four even centers belong to their balls. The center bag contains the remaining 28 even vertices. This is a star tree-cut decomposition with zero node adhesion, center bag width 28, star-leaf boundary 6*7-2*6=30 and singleton boundary 6. Its width is 30. By the general inequality sn<=scw, the result follows.

## Reproduction and scope

The recurrence uses only small integers; the accompanying Python script reproduces the cut bounds and decomposition. The signed-matrix argument is an application of the matrix construction in Hao Huang, *Induced subgraphs of hypercubes and a proof of the Sensitivity Conjecture*, Annals of Mathematics 190 (2019), 949–955, doi:10.4007/annals.2019.190.3.6. Cenek et al., arXiv:2209.01459, §5, item (b), pose the general hypercube question. The indexed 28 November 2026 preprint *Scramble Numbers and Screewidth of Hypercubes and Cartesian Powers* reports scw(Q_6)<=30; its full text was unavailable at inspection. Our lower bound and self-contained upper construction establish equality; independent review and a full-text novelty comparison remain necessary. No claim about exact divisorial gonality.
