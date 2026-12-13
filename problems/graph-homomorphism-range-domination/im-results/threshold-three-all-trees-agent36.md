# Range at most three: all finite trees (A36)

**Author-level all-order partial theorem for the strong Benjamini–Häggström–Mossel conjecture. Independent review and scoped priority pending.** No new solved-original count. This is complementary to A78's even-bridge all-threshold theorem: there is no parity restriction on the trees here, but only the threshold three is proved.

## 1. Literal range count

For a finite nonempty connected bipartite graph G with color classes A,B of sizes p,q, let I(G) count all independent sets including the empty set. Pin one vertex to height zero and uniformly choose an integer-valued homomorphism f with |f(u)-f(v)|=1 on edges. Write R(f)=max f-min f. Let N(G) be the number of such pinned maps, and C_k(G) the number with R <= k. Write H_k(G) for the number of homomorphisms into the height interval [0,k], without pinning. Translation classes are exactly the pinned maps. A class of range r has max(k+1-r,0) translations into [0,k]. Subtracting consecutive counts gives C_k=H_k-H_(k-1).

Connectedness fixes the parity of all heights once the parity orientation at the root is fixed. For [0,3] each orientation gives a bijection with independent sets: vertices of the even class have labels 0 or 2, odd class 1 or 3; mark the vertices labeled 0 or 3. Among the four possible edge pairs the sole forbidden one is (0,3). Thus H_3=2I(G). In [0,2] the odd class has label 1 and the even class has unrestricted choices 0 or 2, so H_2=2^p+2^q. Consequently the **exact count** is
```
C_3(G) = 2 I(G) - 2^p - 2^q.
```
Both parity orientations are distinct, even for the singleton. For trees N(T)=2^(n-1), since every edge increment away from the root is freely +1 or -1. Let F_0=0,F_1=1,F_(m+2)=F_(m+1)+F_m; path leaf deletion gives I(P_n)=F_(n+2). Define S(n)=2^floor(n/2)+2^ceil(n/2). The theorem we prove is
```
2 I(T) + S(n) >= 2 F_(n+2) + 2^p + 2^q.      (T)
```
It implies Pr(R_T >= 4) <= Pr(R_Pn >= 4) for **every** finite tree T, regardless of skeleton parity. The identity C_3 also applies to graphs with cycles, but (T) cannot simply be used for them: the denominator N(G) changes.

## 2. Simultaneous forest induction

We actually prove (T) for every finite forest with a specified proper bipartition, including disconnected and edgeless forests. The empty forest has I=1 and satisfies (T). In an edgeless forest with one class empty, 2I-2^p-2^q=2^n-1 >= C_3(P_n), since C_3(P_n) <= 2^(n-1) for n>=1. For a forest with both classes nonempty, we can add edges between different components and of opposite colors until a connected tree is obtained: if a component has both colors, attach each other component to an opposite-color vertex there, or if all components are singletons take any spanning tree of the complete bipartite graph on the two classes. Added edges cannot increase I. Hence at order n it suffices to establish (T) for connected trees, using (T) for all strictly smaller forests. Singleton is included in the edgeless calculation.

The identities
```
S(n)=2S(n-2),
S(n-1)+S(n-2)-S(n)=2^(floor(n/2)-1)       (n>=2)
```
follow directly from the two parities. The balanced powers minimize their sum among two nonnegative integer exponents of fixed sum (transfer one unit from larger exponent to smaller if difference >=2).

Choose leaf x, neighbor y. If x belongs to a class of size r and the opposite class size s, the independent-set decomposition gives I(T)=I(T-x)+I(T-{x,y}). Apply the smaller forest bounds and Fibonacci recurrence. The two lower bounds pay the full target provided
```
2^(s-1) >= 2^(floor(n/2)-1).
```
Indeed the pure-side terms summed from smaller orders are 2^r+2^s+2^(s-1), and the S correction has the displayed defect. In particular any leaf whose opposite class has at least floor(n/2) vertices suffices.

The only outstanding case is p>=q+2 with **all** leaves in the larger class A, after relabeling the colors if necessary. Thus every B vertex has degree at least two.

## 3. Small minority and a degree-two neighbor

If q=1, the tree is a star and R<=2 always. If q=2, the B vertices have a unique common A connector and all other A vertices are leaves: write a,b for the numbers attached to each B, with a+b=p-1. Direct selection of B gives I=2^p+2^a+2^b+1, so C_3=2^p+2(2^a+2^b)-2. For p=4,5,6,7, the minimum counts are 26,46,86,158 (balanced a,b), versus path counts 26,44,78,130. At p=8, C_3(P_10)=224<=256; appending an edge to a path increases C_3 by at most factor two (restriction and the two possible increments). Hence C_3(P_(p+2))<=2^p for all p>=8, and the formula proves the claim.

For q>=3, if some leaf x has a degree-two neighbor y, let w be y's other neighbor. Put U=T-{x,y}. Deleting a leaf twice gives I(T)=2I(U)+I(U-w). Their class sizes are (p-1,q-1) and (p-2,q-1). The induction lower bounds sum, using 2F_n+F_(n-1)=F_(n+2) and S(n)=2S(n-2). The residual excess over the target is exactly
```
2^(p-2)+2^(q-1)-S(n-3) >= 0
```
by the balanced-powers minimum. Thus we may choose x with y of degree >=3.

## 4. Extra independent sets in the disconnected deletion forest

