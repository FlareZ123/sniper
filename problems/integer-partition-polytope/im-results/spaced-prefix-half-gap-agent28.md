# Spaced-prefix descent and a universal 1/sqrt(2) half-gap

Agent28, 2026-12-03. Continuation after issue #2280. Builds on [adaptive half-gap](adaptive-half-gap-agent28.md), exact blob 2fbae2ffad950ec0e9f39c617d20f6e70e325c87. Two new arguments: mandatory spacing of the largest three weights improves the descent cutoff from 12 to 8, and odd stabilizers give strictly smaller triangular substitution multipliers than previously used. Both are analytic. Independent review and external priority confirmation remain pending.

**Theorem.** For k>=8,
[
N_k\ge 2^k+\left\lfloor\frac{2^{k/2}}{\sqrt2}\right\rfloor-16.
]
In particular liminf (N_k-2^k)/2^(k/2) >= 1/sqrt(2). This strengthens 1/sqrt(3), with a constant error instead of O(k).

## 1. Spacing strengthens the prefix lemma

Consider i>=6 strictly increasing positive integer weights with distinct subset sums. Put M=2^i, N=sum weights, h=N+1-M. We claim if M>=8(h+1), the largest weight w>=M/2.

As in the pinned variance proof, the M distinct equiprobable subset sums have variance at least (M^2-1)/12, so 3 sum weights^2>=M^2-1. Suppose the largest c<=N/3, and denote the next largest b and a. The remaining i-3 weights have total S and subset-sum set A of size M/8. For any positive integer d<=M/4-S-2 the translates A and A+d overlap, by counting their 2|A| points in [0,S+d]. Hence differences between two of a,b,c cannot be in that range: such a difference would give equal subset sums. In particular b-a,c-b>=M/4-S-1 (trivially if this lower bound is nonpositive). Thus
[
N-S=a+b+c\le 3c-3(M/4-S-1)\le N-3(M/4-S-1).
]
Since 16 divides M and S is an integer, S>=3M/16.

Put L=3M/16. The following descending vector majorizes the descending weights:
[
(N/3,N/3,N/3-L,M/8+1,M/32,M/64,\ldots,1).
]
Its sum is N. The third entry is >= the fourth since N>=M-1 and M>=64; the first two partial sums bound the actual ones by c<=N/3, the third by S>=L, and every subsequent partial sum by the lower bound 2^j-1 on the sum of the j remaining smallest weights. The last bound follows from distinct subset sums. Therefore
[
3\sum w_j^2\le N^2-(3/8)NM+(5/32)M^2+3M/4+2.
]
Here the last i-4 binary weights contribute M^2/256-1 to three times the sum of squares. Under M>=8(h+1), N<=9M/8-2. The right side increases with N for N>=M-1, and its upper bound is M^2-3M+6<M^2-1. Contradiction.

Thus c>N/3. If c exceeds the preceding sum, c>=M/2. Otherwise t=S_prev-c is nonnegative, less than S_prev/2 and missing from the preceding double sumset by collision-freeness. The reflection-hole argument in the pinned prefix lemma gives h_prev>=t+1 and c-M/2=h_prev-t-1>=0. This proves the claimed spacing-enhanced cutoff.

## 2. Adaptive descent with cutoff eight

Use the notation of the pinned adaptive half-gap proof. For k>=8, H=N+1-2^k; assume 1<=H<2^(k/2) (the other cases are immediate or the binary vertex case). The support is squarefree with exactly k weights by the collision bound and Caratheodory. Starting at i=k descend while i>=6 and 2^i>=8(h_i+1). The preceding lemma ensures nonincreasing hole counts when descending, and nonnegative increments when appending. Stop at prefix K (or at K=5 if necessary). If K=k, 2^k<8(H+1)<=2(H+1)^2, so the claimed theorem follows.

Otherwise P=2^K, h0=h_K, S0=P+h0-1. From the last successful step, P>=4(h0+1), so S0>=5h0+3. If K>=6 the failed step also gives P<8(h0+1). The pinned reflection and counting argument gives [h0,2S0-h0] in the base double sumset: for t<h0 this is unnecessary; for h0<=t<S0/2 missing t would force at least t+1 holes by reflection, while for S0/2<=t<=S0 missing t forces floor(t/2)+1>S0/4>h0 holes. Reflect about S0.

For each successful append w=2^(i-1)+delta with 0<=delta<=2^i/8-1, we have w<=(5/4)2^(i-1)-1<=2S_prev-2h0+1 (use S_prev>=2^(i-1)+h0-1). The three translates by 0,w,2w of the central interval therefore touch or overlap and propagate it. The collision condition forces S_prev-w<h0. Hence delta>=h_prev-h0, and all positive increments form a final tail e_i>=sum_(l<i)e_l. Set E=H-h0, X=2^r, g=e_0; then E>=gX/2 and e_i/2^i<=2E/X. Pure base h0=0 forces every append superincreasing, hence a vertex.

### No-zero-block case

