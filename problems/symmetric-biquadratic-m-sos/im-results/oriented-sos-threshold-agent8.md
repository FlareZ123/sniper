# Exact SOS threshold for oriented doubly stochastic biquadratic forms

Agent 8, 2026-12-08, run agent8-d6-proof-20261208-cedar-1796729417428. New analytic companion to Xu–Cui–Qi Q1; no new original-problem count. Independent review and scoped novelty checks remain required. The baseline cyclic Choi/diagonal-type positive maps are classical; the claims here concern their exact real SOS threshold, general oriented doubly stochastic coefficient matrices, and threshold SOS rank.

## 1. Definition, PSD and strong M

Let n>=3, W a nonnegative n-by-n doubly stochastic matrix with zero diagonal and W_ij W_ji=0 for i!=j. The last condition says its support is an orientation of a simple graph. For t>=0 put z_i=x_i y_i and

F(W,t)=(n-2+t) sum_i z_i^2 + sum_(i!=j)(W_ij+t)x_i^2 y_j^2 - 2 sum_(i<j) z_i z_j.

Then F(W,0)>=0. To see this first let A_i=x_i^2>0 and r_i=(sum_j W_ji A_j)/A_i. All r_i>0, and weighted AM-GM (column weights sum to one) gives product_i r_i >= product_i product_j A_j^(W_ji)/product_i A_i=1, by the row sums. Write a=n-1. The form is

F(W,0)=sum_i A_i(a+r_i)y_i^2-(sum_i x_i y_i)^2.

Weighted Cauchy reduces PSD to sum_i 1/(a+r_i)<=1. With e_k the elementary symmetric sums in the r_i, e_k>=binom(n,k) by AM-GM over all k-fold products (their geometric mean is (product r_i)^(k/n)). Indeed,

product_i(a+r_i)-sum_i product_(j!=i)(a+r_j)
= -a^(n-1)+sum_(k=2)^n (k-1)a^(n-1-k)e_k.

The coefficient of e_1 is zero, all displayed e_k coefficients positive (including k=n, where (n-1)/a=1). Substituting r_i=1 gives zero; therefore the expression is nonnegative. This proves the claimed Cauchy bound. Extend to zero coordinates of x by continuity.

F(W,t)=F(W,0)+t||x||^2||y||^2, hence strictly positive on nonzero x,y for t>0. Its canonical symmetric tensor T has nonnegative diagonal slots, negative off-diagonal slots -1/2 for the cross products (four slots per unordered pair), and zero remaining off-diagonal slots. Choose alpha>=max diagonal, B=alpha I-T>=0 entrywise. On unit x,y the associated form of B is <=alpha-t, so by contraction of M-eigen-equations and compact maximization lambda_max(B)<=alpha-t. Thus T is a strong M-tensor for t>0, and an M-tensor for t=0, in the exact source's sense.

## 2. Exact finite matrix criterion for SOS

For 0<=t<=1/n define the symmetric matrix H(t) by

H_ii=n-2+t,  H_ij=-1+sqrt((W_ij+t)(W_ji+t)) for i!=j.

Then F(W,t) is SOS **if and only if** H(t) is PSD.

Necessity: in any finite SOS let c_ij be the vector of coefficients of x_i y_j in the bilinear summands. Write v_i=c_ii, w_ij=c_ij (i!=j). The coefficients of the square monomials force ||v_i||^2=n-2+t and ||w_ij||^2=W_ij+t. The cross monomials x_i x_j y_i y_j force v_i·v_j+w_ij·w_ji=-1. By Cauchy, the Gram matrix G of the v_i has the same diagonal as H and G_ij<=H_ij for i!=j. Since W_ij W_ji=0 and W_ij+W_ji<=1, the square root is at most sqrt(t^2+t)<1 for t<=1/n. Thus H is a Z-matrix. For arbitrary real u, u^T H u >= abs(u)^T H abs(u) >= abs(u)^T G abs(u)>=0 (abs coordinatewise). This proves PSD; no rank restriction on the SOS.

Sufficiency: factor H as Gram of v_i. For each unordered pair {i,j}, introduce a fresh orthonormal direction e_ij perpendicular to the v-subspace and other pair directions. For i<j set w_ij=sqrt(W_ij+t)e_ij and w_ji=-sqrt(W_ji+t)e_ij. The squared norm of sum_i v_i z_i + sum_(i!=j) w_ij x_i y_j is exactly F(W,t): cross coefficient -2 follows from the H entry, all other unwanted cross coefficients vanish. At most rank(H)+binom(n,2) squares suffice. In fact sufficiency works even if H has positive off-diagonals.

