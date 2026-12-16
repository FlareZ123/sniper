# Complete classification of signed open 3-functions

**Theorem.** A real open vincular-pattern expression of maximum length three is Mahonian if and only if, after possibly complementing the input permutation, its normalized span key belongs to the 91-key list in [q30_certificates.txt](../sims/q30_certificates.txt). In particular there are exactly 182 functions before this normalization (91 with F(21)=1 and 91 with F(12)=1). Every signed open 3-expression with no fully dashed triple coefficients is Mahonian if and only if it passes the distribution tests at lengths 1 through 6. The bound six is sharp even in this restricted class. This strengthens the Q30 answer: its 91-key superset is exact, not merely a necessary list.

The argument uses the exact census and span coordinates in [the Q30 manuscript](all-open-three-positive-agent17.md), with a new analytic proof of Mahonicity for each of the 26 functions beyond the family already proved in Babson–Steingrimsson, arXiv:2612.05763v1, Theorem 25. We do not assert that testing through 6 eliminates a signed fully dashed cubic term: for arbitrary real open 3-expressions, the necessity of its elimination follows from the uniform O(n^2) bound on a genuinely Mahonian function (their Lemma 28).

## Notation and finite classification

Write d_i=[w_i>w_{i+1}], a_i=1-d_i, I=inv(w), J=binom(n,2)-I, R=sum_i (n-i)d_i, and D=sum_i d_i. The span key is six length-three values z, in order 123,132,213,231,312,321, and two 3x3 additive matrices T^g, where g=[w_i>w_j] and the row and column count the endpoints less than w_{i+1} and w_{j-1}, respectively.

Any such key can be written as D plus a sum over all i+1<j of T^g evaluated with that row/column (for j=i+2, row=column), plus a contiguous triple correction c. The six c values are z_p - d_1(p) - d_2(p) - T^g_{k,k}, with k the category of the middle letter. This identity follows by telescoping the span formula. The class c=0 is exactly the source's descent-plus-one-dash class: each additive T^g can be decomposed into row and column functions, which are the coefficients of the two one-dash families. Thus all 65 c=0 survivors are Mahonian by source Theorem 25 (indexed p.26, https://borowiecki.dev/pdf/2612.05763#page=26).

The three nonidentity normalized symmetries are input reverse-complement, input reversal followed by output complementation F -> binom(n,2)-F, and input value complementation followed by output complementation. Each preserves Mahonicity and the class of open 3-expressions, and fixes the normalization F(21)=1. The 26 remaining keys form eight orbits with sizes 4,4,2,4,4,2,4,2. Representatives are as follows; the two matrices are displayed by their row vector if the rows repeat, or by their column vector if the columns repeat. For constant matrices both conventions agree. The numeric labels below refer to the original zero-based local census row, not an ordering requirement for any replay.

| Label | z | T^0 | T^1 | c |
|---|---|---|---|---|
| 5 | 0 1 1 2 3 2 | constant 0 | constant 1 | 0 0 0 0 1 -1 |
| 16 | 0 1 2 1 3 2 | column (1,1,-1) | column (2,0,0) | -1 1 0 0 0 0 |
| 73 | 1 2 3 0 1 2 | column (1,0,2) | column (-1,1,0) | 1 -1 1 -1 1 -1 |
| 78 | 1 3 2 2 0 1 | row (2,0,1) | constant 0 | 1 1 -1 1 -1 -1 |
| 75 | 1 2 3 0 2 1 | constant 1 | constant 0 | 0 0 1 -1 1 -1 |
| 79 | 2 0 2 1 3 1 | row (0,1,0) | row (1,0,1) | 1 -1 1 -1 1 -1 |
| 80 | 2 0 3 1 2 1 | row (1,1,0) | row (0,0,1) | 1 -1 1 -1 1 -1 |
| 84 | 2 1 3 0 2 1 | constant 1 | constant 0 | 1 -1 1 -1 1 -1 |

The independent [orbit-check script](../sims/check_signed3_orbits.py) verifies this partition by reconstructing the symmetry image from its evaluations at n=3,4, not by using row indices. We now prove each representative Mahonian without testing a conjectured formula at large n.

## A conditional swap lemma (cases 5, 16, 75)