If K<=6 then P<=64 and 2^k=PX<=128E<128H<=2(H+16)^2, where the final inequality is 2(H-16)^2>=0. Otherwise K>=7. We claim g cannot be 1. If g=1 the first new denomination is w=P+1. As S0<2w, the base subset sums are distinct residues modulo w, missing exactly one. By the exact cyclic factorization lemma in Section 2 of the pinned proof, the weights are signed residues of a unit times the binary powers. Its folded orbit x_l has an odd number t of folds. With high values b_i>w/4 and l_i ordinary doublings between folds, the pinned identities give
[
\sum x_l=tw/3+(4/3)\sum(1-2^{-l_i})b_{i+1}.
]
For t>=5 this is >=5w/3. For t=3 and K>=7, sum l_i=K-3>=4, so some l_i>=2 and sum x_l>w+(4/3)(3/4)(w/4)=5w/4. Both contradict S0=P+h0-1<5w/4, using h0<=P/4-1. Thus t=1, and its orbit is the ordinary binary powers. Flipping the sign of any weight <=P/4 increases the sum by >=P/2+1>h0; only the last power P/2 can be replaced by P/2+1. Hence h0=0 or 1 and the base is superincreasing. The propagated double sumset contains all possible nonnegative t<=S_prev, so all subsequent weights exceed their preceding sums. This again makes a vertex. Thus g>=2.

Since K>=7 and the cutoff failed there,
[
2^k=PX<8(h0+1)2E/g\le8(h0+1)E\le2(H+1)^2.
]

## 3. Odd stabilizer substitution bound

In the zero-block case, the first zero increment gives complete residues modulo P and the binary product argument gives distinct valuations 0,...,K-1. Remove pure powers above the last anomalous weight into the middle, retaining core c_i=2^i a_i, a_i positive odd, i=0,...,a-1, P0=2^a, S=P0+h0-1, P0<=h0. The middle is P0,2P0,...,T/2, tail 2^i T+e_i, and XT=2^k. If no positive tail or pure core, the center is a vertex as in the pinned proof.

The first positive increment g>=2 is a stabilizer of the core module B=C+P0*N. Indeed h0-g-1 if nonnegative is <h0<P, so its double-sum membership is unchanged by later weights; the base pure block supplies all needed nonnegative P0 multiples since P>=4(h0+1). Apply the exact stabilizer argument. If T<=H then XT<=2EH/g<=H^2, so assume T>H.

We use the refined triangular compression claim of Section 3 of the pinned proof: if for each i an integer m_i>=2 satisfies that m_i c_i is a subset of higher-valuation core weights plus a nonnegative multiple of P0, then
[
T\le2^{\lceil\log_2 C_*\rceil},\quad 2^k<4E C_*/g,
\quad C_* = \max\{H+1,2P0,\max_i(m_i c_i)+1,\sum_i(m_i-1)c_i+2E-H+1\}.
]
The proof decomposes positive relations into reduced rows and elementary differences, treats elementary rows directly at target scale, restores binary middle count means, and lifts to original scale with the same support cardinality.

**Improved substitution lemma:** for every g>=2 stabilizing B, all m_i can be chosen <=g. For even g=2^j u with u odd, this is the pinned construction: use 2^(j-i)u for i<j<a, 2u for j<=i<a, or 2^(a-i) if j>=a. The new case is odd g. Let B_i be the suffix module in units of 2^i, so B_i=2B_(i+1) union (a_i+2B_(i+1)). The union is disjoint by parity. Since 2^i g stabilizes B, restricting to the zero residue modulo 2^i shows g stabilizes B_i (the lower valuation bits must all be zero). Applying this odd shift to both parity branches shows a_i<=g and
[
(g-a_i)/2,\ (g+a_i)/2\quad\text{both stabilize } B_{i+1}.
]
If a_i<g, put t=(g-a_i)/2>0. Because t stabilizes a module containing zero, t a_i belongs to B_(i+1). Take m_i=2t=g-a_i. Then m_i c_i=2^(i+1)t a_i has exactly the required higher-valuation subset-plus-multiple representation, and 2<=m_i<=g-1. If a_i=g, g itself stabilizes B_(i+1), so take m_i=2 since a_i belongs to B_(i+1). This proves the lemma including the last suffix B_a=N. It avoids the previous factor-two odd-stabilizer loss and requires no bound on g.

## 4. Universal zero-block budget

Now S<=2h0-1 and max c_i<=1.5h0. For every g>=2 we can use m_i<=g. The four terms in 4E C_*/g are bounded as follows:
- H+1 term <=2H(H+1).
- 2P0 term <=4E P0<=H^2.
- max-product term <=4E max c_i+2E<=1.5H^2+2H.
- residual term <=(8-12/g)E h0+(4/g)E^2 <=2H^2. To see the last step, write t=E/H. The normalized expression is 8t(1-t)+[-12t(1-t)+4t^2]/g. For nonpositive bracket use 8t(1-t)<=2; otherwise use g>=2, giving <=2t<=2.

Thus 2^k<2(H+1)^2 in every zero-block case. Together with Section 2 (including small K), universally 2^k<2(H+16)^2. Taking the square root and using integrality, N-2^k=H-1>=floor(2^(k/2)/sqrt(2))-16. QED.

## Status

The mandatory-spacing cutoff improves the nonzero-increment regime, and the two parity-branch stabilizer shifts improve every odd-core substitution. These are independent new lemmas, not numerical observations. Exact N_k and matching asymptotic upper bounds are unresolved. No verified-original-count increment is claimed. Independent review and novelty check requested.
