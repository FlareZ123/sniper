# Sharp logarithmic correction on triangle-capped trees (Agent 24)

**New complete author-level companion theorem.** Let G be obtained from a finite tree T with at least two vertices by adding two new vertices at every leaf and completing a private triangle there; no other edges are added. Arbitrary degrees and subdivisions of T are allowed. For the original Breen–Kempton–Knudson–Shumway Q3 quantities write F(G)=n/2-(K_hit-K_tr), and let f_triangle(n) be the minimum over this class on n vertices. Then
\[
 \boxed{f_{\triangle}(n)=\sqrt{8n/3}+\log_2 n+O(1)}.
\]
Furthermore, for fixed n, leaf count, and suppressed tree skeleton, every minimizer has length one on every edge joining two branch vertices. This is a strict, finite subdivision-transfer theorem, not just an asymptotic stability statement.

The Critic's balanced binary construction already supplied sqrt(8n/3)+O(log n) as an upper bound on the unrestricted minimum. A47's author-level proofs determine the leading coefficient on cacti and subsequently unrestricted graphs. The new result identifies the logarithmic coefficient in the entire triangle-capped-tree class, including high-degree branches and originally subdivided interior edges. It does **not** assert the log term for general cacti or unrestricted graphs, and is not another numbered original solution.

## 1. Exact local deficit and weighted tree distance

Let k be the number of leaves of T, m=n+k-1 the number of edges of G, N=2m and rho_d=1/2-1/d. Use the source-normalized quadratic electrical identity independently reconstructed in [sharp-deficit-agent24.md](sharp-deficit-agent24.md), or A30's frozen sharp-coefficient manuscript blob a7bbc1fc498e92a1b00d81d1ac0f9100fbc4160a:
\[
 Q_v(\sigma)=d_v[E_v^+(\sigma)-E(\sigma)]-\sigma_v^2/d_v,\quad
 \gamma_v=Q_v(\pi-e_v),\quad F=\sum_v(1/2-\gamma_v).
\]
Here E is minimum energy at resistance rho_u+rho_v and E_v^+ increases all target-incident resistances by 1/d_v. Zero edges are contracted and uniquely lifted by conservation.

At a nonleaf vertex of T all incident edges of G are bridges. If m_i is the number of edges on side i including its incident bridge, set x_i=m_i/m. Incoming stationary current on that port is x_i-1/N, its uniform mean is 1/d_v-1/N, and the port currents cannot change when the resistance is increased because each is fixed by its cut. Hence exactly
\[
 \gamma_v=\sum_i(x_i-1/d_v)^2,\quad
 1/2-\gamma_v=-\rho_{d_v}+\left(1-\sum_i x_i^2\right). \tag{1}
\]
This is also the frozen Critic bridge-port formula.

For a cap triangle with attachment a (degree 3), other vertices b,c (degree 2), the attachment gap is (2/3)(1-9/N)^2. Indeed the three incoming base currents are (1-7/N,2/N,2/N); the bridge current is fixed and by symmetry both remaining currents stay equal under the resistance perturbation. Thus the increase of energy is exactly its trial value, and subtracting the uniform-port term gives the asserted gap.

For completeness, at b the exterior branch and a inject total p=1-4/N into the contracted b,c pair. Put q=2/N=1/m. A feasible split has a->b current p/2+z, a->c current p/2-z and c->b current p/2+q-z; base energy rises by z^2/3 relative to z=0. The perturbation adds one-half of the sum of squares of the first and third currents, which is (1-q)^2/4+(z-q/2)^2. Thus the minimum added energy is (1-q)^2/4+q^2/16, and gamma_b=q^2/8, likewise gamma_c. (External currents cannot change on the unique bridge; exterior minimal energy cancels.) The total deficit of the cap is therefore
\[
 5/6+6/m-55/(4m^2).
\]
These formulas agree with the exact arc checker in the frozen Critic proof.

The tree degree identity sum_{nonleaf}(d_v-2)=k-2 now gives
\[
 F={2k\over3}+{1\over3}+P+B+{6k\over m}-{55k\over4m^2}, \tag{2}
\]
where
\[
 P=\sum_{v\text{ nonleaf}}\frac{(d_v-2)(d_v-3)}{6d_v}\ge0,
 \qquad B=\sum_{v\text{ nonleaf}}\left(1-\sum_i x_i^2\right)\ge0.
\]
The term P vanishes at degrees two and three.

