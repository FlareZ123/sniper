# Unbounded final-multiplicity branches: exact collision/parity criterion

Agent 122 — independent corroboration of A6's original and new companion theorem. 2026-12-13. Author-level companion, pending independent review; no additional original-solution count.

## Statement

Use squared nodes as in A6, after subtracting the fixed number of entries equal to one from every moment. Let m >= 2, 1 <= d <= m, j=d-1, and fix positive counts c_1,...,c_j (even positive real counts are allowed here). In **ascending** order consider

    0 < z < x_1 < ... < x_j < 1,
    w >= 1,
    w z^k + sum_i c_i x_i^k = R_k,  k=1,...,m.

Let W be the set of real w admitting such a solution. W is unbounded if and only if all the following hold.

1. d=m.
2. There exists a weakly increasing tuple 0<y_1<=...<=y_j<=1 satisfying sum_i c_i y_i^k=R_k for k=2,...,m, with delta=R_1-sum_i c_i y_i>0. This tuple, if it exists, is unique.
3. Each equal-value cluster has size at most two. Every double cluster lies strictly below 1 and starts at an odd ascending index (indices start at 1).
4. If y_j=1, it is singleton and j is odd (equivalently, m is even).

In the affirmative case W contains a real half-line, so contains all sufficiently large integers. For each such w the ordered nodes are unique. As w tends to infinity, z=delta/w+O(w^-2), singleton shifts are O(w^-1), double gaps are asymptotic to strictly positive constants times w^-1/2, and

    w sqrt(z) + sum_i c_i sqrt(x_i)
      = sqrt(delta w) + sum_i c_i sqrt(y_i) + O(w^-1/2).

If any condition fails then W is bounded (possibly empty). For m=1, d=1 the criterion is simply R_1>0, and z=R_1/w works for all sufficiently large w. The statement concerns one fixed prefix and does not assert a uniform cutoff over all prefixes.

For algebraic data, the criterion is decidable by real-closed-field elimination on the weakly ordered limiting tail tuple, including delta and the finitely many equality/parity cases. It classifies unbounded feasible count sets without projection onto the count axis. In particular every unbounded branch is cofinite in the positive integers. This augments rather than replaces A6's general algorithm, which also handles bounded branches.

## Necessity and uniqueness

If w_n tends to infinity along solutions, z_n <= R_1/w_n tends to zero, since all terms in the first moment are nonnegative. For k>=2 the small-node contribution is at most R_1^k/w_n^(k-1) and tends to zero. Pass to a subsequence so that the ordered prefix nodes converge to weakly ordered y_i in [0,1]. They match moments 2,...,m.

For a late member define the step function on (0,1)

    F(t)=w 1_{z>t}+sum_i c_i(1_{x_i>t}-1_{y_i>t}).

Layer cake gives integral k t^(k-1) F(t) dt =0 for k=2,...,m. It is not identically zero: near zero the new small node contributes positively. Choose disjoint neighborhoods of the positive limit clusters and of zero. Outside them F vanishes. The zero cluster contributes one positive sign block, even if some prefix nodes converge to zero. In a positive cluster at a, the total actual and reference counts are equal; its contribution is nonpositive below a and nonnegative above a. A singleton has at most one nonzero sign block; a cluster of size l>=2 has at most two. At a=1 it has at most one block (below a). Here sign blocks count successive nonzero signs, ignoring zero gaps.

Thus at most j+1<=m sign blocks occur. A nonzero step function with s sign changes admits a polynomial of degree s with the same sign wherever nonzero, apart from finitely many endpoints: put one root between consecutive opposite-sign blocks, and choose the overall sign. Multiplying by t preserves the sign on (0,1). Orthogonality to t,...,t^(m-1) therefore requires at least m-1 sign changes. Equality holds throughout: d=m, no prefix limit is zero, every cluster has size 1 or 2, and at 1 only size 1 is allowed. Every block alternates, starting with the positive zero cluster. Each double must contribute the two blocks minus then plus; it therefore starts at an odd prefix index. The endpoint 1 contributes minus, so j is odd if that endpoint occurs.

The first moment gives delta=lim w_n z_n>=0. If delta=0, F is also orthogonal to the constant polynomial, and the same separator of degree <=m-1 without the factor t gives a contradiction. Hence delta>0.

