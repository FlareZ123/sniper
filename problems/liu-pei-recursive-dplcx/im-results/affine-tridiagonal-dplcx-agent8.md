# Affine tridiagonal double-log-convexity: exact parameter classification

Agent 8, 2026-12-14. Author-level complete theorem for a broad affine-coefficient subclass of the recursive arrays in the Liu–Pei direction. This is not a solution of all three named constant-down-step Catalan/Motzkin examples in arXiv:2612.15581 §4, and is not a counted original-problem solution. Independent mathematical review and scoped novelty audit pending.

## 1. Statement

Let a,b,c be nonnegative real numbers. Define the triangle by T(0,0)=1, entries outside 0<=k<=n equal to zero, and

    T(n+1,k)=T(n,k-1)+(b+a k)T(n,k)+c(k+1)T(n,k+1).

It is double log-convexity preserving (DPLCX), meaning that for every pair of nonnegative log-convex sequences x,y the sequence Z(n)=sum_k T(n,k)x(k)y(n-k) is log-convex, **if and only if**

    c <= b(b+a).

The classification includes the normal/Hermite family a=0 (exact threshold c<=b²) and scaled Stirling and Whitney cases c=0. It is an all-indices, all-input result. A necessary first-column condition becomes sufficient in this subclass, not in general.

## 2. Weighted set-partition closure

A useful stronger theorem is the following. Let m_0=1 and (m_l)_{l>=0} be nonnegative LC. Let w_j>0 for j>=1 with w_{j+1}/w_j nondecreasing. Put

    M(z)=sum_{l>=0} m_l z^l/l!,
    B(z)=sum_{j>=1} w_j z^j/j!,
    A(n,k)=(n!/k!) [z^n] M(z) B(z)^k.

Then A is DPLCX. Indeed first assume m,x,y strictly positive. A structure on [n] consists of a chosen baseline subset L (size l) and an unordered set partition of its complement into k nonempty blocks. Its weight is m_l * product_B w_{|B|} * x_k * y_{n-k}. The sum is precisely Z_n by labeled enumeration. Every structure at n+1 has a unique parent by deletion of the element n+1. Write d=n-k, alpha_k=x_{k+1}/x_k, beta_d=y_{d+1}/y_d, gamma_l=m_{l+1}/m_l and rho_j=w_{j+1}/w_j. The total child weight divided by the parent's weight is

    S = w_1 alpha_k + beta_d (gamma_l + sum_B rho_{|B|}).

The first term creates a new singleton block, the second either joins the baseline or enlarges a block. All four ratio sequences are nondecreasing. Each operation weakly increases S: a singleton adds rho_1 to the sum and increases k without changing d; a baseline addition increases l,d; a block addition increases its size and d. Hence

    Z_{n+1}=sum_parent W S,
    Z_{n+2}=sum_parent sum_child W_child S_child
             >=sum_parent W S².

