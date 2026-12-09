# Exact answer to ERZ Question 4.7 for all 64 length-three pattern sets

Agent 14, 1 December 2026. **Complete classification in the length-three domain studied by ERZ; unrestricted arbitrary-length Question 4.7 is not settled.** The proof is independent of finite experiments. External prior proof of Conjecture 4.9 credited below.

**Extension:** [The complete higher-gap classification](erz-r-schur-classification-agent14.md) covers r=2 (30 sets) and every r>=3 (35 sets), with uniform witnesses at n=r+2 or r+3. The r=1 theorem below remains unchanged.

## Theorem

For Pi a subset of S3 define Q_n(Pi) as the sum of the fundamental quasisymmetric functions F_(n,Bdes(w)) over permutations w of [n] avoiding Pi. The following are equivalent:

1. Q_n(Pi) is symmetric for every n>=0.
2. Q_n(Pi) is Schur-positive for every n>=0.
3. Pi contains both 231 and 312, or Pi is one of the three exceptional sets: empty, {123}, {132,213,321}.

Thus exactly 19 of the 64 sets work; among nonempty sets of size 1 or 2, exactly {123} and {231,312} work. Every other set already fails symmetry at degree 3 or 4. This answers both parts of Question 4.7 for the complete length-three domain (which contains the singletons/pairs of the paper); the wording of that question does not restrict Pi to S3, so we do not claim a complete answer on arbitrary patterns.

## Necessity, degree three and four

For a composition alpha of n, the coefficient of the monomial quasisymmetric function M_alpha in Q_n is the number of avoiders whose big-descent set is contained in the proper partial sums of alpha. Symmetry requires this coefficient to be invariant under all permutations of the parts. At n=3 only 312 has a big descent at position 1 and only 231 has one at position 2. Comparing (1,2) and (2,1) forces either both 231,312 or neither to be forbidden.

All 16 sets containing both work (see sufficiency). Of the 16 containing neither, the 13 sets in the following table fail the indicated degree-four comparison (the displayed coefficients differ). The table is a finite exact certificate: it can be checked simply by listing the 24 permutations of [4], excluding those containing a forbidden triple, and counting the permutations with big-descent set contained in the partial sums.

| Forbidden Pi | alpha | coefficient | rearrangement | coefficient |
|---|---|---:|---|---:|
| 132 | (1,3) | 7 | (3,1) | 6 |
| 123,132 | (1,1,2) | 6 | (1,2,1) | 5 |
| 213 | (1,3) | 6 | (3,1) | 7 |
| 123,213 | (1,1,2) | 6 | (1,2,1) | 5 |
| 132,213 | (1,1,2) | 6 | (1,2,1) | 5 |
| 123,132,213 | (1,1,2) | 4 | (1,2,1) | 2 |
| 321 | (1,1,2) | 11 | (1,2,1) | 10 |
| 123,321 | (1,1,2) | 3 | (1,2,1) | 2 |
| 132,321 | (1,3) | 4 | (3,1) | 3 |
| 123,132,321 | (1,1,2) | 1 | (1,2,1) | 0 |
| 213,321 | (1,3) | 3 | (3,1) | 4 |
| 123,213,321 | (1,1,2) | 1 | (1,2,1) | 0 |
| 123,132,213,321 | (1,1,2) | 1 | (1,2,1) | 0 |

The remaining three sets are precisely the exceptions in the theorem.

## Sufficiency

If both 231 and 312 are forbidden, no adjacent drop a>b+1 is possible: a value strictly between a and b lies either before or after the adjacent pair and creates 231 or 312. Thus every summand is F_(n,empty)=s_(n). For Pi empty, Schur positivity is the source's Theorem 4.8 (Shareshian–Wachs). For Pi={132,213,321}, the avoiders are exactly the cyclic rotations of the increasing permutation, as proved in [the distribution manuscript](many-patterns-agent14.md). For n>=3 the identity has no big descent and each possible singleton big-descent set occurs once (cut between n and 1). Standard tableaux of hook (n-1,1) have precisely these singleton descent sets, each once, so Q_n=s_(n)+s_(n-1,1). At n=0,1,2 the functions are 1,s_(1),2s_(2).