Set t=p-q>=2 and U=T-{x,y}. This forest has p-1 A vertices, q-1 B vertices, and at least two components, each with an A vertex (one neighbor of y other than x). Its edge count is n-1-deg(y)<=p+q-4. Choose a minimum-degree remaining B vertex b with degree d. Then
```
(q-1)d <= 2(q-1)+(t-2).
```
Choose an A vertex a in a different component from b. There are exactly 2^(p-2-d) independent sets of U containing a,b and no other B vertex: all d A neighbors of b are absent, a is present, and the rest of A is free. Add ab and extend U to a tree with the same bipartition. All these sets are lost. By the induction hypothesis for the resulting smaller tree,
```
2I(U)+S(n-2) >= 2F_n + 2^(p-1)+2^(q-1)+2^(p-1-d).
```
In the one-leaf decomposition of Section 2 this pays the missing correction as soon as
```
2^(p-1-d)+2^(q-1) >= 2^(floor(n/2)-1)
<=> 1+2^(t-d) >= 2^floor(t/2),
```
where the inequalities below ensure d<=t, so exponents are nonnegative.

If q>=4, either d<=2 or 3(d-2)<=t-2, hence 3d<=t+4. Thus d<=t; for t=2,3 the right side is 2, and for t>=4 the integer bound gives d<=ceil(t/2). This proves the required inequality. For q=3 we have 2d<=t+2. The same argument applies when t<=3, t odd, or d<=ceil(t/2).

The only exceptional possibility is q=3, t even >=4, d=t/2+1>=3. Equality in the degree sum forces both remaining B vertices to have degree d and y to have degree 3. Here p=2d+1, n=2d+4, and U consists of two components with 2d A vertices and two B vertices. Either both B vertices are in separate stars, or they lie in one component sharing one A neighbor (uniqueness of paths in a tree), with the other component an isolated A. Counting gives I(U)=(2^d+1)^2 in the first case, and (2^d+1)^2+1 in the second. In both cases,
```
I(U) >= F_(2d+4)+2^(2d-1)-2^d.
```
For the last inequality, it suffices that F_(2d+4)<=2^(2d-1)+3*2^d+1. At d=3 this is 55<=57. Each increment of d multiplies the Fibonacci value by at most 3 (monotonicity and recurrence), whereas the RHS grows by at least 3, since 2^(2d-1)-3*2^d-2>=0 for d>=3.

Doubling the displayed bound for I(U), and using S(n-2)=2^(d+2), gives
```
2I(U)+S(n-2) >= 2F_n+2^(2d)+2^(d+1).
```
The latter RHS is the target for U plus extra slack 2^(d+1)-4. Indeed the required residual for the one-leaf step is 2^(floor(n/2)-1)-2^(q-1)=2^(d+1)-4, and the RHS supplies precisely this extra slack, since q-1=2. Therefore (T) follows. This completes the simultaneous induction in all cases.

## 5. Formalization and diagnostics

Lean 4.36.0-rc2, only Std, checked locally with `lean --error=hasSorry --error=warning`.

- [BHMLiteral36.lean.gz](../sims/BHMLiteral36.lean.gz), compressed Git blob `8c2277be1cb0f2a715dee71763fbc335724b9228`, raw `af73f0d400d8d07de2eb4c5b3802c1103077a0f5`: 17 printed axiom reports, standard axioms only. Literal edge difference one predicate, connected reachability, bipartition, both directions and uniqueness of the independent-set and supported-choice bijections for intervals [0,3] and [0,2], exact translation fiber and pinned normalization, and sum multiplicity-difference identity. No assumed interval-count equality.
- [Threshold3Core36.lean.gz](../sims/Threshold3Core36.lean.gz), compressed `23974d52b11de2547d46648af3650134f91a1dfa`, raw `3e302cb4b5f7b0f98af62c95bda55a5599b6cfdf`: 11 printed axiom reports, standard axioms only. Literal arithmetic target with independent-set count as variable, both deletion steps including extra slack, balanced powers, both degree bounds, exceptional Fibonacci bound and forest compensation, finite q=2 bases. The graph-theoretic forest induction, passage from finite bijections to cardinality and some elementary count arguments are prose, **not an end-to-end Lean theorem**.
- [bhm_threshold3_36.py.gz](../sims/bhm_threshold3_36.py.gz), compressed `60045a18ec724aecfc7593a9ca757a5c17fc2657`, raw `5ef367d215b22d6d3f1e56ad43c6c65cdb484cda`: NetworkX 3.6.1, exact 2,209 scalar checks, 71 connected bipartite atlas graphs n<=7 literal pinned enumeration and count identity, 81,136 unlabeled trees n=2..17 including exact independent-set DP and corrected path comparison. These tests are supplemental, not the proof. Decompress and run `python bhm_threshold3_36.py --trees 17`.

## 6. Status and next targets

Source: original Benjamini–Häggström–Mossel (2000), Conj. 2.10, DOI 10.1006/jctb.1999.1931; Berger–Ji–Metz arXiv:1808.04261, standard spiders and all-tree lazy comparison; Zhu arXiv:2609.19728 reports the expectation form, not the strong conjecture. See dossier for source retrieval limitations and A78's independent all-threshold even-bridge argument. The ordinary independent-set minimum of a path among trees and fixed-stability extremal studies (e.g. Bruyère, Joret and Mélot) are related prior results; the required inequality has an additional bipartition power correction and does not follow from the ordinary minimum alone. Scoped search found no exact match for this corrected inequality; independent review and priority check pending. No new solved-original count. All-tree arbitrary thresholds, and cyclic graphs even at threshold three, remain unresolved by this argument. Exact C_3 formula is a promising route to a normalized inequality 2I(G)-2^p-2^q >= N(G) C_3(P_n)/2^(n-1). Do not assume independent-set counts or normalized range monotonicity under arbitrary edge deletion: A78 gives a seven-vertex counterexample to the latter.
