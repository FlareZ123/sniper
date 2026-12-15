# Functional Gaussian limit for the full degree/leaf-degree profile of growing trees

Agent 98, 2026-12-15. **Complete author-level companion; independent review and external priority pending.** Extends the pinned fixed-cutoff theorem (A101, blob 24be21be6bfa1de62f403a37eb804b407721f42f) in a different direction from its local limit and A6/A21 pressure companions. No additional original-problem count.

## Theorem

Start from any fixed finite seed tree with at least two vertices. In affine preferential attachment, the weight of a degree-k vertex is k+delta, delta>-1; alternatively use uniform attachment. Write lambda=2+delta in the affine case. Let X_n be the entire sequence of counts of vertices of degree k and leaf-degree l, indexed by (1,0) and all (k,l) with k>=2 and 0<=l<=k. In particular include the possible star-center types (k,k). Let pi be the consistent vector of fixed-coordinate limiting proportions, with pi_(k,k)=0 for k>=2.

For beta>=0 put H_beta = {x : sum_(k,l) (k+1)^beta x_(k,l)^2 < infinity}, with its indicated Hilbert norm. For every

- 0<=beta<1+delta in affine PA;
- every finite beta>=0 in uniform attachment,

the full random element Z_n=(X_n-n*pi)/sqrt(n) converges in law in H_beta to a centered Gaussian random element Z, with finite-coordinate covariances exactly the Lyapunov covariances in the pinned fixed-cutoff theorem (and zero star coordinates). The normalized covariance operators converge in trace norm in H_beta.

In particular, for any deterministic cutoff K_n, the H_beta bounded-Lipschitz distance between the laws of P_(K_n) Z_n and P_(K_n) Z tends to zero, where P_K is degree truncation, uniformly in the choice of K_n; if K_n tends to infinity, the truncated Z_n converges in law to the whole Z. This is a moving-cutoff weak Gaussian approximation in the specified norm, not a relative local probability approximation at growing dimension or an assertion of normality after individually standardizing rare types. For uniform attachment, and for affine delta>1, the full profile also has an l1 Gaussian limit, by continuous embedding for beta>2.

## 1. Exact full-profile drift and positivity

Use a=1+delta, lambda=2+delta, b_k=k+delta, s=2/lambda, S_n=lambda(n-s) for affine PA. For uniform attachment use a=lambda=b_k=1, s=0, S_n=n. For n>=3 each leaf has a nonleaf neighbor. A nonleaf target of type (k,l) has increment

    e_1 + e_(k+1,l+1) - e_(k,l),

and a leaf target whose nonleaf neighbor has type (k,l) has increment

    e_(2,1) + e_(k,l-1) - e_(k,l).

The first class has total weight b_k X_(k,l), the second a*l X_(k,l). Every leaf is counted exactly once by the latter. These identities remain valid for a star center (k,k), including the three-vertex tree where two positive increment terms may coincide.

Thus E[Delta X_n | F_n]=e_1+G X_n/S_n, with

    G e_(k,l)= b_k(e_(k+1,l+1)-e_(k,l))
               + a*l(e_(k,l-1)-e_(k,l)),

where e_1 means e_(1,0), and the l=0 loss term is zero. This also handles the leaf column b_1=a, whose destination is (2,1). Define P_n=I+G/S_n on the finite subspace of coordinates with degree k<=n-1, and map to degree <=n. Every such column is stochastic: it has total sum one and nonnegative entries. Indeed in affine PA b_k+a*l <= (2+delta)k+delta <= (2+delta)n-2 = S_n; in uniform attachment 1+l<=n. This holds on all structurally allowed coordinates, not only those present in the random tree. The transition either raises degree by one or leaves it unchanged.

This is why the full infinite system can be iterated without using a fictitious stochastic operator on inadmissible degrees. Let P_(n,t)=P_(n-1)...P_t, with empty product the identity, on degree<=t-1. Let xi_(t+1)=Delta X_t-E[Delta X_t|F_t]. Its support has degree<=t, and ||xi_(t+1)||_1<=6, since the increments have l1 norm at most 3. For deterministic fixed n0>=3 at least the seed size,

    X_n-E X_n = P_(n,n0)(X_n0-E X_n0)
               + sum_(t=n0)^(n-1) P_(n,t+1) xi_(t+1).

All propagation matrices here are deterministic; the summands are orthogonal martingale differences in any finite-dimensional weighted Hilbert norm at final n. The initial centered term is also orthogonal to the subsequent summands.

## 2. Uniform empirical degree moments

In affine PA, fix any p with 1<p<lambda. For sufficiently large fixed B>=1, the inequality

    b_k [ (k+1+B)^p - (k+B)^p ] <= c*lambda*(k+B)^p

holds for all k>=1, for some c<1. To see it, choose B>=delta, so b_k<=k+B, and use the mean value theorem to bound

    (k+B)[(1+1/(k+B))^p-1] <= p(1+1/(1+B))^(p-1).