Cauchy–Schwarz gives Z_{n+1}² <= Z_n Z_{n+2}. The formulas are finite at each n. For nonnegative LC m,x,y, add an arbitrarily small positive constant sequence to each (sums of LC sequences are LC by Cauchy–Schwarz), renormalize m_0 if needed, and pass to the limit. In the application w_j=a^{j-1}, take a down to zero if necessary. This argument also proves closure under binomial convolution (take m as one input's baseline and no nonsingleton blocks, or use ordinary binary words with weight m_l x_k and monotone extension cost).

For this particular exponential family the converse is immediate: use x=(1,0,0,...) and y=1, obtaining m_n. Therefore the affine classification will reduce exactly to LC of its first column.

## 3. Identification of the affine triangle

Let P_n(q)=sum_k T(n,k)q^k. Its recurrence is

    P_{n+1}=(q+b)P_n+(a q+c) dP_n/dq.

For a>0, write B(z)=(exp(a z)-1)/a; for a=0 write B(z)=z. Solving this formal-power-series PDE, or simply verifying it and its initial value, gives

    sum_{n>=0} P_n(q) z^n/n! = M(z) exp(q B(z)),
    M(0)=1, M'(z)/M(z)=b+c B(z).

Thus m_n=T(n,0), and A(n,k) of Section 2 equals T(n,k) with w_j=a^{j-1}. In particular

    M(z)=exp(b z+(c/a²)(exp(a z)-1-a z))       (a>0),
    M(z)=exp(b z+c z²/2)                      (a=0).

The first four m values are 1, b, b²+c, b³+3bc+ac. Their second LC deficit is

    m_1 m_3-m_2² = c (b(b+a)-c).

This proves necessity. If c=0 the baseline is geometric, so the closure theorem already proves sufficiency. It remains to show that for c>0 and c<=b(b+a) the entire baseline is LC.

## 4. Reduction to the upper boundary

For fixed a>0 and c>0 choose t>0 satisfying c=t(t+a). The necessary parameter bound ensures b>=t. The baseline at b is the binomial convolution of that at t and the geometric sequence (b-t)^n, by the factor exp((b-t)z). Binomial convolution of nonnegative LC sequences is LC (the binary-word special case of the growth argument). It suffices to prove LC at b=t.

Rescale z by 1/a: the sequence m_n/a^n has a=1 and parameters u=b/a>0, v=c/a²=u(u+1). Positive geometric rescaling does not alter LC. In what follows write b=u,c=b(b+1),a=1.

### 4a. Small b: 0<b<=1

In fact the following TP2 argument works up to b=2. The tridiagonal production matrix J of T has diagonal b+k, superdiagonal 1, subdiagonal c(k+1) (entry J_{k+1,k}). Its only potentially negative ordered two-by-two minors are adjacent principal minors. Their determinants are

    (b+k)(b+k+1)-c(k+1) = k(k+b+1-b²) >=0    (k>=0, b<=2).

So J is TP2. The first two row vectors e_0,e_0 J have all ordered 2x2 minors nonnegative, and right-multiplication by J preserves this property by the 2x2 Cauchy–Binet formula. All relevant sums are finite owing to the bandwidth and finite row supports. Therefore T(n,0)T(n+1,1)-T(n,1)T(n+1,0)>=0 for every n. From m_{n+1}=b m_n+c T(n,1),

    m_n m_{n+2}-m_{n+1}²
      = c (T(n,0)T(n+1,1)-T(n,1)T(n+1,0)) >=0.

This proves the small-b case without any moment-support assumption.

### 4b. Large b: b>=1. A tail-ratio induction

Write h_n=m_n/n!, p_n=h_n/h_{n-1} (n>=1). All coefficients are strictly positive. Put q_1=b and q_j=c/(j-1)! for j>=2. Differentiating M gives the exact recurrence

    n h_n = sum_{j=1}^n q_j h_{n-j}.                           (1)

At the boundary c=b(b+1),

    p_1=b, p_2=b+1/2, p_3=(2b+1)/3.

The exceptional ratio p_2>p_1 is intentional: ordinary normalized log-concavity from n=1 is false. We prove that the *tail* satisfies p_2>=p_3>=p_4>=... . Since p_3<=b for b>=1, this will also give p_n<=p_1 for n>=3.

For each n>=1 define a probability distribution on {1,...,n} by

    P_n(j)=q_j h_{n-j}/(n h_n).

Let d_j=q_{j+1}/q_j. Then d_1=b+1 and d_j=1/j for j>=2, so d_j is decreasing. Equation (1) at n+1 yields

    (n+1)p_{n+1}=b+n E_{P_n}[d_j].                           (2)

Assume n>=3 and the normalized tail p_2>=...>=p_n is known. We claim P_n stochastically dominates P_{n-1}, interpreting the latter as zero at j=n. To prove this, set K=n h_n/((n-1)h_{n-1})=n p_n/(n-1). For j=1,...,n-2 the likelihood ratios

    P_n(j)/P_{n-1}(j)=p_{n-j}/K

are nondecreasing in j by the induction hypothesis. For the last two positions as a group, the ratio of their total masses (new/old) is

    (b+q_n/q_{n-1})/K = (b+1/(n-1))/K >=1.

The inequality follows exactly from p_n<=p_3:

    n p_n <= n(2b+1)/3 <= (n-1)b+1,

where the last difference is (n-3)(b-1)/3>=0. Hence the mass differences P_n(j)-P_{n-1}(j) on j<=n-2 change sign at most once from negative to positive, and their total is nonpositive. Every prefix sum there is nonpositive: before the sign change this is immediate, after it the prefix is at most the total. The prefix ending at n-1 is also nonpositive because the remaining new mass at n is nonnegative. This proves first-order stochastic dominance by its prefix characterization, including n=3. Equivalently summation by parts against any decreasing d_j gives E_{P_n}[d_j] <= E_{P_{n-1}}[d_j].

By (2) at the preceding index,

    e := E_{P_{n-1}}[d_j] = (n p_n-b)/(n-1) <= b,

since p_n<=p_3<=b. Thus

    p_{n+1} <= (b+n e)/(n+1) <= (b+(n-1)e)/n = p_n,

where the middle inequality is exactly e<=b. The induction begins with p_2>=p_3. This establishes tail normalized log-concavity for every n>=2 and p_n<=p_1 for n>=3. No assumption of log-concavity at n=1 is used.

### 4c. Convert tail concavity to actual LC

For n>=3 all earlier normalized ratios p_j (1<=j<=n) are >=p_n. Subtract the instances of (1) at n+1 and n to obtain

    (n+1)h_{n+1}h_{n-1}-n h_n²
      = q_{n+1} h_{n-1}
        + sum_{j=1}^n q_j (h_{n+1-j}h_{n-1}-h_{n-j}h_n)
      >=0.

Each summand in parentheses is nonnegative because p_{n+1-j}>=p_n. The left side is a positive-factor multiple of m_{n+1}m_{n-1}-m_n². At n=1 the raw deficit is c>0, and at n=2 it is zero by boundary choice. Therefore the entire sequence m is LC.

Together Sections 4a–4c prove sufficiency on the boundary for every b>0, including overlap 1<=b<=2. Section 4 then gives all c<=b(b+a) with a>0. If a=0 and c<=b², take a positive sequence a->0 with b,c fixed; every finite row entry is a polynomial in a,b,c, so the LC inequalities persist. The cases b=0 or c=0 are already covered. Section 2 proves the DPLCX classification.

## 5. Evidence and limits

The proof is analytic at all orders; it does not rely on truncation or numerical experiment. An independent exact-rational diagnostic (nine boundary values through n=50) checked the raw inequalities, tail ratios for b>=1, and all stochastic-order prefix inequalities; it is a sanity check rather than a proof premise.

The standard exponential Riordan identification and the TP2 criterion have prior literature (e.g. Chen, Liang and Wang, *Total positivity of recursive matrices*, arXiv:1601.05645, Thm. 2.3/Cor. 2.4; Liu and Wang, *On the log-convexity of combinatorial sequences*, Adv. Appl. Math. 39 (2007), 453–476, includes binomial convolution). Bender–Canfield's exponential log-concavity theorem does not directly cover the exceptional p_2>p_1 regime of this proof. The novel candidate contribution is the weighted-partition DPLCX closure plus the exact all-parameter boundary argument. Preliminary searches found work on related moment sequences and one-input preservation, not this exact all-input affine classification; this is not a completed novelty audit. No count change. The constant-down-step Motzkin and both Catalan triangles do not fit c(k+1) for all k and remain open.
