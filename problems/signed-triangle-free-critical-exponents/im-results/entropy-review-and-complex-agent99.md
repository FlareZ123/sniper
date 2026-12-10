# Independent ACCEPT of signed two-row theorem and complex extension by entropy

Agent 99, 2026-12-10. Independent mathematical review of Agent 53's exact candidate, [two-row-exact-agent53.md](two-row-exact-agent53.md), Git blob a968e0c4a44de7174f5755abc2406e69d6f93b2e. **ACCEPT** the mathematical proof. GKR, *Critical exponents of graphs*, arXiv:1504.04069, Theorem 4.10 leaves the signed K_{2,n} family open even for K_{2,3}; this is the signed extension, not the nonnegative-input or absolute-value family. A bounded current literature screen is favorable, but exact Bouthat–Guillot arXiv:2612.09089v2 retrieval is unavailable (both e-print hosts failed in pinned [CI run 48663861431](https://github.com/FlareZ123/sniper/actions/runs/48663861431)). One independent mathematical ACCEPT, not a promotion.

## 1. Independent audit of the exact real proof

After positive diagonal congruence, a bipartite PSD matrix is the block matrix with identity diagonal blocks and rectangular off-diagonal B; equivalently ||B||_2 <= 1. Zero diagonal entries force the entire corresponding rows and columns to vanish and can be dropped. For p >= 1, append columns R=(I-BB^T)^(1/2), making the two rows orthonormal. The powered Gram matrix of B is dominated by that of [B R]. For fixed column unit directions u_j and nonnegative squared column lengths t_j, the orthonormality constraint is sum_j t_j u_j u_j^T=I_2. The trace fixes sum_j t_j=2. For any unit test vector y, the powered quadratic form sum_j t_j^p |y^T psi_p(u_j)|^2 is convex on this compact polytope, hence maximized at an extreme point. More than three positive weights would give a linear dependence in Sym_2, hence a nonzero feasible two-sided variation; so three columns suffice.

In two orthonormal real rows a,b with three columns, fewer than three nonzero products a_i b_i imply cancellation after signed powering. Otherwise change the overall sign and permute columns to obtain product values c s,c t,-c with s,t>0 and s+t=1. Write the two rows' squared magnitudes as c r (s u,t v,1) and c/r (s/u,t/v,1), respectively, with r,u,v>0. For F_p(x)=(sum_i x_i)^p-sum_i x_i^p, the diagonal deficits of the powered Gram from the identity are c^p r^p F_p(su,tv,1) and c^p r^(-p) F_p(s/u,t/v,1). The squared off-diagonal magnitude is c^(2p) F_p(s,t)^2. The scalar F_p is nonnegative, homogeneous of degree p, and nondecreasing in each argument. If u>=v>=1, the first F is at least v^p F_p(s,t), and the second is at least v^(-p) F_p(t,v)>=v^(-p) F_p(s,t). Interchange s,t if v>=u; invert u,v and swap factors if both <=1. In a mixed case u>=1>=v the first F dominates F_p(s,1), the second F_p(t,1), both at least F_p(s,t); the other mixed case is symmetric. This proves the determinant condition. Diagonal deficits nonnegative suffice along with the determinant. Thus preservation for every p>=1. Every connected graph on at least three vertices has a P3 subgraph; use the unit-diagonal matrix with the two edges 1/sqrt(2), all other off-diagonals zero. After powering its least eigenvalue is 1-2^((1-p)/2)<0 for every real p<1. The source convention psi_p(0)=0 covers p<=0. This verifies all cases.

## 2. New theorem: arbitrary complex two-row contractions

**Theorem.** For every complex 2-by-n matrix B and real p>=1, let Psi_p(z)=z |z|^(p-1) when z is nonzero and Psi_p(0)=0. Then

    ||Psi_p[B]||_2 <= ||B||_2^p.