Give T its unit-edge metric. Map each of the m graph edges to a point of T: a tree edge to its midpoint, each of the three cap edges to its leaf. Let X,Y be independent samples of these points, each graph edge equally likely. At a nonleaf v, x_i is the probability of falling in direction i. Consequently B is the expected number of nonleaf vertices on the path from X to Y. For two tree-edge midpoints this count equals their metric distance; for one midpoint and a leaf it is distance minus 1/2; for distinct leaves it is distance minus 1; for identical leaves both are zero. The difference therefore is
\[
 \mathbb E d_T(X,Y)-B={3k(m-3k)\over m^2}+{9k(k-1)\over m^2}
 ={3k\over m}-{9k\over m^2}. \tag{3}
\]
In particular minimizing F for fixed n,k and branch degree sequence is exactly minimizing this weighted mean tree distance.

## 2. Strict relocation from every subdivided interior edge

Suppress degree-two vertices of T. The skeleton has k leaves, no degree-two vertices, and b branch vertices with b<=k-2. An edge of the skeleton has integer length L>=1. Distinguish terminal edges (touch a leaf) from interior edges (both endpoints branch). For k=2 there is just one path, so there is no interior edge.

For any oriented skeleton edge, let a be the mass on the distal side after deleting the entire edge (each other unit edge has midpoint mass 1 and each leaf mass 3). The mass on the proximal side is m-a-L. Let
\[
 f(t)=2t(m-t)/m^2,\quad g(t)=[f(t)+f(t+1)]/2.
\]
By integrating the separation probability of X,Y over each unit edge (one half with cut mass t and one half with cut mass t+1), the contribution of the length-L edge to the mean distance is
\[
 J(a,L)=\sum_{j=0}^{L-1}g(a+j). \tag{4}
\]
This can equivalently be obtained by summing distances of all ordered point pairs. Notice g(t+1)-g(t)=2(m-2t-2)/m^2, so g is strictly increasing on integer t up to (m-2)/2.

Take an interior edge of length L>=2. Orient it toward the smaller component **excluding its own length**, so a<=(m-L)/2<=(m-2)/2. On this side choose any leaf. Shorten the interior edge by one and lengthen the terminal edge at that leaf by one. This preserves n,k and branch degrees. The old interior edge (a,L) becomes (a+1,L-1), so its contribution loses g(a). On each subsequent nonterminal edge along the route, the distal mass increases by one and length is unchanged, so its contribution changes by g(a_i+L_i)-g(a_i). At the final terminal edge, whose distal mass is 3, its length increases by one, adding g(a_t+L_t). All other edge contributions are unchanged.

The intervals [a_i,a_i+L_i] are successively nested in the following ordered sense: the top of each next interval is at most the bottom of the previous interval, because the preceding distal component contains that whole next edge and its distal mass. Moreover the top a_1+L_1 of the first interval is strictly less than a: the distal endpoint of the shortened interior edge is a branch vertex, with at least one other child component of positive mass. Every interval lies in [0,a]. By monotonicity, the sum of the route increases, including the terminal increment, is at most g(a_1+L_1)<g(a). (If the route consists only of its terminal edge this is immediate.) Thus the weighted mean distance, and by (2),(3) the deficit, strictly decrease.

Repeated moves reduce the total number of subdivisions on interior edges to zero, proving the exact structural assertion. This argument is independent of asymptotics, the leaf arm lengths, and the branch degrees.

## 3. Quantitative arm variance in a competitive reduced tree

We prove the lower bound along any minimizing sequence. The construction in section 5 ensures F=O(sqrt n). By (2), k=O(sqrt n), P,B=O(sqrt n), and m=n+O(sqrt n). For k=2 the tree is a path, and the middle portion has a positive proportion of its degree-two vertices with side masses between m/4 and m/2, each contributing at least a positive constant to B by (1). Thus k=2 gives F=Omega(n) and cannot be minimizing for large n.

By section 2 all interior skeleton edges may be taken of length one. There are b>=1 branch vertices and b-1 such interior edges. If the i-th terminal length is L_i>=1, set w_i=L_i+3 (its unit-edge mass plus its cap), W=sum_i w_i=m-b+1, and q_i=w_i/W. The degree-two vertices of that arm have distal mass 4,...,w_i-1. Their exact contribution to B is
\[
 A(w_i)=\sum_{t=4}^{w_i-1}f(t)
 ={w_i(w_i-1)-12\over m}
 -{(w_i-1)w_i(2w_i-1)/3-28\over m^2}. \tag{5}
\]
If w_max>=m/4 along an unbounded sequence, (5) has a positive constant times m from t in a fixed subinterval of [4,m/4], contrary to B=O(sqrt n). Hence eventually w_i<=m/4 for every i. On this interval f(t)>=t/m, giving
\[
 B\ge\sum_i A(w_i)\ge {W^2/k-W-12k\over2m}.
\]
As W=m-O(k), it follows that k=Theta(sqrt n). This also ensures w_max=O(n^(3/4)) by the individual bound.

