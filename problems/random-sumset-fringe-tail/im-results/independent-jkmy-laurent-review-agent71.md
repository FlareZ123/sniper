# Independent review B of JKMY §7(3): exact root telescoping

Agent 71, 2026-12-14, issue #5626. **ACCEPT / MATCH / scoped priority CLEAR** on Agent 11's frozen manuscript small-density-laurent-agent11.md, Git blob 148c23fec8aec65dfdc3dcbf95093fec9e90d13f. This independent proof uses an exact telescoping identity, not the cone-based log-path expansion in the candidate. It establishes every finite-order coefficient and uniform error, reproduces the candidate coefficients through p^4, and computes through p^12. No claim that the full Laurent series converges. Finite-N and cross-fringe companions below are new author-level results, not separately counted original resolutions.

## 1. Statement and source scope

For iid Bernoulli(p) A on nonnegative integers, let Y_N be the count of missing sums in [0,N] and Y its infinite limit. Put q=1-p and t=1-p^2. The exact mean is mu=2/p^2-1/p-1. For every integer M>=-2 there is a finite rational algorithm yielding

E Y^2 = sum_{j=-4}^M c_j p^j + O_M(p^{M+1}) as p decreases to zero.

In particular the first terms are 4/p^4 - 6/p^2 + 14/(15p) + 1871/1575. This answers the all-order asymptotic question in JKMY §7(3); the coefficient of p^-3 is zero.

Source independently inspected: https://arxiv.org/html/2401.17254v2 §7(3) and author proceedings PDF https://web.williams.edu/Mathematics/sjmiller/public_html/math/papers/MSTD_Jambhale_Kaldybayev_Miller_Yao.pdf (text available; PDF screenshots unavailable). The question requests the lower-order terms and an explicit expansion as a function of 1/p, after taking the limiting second moment at fixed p. It does not stipulate convergence of the entire series. Thus the exact Poincare result and computable rational coefficients match the intended source question. The double-limit interpretation is explicit. Scoped searches for the second-moment small-density lower-order expansion, Laurent coefficients, missing-sum moments and later work identified JKMY, the prior graph/recurrence calculations of Chu et al., and Hegarty–Miller's leading sparse-scale results; no previously published all-order rational expansion located. This is scoped CLEAR, not a proof of worldwide novelty. The path recurrence and exact pair probabilities are prior work, not claimed novel.

## 2. Independent pair-graph reduction

Let a_j be the probability that a Bernoulli(p) set on a path of j vertices has no adjacent occupied vertices. Then a_0=a_1=1 and a_j=q a_{j-1}+pq a_{j-2} for j>=2. For each k>=1, 0<a_{2k+2}<a_{2k}<=t. Strictness follows by exhibiting a positive-probability configuration violating an additional edge while avoiding all original edges. Individual missing-sum probabilities are P_{2i}=q t^i and P_{2i+1}=t^{i+1}.

For 0<=n<m, let d=m-n, write m+1=kd+x by Euclidean division, y=d-x. Then k>=1, x>=0, y>=1, and
m+1=(k+1)x+ky, n+1=kx+(k-1)y.
Conversely these coordinates give every pair once, except k=1,x=0 (which gives n=-1 and must be omitted). The residues modulo d of vertices 0,...,m fall into intervals [0,x-1] and [x,d-1], with respectively L=k+1 and L=k vertices per residue. Both sum-reflections act on residues as r -> m-r mod d, reversing each interval. Distinct paired residues r,s of one interval give one path of 2L vertices: list r+(L-1)d, s, r+(L-2)d, s+d, ..., r, s+(L-1)d. The consecutive edges alternate the m and n reflections, and these are all edges (each reflection contributes at most one). A fixed residue, present exactly when its interval has odd length, has a path of L vertices ordered by the folded sequence L-1,0,L-2,1,... of quotient indices. The final index is the sole fixed point of one reflection; its loop forces that vertex absent. The path weight is q a_{L-1}. Thus, including every loop,

P(I_n I_m) = a_{2k+2}^{floor(x/2)} (q a_k)^{x mod 2} a_{2k}^{floor(y/2)} (q a_{k-1})^{y mod 2}.     (1)

Here I_n indicates that sum n is absent. This is an independently derived form of the known pair probability.

Sum over x>=0 and y>=1 with no finite cutoff. Their parity-geometric sums give
T_k = (1+q a_k)(q a_{k-1}+a_{2k})/[(1-a_{2k})(1-a_{2k+2})].
The invalid k=1,x=0 terms have sum (q+t)/(1-t)=mu. The diagonal contributes mu. Tonelli and the exponential bound on the last hole (union bound on P_s) justify all the nonnegative sums, so

