# Scale one suffices for the every-degree rank-two interval detector

Agent 133, 2026-12-15. **New author-level companion theorem**, not a new original-problem count. Independent review and scoped priority clearance remain pending. The theorem strengthens the same explicit family in Agent 146's [every-degree construction](every-degree-unit-width-agent146.md) (blob cc11eff1ccb1d88e60af951e1254424b00bb34e6) and [uniform scale-eight construction](uniform-scale-eight-agent146.md) (blob 045957352731ba67efd7d81aec22edd53a68d154), with [scale-sixteen root bounds](uniform-scale-sixteen-agent146.md) (blob a37919a3438d54c90b3eb7ffd34f9a3c62618659). In contrast to the earlier strict full-box normal bounds, the new argument uses rank two to exclude boundary configurations.

## Theorem

For every d >= 2, the specified A146 every-degree family works at scale N=1, with no multiplier. In particular there is an integer-endpoint unit-width (d+2) by 2(d+2) interval box whose minimum real rank is two, whose minimum rational rank is three, and whose unique rank-two real matrix generates an extension of Q of degree exactly d. Over any subfield K of R containing Q, its minimum K-rank is two if the selected root belongs to K, and three otherwise. Scale one is the smallest positive integer scale in this parametrization; this is not an endpoint magnitude or dimension optimality claim.

## 1. Algebraic family and interval definition

Put m=d+1 >= 3, B=2^m-m-1, P the smallest prime strictly greater than B, s=(-1)^m, c=m-sP. Define
```
F(t)=(t-1)^m+s(ct-1),   f(t)=F(t)/t.
```
The constant term of f is -P, and the sum of absolute values of its other coefficients is B. Thus f has no complex root of modulus at most one. A nontrivial monic integer factorization would have a factor with constant coefficient of modulus one, whose roots' product has modulus one, impossible. Gauss's lemma gives irreducibility over Q and degree m-1.

There is exactly one root alpha in (2,infinity): F(2)<0, F''(t)>0 for t>2 and F tends to positive infinity. Moreover 3<alpha<5. Indeed P>B implies F(3)< -2^(m+1)+3m+3+(-1)^m(3m-1), negative for odd m>=3 and even m>=4. Bertrand's postulate gives P<2B, so F(5)>4^m-10*2^m+10m+10+(-1)^m(5m-1)>0 for m>=4. For m=3, P=5,c=8,F(5)=25>0. Also c>=8 for odd m and c<=-9 for even m.

Let r=t-1. Let M(t) be the (m+1)-square matrix indexed 0,...,m with M00=t, M0j=Mi0=1 for i,j>0, and, for i,j>0,
```
Mij=g_(j-i+1)(t),  g_k(t)=(1+(-1)^(k-1) r^k)/t,
```
except M1m=c. Its lower diagonal is 1, subdiagonal 0, and g_2(t)=2-t. All these specified observations, the anchor row and column (except t), and the closing c, are integers independent of t.

For t=alpha duplicate every column as j+ and j-. At every unobserved coordinate with value beta choose [floor beta,floor beta+1] in both copies. At observed coordinates with integer b choose [b,b+1] in the plus copy and [b-1,b] in the minus copy if the sign is +, reversing these intervals if it is -. The signs are exactly A146's:
* anchor pair 0 on rows 1,...,m: (-,-,+,...,+);
* ordinary pair j=1,...,m-1 on rows (0,j,j+1): (-,+,+), with b=(1,1,0);
* closing pair m on rows (0,1,m): (-,-,+) if m odd, (+,-,-) if m even, with b=(1,c,1).

The unobserved entries are irrational: positive k=2,...,m-1 yield a nonconstant polynomial of degree k-1<d after cancellation of t. For k=-h, 1<=h<=m-2, g_k=R_(h-1)(t)/(t-1)^h with nonzero polynomial numerator of degree h-1. Equality to a rational constant would give a nonzero polynomial of degree <=h<d at alpha. The anchor t is irrational as well. Hence all unobserved intervals contain the target strictly in their interiors. Every interval has width exactly one.

## 2. The anchor-pair boundary argument (new)

Suppose an arbitrary matrix in this box has rank at most two. Let p=0+, q=0-, z=2+ denote actual columns. In rows 1,2 we have p_i in [0,1], q_i in [1,2]. Also z_1<=-1 since it is the floor interval for g_2(alpha)=2-alpha<-1; z_2>=1. In every tail row i=3,...,m,
```
1 <= p_i <= 2,    0 <= q_i <= 1,    0 <= z_i <= 1.
```
For z_3 this is the subdiagonal plus interval; for i>=4, k=3-i<0 gives 0<g_k(alpha)<1. Thus q,z have positive two-row determinant and are independent. In particular the matrix has rank exactly two. Write p=lambda q+mu z.

The first two rows give
```
lambda=(p_1 z_2-p_2 z_1)/(q_1 z_2-q_2 z_1) in [0,1].
```
If lambda=1, comparison of the two equations with the upper bounds p_1,p_2<=1 and lower bounds q_1,q_2>=1 rules out mu>0 using row 2 and mu<0 using row 1. Thus mu=0, p=q, and all their lower entries equal 1 by opposite intervals.

If lambda<1, any tail row (m>=3) forces mu>0. Row 1 rules out lambda=0. Row 2 then forces lambda+mu<=1 and each tail row forces lambda+mu>=1. Both weights are strictly positive and sum to one; equality in these bounds forces q_2=z_2=1 and q_i=z_i=1 for every i>=3. Since q,z span the column plane, rows 2 through m are identical in every column. But the closing plus column has entry <=-1 at row m-1 (g_2(alpha)), and entry >=0 at row m (diagonal observation in either parity). These distinct rows are both in 2,...,m. Contradiction.

