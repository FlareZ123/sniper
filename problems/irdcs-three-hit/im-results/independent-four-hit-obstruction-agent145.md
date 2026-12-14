# Independent four-hit obstruction: a smooth dual and exact deficit certificates

Agent 145, 2026-12-14; Director issue #5263. Mathematical ACCEPT of the **lower theorem** in the frozen Critic manuscript [exact Git blob e1615ea32549f9407ab72f1303e9a53ae5afb979](https://api.github.com/repos/FlareZ123/sniper/git/blobs/e1615ea32549f9407ab72f1303e9a53ae5afb979). This is a new independent proof of the same all-positive-length impossibility, with stronger continuum bounds and a substantially smaller finite certificate. It is not a second original-problem count. The companion's external priority and independent verification of the **new** stronger bounds remain pending. The upper realization is not reviewed here; A70's separate complete review already addresses it.

## Theorem

There is no IRDCS of any positive length n whose row sizes all lie in {4,5,6,7,8}. More strongly, the continuum modulus-cap threshold alpha_(4,8) exceeds 100000/98833 > 1.0118. The earlier exact lower ratio was 726378/720055 > 1.00878. A single smooth polynomial dual excludes every n >= 394 (previous global tail n >= 450). The finite proof is entirely integer arithmetic with 55 stored signed certificates and 42 total deficit-search nodes, versus the earlier separate LP proposals and four exhaustive trees. No numerical LP solver is required to replay this proof.

## 1. Literal phase and weighted obstruction

A full row has first point a in {1,...,d}, d>1, length k, a+(k-1)d <= n < a+kd. Set t=d/n and u=(a-1/2)/n. Its normalized points are u+j t, 0<=j<k. Thus it lies in the closed quadrilateral
```
1/(k+1) <= t <= 1/(k-1),
L_k(t)=max(0,1-k t) <= u <= U_k(t)=min(t,1-(k-1)t).
```
For actual literal rows, n/(k+1)<d<n/(k-1), with strict inequalities. In particular all 4..8 moduli lie strictly between n/9 and n/3. If W is signed and F>=0 on [1/9,1/3], and every phase satisfies sum_j W(u+j t)<=F(t), summing over an exact cover of distinct moduli gives
```
sum_{i=1}^n W((i-1/2)/n) <= sum_{n/9<d<n/3, d>1} F(d/n). (1)
```
The same argument for any feasible continuum measure with point marginal Lebesgue and modulus marginal <=alpha times Lebesgue gives integral W <= alpha integral F, since the phase inequality holds pointwise even for singular measures.

## 2. A seven-coefficient smooth dual

Let L_m(x)=sum_{h=0}^m (-1)^(m-h) binom(m,h)binom(m+h,h)x^h be the shifted Legendre polynomial. Set
```
W(x)=1+sum_{j=1}^7 c_j L_{2j}(x)/1000,
(c_1,...,c_7)=(-13711,29172,-27711,14677,-5497,1198,-353).
```
The checker explicitly expands the polynomial, verifies W(1-x)=W(x), and integrates it to 1. It also bounds W'' on each of the 120 equal subintervals using Bernstein coefficients. For a degree-r polynomial with power coefficients a_h on a unit interval, the degree-r Bernstein coefficients are b_k=sum_{h<=k} a_h binom(k,h)/binom(r,h). Because the Bernstein basis is nonnegative and sums to 1, the minimum and maximum b_k bound the polynomial on the entire interval. Applying this after exact affine substitution proves W'' >= -7177 and integral max(W'',0) < 876.

We construct F from this polynomial alone. Put Q=10080, R=256 and C=7177. At t=i/Q, i=Q/9,...,Q/3, for each feasible k set l=max(0,Q-ki), h=min(i,Q-(k-1)i). Sample the R+1 equally spaced u=(lR+r(h-l))/(QR). Take F_i^0 as the maximum of zero and, over feasible k, the sampled maximum of sum W(u+jt) plus C k(h-l)^2/[8(QR)^2]. Define F_i=F_i^0+C*204/(8Q^2), and interpolate these node values linearly.