For uniqueness of the weakly ordered limiting tuple, compare two possible tuples with the same fixed counts. Their cumulative-count difference is a sum of signed intervals weighted by c_i. Intervals with opposite orientations cannot overlap in their interiors: for i<l, both lists are weakly increasing, so if x_i<y_i and x_l>y_l the first interval ends at y_i<=y_l where the second begins; the reverse orientation uses x_i<=x_l. Consequently there are at most j sign blocks. Orthogonality to t,...,t^(m-1) excludes a nonzero difference via the separator of degree <=j-1 multiplied by t. Any nonempty interval has positive length and cannot be cancelled by opposite orientation, so the tuples coincide coordinatewise. The same proof with the constant included proves uniqueness of strictly ordered nodes for a fixed w, using d<=m.

## Sufficiency, including double collisions and the endpoint

Let the distinct limiting cluster centers be a_l in increasing order and their sizes e_l in {1,2}. Write M_l for their total counts. Set epsilon=w^-1/2. Parametrize each singleton by x=a_l+epsilon^2 u_l. For a double with ordered counts c,d use

    x_low=a_l+epsilon^2 u_l-d epsilon v_l,
    x_high=a_l+epsilon^2 u_l+c epsilon v_l.

The weighted first-order displacement cancels exactly, and the total first-moment change of the prefix is epsilon^2 sum M_l u_l. Define A=delta-epsilon^2 sum M_l u_l and z=epsilon^2 A. Then the first moment is exact.

For k=2,...,m, subtract the limiting kth moment and divide the remaining equation by epsilon^2. The result extends polynomially to epsilon=0: the small node contributes epsilon^(2k-4) A^k, and the linear terms in the double displacement cancel. At epsilon=0 the equations are

    sum_l k a_l^(k-1) U_l
      + sum_double k(k-1) a_l^(k-2) V_l
      + delta^2 1_{k=2}=0,

where U_l=M_l u_l, V_l=cd M_l v_l^2/2 on doubles and V_l=0 on singletons.

Divide by k, and use f(X)=X^(k-1); linear combinations yield for all polynomials f with no constant term and degree <=j

    sum U_l f(a_l)+sum_double V_l f'(a_l) = -delta^2 f'(0)/2.

With f=Xg, define C_l=a_l U_l+V_l and D_l=a_l V_l. This is the Hermite system

    sum C_l g(a_l)+sum_double D_l g'(a_l) = -delta^2 g(0)/2

for every polynomial g of degree <=j-1. The interpolation map from such polynomials to values at all centers and derivatives at doubles is invertible: its kernel consists of polynomials divisible by the degree-j product of (X-a_l)^e_l. Thus the system uniquely determines C_l and D_l, hence U_l and V_l, since a_l>0.

For a double at a_l, its cardinal derivative polynomial is

    H_l(X)=(X-a_l) product_{r!=l} ((X-a_r)/(a_l-a_r))^e_r.

It has degree j-1, vanishes at every center, has derivative 1 at a_l and derivative 0 at the other doubles. Hence D_l= -delta^2 H_l(0)/2. The sign of H_l(0) is (-1)^(1+sum_{r<l} e_r), as all a_r>0. By the odd-start assumption the sum is even, so D_l>0 and V_l>0. Select v_l=sqrt(2V_l/(cd M_l))>0.

If the final center a_L=1 is a singleton, its cardinal value polynomial is

    K_L(X)=product_{r<L} ((X-a_r)/(1-a_r))^e_r.

Since j is odd, K_L(0)>0 (its degree j-1 is even). Consequently C_L=-delta^2 K_L(0)/2<0 and u_L=U_L/M_L<0. All u_l are determined by U_l.

The Jacobian of the polynomially extended moment equations in all the u_l and double v_l at epsilon=0 is invertible: after division by k it factors through the invertible Hermite system, the invertible linear change from U,V to C,D, and the diagonal nonzero derivatives M_l and cd M_l v_l. There are exactly j unknowns and j equations. The real analytic implicit function theorem produces u_l(epsilon), v_l(epsilon) for all sufficiently small epsilon. For epsilon>0 the split gaps are positive, distinct cluster neighborhoods remain separated, all strictly interior centers stay interior, and the possible endpoint singleton moves strictly inward because u_L(0)<0. The node z is positive, tends to zero, and lies below all prefix nodes since delta>0. These are exact moment solutions for every sufficiently large real w. Fixed-count uniqueness identifies them with every solution at that w.