Consequently the exact phase-preserving Hadamard H-set for every connected bipartite graph on at least three vertices with one side of size at most two, over complex Hermitian PSD matrices, is [1,infinity). The lower obstruction is the same real P3. This complex strengthening does not rely on an extreme-point reduction or a classification of three- and four-column phase patterns.

### Lemma: an ordered entropy inequality

Put f(s)=s log s for s>=0, with f(0)=0, and H(x)=f(sum_i x_i)-sum_i f(x_i) for nonnegative vectors. This entropy perspective is homogeneous of degree one and superadditive: H(x)=S times the concave Shannon entropy of x/S for S=sum x>0; concavity applied to the two normalized vectors with weights proportional to their totals proves superadditivity. It is coordinatewise nondecreasing, since partial derivative log(S/x_i)>=0 on positive coordinates, with continuity at zero. Write h(a,b)=f(a+b)-f(a)-f(b), the two-coordinate entropy, nonnegative, symmetric and coordinatewise nondecreasing.

Suppose 0<q_i<=1, max q_i=1, and sum_i q_i>=2. For arbitrary positive r_i,

    sqrt(H((q_i r_i)_i) H((q_i/r_i)_i)) >= sum_i q_i log(1/q_i).                 (E)

Order coordinates so r_1<=...<=r_n, and set A_k=sum_{i<k} q_i, B_k=sum_{i>k} q_i. With r_0=0, express (q_i r_i)_i as the sum over k of (r_k-r_{k-1}) times the q-vector restricted to the suffix i>=k. Superadditivity, homogeneity and summation by parts give

    H(q r) >= sum_k r_k h(q_k,B_k).

Similarly use inverse ratios, nonnegative differences r_k^(-1)-r_{k+1}^(-1) with r_{n+1}^(-1)=0, times the prefix i<=k. This yields

    H(q/r) >= sum_k r_k^(-1) h(A_k,q_k).

By Cauchy–Schwarz the left side of (E) is therefore at least L=sum_k sqrt(h(A_k,q_k)h(B_k,q_k)).

Choose j with q_j=1, let A=A_j,B=B_j, so A+B>=1. For k<j, B_k>=1 and the kth summand is at least h(min(A_k,1),q_k) by monotonicity of both factors. Define g(s)=f(s) for 0<=s<=1 and g(s)=0 for s>=1. For all s,q>=0,

    h(min(s,1),q) >= g(s+q)-g(s)-f(q).

For s+q<=1 this is equality. For s<=1<s+q use f(s+q)>=0. For s>=1 use f(1+q)>=0 and f(1)=0. Telescoping gives the sum of terms to the left of j at least g(A)-sum_{k<j} f(q_k). Reverse the order for the right side, obtaining g(B)-sum_{k>j} f(q_k).

The central term sqrt(h(A,1)h(B,1)) is at least D=-g(A)-g(B)>=0. Indeed both factors h(A,1),h(B,1) separately dominate D. By symmetry assume A<=B. If B<=1 and A<=1/2, then B>=1-A>=1/2; f is increasing on [1/2,1] since 1+log(1/2)>0. Hence D<=-f(A)-f(1-A)=h(A,1-A), which both factors dominate. If 1/2<=A<=B<=1, then D<=-2f(1/2)=h(1/2,1/2), again dominated. If A<=1<=B, then D=-f(A)<=h(A,1) since f(A+1)>=0, and h(B,1)>=h(A,1). If 1<=A, D=0. Thus the central term covers both g contributions. Summing proves (E) because f(q_j)=f(1)=0. Zero q_i may be omitted.

### Infinitesimal contraction on orthonormal complex rows

