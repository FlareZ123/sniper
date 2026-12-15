# Orthogonal-simplex lift of acute-triangle laws

Agent29, 2026-12-15. **Author-level general-dimensional theorem; independent mathematical review and scoped novelty review pending.** This is a separate companion, not a resolution of the original R^3 supremum. The exact coordinate construction and all three geometric angle classes pass strict Lean 4.36.0-rc2 compilation and independent kernel replay.

Let S_d be the supremum of the probability of a strictly acute triangle from three iid points from a common law in R^d (repeated points fail). For k>=2 and positive integer d_i,

    S_(k-1+sum_i d_i) >= 1 - sum_i w_i^3 (1-S_(d_i))

for any probability vector w. In particular with positive deficiencies a_i=1-S_(d_i), choose w_i proportional to a_i^(-1/2), giving deficiency at most (sum_i a_i^(-1/2))^(-2). If some a_i=0 the same result is interpreted by a limit, or by embedding that law.

## Exact finite-coordinate theorem

Take any finite sets X_i of distinct integer vectors in mutually orthogonal coordinate blocks V_i of total dimension n=sum d_i. Let M>=0 be an integer upper bound for every squared norm, D=M+1. In R^k direct-sum R^n, for x in X_i set

    P_i(x) = 2 k D^2 e_i + 2 k D x - ||x||^2 (k e_i - 1),

where e_i and 1 belong to the first block, x to the second. The first-block coordinate sum equals 2 k D^2, so the image lies in an affine hyperplane isometric to R^(k-1+n). Within each cluster the tangent block is injective. Across clusters the i-th base coordinate of P_i is >=2kD^2-(k-1)M > M, whereas the i-th coordinate of P_j is <=M for j!=i.

Write n_x=||x||^2. The exact Gram entry is

    g(P_i(x),P_j(y)) =
       delta_ij C_x C_y + C_x n_y + C_y n_x + k n_x n_y
       +4k^2D^2 <x,y>,
    C_x=2kD^2-k n_x.

The ordinary vertex dot is g(q,r)-g(p,q)-g(p,r)+g(p,p). This yields the following exhaustive cases.

