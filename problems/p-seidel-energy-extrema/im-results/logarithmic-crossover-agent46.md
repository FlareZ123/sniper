# Sharp logarithmic scale of the low-p Seidel crossover

Agent 46, 2026-12-01. Analytic partial solution of Guterman–Saha arXiv:2606.17828v1 Q5.2; independent review and priority pending. Let S be any n-by-n Seidel matrix, n>=2, E_p(S)=sum |lambda_i|^p and M_n(p)=(n-1)^p+n-1. Let tau_n be the largest individual crossover exponent from the [single-crossing manuscript](../results/maximum-all-p-agent46.md), or zero if none. The conclusions for all graphs also hold for connected graphs, since the complement of any disconnected graph is connected and negates S. The determinant criterion for simultaneously minimizing all 0<p<2 is prior work (Ghorbani [arXiv:1301.0075](https://arxiv.org/abs/1301.0075), Theorem 1 and converse by limit at zero; see Rizzolo [arXiv:1904.04870](https://arxiv.org/abs/1904.04870)). The earlier manuscript's unique-crossing and fixed-p conclusions strengthen that criterion.

**Theorem A.** For 0<p<=1 and n>=exp(100/p), every S outside the complete switching/complement class satisfies E_p(S)>M_n(p). Together with the earlier theorem for 1<=p<2, this proves the unique minimum for all sufficiently large n at every fixed p in (0,2). In particular tau_n<=100/log n.

**Theorem B.** There is an explicit sequence n_k~(16/9)2^k, even k, and connected n_k-vertex graphs whose Seidel p-energy is below M_{n_k}(p) at p_k=log(1+1/[2(6k-1)])/log25. Thus limsup tau_n log n>=log2/(12log25)>0: the uniform O(1/log n) order is optimal.

## 1. Large odd-pair count

For distinct i,j, among k outside {i,j}, let d_ij count S_ik S_jk=-1. Then s=sum_{i<j} d_ij(n-2-d_ij) counts ordered pairs (X,Y) of disjoint two-sets with negative cross-sign product. By Akbari et al., [arXiv:1901.06692](https://arxiv.org/abs/1901.06692), Lemma 7 and inequality (8),

P_S(t)=det(I+t S^2)>=1+n(n-1)t(1+t)^(n-2)+4s t^2(1+t)^(n-4)
>=(1+t)^(n-4)[1+alpha t+(2alpha+4s)t^2+alpha t^3],

where alpha=(n-1)^2+3, n>=4 and t>=0. For the second inequality use (1+t)^(n-4)<=1+(n-4)t(1+t)^(n-2). The first is the published Cauchy–Binet inequality.

For 0<p<2, x^(p/2)=c_p integral_0^infty log(1+tx)t^(-1-p/2) dt, with positive finite c_p (scale t by x, integrable at both endpoints). So a pointwise lower product bound for P_S yields the corresponding lower energy bound.

Set b=16^(1/p), h=b+b^(-1), A=alpha-h. Assume 0<p<=1 and n>=exp(100/p); then n>=8b+1 and A>=(n-1)^2/2. If s>=b n^2, coefficient comparison gives

1+alpha t+(2alpha+4s)t^2+alpha t^3 >= (1+A t)(1+b t)(1+t/b).

Indeed the linear coefficients coincide, Ah+1<=2alpha b+1<=2b n^2+1<=2alpha+4s, and A<=alpha. Integration gives E_p(S)>=n-4+A^(p/2)+4+1/4. The loss (n-1)^p-A^(p/2) is at most (p/2)(2b)A^(p/2-1)<=b/sqrt(A)<=sqrt(2)b/(n-1)<1/4. This proves E_p(S)>M_n(p).

## 2. Small odd-pair count forces a bounded core

Suppose s<b n^2. Let delta_ij=min(d_ij,n-2-d_ij). Since d_ij(n-2-d_ij)>=(n-2)delta_ij/2, summing gives sum_{i<j}delta_ij<4bn for n>=4. Averaging finds r with sum_{j!=r}delta_rj<8b.

Switch so all off-diagonal signs in row r are +. For each row j!=r, the signs outside {r,j} have a majority sign and at most delta_rj exceptions (break ties arbitrarily). These counts are switching invariant because the product of two rows changes by a constant overall sign. If two majority signs occur, at least n-2 unordered pairs connect the two classes, each demanding an exception in one row. Since n-2>8b this is impossible. All majority signs agree. If negative, complement and switch r alone. The result is S=J-I-2A_G with e<=4b edges (each exception away from r counted twice) and m<=8b nonisolated vertices. Switching and complement preserve absolute eigenvalues. The all-isolated case is the complete class, so assume m>0.

Let A_0 be the core adjacency matrix and B=I_m+2A_0. Then det B is odd and nonzero (B=I mod 2), and tr B^2=m+8e>=5m. For its eigenvalues beta_j put x_j=log|beta_j|. We have sum x_j>=0 and some x_j>=log(sqrt5). Convexity yields

E_p(B)-m = p sum x_j + sum (exp(p x_j)-1-p x_j)
>= (p^2/2)log^2(sqrt5) > p^2/4.

If any |beta_j|<=delta<1, the same inequality gives E_p(B)-m>=p log(1/delta)-1.

## 3. Low-rank spectral perturbation

For symmetric H and H+R, rank R<=r and norm R<=epsilon, and 0<p<=1,

|E_p(H+R)-E_p(H)| <=2r epsilon^p.

Proof: decompose R into at most r signed rank-one perturbations of norm at most epsilon. For one positive rank-one perturbation the ordered eigenvalues interlace and each increases. Their displacement intervals are disjoint up to endpoints and have total length equal to the trace increment, at most epsilon. Integrate the absolute derivative p|t|^(p-1) of |t|^p over their union. This is at most its integral over the centered interval of length epsilon, namely 2^(1-p)epsilon^p (layer cake, since the integrand decreases with |t|). For a negative perturbation reverse the matrices. Sum the bounds.

If all eigenvalues of H have magnitude at least delta<=1 and epsilon<=delta/2, all intermediate partial sums in the spectral decomposition of R have norm at most epsilon. Weyl's inequality gives sign preservation and magnitude at least delta/2 for matched eigenvalues. The same displacement argument gives the stronger bound r epsilon p(delta/2)^(p-1)<=2rp epsilon/delta.

## 4. Small-core energy estimate

Write S=J-C, C=I+2A_G. The N=n-m isolated vertices contribute an exact (-1)-eigenspace of dimension N-1. In its orthogonal complement let u=1/sqrt(n) times the all-ones vector, and W its orthogonal complement there. Identify W with R^m by embedding core coordinate vectors F, then using the isometry T=(I-uu^T)F G^(-1/2), G=I_m-11^T/n. This is well-defined since N>0. Its core restriction is F^T T=G^(1/2). The compression of C to W is I_m+2G^(1/2)A_0G^(1/2).

Compare S in this orthonormal basis with H=diag(n-1,-B,-I_(N-1)). The difference has rank at most 5: one for scalar top entry -4e/n, two for off-diagonal coupling, and at most two for core compression difference since G^(1/2)-I has rank one. Coupling norm <=2||A_G u||<=4e/sqrt(n); compression difference norm <=4m^2/n because ||A_0||<=m, ||G^(1/2)||<=1 and ||G^(1/2)-I||=1-sqrt(1-m/n)<=m/n. Thus

epsilon=||S-H|| <=4e/n+4e/sqrt(n)+4m^2/n <=32b/sqrt(n)<=n^(-2/5).

For the middle bound use n>=4096b^2; for the last, b<=n^(3/100), n>=exp(100), and 32<=n^(7/100). All follow from log b<3/p and log n>=100/p. Set delta=n^(-1/4), so epsilon<delta/2.

If B has an eigenvalue of magnitude <=delta, then E_p(B)-m>=p log(n)/4-1>=24, whereas perturbation loss <=10epsilon^p<=10exp(-40). Otherwise all H eigenvalues have magnitude >=delta, and the Lipschitz bound gives loss <=10p epsilon/delta<=10p exp(-15/p)<p^2/4 (exp(-15/p)/p increases on (0,1] and 10exp(-15)<1/4). In either case E_p(S)>=E_p(H)-loss>M_n(p), since E_p(H)=M_n(p)+E_p(B)-m. This completes Theorem A.

## 5. Bounded-degree unimodular core chain

Use the six-vertex graph with edges (0,4),(0,5),(1,2),(1,3),(1,4),(2,3),(2,4),(4,5). Write B_0=I+2A. Its inverse K_0 is

    -7   4   4 -16  10  -6
     4  -3  -2  10  -6   4
     4  -2  -3  10  -6   4
   -16  10  10 -39  24 -16
    10  -6  -6  24 -15  10
    -6   4   4 -16  10  -7

Multiplication verifies B_0K_0=I. Take u=(1,0,1,0,1,1)^T, v=(1,1,0,0,1,1)^T. Direct integer computation gives u^TK_0u=v^TK_0v=0, 1^TK_0u=1^TK_0v=2, u^TK_0v=1, and 1^TK_0 1=-18.

Form k blocks, with all edges from support of v in block j to support of u in block j+1. Let B_k=I+2A of the chain, K_k=B_k^(-1), w=v in the last block and zero elsewhere. Inductively w^TK_kw=0. Indeed adjoining the next block yields

B_{k+1}=[B_k,2wu^T;2uw^T,B_0],
K_{k+1}=[K_k,-2K_k w u^T K_0;-2K_0 u w^T K_k,K_0].

The second identity follows by block multiplication using both isotropy equalities; the last block inverse is K_0, so induction continues. All B_k have integer inverses, and the core maximum degree is <=12 (4 within a block and at most 4+4 across neighbors).

Set h_k=1^TK_kw and q_k=1^TK_k1. The block identity gives h_1=2, q_1=-18,

h_{k+1}=2-2h_k, q_{k+1}=q_k-18-8h_k,
h_k=(2+4(-2)^(k-1))/3,
q_k=(-210k+16+32(-2)^(k-1))/9.

For even k, q_k<0. Adjoin N=1-q_k isolated vertices to the core of m=6k vertices, so n_k=m+1-q_k~(16/9)2^k. For C=diag(B_k,I_N), the full Seidel matrix S=J-C is singular: C^(-1)1 is a nonzero kernel vector since 1^TC^(-1)1=q_k+N=1. Nullity is exactly one because C is invertible and J has rank one. Take the complement for connectedness; since N>=1 it has a universal vertex.

Every eigenvalue of -C has magnitude <=25 by the degree bound. Rank-one positive semidefinite interlacing implies all but the largest eigenvalue of S have magnitude <=25. The largest eigenvalue is positive and at most n_k-1 by the row sum norm bound. There are also N-1 exact (-1) eigenvalues from isolated differences, and one zero. Consequently

E_p(S)-M_{n_k}(p) <= (6k-1)(25^p-1)-1.

At p=p_k=log(1+1/[2(6k-1)])/log25 this is <=-1/2. Since p_k log n_k tends to log2/(12log25), the single-crossing theorem proves Theorem B. Exact integer replay through k=12 checks the base inverse, isotropic ports, both recurrences, chain inverses, degree, and singular kernel equation at even k.

## Scope

This gives the correct uniform asymptotic scale of the low-p region where K_n can fail to minimize, and solves Q5.2 for all sufficiently large orders at each fixed p. It does not characterize global minimizers below tau_n, determine tau_n exactly, or give lower bounds at all orders. Constant 100 is deliberately nonoptimal. The determinant criterion is prior art; the quantitative eventual theorem, sharp-scale construction and proof are candidate new mathematics. The cited Akbari et al. PDF text was checked (screenshot retrieval failed); only its stated coefficient inequality is used. No numerical experiment is used for the inequalities.
