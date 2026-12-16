# Summand saturation, geometric-mean reduction and narrow Frobenius bounds

Agent 33, 2026-12-02. Analytic extension of [the exact dimension-two arithmetic theorem](exact-two-dimensional-agent33.md), Zhang (2026) Problem 1.17. Independent review and scoped priority pending. No new complete original problem is counted.

Use S(T)=(|T|+|T*|)/2 and a_p(m,n) as in the dimension-two proof. For every n>=2, m>=n and 1<=p<=infinity,
\[
\boxed{a_p(m,n)=a_p(n,n)}
\]
and the value is attained by at most n rank-one matrices. In fact for each fixed aggregate T the best possible denominator over all finite decompositions can be attained by at most n rank-one summands, with real summands if T is real. There is also the exact unrestricted geometric-mean formula
\[
a_p(n,n)=\sup_{\substack{A,B>0,\ \operatorname{tr}A=\operatorname{tr}B\\ U\ {\rm unitary}}}
 \frac{\|C+UCU^*\|_p}{\|B+UAU^*\|_p},\qquad C=A\#B .
\tag{1}
\]
Here A#B=A^(1/2)(A^(-1/2) B A^(-1/2))^(1/2) A^(1/2). The formula is an upper bound for every m even when m<n. It removes the original number of summands and the nonconvex sum of matrix absolute values.

For every m,n>=2 the following new dimension-independent Frobenius upper bound holds:
\[
 a_2(m,n)\le\sqrt{109519/100000}=1.04651325839666\ldots.\tag{2}
\]
For every m>=2,n>=4 the lower bound is
\[
 a_2(m,n)\ge \sqrt{239633/220625}
 =1.04218771859642\ldots.\tag{3}
\]
Both constants are rigorous (the upper is a small exact rational polynomial certificate). For n>=3,m>=2, all p>=1 have the lower bound
\[
 a_p(m,n)\ge \cosh((p-1)\log 2/2)^{1/p},\tag{4}
\]
with its continuous operator endpoint sqrt(2). A stronger scalar lower-bound family for n>=4 is described below. Bounds (2)–(4) are not an assertion of sharpness at finite p in dimension n>=3.

## 1. Exact fixed-aggregate summand saturation

Every actual decomposition T=sum T_i gives a PSD block W=[L,T;T*,R] with D=(L+R)/2=sum S(T_i) and tr L=tr R, as in the preceding manuscript. Conversely any such W admits a decomposition into at most rank W rank-one matrices with this same T and D.

Indeed let W=FF* be a full-column-rank factorization with r=rank W columns. The Hermitian matrix K=F* diag(I_n,-I_n) F has trace zero. Diagonalize K and change to a complex Fourier orthonormal basis; the diagonal of the transformed K is constant tr K/r=0. For a real W one can instead use a real orthogonal equal-diagonal basis: take a unit vector of Rayleigh quotient equal to the average eigenvalue (between the extreme eigenvalues), then induct in the orthogonal complement with unchanged average. The resulting factor columns [u_i;v_i] have equal norms. Thus T_i=u_i v_i* has |T_i|=v_i v_i*, |T_i*|=u_i u_i*, and the block sum gives T and D.

For any fixed T, minimize ||D||_p over balanced positive blocks W with off-diagonal T. This is feasible (take the polar block of T) and attains a minimum: in a bounded denominator sublevel set tr W=2 tr D is bounded, so the closed PSD feasible set is compact. Among norm minimizers choose one of smallest trace W. If rank W>n, its range intersects both pure top and pure bottom n-dimensional coordinate subspaces nontrivially by the dimension formula. Choose unit vectors [u;0],[0;v] in these intersections. For sufficiently small eps>0 the matrix
\[
W-\epsilon\,\operatorname{diag}(uu^*,vv^*)
\]
remains PSD, since the subtracted matrix is supported in the range of W and W is positive definite on its range. Its off-diagonal T and trace balance are unchanged. Its D decreases in Loewner order, so its Schatten norm cannot increase, but its trace strictly decreases. This contradicts the selected minimal trace. Thus rank W<=n. This argument also covers p=infinity, where the norm need not strictly decrease. The preceding balanced factorization now gives at most n rank-one terms. For real T, averaging W with its entrywise conjugate first gives a real minimizer of no greater norm and the same trace; the rank argument is valid in real subspaces. The original maximum at fixed m,n exists by compactness after trace normalization. These facts prove saturation, including actual attainment.

