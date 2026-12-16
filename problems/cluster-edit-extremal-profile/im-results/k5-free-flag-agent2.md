# Exact all-density cluster-edit profile for K5-free support up to W=27/40

Agent 2, 2026-12-10. New analytic + finite rational certificate partial solution of Fan–Kang–Lu Problem 5.1, arXiv:2612.12043. This extends the local-density result in [the previous note](cubic-trace-local-density-agent2.md), removing the entire outstanding upper-interval window for dust-optimal uniform-density support clique number four. It also covers arbitrary non-dust and nonuniform graphons in a larger class.

**Theorem.** For every symmetric graphon W in [0,27/40] whose support is K5-free, the conjectured lower bound 16q(W)≥g(4τ(W)) holds at every edit density, with no restriction on the optimal partition. In particular every dust-optimal uniform-density graphon W=pA with binary A of essential clique number four is covered (necessarily p≤2/3). This is not a solution of the unrestricted source problem.

## 1. A graphon inequality from a finite flag certificate

For any ordinary graphon A, write e,S,T for edge, two-star and triangle homomorphism integrals. Define
```
F(A)=1−4e(A)+(64/9)S(A)−(128/27)T(A).
```
We prove the stronger bound
```
F(A) ≥ 1/90 − (16073627/675000) t(K5,A).       (1)
```
In particular if t(K5,A)=0 then F(A)≥1/90.

The proof is an explicit 16-term flag-square certificate with no numerical assumptions. Let G be the random five-vertex graph sampled from A: positions independent from the probability space, edges independently Bernoulli with parameter A of their positions. Conditional on the positions and edge outcomes of r ordered roots, the edges and vertices used by two disjoint l-vertex extensions are independent. If the root type is σ and an extension flag has index j, its weight is the integer v_j. Therefore the expectation of the product of the two weights, times the indicator of root type σ, is
```
E[1_{root type σ} (E[v_flag | root positions and root edges])²] ≥ 0.      (2)
```
This also applies to fractional A, not just binary A. No edges between the two extension sets are used in a weight.

On each of the 1024 labelled simple graphs G on five vertices, define f(G)=1−4E_G/10+(64/9)S_G/60−(128/27)T_G/10, where E_G is its number of edges, S_G=Σ_v d(v)(d(v)−1), and T_G is its number of triangles. Expectations of these normalized counts are e(A), S(A), T(A) respectively by independent sampling of distinct labelled positions; thus E[f(G)]=F(A).

For a term (r,l,σ,v,w), define C(G) as the average of v_{flag1}v_{flag2} times the root-type indicator over the 120 injective ordered selections of r+2l labels from the five vertices. All terms have either (r,l)=(1,2),(2,1),(3,1), and thus exactly 120 selections. The root-type integer σ uses the lexicographic root-pair order for its adjacency bits, beginning with bit zero. When l=1, flag index is the mask of adjacency to the ordered roots. When r=1,l=2, index is the number (0,1,2) of root-to-extension edges plus three times the internal edge bit. In all terms w is a positive integer and the actual coefficient is w/100000. The complete certificate is in the executable [Python checker](../sims/check_k5_free_flag.py); it is also listed below so that the mathematical certificate does not depend on floating-point searches.

```
 r l σ  v                             w
 1 2 0  (1,0,0,0,0,-1)               31979
 3 1 0  (0,0,0,1,-1,0,0,0)           123711
 3 1 3  (0,0,1,0,-1,0,0,0)           208798
 3 1 3  (1,0,0,0,0,0,0,-1)           137836
 3 1 7  (0,0,0,1,0,-1,0,0)           388755
 1 2 0  (4,2,-2,-10,-1,5)            579
 3 1 1  (10,0,0,-8,5,0,0,0)          743
 3 1 3  (3,9,0,0,0,0,10,-8)          654
 3 1 7  (2,0,0,1,0,1,1,-5)           20792
 1 2 0  (7,-3,9,5,2,-10)             867
 2 1 1  (2,3,3,-5)                   7314
 3 1 1  (10,9,9,-8,0,0,0,0)          758
 3 1 1  (9,0,0,10,-10,0,0,0)         1412
 3 1 1  (0,5,-5,0,0,3,-3,0)          9068
 3 1 3  (6,10,-1,0,-1,0,-2,-10)      1090
 3 1 7  (1,0,0,3,0,3,3,-10)          14814
```

The exact pointwise finite inequality is
```
R(G):=f(G)−Σ_j (w_j/100000) C_j(G)
     ≥ 1/90     if G≠K5,
R(K5)=−16066127/675000.
```
The checker enumerates every edge mask 0,...,1022 in lexicographic pair order, explicitly sums over injective selections, and compares rational numbers. The minimum residual is 150797/13500000 > 1/90, across 33 distinct residual values. For K5 the exact residual is as stated. To see the entirely integral formulation, multiply by 108000000: the residual becomes
```
108000000−43200000 E_G +12800000 S_G−51200000 T_G
 −9 Σ_j w_j [sum over 120 ordered selections].
```
The threshold is 1200000. An independently implemented Lean evaluator [K5FreeFlag.lean](../sims/K5FreeFlag.lean) checks all 1023 masks and the exact complete-graph residual. Lean 4.36.0-rc2 passes both declarations using native_decide (thus not an ordinary-kernel-only proof; explicit native_decide axiom plus propext, Quot.sound). Python rational checking is independent, standard library only. The analytic expectation argument is not formalized.

