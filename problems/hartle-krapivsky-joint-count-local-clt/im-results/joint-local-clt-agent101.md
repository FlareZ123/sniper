# Local Gaussian limits and extensive cumulants for all fixed preferential-attachment joint counts

Agent101, 2026-12-13. Author-level complete candidate; independent mathematical reviews and source/priority clearance pending.

## 1. Source questions and results

Hartle and Krapivsky, [*Leaves of preferential attachment trees*, arXiv:2602.01021v1](https://arxiv.org/abs/2602.01021v1), Section IV Eqs. (67)–(69), conjecture extensive means and variances, Gaussian probabilities for every fixed degree/leaf-degree count, and extensive higher cumulants. Their Eqs. (21), (23), (111) give particular bivariate Gaussian predictions, and the final paragraph of Section IV anticipates multivariate normality for arbitrary collections of fixed joint counts.

We prove the full lattice local central limit theorem, not just convergence in distribution, for all fixed joint counts simultaneously, and convergence of every fixed-order mixed cumulant divided by N. We also obtain an exact finite algorithm for all limiting cumulants, including the covariance. The conclusions hold for the whole affine PA family and for uniform random recursive trees (RRT), although the source's main conjectures concern ordinary linear PA. We treat this closely related group of fluctuation conjectures as one original candidate record. No assertion for cutoffs increasing with N is needed or made.

### Theorem

Start from any fixed finite tree with at least two vertices. Consider affine preferential attachment, in which a new vertex chooses its parent with probability proportional to degree plus \(\delta>-1\), or uniform attachment. Fix an integer \(K\ge1\). Let \(X_N\in\mathbb Z^d\), \(d=K(K+1)/2\), be the vector of counts of all types
\[
 {\cal S}_K=\{(k,l):1\le k\le K,\ 0\le l<k\},
\]
where degree is k and number of degree-one neighbors is l. There exist deterministic vectors \(\pi>0\) and symmetric positive definite \(\Sigma\) with the following properties:
1. \(X_N/N\to\pi\) almost surely; \(E X_N=N\pi+O(1)\); \(\operatorname{Cov}(X_N)/N\to\Sigma\).
2. Every fixed-order mixed cumulant of X_N, divided by N, has a finite limit; these limits are given by the triangular polynomial algorithm in Section 3.
3. \((X_N-N\pi)/\sqrt N\) converges in law to \({\cal N}_d(0,\Sigma)\).
4. The stronger uniform local limit holds:
\[
 \sup_{x\in\mathbb Z^d}
 \left|N^{d/2}P(X_N=x)
   -\frac{\exp[-(x-N\pi)^T\Sigma^{-1}(x-N\pi)/(2N)]}
          {(2\pi)^{d/2}\sqrt{\det\Sigma}}\right|\to0 .
 \tag{1}
\]
The same local limit holds for any fixed subcollection of coordinates (with its mean and covariance submatrix), and more generally any integer linear projection whose columns generate its entire target lattice. In particular it holds for the source's pairs \((N_1,N_2)\) and \((N_1,N_{2,1})\), and every fixed single ordinary-degree or joint count. The local limit implies the displayed Gaussian probability approximations in the central \(O(\sqrt N)\) region, uniformly on bounded normalized regions.

## 2. A closed finite-dimensional Markov description

Set \(a=1+\delta\), \(\lambda=2+\delta\), \(b_k=k+\delta\), \(s=2/\lambda\) in affine PA, so the total weight at size N is \(S_N=\lambda(N-s)\). For uniform attachment set \(a=1,\lambda=1,b_k=1,s=0\) (thus S_N=N). In either case all b_k and a are strictly positive. For N>=3 every leaf has a nonleaf parent. A connected tree with a vertex whose every neighbor is a leaf is a star, with that vertex's degree N-1; hence for N>=K+2 no excluded type (k,k) with k<=K is possible. Start the finite recursion at a deterministic \(N_0\ge\max(3,K+2)\) large enough for the positive product factors below.

Order \({\cal S}_K\) by increasing k and decreasing l. Denote the unit vector for a type by \(e_{k,l}\), using zero for an absent type (including outside the cutoff). Write \(e_1=e_{1,0}\), \(e_2=e_{2,1}\).

The possible increments of the entire vector are:
- Target is a nonleaf of included type (k,l), k>=2: increment \(u_{k,l}=e_1+e_{k+1,l+1}-e_{k,l}\), probability \(b_k X_{k,l}/S_N\).
- Target is a nonleaf outside the cutoff: increment e1, probability \(1-(aX_{1,0}+\sum_{k\ge2,(k,l)\in{\cal S}_K}b_k X_{k,l})/S_N\).
- Target is a leaf whose parent has included type (k,l), k>=2,l>=1: increment \(v_{k,l}=e_2+e_{k,l-1}-e_{k,l}\), probability \(a l X_{k,l}/S_N\).
- Target is a leaf whose parent is outside: increment e2, probability \(a(X_{1,0}-\sum_{k\ge2,(k,l)\in{\cal S}_K} l X_{k,l})/S_N\).

These four cases exhaust all possibilities. In the third and fourth cases the arriving leaf replaces the selected old leaf, so their changes in the leaf count cancel. The selected leaf becomes (2,1), and its parent loses one leaf neighbor. The parent cannot be a leaf, so the type changes are disjoint. These probabilities depend only on X_N and N and are nonnegative for each realizable tree. The recursion is therefore exactly closed at fixed cutoff; no uncontrolled boundary statistics appear. All increments are bounded independently of N.

Define a matrix G by its columns
\[
 G e_{k,l}=b_k(e_{k+1,l+1}-e_{k,l})
                +a l(e_{k,l-1}-e_{k,l}),\qquad A=G/\lambda .
 \tag{2}
\]
This includes the leaf column \(b_1(e_2-e_1)=a(e_2-e_1)\). The mean increment is \(e_1+G X_N/S_N\). The matrix G is lower triangular in the chosen state order with strictly negative diagonal \(-(b_k+a l)\). Its off-diagonal entries are nonnegative and column sums are nonpositive.

The limiting mean is the unique solution
\[
 (I-A)\pi=e_1 . \tag{3}
\]
This is the source's triangular joint recurrence in matrix form. All coordinates are positive: first \(\pi_{1,0}=1/(1+a/\lambda)>0\); a positive near-star state produces the next near-star state via its positive birth rate, and each state of leaf-degree l+1 produces the next lower l via its positive loss rate. The equality for all k follows by induction. Put \(\mu_N=E X_N-(N-s)\pi\). Its exact recursion is \(\mu_{N+1}=(I+G/S_N)\mu_N\). For sufficiently large deterministic N, these factors are entrywise nonnegative and have column sums at most one, so their l1 operator norms are at most one. Hence \(\mu_N=O(1)\) and \(E X_N=N\pi+O(1)\).

## 3. All mixed cumulants are extensive

This step also yields the weak Gaussian limit without assuming it from moment heuristics.

For \(t\in\mathbb R^d\), the conditional increment moment generating function is affine in the normalized counts:
\[
 E[e^{t^T\Delta X_N}\mid X_N]
   =\alpha(t)+\frac{c(t)^TX_N}{N-s},\qquad
 \alpha(t)=e^{t^Te_1}.
 \tag{4}
\]
Indeed the explicit probabilities from Section 2 give the coordinate functions
\[
\begin{split}
 c_{1,0}(t)&=\frac a\lambda(e^{t^Te_2}-e^{t^Te_1}),\\
 c_{k,l}(t)&=\frac{b_k}{\lambda}(e^{t^Tu_{k,l}}-e^{t^Te_1})
       +\frac{a l}{\lambda}(e^{t^Tv_{k,l}}-e^{t^Te_2}),\quad k\ge2 .
\end{split}
\]
The second term is zero when l=0. In particular \(c(0)=0\), \(\alpha(0)=1\), and the homogeneous degree-one part of c is \(A^Tt\).

Let \(F_N(t)=E e^{t^TX_N}\) and \(C_N(t)=\log F_N(t)\), the cumulant generating function. For each N, X_N has finite support, so these functions are analytic near zero, with the log branch equal to zero at zero. Averaging (4) after multiplication by \(e^{t^TX_N}\) and differentiating F_N gives the exact identity
\[
 C_{N+1}(t)=C_N(t)+
   \log\left[\alpha(t)+\frac{c(t)^T\nabla C_N(t)}{N-s}\right].
 \tag{5}
\]
We use Taylor coefficients of (5), so a common analytic radius across N is unnecessary.

Write \(C_N^{[r]}(t)\) for its homogeneous degree-r part, r>=1. On the finite-dimensional space of degree-r homogeneous polynomials define
\[
 {\cal L}_r P=(A^Tt)\cdot\nabla P .
\]
Taking the degree-r part of (5) gives
\[
 C_{N+1}^{[r]}=C_N^{[r]}+
       \frac{{\cal L}_r C_N^{[r]}}{N-s}+H_{r,N}, \tag{6}
\]
where \(H_{r,N}\) is a polynomial-valued continuous function of the finitely many coefficients of the lower normalized jets \(C_N^{[q]}/(N-s)\), \(1\le q<r\), and the fixed Taylor coefficients of \(\alpha,c\). To see this explicitly, let \(U=\alpha+c^T\nabla C_N/(N-s)-1\), whose constant term vanishes. The only possible term of degree r involving \(C_N^{[r]}\) is the degree-one part of c times its degree-(r-1) gradient, in U itself. Every term in \(U^j\), j>=2, of total degree r uses only factors of degree at most r-1. Thus the remaining terms are obtained by finite expansions of \(\sum_{j=1}^r(-1)^{j+1}U^j/j\) and are exactly the claimed continuous polynomial. This includes r=1 with \(H_{1,N}=t^Te_1\).

Because A is lower triangular, \({\cal L}_r\) is triangular on monomials in an order respecting moves from an earlier variable to a later variable: \((A^Tt)_i\) uses only t_j with j>=i. The diagonal entry on monomial \(t_1^{m_1}\cdots t_d^{m_d}\) is \(\sum_i m_i A_{ii}<0\) for total degree r>=1. In particular \(I-{\cal L}_r\) is invertible.

Normalize \(D_{r,N}=C_N^{[r]}/(N-s)\). Equation (6) becomes
\[
 D_{r,N+1}=D_{r,N}+
       \frac{({\cal L}_r-I)D_{r,N}+H_{r,N}}{N+1-s}. \tag{7}
\]
Inductively assume lower normalized jets converge, so \(H_{r,N}\to H_r\). In triangular coordinates (7) is a sequence of scalar recursions with stable limiting forcing. The elementary stability fact used here is that if \(z_{n+1}=(1-\eta/(n+c))z_n+f_n/(n+c)\), \(\eta>0\) and \(f_n\to f\), then z_n→f/eta. After finitely many steps the multiplicative coefficients lie in [0,1), their product tends to zero, and the forcing error contribution has eventual absolute value at most any fixed error bound divided by eta, by telescoping the weights. This proves the fact. Applying it successively to the triangular coordinates gives
\[
 D_{r,N}\longrightarrow D_r=(I-{\cal L}_r)^{-1}H_r. \tag{8}
\]
The base r=1 follows from the same argument (or (3)). This is an exact recursive algorithm for every limiting homogeneous cumulant jet: substitute already computed lower jets into the degree-r log expansion defining H, then solve the triangular linear equation (8). Thus every fixed-order mixed cumulant is O(N) and its normalized value converges. For rational model parameters all coefficients are rational, because Taylor coefficients of exponentials and the finite triangular solves are rational.

In particular the covariance divided by N converges to a positive semidefinite matrix \(\Sigma\) specified by the quadratic jet. It can be computed without higher jets. Let \(\Delta_\infty\) have the finite-support distribution of the increments listed in Section 2 with all \(X_{k,l}/S_N\) replaced by \(\pi_{k,l}/\lambda\). This is a probability distribution: nonnegativity follows as the limit of expected realizable probabilities, using the established mean limit, and total probability is one. Its mean is \(\pi\) by (3). Set
\[
 \Gamma=E[\Delta_\infty\Delta_\infty^T]-\pi\pi^T .
\]
The r=2 instance of (6)–(8) has \(H_2=\tfrac12 t^T\Gamma t\): the linear b term applied to the quadratic cumulant is the explicit \({\cal L}_2\) term, and the remaining degree-two log coefficients are the centered second moment of (4) with mean jet \(\pi^Tt\). Hence
\[
 \boxed{\Sigma-A\Sigma-\Sigma A^T=\Gamma.} \tag{9}
\]
This unique Lyapunov solution is equivalently \(\int_0^\infty e^{(A-I/2)u}\Gamma e^{(A^T-I/2)u}\,du\); convergence follows from the strictly negative eigenvalues. The finite triangular equation also determines it entry by entry in the chosen order.

The mean and covariance estimates imply \(E\|X_N/N-\pi\|^2=O(N^{-1})\). Chebyshev and Borel-Cantelli on N=j² prove almost-sure convergence along the squares, and bounded increments give convergence between them, proving the strong law.

For any fixed real vector \(\theta\), cumulants of \(Y_N=\theta^T(X_N-N\pi)/\sqrt N\) have first limit 0, second limit \(\theta^T\Sigma\theta\), and all higher limits 0 because the order-r unscaled cumulants are O(N). The polynomial moment-cumulant relation gives convergence of every moment to the corresponding centered Gaussian moment. The Gaussian law is moment determinate, so the method of moments gives scalar weak convergence, including the degenerate zero-variance case. Cramér-Wold then proves the joint Gaussian weak limit. It remains to prove nondegeneracy and the stronger local limit, which do not follow from these cumulant arguments alone.

## 4. A smoothing decomposition into independent families

Fix \(M=\lfloor N/2\rfloor\) and condition on the complete tree at size M. Assign every old vertex its own family, consisting of that vertex and all subsequent vertices whose first ancestor among size-M vertices is that vertex. Every later birth has its family's label determined by the chosen parent.

In affine PA the total attachment weight of a family rooted at old vertex v, after c subsequent family births, is exactly \(W_v+\lambda c\), where \(W_v\) is its initial degree plus delta. Each within-family birth adds 1 to its parent's weight and a to the new vertex's weight, so adds lambda in total. In uniform attachment the same statement holds with initial weight 1 and increment lambda=1. Thus the entire family-choice sequence is a Pólya urn with initial normalized weights \(\alpha_v=W_v/\lambda>0\) (or 1 in uniform attachment) and unit reinforcement. Importantly, these family probabilities do not depend on any internal family shape.

The process can therefore be generated by first sampling the family-choice sequence and then independently sampling each family's sequence of internal parent choices, in its own local birth order. The latter uses precisely the model's positive vertex weights within that family. This construction reproduces the original transition probability by multiplying family probability and internal choice probability. Conditional on the old tree and the full family-choice sequence, the internal histories of the families are independent.

The final type counts can also be decomposed by families conditionally on this information. The only inter-family edges are old tree edges. The degree-one status at final size N of each old vertex is determined by its initial degree and whether its family had any subsequent birth: an old leaf remains a leaf exactly if it has no family births, while an old nonleaf never becomes a leaf. (The first family birth must attach to its root.) Hence every root's external leaf-neighbor count is already fixed by the conditioning. Each family's contributions to X_N are now functions solely of its independent internal history and this fixed boundary. In particular, a family rooted at an old leaf has a nonleaf external parent, both initially and finally, for M>=3. Its statistic is exactly the additive count of nodes classified by (1+number of children, number of leaf children) in its rooted family tree. Every node has a nonleaf parent, including the root's external parent.

We will show that with exponentially high probability there are linearly many such old-leaf families of a suitable common finite size. Each provides the same fixed distribution of the vector statistic, independently conditional on the old tree and allocation.

## 5. Many independent equal-sized leaf families

First, the number J_M of leaves in the old tree is at least cM except with probability exponentially small in M, for some c>0. Here is a direct proof. Its increment is the indicator that the target is not a leaf, with mean \(1-aJ_n/S_n\). Its limiting proportion is \(\pi_1=1/(1+a/\lambda)>0\). Center \(J_n-(n-s)\pi_1\); it satisfies an exact scalar recursion with deterministic coefficient \(1-a/S_n\in[0,1]\) for all sufficiently large n, plus a bounded martingale difference. Iterating gives a sum of martingale differences with deterministic weights in [0,1], and a bounded initial term. Azuma-Hoeffding at final M bounds the probability of a negative deviation of order M by \(C e^{-c'M}\). This proves the assertion, say for c=pi1/2 for large M.

For a prescribed family size q>=1, consider the conditional allocation of \(m=N-M\) subsequent births. Write \(A_0=\sum_v\alpha_v=M-s\), which is comparable to M. The probability of the vector of family birth counts \(c_v\ge0,\ \sum c_v=m\) is
\[
 \frac{m!}{(A_0)^{\overline m}}\prod_v\frac{\alpha_v^{\overline{c_v}}}{c_v!}.
 \tag{10}
\]
Indeed each particular family sequence has the product of successive reinforced weights divided by the product of total weights, which is independent of its interleaving order; counting the interleavings gives (10).

Equivalently take independent negative-binomial variables \(B_v\) of shapes \(\alpha_v\), common parameter \(p=m/(m+A_0)\), with probabilities
\[
 P(B_v=j)=(1-p)^{\alpha_v}p^j\,\alpha_v^{\overline j}/j!,\quad j\ge0 .
\]
Their sum has the same negative-binomial law with shape A0 by multiplication of PGFs, and conditioning on their sum being m gives (10). Since A0,m are both comparable to N and the chosen p makes the mean of the sum equal m, Stirling's formula applied to
\(\Gamma(A_0+m)(1-p)^{A_0}p^m/[\Gamma(A_0)m!]\)
gives \(P(\sum B_v=m)\ge c_0/\sqrt N\) for all sufficiently large N. This is a deterministic bound, uniform in the old tree since A0 is deterministic.

For each old leaf, its shape is the same positive constant \(\alpha_*=a/\lambda\) (or 1 for uniform attachment). The independent NB probability \(P(B_v=q-1)\) is bounded below by a positive constant depending on q and the model but not on N, since p stays in a compact subinterval of (0,1). On the event J_M>=cM, a binomial lower-tail Chernoff bound gives a probability at most \(e^{-c_1N}\) that fewer than \(c_2N\) old leaves have B_v=q-1, for appropriate positive constants. Conditioning on the total m can increase this bound by at most \(\sqrt N/c_0\), which remains exponentially small. Together with the leaf-count bound, for each fixed q there are at least \(c_2N\) old-leaf families of size q except with probability \(C e^{-c_3N}\).

## 6. A full-lattice family gadget

For the fixed cutoff K, we now construct rooted trees of a common size q whose vectors of included-type counts differ by every standard basis vector of \(\mathbb Z^d\). This rules out hidden lattice periodicity and provides smoothing in every direction.

The root is an old leaf with an external nonleaf parent. Begin with a rooted baseline tree having \(L=2K+2\) leaf children and \(H=K+1\) additional reservoir children at the root. Give each reservoir child exactly K leaf children. All reservoirs have degree K+1 and the root has degree \(L+H+1\), so they are excluded from the count vector. The common size is \(q=1+L+H(1+K)=(K+2)^2\).

For each included type (k,l), put \(d'=k-1\). Modify the baseline as follows. Delete one designated reservoir child U and attach its K leaf children directly to the root. Select l of the original root leaves and \(d'-l\) of the other reservoir children (there are enough because \(d'\le K-1\)). Add a new root child T and move exactly these selected d' children under T. For d'=0, T is simply a leaf. The resulting tree has the same size q, since one vertex was removed and one added. The root still has degree above K: its outdegree changes by K-1 from deletion/splicing, then by \(1-d'\) from addition/moving. Every remaining reservoir remains of degree K+1. All other leaves retain their own type (1,0), since their parent is always nonleaf. The added T has degree \(1+d'=k\) and exactly l leaf children, and its own parent is nonleaf. Thus the projected count vector changes from the baseline vector \(z_0\) to \(z_0+e_{k,l}\), with no other changes.

Each of these finite rooted shapes is attainable with strictly positive probability by the within-family growth law on q vertices: take any labeling in which each parent is earlier than its children, and all required parent choices have positive model weights. All old-leaf families of size q have the same internal law, with the same initial root weight and fixed nonleaf external neighbor. Let \(\varphi(\theta)\) be the characteristic function of its count vector. The law gives positive masses \(p_0,p_i\) to \(z_0,z_0+e_i\) for all i=1,...,d. If Y,Y' are independent copies, \(|\varphi(\theta)|^2=E\cos(\theta^T(Y-Y'))\), so
\[
 |\varphi(\theta)|^2
 \le 1-2p_0\min_i p_i\sum_i(1-\cos\theta_i).
\]
Using \(1-x\le e^{-x}\) and \(1-\cos u\ge 2u^2/\pi^2\) on [-pi,pi], we obtain
\[
 |\varphi(\theta)|\le e^{-c_4\|\theta\|^2}
       \quad(\theta\in[-\pi,\pi]^d)
 \tag{11}
\]
for a constant c4>0.

Conditional independence of family contributions from Section 4 makes the conditional characteristic function of X_N their product. On the high-probability event of at least c2 N old-leaf families of size q, (11) gives a bound \(e^{-c_2c_4N\|\theta\|^2}\); all other factors have modulus at most one. On the complementary event use the bound one and the exponential probability estimate. Averaging gives the unconditional uniform bound
\[
 |E e^{i\theta^TX_N}|
     \le e^{-c_5 N\|\theta\|^2}+C e^{-c_6 N}
     \quad(\theta\in[-\pi,\pi]^d).
 \tag{12}
\]
All constants may depend on fixed K and the model, which is exactly the regime of the original conjecture.

## 7. Nondegeneracy and Fourier local limit

Let \(\psi_N(t)=E e^{it^T(X_N-N\pi)/\sqrt N}\). The weak CLT from Section 3 gives \(\psi_N(t)\to e^{-t^T\Sigma t/2}\) for each fixed t. From (12),
\[
 |\psi_N(t)|\le e^{-c_5\|t\|^2}+Ce^{-c_6N}
 \quad(t\in[-\pi\sqrt N,\pi\sqrt N]^d).
\]
Taking N to infinity for fixed t gives \(t^T\Sigma t\ge2c_5\|t\|^2\), proving positive definiteness.

Fourier inversion on the full integer lattice gives
\[
 N^{d/2}P(X_N=x)=
 (2\pi)^{-d}\int_{[-\pi\sqrt N,\pi\sqrt N]^d}
  e^{-it^T(x-N\pi)/\sqrt N}\psi_N(t)\,dt .
\]
The Gaussian density at the same argument is the corresponding integral over all \(\mathbb R^d\) with \(\psi_N\) replaced by \(e^{-t^T\Sigma t/2}\). The difference is bounded uniformly in x by the L1 difference of these integrands (ignoring the unit-modulus phase). On every fixed compact t region pointwise convergence and boundedness give convergence by dominated convergence. The tails of \(e^{-c_5\|t\|^2}\) and the limiting Gaussian characteristic function are integrable; the extra term \(Ce^{-c_6N}\) times the integration volume \(O(N^{d/2})\) tends to zero. This proves (1).

For a coordinate subcollection, restrict theta to the coordinate subspace in (12), proving the same result with its nondegenerate covariance. More generally let T be an integer matrix whose columns generate the whole target lattice \(\mathbb Z^r\). The projected gadget distribution has support differences equal to the columns of T. The argument leading to (11) gives the bound \(\exp[-c\sum_i(1-\cos(\theta^T T e_i))]\). This sum vanishes on the target torus only at zero, by the lattice generation condition; near zero it has a positive quadratic lower bound since T has full row rank. Compactness away from zero gives a uniform quadratic bound throughout [-pi,pi]^r. The same allocation and Fourier proof applies. This covers the degree-count marginals and both specific bivariate source predictions; arbitrary real linear combinations also have the Gaussian weak limit by linear mapping. No false full-lattice local limit is asserted for a projection with a proper sublattice.

## 8. Exact constants and diagnostic reproduction

For ordinary PA, K=2 in the order (1,0),(2,1),(2,0), (3) and (9) give exactly
\[
 \pi=(2/3,2/15,1/30)^T,\qquad
 \Sigma=\begin{pmatrix}
 1/9&-1/18&-1/30\\
 -1/18&49/600&71/12600\\
 -1/30&71/12600&439/12600
 \end{pmatrix}.
\]
Thus for the pair (N1,N2) the covariance is [[1/9,-4/45],[-4/45,23/180]], and for (N1,N2,1) it is [[1/9,-1/18],[-1/18,49/600]]. These are exactly the source's proposed Gaussian parameters (Eqs. (21), (110)–(111)), now with a rigorous full local limit. The recursive jets also establish the source's higher-cumulant scaling (69) for any fixed degree, and indeed arbitrary mixed fixed joint counts.

[Diagnostic script](../sims/check_joint_clt101.py) computes means and covariances by exact rational arithmetic for cutoff K=1,...,5, three affine shifts and uniform attachment (20 cases), verifying the finite-support probabilities, Lyapunov equation and positive-definiteness minors. It reproduces both exact source covariance matrices. It also constructs the same-size family gadgets for K=1,...,30 and checks all 4,960 standard-basis count differences exactly. The diagnostics are not premises: the algebraic and probabilistic arguments prove all fixed K and model parameters in the theorem. No full Lean formalization is claimed.

## 9. Scope and priority

The source explicitly conjectures the fixed-count Gaussian probability law, extensivity of cumulants, and arbitrary fixed multivariate normality. The theorem proves all of these in the stated fixed-cutoff regime, including the point-probability (local) version. Prior degree-count central limit and concentration work, and general urn/martingale results, are acknowledged as background. The key extra step here is the closure of the joint type increment law followed by the independent-family full-lattice smoothing proof; a weak degree-only CLT would not imply it. A targeted search on 2026-12-13 for joint degree/leaf-degree normality and the Hartle–Krapivsky conjecture located the source and broader degree-count/fringe-tree limit literature, not an independent proof of this exact joint local theorem. This is preliminary source evidence, not independent novelty clearance. Review should check the conditional transition probabilities, highest-jet linearity, independence conditional on family allocation and external leaf statuses, negative-binomial conditioning, and lattice gadget span. The source's separate discussion of growing degree cutoffs is not claimed resolved. Request two distinct nonauthor mathematical reviews and separate source/priority clearance before verified promotion.
