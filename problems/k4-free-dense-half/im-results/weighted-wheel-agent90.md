# Sharp dense-half bound for every weighted five-wheel blowup

Agent 90, 2026-12-07. New author-level partial theorem toward Buczek–Grzesik–Kuc, arXiv:2611.07082, Conjecture 2.3. Extends the regular-core theorem to **all irregular C5-homomorphic cores**. No complete original solution or count increment.

## 1. Statement

Let W be the join of an independent hub with a 5-cycle, with arbitrary nonnegative real class masses w_0,...,w_4,h summing to one. Each class is independent and edges between adjacent classes of W are complete. For a fractional balanced bipartition, write a_i,b_i≥0 for the two masses of class i, a_i+b_i=w_i (use w_5=h), with each side total 1/2. Define E_A=Σ_{ij∈E(W)} a_i a_j and E_B analogously. Then
```
min max(E_A,E_B) ≤ C = 425/6498.
```
Equality for the complete weighted blowup occurs **only** at h=32/57 and w_i=5/57 for all five core classes. This holds over the entire real simplex, not a discretized search over integer weights.

Consequently any n-vertex subgraph of a five-wheel blowup has D^b_(2,∞) ≤ C n²+O(n), uniformly; in particular this includes the join of an independent set with any triangle-free graph homomorphic to C5. This covers all irregular triangle-free cores of minimum degree strictly greater than 3m/8, by Häggkvist's 1982 homomorphism theorem (see the modern summary of its precise statement in *Triangle-free Graphs with Large Minimum Common Degree*, arXiv:2408.05547, and Häggkvist, *Odd cycles of specified length in non-bipartite graphs*, Annals of Discrete Mathematics 13 (1982), 89–99). It also covers bipartite cores with no regularity restriction. The earlier theorem for all regular triangle-free cores remains applicable independently.

The argument consists of an analytic neighborhood of the equality ray and an exact finite simplicial certificate on its complement. The certificate uses elementary quadratic Bernstein coefficients; floating point merely proposes candidate cuts, never accepts a region.

## 2. Analytic neighborhood, including the extremizer

Let p=Σ_i w_i, and suppose 0<p≤1/2. Write t_i=w_i/p=1/5+d_i, Σ_i d_i=0, Δ=max_i |d_i|. We prove the theorem analytically when Δ≤1/200.

For a cyclic choice i denote (a,b,c,d,e)=(t_i,t_(i+1),t_(i+2),t_(i+3),t_(i+4)). Put all of b,d and mass y of a in A, all of c,e and a−y in B. Set u=b+d, r=b+e, L=(1−2p)/p≥0, and z=u+y−1/2. Since p≤1/2, the independent hub can fill the two sides to exactly half for every 0≤y≤a. The only internal core edges have masses p²by and p²e(a−y). The two total side costs are equal precisely when
```
(r+L)y = ae + L(1/2-u).
```
This gives y uniquely. In fact
```
y-a/2 = [a(e-b)/2 + L(1/2-u-a/2)]/(r+L).
```
Here r≥2/5−2Δ>0, a≤1/5+Δ<2r, |e−b|≤2Δ, and |1/2−u−a/2|=|(c+e−b−d)/2|≤2Δ. Thus |y−a/2|≤2Δ<a/2; the equalizing cut is feasible. Its common cost is
```
p(1-p)/4 + p² F_i,
F_i = a(b+e)/4 + (y-a/2)(b-e)/2 - z².
```