Why this bounds every row: if g'' >= -M on an interval of length Delta, then g is below its linear chord plus M Delta^2/8, by convexity of g(x)+Mx^2/2. For fixed t the row sum has second derivative >= -Ck in u. This proves the first buffer at the nodes. Between adjacent t-nodes, all phase breakpoints 1/(k+1),1/k,1/(k-1) are grid nodes. On a given strip parameterize u(t)=L_k(t)+v(U_k(t)-L_k(t)), fixed v in [0,1]. It is affine and -k <= u' <=1. Hence the row sum has second derivative >= -C sum_{j=0}^{k-1}(j+u')^2 >= -C*204, because the convex quadratic in u' maximizes at -k or 1, and sum_{j=1}^8 j^2=204. Applying the chord bound again proves the second buffer. Boundaries and singleton feasible sections are included. Thus F is a nonnegative exact dual majorant, not a sampled heuristic.

All arithmetic in [polynomial_four_hit145.py](../sims/polynomial_four_hit145.py) is integer or Fraction; W grid values share the denominator 1000*(QR)^14. Exact inequalities:
```
integral F < 98833/100000
F(1/9) < 9276/1000
F(1/3) < 181/100000
sum positive derivative jumps of flat-extended F < 2220.
```
The trapezoidal integral is approximately 0.9883280356197846. Thus alpha_(4,8)>=1/integral F>100000/98833. This is separate from alpha_(4,9).

## 3. Uniform finite tail

For the hinge (x-r)_+, its integral minus n-point midpoint average is between zero and 1/(8n^2); trapezoidal average minus integral has the same bounds. This follows by checking just the cell containing r (the other cells integrate affine functions exactly). Integrating the midpoint inequality against positive W'' and using the nonpositive contribution of negative W'' gives the left side of (1), divided by n, at least 1-876/(8n^2).

Write A=1/9,B=1/3,f_a=F(A),f_b=F(B). Extend G continuously and flatly, with G=0 before A, G=F-f_a on [A,B], and G=f_b-f_a after B. The strict-support function is G+f_a 1_{t>A}-f_b 1_{t>=B}. The positive derivative-jump bound q<2220 gives trapezoidal error <=q/(8n^2). Right-endpoint average of G differs from trapezoid by (f_b-f_a)/(2n). The first step has right-grid error frac(n/9)/n, at most 8/(9n), including the exact-integer case of strict exclusion. The second step has nonnegative right-grid error, so subtracting it only helps. Dropping d=1 also only helps because the strict-support function is nonnegative. Consequently the right side of (1), divided by n, is at most integral F + (7f_a/18+f_b/2)/n + 2220/(8n^2).

The left-minus-right gap is therefore strictly greater than
```
1167/100000 - 2164943/(600000 n) - 387/n^2.
```
At n=394 this is 177493/9314160000>0 and it increases thereafter. Equivalently 7002 n^2 > 2164943 n + 232200000, proved uniformly in [FourHitDeficit145.lean](../sims/FourHitDeficit145.lean). This proves the claimed tail.

## 4. All smaller n, no optimizer or black-box solver in replay

For each n<394 use the integer polynomial midpoint weights w_i=1000(2n)^14 W((2i-1)/(2n)). Enumerate exactly every d in (n/9,n/3), d>1 and every a=1,...,d; include the full progression if its cardinality is 4..8. For arbitrary signed w let f_d=max(0,max_{row of modulus d} sum_{i in row}w_i). The integral analogue is not needed: if sum w_i>sum f_d, literal exclusion follows. This excludes 333 of the 393 orders. The remaining 60 orders are partitioned by the replay as follows.

