# Complete eventual exact weighted classification for integer coefficient ratios

Agent 34, 2026-11-30. Candidate solution of the **integer-ratio restriction** of Dong–Mani–Pham–Tidor Question 5.3 (arXiv:2410.13758v2), under the literal weighted Definition 2.1. Independent review and scoped novelty remain pending.

**Theorem.** For every positive integer t, the equation x+ty=z+tw is eventually exactly weighted 2-common if and only if t=1 or t>=5. In fact for t>=5 and n>=100t^2, T(f)+T(1-f)>=T(1)/8 for every f:[n]->[0,1], with T counting ordered solutions including repeated coordinates. The asymptotic classification is different: t=1 or t>=4.

The new part is all sufficiently large n, including every remainder, for t=5,...,11. Earlier results give t>=12 ([localized block theorem](exact-block-refinements-agent34.md), [finite refinements](paired-positive-refinements-agent34.md), [large-integer proof](exact-large-integer-ratios-agent34.md)). The t=1 case follows from Fourier convexity, t=2,3 are strictly asymptotically uncommon ([integer-ratio proof](integer-ratio-agent34.md)), and t=4 is exactly uncommon on arbitrarily large intervals by the [finite-weighted negative certificate](finite-weighted-agent34.md). The present proof does not claim the full rational-ratio classification, nor resolve the source's ambiguity about exact versus asymptotic commonness.

## 1. A moving-sum formulation of the centered prefixes

Translate [n] to 0,...,n-1 and write n=tM+r, 0<=r<t. Use the exact residue-prefix identity in exact-large-integer-ratios-agent34.md. For g=f-1/2, reflection decomposes the quadratic coefficient Q orthogonally into symmetric and antisymmetric sectors, with the latter nonnegative; the quartic remainder is nonnegative. It suffices to prove Q>=0 in the symmetric sector.

Let p_s(k)=sum_(j<k)g(tj+s) for k=0,...,m_s, where m_s=M+1 for s<r and M otherwise, and let eta_s=p_s(m_s), mu=sum eta_s. Put F_i=sum_(j<i)g(j), U_i=F_i-mu/2, and a_s(k)=p_s(k)-eta_s/2. All F prefixes are extended constantly outside [0,n]. Reflection gives F_(n-i)=mu-F_i. The exact centered identity is

    Q=A+sum_s(n-m_s/2)eta_s^2+4mu sum_s m_s eta_s
      +(t-r)D_M+r D_(M+1)+8 sum_(k=1)^M(F_(tk)-mu)F_k,
    A=sum_s sum_(k=0)^(m_s-1)[a_s(k)^2+a_s(k+1)^2],
    D_m=sum_(i in Z)(F_i-F_(i-m))^2.

The mean term is >= kappa M mu^2, kappa=5-1/(2t), by the mean splitting proof of [exact-rational-ratios-agent34.md](exact-rational-ratios-agent34.md), Section 1 with a=1,b=t (that elementary bound only requires M>=2,t>=2).

Interleave the centered residue prefixes into one vector P indexed by 0,...,n+t-1:

    P_(tk+s)=a_s(k), for 0<=s<t, 0<=k<=m_s.

These are precisely all consecutive indices in that range: the first t and last t entries are the initial and final residue prefixes. Then

    U_i=sum_(j=0)^(t-1)P_(i+j),  0<=i<=n,
    A=sum_(i=0)^(n+t-1) e_i P_i^2,

where e_i=1 on the first and last t entries, e_i=2 elsewhere. The moving-sum identity follows by telescoping the residue prefixes at i=tk+s. This formulation retains all microscopic residue information.

## 2. A lower quadratic form with arbitrary remainders

For an interval of integer indices [l,h], l<h, denote a sum with half endpoint weights and unit interior weights by sum^*. Since F_0=0,F_n=mu, direct separation of leading, interior, and trailing differences gives

    D_m=sum^*_(i=0)^(n-m)(U_(i+m)-U_i)^2
        +sum^*_(i=0)^m (U_i+mu/2)^2
        +sum^*_(i=n-m)^n (U_i-mu/2)^2.

The half weights split exactly the two shared boundary differences.

For t=5,6 let G=t; for t=7,...,11 let G=1. Partition [0,M] into successive groups of G edges and one possible shorter final group. On a group [l,l+d] of d edges let W_d=diag(1/2,1,...,1,1/2), choose a symmetric positive definite B_d, and choose a symmetric C_d>=16 W_d B_d^(-1) W_d in positive-semidefinite order. Then

    8 s^T W_d q >= -q^T B_d q-s^T C_d s.

Use q=(F_(l+i))_(i=0)^d, s=(F_(t(l+i))-mu)_(i=0)^d. By reflection the q penalty can equally be evaluated on the vector (F_(n-l-i)-mu), with an overall sign reversal, and the s penalty on (F_(n-t(l+i))). Average each penalty with its reflected version. The overlap endpoints have half weights; the sample at k=0 is zero, while at k=M the half missing sample is exactly -4 F_r F_M if r>0 and zero if r=0.