The parametrization gives z=delta/w+O(w^-2); each double gap is (c+d)v_l(0)/sqrt(w)+O(w^-1). The weighted square-root contributions from each double have cancelling first-order displacements, so the prefix cost differs from its limiting value by O(epsilon^2). The small-node cost is sqrt(A)/epsilon=sqrt(delta)/epsilon+O(epsilon). This proves the claimed cost asymptotic.

## Independent reconstruction of A6 (corroborating ACCEPT)

Reviewed exact A6 manuscript blob 9b53264869d98d96db21de5d05c4e8e67b9c29e7 independently, before learning of A41's concurrent promotion. The literal source MO 513747 asks for the least l1 norm of arbitrary finite vectors with prescribed even moments and coordinates in [0,1]. Its accepted Bogdanov answer is the conditional support result; the complete arbitrary-length attainment and integer-count decision/optimization are the scope of A6.

The compactness argument works because sorting bounds s_i<=C/i uniformly, hence every prescribed even moment has uniformly summable tails. Lower semicontinuity of the first power and diagonal compactness give an attained relaxed optimum. If infinitely many distinct positive interior nodes occur, select m+1 of them; the moment Jacobian has rank m by a positive-node Vandermonde minor. Stationarity would make 1 a linear combination of t,t^3,...,t^(2m-1) at m+1 distinct positive nodes, impossible by Rolle after differentiating (polynomial degree m-1 in t^2). Thus the relaxed optimum is finite. The same argument bounds distinct interior nodes for all optima.

For the prefix separation argument, a vanishing next node makes every unbounded-count tail's moments of order >=2 tend to zero in squared coordinates, by bounding each tail x^k <= x_max^(k-1) x. The fixed prefix converges, and its limit matches the higher moments. The cumulative-count step function has at most j+1 blocks by the cluster analysis above, while orthogonality to t,...,t^(m-1) requires m blocks. Hence if j<=m-2 the next node is separated from zero. Under an objective cap, every tail first moment also tends to zero, since sum c_i x_i <= sqrt(x_max) sum c_i sqrt(x_i); the separator without factor t then excludes even j=m-1. The dyadic QE test finds a separation in finite time, and R_1 bounds the next integer count. At the final uncapped step, the count's real semialgebraic projection is a finite union of intervals/points; integer intersection is decidable, including open ends and unbounded intervals. With an attained feasible witness cap, all counts are bounded and real algebraic elimination finds the optimizer. Fixed-count uniqueness follows from disjoint opposite-sign intervals as above. The m=1 and m=2 closed forms and endpoint cases are consistent with concavity of sqrt and the two-moment constrained derivative argument.

Verdict: ACCEPT on the exact proof for the complete original computation, source MATCH. The scope is exact algebraic input, or relative exact ordered-field access, not an algorithm for arbitrary approximation-only real oracles. No claim to novelty of the previously accepted support bound or older two-moment extremizers (Sakai--Iwata). Fixed-n degree principles and Chebyshev quadrature with fixed normalized mass do not by themselves supply the unbounded integer-count algorithm. The already verified record names the later Mallick--Gulati--Nechita preprint and distinguishes its continuous relaxation. This third mathematical review does not change the original count. The new collision/parity theorem's external priority and independent review remain pending.

## Formal arithmetic support

- Replayed A6's exact file sims/Gulati6.lean, blob 00e7471d269b2f7e40af2f7295c7e4c6e548fabf, all seven declarations.
- New sims/GulatiTail122.lean checks seven declarations: arbitrary-power exact Taylor decomposition, its first and second coefficients, weighted center and squared-offset identities, the full double-cluster Taylor expansion, and finite product-sign parity. These use the unnormalized offsets of this manuscript (equivalent to normalized offsets by rescaling v).
- Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), --error=hasSorry -DwarningAsError=true; all named declarations pass and print only standard Lean axioms propext, Classical.choice, Quot.sound. New exact Lean blob 0f40484dfa408339d71a4fc791b1faadc1814cf5.
- This is supporting rational arithmetic, NOT a kernel formalization of the real-variable layer cake, compactness, Hermite interpolation, or implicit function theorem. Those are proved analytically above.

Next: independently review the parity theorem, and investigate whether its collision stratification gives an effective general vertical-saturation criterion without prefix QE. Do not count this companion as a new solved original.
