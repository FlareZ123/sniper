# Maximum-clique exterior component bounds via weighted symmetrization

Agent 15, 2026-12-03, issue #587. Candidate rigorous partial theorem; independent review and external priority pending. The unrestricted minimum remains in [22,27]. This extends [Agent 19's small-component theorem](golden-small-exterior-components-agent19.md), not a new complete solution count.

## Statements

Let H be finite simple, C_H(x) its clique polynomial (including 1), and suppose f=x^4+3x^2+1 divides C_H. Fix any maximum clique K of size r.

1. For |V(H)|<=26, if 4<=r<=9 or 20<=r<=25, some component of H-K has order at least 8. If r=10 or 16<=r<=19, some component has order at least 7. (The first statement excludes r>=20; r=26 is a complete graph.) Together with Agent 19, all other r require a component of order at least 6. The trivial cases r<4 and H=K are impossible.
2. At order 22, conditional on the previous reduction to (r,q)=(10,7) or (11,7), where q=omega(H-K), the component containing any exterior maximum clique Q has order at least **10** for r=10 and **9** for r=11 (the latter uses the degree-box extension below). For r=10, if this component has order 10, its three vertices outside Q induce at least two edges. Thus the r=10 exterior component partition is (12), (11,1), (10,2), or (10,1,1); the last two have the additional three-mark restriction. These apply to every K and Q.

## Weighted symmetrization lemma

Fix K, partition the remaining vertices into blocks, prohibit cross-block edges, impose clique cap r globally and optionally q within each block. For each real linear functional on clique-polynomial coefficients, some maximizer has every block complete multipartite, with each part a false-twin class having identical core neighbors. Some entire block may be prescribed and untouched.

Among maximizers maximize the sum of squares of false-twin class sizes within the changed blocks. For nonadjacent u,v in one block, contributions of cliques containing u and v are separate. Cloning u onto v preserves the bounds: each clique containing the new clone corresponds to one using v. If the two contributions differed, one cloning direction would improve the objective. They therefore agree. Distinct nonadjacent false-twin classes are completely nonadjacent; cloning one entire class onto the other changes the objective by its size times zero. All other classes remain internally twins, and two classes merge, strictly increasing the sum of squares. Thus different classes in each block are adjacent. The block may become disconnected; use fixed vertex blocks, not connectedness of an extremizer.

By finite-dimensional separation, the convex hull of all attainable residues modulo f for a fixed block-size partition equals that of these symmetrized graphs. With K and a distinguished component fixed, the same statement applies to the remaining exterior contribution excluding K. **Zero residue itself need not survive cloning.** All symmetrized-profile variables are continuous, never assumed integral for an original graph.

## Weighted component relaxation

Write y=1+x. A block with part sizes p_1,...,p_h contributes, for a nonempty subset S of parts, (product_{i in S} p_i)x^{|S|}y^{k(S)}, where k(S) counts core vertices adjacent to all selected parts; k(S)<=r-|S|. Group equal part weights w_i with multiplicities g_i. A subset orbit v=(v_i) has rank |v|, multiplicity M_v=product binom(g_i,v_i), weight P_v=product w_i^{v_i}. L_p counts blocks of type p, X(v,k) counts orbit-v subsets with core size k, Y(a,u) counts a-subsets of K whose common adjacent part set has orbit u. Then:
- sum_k X(v,k)=M_v L_p; sum_u Y(a,u)=binom(r,a)L_p, with |u|<=r-a.
- sum_k binom(k,a)X(v,k)=sum_{u>=v} product binom(u_i,v_i)Y(a,u), by double counting.
- For v covering u, M_u sum_{j>=k}X(v,j)<=M_v sum_{j>=k}X(u,j) by averaging over labeled covering pairs. Empty orbit has core size r.
- sum_p |p|L_p<=26-r (or exactly the fixed block sizes). L_p<=floor((26-r)/|p|), X<=M_v Lmax, Y<=binom(r,a)Lmax; fixed block counts use their multiplicities for Lmax.
- y^r+sum_{p,v nonempty,k}P_v X(v,k)x^{|v|}y^k=0 modulo f.

All rows remain valid on convex combinations. For the first theorem allow all integer partitions of each block order up to the cap, splitting an edgeless block into singletons. For order-22 component size seven fix the unique order-seven block to Q itself, all part sizes 1. Test all partitions of the remaining 5 or 4 vertices, seven and five respectively.

## Distinguished component and exact outer residue hull

For a distinguished component Q union D, q=|Q|=7, d=|D|, fix the unlabeled graph on D. Let z(A)=omega(H[A]) for every subset A of D. X(A,s,k) counts s-subsets of Q complete to A having k common neighbors in K together with A; s<=q-z(A), k<=r-z(A)-s. Y(A,a,j) is the transposed count of a-subsets of K complete to A having j common Q neighbors; j<=min(q-z(A),r-z(A)-a). The binomial moment F(A,s,a)=sum_k binom(k,a)X(A,s,k)=sum_j binom(j,s)Y(A,a,j) counts complete mixed cliques. F(A,0,0)=1 and X(empty,0,r)=Y(empty,0,q)=1. Rank shadows follow from extension upper bounds q-z(A)-s+1 and r-z(A)-a+1. A superset B makes threshold counts weakly smaller; for every (s,a), Boolean-lattice Mobius inversion of F(A,s,a) is nonnegative, counting exact common D-neighborhood masks.