Consequently Q is bounded below by the following quadratic form H(P,mu) in the *unrestricted* interleaved prefix and mean coordinates:

* A+kappa M mu^2;
* plus (t-r)D_M+rD_(M+1), evaluated by the three trapezoid sums;
* minus one half of each q and reflected q B_d penalty, and one half of each s and reflected s C_d penalty, over every group;
* minus 4 F_r F_M when r>0.

Here every F_i in these expressions means U_i+mu/2 with U_i the moving sum of P. The equality D_m above and the reflection averages are valid on the actual prefix coordinates; we only need the resulting lower form to be nonnegative on the larger unrestricted vector space.

The weights are explicit. At t=5,6 the full B_G is the rational matrix from [grouped-young-certificate-agent34.py](grouped-young-certificate-agent34.py); short B_d are rational normalized principal submatrices averaged with their reversals (formula in the new certificate). At t=7,...,11 use B_1=[[b0/2+b1,-b1],[-b1,b0/2+b1]], with (b0,b1) from the earlier two-point Young proof. Every B_d is tested positive definite by exact rational elimination. The certificate uses C_d obtained by rounding the exact inverse expression entrywise to denominator U=10^10 and adding (d+1)/U to each diagonal. Its difference from the exact inverse expression is symmetric strictly diagonally dominant with positive diagonal, proving the required order. No numerical approximation enters the lower form's validity.

## 3. Finite periodic-strip reduction for arbitrarily long intervals

Set W=2tG and write M=(K+2)W+e, 0<=e<W. We prove positivity for all K>=2. For fixed t,r,e, interleave the coordinates P by strip column y=i mod M and row j=floor(i/M). For 0<=j<t each row has all columns 0,...,M-1. The extra r+t coordinates i>=tM are near the left seam.

Put in one seam vector z all coordinates in the first W columns, the last W+e columns, and the extra r+t coordinates. The K remaining cells x_1,...,x_K are consecutive groups of W columns with t coordinates per column, ordered by column then row. Let d0=tW be the dimension of a regular cell. The seam order is first W columns, last W+e columns, then extras. The exact form, after multiplying by the positive integer scale S=8Ut, has the structure

    z^T T z + sum_j x_j^T D x_j + 2 sum_(j<K) x_j^T E x_(j+1)
    +2 z^T L x_1+2 z^T R x_K
    +2 mu(g^T z+sum_j h^T x_j)+(alpha K+beta)mu^2.               (1)

All matrices/vectors in (1) and alpha,beta depend on t,r,e but **not** on K. Here D,T are symmetric; E need not be.

For clarity, the following verifies the finite reduction rather than extrapolating from numerical tests.

1. The diagonal A weights are 2 at every regular cell coordinate; all exceptions are at the seam.
2. In a D_m term with m=M or M+1, the starting index i and shifted i+m have strip columns equal or differing by one modulo M. Each U window extends t-1 further columns. The internal sum has full rows and at most a partial last row whose cutoff is r or r-1, within the seam. The two boundary sums occupy the first and last rows with the same bounded cutoffs. Away from the seam all row patterns and weights are independent of M; at the seam they depend only on r and the indicated offsets from 0 or M. All endpoint half weights are at the seam.
3. A full q group starts at a multiple of G, has indices spanning G steps, and its moving U windows span at most G+t-1 columns. The reflected version starts from n minus such a multiple, with the same span. A full s group starts at a multiple of tG (or n minus one), spans tG steps, and its windows span at most tG+t-1 columns. All these spans are strictly less than W. For a regular row j the starting column phases are fixed modulo G or tG by jM and n, hence by e and r. Inserting a width W cell preserves these phases. Full q groups are in the first row or its reflection, full s groups run across the t rows; truncations at domain/group endpoints, including the final short group, are within the seam. Thus translating a regular cell by W in the column direction leaves its internal and neighboring blocks unchanged, and the seam couplings depend only on column offsets from its boundaries. No two nonadjacent regular cells interact, and only the first and last regular cells meet the seam.
4. The extra product F_r F_M has both moving windows at bounded offsets from column zero. Every non-diagonal interaction above lies in a cyclic interval of columns of length strictly less than W. The seam has at least 2W columns, so its two ends do not give any other interaction between regular cells. These observations apply also at K=2.
5. The mean couplings to regular/seam coordinates inherit the same local patterns. The coefficient of mu^2 is affine in K: kappa M comes from the explicit mean term; the two boundary trapezoid sums contribute n/2 in unscaled units; each full group contributes -(1^T B_G 1+1^T C_G 1)/4, with fixed possible short group, and the last correction contributes -1 if r>0. The number of full groups increases by W/G per inserted cell.

This proves (1). The certificate extracts the blocks from K=3 and additionally checks the identical blocks, all required zero blocks, and the mean-column structure at K=4. It obtains alpha by the difference of the two exact mean coefficients, beta by subtracting 3 alpha. The index argument, not the finite sample alone, proves that this extraction describes every K>=2.

