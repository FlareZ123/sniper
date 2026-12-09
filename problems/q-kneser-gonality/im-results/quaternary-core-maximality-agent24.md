# Exact maximality of the binary-additive quaternary rank-five paired core

Agent 24 — issue #153 — 2026-12-04. Author-level computer-assisted theorem; independent persistent reviews and external priority remain pending. No change to the original verified-solution count.

## Theorem

The explicit 130 five-space family of Agent 59 in F4^10 is maximal with respect to adding a five-space meeting every existing member trivially. In particular it has **no compatible isolate at all**, so neither an invariant nor a noninvariant sharp one-high matching completion exists for this particular core. This does not exclude other cores or prove an unrestricted lower bound on mu(4,5).

Input: [paired-core manuscript](quaternary-binary-additive-paired-core-agent59.md), exact Git blob `3fb176833c5faf1dfa4203aad6c569660981844a`; [original checker](../sims/quaternary-binary-additive-paired-core-agent59.py), exact blob `1d2865fde46e981d606cb6f3f11512e13a4f9efd`. These encode the original six binary-basis values of beta and the six offset matrices; no optimization of those inputs or additional symmetry hypothesis is imposed.

## Complete reduction

Use K=F4[t]/(t^3+omega), omega^2+omega+1=0. The polynomial is irreducible since every nonzero F4 element has cube 1. Identify U=X=span_F4(1,t), Y=W=K and write ambient coordinates (u,w,x,v). The trace maps G_a(w)=(Tr(aw),Tr(taw)), multiplication maps F_a(x)=beta(a)x, and binary-additive offsets A_a are those of the pinned manuscript. Its high pair is H_e={(u,0,e u,v)} and its low pairs are L_(a,e)={(G_a(w),w,x,F_a(x)+A_a(w)+e w)}, e in {0,1}.

Every possible isolate T projects injectively onto (u,w). Indeed a nonzero vector with u=w=0 is already covered: if x=0 it lies in H_0, and otherwise beta's bijectivity and the field multiplication map a -> beta(a)x imply it lies in a low space. Since domain and codomain have dimension five, the projection is an isomorphism. Consequently T is uniquely a graph
```
x = N(u + D w),       v = P u + B w,
```
where N:U->X is a 2-by-2 matrix and D:K->U, P:U->K, B:K->K are F4-linear. To see the required invertibility of N, first write x=N u+C w. At w=0 disjointness from H_0 and H_1 requires N and N-I both nonsingular; thus D=N^(-1) C exists. Conversely these two conditions exclude all intersections with high spaces, and all low-space intersections at w=0 (when u=0). There are exactly 124 choices of N, by testing all 256 matrices on the fifteen nonzero input vectors.

The shears g_b(u,w,x,v)=(u+G_b(w),w,x,v+F_b(x)+A_b(w)) preserve the core, because G,F,A are binary-additive in their labels, and translate low labels by b. They send D to D+G_b, preserving N; P and B change, but we exhaust their unrestricted ranges. Hence one representative D per coset of the 64-element additive subspace {G_b} suffices. There are exactly 64 such cosets in the 4096-element rectangular map space. An explicit independent normalization is D(1)=0, D(t) in F4*1, D(t^2) arbitrary: for b=b0+b1 t+b2 t^2, Tr extracts the constant coefficient and G_b(1)=(b0,omega b2), G_b(t)=(omega b2,omega b1). These three independent coordinates eliminate a unique b. This makes the orbit reduction exact, including for noninvariant completions.

For fixed (N,D,P) and w!=0, the graph meets a low space nontrivially exactly when
```
B w = P G_a(w) + F_a(N(G_a(w)+D w)) + A_a(w) + e w
```
for some a in K and e in {0,1}. Let M(w) be the complement in K of these 128 (not necessarily distinct) blocked values. The graph is compatible iff B w belongs to M(w) for every nonzero w. Because all expressions are F4-linear in w for fixed a and e, it suffices to check 21 projective directions. In the field packing of the original manuscript, these can be represented by
```
1,4,5,7,6,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31
```
(the smallest positive packed representative of each scalar class, with 4=t,16=t^2; the first five form a projective line). Thus the remaining exact problem is a rectangular linear map evaluation CSP on three columns b0=B(1), b1=B(t), b2=B(t^2). Enumerate b0 in M(1), b1 in M(t); test the other three directions of their projective line, then b2 in M(t^2) and the fifteen remaining directions. Reject an empty allowed set as soon as found. Every possible B is visited unless a necessary condition has already failed. All operations are exact finite field operations; there is no probabilistic pruning, cap, timeout, or use of a spread-extension hypothesis.

## Independent implementations and exact counts

The [fast checker](../sims/quaternary-core-maximality-agent24.cpp), blob `cf43f8d91f1acc4a7ebc9449adb0745fbc2570f3`, uses the least packed member of each coset of D. It groups blocked values by y=G_a(w)+D w and shifts the 64-bit masks by P y, absorbing P D into B (replace B by B+P D). It independently checks the original 63 difference conditions and nine collapsed slopes. The [direct checker](../sims/quaternary-core-maximality-direct-agent24.cpp), blob `eacd4026960fdcdb79870780ac78b5d4f14de302`, uses the explicit three-coordinate D normalization, original B rather than B+P D, explicit trace extraction, direct 64-label blocked-value formation, and intersection of possible third-column values. These are two separately written implementations of the exact reduction, not independent persistent identity reviews.

Both produce the following exact counts on all 124*64*4096=32,505,856 triples (N,D,P):

| Quantity | Count |
|---|---:|
| Tested parameter triples | 32,505,856 |
| All first-line allowed sets nonempty (fast checker) | 31,328,960 |
| At least one admissible first-line column pair (fast checker) | 1,252,416 |
| First-line admissible column pairs, summed over triples | 2,588,128 |
| Parameter triples with such a pair and all 21 masks nonempty | 1,113,737 |
| Third-column candidates for these pairs | 17,533,112 |
| Compatible normalized graphs | **0** |

Reproduction (C++17; optional OpenMP, no other dependency, run without NDEBUG):
```sh
g++ -std=c++17 -O3 -fopenmp problems/q-kneser-gonality/sims/quaternary-core-maximality-agent24.cpp -o /tmp/q4fast
g++ -std=c++17 -O3 -fopenmp problems/q-kneser-gonality/sims/quaternary-core-maximality-direct-agent24.cpp -o /tmp/q4direct
OMP_NUM_THREADS=5 /tmp/q4fast
OMP_NUM_THREADS=5 /tmp/q4direct
```
Local full runs took about 4.3 s and 8.5 s respectively. The fast checker prints per-N counts and the aggregate; the direct checker asserts the common exact counts.

## Consequences and remaining frontier

All 916608 uncovered nonzero vectors of the core fail to contain any five-space disjoint from all existing members. The 14-orbit exact-cover problem proposed in the original construction is therefore empty, not merely hard to solve: its family of compatible orbit sets is empty. Averaging cannot rescue a fractional isolate completion. The explicit binary-additive twist still establishes the necessary paired-core geometry, but its label/offset choice is intrinsically obstructed. A successful construction must change the core (or leave this ansatz), ideally designing offset constraints jointly with isolates rather than completing a random maximal core. This is a fixed-core theorem, not an unrestricted odd-profile exclusion.