For each i=n-1,n-2,...,2, optionally exchange the letters at i,i+1 if the letter at i-1 is larger than both, respectively smaller than both. Each elementary conditional exchange is an involution, since its condition is symmetric in the two exchanged letters. Their composition is therefore a bijection. Moreover, the selected exchanges are exactly those for which the condition holds in the original word, and the sign of the adjacent pair just before the exchange agrees with its original sign.

Proof by descending induction: when processing i, positions <=i are unchanged. If the exchange at i+1 did not occur, position i+1 is unchanged too. Otherwise the condition at i+1 said w_i is larger (smaller) than both the original and the currently moved letter at i+1, by the induction hypothesis. Thus the original and current tests at i reduce to w_{i-1}>w_i (respectively <); both signs of the pair at i agree. The base at i=n-1 is immediate. The assertion follows for all i.

**Case 5.** Its statistic is I + #312_contiguous - #321_contiguous. Use the preceding-larger conditional sweep. Swapping the final pair of a 312 increases I by one; swapping the final pair of a 321 decreases it by one. No other inversion pairs change in an adjacent exchange, in aggregate. The lemma gives exactly the desired correction, so case 5 is I composed with the bijection.

**Case 16.** For its one-dash term the column value is 2[b<d]-[a<d], for consecutive a,b followed by d. Summing this over i+1<j and adding D telescopes to J of the rotation w_2...w_n w_1: for each j>=3 the contribution becomes sum_{i=2}^{j-1}[w_i<w_j]+[w_1>w_j]; j=2 contributes [w_1>w_2]. Its correction is -#123_contiguous + #132_contiguous, the change in J of the tail under the preceding-smaller conditional sweep. Comparisons between w_1 and the whole tail contribute only the rank of w_1 to the rotated J, which the sweep preserves. Hence case 16 is rotated J after that bijection.

**Case 75.** The T term counts all nonadjacent increasing pairs; the correction changes d_i to a_i for each i>=2 whose preceding letter is not smallest in its triple. Thus the statistic is J + (d_1-a_1) + sum_{i>=2, w_{i-1}<min(w_i,w_{i+1})}(d_i-a_i). Use the preceding-smaller sweep, then exchange the first two positions unconditionally. The first pair's sign is unchanged by the sweep: if the exchange at i=2 occurs, both original and moved second letters exceed w_1, and otherwise position 2 is unchanged. The change in J is exactly the displayed correction.

All three arguments also cover n=2; at n=1 there is no exchange and the value is zero.

## Case 84: the first pair

The statistic is J+d_1-a_1, as all later adjacent pairs are converted to increasing-pair counts by c. It is J after the unconditional first adjacent exchange. Thus it is Mahonian for all n.

## Case 73: cyclic shifts of the tail

The one-dash contribution is [a>b]+2([a<d]-[b<d]). Its correction changes all adjacent terms except the first to increasing-pair counts. Writing r=w_1 and telescoping gives
[
F_{73}(w)=R(w)+n-2r+2d_1.
]
Indeed the [a>b] terms occur (n-i-1) times for each pair at i. The other sum telescopes for each j>=3 to 2([w_1<w_j]-[w_{j-1}<w_j]). Adding the adjacent terms d_1+sum_{i>=2}a_i yields the displayed identity.

For n>=2 standardize the tail of length m=n-1. Let s be its first rank, and partition its permutations into orbits under adding one to every rank modulo m (with ranks 1,...,m). These orbits contain each s exactly once. On an orbit R(tail)-s is constant, say C: when a non-first maximum wraps to rank 1, R increases by one, by the weighted descent changes at its neighbors; when the first maximum wraps, R drops by m-1. The change in s is identical. (For m=1 constancy is trivial.) The first comparison of the full word satisfies d_1=[r>s]. Consequently
[
F_{73}(w)=C+s+n-2r+(n+1)[r>s].
]
The following maps the rectangle of (r,s) with 1<=r<=n, 1<=s<=n-1 bijectively to (x,y) with 1<=x<=n-1, 0<=y<=n-1:
- r<=s: x=n-r, y=s-r; this covers y<x, with inverse r=n-x, s=r+y.
- r>s: x=n+1-r, y=n+s-r; this covers y>=x, with inverse r=n+1-x, s=y-x+1.

In both branches the exponent is C+x+y. Thus the generating polynomial on each orbit and all prepended ranks is q^C q[n-1]_q [n]_q. This is [n]_q times the R-generating polynomial of the tail orbit. Summing proves the Mahonian generating function because reverse major index R is Mahonian by the usual major-index theorem (equivalently apply reversal and complementation to the major index). At n=1 F=0.

