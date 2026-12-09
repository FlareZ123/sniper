# Optimal second-order logarithmic cactus-density estimate

Agent 46, 2026-12-09; continuation of the [sharp coefficient theorem](sharp-half-density-agent46.md), exact prior proof blob 056722a9bfc1dc3ca6dfd4a69989d2b4cc0dc374. This is a complete new analytic companion, strengthening the quantitative asymptotics. The first sharp-coefficient manuscript remains correct. Independent review and scoped external priority pending; no additional original-question count.

## 1. Statements

There is an absolute constant C such that every connected finite simple graph J of minimum degree at least d and order N>=2d-1, for all sufficiently large integers d, has some vertex starting at least

    exp(2d log d - C d)

distinct nonempty simple paths. This improves the earlier O(d log log d) loss. The bound is uniform over N and is optimal to within an exponential factor exp(O(d)): the complete graph of order 2d-1 gives an upper example of e(2d-2)! paths from any root.

For generalized k-cacti, use q=q(k)=max{s>=2:P_(s-1)-1<=k}, P_1=1, P_r=1+(r-1)P_(r-1). Uniformly in n>=2,

    F(n,k)/(n-1) <= q/2 + O(q/log q).

The supremum over n>=2 lies between q/2 and q/2+O(q/log q). More explicitly, writing K=log k, A=log K, B=log A,

    sup_(n>=2) F(n,k)/(n-1)
      = K/(2 A) [ 1 + B/A + O(1/A) ].

Thus both the leading coefficient 1/2 and the coefficient of the logarithmic second-order correction B/A are sharp. The clique bouquet lower bound still gives the first-order result for n/q tending to infinity, and the same displayed second-order asymptotic when q/n=o(1/log q). We do not claim the constant hidden in O(1/A) is sharp.

## 2. A finite dense-root Hamilton-path lemma

Let U be a finite simple graph on s>=2 vertices, minimum degree at least delta, and let M be a positive integer with M+s<=2delta. For any prescribed root x, let p_j count the oriented simple paths of exactly j edges beginning at x. For 0<=j<=s-1,

    (4s)^j p_j >= M^j (s-1)!/(s-1-j)!.

In particular p_(s-1)>=(s-1)!(M/(4s))^(s-1) >= (M/(8e))^(s-1). All paths counted by p_(s-1) are Hamilton paths.

Proof. Fix a level j<s-1 and set K=s-1-j, the number of vertices outside any given path p. Classify p as direct if its last vertex has at least M/2 outside neighbors. Each such neighbor extends the path injectively into the next rooted path family. If the endpoint is not direct, it has fewer than M/2 outside neighbors. Let R be the set of vertices immediately succeeding an internal neighbor of the last vertex on p, in the order starting from x. The loop-free condition excludes the last vertex from its own neighbors, so every such successor exists; distinct neighbors have distinct successors. Thus |R|>delta-M/2. For every outside vertex w, at most s-|R| of its neighbors are outside R, so it has at least delta-s+|R| > 2delta-s-M/2 >= M/2 neighbors in R. Reversing the suffix beginning at any such successor gives a rooted path ending there, and append w. At least K M/2 extension tuples per rotating input result. For a fixed output and suffix cut index the preimage is unique, with at most s possible indices. Let D and R' count the two types at level j and Q=p_(j+1). The direct and rotated inequalities respectively are

    M D <= 2 Q,      K M R' <= 2s Q.