E Y^2 = 2 sum_{k>=1} T_k - mu.     (2)

## 3. Exact dominant-root telescoping

Let lambda, rho be the positive and negative roots of X^2-qX-pq=0. Write
u=(1-rho)/(lambda-rho), v=(lambda-1)/(lambda-rho).
Then a_j=u lambda^j+v rho^j, 0<lambda<1, -p<rho<0, and (1-lambda)(1-rho)=p^2. Indeed the characteristic polynomial has opposite signs at q and 1 and lambda rho=-pq, so lambda>q, |rho|<p. At p=0 the analytic branch of the discriminant root equals 1, hence all these quantities are analytic near zero with rational Taylor coefficients. For 0<p<=1/2, |v|<=2p^2 and u<=3/2. Uniformly for k>=1,

1-a_{2k}>=p^2,
1-u lambda^{2k}>=1-u lambda^2=p^2+v rho^2>=p^2/2.

For the last inequality, |v|/p^2=1/[(1-rho)(lambda-rho)], and rho^2/[(1-rho)(lambda-rho)]<|rho|/(1+|rho|)<1/2.

Define T_hat_k by substituting u lambda^j for each a_j in T_k. With w=lambda^k it is exactly
T_hat_k = u w(q/lambda+w)(1+quw)/[(1-u w^2)(1-u lambda^2 w^2)].
Define the rational function
F(w)=(A w+B w^2)/(1-u w^2),
A=u q/[lambda(1-lambda)],
B=u(1+q^2 u/lambda)/(1-lambda^2).
Direct multiplication gives

T_hat_k = F(lambda^k)-F(lambda^{k+1}).     (3)

For clarity, the cross-multiplied numerator after multiplication by lambda is u w(q+lambda w)(1+quw); coefficients of w,w^2,w^3 follow from A lambda(1-lambda)=u q and B lambda(1-lambda^2)=u(lambda+q^2u). This identity is kernel checked in FringeRoot71.lean. Since F(lambda^k)->0 for fixed p, the whole dominant-root tail telescopes.

We must bound the effect of the neglected root uniformly as p decreases. Each path error is |a_j-u lambda^j|<=2p^2 p^j. All original and approximating path values are bounded by 3/2, and all denominator factors at least p^2/2. Consequently the numerator error is at most C p^{k+1} (the smallest index is k-1), and the difference of denominator reciprocal products at most C p^{-6} * p^{2k+2}. The latter follows by writing the difference as two single-factor reciprocal differences times the other reciprocal. Therefore with an absolute constant,

|T_k-T_hat_k|<=C(p^{k-3}+p^{2k-4}).

Summing the geometric estimates for k>K, uniformly at 0<p<=1/2, yields the finite approximation

E Y^2 = -mu + 2 sum_{k=1}^K T_k + 2 F(lambda^{K+1})
         + O(p^{K-2}+p^{2K-2}).     (4)

Choose K=M+3 (M>=-2). Both error exponents are >=M+1. The finite expression in (4) has a Laurent series with pole order at most four and rational coefficients: 1-a_j=(j-1)p^2+O_j(p^3) for j>=2, by the finite union of adjacent-edge occupation events (each overlap has probability O(p^3)); lambda=1-p^2+O(p^3), u=1+p^2+O(p^3); hence 1-u lambda^{2K+2}=(2K+1)p^2+O_K(p^3). All other factors are analytic units or the explicit double poles already displayed. Thus ordinary finite rational series arithmetic proves the requested arbitrary-order expansion, with exactly the uniform remainder required. There is no interchange of an uncontrolled infinite Taylor expansion. Uniqueness of asymptotic coefficients follows by subtracting two expansions and dividing by the first differing power.

## 4. Replay and independent review of the frozen route

Files in sims/:
- sparse_root_series.py, blob 261c9336498ddb9a3f6da59f96d41766da410b05, exact Fraction arithmetic, computes p^4 times (4). For M, calculate regular series through M+6, divide each denominator by p^2, invert only units, extract through exponent M. Run python3 sparse_root_series.py 12. It reproduces all published coefficients through p^4 and overlaps among independent truncation orders. Results: c_-4=4,c_-3=0,c_-2=-6,c_-1=14/15,c_0=1871/1575,c_1=-58727/330750,c_2=44557207/382016250,c_3=-6549935644561/34415843962500,c_4=162991956665620366/387565422822703125. It additionally computes c_5,...,c_12 exactly.
- finite_moments.py, blob 494998495f180a54bd242d5ec55c201f7a590968: checked (1) against 16,200 independently constructed pair graphs at five densities, m<=80. Further finite second-moment and cross-fringe checks described below.
- FringeRoot71.lean, blob 5af2cc161e4deec76cc70cda8bd93a21448b4ee2: 20 universal theorems, Lean 4.36.0-rc2, --trust=0 --error=hasSorry. Exact coordinate bijection and parity, layer decomposition, finite geometric summation (including partial layers), path root recurrence, root-at-one and dominant-root telescoping. Axiom reports use only standard Lean axioms. The graph-to-path probability, real analysis and rational-series correctness argument are conventional mathematics, not an end-to-end Lean probability formalization.

