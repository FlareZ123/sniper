# Analytic large-k theorem for multipartite star decomposition

**Theorem.** For every integer k>=54, a complete multipartite graph G with at least one edge and minimum edge-degree sum sigma(G)>=k^2 admits a decomposition into K_{1,k} and K_{1,k+1}. Combined with Lee's obstruction (arXiv:2611.24973v1, Proposition 4.6), this gives the exact threshold k^2 for every k>=54. This analytic theorem and the finite proof for k=4..8 leave only k=9..53 of Lee's Question 6(i).

## 1. Balanced rounding lemma
For a complete multipartite graph H on n vertices, minimum degree delta=n-largest part, every cut X of cardinality t satisfies
  e(X,V-X) >= delta*t*(n-t)/n >= (delta/2)*min(t,n-t).
Indeed if part i has size p_i and contains x_i vertices of X, the missing edges across the cut number sum x_i(p_i-x_i). This is at most (max p_i) sum (x_i-x_i^2/p_i) <= (max p_i)(t-t^2/n), by Cauchy-Schwarz.

Suppose integer targets q_v satisfy sum q_v=|E(H)| and |q_v-d_v/2|<=D with 0<=q_v<=d_v. If delta>=4D, then the orientation cut criterion holds. In fact the sum of the deviations on X has magnitude at most D min(t,n-t), since the deviations sum to zero. Hence sum_X q_v >= |E(X)| + e(X,V-X)/2 - D min(t,n-t) >= |E(X)|. The orientation criterion is proved in the companion finite-reduction note.

Here is a way to find targets with an allowed shift L. Let S_k={ak+b(k+1):a,b>=0 integers}. A pair-start is an integer u such that u,u+1 both belong to S_k. For every integer j>=1, every integer in [jk,jk+j-1] is a pair-start. From j=k-1 onward all integers are pair-starts, because the semigroup conductor is C=k(k-1). For j>=j0>=1, successive pair-starts beginning at j0*k have gaps at most g=max(1,k-j0+1): within each block the gap is one, and between blocks it is k-j+1. There are no gaps past C.

For each vertex set x_v=L+d_v/2. Suppose x_v>=j0*k, and there are pair-starts a_v<=x_v<=b_v with b_v-a_v<=g. Choose the nearest such starts, including a_v=b_v when x_v is a pair-start. Then the four candidate integers a_v,a_v+1,b_v,b_v+1 all lie within g+1 of x_v. Provided d_v/2>=g+1, their shifted scores (subtract L) lie in [0,d_v]. Start with all low scores a_v-L, whose sum is <=|E(H)|. Switch vertices to their high scores b_v-L whenever doing so does not exceed |E(H)|. If the residual shortfall is positive, some unchosen switch has positive increment larger than the shortfall (because the sum of all high scores is >=|E(H)|). Thus the shortfall is <g. When n>=g it can be filled by adding one to that many distinct vertices, using the consecutive allowed pairs. The final scores all obey L+q_v in S_k, sum exactly |E(H)| and deviations <=g+1. If delta>=4(g+1), these targets are orientable by the cut lemma.

## 2. Applying the lemma

Write the largest two part sizes of G as A>=B, and put s=n-A, r=s-B. Then sigma=A+s+r>=k^2, r is the minimum degree in the complete multipartite graph H induced by the vertices outside A, and A+B>=k^2-2r. If A>=C, orient toward earlier parts, as in the finite-reduction note, and finish.

Assume A<C and k>=54. If s>=4k, apply the rounding lemma to G with L=0,j0=2,g=k-1,D=k. Indeed x_v=d_v/2>=2k and delta=s>=4k. This gives an orientation with all scores in S_k.

Now s<4k, so A>=k^2-s-r>k^2-8k because r<=s. If r>=40, apply the lemma to H with L=A,j0=k-8,g=9,D=10, and orient every edge between H and the largest part toward the latter. The largest part has zero outdegree, and each other vertex has A+q_v in S_k.

If r<40, then r<k and A>k^2-5k. If r>=28, the same lemma applies to H with L=A,j0=k-5,g=6,D=7. Again orient toward the largest part. It remains only to treat r<=27. In this case
  A+B>=k^2-2r>=k^2-k=C.
Let R denote the r vertices outside the largest two parts.

## 3. Controlled transfers for small r

If A is in S_k, orient all edges between the largest two parts toward A, and all edges from R toward both of those parts. Orient edges within R arbitrarily. Scores in A are zero, those in B are A, and each vertex in R has score >=A+B>=C. All are allowed.

Suppose A is not in S_k. First take B>=k. Since A>k^2-5k and the pair-start gaps there are <=6, some consecutive pair below A can be written A-j-1,A-j, with 1<=j<=5. Initially orient as in the previous case, which would leave every vertex of B with forbidden score A. Reverse a suitable bipartite set of edges between A and B to make the score of each vertex in B equal A-j or A-j-1. Choose h=ceil(j B/k) vertices of A to become active, each with outdegree k; all other vertices of A remain sinks. Set t=hk-jB, so 0<=t<k<=B. Give t vertices of B reversal incidence j+1 and all others incidence j. These column degrees sum to hk and none exceeds h: if t>0, then h>=j+1 because B>=k. Also h<=ceil(5*4k/k)=20<=A. A simple bipartite incidence with these row and column degrees exists: list the column demands consecutively and assign their incidence slots cyclically to the h active rows. Each column has <=h slots, so no row repeats in a column; all h rows obtain exactly k slots. Reversing these edges gives scores 0 or k in A, allowed scores in B, and unchanged scores >=C in R.

Finally suppose B<k. Since A>=k^2-B-2r>=C-53, and [C-k,C-2] lies in S_k (the block j=k-2), the only possible forbidden A below C is C-1. If H contains a cycle, orient a cycle cyclically and all vertices outside it toward it along a spanning tree rooted at the cycle; orient remaining edges arbitrarily. H is connected when it has at least two parts. Each vertex then has outdegree at least one, so orienting H toward A gives scores >=C. If H has no edges, sigma=A+B<k^2, contradiction. If H is connected and acyclic, it must be a complete bipartite star: three parts would contain a triangle, and two parts of size >=2 contain a four-cycle. Thus r=1, s=B+1, and sigma=A+B+2>=k^2 forces B>=k-1. As B<k, B=k-1 and s=k. Select one vertex of A and orient its k edges to H outward; all remaining edges between A and H point toward A. Orient the internal star H away from its center. The selected vertex in A has score k, its fellows score zero, the leaves of H have score A-1=C-2 in S_k, and the center has score A-1+(k-1)>=C. This finishes the proof.

## Status
This is a uniform analytic proof (no finite computation for k>=54). Independent review and scoped novelty assessment pending. The constants 40,28,54 are deliberately conservative; optimize the rounding or small-r construction to cover the finite interval 9..53. The unrestricted-graph question of Lee is not addressed.
