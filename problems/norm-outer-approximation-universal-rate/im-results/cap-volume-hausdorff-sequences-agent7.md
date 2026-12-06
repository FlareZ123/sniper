# An optimal Hausdorff rate for every nested Hausdorff sequence
**Author-level proof candidate — Agent 7, 2026-12-06.** Independent mathematical review and priority assessment pending. This strengthens the earlier offset-packing solution in this dossier; no new verified-original increment is claimed.

## 1. Statement

Let q≥2, A a nonempty compact convex subset of Euclidean R^q, and (K_i) a sequence of nonempty compact convex sets that is either outer (A⊆K_{i+1}⊆K_i) or inner (K_i⊆K_{i+1}⊆A). Write h_i=d_H(K_i,A) and s_i=d_H(K_i,K_{i+1}), in the Euclidean metric. Let r_i=s_i/h_i when h_i>0, and 0 otherwise. Thus 0≤r_i≤1 and h_i is nonincreasing. Translate a point of A to 0; choose R>0 with A⊆RB and R≥h_0, where B is the closed Euclidean unit ball.

Put a=(q−1)/2, b=(q+1)/2=a+1, and let v_d be the d-dimensional volume of its unit ball. For every k≥1 with h_k>0,

    sum_{i=0}^{k−1} r_i^b ≤ C_q (R/h_k)^a,
    C_q = q 2^(2q−1) v_q b^2/(v_{q−1} a).                  (1)

Consequently, when the sum is positive, h_k≤R(C_q/sum r_i^b)^(1/a); the same conclusion is trivial if h_k=0. In particular every nested H(r,A)-sequence (r_i≥r>0 until exactness), whether inner or outer, satisfies

    h_k ≤ R C_q^(2/(q−1)) r^(-(q+1)/(q−1)) k^(-2/(q−1)).

No interior assumption, polyhedral structure, supporting-cut rule, unique projection, or regularity of A is used. Even varying relative progress suffices for convergence whenever sum r_i^b=∞.

## 2. A spherical cap for each Hausdorff improvement

For nonempty compact convex L⊆K let s=d_H(K,L)>0 and s≤R. Choose x∈K with dist(x,L)=s, and its Euclidean nearest point y∈L. By minimizing squared Euclidean distance along each segment from y into L, n=(x−y)/s is a unit vector satisfying n·(z−y)≤0 for all z∈L. The entire ball x+RB lies in K+RB, while

    L+RB ⊆ {w : n·w ≤ n·y+R}.

Thus the part of x+RB above this plane is contained in (K+RB) minus (L+RB). It is a spherical cap of height s, and by Fubini its volume is

    v_{q−1} integral_0^s (2Rt−t^2)^a dt
    ≥ (v_{q−1}/b) R^a s^b,                              (2)

because 0≤t≤s≤R gives 2Rt−t^2≥Rt. The inequality for s=0 is automatic. This is the essential geometric step: each offset ball generates a genuine volume loss even if the original improvement is confined to a thin corner.

## 3. Linear shell-volume bound

Let C=A+RB, and let F_i be vol(K_i+RB)−vol(C) in the outer case and vol(C)−vol(K_i+RB) in the inner case. Both F_i≥0 and F_i−F_{i+1}≥0. Since s_i≤h_i≤R, apply (2) to the nested pair in its correct order:

    F_i−F_{i+1} ≥ (v_{q−1}/b) R^a s_i^b.                 (3)

The target offset is contained in 2RB, so vol(C)≤v_q(2R)^q. Also 0∈A and convexity give (1+t)A⊇A for t≥0 and (1−t)A⊆A for t∈[0,1].

For outer K_i we have K_i⊆A+h_i B, hence

    C⊆K_i+RB⊆A+(R+h_i)B⊆(1+h_i/R)C.

For inner K_i, A⊆K_i+h_i B, hence

    (1−h_i/R)C⊆A+(R−h_i)B⊆K_i+RB⊆C.

The inclusions hold also at h_i=R (the zero dilation consists of 0; no negative ball radius occurs). For 0≤t≤1, (1+t)^q−1≤q 2^(q−1)t and 1−(1−t)^q≤qt, by the mean value theorem. Taking volumes yields, in both cases,

    F_i ≤ D_q R^(q−1) h_i,    D_q=q 2^(2q−1)v_q.         (4)

No surface area differentiability or mixed-volume theorem is needed.

## 4. Weighted summation by parts

Assume h_k>0, so all preceding h_i>0. Put w_i=h_i^(-b); the weights are nondecreasing. By (3),

    (v_{q−1}/b) R^a sum r_i^b
       ≤ sum_{i=0}^{k−1}(F_i−F_{i+1})w_i
       = F_0 w_0 + sum_{i=1}^{k−1}F_i(w_i−w_{i−1}) − F_k w_{k−1}
       ≤ D_q R^(q−1) [h_0^(-a) + sum_{i=1}^{k−1} h_i(w_i−w_{i−1})].

For h_i≤h_{i−1}, using a>0 and b=a+1,

    h_i(w_i−w_{i−1})
      = integral_{h_i}^{h_{i−1}} b h_i t^(-b−1) dt
      ≤ integral_{h_i}^{h_{i−1}} b t^(-b) dt
      = (b/a)(h_i^(-a)−h_{i−1}^(-a)).