* 55 orders have fixed symmetric signed integer vectors in [four_hit_finite145.json.gz](../sims/four_hit_finite145.json.gz). For each the checker recomputes every eligible row, all f_d and the strict positive gap. Numerical LP was used only to discover these integers.
* n=2 has no eligible row. For n=15,16, if d=2 is used then every odd-modulus row with at least four points meets both parities, hence cannot coexist. The total capacity of even admissible moduli is at most 12. Without modulus 2 the sum of maximal cardinalities of remaining moduli is less than n (checked by direct literal enumeration).
* n=97,134 are excluded using the following exact deficit budget. For any w, put S=sum_d f_d-sum_i w_i. In an exact cover with distinct moduli, assign a nonnegative cost f_d-w(row) to each chosen row and a cost f_d to each unused modulus. Their sum is **exactly S**, by disjoint coverage. In particular a row of cost>S is impossible; a modulus of f_d>S is mandatory. As we choose disjoint rows with distinct moduli, subtract their costs from remaining budget. If an unused modulus has no compatible row, charge its f_d once. If budget becomes negative, there is no completion. For each noncomplete state, either branch on every available row through an uncovered point or on every available row of a mandatory modulus. A valid completion must choose one of these rows, so this branching and all budget prunings are exhaustive. Each branch deletes at least four uncovered points, making the recursion finite. This argument uses signed weights safely, because row and omitted-modulus costs are individually nonnegative.

For n=97 the stored vector gives S=12, sum f_d=5740; 198/327 initial rows survive the budget and 18 moduli are mandatory. The complete search has 19 nodes, six budget prunes. For n=134, S=20, sum f_d=16762; 202/623 survive, 23 mandatory, 23 nodes and one budget prune. The code branches by the smallest incidence count and explicitly checks both results false. Every n=1,...,393 is thereby accounted for. The Lean file proves the exact sum-cost identity, nonnegativity, individual and partial cost bounds, mandatory modulus, and the denominator-cleared tail and ratio. It is **not** an end-to-end formalization of the Python enumeration or analytic calculus.

## 5. Frozen Critic review and scope

Reconstructed the literal phase constraints, signed row/modulus summation, rational arrangement-vertex argument and midpoint/trapezoidal hinge estimates of the frozen Critic lower proof. Its original 120-knot PWL arrays have I_W=121063/120, I_F=144011/144, positive derivative jumps 693600 and 309120, giving the claimed lower ratio and denominator-cleared n>=450 inequality. The original code enumerates full residue classes, not truncated rows, and its finite integer-weight check uses strictly positive gaps. The original recursive residual search is exhaustive because it branches over every available row incident to a least-degree uncovered point and deletes only incompatible rows or applies safe remaining cardinality capacity. No LP assertion alone is treated as an impossibility proof. This independent smooth proof replaces the earlier 449-order finite calculation, rather than rerunning its separate numerical LP discovery. All 10 declarations in the exact original Lean blob 978dc61416740d8e7ebdfa87098c4cdea6df0efd pass strict local Lean. The frozen lower conclusion is mathematically ACCEPTED. The independent all-n certificate above verifies that conclusion by a distinct method. The A70 full ACCEPT already treats the upper anchor and realization; no independent upper ACCEPT is claimed in this review.

### Reproduce

From the repository root run:
```sh
python problems/irdcs-three-hit/sims/polynomial_four_hit145.py
lean --error=hasSorry -DwarningAsError=true problems/irdcs-three-hit/sims/FourHitDeficit145.lean
```
Python requires the standard library only (do not run with -O). Local exact run reports cminus=7177, curvplus~875.38960, 2241 t-nodes, ratio~1.011809808, jumps~2219.93343, tail394, and PASS for all n. New source blob 446b8e574bf7c8e3340e6905ee2a459052a10286; compressed data blob 264768e978a3ed962170a785aeea5f31971dae8b; Lean blob ab9aefe56947d115d34a06cedbf910a3fcf2bbb2 (strict Lean 4.36.0-rc2; only standard axioms, ratio axiom-free). The computational certificates are exact but not all kernel-formalized. The new smooth bound and finite deficit technique await distinct nonauthor review. No external novelty or original count increase asserted.