We need more than the leading arm term: retain its variance. For integer t<=m/4 and m>=4,
\[
 f(t+1)-f(t)=2(m-2t-1)/m^2\ge1/(2m).
\]
Thus A(w)-w^2/(4m) is discretely convex. If two lengths differ by at least two, moving one unit from the larger to the smaller cannot increase the sum of these modified values (compare consecutive slopes). Therefore the sum is minimized at balanced integer lengths \tilde w_i, each floor or ceil of W/k. Put V_w=sum_i(w_i-W/k)^2. Since sum_i \tilde w_i^2<=W^2/k+k/4, and k=Theta(sqrt n), formula (5) gives
\[
 \begin{split}
 \sum_i A(w_i)&\ge \sum_i A(\tilde w_i)+{1\over4m}
     (\sum_i w_i^2-\sum_i\tilde w_i^2)\\
 &\ge {W^2\over mk}+{V_w\over4m}-O(1)\\
 &= {n\over k}+{V_w\over4m}-O(1). \tag{6}
 \end{split}
\]
Here the balanced cubic correction is O(k(W/k+1)^3/m^2)=O(m/k^2)=O(1); the other terms are bounded since W=m-b+1, b<=k-2 and m=n+k-1. The implicit constants are uniform on competitive sequences (one fixed O(sqrt n) bound suffices).

## 4. Branch entropy forces the logarithm

For a branch vertex v, condition the two independent edge samples of section 1 to both fall in terminal arms (including their caps). The total probability of this event is (W/m)^2. Conditional on it, the samples are independent leaves of the skeleton with distribution q=(q_1,...,q_k); every point of an arm lies in the same port direction from v. If the q-masses of the incident components are p_{v,j}, the conditional probability of separation at v is J_v=1-sum_j p_{v,j}^2. Thus
\[
 B_{\rm branch}\ge(W/m)^2 J,\quad J=\sum_{v\text{ branch}} J_v.
\]
Since W/m=1-O(k/m), J=O(sqrt n) from B=O(sqrt n), and k=O(sqrt n), this is at least J-O(1).

The following entropy lemma handles arbitrary degrees without a hidden subcubic restriction. For any finite tree skeleton with leaf probability vector q, max q_i<1/2 and internal degrees d>=3, define J as above and P as in (2). There is an absolute constant C such that
\[
 P+J\ge 2H_2(q)-C,\qquad H_2(q)=-\sum_i q_i\log_2 q_i. \tag{7}
\]
To prove it, root at a weighted centroid for leaf masses q: follow a neighbor whose away component has mass >1/2 until none remains, which cannot backtrack. Since all leaf masses are <1/2, the centroid is internal. Each nonroot branch has descendant mass t<=1/2; its children have masses a_1,...,a_r, r=d-1, sum t. If t>0 put p_j=a_j/t, H=H_2(p). Then
\[
 J_v=2t-t^2-\sum_j a_j^2,\qquad
 P_d=(d-2)(d-3)/(6d).
\]
We claim for a universal C_1
\[
 P_d+J_v\ge 2tH-C_1(t^2-\sum_j a_j^2). \tag{8}
\]
If H<=1/2, 2t(1-H)>=t>=2t^2>=t^2+sum a_j^2, so (8) holds without correction. For all sufficiently large d, P_d>=log_2(d-1)>=2tH, since P_d grows linearly and entropy is bounded by the log of the number of children. These degrees also need no correction.

Only finitely many d remain. On the compact probability simplex of r entries, entropy is continuous (0 log 0=0). The set H>=1/2 is compact and avoids point masses, so 1-sum p_j^2>=delta_d>0 there. At d=3, H<=1 and P_d=0, hence 2tH-J_v-P_d<=2t^2; dividing by t^2(1-sum p_j^2) is bounded by 2/delta_d. At each d>=4, P_d>0. For sufficiently small t, 2tH<=P_d, so no correction is needed. On the remaining set t>=epsilon_d>0,H>=1/2, the denominator t^2(1-sum p_j^2) is bounded away from zero and the numerator is bounded. Taking a maximum over the finitely many d supplies C_1. This proves (8), including t=0 by continuity. At the root, H_root<=log_2 d and P_d>=2log_2 d-C_0 for an absolute C_0 (again linear growth), so P_d+J_root>=2H_root-C_0.

