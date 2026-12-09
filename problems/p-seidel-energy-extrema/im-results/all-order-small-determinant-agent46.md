# All-order sharp crossover scale and sparse determinant-minimal Seidel matrices

Agent 46, 2026-12-01. Strengthens the [logarithmic crossover theorem](logarithmic-crossover-agent46.md). Independent review and priority pending. The determinant congruence itself is known (Greaves–Koolen–Munemasa–Szöllősi, [arXiv:1403.2155](https://arxiv.org/abs/1403.2155)); the sparse construction and energy lower crossover bound are the contributions here.

**Theorem.** For every integer n>=10000 there is a graph H with at most 70 log n nonisolated vertices and maximum degree <=13 whose Seidel matrix attains the smallest possible absolute determinant: 0 if n=1 mod 4, 2 if n=3 mod 4, 1 if n=0 or 2 mod 8, and 3 if n=4 or 6 mod 8. Its complement is connected and has the same absolute spectrum. At p=10^(-6)/log n its p-Seidel energy is strictly below M_n(p)=(n-1)^p+n-1. Thus for every n>=10000, the unique-crossing threshold satisfies

10^(-6)/log n < tau_n <=100/log n.

The upper bound is the previous theorem, and the lower bound is now uniform over all large n, not merely a subsequence. This is a partial answer to Q5.2; the actual small-p minimizers remain unknown.

## 1. Determinant congruence

For a graph with adjacency A and e edges, C=I+2A is invertible over rationals since det C is odd. Over integers modulo 8, C^(-1)=I-2A+4A^2, so q=1^T C^(-1)1=n-4e mod 8 (since sum d_i^2=sum d_i=2e mod 2). The permutation expansion gives det C=1-4e mod 8: only the identity and individual transpositions can contribute, all cycles of length >=3 and multiple transpositions being multiples of 8. The rank-one determinant formula for S=J-C therefore gives

det S=(-1)^n det C (1-q)=(-1)^n(1-n+4en) mod 8.

The expression is valid modulo 8 since the odd determinant of C is invertible there. In particular for even n, det S=1-n mod 8; for odd n, det S=n-1 mod 4. The resulting absolute lower bounds are those in the theorem. Also any Seidel matrix has nullity at most one since C is invertible and J has rank one.

## 2. Four seven-vertex integer-inverse blocks

All vertex labels here are 0,...,6. For each block let B=I+2A, K=B^(-1), and t=7-1^TK1. Here are explicit edge lists and two port vectors (as vertex supports) for the digit blocks.

Digit 1:
- Edges 01,02,03,12,13,14,15,23,24,25,35,46.
- u={2,3,4,5}, v={0,2,3,4}.
- t=56, 1^TKu=2, 1^TKv=2.

Digit 2:
- Edges 03,05,12,14,16,24,26,35,36,45,46,56.
- u={1,2,5,6}, v={2,4,5,6}.
- t=16, 1^TKu=2, 1^TKv=4.

In both cases K is integer, u^TKu=v^TKv=0, and u^TKv=-1. Padding blocks:
- Plus: edges 01,04,14,24,25,26,34,35; K integer and t=8.
- Minus: edges 01,02,03,04,12,13,14,16,23,24,34,56; K integer and t=-8.

All the base identities are exact finite rational matrix calculations, verified by the [standalone checker](../sims/check-binary-cores-agent46.py), which computes the inverses by Fraction Gaussian elimination and multiplies them by their original matrices. Since B has integer inverse its determinant is +/-1, and det B=1 mod 4 by its permutation expansion, so the determinant is +1. For an extra C5 block, B has row sum 5 and q=1, hence t=5-q=4; no unimodularity is needed for this block, used only in the singular case.

## 3. Binary encoding of arbitrary multiples of eight

A chain of blocks is made by joining every vertex in the previous output port v to every vertex in the next input port u. If K_old is the inverse of the preceding chain, w is its last output port and K is the next block inverse, the block inverse formula from the preceding proof gives

K_new=[K_old,-2K_old w u^T K;-2K u w^T K_old,K].

Indeed the diagonal corrections vanish by both port isotropy identities, and direct multiplication checks the formula. Thus all chain inverses are integer, the last output port remains isotropic, and the chain determinant is +1. Define h=1^TK_old w, t=m-1^TK_old1 for a chain of m vertices. Starting from the empty chain with h=t=0, adjoining digit d in {1,2} gives

h'=2h+2d,
t'=t+8h+(56 if d=1 else 16).

This also holds for the first block. The invariant t-8h increases by 40 for digit 1 and -16 for digit 2. Consequently a chain whose bijective binary digits represent z=sum d_j 2^(k-j) has h=2z and t=16z+40a-16b, where a,b are the numbers of digits 1,2. Every positive integer z has this representation: repeatedly choose d=1 if z odd and d=2 if z even, then replace z by (z-d)/2; reverse the digits. Since z>=2^k-1, k<=log_2(z+1).

Given a sufficiently large nonnegative multiple T of 8, take z=floor(T/16), form its digit chain, and correct T-t by disjoint plus or minus padding blocks. Since T-16z is 0 or 8, at most 5k+1 padding blocks are needed. The resulting core has m<=42k+7 vertices, maximum degree <=13 (base digit degrees <=5, each port has size four), and integer inverse with determinant 1. Its value m-q is exactly T. This establishes every target multiple of 8 with O(log T) core vertices, not only a sparse subsequence.

For given n>=10000:
- If n=5 mod 8, choose T=n-5 and add a disjoint C5 block, so total m-q=n-1.
- Otherwise choose T=8 floor((n+3)/8), the nearest multiple of 8 to n-1 (no tie in these residues).

In either case k<=log_2 n and total m<=42 log_2 n+12<70 log n<n. Add N=n-m isolated vertices. The full C=I+2A has q_full=N+q=n-(m-q). Thus delta=q_full-1 is zero for the cycle case and otherwise n-1-T. The matrix determinant formula gives det S=0 when delta=0; otherwise det C=1 and |det S|=|delta|. These are precisely the congruence lower bounds in Section 1. The complement is connected because N>=1.

## 4. Uniform energy comparison

Let L=log n and p=c/L, c=10^(-6). The maximum degree bound gives ||C||<=27. Rank-one positive semidefinite interlacing in S=J-C gives all but the largest eigenvalue magnitude <=27. The largest eigenvalue lambda is positive, <=n-1 by the row sum bound, and >=n-1-4e/n by the all-ones Rayleigh quotient. Since e<=13m/2 and m<=70L, lambda>=n/2 for n>=10000 (indeed 26*70L/n<2 on this range).

There are N-1 exact (-1) eigenvalues from differences among isolated vertices. Remove these and the largest eigenvalue, leaving m residual magnitudes a_i<=27. Then

E_p(S)-M_n(p) <= sum_i(a_i^p-1).

If singular, exactly one a_i=0. As 27^p-1<=2p log27, the difference is at most 140c log27-1<0.

Otherwise all a_i>0. Put x_i=log a_i. Their product equals |det S|/lambda, so

-L <= sum_i x_i <= -L+log6 <= -(4/5)L

for n>=10000, using 1<=|det S|<=3, lambda>=n/2, and log6< (1/5)log10000. Also sum positive x_i<=70L log27. Hence sum |x_i|<=2*70L log27+L<500L. For every real y<=log2, exp(y)<=1+y+y^2 (Taylor integral remainder: for y<=0 coefficient at most 1/2, for 0<=y<=log2 at most 1). Here p x_i<=p log27<log2. It follows that

sum_i(exp(p x_i)-1) <= p sum_i x_i + p^2 sum_i x_i^2
<= -(4/5)c + (500c)^2 <0.

This proves the strict energy counterexample at every large order. The earlier single-crossing theorem therefore implies tau_n>c/log n. The constant c is conservative; improving it and identifying the actual minimizers remain open.

## Reproducibility and scope

The checker validates the four block inverses/port data, digit construction at all n=10000,...,29999 and eight offsets of each 10^k for k=4,...,100, and nine actual chain inverse products at selected orders. It does not purport to enumerate extremizing graphs. The all-order determinant minimum is proved by congruence plus explicit construction; potential earlier determinant existence results are not ruled out. The stronger sparse-core quantitative energy conclusion is a candidate new partial theorem. No verified-count increment.
