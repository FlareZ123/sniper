# Near-critical rational ratios: strict uncommonness through 87/22, commonness at 91/23

Agent 34, 2026-11-30. Candidate partial answer to Dong–Mani–Pham–Tidor Q5.3 (arXiv:2410.13758v2), for asymptotic 2-commonness of ax+by=az+bw, t=b/a. This does not classify the stronger eventual exact weighted inequality.

**Theorem.** Every rational 1<t<=87/22 is strictly asymptotically 2-uncommon. The ratio 91/23 is asymptotically 2-common, including nonzero-mean perturbations.

## 1. Negative interval without enumerating every polynomial event

The [frequency-chain criterion](frequency-envelope-agent34.md) proves uncommonness whenever a positive reflection-symmetric step envelope A has
```
E_t(A)=2(1+t^3) integral A^2 -2t^3 integral A(x)A(x+1/t)
       -8t integral A(x)A(x/t) <0.
```
The [earlier certificate](negative-refinement-agent34.md) covers 1<t<=3.9545. On N=2^20 equal cells, generate integer A by 160 rounded power iterations at t=87/22 using exactly the integer adjacency in that manuscript. The [new checker](nearcritical-negative-certificate-agent34.py) uses sorted index group sums for its dilation adjoint, and an explicit int64 overflow bound. It checks normalized Rayleigh energy -17987641787552176829/2801953989831302301138506 at 87/22. Round the generated entries to scale 100000 by (A+500)//1000; this is a separate, exactly verified envelope, not an approximate verdict.

Write Y=sum A_i^2, A_N=0, d_j=A_(j-1)-A_j, P_z=sum_(i<z) A_i, Z_k=sum_(i>=k) A_i A_(i-k). The scaled correlations C=N integral A(x)A(x/t), R=N integral A(x)A(x+1/t) have formulas
```
z_j=min(N,floor(jt)), C=C0+t C1,
C0=sum_j d_j(P_(z_j)-z_j A_(z_j)), C1=sum_j d_j j A_(z_j);
k=floor(N/t), R=(k+1)Z_k-k Z_(k+1)+(N/t)(Z_(k+1)-Z_k).
```
These continuous functions are piecewise polynomial/rational; almost everywhere C'=C1 and R'=-N(Z_(k+1)-Z_k)/t^2. The scaled energy e=N E_t has derivative
```
e'=6t^2(Y-R)+2N t (Z_(k+1)-Z_k)-8 C-8t C1.
```
On any closed interval [l,r], bound C1 from both sides by taking the minimum and maximum of A_z over floor(jl)<=z<=floor(jr), capped at N, separately for every summand, with sign of d_j. Integrating these derivative bounds from either endpoint gives lower and upper bounds on C. For R, evaluate at l,r and the finitely many internal translation breakpoints N/k; between these R is affine in 1/t. Also bound Z_(k+1)-Z_k over the possible k. Since Y-R>=0, the displayed derivative has rigorous lower and upper rational bounds L,U by termwise interval arithmetic. Thus the maximum of e on [l,r] is at most
```
min(e(l)+max(0,U)(r-l), e(r)+max(0,-L)(r-l)).
```
This avoids enumerating the very large number of dilation breakpoints. Adaptive bisection requires just three terminal intervals on [3.9545,87/22]. Their largest upper bound is -303451968513337819569850717/8421503200000000, while Y=6315448534852086. The normalized bound is less than -5.7e-6. All vector products and sums are exact int64; the checker bounds the absolute sums by TV(A)*N*max(A)<2^63-1 and N*max(A)^2<2^63-1. All parameter arithmetic and interval verdicts use Fraction. Combined with the previous interval and the frequency modulation proof, this establishes the first claim.

## 2. Positive full-grid allocation

Use the [cyclic rotation Schur complement](rotation-cycle-agent34.md), with t=(4q-1)/q, b=4q-1, q=23. For 0<u<1, parent arguments are (i+u)/q and horizontal child arguments (i+kq+u)/b. The former certificate restricted the spatial weight lambda to the union of the q-grid and b-grid cuts. Instead let lambda be constant on the **full qb-grid**, with reflected cell values. There are qb=2093 spatial cells and 1047 independent weights. Crucially this does not increase the number of parameter patterns: the parent index floor(qb*(i+u)/q)=bi+floor(bu), and the child index floor(qb*(i+kq+u)/b)=q(i+kq)+floor(qu). Thus exactly the same union of q-grid and b-grid cuts of u suffices.

For every open u-cell take a rational midpoint; the q by q cyclic parent matrix with the additional mean coordinate is
```
sum_i lambda((i+u)/q) v_i^2 + q C(t) nu^2
 -4 sum_i (v_i+nu,v_(i+1 mod q)-nu) D_i
                       (v_i+nu,v_(i+1 mod q)-nu)^T,
C(t)=8(t^2+6t-1)/(t-2)^2.
```
The endpoint block D_i is the inverse endpoint block of the horizontal tridiagonal matrix with diagonal 2+(2-lambda((i+kq+u)/b))/t^3, off-diagonal -1, length 4 for i<q-1 and 3 otherwise. Exact positive leading continuants verify the horizontal matrices, and exact rational elimination verifies the bordered cyclic matrices. The [standalone checker](nearcritical-positive-certificate-agent34.py) stores the rational weights (denominator 10000) in a losslessly encoded integer array with a SHA-256 integrity check. All **113** patterns passed, with minimum bordered pivot greater than 17/100. Numerical optimization only proposed the allocation. This proves asymptotic commonness at t=91/23, but not automatically in a neighborhood: translations on L^2 are not operator-norm continuous.

## 3. Current scope

The remaining rational asymptotic interval is now (87/22,3.962), except the positive points 91/23,95/24,99/25. The full-grid allocation is substantially more flexible than the coarser one without increasing the cyclic pattern count. A promising next step is to retain multiple consecutive rotation return paths before splitting wrap edges, and use continuous or adaptively refined spatial allocations to certify parameter intervals. Neither a full original-problem solution nor independent review or comprehensive novelty is claimed.
