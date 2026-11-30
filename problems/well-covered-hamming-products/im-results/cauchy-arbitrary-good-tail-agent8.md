# Cauchy tags for arbitrary good tails after a large-degree failed prefix

**Candidate theorem.** Let 2<=a_1<=...<=a_t, b_i=a_i-1, and D_j=sum_{i<=j} b_i. Suppose j>=3 is the last violated recursive inequality, i.e. a_j<=D_{j-1} and a_{j+l}>=1+D_{j+l-1} for all l>=1. If

```
D_j >= 4 max(a_j,5j),
```

then H_t^(t-j+1) is not well-covered. Thus Ma–Vu–Zhang Conjecture 5.6 holds for such last-failure prefixes and arbitrarily long good tails. In particular every uniform failed prefix with at least five factors of alphabet size at least 21, followed by any number of recursively good larger factors, is excluded.

This is a new coding sufficient condition for the converse of [arXiv:2611.03956v1](https://arxiv.org/abs/2611.03956), independent of the earlier finite enumeration. The proof gives a full-size code for the relevant distance, then uses the direct missing-fiber obstruction.

## 1. Systematic code with multiple Cauchy tags

Write m=j, A=a_j, D=D_j, s=t-j, and P=prod_{i<m} a_i. The base parity code consists of all words x=(x_1,...,x_m) with natural integer labels 0<=x_i<a_i satisfying sum x_i=0 mod A. It has size P, since the last coordinate can be chosen uniquely for every prefix, and minimum distance two.

We first construct a code after L=min(s,4m-1) appended coordinates. If L=0 there is nothing to append.

Choose a prime ell with

```
max(A,m+L) < ell < 2 max(A,m+L)
```

by Bertrand's postulate. Since m+L<=5m-1, the theorem's degree hypothesis gives D>=2ell. In F_ell choose distinct coordinate points u_1,...,u_m and distinct pole points z_1,...,z_L, all different from the coordinate points. This is possible because ell>m+L.

For each l=1,...,L define the appended tag

```
T_l(x) = ((sum_i x_i)/A mod (l+1),
          sum_i x_i/(u_i-z_l) in F_ell).
```

The division in the first component is an integer; that in the second is in the field. The tag uses at most (l+1)ell labels. Every good tail alphabet has size

```
a_{m+l} >= 1+2^(l-1)D >= 1+2^l ell >= (l+1)ell,
```

using 2^l>=l+1. Thus all tags fit.

**Distance claim:** the resulting length-(m+L) code has minimum distance at least L+2.

Take distinct base parity words x,y, with integer changes delta_i=y_i-x_i and support size k>=2. Each |delta_i|<A<ell, so each nonzero delta_i is nonzero modulo ell. Put S=sum_i delta_i, a multiple of A. We show that the words have equal tags in at most k-2 of the L positions; this implies total Hamming distance at least k+L-(k-2)=L+2.

* If S is nonzero, then h=S/A is a nonzero integer with |h|<k. Equality of the lth tag forces l+1 to divide h. Among distinct integers l+1>=2 there are at most |h|-1<=k-2 divisors of h. Thus at most k-2 tags can be equal, regardless of the second components.
* If S=0, suppose at least k-1 tags are equal. Select any k-1 such poles. On the k distinct coordinate points of the support, the k-by-k matrix whose rows are the constant function 1 and the k-1 functions 1/(u-z_l) is nonsingular over F_ell. To see this, a linear dependence among rows would give a rational function with simple distinct poles vanishing at all k coordinate points. Multiplication by the product of the k-1 pole factors gives a polynomial of degree at most k-1 with k distinct roots, hence the zero polynomial. Evaluation at the poles forces all reciprocal coefficients to vanish, followed by the constant coefficient. This proves nonsingularity. The delta vector is annihilated by all these rows (the first because S=0, the rest because the selected tag components agree), contradiction since the support changes are nonzero in F_ell.

This proves the distance claim. The code size remains P, attaining the prefix projection bound.

## 2. Generic lifting for the remaining tail

For l>=4m, the existing code has length m+l-1 and minimum distance l+1. Join codewords at exactly that distance. For a fixed word, classify its conflict neighbors by the support of the l+1 changed coordinates; within one support, the minimum distance property forces distinct values in every changed coordinate. Therefore the conflict degree is at most

```
C_l = sum_{i=1}^{m-1} binom(m+l-1-i,l) b_i.
```

The coefficients are decreasing with i, whereas b_i are increasing. Extend the coefficient list by zero at i=m. The reversed Chebyshev inequality and the hockey-stick identity give

```
C_l <= D/m * sum_{i=1}^{m-1} binom(m+l-1-i,l)
    = D/m * binom(m+l-1,m-2).
```

For l=4m, the standard bound binom(n,k)<=(en/k)^k yields

```
binom(5m-1,m-2) <= binom(5m,m) <= (5e)^m < 16^m <= m*2^(4m-1)
```

since m>=3. For successive l, the ratio of these binomial coefficients is (m+l)/(l+2)<2 when l>=4m. Thus by induction

```
binom(m+l-1,m-2) <= m*2^(l-1)  for all l>=4m.
```

Consequently C_l<=2^(l-1)D<a_{m+l}. Greedily color the conflict graph using a_{m+l} colors and append the colors. This increases the minimum distance by one without decreasing the code size. Iterate through all remaining tail factors.

The resulting code has size P and minimum distance s+2, so it is maximum independent in H_t^(s+1) by projection onto its first m-1 coordinates.

## 3. Obstruct well-coveredness

Since the mth inequality fails, a_m<=D_{m-1}. As in [the five-factor manuscript](five-factor-converse-agent8.md), choose a_m distinct coordinate neighbors u_lambda of the all-zero prefix of length m-1. The words (u_lambda,lambda,...,lambda) are pairwise at distance at least s+2 and collectively dominate the whole fiber above that zero prefix within radius s+1. Any maximal extension therefore has at most P-1 words, while the constructed full-size code has P. Hence H_t^(s+1) is not well-covered.

## 4. Sharper parameter version

The sufficient condition D>=4 max(A,5m) is convenient rather than necessary. More generally, pick any cutoff L such that for every later l>L the numerical degree bound C_l<a_{m+l} holds. It is enough to find a prime ell>max(A,m+L) with (l+1)ell<=a_{m+l} for every 1<=l<=L. Then the same Cauchy tags and greedy lifting prove the full-size code. In particular the cutoff need only be as large as the last failure of the explicit sphere-degree bound, not 4m-1.

For one appended factor this includes the quotient-and-prime construction in [the repeated-alphabet manuscript](repeated-alphabet-and-uniform-composite-agent8.md). It extends that method to arbitrarily many tags by assigning distinct quotient moduli and using nonsingular Cauchy rows for the zero-wrap case.

This theorem does not cover all smaller-degree prefixes. Independent mathematical reviews and comprehensive novelty assessment pending; no verified original-solution count increment.