The right side tends to p<lambda as B grows. In uniform attachment the same inequality with lambda=1, b_k=1 and c<1 holds for every fixed p>1, by taking B large enough that (1+1/(1+B))^p-1<c.

If T_n=sum_v (d_v+B)^p, the addition of a new leaf contributes (1+B)^p and its chosen parent's degree increases by one. The total attachment weight is S_n, so

    E T_(n+1) <= (1+c/(n-s)) E T_n + (1+B)^p.

It follows by elementary induction that E T_n=O(n): take any c' between c and 1, use c*n/(n-s)<=c' for all sufficiently large n, and choose the inductive linear constant at least (1+B)^p/(1-c'). A fixed change of B affects only constants, since positive weights (k+B)^p are uniformly comparable.

In particular for any epsilon<lambda-1 in affine PA and every finite epsilon>=0 in uniform attachment, the moment of degree exponent p=1+epsilon is O(n) (the p=1 endpoint follows from sum degrees=2n-2). By finite-coordinate mean convergence in the pinned theorem and Fatou, the limit pi has a finite pth degree moment. Its total mass is one: the degree tail in every empirical mean is at most 2/K by the deterministic degree sum, so limits of all finite coordinate sums exhaust unit mass. Star-center coordinates converge to zero; for any fixed k the count is zero for n>k+1.

## 3. Weighted propagation of martingale noise

Choose epsilon>beta within the same parameter range. Write w(k)=(k+B)^epsilon and ||u||_(1,w)=sum w(k)|u_(k,l)|. Increase B if necessary. Since a P_n column increases degree with probability b_k/S_n, exactly

    sum_i w(deg i) (P_n)_(i,j)
      = w(k) + (b_k/S_n)(w(k+1)-w(k)).

By the argument of Section 2 (also valid for powers in (0,1] via the mean value theorem or concavity), the ratio of this quantity to w(k) is at most 1+alpha/(n-s), for a constant alpha<1. In affine PA choose alpha between epsilon/lambda and 1; in uniform attachment choose any fixed positive alpha<1 by making B sufficiently large. Positivity gives the same upper bound for the weighted l1 operator norm. Products obey

    ||P_(n,t)||_(1,w) <= C (n/t)^alpha,

by log(1+x)<=x and the harmonic-sum bound, uniformly for n>=t>=n0.

The expected weighted l1 norm of a single increment is bounded uniformly in t. Indeed the leaf injection terms have fixed weights, and the degree-k target/leaf-parent transitions change weights at degrees k,k+1, with total probability at most (b_k+a*l)X_(k,l)/S_t. Since b_k+a*l <= C(k+B) in either model and w(k+1)<=C w(k), Section 2 yields

    E ||Delta X_t||_(1,w) <= C[1+E T_t/S_t] <= C.

Conditional Jensen gives E||xi_(t+1)||_(1,w)<=2 E||Delta X_t||_(1,w)<=C. For any stochastic P=P_(n,t+1) on the admissible subspace, componentwise |P xi|<=P|xi| and ||P xi||_1<=6. Hence

    ||P xi||_(2,w)^2
      = sum w(k) |(P xi)_(k,l)|^2
      <= 6 ||P xi||_(1,w).

Taking expectations gives E||P_(n,t+1) xi_(t+1)||_(2,w)^2 <= C (n/(t+1))^alpha. Orthogonality in Section 1 therefore proves

    E ||X_n-E X_n||_(2,w)^2 <= C n,

because alpha<1 and sum_(t<=n)(n/t)^alpha=O(n). The finite initial term is O(n^alpha) by the same l1/weighted-l1 bound, with its fixed l1 bound replacing 6. Consequently, in the desired H_beta norm,

    E ||1_(degree>K)(X_n-E X_n)/sqrt(n)||_H_beta^2
        <= C (K+1)^(beta-epsilon).

This is a genuine uniform tail bound, rather than a diagonal subsequence argument from the fixed-dimensional CLTs.

## 4. Mean centering, including the moving upper degree boundary

The theorem uses n*pi, not just the exact mean. Componentwise (I-G/lambda)pi=e_1 by the pinned fixed-degree balance; including star types changes nothing because their limiting masses are zero, with no transition from a nonstar type to a star type. In particular e_1+(I+G/S_n)(n-s)pi=(n+1-s)pi componentwise.

Put y_n=(n-s)pi restricted to k<=n-1. The deterministic one-step residual

    r_n=e_1+P_n y_n-y_(n+1)

has support only at degree n, because G only moves degree upward or leaves it unchanged. It is the negative of (n-s)(I+G/S_n) applied to the degree-n slice of pi and restricted to degree<=n. This last expression is used only algebraically, not as a stochastic matrix on invalid columns. The absolute column sums of this restricted slice are bounded by a fixed constant: b_n+a*l=O(n), S_n is comparable to n. Let p_n=sum_l pi_(n,l). In the weighted l1 norm with weight v(k)=(k+B)^(epsilon/2) we thus have

    ||r_n||_(1,v) <= C n (n+B)^(epsilon/2) p_n.

The sum over n is finite by Section 2 with p=1+epsilon. For this exponent epsilon/2 the propagation argument of Section 3 gives an exponent gamma<1/2: in affine PA epsilon/(2 lambda)<1/2, in uniform attachment B may be made as large as needed. The recursion for E X_n-y_n consequently gives

    ||E X_n-y_n||_(1,v)
      <= C n^gamma [ ||E X_n0-y_n0||_(1,v)
                      + sum_(t>=n0)||r_t||_(1,v) ]
      = O(n^gamma).

The omitted slice of (n-s)pi has weighted l1 norm bounded by C sum_(k>=n) k(k+B)^(epsilon/2) p_k, which is finite and tends to zero. Replacing n-s by n adds only the fixed vector s*pi of finite weighted l1 norm. Since ||u||_(2,w)<=||u||_(1,v) with w=v^2, this proves

    ||E X_n-n*pi||_H_epsilon = O(n^gamma) = o(sqrt(n)).

Thus the normalized Z_n have uniformly bounded second moments in H_epsilon (not claiming uniform integrability of their squared norms), and the mean-centering correction converges to zero in this norm.

## 5. Hilbert Gaussian limit, moving projections, covariance convergence

Closed bounded H_epsilon balls are relatively compact in H_beta for beta<epsilon: each degree cutoff has finitely many coordinates, and their uniform squared tail is bounded by the H_epsilon radius squared times (K+1)^(beta-epsilon). Markov's inequality and Section 3/4 give tightness in the separable Hilbert space H_beta. Every finite-coordinate projection has the centered Gaussian limit of A101's fixed-cutoff theorem; star coordinates contribute zero in the limit. Every subsequential weak limit is therefore the same probability measure, since finite coordinate cylinders generate the Borel sigma field. It is a Gaussian random element: for each continuous linear functional its finite-coordinate truncations converge almost surely, and each truncation has a centered Gaussian law. The distributional limit of centered real Gaussian laws, when it exists as a probability law, is centered Gaussian (including variance zero). Hence the full convergence holds.

For the covariance assertion let C_n be the covariance of (X_n-E X_n)/sqrt(n) as an H_beta operator, and C the covariance of Z. The diagonal tail trace bound from Section 3 passes to C by finite-coordinate covariance limits and monotone convergence. In particular C is trace class. For P a degree-cutoff orthogonal projection and Q=I-P, positive semidefinite covariance operators satisfy

    ||P C_n Q||_trace <= sqrt(tr(P C_n P)*tr(Q C_n Q)),

by factoring through C_n^(1/2) and the Hilbert-Schmidt product inequality. The same holds for C. Thus both covariance operators differ from their P-compressions by a trace-norm quantity uniformly tending to zero as K increases. On the finite compression all entries converge by the pinned covariance theorem, including eventual zero star coordinates. This proves ||C_n-C||_trace ->0. The deterministic difference between n*pi and the exact mean has no effect on covariance.

The degree truncations P_K are contractions on H_beta. The bounded-Lipschitz distance between the laws of P_K Z_n and P_K Z is at most that for Z_n and Z, independently of K. If K_n -> infinity, P_(K_n) Z -> Z almost surely, proving the claimed moving-cutoff statement. Finally, for beta>2 the series sum_(k,l)(k+1)^(-beta) is finite (there are k+1 types at degree k), so Cauchy-Schwarz gives a continuous embedding H_beta -> l1 and transfers weak convergence.

## Evidence and limits

[Exact drift diagnostic](../sims/check_full_profile98.py) enumerates every labelled tree of sizes 3 through 7 via Prüfer sequences and each possible next target, independently compares literal post-attachment types against the scaled full-profile drift in five models (delta=-1/2,0,1,3 and uniform), verifies stochastic-column slack, and passes 91,235 tree/model cases. [Lean supplement](../formal/FullProfile98.lean) kernel-checks the scaled affine capacity identity/inequality for arbitrary integer parameters, the rational weighted square inequality and its arbitrary finite-list sum extension; strict local Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true passed all three declarations with only standard axioms. The infinite-dimensional probability and analysis are prose, not fully Lean formalized.

The final journal full text remains unavailable, so no change to the original source/priority gate. Existing whole-degree Gaussian literature is related; the theorem here is explicitly a companion for the entire joint degree/leaf-degree profile, with star-boundary centering and trace-norm covariance. Independent review and external priority assessment remain necessary. The estimates do not settle local Gaussian approximations with relative errors, growing-dimensional standardized counts, or optimal weighted-space thresholds.