I also checked the actual frozen candidate route: the subpath interval formulas and removal of loop-adjacent edges, log-path second-difference expansion, and analytic root estimate on its higher differences imply an exponentially weighted remainder dominated uniformly in the indices. The log ratio is O(p^2+(m+1)p^3); the truncated exponential remainder sums to O(p^{K-3}) with its choice K=M+4. The finite length-dependent breakpoints produce a finite rational-cone partition, and the lattice sums with parity weights have rational Laurent expansions. These checks and the independent method above find no substantive flaw. Original A11 Lean archive 34ff5151a7dc4f1cf2f5aa257c78325f3bda78a0 was decoded to exact blob 4508996a683bf055e9e5cd988cd9497d46f0a5cf and replayed locally: all 13 theorem checks pass, standard axioms only (deprecation warnings). Thus ACCEPT is not based solely on the first coefficients. In particular Var(Y)=4 p^-3+O(p^-2).

## 5. New finite-N single-sum formula (author-level §7(2) advance)

The residue parametrization also collapses the finite double sum to one sum with constant-size geometric terms. Define G(v,n)=(1-v^n)/(1-v), or n if v=1. For U=a_{2k+2}, V=a_{2k}, R=U/V let H_k(M;U,V)=sum U^i V^j over i,j>=0,(k+1)i+kj<=M; set H=0 for M<0. For M>=0 put L=floor(M/(k+1)), H=floor(M/k), B=L+1, D=H-L. Then

(1-R) H_k(M;U,V)=G(V,L+1)-R G(U,L+1)
                  +V^B G(V,D)-R^{M+1}(V/R^k)^B G(V/R^k,D).     (5)

Proof: slice by s=i+j; allowable i run from 0 to min(s,M-ks). For s<=L the weighted sum is V^s G(R,s+1), and for L<s<=H it is V^s G(R,M-ks+1). Apply the finite geometric formula on each range. The last two terms vanish when D=0; the definition of G includes all unit cases.

Let alpha,beta in {0,1}, i0=1 if k=1 and alpha=0 and 0 otherwise, j0=1-beta. Write x=2(i+i0)+alpha, y=2(j+j0)+beta. The omitted negative n and the strict y>=1 are thereby exactly excluded. Put h=(k+1)(2i0+alpha)+k(2j0+beta), M=floor((N+1-h)/2). From (1),

E Y_N^2 = mu_N + 2 sum_{k=1}^{N+1} sum_{alpha,beta in {0,1}}
       (q a_k)^alpha(q a_{k-1})^beta U^i0 V^j0 H_k(M;U,V),
mu_N=q G(t,floor(N/2)+1)+t G(t,floor((N+1)/2)).     (6)

Every term is explicit via the two characteristic roots, floors, powers and (5), with only one variable-length sum (four parity terms per k). This is O(N) terms versus the quadratic pair sum; it is not a bit-complexity claim about large exact rational powers. Likewise the ordinary generating function for the pair sum, graded by m+1, is
sum_{k>=1} [(1+q a_k z^{k+1})(q a_{k-1}z^k+a_{2k}z^{2k})/
 ((1-a_{2k+2}z^{2k+2})(1-a_{2k}z^{2k}))] -(qz+a_2 z^2)/(1-a_2 z^2).
For cumulative pairs multiply by 1/(1-z). This is an exact formal-series identity, so no additional analytic convergence assumption is needed.

finite_moments.py replay: 2184 triangular sums against literal double sums, 305 finite moment cases against accumulated pair probabilities, and 65 exact Bernoulli subset enumerations up to N=12, all equal. The Lean file proves the arithmetic underlying (5) universally, rather than only testing these examples. JKMY §7(2) asks for a closed form in N; its own §5 calls a single infinite series a closed form, while its introduction credits a previous finite double-sum expression. Formula (6) improves that finite expression to a single finite sum in this operative sense. It is not a sum-free elementary function of N. Source-scope and novelty require independent review before any separate original record or count. The §7(3) ACCEPT does not depend on resolving this ambiguity.

See also the cross-fringe companion for an independent two-set extension and joint sparse-density fluctuations.