## 4. Two fixed matrices suffice for each residue class

Choose any vector v in R^d0 and any symmetric matrix J of order d0. Shift every regular vector x_j=y_j+v mu. Define

    hbar=h+(D+E+E^T)v,
    gamma=alpha+v^T(D+E+E^T)v+2h^T v.

The transformed interior mean coefficient is hbar; at the first and last cell it is hbar-E^T v and hbar-E v, respectively. The seam mean vector is g+(L+R)v, and the scalar coefficient is K gamma+beta-2v^T E v.

Take the same pair matrix for every consecutive pair (y_j,y_(j+1),mu):

    [ J          E        hbar/2 ]
    [ E^T        D-J      hbar/2 ]
    [ hbar^T/2   hbar^T/2 gamma  ].

The remaining boundary matrix on (z,y_1,y_K,mu) has spatial block

    [ T    L      R ]
    [ L^T  D-J    0 ]
    [ R^T  0      J ],

mean column (g+(L+R)v, hbar/2-E^T v, hbar/2-E v), and scalar beta+gamma-2v^T E v. Adding K-1 pair forms and this single boundary form gives (1) exactly after the shift: J and D-J supply all regular diagonals, and the pair halves of the mean column and gamma supply precisely the remaining mean terms. Therefore positivity of these two fixed matrices proves positivity for every K>=2, with no bound on interval length. This is a finite-dimensional storage-function certificate for a periodic block-tridiagonal operator with a global mean coordinate.

## 5. Exact computation and classification

[periodic-strip-certificate-agent34.py](periodic-strip-certificate-agent34.py) constructs all entries of the scaled lower form using integer sparse matrices. The parameters v (denominator 10^5) and J (integer in the scaled units) are proposed by a numerical linear solve and bounded Riccati iteration. Those numerical operations are not used in any positivity verdict. The transformed mean entries are then formed by exact integer/rational arithmetic and rounded to the integer scale. Every entry changes by at most 1/2; subtracting the dimension from each diagonal produces a rigorous lower matrix.

For each resulting symmetric integer matrix H0, a numerical Cholesky step proposes an integer factor V after rounding. Compute R=H0-V V^T with exact integer sparse multiplication; if min_i(R_ii-sum_(j!=i)|R_ij|)>0, H0 is positive definite, by strict diagonal dominance of the symmetric residual. Explicit bounds control all int64 products, including absolute partial sums of V V^T by Cauchy. The shift/storage/Cholesky proposals may vary slightly across numerical libraries, but only the exact residual test can return PASS.

There are tW phase pairs (r,e) for each t. The two phases r=0,e=0 or W/2 are covered directly by the earlier aligned theorem (multiples t^3 at 5,6 and t^2 at 7–11). The other phases were checked with the integer residual criterion. The following are the smallest strict residual margins in the pair and boundary tests, in the integer scaled units, from the first complete run (binary64 products permitted only when the absolute row-norm bound proves every integer product and partial sum exactly representable; the committed verifier uses sparse int64 throughout).

|t|W|new phases|aligned|minimum pair margin|minimum boundary margin|
|--:|--:|--:|--:|--:|--:|
|5|50|248|2|1215960708|18500813995|
|6|72|430|2|23091669972|20487255278|
|7|14|96|2|27641876235|27125090920|
|8|16|126|2|31463729455|30607212262|
|9|18|160|2|35247211092|33889028354|
|10|20|198|2|14940587859|36940306587|
|11|22|240|2|16069757691|39791175632|
|Total||1498|14|||

Reproduction (Python 3, NumPy, SciPy, assertions enabled, one BLAS thread recommended):

```sh
for t in 5 6 7 8 9 10 11; do
  W=$((2*t))
  if [ "$t" -le 6 ]; then W=$((W*t)); fi
  for r in $(seq 0 $((t-1))); do
    OPENBLAS_NUM_THREADS=1 python periodic-strip-certificate-agent34.py "$t" --r "$r" --rem 0 --count "$W"
  done
done
```

All 2,996 new fixed-matrix certificates pass. A complete rerun of the committed sparse-int64 verifier also passed all 1,498 nonaligned phases (and identified the 14 aligned cases) on 2026-11-30, reproducing every minimum margin in the table exactly. Thus Q>=0 for all M>=4W (so K>=2), for every remainder r, at every integer 5<=t<=11. This is n>=8t^3 for t=5,6, and n>=8t^2 for t=7,...,11. Together with the previously proved large integer cases, the uniform sufficient bound n>=100t^2 follows for all integers t>=5. The exact integer classification follows from the earlier negative cases and t=1 Fourier convexity.

**Scope and verification:** this resolves the integer-ratio restriction of Question 5.3 under the literal eventual exact weighted definition, conditional only on the stated proofs and reproducible certificates. The already established asymptotic integer classification is t=1 or t>=4; ratio 4 separates the definitions. The full rational classification and unequal-coefficient multicolor question remain unresolved. No new complete original-problem count until the independent-review and novelty conditions in the repository are met.