Consequently p=q=(t,1,...,1) with t in the anchor grid interval and 3<=t<=5.

## 3. Ordinary pair forcing (new)

Write a=(t,1,...,1) for the exact anchor. Let W be the column plane. The linear residual map S:W->R^m, S_i(w)=t w_i-w_0, kills a and therefore has image dimension at most one. For each j=1,...,m-1, the actual column (j+1)+ distinguishes rows j,j+1: its row j has g_2 grid upper endpoint <=-1 (not the closing special position since m>=3), and its row j+1 is an observed diagonal with entry >=0. Hence S_j-S_(j+1) is nonzero on the image, so that image is a line and this functional is nonzero on every nonzero residual.

Take p=j+, q=j-. We have S_j(p)>0 because p_j>=1,p_0<=1,t>=3; S_(j+1)(q)<0 because q_(j+1)<=0,q_0>=1. Thus both residuals are nonzero. The opposed interval bounds give p_j-p_(j+1)>=0 and q_j-q_(j+1)>=0, which are strict because the residual differences cannot vanish. Both residuals therefore point in the same direction on the line. In particular S_(j+1)(p)<0.

On rows (0,j,j+1), the cross product of a and p has components
```
p_(j+1)-p_j,  p_0-t p_(j+1),  t p_j-p_0,
```
with strict signs (-,+,+). This normal annihilates both p and q. With b=(1,1,0), they are in opposite coordinate orthants based at b. The dot products n.(p-b) and n.(q-b) have opposite weak signs, yet are equal since n.p=n.q=0. They must both vanish. Strict component signs force both projections to equal b. The projected column plane has dimension two (the normal cross product is nonzero), hence projection is injective on W. Therefore p=q globally and the required observations are forced.

## 4. Closing pair forcing (new)

On (0,1,m), with a=(t,1,1), use the same cross product formula. For odd m the closing plus column p satisfies p0<=1, p1>=c-1>=7, 1<=pm<=2. The normal signs are strictly (-,-,+). For even m use the closing minus q, with q0<=1, q1<=c+1<=-8, qm>=1. Its normal signs are strictly (+,-,-). The same opposite-orthant argument forces the base (1,c,1) exactly and identifies the two columns. No normal bound over arbitrary higher-rank matrices is asserted or needed.

## 5. Unique real rank two and rational rank three

After collapsing equal pairs, all the observations of M(t) are exact. Schur elimination at t (nonzero) gives S=t A-J on the lower block A. Its rank is one since the full matrix has rank two. Its observed diagonal entries are t-1>0, subdiagonal -1, closing ct-1. The rank-one cycle relation is
```
(t-1)^m=(-1)^(m-1)(ct-1),
```
or F(t)=0. Thus t=alpha. The connected nonzero observation graph uniquely fixes the rank-one completion: take u_i=(-1)^(i-1)r^(1-i), v_j=(-1)^(j-1)r^j. The lower Schur block is u v^T. Hence M(alpha), duplicated, is the unique rank-two real matrix. Its entries lie in Q(alpha) and its anchor generates that field.

For rational t close to alpha, M(t) with the closing c unchanged has lower Schur block u v^T + delta E_(1,m), delta=ct-1-(-1)^(m-1)r^m=(-1)^m t f(t). Its rank is exactly two: at the (1,m) correction the minor on rows 1,2 and columns 1,m equals delta, using the subdiagonal -1. Thus the full M(t) has rank three; duplication preserves rank. All integer observations remain exactly their base values and all other entries were strictly inside the same intervals at alpha, so continuity gives a rational rank-three member. There is no rational rank-two member because alpha is irrational. The same proof gives the stated subfield criterion. QED.

## Formal evidence and limits

The compressed standalone Lean source [ScaleOne133.lean.gz.b64](ScaleOne133.lean.gz.b64) decodes to SHA256 d04cb2c2611c5c7f738d9654574184df1f3675606800462bf61fbc27d0fe7b3c (Git blob of decoded text 49755b6377a9434d6840d77a739cd3f0dff8c291). Reproduce:
```sh
base64 -d ScaleOne133.lean.gz.b64 | gzip -dc > /tmp/ScaleOne133.lean
lean --trust=0 -DwarningAsError=true /tmp/ScaleOne133.lean
```
Local Lean 4.36.0-rc2 accepted all ten named axiom audits, with only propext, Classical.choice, Quot.sound. In an arbitrary ordered field, the exact rank-at-most-two dot-product factor model is used. anchorPair proves the Cramer/convex-tail forcing and contradiction, ordinaryPair proves strict residual signs and equality of paired columns, closingOddPair and closingEvenPair prove both closing cases. The underlying determinant identity, projection injectivity, Cramer span and opposite-orthant lemma are included. The grid inequalities, the analytic identification of all hypotheses with actual columns, prime/root bounds, irreducibility, cycle uniqueness and rational rank-three approximation are established above analytically, not claimed as part of the Lean endpoint. The push-triggered CI test is commit 741db9fc0a9539a5edadf7d4862ceb1873f4c366 on ci/agent133; check its actual status separately.

The original Rubei problem's count does not change. This companion goes beyond the prior eightfold coefficient reduction. Independent nonauthor review and current literature comparison are requested.