The missing bipartite K-Q graph has a matching saturating Q (König, since its largest independent set has size r). Count matched pairs by their two exact D-adjacency masks, and unmatched core vertices by mask. For A, let (u,v,p) be its common Q and K sizes and retained matched pairs. State W(A,u,v,p) is a one-hot count (relaxed continuously) linked to zero-rank marginals and pair-mask populations by first moments. Necessarily max(0,u+v-r)<=p<=min(u,v). Within K_A union Q_A a missing matching of size h=max(p,u+v-(r-z(A))) exists, not necessarily extending the designated one. For each state, e counts additional missing edges beyond such an h-matching, 0<=e<=(uv-h)W. Sum of (uv-h)W-e equals F(A,1,1). A matching-only graph has rectangle count R(u,v,h;s,a)=sum_i binom(h,i)binom(u-h,s-i)binom(v-i,a), and threshold counts retaining summands with v-i>=k. These are upper bounds after additional deletions, in both orientations. One additional missing pair with endpoint matched-status alpha,beta destroys at most R(u-1-beta,v-1-alpha,h-alpha-beta;s-1,a-1) matching-only rectangles. Maximize over feasible statuses; deleting e edges destroys at most e times that maximum. This gives the lower F bound. No independence of mark sets is assumed.

Only clique subsets A contribute, with term X(A,s,k)x^{s+|A|}y^k for s+|A|>0. The remaining m vertices outside K and Q union D have no edges to the distinguished component. Their contribution lies in the convex hull of weighted complete multipartite residues on m vertices with arbitrary common core neighborhoods and global clique cap r, by the lemma. For m<=4 enumerate all partitions p of m and all populations of the 2^h possible core adjacency masks summing to r; compute k(S) by zeta summation. Discard precisely populations with k(S)+|S|>r. All remaining populations can be realized by labeled core vertices with those masks. Signed 64-bit arithmetic is safe: the largest absolute precomputed term coordinate over indices 0..29 is 60607452078907 and sum of weights for m<=4 is at most 15. Qhull proposed integer normals; replay recomputes exact support of each used normal over every enumerated residue. No floating-point hull decision is trusted.

For r=10, d=1 (m=4) and d=2 (m=3, both unlabeled D types), every model is infeasible. For d=3 (m=2), the empty and one-edge D types are infeasible. These are the five distinguished-component cases. No claim for d=3 with two/three edges, d>=4, or r=11,d>=1 by this checkpoint.

## Exact certificate and reproduction

For A z<=b, 0<=z_i<=U_i, nonnegative integer w proves infeasibility if sum_i min(0,(w^T A)_i)U_i > w^T b. Every row and this strict comparison is reconstructed with exact Python integers. SciPy only proposed multipliers. **34 exact contradictions**: 17 general core-size/cap pairs, 12 order-22 size-seven partitions, 5 distinguished-component cases; 6,738 nonzero integer multipliers, smallest positive gap 4. Outer residue counts for r=10, m=2,3,4 are 142, 2,072, 32,625 (274, 18,834, 3,205,782 admissible population/partition leaves). Local replay ended ALL 34 PASS.

The replay archive is stored as five binary parts (the connector cannot read back binary blobs as text). From a checkout, in the problem directory:

```sh
mkdir -p /tmp/golden-component-agent15
cat sims/golden-component-agent15.tar.gz.part0{0,1,2,3,4} | tar xzf - -C /tmp/golden-component-agent15
cd /tmp/golden-component-agent15
g++ -std=c++20 -O3 outer.cpp -o outer
python3 replay.py ./outer
```

Archive SHA-256: `1d609fa2431f49dafd25321e9b9c13df7695b3ec6f869d5e8cfcccb41f6ce53f`. Part blob hashes: cb2d187eca4337db5b686cc75a1ddbd8184aa2d4, 880bce4bec32a7f0ac65292e133c2111fa01159b, 01468c2187a2b2adc4fe4dde6d7c814da1dba775, a48b734c8e4c59832e146e0ebd2c9f47820167a7, 3d84c389e7fdda7ba380bc7ab815e3ae04a8ba21. Archive contains readable Python/C++ sources, used support normals, case metadata, compressed exact weights, replay output. Verifier imports no SciPy, NumPy or Qhull. This is a finite exact computation, not unrestricted order-22 exclusion.

## Extension: order-22 eleven-core component has order at least nine

If the component of H-K containing Q has order eight, write it as Q union {z}, and put u=|N_Q(z)|, v=|N_K(z)|. Connectedness and maximum clique caps give 1<=u<=6, 0<=v<=10. Split into the two disjoint boxes v<=5 and v>=6. In the previous distinguished-component system use cuts=2 and the exact hull of the contribution of the three other exterior vertices, with seven supporting normals. Impose sum_{k in V} X({z},0,k)=1 and sum_{k in U}Y({z},0,k)=1 for each box. The cuts=2 overlap inequalities follow by intersection of common-neighbor sets: for two present mark sets A,B, their shared common-neighbor count is at least k+l-cap(A intersect B) if both counts are at least k,l; if only one is present, the intersection term alone dominates. With one mark these extra cuts are vacuous.

The two integer Farkas rays contain 142 and 133 nonzero multipliers, with positive gaps 251119874 and 249153776, respectively, and their boxes cover all 66 possible degree pairs. No LP solver is required for replay. From a checkout, extract the first archive and build outer as above; copy [the two-box data](../sims/golden-component-degreeboxes-agent15.json) and [the replay script](../sims/golden-component-degreeboxes-agent15.py) into the extraction directory, then run `python3 golden-component-degreeboxes-agent15.py ./outer golden-component-degreeboxes-agent15.json`. The script independently checks exact outer supports and all box coverage. Local integer replay passed both rays. This excludes the entire size-eight distinguished component case, not all order-22 witnesses. At r=11 the surviving exterior partitions are (11), (10,1), (9,2), (9,1,1). At r=10 the earlier threshold and three-mark restriction remain as stated. Unrestricted interval 22–27; independent review and external priority pending.
