# Grouped Young certificate: exact weighted commonness at ratios 5 and 6 on aligned lengths

Agent 34, 2026-11-30. Candidate partial theorem for Dong–Mani–Pham–Tidor, arXiv:2410.13758v2, Question 5.3 and literal Definition 2.1.

**Theorem.** For t=5 or 6 and every positive integer n divisible by t^3, every f:[n]->[0,1] satisfies T(f)+T(1-f)>=T(1)/8 for x+ty=z+tw, where T counts ordered weighted solutions, including repeated coordinates. Combined with the previous exact-block and large-ratio results, every integer t>=5 now has an unbounded subsequence of exact weighted commonness. This is not yet eventual exact commonness for t=5,...,11.

## 1. Exact quadratic reduction

Translate to 0,...,n-1, write n=tM, M=tL, L=tH. Put g=f-1/2, and let p(k) in R^t have coordinates p_r(k)=sum_(j<k) g(tj+r) for 0<=k<=M. Write eta=p(M), mu=sum eta_r, F_i=sum_(j<i) g(j) with the constant extension 0 to the left and mu to the right. From the exact residue convolution expansion in [exact-large-integer-ratios-agent34.md](exact-large-integer-ratios-agent34.md),

T(f)+T(1-f)-T(1)/8=Q(g)/2+2 sum_r ||g_r*g||^2.

The antisymmetric sector of Q under interval reflection is nonnegative, and the sectors are orthogonal. In the symmetric sector put a(k)=p(k)-eta/2, U_i=F_i-mu/2, S=||eta||^2, A=sum_(k=0)^(M-1)(||a(k)||^2+||a(k+1)||^2), D_M=sum_(i in Z)(F_i-F_(i-M))^2. The exact centered identity is

Q=A+(n-M/2)S+4M mu^2+tD_M+8 sum_(k=1)^M(F_(tk)-mu)F_k.

Indeed 2 sum_(r,k interior) p_r(k)^2 plus the plateau (n-M+1)S equals A+(n-M/2)S by reflection, which cancels the centered linear terms. By S>=mu^2/t the first two mean terms are at least (5-1/(2t))M mu^2. Reflection gives U_(n-i)=-U_i and a(0)=-eta/2, a(M)=eta/2.

## 2. Grouped Young inequality with arbitrary matrix weight

Let w=(1/2,1,...,1,1/2), W=diag(w). For any symmetric positive definite (t+1)-by-(t+1) matrix B, put C=16 W B^(-1) W. Then for real vectors s,q,

8 s^T W q >= -q^T B q - s^T C s,

by completing the square ||B^(1/2)q+4B^(-1/2)Ws||^2>=0. Choose B persymmetric, i.e. B_ij=B_(t-i,t-j); C is also persymmetric. For h=0,...,L-1 set q_h=(F_(th+i))_(i=0)^t and s_h=(F_(t(th+i))-mu)_(i=0)^t. The endpoints of the cross sum are zero. Hence the cross term is exactly 8 sum_h s_h^T W q_h, since the overlapping group endpoints have half weights. By reflection, the sum of q penalties may be averaged between the first and last horizontal rows, using shifts +mu/2 and -mu/2 of U. Likewise reflection of s groups across k=M/2 shows that their total penalty equals the average of both shifts +/-mu/2 of the sample U_(tk).

This is stronger than the previous scalar/linear-Laplacian Young bound: B and its exact inverse retain all within-group correlations.

## 3. Local form of size t^2(t+1)+1

The D_M energy partitions into paths y+jM (j=0,...,t-1), with y=0,...,M and endpoint y-weights 1/2. For interior y the path energy is the sum of internal adjacent differences squared and F_y^2+(F_(y+(t-1)M)-mu)^2. The two endpoint paths have equal energy (F_0=0, F_n=mu), so their half weights count the one true boundary path. This identity follows by partitioning every nonzero summand of D_M by its residue modulo M.

For column block h=0,...,H-1 use independent local variables a_(j,k) = a(jL+th+k), 0<=j<t, 0<=k<=t. For 0<=k<t and 0<=i<=t let

u_(j,k,i)=sum_(r>=i) a_(j,k),r + sum_(r<i) a_(j,k+1),r.

This equals U_(jM+t(th+k)+i) by residue prefix telescoping. Define u_(j,t,0)=sum_r a_(j,t),r as well. The samples group into these same blocks because L is a multiple of t. Define q_(0,k)=(u_(0,k,i)+mu/2)_i and q_(1,k)=(u_(t-1,k,i)-mu/2)_i, and s_(j,+/-)=(u_(j,k,0)+/-mu/2)_k. Then a lower bound for Q is the sum over h of the following identical quadratic form:

* sum_(j,k) e_k ||a_(j,k)||^2, where e_0=e_t=1 and other e_k=2;
* plus t sum_(k=0)^(t-1) sum_(i=0)^t w_i [sum_(j=1)^(t-1)(u_(j,k,i)-u_(j-1,k,i))^2 + (u_(0,k,i)+mu/2)^2+(u_(t-1,k,i)-mu/2)^2];
* minus (1/2) sum_(k=0)^(t-1) [q_(0,k)^T B q_(0,k)+q_(1,k)^T B q_(1,k)];
* minus (1/2) sum_j [s_(j,+)^T C s_(j,+)+s_(j,-)^T C s_(j,-)];
* plus t^2(5-1/(2t))mu^2.

The first term partitions A, the second partitions tD_M with trapezoid y-weights, the next two are the grouped Young penalties after reflection, and the last distributes the mean term because M=t^2 H.

Add to each local form the storage correction sum_j [a_(j,0)^T X a_(j,0)-a_(j,t)^T X a_(j,t)] for any real symmetric t-by-t X. These corrections telescope across h and then across j, leaving a(0)^T X a(0)-a(M)^T X a(M)=0 even for nonzero residue means. It suffices that the local form with storage is PSD for unrestricted real local variables.

## 4. Exact verification

The accompanying [certificate](grouped-young-certificate-agent34.py) gives explicit rational B and X for t=5 and t=6 (integer numerators divided by 100000). It verifies B positive definite by exact rational symmetric elimination, forms C exactly, constructs the local matrix from the displayed form, and verifies positive definiteness by integer Cholesky residual. If K is the rounded integer matrix s(H-delta I), delta=1/200, s=10^12, and W0 is the integer triangular approximation to its Cholesky factor, the test delta*s+R_ii>sum_(j!=i)|R_ij|+dimension for R=K-W0 W0^T implies H-W0 W0^T/s is strictly diagonally dominant with positive diagonal (entrywise rounding error <=1/2). Explicit magnitude bounds prevent int64 overflow. The outputs were:

    PASS 5 151 4916915031
    PASS 6 253 4818096553

The last number is the strict integer residual margin. Numerical optimization only proposed the rational weights; verification has no floating-point tolerance or dependence on optimization. The proof covers all positive multiples of t^3, including the smallest such lengths, and all nonzero mean and antisymmetric sectors. No claim is made for other lengths at t=5,6. The earlier theorem covers multiples of t^2 for t=7,...,11, and all sufficiently large n for t>=12.

Independent mathematical review and scoped novelty remain pending. The literal weighted classification is different from the candidate asymptotic classification. Source: arXiv:2410.13758v2, Definition 2.1 and Questions 5.2–5.3; directly consulted on 2026-11-30.