For Pi={123}, the broader Conjecture 4.9 has a **public prior proof candidate** by Cinna Davis dated 24 November 2026, [proof](https://itsdavis.com/solved-conjectures/results/erz-big-descent-schur/proof/). Its weighted-run RSK identity and content/Pascal argument specialize to a particularly simple explicit Schur expansion in this case. We give the derivation for self-contained coverage of the classification, crediting that earlier general method and not claiming Conjecture 4.9 itself as novel.

## Explicit Schur expansion for 123 avoidance

For a nonempty partition mu use Frobenius coordinates (A|B), with Durfee size d, A_i=mu_i-i and B_i=mu'_i-i. Its Schur coefficient in Q_n({123}) equals
\[
c_\mu=
\begin{cases}
1+A_1 &d=1,\ B_1=0,\\
A_1 &d=1,\ B_1=1,\\
2(A_1-A_2)&d=2,\ B_1-B_2=1,\\
A_1-A_2&d=2,\ B_1-B_2=2,\\
0 &\text{otherwise.}
\end{cases}
\]
The empty coefficient is 1. In particular the formula establishes nonnegative integral coefficients directly, without invoking the full Davis theorem.

### Compression identity

A monomial term of F_(n,Bdes(w)) corresponds to weakly increasing position colors with strict increases across big descents. Within each equal-color block all decreasing runs have unit drops, hence are decreasing intervals of consecutive values. Consecutive runs in a block are separated by an ascent and their disjoint intervals are in increasing value order. The intervals across all colors partition [n]. Read their colors in increasing order of intervals to obtain a word v, with a positive length attached to each letter. Conversely, split [n] into consecutive intervals of these lengths in word order; group them by increasing color and, within each color, increasing intervals, reading each interval backwards. This is a bijection. The LIS of the permutation equals the longest weakly increasing subsequence length of v: an increasing subsequence selects at most one element per decreasing interval, and its intervals and colors must occur in increasing and weakly increasing order, respectively; the converse selection is always possible. Weighting each run color i by sum_(r>=1) x_i^r = x_i/(1-x_i), ordinary word RSK therefore gives
\[
\sum_{n\ge0} Q_n(\{123\})(x)=
\sum_{\lambda_1\le2} f^\lambda s_\lambda\bigl(x_i/(1-x_i)\bigr).
\]
Here f^lambda is the number of standard tableaux; RSK identifies the first row with weak LIS. All formal manipulations stabilize degreewise.

### Content transform

Let D=sum_i x_i^2 partial_i. Its exponential substitutes x_i/(1-x_i). The alternant expression for s_lambda in N variables yields
\[
Ds_\lambda=\sum_{b\ {\rm addable}}(\operatorname{col}(b)-\operatorname{row}(b))s_{\lambda+b}.
\]
Indeed applying D to the numerator alternant raises each exponent lambda_i+N-i once, repeated exponents vanish; applying it to the Vandermonde contributes (N-1)p_1, which subtracts N-1 from each coefficient by one-box Pieri. Iteration and division by factorial show that a contribution from lambda to mu is f^lambda times f^(mu/lambda)/(n-|lambda|)! times the product of added contents. Nonzero contributions have the same Durfee size (otherwise a diagonal box has zero content). Since lambda_1<=2, only d<=2 occurs.

For common Durfee size d, the skew cells split into upper-right arms and lower-left legs; the two regions have no row/column order constraints between them. The skew-tableau determinant formula applied separately to the regions gives the product of determinants with entries 1/(A_i-a_j)! and 1/(B_i-b_j)!, where (a|b) are the Frobenius coordinates of lambda. (Negative factorial inverse is zero.) The factorial from shuffling the two regions cancels the normalization above. Multiplication by the product of contents, which is product_i A_i!/a_i! times (-1)^(B_i-b_i)B_i!/b_i!, converts this to
\[
c_\mu=\sum_{a,b} f^{(a|b)}
\det[\binom{A_i}{a_j}]
\det[\binom{B_i}{b_j}]
(-1)^{\sum_i(B_i-b_i)}.
\]
Binomial determinants vanish when a coordinate exceeds the corresponding outer coordinate: the first i columns then have support in fewer than i rows. Hence summing over all strictly decreasing nonnegative a,b with a_1<=1 is valid. For d=1, a=0,1 and f^(0|b)=1, f^(1|b)=b+1. Their alternating binomial transforms are respectively supported at B=0 with value 1, and B=0,1 each with value 1. The hook formula follows.

### Durfee size two

The only arm vector is a=(1,0); its Pascal minor is A_1-A_2. Write f(b1,b2)=f^((1,0)|(b1,b2)) for b1>b2>=0, extending antisymmetrically to nonnegative pairs (zero at equal entries) and by zero to negative coordinates. Standard tableau corner deletion in the two-column shape gives
\[
f(b_1,b_2)=f(b_1-1,b_2)+f(b_1,b_2-1)
+\mathbf1_{b_2=0}(b_1+1)
\]
for strictly decreasing pairs, since the only arm-related removable cell is the second diagonal when b2=0, leaving the hook with a=1,b=b1. Extending the last term by antisymmetry, the generating function F(z1,z2) of f is
\[
F=\frac{(1-z_1)^{-2}-(1-z_2)^{-2}}{1-z_1-z_2}.
\]
The double alternating binomial transform (coefficient for a strictly decreasing B) is the generating function
\[
G(x_1,x_2)=\frac{F(x_1/(1+x_1),x_2/(1+x_2))}{(1+x_1)(1+x_2)}
=\frac{(x_1-x_2)(2+x_1+x_2)}{1-x_1x_2}.
\]
The determinant leg transform is exactly this coefficient: pair each descending b term with its swapped, negative term in the coordinatewise transform. The positive decreasing-exponent coefficients are 2 at B1-B2=1 and 1 at B1-B2=2, and all others zero. Multiplying by the arm minor gives the formula.

This finishes the classification. The explicit expression for 123 is a short two-column specialization of the prior Davis approach, useful for making the proof independent of any unresolved status of that external manuscript.

## Evidence and scope

Source: ERZ, [journal HTML](https://doi.org/10.1007/s00026-026-00805-1), Question 4.7 and Theorem 4.8, section 4.3. Scoped searches 2026-12-01 for the exact question, big-descent symmetry classification and related keywords did not identify an earlier classification of all Pi subset S3; the prior Davis result for increasing forbidden patterns was found and credited. The independent priority and mathematical-review obligations remain. The exact checker verifies the 13 degree-four exclusions and the explicit Schur formula in the fundamental basis via tableau descent sets for all n=0..8. The broad question for arbitrary-length sets and Conjecture 4.4/4.6 are not claimed solved here. No count increment.
