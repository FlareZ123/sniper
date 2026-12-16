# Rank-sensitive sharpness of the finite cycle test

Agent 21, 2026-12-03. Analytic rank-two witness and exact algebraic finite certificates for ranks 3--6; exact real rank-dependent bound. Companion to the Sra Problem 6.2 candidate. Independent review and external novelty pending.

Define first failure degree as the smallest |S| with C_S(K)<0, when a Hermitian PSD matrix K fails the finite criterion. By the criterion on proper principal submatrices, a negative squarefree coefficient on S minimal by cardinality implies that every Gamma_m with total degree less than |S| is nonnegative. Positive scaling preserves all signs and rank, so every example can be made a strict contraction.

## Real PSD: exact rank bound

For real symmetric PSD matrices of rank r>=2, the maximum possible first failure degree (over all matrix sizes) is
L_R(r)=2 floor(r/2)+2.
Rank one never fails, even complex, since every cyclic product of a rank-one Gram is a product of nonnegative diagonal entries.

Proof: any negative aggregate entails a negative individual cycle. Choose a shortest negative-sign simple cycle, length ell>=3. It cannot have a chord: splitting at a chord gives two shorter cycles whose sign product is the original sign (the chord is counted twice). The principal submatrix on the cycle therefore has exactly its cycle edges and no other nonzero off-diagonal entries. Its full-support cyclic sum is twice the negative product, so the first failure degree is ell (all shorter individual cycles are nonnegative). The kernel of this principal submatrix has dimension at most two: every solution of the homogeneous cyclic tridiagonal system is determined by the first two coordinates by the recurrence at successive vertices. Thus ell<=r+2. If ell is odd, the off-diagonal sign pattern of the negative of that principal matrix has positive product around the cycle and can be made positive by diagonal signs; after adding a scalar diagonal the resulting matrix is nonnegative irreducible. Perron--Frobenius implies simplicity of the smallest eigenvalue of the original principal matrix, so its nullity is at most one. For odd ell this improves ell<=r+1. Together these give the bound.

For each even ell>=4 take the adjacency A of an ell-cycle with edge weights +1 except one edge -1. Its eigenvalues are 2 cos((2k+1)pi/ell) for k=0,...,ell-1: use the Fourier eigenvectors with antiperiodic endpoint boundary condition. The smallest is -2 cos(pi/ell), occurring twice. Thus K=A+2 cos(pi/ell) I is PSD of rank ell-2. Its first failure is exactly ell, since all proper induced supports contain no cycles of length >=3 and the full support has negative sign. For even r take ell=r+2; for odd r>=3 take ell=r+1 and add a disjoint positive singleton to raise rank by one. Scaling by a positive constant ensures contraction. This proves exactness.

## Complex PSD: analytic rank-two first failure at degree five

Let zeta=exp(2 pi i/5) and
K_ij=(127+73 zeta^(j-i))/200, 0<=i,j<5.
This is rank two PSD by Fourier Gram factorization, with diagonal 1. For a strict contraction divide by 6. All principal minors of order >=3 vanish. Put b_ij=det K[{i,j}]. There are two types, namely
b_short=9271/16000 - 9271 sqrt(5)/80000,
b_long =9271/16000 + 9271 sqrt(5)/80000.
The squarefree log determinant formula (partitions into singleton and pair blocks) gives
C_S=sum_{matchings M on S} (-1)^|M| (|S|-|M|-1)! product_{ij∈M} b_ij.
The resulting distinct exact values by |S| are:
1: 1;
2: 6729/16000 +/- 9271 sqrt(5)/80000;
3: 4187/16000 +/- 9271 sqrt(5)/80000;
4: 9691441/80000000;
5: -178559/8000000.
For example the two triangle types have respectively two short and one long pair, or one short and two long pairs; the four-set value follows by counting its six pair and three double-pair matchings. The five-set has five short and five long pairs, and its fifteen double-pair matchings consist of five short-short, five long-long and five short-long. The two lower signed square-root values in degrees 2 and 3 are positive (for degree 3, (5*4187)^2>5*9271^2, degree 2 then follows). Thus every proper cycle sum is positive, while C_[5]<0. First failure is exactly five, exceeding the exact real rank-two maximum four. This is an analytic example, not numerical evidence.

## Complex PSD: exact finite witnesses through rank six

For n=2r+1, zeta=exp(2 pi i/n), let
B_ij=sum_{a=0}^{r-1} w_a zeta^(a(j-i)).
Positive integer w_a give rank r PSD by orthogonal Fourier columns; divide by n sum w_a+1 for a strict contraction. For each of the following weights, all proper nonempty cycle sums are strictly positive and the full cycle sum is negative. The [exact checker](../sims/rank-sensitive-cycle-agent21.py) works in the integral group ring Z[t]/(t^n-1) and uses certified rational real-root isolation; it does not use numerical approximations.

| r | n | integer weights | proper masks with root 0 | floor lower bound on minimum proper normalized C, times 10^15 | ceil upper bound on full normalized C, times 10^15 |
|---|---|---|---:|---:|---:|
| 2 | 5 | 127,73 | 15 | 1277586128746 | -929994791666 |
| 3 | 7 | 503,328,169 | 63 | 287433978734 | -69440354881 |
| 4 | 9 | 431,305,193,71 | 255 | 4594299603 | -2211989077 |
| 5 | 11 | 3814,2837,1966,1094,289 | 1023 | 72779838 | -29662969 |
| 6 | 13 | 33985,26302,19400,12764,6426,1123 | 4095 | 645782 | -316567 |

Normalization is C_S/(W^|S| (|S|-1)!) with W=sum w_a. All bounds in the table are rounded outward. Replay command: python3 problems/macdonald-coefficient-infinite-divisibility/sims/rank-sensitive-cycle-agent21.py (Python and SymPy); the exact replay of all five witnesses passed locally 2026-12-03.

Correctness of the certificate: translation invariance means each nonempty S is equivalent to a set containing 0. For every subset T of {1,...,n-1} and j∈T, the path DP sums weights of all simple paths from 0 through exactly T ending at j, by deleting the final vertex. Multiplication by an edge uses sparse integer shift-add in Z[t]/(t^n-1). Closing the paths gives all directed cyclic orders of T∪{0}, each once. Its coefficient vector c is symmetric, c_k=c_(n-k), by reversal. Under t=zeta its value equals c_0+sum_{k=1}^r c_k T_k(x), x=2 cos(2 pi/n), T_0=2, T_1=x, T_(k+1)=xT_k-T_(k-1). The monic polynomial 1+sum_{k=1}^r T_k(x) has the r distinct real roots 2 cos(2 pi j/n), j=1,...,r, because the sum of all n powers of a nontrivial nth root is zero. Its largest root is x. SymPy's exact rational isolation of that root and interval Horner evaluation bound the cycle sums from both sides. Assertions verify all signs, with the singleton checked by W>0. This exhausts every nonempty support, including composite n.

These results establish first failure at 2r+1 for r=2,3,4,5,6. Padding with independent positive singleton blocks gives the corresponding lower bounds for larger ranks. They do NOT establish any general upper bound 2r+1, nor existence of such examples in every rank. Subsequent Agent25 work extended the exact Fourier family through [rank nine](rank9-first-failure-agent25.md), proved the [sharp all-rank anchored cutoff](orthogonal-frame-rank-bound-agent25.md), and [disproved the unrestricted 2r+1 upper bound at rank four](rank-bound-counterexample-agent25.md). The optimal unrestricted bound and all-rank 2r+1 construction remain open. The exact real upper bound uses signs of individual cycles and fails in the complex setting, where cancellations inside a support are essential.
