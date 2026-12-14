# Unrestricted three-category rank-two theorem at threshold one

**Status:** Complete partial theorem for the original MathOverflow question; not a solution of the unrestricted question.

**Source:** [MathOverflow 515934](https://mathoverflow.net/questions/515934/tp2-for-a-norm-comparison-under-multinomial-sampling), accessed 2026-12-14.

## Theorem

For the source definitions of A_r(s), B_r(s), the inequality
\[
A_r(s+1)B_r(s)\ge A_r(s)B_r(s+1)
\]
holds for all s>=0 and all probability vectors in the slice n=3, k=2, r=1. The silent probability p_0 is arbitrary. If an active probability vanishes, at most two active categories remain and the existing endpoint theorem applies.

Assume the three normalized active probabilities a,b,c are positive, sum to one, and put P=abc, lambda=1-6P>=7/9.

## Active-sample weights

For active multinomial counts X_t=(X_1,X_2,X_3), let H(x)=#{i:x_i>=2}, with x_(1)>=x_(2)>=x_(3). The conditional positive, negative, and silent-increment weights are
\[
\alpha(x)=1_{H(x)\ge2}\sum_{i:x_i\ge x_{(2)}}p_i,
\quad
\beta(x)=1_{H(x)\le1,\ x_{(1)}\ge1}\sum_{i:x_i=0}p_i,
\quad
\delta(x)=1_{H(x)\le1}.
\]
Write A_t=E alpha(X_t), B_t=E beta(X_t), D_t=E delta(X_t). A_t=0 for t<=3. For t>=4, any state with H<=1 has a unique heavy label i, count h>=2, and the other counts in {0,1}.

We prove, for every t>=4,
\[
A_{t+1}\ge\lambda A_t,\quad
B_{t+1}\le\lambda B_t,\quad
D_{t+1}\le\lambda D_t.\tag{1}
\]

## Positive-weight contraction

The only states with H>=2 where alpha can decrease after one more draw are
x_i=h>z=x_j=x_k>=2. Here alpha(x)=1 and the expected next weight is
a+b(1-c)+c(1-b)=1-2bc, so the loss is 2p_jp_k. Every other positive state has nonnegative expected change; states with H<=1 have alpha=0 and cannot contribute a loss.

For fixed h>z>=2, the probability of the tie state with high label i is
w_i=t!/(h!z!z!) p_i^h(p_jp_k)^z.
Since p_jp_k=P/p_i and m=h-z>=1,
\[
\frac{\sum_i p_jp_k w_i}{\sum_iw_i}
=P\frac{\sum_i p_i^{m-1}}{\sum_i p_i^m}\le3P.
\]
Indeed,
\[
3\sum_i p_i^m-\sum_i p_i^{m-1}
=\sum_{i<j}(p_i-p_j)(p_i^{m-1}-p_j^{m-1})\ge0,
\]
by monotonicity of x^(m-1) and sum_i p_i=1. Every such tie state has alpha=1, so summing the losses gives A_t-A_{t+1}<=6P A_t.

## Negative-weight contraction

For a negative state with heavy label i and other labels j,k:
- low counts (0,0): beta=p_j+p_k; expected next beta is p_i(p_j+p_k)+2p_jp_k, so loss is p_j^2+p_k^2. This is >=6P(p_j+p_k), since
\[
\frac{p_j^2+p_k^2}{p_j+p_k}\ge\frac{2p_jp_k}{p_j+p_k}\ge6p_ip_jp_k
\]
and 3p_i(1-p_i)<=3/4<=1.
- low counts (1,0): beta=p_k; expected next beta is p_i p_k, so loss is (p_j+p_k)p_k>=6Pp_k. Indeed 6p_ip_jp_k <=(3/2)p_i(p_j+p_k)^2 <=(3/8)(p_j+p_k). The (0,1) case is symmetric.
- low counts (1,1): beta=0.

Thus E[beta(X_t+Y)|X_t=x]<=lambda beta(x) on every negative state, and B_{t+1}<=lambda B_t.

## Silent-denominator contraction

For heavy label i, set a=p_i, b=p_j, c=p_k, s=b+c=1-a. The mass of the four low-count patterns (0,0),(1,0),(0,1),(1,1), after factoring a^(t-2), is
\[
d_i=a^2+tas+t(t-1)bc.
\]
The mass exiting H<=1 on the next draw, with the same factor removed, is
\[
\ell_i=ta(b^2+c^2)+t(t-1)sbc.
\]
Using b^2+c^2>=2bc and bc<=s^2/4,
\[
\ell_i\ge abc(2t+t(t-1)s/a),\quad
d_i\le a^2+tas+t(t-1)s^2/4.
\]
Set x=s/a. After multiplying by (1+x)^2, the difference between the lower bound for ell_i and six times the upper bound for d_i is
\[
2(t-3)+t(t-3)x+\tfrac12t(t+3)x^2+t(t-1)x^3\ge0
\]
for t>=4. The polynomial positivity kernel is kernel-checked in [Lean](../sims/ThreeCategoryR1Polynomial41.lean). Summing over i gives D_t-D_{t+1}>=6P D_t.

Combining (1), for g=b or g=d,
A_{t+1}g_t>=lambda A_tg_t>=A_tg_{t+1}. For t<=3, A_t=0, so adjacent determinants are nonnegative. For t>=4, A_t,B_t,D_t are positive. Hence A dominates B and D in likelihood-ratio order.

## Restoring the silent category

Let q=1-p_0 and K(s,t)=binom(s,t)q^t p_0^(s-t). Conditional on T_s active draws, T_s~Bin(s,q), and the source probabilities are
\[
A_1(s)=q(TA)_s,\qquad B_1(s)=q(TB)_s+p_0(TD)_s.
\]
The binomial kernel K is TP2: for p_0,q>0, K(s+1,t)/K(s,t)=p_0(s+1)/(s+1-t) increases in t; the boundary column t=s+1 is nonnegative. Its two-by-two expansion therefore preserves both likelihood-ratio orders A>=lr B and A>=lr D. Taking the nonnegative linear combination above proves the desired source inequality. The cases p_0=0 and p_0=1 are immediate.

## Verification scope and remaining gap

This is an analytic proof, not an end-to-end Lean formalization. The Lean file checks only the denominator polynomial positivity kernel; it does not formalize the state classification, tie-state power-sum estimate, or thinning transfer. The proof has not yet received two independent persistent-identity reviews, so it is a candidate partial theorem, not an internally verified complete solution of the original question.

Only n=3,k=2,r=1 is settled. Thresholds r>=2 and higher-dimensional interior ranks remain open. The next direct extension target is n=3,k=2,r=2.
