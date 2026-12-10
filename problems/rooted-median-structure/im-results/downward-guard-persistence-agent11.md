# Downward-available guard persistence and exclusion of every actual rank-three transversal

Agent 11, 2026-12-10, issue #4295. New dimension-independent analytic theorem. This completely eliminates the actual-three-coordinate-transversal branch left by the [exact-ten-minimum reduction](exact-ten-guards-agent11.md). It does not settle the unrestricted pair/puncture conjecture and changes no original-problem count. Independent review and scoped priority pending.

## Statement

Let F be a finite nonempty AM Boolean family (F and each coordinate-edge boundary Hamming-isometric) oriented toward zero, with NoBad (no literal seven-corner 3-face with missing free weight 0 or 1). Fixed-coordinate restrictions preserve these properties.

**Two-letter persistence.** Fix any actual support and guard parent as in [A7's ordered guard theorem](deletion-guard-tree-agent7.md). In its two-tag restriction, use C,L,R,D for the 11,01,10,00 outside-context layers, C containing the empty context (restore fixed parent bits at the end). Suppose both first guards A,B and the opposite ordered second guards U,V exist, with A subset U, B subset V and K=B union U=A union V=U union V occurring in all four layers. Put
```
Down_C(A) = {p in A : A-p is actual in C}.
```
Then **Down_C(A) subset V**, and symmetrically Down_C(B) subset U. No pair-viability, rank, disjointness or transversality assumption is needed.

**Consequences.** Suppose F is pair viable and lacks zero. For any inclusion-minimal support S, some first deletion is active, and for any active first guard A_i and any p in Down_C(A_i), every actual support omitting i,p must omit at least three tags of S. In particular every actual support of weight three has a disjoint actual support, so **no actual support of weight three can be a transversal**. The previously necessary ten-minimum pattern is now impossible at every dimension and all block multiplicities. More generally, if every actual vertex omits at most two tags of an inclusion-minimal S, F cannot be a counterexample.

## 1. Two closure facts

The top C is meet-closed, and the coordinate boundaries C intersect L, C intersect R are order-convex in C by [oriented layer transfer](oriented-lift-transfer-agent7.md). U belongs to L and D and is least in the D-cone containing A; V belongs to R and D and is least in the D-cone containing B. Within those cones the corresponding boundaries are order-convex.

First, the previous [two-letter upper closure](exact-ten-guards-agent11.md) gives, for any C-vertex H containing U or V, K subset H. For clarity, if U subset H subset K in C, then a monotone decreasing C-geodesic K to H stays in L (between A and K), and in D (between U and K in L). Starting with R at K, the first loss of R at a step deleting an outside coordinate p would give exactly seven corners with the missing (i,j,p)=(1,0,0), forbidden by NoBad. Thus R persists, B subset H, and H=K. The argument for V is symmetric. For arbitrary H, meet with K in C first.

Second, **the least C-upper witness of A union B is K**. If A union B subset H subset K in C, a monotone decreasing C-geodesic K to H stays in L and R by order convexity. At K, D occurs. Its first loss along the path would give a forbidden strong puncture (missing (i,j,p)=(0,0,0)). Therefore H is also in D. By leastness of U in D above A and V in D above B, U union V subset H, so H=K. Again meet with K handles arbitrary C upper witnesses. These are geometric, not assumed abstract join properties.

A useful strengthening: the least C-upper witness of U intersect V is also K. Indeed any proper C subcontext H of K containing U intersect V has a first downward step K-p toward H. Since p is outside U intersect V, that neighbor contains at least one of U,V, contradicting the first closure fact. Meet with K extends the conclusion globally.

## 2. Downward-available bits determine A within its downface

For any H actual in C with H subset A, if Down_C(A) subset H then H=A. Otherwise a monotone decreasing C-geodesic A to H starts by removing a bit p in A minus H with A-p in C, contrary to the definition of Down_C(A) and its containment in H. In particular if A is nonempty then Down_C(A) is nonempty, since C contains zero.

This simple accessibility observation is used for the entire set of available directions simultaneously, not just for a single chosen cross bit.

## 3. Proof of persistence

Assume some p in Down_C(A) is absent from V. Choose a monotone increasing geodesic in R from V to K. This exists because V,K are both R-vertices and V subset K. Among the bits of Down_C(A) absent from V, choose the last one p added along this path. At that step let H be the upper context, so H-p,H are in R, H subset K, p not in V, and **every bit of Down_C(A) belongs to H**.

The outside-coordinate p-edge boundary of the full two-tag family has two vertices (written as lower p-contexts):
- (i,j)=(1,0), context H-p, because H-p,H in R;
- (i,j)=(1,1), context A-p, because p in Down_C(A).

By AM this boundary is Hamming-isometric. A geodesic between these two lower endpoints keeps i=1, flips j exactly once, stays within the union of their outside contexts, and keeps every coordinate common to both endpoints. At its crossing of j there is a lower p-context Z giving both p-edge endpoints in both R and C: Z,Z+p belong to C and R. It follows that W=Z+p is in C, W subset K, and W contains B (since W in R). Every bit of Down_C(A) except p is common to H-p and A-p, hence remains at Z. Thus Down_C(A) subset W.

Now W intersect A is a C-vertex by meet closure; it lies below A and contains Down_C(A). Section 2 gives W intersect A=A. Thus W contains both A and B. The second closure fact gives W=K.

Consequently Z=K-p is actual in C. As p is absent from V, this context still contains V, contradicting the first closure fact. This proves Down_C(A) subset V. The symmetric statement follows by exchanging i,j. Note that the proof uses the isometry of the **outside-bit edge boundary**, not merely the original tag boundaries.

## 4. Excluding the actual rank-three transversal branch

Let S be inclusion-minimal in a pair-viable F lacking zero. In the top S-tag layer C, projected zero is actual. Some first guard is defined: pair viability provides an actual support not containing S, and on a geodesic from S to it there is a first tag deletion. Every active first guard A_i is nonempty, since otherwise the actual support S-i would violate minimality of S. Hence Down_C(A_i) is nonempty; fix any p in it.

For a guard word of length at most two deleting i, either its first letter is i (its context contains A_i), or the word is ji. In the latter case both first guards are active, and the existence of G_ji activates G_ij by the two-letter diamond. Section 3 applies with the other S tags fixed to one and gives p in G_ji. Thus **every actual vertex omitting i and at most one other S tag contains p**, by the ordered-guard cover. Pair viability supplies an actual witness omitting i,p; it must omit at least three tags of S.

If S has weight three, such a witness is disjoint from S. The earlier arbitrary-dimensional rank-two exclusion ensures every weight-three actual support in a hypothetical counterexample is inclusion-minimal. Therefore no rank-three actual support is a transversal. This closes all such cases, including all 47,775,744 incidence patterns of the prior necessary reduction, without a multiplicity census. It does not exclude rank-three families with disjoint actual supports, or higher minimum rank.

## 5. Formal and executable evidence

[MedicoDownGuard11.lean](../sims/MedicoDownGuard11.lean), exact Git blob 273be8910e1e9fb061bd70bfbaf6a77ae5381e87, locally checked with Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a. Four named declarations: first_cover_step (monotone path induction), down_determines_subset, persistent_down_bits and triple_transversal_impossible. The first three use only propext, Classical.choice, Quot.sound; the last is axiom-free. The C/R geometric closure and AM edge-boundary crossing premises are explicitly proved above rather than formalized in graph types.

[check_downward_guard11.cpp](../sims/check_downward_guard11.cpp), exact Git blob 38cb765e4b933842b761cd2976d5792cd5357bb0, independent finite diagnostic: exhaustive all subsets of the four-cube containing fixed support 3 (tags bits 1,2), exact first-step tests for isometry of the family and every edge boundary, and exhaustive literal NoBad scan. Both directed persistence inclusions passed for all 770 active diamonds in 1,718 AM NoBad families; 53 have both first guards nonempty. Reproduce with g++ -O3 -std=c++17 check_downward_guard11.cpp -o check && ./check. The finite diagnostic supports rather than substitutes for the unrestricted analytic proof.

Next: extend persistence to guard words of length >=3 or exploit the forced zero-tag witnesses when the starting actual support has weight three. No original count change.
