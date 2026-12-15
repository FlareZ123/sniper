# Actual221: complete sixteen-high exclusion by mixed-time coupling

**Current frontier:** the [weighted Gram theorem](fifteen-high-weighted-gram-agent10.md) excludes e11,H15,R0, leaving seven necessary triples. The proof below records the earlier eight-triple checkpoint.

Author-level exact companion theorem, independent mathematical review pending. This uses the named inherited plane cap and distinct-high-direction reduction and the [five-time/Gram theorem](five-time-modular-gram-agent10.md). It excludes the final H=16,T=56,e=12,R=0 case in the rank-four thirteen-line lane. No claim about the full original question, the all-planes-at-most-twelve lane, actual238, or higher-dimensional weighted C-functions.

## 1. Setup and a stronger centroid bound

There are T=56 transverse trajectories in F17^2, parameterized by homogeneous degree-one maps from the projective time line; exactly 17 of its 18 points are actual slices. At 16 high times the transverse positions lie in four parallel rows, with 16 distinct directions. The remaining low slice has at most five rows, and its direction is different from the high directions because R=0. By the preceding theorem, no projectivity matches five high directions (matching means the image of the time equals the row direction).

For any distinct points of the four-dimensional trajectory parameter space, their difference is a nonzero 2 by 2 matrix. If invertible, its image directions give a projectivity, hence the two parameter points agree under at most four high projection forms. If rank one, the difference vanishes at exactly one projective time and has constant direction at all others, so agreement occurs at at most two high times. This bound applies also to centroids, without assuming that their trajectories are disjoint.

Suppose a projectivity g matches four high directions and the low direction. It matches no other high. Group the transverse trajectories by their determinant quadratic Q(t)=det(g(t),x(t)). If two maps have the same Q, their difference is a constant multiple of g, as follows by putting g(t)=(1,t) and comparing coefficients (including infinity). Each class is described by a subset of F17 in its g-coordinate, and its translation shape is independent of time. At each of the 12 unmatched high times its shape embeds into a four-set by dividing the projection by the nonzero projection of g. These 12 projection forms span the full four-dimensional dual space: an annihilator would be a nonzero difference matrix agreeing at all 12, contrary to the preceding bound.

There is at most one class of size four, because its centroid projection at every unmatched high time is the mean of the same four-set, determining the centroid. If no size-three shape repeats, there are at most four size-three classes. Otherwise the three-set/AP4 translation argument in the [35-triple theorem](rank-four-thirteen-agent10.md) applies: when two distinct class centroids of equal shape are distinguished at a high time, the shape must be an AP3 and the allowed four-set an AP4. Only that AP3 shape can repeat, and there are at most two other (non-AP) size-three classes. The repeated AP3 centroid family takes at most two values at each of the 12 unmatched high forms.

In fact this family has at most three members. If it had four distinct members, each of the 12 forms would give at least two agreeing pairs among them. Each pair agrees at at most four high times, so equality holds in 12*2=6*4, forcing every partition to be 2+2 and each of the three pair matchings to occur exactly four times. Each pair difference must have rank two (rank one gives at most two matches). In each of the three matchings the two difference projectivities agree on the same four distinct times, hence are identical, and their matrices are proportional. Four distinct affine points cannot have parallel differences in all three pair matchings and give a 2+2 partition: if collinear, a linear form has either one or four values; if noncollinear, label three as 0,A,B with A,B independent. Parallelism of 0--A with B--C and 0--B with A--C forces C=A+B, while the third pairing would require A+B proportional to B-A, impossible in odd characteristic. Thus at most three repeated AP3 classes, at most five size-three classes total, and at most one size-four class.

If K is the number of determinant classes, T<=2K+7. Since T=56, K>=25.

## 2. Exhaustive mixed five-time lists

At the four matched high times Q takes at most four values, and at the matched low time at most five. Apply a projective time change and a fixed spatial basis change putting g(t)=(1,t) in homogeneous coordinates. The three unmarked anchors are normalized to 0,1,infinity; denote the fourth high time by h and the marked low time by l. These coordinate changes preserve directions, evaluation-list sizes and all homogeneous trajectory data; the single omitted projective time remains one of the 13 times outside the five anchors.

The marked five-subsets of PG(1,17) have 42840 elements. The [Python checker](../sims/MixedFiveGram10.py) floods their orbits using translation by 1, dilation by 3 (a generator of F17*) and inversion, giving 11 representatives (h,l):
```
(4,3),(3,4),(2,6),(6,4),(3,8),(4,6),(2,3),(3,2),(4,2),(5,2),(2,5).
```
For the three unmarked anchors choose four-sets A,B,C (padding lists is safe). Subtracting a common quadratic and multiplying by a common nonzero scalar normalize A under affine changes, B,C under translations. These operations lift to translation/scaling of the trajectory parameter space because the determinant map to quadratics is surjective. Thus every family lies in one of 11*140^2 normalized grids with
```
Q(t)=(1-t)a+t b+t(t-1)c, (a,b,c) in A x B x C.
```
The [C++ checker](../sims/MixedFiveGram10.cpp) exhausts all 11*215600 grids. A 64-bit mask represents the 64 quadratics. At h, choose any four fibers; at l, choose the five largest intersections with that mask. Sorting the h-fibers and using upper bounds on sums of their four sizes prunes only choices below 25. Exactly five grids permit at least 25 quadratics:
```
h l   A         B          C             max
2 3   0 1 3 4   0 1 2 3    0 1 8 9       25
3 2   0 1 2 3   0 5 6 11   0 3 6 9       25
4 2   0 1 2 3   0 1 5 10   0 4 8 12      25
4 2   0 1 2 3   0 2 7 12   0 4 8 12      26
4 2   0 1 2 3   0 5 9 10   0 4 8 12      25
```
For each grid the Python checker explicitly enumerates every four-fiber/five-fiber choice and deduplicates intersections of cardinality >=25. There are exactly 15 supports (14 of size25 and one of size26), and an actual Q set lies inside one of these. In the capacity test below keeping all 26 points if the actual set has only 25 is a safe upper relaxation.

