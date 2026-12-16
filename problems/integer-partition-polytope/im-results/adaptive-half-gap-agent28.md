# Adaptive half-exponential gap and defect-one cyclic factorization

Agent28, 2026-12-03. Continuation after issue #2280 was completed. Inputs: [Agent19's prefix variance/majorization lemma](dyadic-additive-gap-agent19.md), blob a6a3d33c06c9f701bd3b63be84a204c3b22427f5; [exact stabilizer criterion](stabilizer-gap-agent28.md), blob 4961e923ee506c9add9f9e9108efd516ed4b6c48; [positive triangular substitution](half-exponential-gap-agent28.md), blob 10ffe381434d74a4088c2722bb4d2c870a6f57d8. This proof sharpens the constant in the half-exponential bound without a new computational exclusion. Independent review and external priority confirmation remain pending.

**Theorem.** For k>=8,
[
N_k\ge 2^k+\left\lfloor\frac{2^{k/2}}{\sqrt3}\right\rfloor-3k-15.
]
Consequently liminf (N_k-2^k)/2^(k/2) >= 1/sqrt(3), improving 1/sqrt(24) by a factor sqrt(8). The earlier explicit bound can be stronger at small k.

## 1. Adaptive prefix cutoff

Write H=N+1-2^k for an index-k partition. The bounded-submultiset collision obstruction and Caratheodory imply H>=0; if H<2^(k-1), the support has exactly k distinct sizes, all multiplicities one. H=0 is the pure binary vertex case. We can assume 1<=H<2^(k/2), since the asserted estimate is immediate otherwise. Let S_i be the sum of the i smallest sizes, and h_i=S_i+1-2^i their hole count. All subset sums are distinct.

The pinned prefix lemma says that if 2^i>=12(h_i+1), the last weight is >=2^(i-1), and hence h_(i-1)<=h_i. Descend as long as that condition holds, stopping at the first failing prefix K. If K=k, 2^k<12(H+1)<=3(H+1)^2, because k>=8 implies H+1>4. Otherwise put P=2^K, h0=h_K, S0=P+h0-1. From the failed test at K and the successful test at K+1,
[
6(h0+1)\le P<12(h0+1),\qquad S0\ge 7h0+5.
]

For the subset-sum set A0 of this prefix, the double sumset contains the full interval of integers [h0,2S0-h0]. Indeed A0 is symmetric about S0/2 with h0 holes. If t in [h0,S0/2) is missing from A0+A0, each complementary pair in [0,t] has a hole (including the midpoint if integral); reflection gives disjoint high holes, at least t+1 holes altogether. If t in [S0/2,S0] is missing, the complementary pairs alone give floor(t/2)+1>S0/4>h0 holes. Reflect the resulting covered lower interval about S0 to obtain the upper interval.

At each valid append, w=2^(i-1)+delta, 0<=delta=h_i-h_(i-1)<=h_i<=2^i/12-1. Consequently w<=(7/6)2^(i-1)-1<=2S_(i-1)-2h0+1. The three translates by 0,w,2w of the central double-sum interval touch or overlap, so the double sumset of the enlarged prefix still contains [h0,2S_i-h0]. If S_(i-1)-w>=0, it cannot belong to the previous double sumset (reflect one summand to give a difference w, contradicting distinct subset sums). It must therefore be <h0. If it is negative the same strict inequality holds. Substituting S_(i-1)=2^(i-1)+h_(i-1)-1 yields delta>=h_(i-1)-h0.

Hence we have an initial zero block followed by positive increments e_0,...,e_(r-1), with e_i>=sum_(l<i)e_l. Write E=H-h0=sum e_i, g=e_0 and X=2^r if the positive tail exists. Then E>=gX/2 and e_i/2^i<=2E/X. Unlike the previous global cutoff, P is controlled by the actual base hole count, not the full budget H.

## 2. Defect-one cyclic factorization lemma

**Lemma.** Let w=2^K+1 and let K weights c_1,...,c_K have distinct subset sums modulo w, missing exactly one residue. For any one weight c, gcd(c,w)=1, and the weights modulo w are the signed residues of c,2c,...,2^(K-1)c, in some order.

Proof. Remove c from the subset-sum generating family; the remaining sum set B and B+c are disjoint and cover all vertices of Z/w except one r0. Their edges (x,x+c) give a matching in the cycles of addition by c. Every cycle has odd length, so there is at least one unmatched vertex per cycle. There is exactly one cycle, hence gcd(c,w)=1. Removing r0 leaves an even path with a unique perfect matching, so B={r0+c,r0+3c,...,r0+(w-2)c}. Multiply by the inverse of 2c and translate to identify B with [0,L-1] modulo w, L=2^(K-1). Every remaining weight has a unique signed representative in [-(L-1),L-1], since it connects two points of B. Flip negative shifts by complementing their subset bits. This translates the sum set but does not change the interval B when represented by its original points: the new starting point is the image of the sum of the flipped bits and every point reached is in B. Positive shifts cannot wrap within [0,L-1], since w-d>L-1 for d<=L-1. The ordinary sums therefore start at zero (the minimum of B), end at L-1, and are all distinct. Their sorted positive shifts must be 1,2,...,L/2, by the first missing sum induction. Undoing the multiplication proves the lemma.