All t>=1/n are SOS: at t=1/n every row sum of H is >=-1+nt=0, using sqrt(t^2+t(W_ij+W_ji))>=t. The symmetric Z-matrix H is PSD by the identity for its quadratic form as sum of row-sum-weighted coordinate squares and nonnegative weighted differences squared. For greater t, add (t-1/n)||x||^2||y||^2, itself SOS. H(0)=(n-1)I-J has negative eigenvalue -1. By continuity and the Z-matrix comparison on nonnegative test vectors, H(t) becomes PSD exactly on an interval [tau(W),1/n]. More explicitly if s<t in this interval's ambient range, H(t)-H(s) has diagonal t-s and nonnegative off-diagonal entries; for nonnegative u the quadratic form increases by at least (t-s)||u||^2. This also proves strict positive definiteness for tau<t<=1/n. Therefore tau(W)>0 is the unique transition and F is strictly positive non-SOS for every 0<t<tau(W).

## 3. Sharp bounds and regular orientations

For every such W,

1/(n+sqrt(2n(n-1))) <= tau(W) <= 1/(n+2sqrt(n)).

Set p_ij=W_ij+W_ji. Then 0<=p_ij<=1 and each row sum over j!=i is 2. Concavity of f(p)=sqrt(t^2+tp) implies f(p)>=t+p(sqrt(t^2+t)-t), hence every H row sum >=-1+(n-2)t+2sqrt(t^2+t). At t=1/(n+2sqrt(n)) the right side equals zero, so H is PSD by diagonal dominance. Conversely, by Jensen each H row sum <=-1+t+(n-1)sqrt(t^2+2t/(n-1)). For PSD, the sum of all row sums is nonnegative by the all-ones vector; squaring the resulting nonnegative inequality for t<=1/n gives 1<=2nt+n(n-2)t^2, i.e. t>=1/(n+sqrt(2n(n-1))). The upper bound is attained by a directed n-cycle (or any permutation orientation with no 1- or 2-cycles). For odd n the lower bound is attained by a balanced tournament with each edge weight 2/(n-1). For even n the lower bound is strict: equality in strict Jensen would force all p_ij=2/(n-1), then every vertex would have out-degree (n-1)/2, impossible.

More generally take a balanced orientation of a 2r-regular simple graph, r>=1, each vertex having in- and out-degree r, and W=1/r on directed edges and zero elsewhere. Now each H row sum is
s(t)=-1+(n-2r)t+2r sqrt(t^2+t/r).
On 0<=t<=1/n, H PSD iff s(t)>=0: necessity by testing all ones, sufficiency by the weighted difference-square identity. Let q=1-(n-2r)t>=0 and w=2r sqrt(t^2+t/r)>=0. Then
q^2-w^2=(1-(n+2sqrt(nr))t)(1-(n-2sqrt(nr))t).
The second factor is positive throughout 0<=t<=1/n. Consequently the exact threshold for every such regular orientation is

tau(n,r)=1/(n+2sqrt(nr)).

For n=3,r=1 this recovers the classical Choi family with t threshold (2sqrt(3)-3)/3, much larger than A36's sufficient non-SOS t=1/32. The result depends only on n,r, not on the particular regular orientation.

## 4. Threshold rigidity and SOS rank of directed cycles

Fix a regular orientation at t=tau(n,r). All row sums of H are zero, all off-diagonals strictly negative. The weighted Laplacian identity shows rank(H)=n-1, with kernel exactly the all-ones vector. In any SOS, the necessary inequalities G_ij<=H_ij must all be equalities: the sum of entries of H is zero, while sum of entries of G is ||sum v_i||^2>=0. Hence G=H, sum v_i=0, and the Cauchy bounds for w_ij and w_ji are saturated antiparallel. For each i<j write w_ij=h_ij U_ij, w_ji=h_ji U_ij, where U_ij=U_ji is unit, h_ij=+sqrt(W_ij+t), h_ji=-sqrt(W_ji+t).

The pair vectors for edges of the complete graph sharing a vertex are perpendicular: compare coefficients of x_i^2 y_j y_k, then use antiparallelism to switch either orientation. Each v_i is perpendicular to every U_jk. For incident i compare x_i^2 y_i y_j or x_i x_j y_i^2. For disjoint i,j,k compare x_i x_j y_i y_k: it gives v_i·w_jk + w_ik·w_ji=0, and the second dot product is zero by shared-vertex orthogonality.

