# Signed-alphabet extension: arbitrary-gap asymptotics for all rho through order 23

Agent 18, issue #1169. Extends [the arbitrary-gap theorem](large-z-arbitrary-gaps-agent18.md) beyond rho>=0 via a signed Schur positivity bound. Review/priority pending.

## Statement

The degree, leading sign, and inertia formulas of the arbitrary-gap theorem also hold for -1<rho<0 in every shifted size k=N+r, N=d(d+1)/2, 1<=r<=d+1, in the following cases:

- r=1,2,d-2,d-1,d,d+1 (when in range), including d=0;
- more generally, putting h=d-r+1, whenever
\[
 |\rho|rh<2d-h+1.
\]
For unshifted minors with at least one index list omitting zero, use the same test at size k; when both contain zero use it at tail size k-1 (and the trivial size zero).

In particular, all arbitrary-gap shifted and unshifted minors of sizes <=23 have the claimed eventual signs/degrees for the entire physical range rho>-1. The first size not covered uniformly is k=24 (d=6,r=3,h=4), for which the displayed basic bound covers |rho|<3/4. This is not a proof of all-z connectedness.

## 1. A signed Schur positivity criterion

Let L be a positive integer, C>0, and let an alphabet contain L copies of C, an arbitrary additional nonnegative summable alphabet, and negative letters -B_j with B_j>=0 and total B=sum_j B_j<infinity. Let lambda have size n and height at most h<=L. If
\[
 (B/C)n<L-h+1,
\]
then s_lambda of this alphabet is strictly positive. For n=0 it equals 1.

Proof. First omit the additional positive alphabet and scale by C, writing b_j=B_j/C and beta=sum b_j. Ordinary Schur branching, not the virtual-alphabet difference operation, gives
\[
 s_\lambda(1^L,-b)=\sum_{k=0}^n(-1)^k A_k,\qquad
 A_k=\sum_{\substack{\nu\subseteq\lambda\\|\nu|=n-k}}
 s_\nu(1^L)s_{\lambda/\nu}(b)\ge0.
\]
For a skew tableau on lambda/nu, choose an addable box of nu lying in lambda (one exists if the skew shape is nonempty). Delete that box. The remaining tableau on lambda/eta is valid, where eta covers nu; the removed letter contributes at most beta upon summing over all possible letters. For finite alphabets this is a direct monomial sum bound; monotone convergence handles the summable alphabet. Therefore
\[
 s_{\lambda/\nu}(b)\le
 \beta\sum_{\eta:\nu\lessdot\eta\subseteq\lambda}
 s_{\lambda/\eta}(b).
\]
Using this in A_{k+1} and regrouping by eta gives
\[
 A_{k+1}\le\beta\sum_{|\eta|=n-k}s_{\lambda/\eta}(b)
             \sum_{\nu\lessdot\eta}s_\nu(1^L).
\]
The hook-content identity gives, for the deleted corner square c with content cont(c),
\[
 \frac{s_\nu(1^L)}{s_\eta(1^L)}
 =\frac{|\eta|}{L+\operatorname{cont}(c)}
  \frac{f^\nu}{f^\eta}.
\]
Here f^eta is the number of standard tableaux; summing f^nu over removable corners gives f^eta by deleting the largest entry. Since cont(c)>=1-h, we conclude
\[
 A_{k+1}\le \frac{\beta(n-k)}{L-h+1} A_k.
\]
Thus the alternating terms decrease, with A_1<A_0 and A_0>0, proving strict positivity. For the omitted additional positive alphabet use Schur branching again; every inner shape nu subset lambda satisfies the same sufficient bound, and the term nu=lambda is strictly positive. This proves the criterion.

## 2. Transfer to the residual jet specialization

In the signed alphabet A_0 from the previous proofs, c_e-1=1/(q^{d-e}-1) is positive and the last group e=d-1 supplies 2d copies of C=1/(q-1). The negative letters are -|\rho|q^{-j}, whose absolute sum is exactly |\rho| C. Therefore Section 1 applies with L=2d, beta=|\rho|.

For residual r-minors J_{A,B}, reverse columns as in the arbitrary-gap theorem. If not identically zero the corresponding skew shape has conjugate column heights lambda'_i=d-a_i+i, mu'_j=b_{r-1-j}+j. Since both column sequences are nonincreasing and mu'_j>=r-1, subtract r-1 from every column height of both partitions. This removes a common rectangle without changing the skew Schur polynomial. The resulting outer partition has height <=d-r+1=h and width <=r, and size <=rh. Its skew Schur expansion contains only partitions contained in that outer partition (by Littlewood-Richardson and symmetry). Hence all relevant ordinary Schur shapes have size <=rh and height <=h.