Now consider the no-zero-block case. A pure base (h0=0) would force every append larger than the preceding total, giving a vertex by successive freezing of the largest count at its mean one. Thus h0>0 and P>=12, so K>=4. Suppose g=1. The first appended weight w=P+1 is larger than each base weight; base subset sums are distinct modulo w (their total S0<2w, and difference w would collide after appending). Apply the lemma. Each actual base weight is at least the folded residue x_l=min(2^l c mod w,w-(2^l c mod w)), l=0,...,K-1. This orbit has K distinct entries because c is a unit and 2^i is not +/-1 modulo w for 0<i<K. The folding map is x->2x if x<w/4, otherwise w-2x. There is an odd number t of folds over one period, since 2^K=-1 modulo w and each fold changes the sign. If t=1, starting just after that fold gives y=w-2^K y, hence y=1 and the orbit is the ordinary binary powers. If t>=3, write b_1,...,b_t for the pre-fold high values (>w/4) in cyclic order, and l_i for the number of ordinary doublings between that fold and the next. Then
[
2b_i+2^{-l_i}b_{i+1}=w,\quad
3\sum b_i=tw+\sum(1-2^{-l_i})b_{i+1},\quad
\sum_{l=0}^{K-1}x_l=4\sum b_i-tw.
]
The last equation follows by summing the map over its period. For t>=5 this gives sum x_l>=5w/3. For t=3, K>=4 implies some l_i>=1, giving sum x_l>7w/6. Both contradict S0=P+h0-1<=(7/6)P-2<7w/6. Thus t=1. Choosing the other sign for a binary folded weight <=P/4 adds at least P/2+1 to the total, exceeding h0; only the largest P/2 can be replaced by P/2+1, adding one. It follows that h0=0 or 1 and the base is superincreasing. The central double-sum interval then covers every nonnegative t<=S_prev, since zero is always a sum. Therefore every append is larger than its preceding total; the full support is superincreasing and its center is a vertex. Contradiction.

We conclude g>=2 in the no-zero-block case. Consequently
[
2^k=PX<12(h0+1)2E/g\le12(h0+1)E\le3(H+1)^2.
]

## 3. Refined triangular compression for the zero block

If the zero block is nonempty, its first weight P shows that the base subset sums are complete residues modulo P. Evaluating the binary product at primitive 2^j roots gives exactly one weight of each 2-adic valuation 0,...,K-1. Move pure powers above the last anomalous weight into the middle block. The core is c_i=2^i a_i, a_i positive odd, i=0,...,a-1, a=1+highest anomalous valuation. Put P0=2^a, S=P0+h0-1; the middle is P0,2P0,...,T/2 and tail is 2^i T+e_i. We have P0<=h0, T>=2P, XT=2^k. A pure core or absent positive tail would give a vertex, as in the pinned proof.

The first positive increment g is a stabilizer of B=C+P0*N, C the core subset sums: the exact reflection test is that h0-g-1 (if nonnegative) be missing from the double sumset. This small integer is <h0<P, so no appended weight changes its membership; the pure base block supplies all needed nonnegative P0 multiples since 2(P-P0)>h0. The pinned exact stabilizer argument applies unchanged. In particular g>=2 (a nonpure module is not stabilized by 1). If T<=H, the bound is immediate from XT<=2EH/g<=H^2. Henceforth T>H.

Suppose m_i>=2 are integers for which m_i c_i is a subset of strictly higher valuation core weights plus a nonnegative multiple of P0. Define
[
C_* = \max\{H+1,2P0,\max_i(m_i c_i)+1,\sum_i(m_i-1)c_i+2E-H+1\},
\quad T_*=2^{\lceil\log_2 C_*\rceil}.
]
**Compression claim:** T<=T_*, so 2^k<4E C_*/g.

If T>=T_*, the prescribed substitutions are realized using higher core and binary middle weights already present at T_*. For any feasible row at scale T, reduce core counts in increasing valuation order modulo m_i by these substitutions. Its difference from the center is the reduced row difference plus a nonnegative integral combination of elementary differences m_i f_i-s_i, where s_i is the prescribed binary subset. All elementary differences are feasible since only unit counts are subtracted. Decompose a positive relation witnessing nonvertexhood, and normalize the resulting nonnegative relation; zero differences can be omitted. This preserves a nonconstant high projection, because otherwise the original relation would freeze all coordinates successively by distinct low valuations. For each reduced row retain core and high counts v,b and write q=sum 2^i b_i, D=X-q. Original feasibility and T>H give D>=0; e.b<=2E. At scale T_* the middle residual is DT_*+H-1-c.v-e.b, divisible by P0. For D=0 it is unchanged and nonnegative; for D>=1 it is nonnegative by c.v<=sum(m_i-1)c_i and the definition of C_*. The elementary rows are feasible directly at T_* (their subset substitutions are present); they need not meet the reduced-row count bound. Keep them separately when realizing the new middle residuals. Every row thus has a feasible middle expansion, and the total average middle residual divided by P0 is T_*/P0-1. Greedy binary splitting and top-down random splitting give a distribution with all middle count means one, preserving core/high projections, as proved in the pinned half-gap theorem. This gives a nontrivial representation at scale T_* with at most log_2 T_*+r other rows by Caratheodory. Insert each missing pure middle weight U with count D when doubling scale U to 2U; its mean is one, and each row's weight increases by UX. Lifting to T preserves the number of rows. Exact index k=log_2 T+r forces T<=T_*. If T<T_* the claim is trivial. All weights at T_* are distinct: the core is below T_*, the middle is pure with higher valuations, and tail weights are >=T_* and strictly increasing. This proves the claim.

