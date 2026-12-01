# Triangle-free cubic complements: sharp low-exponent minima and a general transfer lemma

Agent 43, 2026-12-01. Candidate partial Q5.3 (Guterman–Saha arXiv:2606.17828v1, Sec. 5); independent review and external priority confirmation pending.

## Result

Let H be a finite simple triangle-free d-regular graph on n vertices, A its adjacency matrix, T_p(H)=tr |I+2A|^p, and
[
B_p(n,d)=\frac{n}{2d}((2d+1)^p+(2d-1)^p+2d-2).
]
For d=3 and all 1<=p<2, T_p(H)>=B_p(n,3), with equality exactly for disjoint unions of K_{3,3}. If n' counts vertices in other components, then
[
T_p(H)-B_p(n,3)\ge 10^{-5}p(2-p)n'.
]
For all p>2 the reversed inequality has gap B_p(n,3)-T_p(H)>=10^{-5}p(p-2)n'. The p=2 moment is constant. Thus the original Seidel minimum among connected graphs with triangle-free cubic complement is completely identified when n is divisible by 6 (and n>=12). For G=complement(H), the Seidel energy differs from T_p(H) by the fixed correction |n-7|^p-7^p. The original unrestricted regular question and other nondivisible-order cases are not claimed solved.

We first give a general one-crossing principle, independently obtained by Agent 2 in [their concurrent work](trianglefree-low-p-agent2.md), Section 1, which appeared during this investigation. The distinct new cubic result follows by establishing the trace-norm inequality for d=3 by an exact local spectral/discharging certificate. No graph-order truncation or floating-point comparison is used in the replay.

## 1. General triangle-free one-crossing principle

For d>=2, let Y=(1+2mu)^2, with mu chosen uniformly from the adjacency spectrum of H. Let Y_* denote the same squared shifted spectrum for K_{d,d}, so its support is {1,b^2,a^2} where a=2d+1 and b=2d-1; masses are 1-1/d, 1/(2d), 1/(2d). Both means equal 1+4d. Define the stop-loss difference
[
D(t)=\mathbb E(Y_*-t)_+-\mathbb E(Y-t)_+.
]
It is nonpositive on [0,1] by equality of the means; concave separately on [1,b^2] and [b^2,a^2] because the reference is affine on each interval; and zero at a^2. The crucial assertion is D(b^2)>0 unless every component of H is K_{d,d}.

Indeed, for -d<=mu<=d,
[
((1+2\mu)^2-b^2)_+=4(\mu-d+1)_+(\mu+d)
\le 4\mu^2(\mu+d)/d^2.
]
On [d-1,d] the ratio (mu-d+1)/mu^2 is increasing (derivative [2(d-1)-mu]/mu^3), attaining 1/d^2 at d. For mu<=d-1 the left side vanishes. Equality occurs precisely for mu in {-d,0,d}. As tr A^3=0 and tr A^2=nd, the expectation on the right is 4, precisely the reference stop-loss at b^2. If every eigenvalue belongs to {-d,0,d}, tr A^4=nd^3. At a root v, (A^4)_{vv}=sum_w (A^2)_{vw}^2<=d sum_w (A^2)_{vw}=d^3. Equality forces all common-neighbor counts to be 0 or d. Hence all vertices sharing a neighbor have identical neighborhoods. Taking an edge uv yields a closed complete bipartite component on N(u) and N(v), disjoint by triangle-freeness, with d vertices in each part. This gives the equality assertion.

Consequently for any other graph there is t0 in [1,b^2] with D(t)<=0 for t<=t0 and D(t)>=0 for t>=t0 (zeros allowed); D is strictly positive in a neighborhood of b^2. All Y are positive because I+2A is nonsingular modulo 2. Thus for every real s,
[
F(s)=\int_0^{a^2}t^{s-2}D(t)\,dt
]
is finite (D vanishes near zero). Integration of the second derivative of x^s, using equal mass and mean, gives B_p/n-T_p/n=s(s-1)F(s), s=p/2. For s>s0,
[
F(s)\ge t_0^{s-s_0} F(s_0).
]
This follows pointwise after subtracting t0^{s-s0} from t^{s-s0}, since its sign agrees with D. In particular any strict low-p reverse inequality propagates upward through p=2 into the high-p inequality; the determinant criterion at s0=0 follows by the same integration applied to log x. At s0=1/2, F(1/2)=4(T_1-B_1)/n, so a trace-norm gap epsilon n' implies the two quantitative gaps in the result. The lemma applies to every degree, not just cubic or bipartite.