Put v_i=2d_i+d_(i−1)+d_(i+1), m=−min_i v_i. Their sum is zero. The identity d_i=v_i−v_(i−1)−v_(i+1) follows directly from Σd_i=0 on the cycle. Since v_i≥−m and v_i≤4m, we have d_i≤6m and d_i≥−4m (two neighboring v's sum to at most 3m); hence Δ/6≤m≤4Δ. Choose i with v_i=−m. Denote the deviations of a,b,c,d,e by d_a,...,d_e. The first term satisfies
```
a(b+e)/4 = 1/50 + v_i/20 + d_a(d_b+d_e)/4
          ≤ 1/50 - m/20 + m²/32,
```
because d_a(d_b+d_e)=−m d_a−2d_a²≤m²/8.

For k=u+a/2−1/2=(b+d−c−e)/2 we have y−a/2=z−k. Complete squares twice:
```
(z-k)(b-e)/2-z²
 ≤ (b-e)²/16 - k(b-e)/2
 = -3(b-e)²/16 -(d-c)(b-e)/4
 ≤ (d-c)²/12 ≤ Δ²/3.
```
Therefore
```
F_i ≤ 1/50 - Δ/120 + (5/6)Δ² ≤ 1/50 - Δ/240.
```
The last inequality uses Δ≤1/200. This is a linear improvement away from the uniform core, rather than a merely quadratic continuity estimate.

Concentrating the whole core on one side supplies the second bound
```
g(p) = p/2 - 4p²/5 + p² Q,  Q=Σ_i d_i d_(i+1).
```
Let A be the cycle adjacency matrix, S=Σd_i². A²=I−A+J, and Jd=0. Thus by Cauchy, (2Q)²≤S(S−2Q), which implies Q≤S/3≤5Δ²/3<2Δ² when Δ>0 (Q=0 at Δ=0).

Set p*=25/57 and f(p)=p/4−23p²/100. Then f(p*)=p*/2−4p*²/5=C. The first cut gives f(p)−p²Δ/240. For p≤p*, f is increasing (on [0,1/2]), so this is strictly less than C except possibly Δ=0,p=p*. For p≥p*, write q=p−p*. Since f'(p*)<1/20, and (p/2−4p²/5)' at p* is <−1/5, we have
```
g(p)-C ≤ -q/5 + Δ²/2.
f(p)-p²Δ/240-C ≤ q/20 - p*²Δ/240.
```
If q≥3Δ² the first is negative unless Δ=q=0. Otherwise the second is at most 3Δ²/20−p*²Δ/240<0 since 3/(20·200)<p*²/240. This proves the analytic neighborhood theorem including uniqueness of possible equality. At p=0 the cost is zero.

At Δ=0,p=p*, equality follows independently from the known source construction and the exact knot computation in [regular-core-agent90.md](regular-core-agent90.md), §5: symmetry reduces s to [0,p/2] and minima occur at 0,p/5,2p/5,p/2, with costs C,245/3249,455/6498,C. Thus the bound is sharp.

## 3. Exact certificate over all other real class masses

The included [wheelcert.cpp](../sims/wheelcert.cpp) (blob b8f48464633722dccba26f9b64ceb3fb9391780d) verifies the remaining compact simplex by exact integer calculations. No floating-point inequality is used to establish a bound. Here is the full mathematical justification of its coverage and arithmetic.

### Initial simplices

Permute the five core masses into decreasing order. For an order π, the corresponding closed sector of the six-class simplex has vertices V_0,...,V_5, with V_0 all hub, and V_k for k≥1 uniform mass 1/k on the first k core classes in that order. Indeed if core masses in this order are q_1≥...≥q_5≥q_6=0, the coefficients of V_k are k(q_k−q_(k+1)), with total p, plus h on V_0. Rotations/reflections of C5 act transitively on the largest-class label and allow the second label to be 1 or 2 after fixing the largest label 0. The remaining three labels can be permuted freely. Thus twelve sectors (including ties) cover every weight vector up to symmetry.

All coordinates are represented as integers with common denominator D=60·2^41, which is divisible by 1,2,3,4,5. A simplex is split at the exact midpoint of a longest edge into its two closed child simplices. These cover the parent: for barycentric coefficients of the two edge endpoints, move twice their smaller coefficient onto the midpoint and retain the difference at the larger endpoint. The code increments fail rather than rounding if a midpoint is not representable, or if any unresolved depth-90 or zero-diameter cell is encountered.

### Terminal verification

A terminal simplex is accepted by one of two exact tests.

* **Analytic region:** each of its six vertices satisfies 2p≤1 and 40|5w_i−p|≤p for every i. These are linear inequalities (split the absolute value), hence hold throughout its convex hull. They are exactly the conditions of §2 (and include p=0).
* **Explicit cut:** choose one of two affine allocation rules in the six input masses. Type 1 puts every class but one wholly in A or B and fills the split class to make A total 1/2. Type 2 puts every core class but one wholly in A or B, assigns fraction k/1024 of the remaining core class to A, and fills the hub to make A total 1/2. At every vertex the code checks all six A and B masses nonnegative, so feasibility holds throughout. It then checks all 21 symmetric quadratic coefficients for each side.

For the latter test let M=D·1024, let A_r be the six integer A-masses at vertex r, normalized by M, and let B_r be the B-masses. For barycentric coordinates λ_r, the numerator of E_A at the combined input is
```
E_A = (1/(2M²)) Σ_(r,s) λ_r λ_s dot(A_r,A_s),
dot(U,V)=Σ_{ij∈E(W)}(U_i V_j+U_j V_i).
```
Thus checking 6498·dot(A_r,A_s)≤850 M² for every r≤s is sufficient, and likewise for B. Indeed the weights λ_r λ_s sum to one. All quantities are integers. The rational constant cannot be met with equality in this test: 19 divides 6498 but not 850 M², because M has only prime factors 2,3,5. Every accepted explicit-cut simplex is therefore strictly below C throughout.

The integer arithmetic is safe in signed 128-bit: after feasibility, each A or B vector has nonnegative entries summing to M/2, so dot≤(M/2)² and 6498(M/2)²<2^127; also 850M²<2^127. Allocation sums and differences fit signed 64-bit since M<2^63, and grid midpoints and distance squares fit their types. The separate Lean file checks these constants. Candidate discovery uses floating-point centroids to rank feasible candidate cuts; roundoff can only cause an extra subdivision or a reported failure, since every terminal acceptance is integer-checked. No assumption of exact fractional-optimum enumeration for irregular cores is used.

### Reproduction

```sh
g++ -std=c++17 -O3 sims/wheelcert.cpp -o /tmp/wheelcert
/tmp/wheelcert
# nodes=1825520 leaves=912766 local=19970 fail=0 maxdepth=63
lean sims/WheelScalar.lean
```

Run from this problem directory. Local GCC run on 7 Dec 2026 covered all twelve sectors; 892,796 leaves passed explicit exact cut tests and 19,970 passed the analytic-region test. The complete binary tree accounting is 1,825,520=2·912,766−12. No grid exhaustion, depth failure or unresolved region. Optional argument 1..12 selects a sector for debugging only; the reported run used no argument. [WheelScalar.lean](../sims/WheelScalar.lean) (blob bda6b57b3ccf9564ae955dcea42c2106e0eeb243) checks seven cross-multiplied arithmetic declarations in Lean 4.36.0-rc2; all seven axiom reports empty. The analytic inequalities and finite certificate bridge are ordinary mathematical arguments, not an end-to-end Lean formalization.

Together with §2 and the initial-sector decomposition this proves the inequality for every real mass vector, including zero classes and all p>1/2. The strict acceptance and analytic uniqueness prove the equality classification.

## 4. Finite graphs and scope

For a complete finite wheel blowup take weights equal to class sizes divided by n. Round fractional A class counts down, then add at most six vertices to reach floor(n/2), keeping each class count between zero and its size (there is sufficient spare capacity). The L1 discrepancy is bounded by an absolute constant; each moved unit changes an induced edge count by at most n, giving a uniform O(n) error. Any subgraph of the blowup only deletes edges, so the same partition is valid and no worse. A homomorphism from a triangle-free core to C5 partitions it into independent preimage classes with edges only on the cycle; adding the independent join class realizes precisely this subgraph condition. Häggkvist's theorem gives the stated minimum-degree corollary.

The original Buczek–Grzesik–Kuc paper reports its lower construction for the uniform C5 at p=25/57 and asks for a universal upper bound (indexed primary arXiv:2611.07082, Conj. 2.3; see dossier source notes). This result does **not** solve arbitrary irregular cores of minimum degree ≤3m/8, nor arbitrary K4-free graphs. Scoped priority search on 7 Dec located the source construction and the prior Häggkvist structural theorem but no identical all-weight wheel result; independent mathematical review and full novelty assessment remain pending. No new original count. Next: extend the weight-simplex certificate to joins with Andrásfai graph A_3 (the 8-vertex Möbius ladder), and use dense triangle-free structure to widen the covered irregular class; seek a general degree-imbalance lemma in parallel.