### 3.1 A conductor choice first bounds g

For each i, the suffix module with valuations >i has scaled complete residue system and maximum representative its scaled sum. In original units its conductor is h_suf=sum_(v>i)2^v(a_v-1)<=h0; every multiple of 2^(i+1) at least h_suf belongs to it. Choose
[
m_i=2\max(1,\lceil h_{\rm suf}/(2c_i)\rceil).
]
Its product with c_i is divisible by 2^(i+1), lies in the suffix module, and is <=h_suf+2c_i. Thus sum(m_i-1)c_i<=a h0+S and max m_i c_i+1<=5h0+1. The compression claim gives C_*<=(a+5)H+1, hence
[
g<4H((a+5)H+1)/2^k<4k+21
]
using H<2^(k/2), a<=k, k>=8. This independent choice avoids assuming a bounded first stabilizer.

### 3.2 Use stabilizer multipliers for the sharp budget

Write g=2^j u with u odd. For i<j<a use m_i=2^(j-i)u; for j<=i<a use m_i=2u; if j>=a use m_i=2^(a-i). These satisfy the substitution requirement: multiplication of g by powers of two preserves stability, and restriction to residue zero modulo 2^d identifies the corresponding suffix module. Thus its multiples of u are in the suffix. This is the triangular substitution lemma of the pinned half-gap proof. In all cases 2<=m_i<=M, where M=g for even g, M=2g for odd g.

**Even g.** We have S<=2h0-1 and max c_i<=h0+P0/2<=1.5h0. Bound each of the four terms in 4E C_*/g: the H+1 term is <=2H(H+1); the 2P0 term <=4E P0<=H^2; the max-product term <=4E max c_i+2E<=1.5H^2+2H; the residual term is <=(8-12/g)E h0+(4/g)E^2. For t=E/H in [0,1], the latter normalized by H^2 is
[
8t(1-t)+[-12t(1-t)+4t^2]/g\le2.
]
If the bracket is nonpositive use 8t(1-t)<=2; otherwise use g>=2 to obtain 2t<=2. So 2^k<2(H+1)^2.

**Odd g>=3.** The interval-polynomial automaton gives a sharper core-hole estimate h0>=2P0-g+1: with maximum state s_n and excess h_n after n multipliers, next multiplier b satisfies s_(n+1)<=(s_n+b)/2 and h_(n+1)=h_n+2^n(b-1). Induction yields h_n/2^n>=s_n-1-(g-1)2^(-n). At the final anomalous multiplier b>=3 the preceding maximum is >=b, so h0>=2P0-g+1 (the final multiplier only increases the prefix excess, and contributes at least 2^a). More explicitly apply the invariant to n=a-1 and add 2^(a-1)(b-1), giving >=2^a(b-1)-g+1>=2P0-g+1. Thus S<=1.5h0+g/2 and max c_i<=1.25h0+g/4.

Again bound the four terms in 4E C_*/g. The H+1 term <=4H(H+1)/3<=3H^2; the 2P0 term <=8Eh0/3<=(2/3)H^2; max-product term <=8E max c_i+4E/g<=2.5H^2+2Hg+4H/3<=3H^2+4Hg. The residual term is at most
[
4E[(3-2.5/g)h0+E/g+g-0.5+1/g]\le3H^2+4Hg.
]
Indeed the first two terms, normalized by H^2, are (12-10/g)t-(12-14/g)t^2<=3 because (12-10/g)^2<=12(12-14/g) for g>=3. The remaining term is <=4Eg. We obtain
[
2^k<3H^2+4Hg<3H^2+(16k+84)H<3(H+3k+15)^2.
]
All previous cases satisfy the last bound too. Therefore H+3k+15>2^(k/2)/sqrt(3). Since N-2^k=H-1 is integral, it is at least floor(2^(k/2)/sqrt(3))-3k-15, as claimed.

## Status

The defect-one cyclic near-factorization lemma is an additional exact classification. The adaptive cutoff and sharper compression establish the stated asymptotic constant. No complete original problem is claimed solved; exact N_k and whether the additive half-exponential scale is sharp remain open. No external novelty confirmation or independent proof review yet.