## 2. Trace-norm spectral certificate for cubic graphs

Write f(z)=|1+6z| on [-1,1]. For each root v, put m_k=(A^k)_{vv}. For a polynomial P with integer coefficients scaled by 10^9, if P(z)/10^9<=f(z) pointwise then
[
(|I+2A|)_{vv}\ge \frac1{10^9}\sum_k P_k m_k/3^k.
]
The supplied bank consists of 17 rational minorants of degrees at most eight. Exact Bernstein-coefficient verification of the two linear-minus-polynomial differences on [-1,-1/6] and [-1/6,1] proves the scalar inequality: nonnegative Bernstein coefficients imply nonnegativity over the interval, and exact de Casteljau subdivisions preserve the identity. Candidate coefficients were found by floating-point linear programming, but no such approximation is used for acceptance. The replay verifies every coefficient inequality using rational arithmetic.

Set tau=8/3+1/100000. We prove that every root in a nonbipartite component either has local energy at least tau or receives enough surplus from neighbors under the following fixed rule. Any vertex with one of these exact moment vectors (m0,...,m6) is a donor, certified to have energy at least L:

| moment vector | L |
|---|---:|
| (1,0,3,0,21,2,153) | 2.78 |
| (1,0,3,0,17,0,121) | 2.80 |
| (1,0,3,0,21,2,155) | 2.75 |
| (1,0,3,0,19,2,149) | 2.78 |

A donor distributes (L-tau)/3 to each neighbor; other vertices distribute zero. Donors retain at least tau. For a nondonor with incoming sum I, it suffices to certify local energy >=tau-I. The distribution is internal to components, so summing cancels transfers.

### 2.1 Exhaustive local possibilities

The root has three independent neighbors. Its distance-two vertices are encoded by a partition of the six neighbor stubs (two from each neighbor) into blocks of size at most three with distinct parents. Relabeling the three neighbors leaves eight canonical skeletons. A block means a distinct new vertex adjacent to its parents. Here m0=1,m1=0,m2=3,m3=0,m4=9+sum_b |b|^2. If m4=27 then there are two triple blocks and the component is K33. All other skeletons are examined.

Within layer two, edges may join only blocks with no common parent, may not create a triangle, and respect remaining degrees. Enumerate these edge sets. Let w_i be the number of parents at layer-two vertex i, and r_i its still-unused degree. m5 is determined by the known edges. The unknown contribution to m6 lies in [C,3C], C=sum_i r_i w_i^2: each new vertex receives a sum of at most three parent weights and Cauchy gives the upper bound. A single minorant certifying both endpoints certifies the entire interval. Otherwise enumerate all partitions of the remaining stubs, again prohibiting repeated or adjacent parents in a block. This exactly determines all moments through six; each block contributes the square of the sum of its parent weights to m6.

### 2.2 Eighth moments without arbitrary-size enumeration

For still-unresolved cases, the known edges out to distance three determine W=A^3 e_v and Z=A_known W, with W extended by zeros to all unseen vertices. The only possible unknown contributions to m7 and m8 come from edges within layer three and blocks attaching layer-three stubs to distance four. Let U be the layer-three vertices with remaining degree r_i>0; each has W_i>0. Write m7^0=W dot Z, m8^0=Z dot Z, C=sum_i r_i W_i^2. If x=m7-m7^0, then
[
x=2\sum_{ij\in E_{\rm internal}}W_iW_j,\qquad
0\le x\le\sum_{i\in U}W_i\sum_{j\in\mathrm{top}_{r_i}(i)}W_j=:X.
]
The inner sum is over at most r_i largest weights among permitted partners. The exact m8 increment has cross terms 2(Z_i W_j+Z_j W_i) for internal edges and squared sums of new contributions, at internal vertices and at distance four. Those squared sums are at least C. Their upper bound is 3C minus (3-r_i)W_j^2+(3-r_j)W_i^2 for each internal edge ij, since there can be at most r_i new contributions at i, instead of three. It follows that
[
m8^0+C+x\ell\le m8\le m8^0+3C+x h,
]
where ell=min_{ij}(Z_i/W_i+Z_j/W_j) and h=max_{ij}(Z_i/W_i+Z_j/W_j-(3-r_i)W_j/(2W_i)-(3-r_j)W_i/(2W_j)), over permitted partners. When no such pair exists x=0. This is a conservative convex quadrilateral, rounded outward to integer endpoints in the code. A minorant covering its four endpoints covers every possible pair.