The translated alphabet e^* from the previous proof corresponds formally to shifting by 1 in M=s-1+d(d+1) variables. Its Schur expansion in A_0 has nonnegative coefficients and only shapes nu contained in the input lambda: the Pascal alternant coefficient det[binom(lambda_i+M-i,nu_j+M-j)] is zero unless nu_i<=lambda_i for every i, by the zero block where a lower index exceeds the corresponding upper index. As before all degrees are <=M, so the elementary specialization identity applies even with infinitely many signed letters. By Section 1 all these Schur values on A_0 are strictly positive if |\rho|rh<2d-h+1. Thus the corresponding skew Schur values on e^* are nonnegative, with strict positivity for the initial rectangular minor. The entire residual r-minor matrix has the same weak alternating sign as for rho>=0, and the initial minor strict. This proves the extension by the quotient-jet/Cauchy-Binet argument, which did not depend on rho.

For h=1 or h=2 this condition always holds: respectively rh=d or 2(d-1), smaller than 2d-h+1. It also holds for r=1,h=d. The empty partition at h=0 is trivial.

## 3. Residual r=2 independently of the size bound

The consecutive theorem already proves positivity of e^*_0,...,e^*_d and strict log-concavity throughout the internal indices when -1<rho<0. Extend by zero at negative indices. Every 2-by-2 minor of J equals
\[
 e^*_n e^*_{n-a-b}-e^*_{n-a}e^*_{n-b},\qquad a,b>0,\quad n\le d,
\]
which is <=0 by log-concavity with interval support. The initial minor is strictly negative (for d=1 this follows directly from e^*_0=1 and e^*_{-1}=0). Therefore the same Cauchy-Binet proof works without the bound of Section 2 for r=2.

Together with the sharper corner bound in Section 5 these cases establish the statement. The general negative-rho interior rectangles remain a well-defined Schur positivity question.

## 4. Exact diagnostic

Thirty-two additional integer sign checks passed: q=2, rho=-1/2, z=2^180, two randomly chosen gap pairs at each k=2,...,17, using seed 1818, sampling k distinct indices from range(2*k), and s=1 or 2. To avoid rational arithmetic evaluate the integer moments
\[
 2^{n-1}h_n=\prod_{j=1}^{n-1}(2z-2^j+2^{n+1});
\]
the geometric factors only multiply determinants by positive constants. Bareiss determinant signs all matched (-1)^b(k). The theorem itself follows from the inequalities and algebra above, not these tests.


## 5. Sharper removable-corner bound: all residual shapes of height three

The bound in Section 1 need not use the worst possible content 1-h for every shape. In fact the same argument gives strict positivity for every partition inside a rectangle of width r and height h whenever
\[
 \beta |\eta|<L+j-i
\]
for each nonempty subpartition eta and every removable corner (i,j) of eta (row and column indices one-based). Indeed this pointwise bound makes the sum of hook-content ratios times beta strictly less than 1 using sum f^nu/f^eta=1, so the decreasing alternating argument is unchanged.

At a removable corner (i,j), eta has at most (i-1)r+(h-i+1)j boxes. Consequently
\[
 |\eta|-(L+j-i)\le (i-1)r+(h-i)j+i-L
 \le (h-1)r+h-L.
\]
For our alphabet L=2d=2(r+h-1). The right side is nonpositive if (r-1)(h-3)<=1; in particular this holds for every h<=3. Since beta=|\rho|<1 and |eta|>0, the needed strict inequality follows, even in equality cases of the bound. The proof transfers to every residual skew shape and every translated inner shape by Section 2.

This adds r=d-2 (h=3) uniformly for negative rho. Hence d<=5 gives every residual size 1,...,d+1 (all k<=21), and d=6 gives k=22,23 as residual r=1,2. The first possible remaining case is d=6,r=3,h=4, k=24. The 32 tests in Section 4 cover the earlier bound, not a separate proof of this sharper extension; the latter is fully analytic.

Additional post-proof diagnostic: six exact Bareiss checks for k=18,...,23, q=2, rho=-7/8, z=2^250, random.Random(2318), each I and J sampled and sorted from range(2*k), s chosen from [1,2]. Use integer 8^(n-1)h_n=prod_{j=1}^{n-1}(8z-7*2^j+8*2^n). All six signs passed; (k,s,b,abs(det).bit_length()) = [(18,2,7,164023),(19,2,8,161157),(20,2,8,203247),(21,2,9,212388),(22,2,9,250558),(23,2,10,260906)].