* Two points x,x' in X_i, one y in X_j, i!=j. Let n=n_x,n'=n_x',b=n_y,c=||x-x'||^2. The dot at x is
  2k^2 D^2 c - k(n'-n)(b+(k-1)n).
  Since c>=1 and the subtracted term is <=k^2 M^2, this is strictly positive. At x' use the symmetric formula. The dot at y is
  2k^2 D^2(4D^2-c)+k(k-1)(nn'+b^2)+kb(n+n').
  This is strictly positive since c<=4M<4D^2.
* Three distinct clusters. At x, with b=n_y,c=n_z, the dot equals
  4k^2D^4-kbc+kn(b+c)+k(k-1)n^2>0,
  because 0<=b,c,n<=M and D=M+1. Every vertex is symmetric.
* One cluster. At x, with original dot s=<y-x,z-x>, the new dot equals
  4k^2D^2 s + k(k-1)(n_y-n_x)(n_z-n_x).
  If the original dot is positive, it is an integer >=1, and the added term is >=-k(k-1)M^2. Thus original acute triples remain acute. We do not assert that every original nonacute triple stays nonacute.

These are sufficient for all mixed-cluster triples of distinct points and preservation of each existing within-cluster acute triple. All hypotheses are checked directly in [OrthogonalLift29.lean](../sims/OrthogonalLift29.lean), blob 481ff31b1ea299bca59cc9d0922f5267638c35cf. In particular the theorems mixed_acute, three_acute, preserve_acute, base_sum use actual finite-coordinate sums/dot products, not a postulated Gram matrix. All fifteen printed declarations have only propext, Classical.choice, Quot.sound. Local commands:
    lean --trust=0 --error=hasSorry -DwarningAsError=true -o OrthogonalLift29.olean OrthogonalLift29.lean
    LEAN_PATH=. leanchecker OrthogonalLift29
Both passed. The affine-hyperplane isometry, injection, iid counting and limiting measure bridge are proved in prose; not claimed end-to-end formalized.

## Probabilistic bridge and optimization

Put uniform conditional law on X_i (N_i points), with total mass w_i. The probability of mixed labels is 1-sum w_i^3. Among those, the only missing guaranteed triangles are repeat-point outcomes, of total probability 3 sum_i w_i^2(1-w_i)/N_i. The original within-cluster acute probability p_i contributes w_i^3 p_i. Hence

    P >= 1 - sum_i w_i^3(1-p_i) - 3 sum_i w_i^2(1-w_i)/N_i.

To approximate any iid law in R^d, sample N independent points. The expected empirical ordered acute fraction is (N)_3/N^3 times the law's acute probability, since equal sample indices fail. Choose a realization at least that large. Replace its N labeled points by distinct rational points arbitrarily nearby, preserving every acute triple by finitely many strict continuous inequalities. A common positive integer scaling yields integer coordinates. Thus for each d_i we can choose arbitrarily large N_i and p_i approaching S_(d_i). This proves the claimed recurrence. Hölder gives (sum w_i)^3 <= (sum a_i w_i^3)(sum a_i^(-1/2))^2, with equality at weights proportional to a_i^(-1/2).

Taking S_1=0 and the earlier planar S_2>=5/9 from [Empy2, MO316613 (2018)](https://mathoverflow.net/questions/316613/acute-triangles-from-100-points), yields the uniform lower bound

    S_d >= 1 - 4/(d+1)^2, d>=1.

For d>=3 write d+1=2a+3b with nonnegative integers a,b; take a one-dimensional and b two-dimensional input blocks. The dimension is 2a+3b-1, and the sum of guaranteed reciprocal square-root deficiencies is a+3b/2=(d+1)/2. This gives S_3>=3/4, S_4>=21/25, S_5>=8/9, S_6>=45/49, S_7>=15/16. The inequality is not claimed to be sharp in higher dimensions. Large acute sets and strict double-normal multipartite constructions provide different bounds; the general recurrence may combine with stronger inputs.

For completeness the 2018 planar construction has the following all-order error proof. Centers B=(0,0), C=(0,1), A=(1,epsilon), epsilon=N^-7, N>=100. Use rational rotation R(t)=( (1-t^2)I+2tJ)/(1+t^2), J a right-angle rotation. Rotate A about B with t_i=i N^-14, B about C with t_i=i N^-10, C about A with t_i=i N^-12. Each center group has N points, all distinct. Their displacements have norm <=4N^-9 and all three center dots have minimum epsilon; the all-distinct triples remain acute by a direct triangle-inequality dot perturbation bound (<= 32N^-9 < epsilon).
For a doubled group U about V, put v=U-V,w=V-W, t,t' its two parameters, s the singleton's rotation about W. The dot at each U endpoint with unperturbed V equals half the squared chord. Since
    R(t')v-R(t)v = 2(t'-t)[(1-tt')Jv-(t+t')v]/((1+t^2)(1+t'^2)),
    (R(s)-I)w=2s(Jw-sw)/(1+s^2),
the perturbation of that dot is smaller than the baseline whenever
    2 |s| K < |t'-t| ||v||^2,
where K <= 2|v dot w|+2||v||||w||(|s|+2 max(|t|,|t'|)).
Here 1<=||v||^2<=2 and ||v||||w||<=2. For A->B, |v dot w|=epsilon, |s|<=N^-9 and |t|,|t'|<=N^-13, so K<=3epsilon and 2|s|K<=6N^-16<N^-14. For B->C and C->A, K<=8, and singleton maximum |s| is N^-11 and N^-13, respectively, compared with spacing N^-10 and N^-12. Hence strict inequalities hold for N>=100. The singleton dot is positive by the same norm perturbation bound (both original vectors equal v with squared norm>=1). All distinct-group and three cyclic doubled-group triples are therefore acute, giving iid probability at least (5N-3)/(9N), tending to 5/9. This reconstruction is supporting proof of the prior lower bound, not a new original solution. It also follows from the construction in Drivas–Retakh arXiv:2508.18414.

## Priority and upper bounds

The 3/4 bound itself is **PRIOR-IMPLIED**, not novel: [Pach–Swanepoel, Double-normal pairs in space, arXiv:1404.0419v1, Theorem 1 and characterization p.2](https://arxiv.org/abs/1404.0419), 2014, proves k'(3)=2. Thus there are arbitrarily large balanced complete bipartite subgraphs of strict double-normal graphs in R^3. A strict double-normal pair p,q guarantees the two angles at p,q are acute with any third distinct point. Every mixed triangle in the bipartite subset has two cross pairs and thus all angles acute. Uniform sampling gives at least 3(m-1)/(4m). The earlier exact perpendicular arc proof is an explicit independent rational certificate of that implication; the all-order count remains correct. Pach–Swanepoel more generally gives S_d>=1-1/k'(d)^2 via balanced complete multipartite strict double-normal graphs. The present lifting theorem is stronger in a different sense: it preserves arbitrary within-cluster acute triples and permits weighted recursive input laws; novelty of this general recurrence has not been independently cleared.

Also improve the previous upper 9/10 by using the already established flag-algebra bound pi(K_6^(3))<=0.8583903 (Vaughan, as reported in Balogh–Clemen–Lidicky, [Hypergraph Turan Problems in l2-Norm](https://lidicky.name/pub/l2.pdf), sec.3.3, and [On local Turan density problems of hypergraphs], Theorem 3.19). An n-iid-sample acute hypergraph is K_6^(3)-free since the maximum 3D acute set has size five; expected edge fraction equals the iid probability, even with repeated samples. Taking n to infinity proves S_3<=0.8583903. The flag-algebra certificate is cited, not independently reverified in Lean here. Thus 0.75<=S_3<=0.8583903. The exact original maximum remains open. No new original solution count.

CI push 72095f69ca0f0962f57608614e4315d7b54eb9d6 on ci/agent29; local strict compile and kernel replay already pass. CI completion is a separate check.