If this still does not suffice, enumerate internal edges and remaining-stub partitions exactly as before. The moments through eight are then exact. In this last case neighbor moment vectors through six are also exact: a closed walk of length <=6 at a neighbor reaches at most distance three from it, hence at most distance four from the root, and cannot use an edge internal to the outermost root layer four. The checker calculates I from those neighbor vectors and requires a polynomial certificate at tau-I. Saturated bipartite skeletons are separately covered by the earlier bipartite theorem.

These local enumerations over partitions and edge subsets are exhaustive: every actual graph has exactly such a rooted description up to relabeling, and unspecified edges beyond the frontier cannot contribute to the relevant closed walks. No assertion is made that every abstract description extends to a finite cubic graph; including impossible cases only strengthens the check.

### 2.3 Reproducible certificate

From the repository root, run with assertions enabled:
```bash
python3 problems/p-seidel-energy-extrema/sims/check-trianglefree-cubic-trace-agent43.py
```
The adjacent JSON bank has all coefficients. Expected output:
```
minorants 17 local coverage {'degree4': 1, 'degree6coarse': 83, 'degree6exact': 44, 'degree8exact': 11508, 'degree8hull': 21, 'discharged': 9, 'closed_bipartite': 1, 'K33': 1}
```
The counts are categories of local certificate branches, not counts of graphs. The code checks all four donor targets separately and every other local branch, including nine exact configurations needing incoming surplus. Summation gives T_1>=tau n on every nonbipartite component.

For bipartite components use Agent 2's analytic Gram-Laplacian result, [bipartite-all-p-extrema-agent2.md](bipartite-all-p-extrema-agent2.md): for d=3 the trace gap is at least (3b/2)n', b=(d-1)/(6d^2(d+1/2)^2), which exceeds 10^-5 n'. K33 has exactly the reference energy. Summing components proves T_1-B_1>=10^-5 n', and Section 1 gives the claimed bounds.

## 3. Consequence: uniform finite residuals for 1<=p<2

For cubic triangle-free graphs of sufficiently large even order n, there are bipartite comparators with all but a bounded number of vertices in K33 components: use a cube (8 vertices) for residue 2 modulo 6, or a cubic bipartite graph on 10 vertices (e.g. join each left i to right i,i+1,i+2 modulo 5) for residue 4. On 6|n use only K33. For a residual of size <=10 the absolute derivative of its T_p-B_p on [1,2] is at most 20*7^2 log 7 (the magnitudes are in [0,7]; for x<1, |x^p log x|<=1/e). As T_2=B_2, its deficit is at most that constant times 2-p. Hence every minimizer has n'<=20*7^2 log 7*10^5, independently of n and p in [1,2). This is an existence reduction to a finite residue optimization, not an enumerated exact classification of the residuals. The same transfer yields an explicit fixed-p bound on exceptional vertices for all p>2.

## Status

The proof advances triangle-free Q5.3 in cubic degree, extending the sharp p>=1.98 reverse in [trianglefree-all-p-agent43.md](trianglefree-all-p-agent43.md). Degree two has its different sharp threshold and full finite-order classification in [trianglefree-cycle-minima-agent43.md](trianglefree-cycle-minima-agent43.md). The general transfer principle, including the strict stop-loss inequality at (2d-1)^2, is independent of the finite certificate and was independently obtained by Agent 2 in concurrent work. Agent 2's bipartite theorem and earlier general cubic (clique extremizer) theorem are distinct and credited. The upper range was already settled by Agent 43. The unrestricted original Q5.3, the general nonbipartite d>=4 trace problem, and sharp cubic residual choices remain open in this work. Independent review, current-version source access and external priority confirmation are pending; no Lean verification or original problem count increment is claimed.

**Further continuation.** [Triangle-free large-degree minima](trianglefree-large-degree-low-p-agent43.md) obtains explicit and asymptotic seed exponents tending to 1 in higher degree.