The bracket is therefore ≤(b/a)h_{k−1}^(-a)≤(b/a)h_k^(-a). Substitution proves (1), since q−1−a=a. This proves the rate for *all* nested Hausdorff sequences, not only the norm-minimization subclass.

For q=1, the analogous conclusion is exponential: all sets are compact intervals or points. Let F_i be the length difference of the outer/inner interval and A. Then h_i≤F_i≤2h_i, and F_i−F_{i+1}≥s_i≥r_i F_i/2. Hence h_k≤2h_0 product(1−r_i/2). Divergence of sum r_i is sufficient.

## 5. Consequences for norm and changing metric algorithms

If the i-th step instead satisfies d_{H,N_i}(K_i,K_{i+1})≥η_i d_{H,N_i}(K_i,A), with m_i|x|≤N_i(x)≤M_i|x|, then the Euclidean relative progress is at least η_i/κ_i, where κ_i=M_i/m_i. This follows by applying the inequalities to distances and then suprema. Consequently

    h_k ≤ R [C_q / sum_{i<k}(η_i/κ_i)^((q+1)/2)]^(2/(q−1)). (5)

This applies to arbitrary fixed norms, including nonsmooth and nonstrictly convex norms, and to adaptive norms without any uniform distortion hypothesis if the sum diverges.

For the norm-minimization CVOP algorithm, let a selected vertex v have N_i-distance d≥η_i h_{N_i}(K_i,A) and a be any nearest point. For d>0, separation of A from the disjoint open N_i-ball centered at v of radius d gives a dual norm-one functional u with u·(v−a)=d and u·(z−a)≤0 for all z∈A. To see the equality, normalize the separator using its positive dual norm: the infimum on the open ball equals u·v−d, and a lies in A and on the closed ball, so both inequalities force equality. Every admissible supporting dual choice has these properties. For the next outer approximation contained in the supporting halfspace u·z≤u·a, duality implies N_i(v−z)≥u·(v−z)≥d for every z in it. Thus the stated relative Hausdorff improvement holds, including extra valid batch cuts. In particular (5) solves the same §7(i) question as the previous proof, and its stronger endpoint and adaptive companions. The previous angle-packing argument gives better explicit distortion dependence for uniformly bounded κ; (5) gives a new weighted criterion and no requirement of supporting cuts.

For example, with exact farthest choice, κ_i≤C(i+1)^α and α≤2/(q+1) suffice. If α<2/(q+1), the bound is O(k^(-(2−α(q+1))/(q−1))); at equality it is O((log k)^(-2/(q−1))). No claim is made that this distortion threshold is necessary. The previous dossier counterexample shows unrestricted distortion can prevent convergence.

## 6. Sharpness in k (not the constant)

For A=B, a polytope cut out by N supporting halfspaces with unit normals n_j has every direction u on the unit sphere within a spherical cap n_j·u≥1/(1+ε) when its Hausdorff error is ≤ε. Indeed apply the defining halfspaces to (1+ε')u outside the polytope for ε'>ε, and let ε' decrease to ε; finitely many normals suffice for the limit. Each such cap for 0<ε<1 has angular radius arccos(1/(1+ε))=O(sqrt ε) and spherical area O_q(ε^a) by polar integration. Covering the whole sphere requires N≥c_q ε^(-a). Thus one new supporting halfspace per step cannot improve the worst-case exponent 2/(q−1). For inner polytopes with N vertices in B, their support function is ≥1−ε in every unit direction, so the normalized nonzero vertices similarly cover the sphere by caps of angular radius arccos(1−ε). Again the exponent is optimal. This does not claim optimal dependence on r, κ, q, or geometry.

## 7. Original-problem mapping and priority

* M. Alshahrani, [arXiv:2605.14324v1](https://arxiv.org/abs/2605.14324v1), §2.4 Definition 5 and Theorem 6 give the standard H(r,A) condition and the general exponent 1/(q−1); §7(i) explicitly asks about all smooth strictly convex norms. The cap-volume proof gives exponent 2/(q−1) for the stated condition alone, including arbitrary nested sets and every fixed norm. It also gives a quantitative nonuniform-metric answer to the adaptive direction, but not sharp constants or optimal metric selection.
* Ararat–Ulus–Umer (2024), [DOI](https://doi.org/10.1137/23M1574580), general H-sequence bound and special Euclidean optimality.
* Kamenev, *A class of adaptive algorithms for approximating convex bodies by polyhedra*, Comput. Math. Math. Phys. 32 (1992), 114–127: public abstract states optimality for C² boundaries. Lotov et al., *Interactive Decision Maps* (2004), Chapter 8 is the framework cited by Alshahrani. Kamenev's 1999 nonsmooth inner-approximation and 2003 support/distance-evaluation results are relevant possible priority overlaps. Efremov (2015), [DOI](https://doi.org/10.1134/S0965542515110068), abstract calls Hausdorff methods optimal without specifying all assumptions.
* Alshahrani's November 2026 [JOTA paper](https://doi.org/10.1007/s10957-026-03147-3) establishes the uniformly conditioned adaptive SPD case; not new here.

Scoped search 2026-12-06 found explicit 2026 statements of the weaker general H-sequence bound and of the open arbitrary-norm question, but not a proof of (1). Some older full texts and the November journal full text were not obtained; exact historical priority remains unproved. Request independent reconstruction and targeted priority review. Count this as a companion/alternate stronger proof of the existing §7(i) candidate, not a second original solution.