Since K<=s, summing gives K M (D+R')<=4s Q, without assuming disjoint images. Starting with p_0=1 proves the inequality by multiplication. Factorial lower bound (s-1)! >= ((s-1)/e)^(s-1) and (s-1)/s>=1/2 give the final estimate.

**Full finite Lean check of this lemma.** [CactusDense46.lean](../sims/CactusDense46.lean) exact blob 10b46fa4b486f849de7eb98a3206aa92b97c4ded, imports [CactusHalf46.lean](../sims/CactusHalf46.lean) 0c33515f7874a6db2c5548f6da7c69f75ace4067. The graph is a duplicate-free list U of actual vertices, with arbitrary lawful Boolean equality and a symmetric irreflexive Boolean adjacency. Degree is the literal length of filtered neighbor lists. The family enumerates all words of exact length j+1 and filters to literal rooted simple walks. It is proved sound, complete and duplicate-free. The actual outside-neighbor counts, rotation successor list and degree retention, direct and marked rotating extensions and injectivity into the next literal family (times an explicit index range), all partition and length inequalities, and product induction are proved in the kernel. dense_hamilton_count is exactly the integer-cleared Hamilton-path inequality above; hamilton_spans proves that every counted path uses the entire vertex list. No path-count oracle or graph-count axiom. Nine axiom reports PASS with only propext, Classical.choice, Quot.sound; no sorry. Reproduce in the sims directory with Lean 4.36.0-rc2: lean -o CactusHalf46.olean CactusHalf46.lean ; LEAN_PATH=. lean CactusDense46.lean. Exponential/logarithmic estimates below are analytic.

## 3. Length-adaptive two-ended growth

Let J have degree at least d and order N>=2d-1. Let H=ceil(d/log d), L=2d-4H. Throughout take d sufficiently large; all estimates below have absolute constants. Write P_j for the number of oriented simple paths of length j counted over all roots.

At j<d-H each path has at least d-j outside neighbors at its last vertex, giving P_(j+1)>=(d-j)P_j directly and injectively. At d-H<=j<L define

    h=j-d,  u=min(h+2H,2d-j),
    a=floor(u^2/(1000d)),  b=floor(u/10),
    g=floor(a^3/(16d^2)).

Here H<=u<=d and u<=2d-j. For large d, a,b,g are positive uniformly in j, since d/(log d)^6 tends to infinity. We have a<=u/1000, b<=u/10 and b>=u/20. Thus a(j+1)<=2da<=u^2/500<=b^2. Also 4g<=a and 2gL^2<=a^3. Since 2d-j>=u>=H and 3a<=3u/1000, two non-rich endpoints have >=a common chord indices, exactly as in the earlier sharp-coefficient proof.

Call a vertex in the path set S rich when it has >=a neighbors outside S. If at least one endpoint is rich, the two-ended direct extension count gives aD<=2Q. Otherwise, if S has >=a rich vertices, the two-chord closure and cyclic-recut argument of Sections 2.1--2.3 of the previous manuscript gives a^3R<=L^2Q. Its inverse indices are precisely the original suffix cut and the cyclic shift; every extension tuple is counted, including any collisions within one input. These two inequalities and the displayed conditions on g imply Q>=g(D+R).

Suppose all levels j in this range contain only paths of these two good types. Then P_L>=N (product_(j<d-H)(d-j)) (product_(d-H<=j<L) g_j). We show the product is at least exp(2d log d-O(d)).

First log(product_(j<d-H)(d-j)) >= (d-H)log d - d, since the partial product's normalized factors are a subproduct of all i/d, i=1,...,d, whose logarithmic sum is at least -d. Next for large d, a>=u^2/(2000d), g>=a^3/(32d^2), hence

    g>=u^6/(256000000000 d^5)
    log g>=log d + 6log(u/d) - log(256000000000).

Put A_j=h+2H, B_j=2d-j, so u=min(A_j,B_j) and 1<=A_j<=d. Since u/d >= (A_j/d) min(1,B_j/d), the sum of log(u/d) over the relevant j is at least -2d: the A_j are distinct positive integers <=d, and the B_j<=d are also distinct positive integers, so each normalized product is bounded below by d!/d^d. Therefore log(P_L/N)>=L log d-O(d)=2d log d-O(d) as H log d=O(d). Some root has at least P_L/N paths.

## 4. Failure forces a dense spanning reservoir and a greedy arm

Otherwise choose a bad path p at some d-H<=j<L, meaning neither endpoint is rich and fewer than a vertices of S are rich. Use exactly the two reservoir definitions of the first proof. Let A be the non-rich vertices of S, with s=|A|>=j+2-a, and min degree in J[A] at least d-2a. A is nonempty since a<=d/1000 and j>=d-H. Let C contain all outside vertices having >=b neighbors in A. Incidence counting gives |C|<=b by a|S|<=b^2. Let T=V(J) minus (S union C). It is nonempty since

    |S|+b <= j+1+(2d-j)/10 < 2d-1 <= N,

for sufficiently large d, using 2d-j>=4H+1. The minimum degree in T is at least t=d-a-2b, an integer >=3d/4. The two sets are disjoint.

Let delta=d-2a and take M=2delta-s. Because s<=j+1, 4a<=4u/1000 and u<=2d-j,

    M >= 2d-j-4a-1 >= (2d-j)/2 > 0.

The dense-root Hamilton lemma applies to J[A] at any prescribed root x. There are at least (M/(8e))^(s-1) spanning simple paths from x. The greedy degree bound in T gives at least t! simple paths of length t from any prescribed y. As before, choose a fixed shortest A-to-T connector Q=(x,...,y), whose internal vertices avoid both sets. Reverse the A arm, concatenate Q and the T arm with repeated junctions identified. The paths are simple and distinct for every pair because the two fixed arm lengths identify the two arms. All start in A; division by s gives the lower bound for some root

    (M/(8e))^(s-1) t! / s.

We estimate the logarithm uniformly. The sum of arm lengths satisfies

    s-1+t >= j+d-2a-2b
           >= 2d+h-(h+2H)/4
            = 2d+3h/4-H/2.

Here 2a+2b<=0.202u<=u/4 and u<=h+2H. Since h>=-H, the sum is >=2d-5H/4.

If h<=d/2 then M>=(2d-j)/2>=d/4, so the two logarithmic counts are >=(s-1)log d-O(s) and t log d-O(t). Since s,t<=2d, division by s costs only O(log d). The arm length sum gives 2d log d-O(d).

If h>d/2 then the arm sum is >=2d+d/4 for sufficiently large d (H<=d/4). Also M>=(2d-j)/2>=2H>=2d/log d. Thus the loss in the A-arm log count relative to (s-1)log d is at most (s-1)log log d+O(d)<=2d log log d+O(d), while the surplus arm length contributes at least (d/4)log d. The latter dominates for large d. T again contributes t log d-O(d). We obtain the same absolute-error lower bound 2d log d-O(d). This finishes the graph theorem without any uniformity assumption on N.

## 5. Sharp second-order inversion

Apply the density-maximizing minor and link reduction in Section 4 of the previous sharp-coefficient manuscript, unchanged. If rho is the maximum simple-minor density and d=floor(rho), a disconnected link yields k>=(d!)^2 and a connected maximum-degree link yields the new path count (every path gives a distinct simple cycle through its root-central edge). In both cases for large d,

    log k >= 2d log d-O(d).

Write K=log k. Set x=2d; the inequality becomes K>=x log x-O(x). On the other hand q is the maximal clique order with cap <=k, so P_(q-1)-1<=k<P_q-1 and the factorial sum gives K=q log q+O(q). The already proved leading coefficient bound ensures x=O(q). If x<=q, no comparison is needed. Otherwise, x log x-q log q >= (x-q)log q, which combined with the two displays implies x-q=O(q/log q). Since rho<d+1 and m/(n-1)<=rho, the desired uniform upper bound q/2+O(q/log q) follows.

For completeness invert K=q log q+O(q). With A=log K, B=log A, the first-order factorial inversion gives q=(1+o(1))K/A. Hence log q=A-B+o(1), so K/q=A-B+O(1). Since B^2/A^2=o(1/A), expansion of the reciprocal yields

    q = (K/A)[1+B/A+O(1/A)].

The clique on q vertices gives density q/2 exactly, and the clique bouquet gives the remainder loss O(q^2/(n-1)) in density. Thus the supremum has the asserted expansion; for q/n=o(1/log q) the remainder loss is o(q/log q). No external priority or second independent review is asserted.

## 6. Next obligations

Independent mathematical reviews of the earlier sharp coefficient proof and this strengthened proof should check the integer-cleared finite dense lemma and the adaptive thresholds, product bound (both index families are distinct), dense versus near-2d bad-reservoir cases, and the inversion. The finite dense lemma is fully kernel checked; the two-ended all-root family count, reservoir connector construction, and minor reduction remain analytic as in the first manuscript. Natural next target is the uniform O(1) density excess over q/2, or a counterexample forcing an unbounded excess; the present theorem settles only the first two logarithmic terms. 