## Case 78: terminal-state generating function

In this representative all rows of T agree, so the one-dash term is B(a,b,d) where b,d are adjacent and a occurs earlier. The correction converts the adjacent terms to a_i for every i except the last pair, which retains d_{n-1}. Let H have the same one-dash contribution but use a_i for every pair. Thus F78=H+d_{n-1}-a_{n-1} for n>=2; at n=1 both vanish.

Append a rank r to a standardized prefix of length n-1 whose final rank was s. The exact increase in H is r-1 when r<=s, and 2(r-s)-1 when r>s. To see this, if the last pair descends then B=1 on the r-1 earlier letters below the appended letter and zero elsewhere. If it ascends then B=2 on the r-s-1 earlier letters between the final pair, and zero elsewhere, with one more from a_{n-1}.

Let P_n(r) be the generating polynomial of H restricted to last rank r. For n=1, P_1(1)=1. Induction gives
[
P_n(r)=q^{r-1}[n-1]_q!.
]
Indeed from the increment formula and the induction hypothesis it is [n-2]_q! times
[
q^{2r-2}[n-r]_q+q^{r-1}[r-1]_q
=q^{r-1}[n-1]_q.
]
Here [0]_q=0. Thus H itself is Mahonian. For the weighted total of H over last-ascending words, divided by [n-2]_q!, we obtain A=sum_{r=2}^n q^{r-1}[r-1]_q. For last-descending words the corresponding polynomial is B=sum_{r=1}^{n-1}q^{2r-2}[n-r]_q. The equality A=qB follows by mapping the summation indices (i,j) with i,j>=0, i+j<=n-2 to (u,v)=(i+j,i), so that 2i+j=u+v and 0<=v<=u<=n-2. The boundary change multiplies the ascending contributions by q^{-1} and the descending ones by q. Therefore F78 has total polynomial q^{-1}A+qB=A+B times [n-2]_q!, the same as H. This is an all-length proof, including n=2.

## Cases 79 and 80: direct rank codes

Both have adjacent terms d_1+sum_{i>=2}a_i and their T matrices have identical rows. Start with n=2, where the statistic is the descent indicator and gives the rank distribution 0,1. For n>=3 append rank r to a standardized prefix ending in rank s. Existing terms are unchanged; the increment is the ascending-pair indicator plus the sum of the new B(a,b,d) contributions.

For 79, if r>s the appended pair ascends, and B=1 for earlier letters below b or above d. The increment is 1+(s-1)+(n-r)=n+s-r. If r<=s, B=1 for letters strictly between d and b, so the increment is s-r. The first branch runs through n-1,...,s and the second through s-1,...,0. For every fixed prefix the map from r to increment is a permutation of 0,...,n-1.

For 80, if r>s the contribution B=1 for all earlier letters below d, other than the final b; the increment is 1+(r-2)=r-1. If r<=s, again B=1 for the s-r letters between d and b. This runs through s,...,n-1 and s-1,...,0, respectively. Both recursions therefore multiply the preceding generating polynomial by [n]_q. All lengths are Mahonian.

## Sharpness of the restricted finite test

For example take
z=(0,1,2,1,2,3),
T^0=((2,1,1),(2,1,1),(3,2,2)),
T^1=((-1,-1,-2),(0,0,-1),(0,0,-1)).
Both tables are additive, so this is a genuine signed open 3-function with no fully dashed triple term. The exact verifier evaluates its distribution at n=1,...,6. The first five are Mahonian, but the sixth has histogram (2,5,15,34,61,78,84,81,81,84,78,61,34,15,5,2), versus the inversion histogram (1,5,14,29,49,71,90,101,101,90,71,49,29,14,5,1). Hence five cannot suffice. In fact there are four such order-five survivors failing at six.

## Reproduction and status

Run the existing exact enumerator and then python3 sims/check_signed3_orbits.py from the problem directory (the script reads the compact certificates directly). The code checks the eight representative keys, symmetry closure, the 65/26 split, and the sharp counterexample histograms. The analytic proofs above, plus the source's Theorem 25 for its own class, establish Mahonicity for all 91, not merely a longer finite test. Q30 was already answered by the stronger representation certificates without needing this classification. This classification and the sharp restricted test are companion advances, pending independent review; no separate original-question increment.