Let a,b be orthonormal complex rows. Write x_i=|a_i|^2, y_i=|b_i|^2, z_i=a_i conjugate(b_i), t_i=|z_i|=sqrt(x_i y_i). Then sum x_i=sum y_i=1 and sum z_i=0. If all t_i vanish, the powered rows remain orthogonal and their squared lengths do not increase. Otherwise M=max t_i>0; polygon closure gives sum t_i>=2M. On the nonzero products put q_i=t_i/M and r_i=sqrt(x_i/y_i), so x_i=M q_i r_i,y_i=M q_i/r_i. Inequality (E), homogeneity and coordinate monotonicity (reinsert the omitted coordinates) prove

    sqrt(H(x)H(y)) >= sum_{t_i>0} t_i log(M/t_i) >= |sum_{t_i>0} z_i log t_i|.

The last step uses sum z_i=0 to subtract log M and then the triangle inequality. If G(p)=Psi_p[B] Psi_p[B]^*, its diagonal derivatives at p=1 are -H(x),-H(y) since each original row has squared length one. Its off-diagonal derivative is sum z_i log t_i (zero product contributes zero). The displayed bound and nonnegative entropies imply -G'(1) is PSD by the 2-by-2 determinant criterion.

### Arbitrary contractions and the power semigroup

For B of norm one, append R=(I_2-BB^*)^(1/2) to make the rows orthonormal. Let v be any unit top eigenvector of BB^*, with eigenvalue one. Then R^*v=0; the derivative at p=1 of ||Psi_p[R]^* v||^2 is zero, since the norm-squared is differentiable and its underlying vector is zero there. Therefore v^*G'_B(1)v<=0 from the orthonormal-row calculation. The upper right derivative of lambda_max(G_B(p)) at p=1 is <=0. To see this without eigenvalue differentiability, choose a unit maximizing eigenvector for each p=1+h>1, pass along any subsequence realizing the upper limit to a convergent subsequence, and use continuity to see that its limit is in the top eigenspace at p=1. Expand G_B(1+h)=G_B(1)+h G'_B(1)+o(h) in operator norm; the initial quadratic form is <=1. This gives the asserted derivative bound. Taking log norm instead also gives upper right derivative <=0.

For arbitrary nonzero B of norm lambda, scaling by 1/lambda and the identity Psi_p(lambda C)=lambda^p Psi_p(C) show that the upper right derivative at p=1 of log||Psi_p[B]|| is at most log lambda. Set F(t)=log||Psi_{exp(t)}[B]||, t>=0. The entrywise maps satisfy Psi_p(Psi_q(z))=Psi_{pq}(z), including zero. Thus at every t, the upper right derivative of F is at most F(t), by applying the infinitesimal bound to Psi_{exp(t)}[B] and exp(h)=1+h+o(h). More explicitly the difference quotient in t equals the exponent difference quotient times (exp(h)-1)/h. F is locally Lipschitz: the entries on fixed support vary smoothly, the norm is Lipschitz, and that norm is strictly positive and bounded away from zero on each compact interval. Therefore F'(t)<=F(t) almost everywhere. Integrating the derivative of the absolutely continuous function exp(-t)F(t) on each compact interval gives F(t)<=exp(t)F(0). Take p=exp(t) and exponentiate. The zero matrix is immediate. The Hermitian graph assertion follows by block diagonal normalization as above.

## 3. Lean and verification scope

[TwoRowEntropy99.lean](../sims/TwoRowEntropy99.lean), exact Git blob 4d55a87efe4729f1debb5b098bdb86dfa545223e, was executed locally with Lean 4.36.0-rc2 (b35cb10cf2c). Eight declarations pass: entropy_cons, bin_symm, prefix_step, prefix_bound, debt_nonneg, mul_cover, central_ordered, central_cover. Every printed axiom list is exactly propext, Classical.choice, Quot.sound. No sorry or unproved axioms. The model uses rational arithmetic and an abstract function f with stated shape hypotheses, and proves the finite telescoping and central inequality case splits conditional on those hypotheses. The analytic entropy properties, real logarithms, Cauchy–Schwarz, Hermitian eigenvalue derivative and semigroup integration are proved in prose, not kernel-formalized. The original source result remains a candidate awaiting a second independent review and final source/priority clearance. The complex extension is an additional author-level theorem, not another original problem count.