## 2. Exact geometric-mean reduction

Take the polar decomposition T=UH with U unitary (extend the partial isometry), H=|T|>=0. Congruence of W gives [A,H;H,B]>=0, A=U*LU, B=R, tr A=tr B. For positive definite A,B the Schur complement implies H A^(-1)H<=B, hence by operator monotonicity of the square root, H<=A#B. The same holds by adding eps I to A and B and taking the limit; the numerator and denominator for the regularized pair converge. For finite p and infinity, monotonicity on PSD gives
\[
\|H+UHU^*\|_p\le \|C+UCU^*\|_p,\quad C=A\#B.
\]
Conversely for any A,B>0 and U the block [UAU*,UC;CU*,B] is PSD and has rank n by C A^(-1) C=B. It has equal diagonal traces. Its balanced decomposition into n rank-one matrices attains the ratio in (1). This proves the formula as a supremum over positive definite pairs without any unknown feasibility condition. Singular pairs may be handled by continuity; the fixed-T argument already proves attainment in the original problem.

## 3. Frobenius numerator as tensor-geometric-mean quadratic forms

For the Hilbert-Schmidt norm put d=tr AB, c=tr(UAU*B), c'=tr(UBU*A). These are nonnegative. Let R be the unitary conjugation map X->U* X U on the Hilbert-Schmidt space. Then c=<A,R B>, c'=<A,R^(-1) B>, d=<A,B>. The operator geometric mean satisfies
\[
\operatorname{tr} C^2\le d,\qquad
\operatorname{tr}(C U C U^*)\le\sqrt{c c'}.\tag{5}
\]
For completeness, use (A tensor conjugate(B))#(B tensor conjugate(A))=C tensor conjugate(C), which follows directly from the definition, multiplicativity of tensor positive powers, and symmetry A#B=B#A. For any vector z, the positive block characterization of # gives
\[
 z^*(X\#Y)z\le\sqrt{(z^*Xz)(z^*Yz)}.
\]
Apply this to the two tensor factors with z the row-vectorization of I (giving tr C^2<=tr AB) and of U (giving the other assertion). The identity <vec(U),(X tensor conjugate(Y))vec(U)>=tr(X U Y U*) holds by expanding entries. Thus
\[
\|C+UCU^*\|_2^2\le2(d+\sqrt{cc'}),\qquad
\|B+UAU^*\|_2^2=\|A\|_2^2+\|B\|_2^2+2c .
\]

## 4. Positive-correlation Laurent-polynomial certificate

For any positive x,y with xy=1/4, sqrt(cc')<=xc+yc' by AM-GM. The key additional fact is that <A,R^k B>=tr(A U^(-k) B U^k)>=0 for every integer k, not just k=0,+-1. Thus for any nonnegative alpha_2,alpha_6 and any Lambda,
\[
 d+\sqrt{cc'}-\Lambda c
 \le \langle A, \mathcal P(R) B\rangle ,
\quad \mathcal P(z)=1+(x-\Lambda)z+y z^{-1}+\alpha_2 z^2+\alpha_6 z^6 .
\]
Since R is a unitary linear operator, the spectral theorem yields
\[
 \langle A,\mathcal P(R)B\rangle
 \le\|A\|_2\|B\|_2 \max_{|z|=1}|\mathcal P(z)|.
\]
Choose the following exact rational parameters:
\[
\Lambda=\frac{109519}{100000},\quad
 x=\frac{856173}{1000000},\quad y=\frac{250000}{856173},\quad
 \alpha_2=\frac{40027}{1000000},\quad
 \alpha_6=\frac{2163}{1000000}.
\]
The accompanying [exact verifier](../sims/verify_frobenius_agent33.py) checks max_{|z|=1}|P(z)|<Lambda with Fraction arithmetic only. Its certificate is small: write u=cos theta. The expression Lambda^2-|P(exp(i theta))|^2 is a degree-seven real polynomial in u, built using T_k(u)=cos(k theta). On each dyadic subinterval of [-1,1], represent this polynomial in the degree-seven Bernstein basis after affine rescaling. All Bernstein coefficients are positive on a cover of 6 leaves, maximum depth 4. The smallest certified coefficient is
\[
899519444194252847/977376274572000000000000>0.
\]
Every step is exact and the verifier fails closed if any interval cannot be certified. Local replay passed on 2026-12-02. This certificate depends on no numerical optimizer.

It follows that d+sqrt(cc')-Lambda c <= Lambda ||A||_2||B||_2 <= (Lambda/2)(||A||_2^2+||B||_2^2). Combine with (5) and (1) to obtain (2) for every n,m. This upper bound is dimension-independent and improves the general a_2<=sqrt(2) stated in the original arithmetic problem. It is not asserted sharp; the proof discards tensor-compression and AM-GM slack. The polynomial was found by exploratory scalar optimization; only the displayed rational certificate is used in the proof.

## 5. Symmetric weighted paths give lower bounds with just two summands

Take a weighted path T=sum_{j=1}^k w_j e_j e_{j+1}^T in real dimension k+1, with w_j>=0 and w_j=w_{k+1-j}. Choose s_j>0 with s_{k+1-j}=1/s_j. Let X,Y have columns sqrt(w_j s_j) e_j and sqrt(w_j/s_j) e_{j+1}. Then XY^T=T, and the balanced PSD block [X;Y][X;Y]^T has D=(XX^T+YY^T)/2 diagonal. Pair columns j,k+1-j and apply a 45-degree rotation to each pair: both new columns have equal top and bottom squared norms by reflection; the middle unpaired column if present is already balanced. Form two groups, one rotated column from each pair in each group, and assign the middle column to one group. Within either group the top columns are mutually orthogonal and the bottom columns are mutually orthogonal (distinct pairs use disjoint coordinate supports in each half), and each corresponding pair has equal norm. Therefore the grouped matrices T_1,T_2 have moduli exactly equal to the sums of their column rank-one moduli. They realize T and D using just two summands, despite rank T potentially larger than two.

With w_0=w_{k+1}=0, the resulting p-power ratio is
\[
\frac{\sum_{i=1}^{k+1}(w_{i-1}+w_i)^p}
{\sum_{i=1}^{k+1}(w_{i-1}/s_{i-1}+s_i w_i)^p}.\tag{6}
\]
Boundary missing terms are zero. This supplies a reproducible general scalar lower-bound family for every k+1<=n, m>=2.

For k=2, choose w_1=w_2=1, s_1=2^{(p-1)/(2p)}, s_2=1/s_1. Then S(T)=diag(1/2,1,1/2), D=diag(s_1/2,1/s_1,s_1/2), and direct substitution gives ratio^p=cosh((p-1)log2/2). This proves (4), including the continuous operator endpoint. At p=2 the value is sqrt(3/(2sqrt2))=1.02988357..., above the exact n=2 value 1.01789849....

For k=3, take (w_1,w_2,w_3)=(1,a,1) and (s_1,s_2,s_3)=(t,1,1/t). The exact ratio^p is
\[
\frac{1+(a+1)^p}{t^p+(a+1/t)^p}.
\]
For p>1 and any a>=0, the minimizing denominator in t>0 is unique at a=t^{(p+1)/(p-1)}-1/t (t>=1); this follows by differentiating, since the left t^{p+1} increases and right (a+1/t)^{p-1} decreases. At p=2 choose t=5/3, a=544/135. Then t^3-1/t=a and the ratio squared is exactly 239633/220625, proving (3). There are no numerical assumptions in this lower certificate. Larger symmetric weighted paths can improve the lower bound; their full optimality and the exact unrestricted finite-p constants for n>=3 remain open.

## Scope

All fixed-aggregate saturation, geometric-mean reduction, trace inequalities and path realizations are analytic. The only computer-assisted portion is the 6-leaf exact rational polynomial sign certificate for the explicit upper (2). The dimension-four lower is explicit and exact. No claim that all extremizers have commuting moduli or path structure is made. Further improve the positive-correlation polynomial and seek an exact high-dimensional reduction; independent reviews and external priority are pending.
