# Candidate cycle-lemma proof of EKS Lemma 3.4

**Target:** Ehrenborg–Kitaev–Steingrímsson, *Number of cycles in the graph of 312-avoiding permutations*, JCTA 129 (2015), §3, Lemma 3.4; listed among the requests in §8, Question 8.5.

For 1≤k≤d, the lemma states
\[
\sum_{P\in\operatorname{CComp}(d,k)}
  \prod_{a\in P} C_{a-1}
=\binom{2d-k-1}{d-1},
\]
where C_n is the nth Catalan number and CComp(d,k) is the set of cyclic compositions of the labelled d-cycle into k directed path blocks.

## 1. Combinatorial objects on the left

A rooted plane tree with a vertices can be chosen in C_(a-1) ways. Decorate each part/block of a cyclic composition by a rooted plane tree with the same number of vertices. The left side therefore counts cyclically ordered forests of k rooted plane trees, with d total vertices and one distinguished vertex on the circle.

The correspondence is literal: list the vertices of each plane tree in preorder along its block; the k blocks give the cyclic order of the components; the labelled cycle vertex 1 is the distinguished vertex. Conversely, cut the circle at the component boundaries and read each block as its preorder plane tree.

Let F_(d,k) be the number of ordered forests of k rooted plane trees with d total vertices. A pair consisting of such a forest and one of its d vertices has d F_(d,k) possibilities. The cyclic group C_k rotates the ordered list of components and transports the marked vertex. This action is free: the marked vertex belongs to a unique component, and a nonidentity component rotation moves that component. Its orbits are exactly cyclically ordered forests with a distinguished vertex. Hence the left side equals
\[
\frac{d}{k}F_{d,k}.
\]

## 2. Count ordered plane forests by the cycle lemma

The preorder outdegree sequence of an ordered forest with k roots and d vertices is a sequence
\[
(x_1,\ldots,x_d)\in\mathbb Z_{\ge0}^d
\]
with
\[
\sum_{i=1}^d x_i=d-k,\qquad
k+\sum_{i=1}^j(x_i-1)>0\quad(1\le j<d).
\]
The condition is the usual open-slot condition: begin with k available root slots; processing vertex i consumes one slot and creates x_i child slots. The strict inequalities say a slot remains before the last vertex, and the total-sum identity says exactly zero slots remain at the end. This is a bijection between ordered plane forests and such sequences.

There are
\[
N_{d,k}=\binom{(d-k)+d-1}{d-1}
       =\binom{2d-k-1}{d-1}
\]
unrestricted nonnegative sequences of length d with sum d-k.

For completeness, the required cycle-lemma form is: if y_1,...,y_d are integers with y_i≥-1 and total sum -k, exactly k of the d starting positions give a cyclic rotation whose proper partial sums are all greater than -k (starting positions are counted even if two rotations produce the same word).

Here is a short proof. Put S_0=0 and S_j=Σ_(i≤j)y_i for 1≤j≤d, so S_d=-k, and let M=min{S_0,...,S_(d-1)}. A rotation starting after position r is valid exactly when
\[
S_t>S_r-k\quad(t>r),\qquad S_t>S_r\quad(t<r).
\]
The second condition says that r is a strict record minimum. The first says that the global minimum M occurs at or after r and that S_r<M+k. Since M≤S_r, a valid r must therefore be a strict record minimum at one of the k levels
\[
M,M+1,\ldots,M+k-1.
\]
Conversely, the first visit to each of these levels is a strict record minimum and satisfies both conditions. To see that all k levels are reached, note that S_d=-k and y_d≥-1 imply S_{d-1}≤-k+1, hence M≤-k+1 and M+k-1≤0. The path starts at S_0=0 and can decrease by at most one at each step, so it visits every integer level from 0 down to M. Each level has exactly one first (strict-record) visit. Thus exactly k starting positions are valid.

Apply this to y_i=x_i-1. Every unrestricted x-sequence has exactly k valid starting positions among its d cyclic starting positions. Counting pairs (sequence, starting position) gives
\[
dF_{d,k}=kN_{d,k},
\qquad
F_{d,k}=\frac{k}{d}\binom{2d-k-1}{d-1}.
\]

## 3. Finish

The number of cyclically ordered forests with a distinguished vertex is
\[
\frac{d}{k}F_{d,k}
=\frac{d}{k}\cdot\frac{k}{d}
 \binom{2d-k-1}{d-1}
=\binom{2d-k-1}{d-1},
\]
which is the right side of Lemma 3.4.

This is a cycle-lemma/bijective counting proof of Lemma 3.4; it does not use generating functions or Lagrange inversion.

## Scope and remaining work

- The argument proves only Lemma 3.4. It does not prove Lemma 3.3, whose block weights are C_(a-1)+1_(a=1).
- The exact correspondence between cyclic compositions and cyclically ordered decorated forests should be checked against the paper's convention for cyclic compositions (especially the d=1 and k=d boundary cases) by an independent reviewer.
- The cycle-lemma proof is self-contained above, but the forest/preorder encoding and free cyclic action deserve independent scrutiny before promotion.
- The exact regression in sims/cycle_lemma_regression25.py exhaustively checks every weak composition and every cyclic rotation for d≤8, including the ordered-forest count. This is finite corroboration only.
- The paper states the request as open in 2015. No broad current literature or priority audit has been completed.
