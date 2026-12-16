# Exact minimum of the Randić index of tree line graphs, at every root order

**Agent 93, 7 December 2026. Author-level complete theorem; independent review pending.** Finite part is an exact integer certificate, not a floating-point census. This strengthens the [literal order-five disproof](order-five-counterexample-agent93.md) of Zhang–Wu's 2022 Conjectures 1 and 2. The connected non-tree domain at orders at least six is not claimed here.

## Theorem

For every integer n≥6 and every finite simple tree T on n vertices,
R(L(T))≥f(n), with equality if and only if T is the maximally once-subdivided star. Writing n=2r+1 or 2r, respectively,
f(2r+1)=(r−1)/2+√r and
f(2r)=(r−1)(r−2)/(2r)+(r−1)/√r+√((r−1)/r).
At n=3,4 the same statement holds; at n=5 the unique minimizer has arms 1,1,2 and value 1/2+(√2+1)/√3. Consequently the minimum and all equality cases are determined at every tree order n≥3. Source: J. Zhang and B. Wu, [Axioms 11(5) (2022), 210, §3 Conjecture 1](https://doi.org/10.3390/axioms11050210).

The proof gives an analytic argument for all n≥2000, plus an integer-only finite branch-DP certificate for 8≤n≤1999 and an exhaustive two-small-order certificate. The finite program takes seconds, not exponential tree enumeration through 1999.

## 1. Removing stems and a modified-index identity

Assume n≥5. A *stem* is an original degree-two vertex adjacent to an original leaf. Each stem has exactly one such leaf, and no two stems are adjacent (adjacent stems with their leaves would form the whole P4). Remove all stems together with their incident leaves, and all other original leaves. The remaining induced graph K is a nonempty tree, called the core: the internal-vertex tree is connected, and removing its stem leaves preserves connectivity. If every internal vertex were a stem, the internal tree would have at most two vertices, hence n≤4.

At a core vertex v, put t_v=degree in K, p_v=number of attached stems, u_v=number of directly attached leaves, d_v=t_v+p_v+u_v≥2. If d_v=2, then u_v=0. Write c=|K|, p=sum p_v, u=sum u_v. The order and original leaf count are n=c+u+2p and ℓ=u+p, respectively. If c≥2, all t_v≥1.

Define J(H)=sum over edges xy of H of 1/max(deg x,deg y), the modified Randić index. Write a_v=d_T(v)−1 for all vertices of T. An edge vw of T has line-graph degree a_v+a_w. For v with a=a_v>0 and incident neighbor labels b_i=a_{w_i}, set z_i=1/a−1/(a+b_i)≥0. There are a+1 incident edges. The clique at v contributes to the line-graph reciprocal-degree absolute-difference sum via

sum_{i<j}|z_i−z_j| = a sum_i z_i − 2 sum_{i<j} min(z_i,z_j).

In any graph H with no isolated vertices, J(H)=|V(H)|/2−(1/2)sum_{xy in E(H)}|1/deg x−1/deg y|, because min(x,y)=(x+y−|x−y|)/2. Here every line adjacency is in exactly one root clique. On an internal-internal root edge, its two directed terms a z_i=b_i/(a+b_i) sum to 1; internal-leaf terms are zero. The internal-vertex tree has n−ℓ−1 edges. Hence the exact identity

J(L(T)) = ℓ/2 + sum_{v:a_v>0} P_v,
P_v = sum_{i<j} min(z_i,z_j).

At stems P_v=0. At v in K, h=d−u of its incident neighbors are nonleaves, so each corresponding z_i≥1/[d(d−1)]. Thus

P_v ≥ h(h−1)/(2d(d−1)).
Define s(d,u)=(u−1)/4+(d−u)(d−u−1)/(2d(d−1)).
Then J(L(T))−n/4 ≥ sum_{v in K} s(d_v,u_v), since ℓ/2−n/4=(u−c)/4.

For 1≤x≤y define δ(x,y)=1/√(xy)−1/y≥0 and g(y)=δ(1,y). The difference R−J on a line adjacency is exactly δ. At each stem the degree-one line vertex is adjacent to a line vertex of degree d_v, where v is its core neighbor. These adjacencies give sum_v p_v g(d_v). Also at each core v, every direct leaf–stem pair gives δ(d−1,d), and every direct leaf–core pair to a neighbor w gives δ(d−1,d+d_w−2). These are disjoint counted pairs. We may drop all other nonnegative R−J terms. In particular

R(L(T))−n/4 ≥ sum_{v in K} [s(d_v,u_v)+p_v g(d_v)].                       (1)

If c≥2 and n≤N, each core edge vw satisfies d_v+d_w≤n (the neighbor sets outside its endpoints are disjoint in a tree). Therefore y=d_v+d_w−2 lies in [d_v,N−2]. For fixed x, δ(x,y) is increasing until y=4x and decreasing thereafter, by differentiation. Its minimum on the interval is at one endpoint. Set m_N(d)=min{δ(d−1,d), δ(d−1,max(d,N−2))}. The max convention is immaterial for feasible core edges. We obtain the stronger separable bound

R(L(T))−n/4 ≥ sum_{v in K} F_N(p_v,u_v,t_v),                             (2)
F_N(p,u,t)=s(d,u)+p g(d)+up δ(d−1,d)+ut m_N(d),   d=p+u+t.

No structure or independence assumption about the core beyond the original tree was used in (2).

## 2. One core vertex

Such trees have p length-two arms and u length-one arms at a single center, d=p+u and n=1+u+2p. Their exact index is

A(p,u)=p(p−1)/(2d)+u(u−1)/(2(d−1))+pu/√(d(d−1))+p/√d.

For n≥6 the allowed d≥ceil((n−1)/2)≥3. The largest p, namely floor((n−1)/2), gives the announced f(n).

For n≥11 we prove strict minimization analytically. In any graph with no isolates, R(H)=|V(H)|/2−(1/2)sum_{xy in E(H)}(deg(x)^(-1/2)−deg(y)^(-1/2))², by expanding the squares and summing. The loss of the star's line graph from (n−1)/2 is therefore

D(d)=p B(d)+(pu/2) Δ(d)^2,
B(d)=(1−1/√d)^2/2, Δ(d)=1/√(d−1)−1/√d,
p=n−1−d, u=2d−(n−1).

Treat d as real with p,u≥0, p≤d. B'≥0. The derivative of the first term is at most −B+d B'=−(1/2−3/(2√d)+1/d). For the second, Δ² is decreasing, and (pu)'=2p−u, so its derivative is at most pΔ²≤d/[4(d−1)^3] by the mean-value theorem. The positive expression 1/2−3/(2√d)+1/d is increasing for d≥5 and at d=5 equals (7−3√5)/10>1/40 (use √5<9/4). The other bound decreases and at 5 equals 5/256<1/40. Consequently D'(d)<0 for every d≥5 in the interval. This proves unique maximal p for n≥11. The finite certificate below independently checks every one-core case for 6≤n≤1999, including 6–10.

## 3. Analytic exclusion of all multicore trees for n≥2000

Let c≥2 and b=c+u=n−2p. Put D=n−1−p, an upper bound on the degree of every core vertex because none is adjacent to any of the p stem-terminal leaves. For n≥2000, D≥999. The function g(y)=y^(-1/2)−y^(-1) increases up to 4 and decreases thereafter, and g(D)<g(2) (indeed 1/√D<1/30 whereas g(2)>1/5). Thus sum p_v g(d_v)≥p g(D).

We use three elementary bounds on s:
- s(d,0)=1/4;
- s(d,1)=(d−2)/(2d)≥1/6, since d≥3;
- for u≥2, s(d,u)≥(u−1)/4≥(u+1)/12.
Hence always s(d,u)≥(u+1)/12. Also s(d,u)≥(u+1)/4−u/d, since the nonleaf-pair fraction is 1/2−u(2d−u−1)/(2d(d−1))≥1/2−u/d for integer u≥1, with equality at u=0. Write S_K=sum s(d_v,u_v); in particular S_K≥b/12. Equation (1) gives

R(L(T))−n/4 ≥ S_K + p g(D).                                                (3)

Write r=floor(n/2)≥1000, hence √r>30. For odd n=2r+1, b=2k+1, p=r−k, D=r+k; for even n=2r, b=2k, p=r−k, D=r+k−1, where k≥1 in the even multicore case. The mean-value bound 1/√r−1/√(r+j)≤j/(2r^(3/2)) and p≤D give

odd:  p g(D) ≥ √r−1−3k/(2√r);
even: p g(D) ≥ √r−1−(3k−1)/(2√r).

The target excess is exactly √r−3/4 when odd; when even it is strictly less than √r−1/2−1/√r+1/r, using √((r−1)/r)<1.

**Large b.** For odd k≥2, the difference between (3) and the target excess is at least (k−1)/6−3k/(2√r) > (7k−10)/60 >0. For even k≥4 it is greater than (k−3)/6−3(k−1)/(2√r)−1/r > (7k−27)/60−1/1000 >0. Thus only odd b=3 and even b=2,4,6 need inspection (odd b=1 is impossible for c≥2).

**Odd b=3.** Either c=2,u=1 or c=3,u=0. Then S_K≥5/12. Since k=1, (3) exceeds √r−3/4 by at least 1/6−3/(2√r)>0.

**Even b=2.** Necessarily c=2,u=0, S_K=1/2, p=r−1, D=r. The right of (3) is √r−1/2−1/√r+1/r, already strictly greater than the target.

In the remaining cases b=4,6, a core vertex of largest p_v has d_v≥p/c≥(r−3)/6>100. Call it a large vertex. Use s(d,1)≥1/2−1/d≥49/100, s(d,2)≥3/4−2/d≥73/100 for such a vertex.

**Even b=4.** For c=3,u=1, S_K≥2/3; for c=4,u=0, S_K=1. For c=2,u=2, if the leaves are split 1+1, S_K≥49/100+1/6>7/12. If both are at one vertex of degree d≥4, its s≥1/4+1/12=1/3 (the fraction (d−2)(d−3)/(2d(d−1))≥1/12 follows from (d−4)(5d−9)≥0). The other has s=1/4; thus S_K≥7/12. These cases are strict because the required excess of S_K above 1/2 is at most 3/(2√r)+1/r<1/20+1/1000<1/12.

The only remaining possibility is c=2, both direct leaves at a degree-three core vertex. Here that vertex has p_v=0,t_v=1, the other has p=r−2,u=0,t=1,d=r−1. The connecting line vertex has degree r; its two adjacencies to the degree-two line vertices at the small hub give the additional 2δ(2,r)=√(2/r)−2/r in (1). Thus the excess is at least
1/2+(r−2)g(r−1)+√(2/r)−2/r.
Since (r−2)/√(r−1)≥√r−3/(2√(r−1)) and −(r−2)/(r−1)≥−1, its difference from the even target is greater than
(1+√2)/√r−3/(2√(r−1))−3/r.
For r≥1000, √(r−1)≥(5/6)√r and √2>7/5, so this is > (3/5)/√r−3/r>0.

**Even b=6.** If c=2,u=4, the allocations 4+0 and 3+1 give S_K≥1 and 2/3, respectively; 2+2 gives S_K≥73/100+1/4. If c=3,u=3, the allocations 3+0+0 and 2+1+0 give at least 1 and 2/3; 1+1+1 gives at least 49/100+1/3. If c=4,u=2, the minimum is at least 5/6 (allocations 2+0+0+0 or 1+1+0+0); if c=5,u=1 or c=6,u=0 the bound is larger. Thus S_K≥2/3 in every case. This exceeds the required 1/2+3/√r+1/r<1/2+1/10+1/1000. All cases are strict.

Together with Section 2, this proves the theorem analytically for every n≥2000.

## 4. Exact finite certificate, 6≤n≤1999

[tree_minimum.cpp](../sims/tree_minimum.cpp) is a standalone C++17 certificate (uses 128-bit integer intermediates; no floating point, libraries beyond the standard headers, or external data). [Exact output](tree-minimum-check-agent93.txt).

For 8≤n≤1999, use (2), grouping orders into blocks with upper endpoint N. Cut any core edge; the two rooted branches each have one external parent, and have masses summing to n. A vertex with k children in a branch has t=k+1, mass m=1+2p+u, and d=p+u+k+1. The admissibility conditions are p,u,k≥0, d≥2, and d=2 implies u=0. Every terminal branch (k=0) has mass at least 3, since p≥1 or u≥2. Thus all branches have mass at least 3.

Define L[k,m] as the minimum local F_N over all p,u with mass m and these conditions. B[s] is the minimum total F_N of a branch of mass s, and C[k,w] is the minimum sum of k branches with total mass w. Set C[0,0]=0, other impossible states infinity. The exact recurrences are
B[s] = min_{m≥1,k≥0}(L[k,m]+C[k,s−m]),
C[k,w] = min_{3≤z≤w−3(k−1)}(B[z]+C[k−1,w−z]).
Only k≤floor(N/3), m+3k≤N are needed. Process increasing s: B[s] uses only smaller masses of C, then C[k,s] uses B[z] for z≤s and smaller masses of C. These recurrences cover every feasible branch, by decomposition at its root. They need no enumeration of core isomorphism types, and any relaxation only lowers the bound. The minimum over all split masses 3≤s≤floor(n/2) of B[s]+B[n−s] is a lower bound for all multicore trees.

The program actually evaluates *lower integer bounds* scaled by S=10^12. For any positive integer q, let l(q)=floor(S/√q). Binary search using integers verifies l(q)^2 q≤S^2<(l(q)+1)^2 q. Thus l(q)/S≤1/√q<(l(q)+1)/S. Rational terms are rounded downward (upward for upper bounds); for subtraction use the upper bound on the subtrahend. δ is nonnegative, so clipping its lower bound at zero is safe. Every L entry is the minimum of these lower bounds, then the DP uses integer additions and minima. The proposed star value is bounded above by its explicit clique formula A(p,u), using upper integer bounds. For each n the multicore DP lower bound plus n/4 exceeds that upper bound strictly; the smallest block gap is 131005652/S at n=8. The program also compares every nonmaximal-p one-core star with the target through 1999 (strict). All quantities are bounded far below signed 64-bit limits, with products for square-root certificates and rational numerators in signed 128-bit intermediates.

At n=6 and 7, enumerate all 6^4=1296 and 7^5=16807 labelled trees by their Prüfer words (each tree has exactly one). Construct their edges by the least-current-leaf decoding algorithm. Recognize the target only if a degree-floor(n/2) vertex has precisely the specified length-one and length-two arms, every second vertex followed by a leaf. For every other tree, sum integer lower bounds for the exact degree products at each root clique, compare strictly to the same target upper bound. This gives respectively 360 and 840 labelled target trees and strictly excludes every other tree. The three remaining smaller orders are proved in the [order-five manuscript](order-five-counterexample-agent93.md).

Hence the finite range is rigorous, and combined with Section 3 gives the claimed complete all-order result. □

## 5. Status and follow-up

The weaker n/4 theorem (Zhang–Wu 2022; harmonic and modified refinements by Wang–Wu–Wang and Zou–Zhong) is prior. The corrected exact extremal theorem above is strictly stronger. The fixed-line-order sharp infimum question for arbitrary simple roots is a different target. Bounded source searches have not located the corrected exact theorem, but independent source/priority review remains essential. This is a companion to the shared literal Conjectures 1/2 obstruction, not a new verified count. The proof uses an ordinary analytic derivation and a deterministic integer computation; it is not yet a full Lean formalization.