## 3. Pair capacity for unmatched directions

Write Q=q0+q1*t+q2*t^2. In normalized coordinates any trajectory in its class has the unique form
```
x(t)=(lambda-q2*t, q0+(q1+lambda)*t).
```
At any unmatched finite high time a, normalize the row normal by its dot product with g(a), writing n_a=(1-u*a,u). The projected scalar of this trajectory is
```
lambda + F_(a,u)(Q),    F_(a,u)(Q)=u Q(a)-a q2.
```
Take two unmatched times a,b with respective parameters u,v. The allowed lambda values for each Q lie in the intersection of two translated four-sets. Their number is bounded by the number of pairs of elements in those sets with difference
```
D(Q)=F_(a,u)(Q)-F_(b,v)(Q)
    =(u-v)q0+(u*a-v*b)q1+(u*a*a-v*b*b-a+b)q2.
```
This linear functional is nonzero for distinct a,b: the first two coefficients vanishing forces u=v=0, leaving the nonzero third. For a support S let H(z)=# {Q in S : D(Q)=z}. The total number of trajectories is at most
```
C(H)=max_{A',B' four-sets} sum_{alpha in A', beta in B'} H(beta-alpha).
```
(The sign is immaterial under swapping A',B'.) Thus C(H)>=56 is necessary. It is invariant under nonzero scaling of D. The checker enumerates all 307 projective directions of D; the quick rejection 4*sum(top four histogram entries)<56 is safe since each difference occurs at most four times and there are 16 pairs. For each remaining histogram, enumerate the 140 translation representatives of A' (a simultaneous translation of A',B' leaves differences unchanged). For fixed A', the optimal B' consists of the four largest convolution entries. This computes the maximum exactly, without requiring the same pair of four-sets across different edges; hence it is an upper relaxation, not an unjustified consistency assumption.

## 4. Direction-time compatibility search and contradiction

There are 13 remaining finite projective times after normalization; exactly one is omitted. At each of the other 12 times a, the domain of u consists of all 17 normalized unmatched normals (1-u*a,u), excluding directions equal to the five already matched normals. All unmatched high normals must be distinct. For each time pair a,b retain (u,v) exactly when those normals are distinct and the preceding necessary pair capacity reaches 56. This gives a finite binary constraint problem. For each of the 15 supports and each of the 13 choices of omitted time, use exhaustive DFS: choose a remaining variable of smallest domain, try every value and intersect all other domains with its pair-compatibility sets. This rejects only impossible choices. Every actual direction assignment would be retained by every pair constraint and followed in one DFS path.

All 195 cases are impossible. The Python exact replay asserts zero feasible cases for each support. This proves that **no projectivity can match four high directions and the low direction in the final H16,T56 profile**.

Finally, the real centered one-hot Gram matrix of the 16 high coordinates has diagonal12, nonpositive off-diagonal entries m_ij-4 (where m_ij counts high agreements), and rank at most48. Its negative-edge connected components each have nullity at most one, so T=56 implies at least eight singular components, in particular at least eight components total. For two trajectories in different components their Gram entry is zero, so they agree at exactly four high times. Their difference must be rank two by Section 1. If they share a low row, that difference projectivity also matches the low direction, just excluded. Therefore each low row contains trajectories from at most one component. There are at most five low rows, so at most five components, contradiction.

The surviving necessary (e,H,R) triples from the preceding nine-triple table are now
```
(4,8,0),(4,9,0),(5,9,0),(7,15,2),(8,12,0),(10,14,0),(10,15,1),(11,15,0).
```
No sixteen-high or seventeen-high class remains within the inherited reduction. The earlier 106 local e12 blocking configurations need not be reclassified: the three-dimensional coupling excludes all their potential lifts uniformly.

## Reproduction and scope

From the dossier directory:
```sh
g++ -std=c++17 -O3 -march=native -fopenmp sims/MixedFiveGram10.cpp -o /tmp/mixedfive10
OMP_NUM_THREADS=4 /tmp/mixedfive10
python3 sims/MixedFiveGram10.py
```
The C++ census asserts the five grid records, and the Python census asserts all marked time orbits, all 15 supports, and infeasibility of every direction assignment. Local versions gave exactly these counts. This is a finite-field combinatorial proof with exact exhaustive sublemmas, not an end-to-end Lean formalization; independent review remains due. 