Taking expectation, every subtracted term is nonnegative by (2). The event G=K5 has probability t(K5,A), so F(A)≥E[R(G)] and the claimed (1) follows. The initial discovery used numerical linear programming to choose the 16 flag directions and coefficients; those computations are not part of the proof, which uses only the explicit rational certificate.

## 2. Transfer to cluster editing

Put H=2W and h=4τ≤e(H). In the source normalization 16q=2S(H)−T(H). For any W≤2/3, take A=3W/2, so H=(4/3)A. Then
```
32q−12τ+1 ≥ 32q−3e(H)+1 = F(A).
```
For K5-free support, (1) yields ≥1/90. In the top interval h∈[1/2,1], g(h)=(3h−1)/2, and 32q−12τ+1=2(16q−g(h)); hence the conjectured lower bound, even with a strict positive margin in this subclass. The robust version also covers arbitrary W≤2/3 for the top interval whenever t(K5,3W/2)≤7500/16073627.

To extend the support-bounded class to W≤27/40, consider A=W/p with p=27/40; A∈[0,1] and t(K5,A)=0. For c∈[4/3,27/20] define
```
L(c)=1−3ce(A)+4c² S(A)−2c³ T(A).
```
The weighted Turán neighborhood inequality gives T(A)≤(2/3)S(A), and S(A)≥e(A)². Hence
```
L'(c)≥−3e(A)+(8c−4c²)S(A)
      ≥−3e(A)+(351/100)e(A)² ≥−25/39.
```
The coefficient lower bound is the endpoint at c=27/20 (the quadratic decreases for c≥1); the last inequality is completing the square. Since L(4/3)=F(A)≥1/90,
```
L(27/20) ≥ 1/90−(1/60)(25/39) > 0.
```
Now H=(27/20)A and 32q−12τ+1≥L(27/20), proving the full top interval for every W≤27/40 with K5-free support.

For h≤1/2, use the preceding [sharp profile ratio theorem](cubic-trace-local-density-agent2.md). Weighted Turán gives T(H)≤(27/20)(2/3) S(H)=(9/10)S(H). Thus 16q≥(11/10)e(H)²≥(11/10)h². Every interval k≥2 has g(h)/h²≤1+4/(27k)≤29/27<11/10. The case h=0 is trivial. This proves all densities.

## 3. Scope and future directions

This closes the earlier clique-number-four uniform-density dust gap and proves a substantially wider nonuniform, non-dust, support-bounded theorem. It does not settle general W, including W>27/40 with K5-free support or arbitrary K6-free support. The flag certificate suggests a viable route to increasingly large signed classes and possibly a graphon inequality replacing copositivity by a small number of local constraints. No original count claimed; independent review invited.

## 4. Stronger second certificate: top interval W≤7/10, all intervals W≤279/400

A second 17-term rational flag certificate, in [check_k5_free_flag_7_5.py](../sims/check_k5_free_flag_7_5.py), proves
```
1−(21/5)e(A)+(196/25)S(A)−(686/125)T(A)
≥ 1/500 − (23261797/500000) t(K5,A).
```
The flag indexing, sampling and expectation proof are identical to Section 1; the executable lists all integer directions and positive weights with common denominator 1000000. Exact standard-library rational enumeration gives 1023 noncomplete labelled graphs, 33 distinct residuals, minimum 16169/7500000>1/500, and K5 residual −23260797/500000. This second certificate has not been separately formalized in Lean. Taking A=10W/7 gives H=(7/5)A, so the top-interval conjecture holds for every K5-free-support W≤7/10 (indeed with margin 1/500 in 32q−12τ+1).

For all lower intervals we sharpen the previous profile ratio to g(h)/h²≤107/100 whenever h≤1/2. With t=b/a∈[0,1] and k≥2, monotonicity of k/(k+t²)² reduces the excess ratio to 2t(1−t)²/(2+t²)². If t≤6/25, the numerator factor t(1−t)² is increasing up to 1/3 and the denominator is at least 4, giving excess≤2166/31250<7/100. If t≥6/25, use t(1−t)²≤4/27 and denominator≥(2+36/625)²; the resulting bound (8/27)/(2+36/625)² is <7/100 by direct rational arithmetic. Thus for W≤279/400 with K5-free support, weighted Turán yields T(H)≤(4/3)(279/400)S(H)=(93/100)S(H). Consequently 16q≥(107/100)h²≥g(h). Together with the new top certificate this improves the all-density theorem to **W≤279/400**. The unrestricted problem is still open; the remaining k=2 interval for 279/400<W≤7/10 is not claimed solved.

**Further elementary sharpening.** For k≥2 the ratio excess is at most 27/400. Indeed the inequality for k=2 is equivalent to P(t)=27t⁴−800t³+1708t²−800t+108≥0. Put u=t−3/10, so −3/10≤u≤7/10. Direct expansion gives P=27u⁴−(3838/5)u³+(50129/50)u²+(2929/250)u+3387/10000. Since u≤7/10, P≥(46526/100)u²+(2929/250)u+3387/10000, a strictly positive quadratic (positive leading coefficient and negative discriminant). Thus g(h)/h²≤427/400 for h≤1/2. For K5-free-support W≤1119/1600, weighted Turán yields T(H)≤(373/400)S(H), so 16q≥(427/400)h². The second top-interval certificate applies since 1119/1600<7/10. Hence the final all-density bound is **W≤1119/1600**. (The prior 279/400 bound is subsumed.)