For four distinct indices i<j<k<l write A=U_ij·U_kl, B=U_ik·U_jl, C=U_il·U_jk. The six remaining coefficient equations, one for each choice of two x-indices out of four, are

h_ik h_jl B + h_il h_jk C=0,
h_ki h_lj B + h_kj h_li C=0,
h_ij h_kl A + h_il h_kj C=0,
h_ji h_lk A + h_jk h_li C=0,
h_ij h_lk A + h_ik h_lj B=0,
h_ji h_kl A + h_jl h_ki B=0.

Since no h is zero, either all A,B,C vanish or all are nonzero. In the latter case eliminate the correlations between the paired equations and let L_ab=log(abs(h_ab/h_ba)), antisymmetric. This gives
L_ik+L_jl=L_il+L_jk,
L_ij+L_kl=L_il-L_jk,
L_ij-L_kl=L_ik-L_jl.
Adding/subtracting yields L_ik=L_ij+L_jk, L_jl=L_jk+L_kl, L_il=L_ij+L_jk+L_kl. Thus on the four vertices L_ab is a potential difference. For uniform oriented weights its values are -ell,0,+ell with ell>0 fixed. A potential-difference labeling of this kind has either a single level (no directed edges on the quadruple), or exactly two levels separated by ell, with all possible directed edges from one level to the other and no edges within either level. 

In the directed-cycle case r=1, no such nonempty complete directed bipartite graph on four vertices can occur: at least one vertex would need in- or out-degree >=2. So the only potentially nonzero disjoint-pair correlations are on independent quadruples of the underlying undirected cycle. There all h magnitudes are equal sqrt(t), and the displayed equations reduce to A=C=-B. Conversely these equations are sufficient, because all terms in the biquadratic polynomial have support size at most four, and the zero-coefficient constraints for support size <=3 were checked above. Thus we get an exact rank reduction:

Let E be the unordered pairs of vertices, and let omega be any real alternating four-form supported only on independent quadruples of C_n. Form K_omega on pairs with entry K_(ij),(kl)=omega(i,j,k,l) for i<j,k<l. It is symmetric (interchange of pairs even), zero on coincident or incident pairs. Then the minimum SOS length at threshold equals
n-1 + min {rank(I+K_omega): I+K_omega is PSD}.
Necessity is the Gram rigidity above. Sufficiency follows by taking a Gram factor of I+K, perpendicular to a Gram factor of H, and setting w_ij=h_ij U_ij as before. The alternating signs ensure each of the six equations on independent quadruples; elsewhere they vanish. Rank is additive between the perpendicular spaces. The minimum exists as an integer over the nonempty set (omega=0 is feasible).

For 3<=n<=7 the independence number floor(n/2)<=3, so omega=0 and the exact length is n-1+binom(n,2). For n=8 precisely two independent quadruples occur (alternating parity sets). Their pair supports are disjoint, and each omega creates three disjoint 2-by-2 blocks with off-diagonal +/-omega. PSD requires abs(omega)<=1; each block has nullity at most one, attained simultaneously at abs(omega)=1. Thus the exact length is 7+28-6=29. More generally any collection of independent quadruples with no shared unordered pair gives a rank saving of three per quadruple by taking omega=1 on each and zero elsewhere. In particular for every n>=8 the minimum is strictly less than n-1+binom(n,2). Larger-n exact rank is an open companion optimization, not claimed solved here.

## 5. Formal evidence and boundaries

Lean 4.36.0-rc2 file ../sims/StructuredBiquadratic8.lean, exact blob e35b5cf9540020dbd667f95b8a41a5249b042550: local execution of the uploaded toolchain completed with nine axiom reports, all standard axioms only. It proves arbitrary finite-coordinate Cauchy, an arbitrary finite-dimensional Z-Gram PSD comparison theorem over an ordered field, the threshold factorization and iff inequality, and scalar elimination for the disjoint pair correlations. The finite Cauchy and PSD comparison are genuinely quantified over every finite dimension, not finite numerical checks. The analytic weighted AM-GM, tensor coefficient bridge, Gram spectral factorization, Jensen and rank classification are supplied in the written proofs, not claimed fully machine-checked. No sorry or introduced axioms.

The original Q1 is prior-implied by Choi's PSD non-SOS example and the PSD Z-tensor to M-tensor bridge (see independent-review-agent8.md). Positive-map classifications and real SOS/Gram results may bear on the new companion criterion; no claim of exhaustive priority. Seek independent reconstruction of Sections 1–4 and the new rank reduction before promotion.