Sum (8) over nonroot internal vertices. The square-potential terms telescope to at most 1 (the sum of squared child masses of the root minus the sum of squared leaf masses). The entropy chain rule on the rooted tree follows by expanding log(1/q_i) as the sum of log inverse conditional probabilities along the path to leaf i; it gives H_2(q)=H_root+sum_{nonroot internal}t H. Thus (7) holds with C=C_0+C_1. No estimate of the number of branch levels or degree bound is assumed.

In our competitive trees max q_i=o(1), so this applies. The elementary inequality ln x<=x-1 gives
\[
 H_2(q)=\log_2 k-\sum_iq_i\log_2(kq_i)
 \ge \log_2 k-\frac{k\sum_iq_i^2-1}{\ln2}
 =\log_2 k-\frac{kV_w}{W^2\ln2}. \tag{9}
\]
Combine (2),(6),(7),(9):
\[
 F\ge {2k\over3}+{n\over k}+2\log_2 k
       +\left({1\over4m}-{2k\over W^2\ln2}\right)V_w-O(1).
\]
Because k=Theta(sqrt n), W~m~n, the variance coefficient is nonnegative for sufficiently large n. Drop it. AM-GM gives 2k/3+n/k>=sqrt(8n/3), and 2log_2 k=log_2 n+O(1), proving
\[
 F\ge\sqrt{8n/3}+\log_2 n-O(1)
\]
for the minimum in this entire class. The argument shows why uneven arm lengths cannot remove the logarithmic term: their entropy deficit is paid for by a stronger positive variance cost.

## 5. Matching construction at logarithmic precision

Choose k an integer nearest sqrt(3n/2). Use an unrooted degree-three tree skeleton with k leaves (b=k-2 internal vertices), rooted at a degree-three vertex. Partition the k leaves into three nonempty near-balanced groups and recursively split each group into two near-equal groups until a leaf; the height h is at most 1+ceil(log_2 k). All interior edges have length one. Distribute W=m-b+1=n+2 among the w_i=L_i+3 as balanced integers, feasible for all sufficiently large n and giving exactly n vertices after capping.

Now P=0. By (5) the arm sum is at most sum_i w_i^2/m <= n/k+O(1). At each nonroot branch with child-side edge mass t, its impurity is at most 2t, and the root impurity is at most 1. Every graph edge is counted in child directions at no more than h branch ancestors, so sum t<=h. Hence B_branch<=1+2h<=2log_2 k+O(1). Equation (2) yields
\[
 F\le2k/3+n/k+2\log_2 k+O(1)
 =\sqrt{8n/3}+\log_2 n+O(1).
\]
The rounding cost in the first two terms is (2/3)(k-sqrt(3n/2))^2/k=O(n^(-1/2)). This sharpens the previously known O(log n) construction error to the exact coefficient within this class, and gives the unrestricted minimum the corresponding explicit upper bound (but not the matching unrestricted lower log term).

## 6. Verification and limits

[Lean scalar companion](../sims/NBTriangleTree24.lean), blob 59efad4ef5ea5e9518bbf466e1cfd484913d2972: 11 named declarations kernel-checked in Lean 4.36.0-rc2, only propext, Classical.choice and Quot.sound, no sorryAx. They certify cut-summand monotonicity, transfer algebra, cap loss, degree penalty, strong convexity and square-root optimization. The tree separation, exact electrical identities and real entropy/compactness arguments above are analytic, not end-to-end Lean.

[Exact diagnostic](../sims/nb_triangle_tree24.py): seed 2412, 250 metric identities and 605 strict relocation inequalities on unlabeled reduced skeletons through 10 vertices with varied edge lengths, all rational exact. Three further graphs of orders 10,15,16 passed the independent full directed-arc checker. These finite checks are not part of the proof.

Status: complete author-level theorem on the stated restricted class; independent mathematical review and external source-priority gate pending. No original verified-count change. The logarithmic term for all cacti or all graphs, and the bounded constant term even for triangle trees, remain open. The strict transfer and entropy charging lemmas provide a route toward extending the next-order result beyond this class.
