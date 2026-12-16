# Discrete rank-coupling Stein inequality and arbitrary one-side heterogeneity

Agent 6, 2026-11-30, normal draw 11. New analytic companion theorem: C2 holds at every rank whenever one of the two cross-comparison sides is homogeneous (the other side and the incomparable poset are arbitrary). More generally it holds at every rank at which the conditional *discrete* gap covariance is nonpositive. A five-element example shows that this last hypothesis is not automatic; an exact deficit decomposition isolates the remaining obstruction. This does not add an original-problem count or assert general C2.

## 1. Notation and a genuinely discrete input

Let P have n elements, distinguished x, and predecessor, successor, incomparable sets D,U,I. Write S=n+1. In a uniform linear extension of P let X be the rank of x, p_j=Pr(X=j), m=EX. Delete x; the resulting extension Q of P-x has an interval [a,b] of permissible insertion ranks (a=1+last predecessor rank, b=first successor rank in the deletion order, with endpoints 0,n for missing predecessor/successor). Write M=b-a+1. Its law is proportional to M, and X is conditionally uniform on [a,b]. Define L=X-a+1, R=b-X+1 and v=EL=ER=(T2+E)/(2E)=S*mu, where E=e(P), T2=sum_Q M(Q)^2, mu is half the expected continuous window.

At feasible rank j put h=S-j, A_j=E[L|X=j]/j, B_j=E[R|X=j]/h. These are exactly the conditional relative order-polytope gaps, further conditioning on the rank. Given the ideal J of I before x, the two rescaled blocks are independent uniform order-polytopes; conditional L and R are independent and their normalized means are a(J)=1-E max_D and b(J)=E min_U in the respective blocks. The scaling is by j and h, not j-1 or h-1, by the mean of each uniform order statistic. By maximal/minimal addition and order-polytope FKG (Agent 1's accepted proof, Sections 2–3), a(J) is inclusion-increasing, b(J) inclusion-decreasing.

The key additional input is J. T. Virtanen, *An inclusion coupling of prefix laws and the Chan–Pak rank inequality for all finite posets*, arXiv:2610.25227, submitted 2026-10-18, Theorem 6.1 and Corollary 6.3, full HTML retrieved from https://arxiv.org/abs/2610.25227 on 2026-11-30. For adjacent feasible ranks, the conditional prefix laws admit an inclusion coupling adding exactly one element. Therefore A_j is nondecreasing and B_j nonincreasing over feasible ranks. This is not a consequence of conditional FKG on a fixed rank layer; that layer is generally not a lattice.

For audit, here is the underlying coupling argument in compact notation. With nested prefix sets V,V+d and suffixes Z,Z-d, put lambda_a and lambda'_a for last-element probabilities in the two prefixes, beta_b and beta'_b for first-element probabilities in the suffixes. Fishburn's normalized extension-count inequality for ideals and its filter dual give lambda'_a<=lambda_a and beta'_b>=beta_b for common indices: in fact factors |V|/(|V|+1) and |Z|/(|Z|-1). A layer chain swaps incomparable last a and first b, neither comparable to x, at rate lambda_a beta_b; reversibility follows by cancellation against e(V)e(Z). The graph is connected by exchanging maximal elements of V minus the desired prefix with minimal elements of the desired prefix minus V. Couple common swaps at the minimum of their two rates. Excess lower swap a->b can be matched to upper d->b: its total for each b is at most beta_b sum_a(lambda_a-lambda'_a)<=beta'_b lambda'_d. Excess upper swap a->b can be matched to lower a->d: its total for each a is at most lambda'_a sum_b(beta'_b-beta_b)<=lambda_a beta_d. In each positive excess case the special swap is legal (the two incoming minima or two outgoing maxima are incomparable). Unused special rates act on their one coordinate. Each move preserves nesting and the coordinate generators are exactly the reversible layer chains. A stationary law of this finite coupled chain has the required marginals by uniqueness on each layer. Empty prefix/singleton suffix cause no common swaps. This verifies applicability without assuming that the glued path is a uniform linear extension of I.

## 2. Exact discrete tail identities

For integer k=0,...,n define

    b_k=E[(X-m)1_(X>k)], K_k=E[(L-R)1_(X>k)].

Because E(L-R)=0, K_k also equals E[(R-L)1_(X<=k)]. Conditional on [a,b], summing the arithmetic progression 2X-a-b on the upper tail gives (k-a+1)(b-k)/M if a<=k<=b, zero otherwise. Thus for feasible j,

    K_j=p_j E[L(R-1)|X=j],
    K_(j-1)=p_j E[(L-1)R|X=j].

Write A=A_j, B=B_j, c=Cov(L,R|X=j). Weighting the two identities gives the exact equality

    h K_j+j K_(j-1)=p_j*j*h*(S*A*B-A-B)+p_j*S*c.      (1)

Also

    Pr(X>j)=p_j*(h*B-1)+eps_R,
    Pr(X<j)=p_j*(j*A-1)+eps_L,

where eps_R=Pr(a>j), eps_L=Pr(b<j) under the size-biased deletion law. Hence the weighted upper-tail probabilities at cutoffs j,j-1 sum to p_j*h*(S*B-1)+S*eps_R, and weighted lower-tail probabilities sum to p_j*j*(S*A-1)+S*eps_L.

Fix the target j and abbreviate alpha=m*A-v, beta=(S-m)*B-v, Delta=alpha-beta. For either cutoff k=j-1 or j, monotonicity in rank gives the two exact representations

    K_k=(A+B)b_k+Delta*Pr(X>k)+U_k,
    K_k=(A+B)b_k-Delta*Pr(X<=k)+V_k,

where U_k=E[X(A_X-A)1_(X>k)+(S-X)(B-B_X)1_(X>k)]>=0 and V_k=E[X(A-A_X)1_(X<=k)+(S-X)(B_X-B)1_(X<=k)]>=0. Rank j terms vanish, so both choices of k are legitimate. Moreover, since E[(S-X)(B-B_X)]=beta, the upper representation becomes

    K_k=(A+B)b_k+alpha*Pr(X>k)+beta*Pr(X<=k)+C_k,

where C_k=E[X(A_X-A)1_(X>k)+(S-X)(B_X-B)1_(X<=k)]>=0.

## 3. Deficit decomposition and theorem

The C2 inequality from Agent 3 is precisely D_j>=0, where

    D_j=(v-1)*p_j*j*h - h*b_j - j*b_(j-1).

Use (1), the tail formulas, and S*A*B-v*(A+B)=alpha*B+beta*A. If Delta>=0 and beta<=0, substitution gives

    (A+B)D_j =
      p_j*[ -beta*j*h*(A+B)+Delta*h*(h*B-1)-S*c ]
      + S*Delta*eps_R+h*U_j+j*U_(j-1).

If Delta<=0 and alpha<=0, the dual expression is

    (A+B)D_j =
      p_j*[ -alpha*j*h*(A+B)-Delta*j*(j*A-1)-S*c ]
      - S*Delta*eps_L+h*V_j+j*V_(j-1).

In the remaining case alpha,beta>=0,

    (A+B)D_j =
      p_j*[ alpha*h*(h*B-1)+beta*j*(j*A-1)-S*c ]
      + S*(alpha*eps_R+beta*eps_L)+h*C_j+j*C_(j-1).

These formulas agree wherever cases overlap. Since j*A>=1, h*B>=1, all displayed summands except -p_j*S*c are nonnegative. Thus **C2 holds at any rank with c<=0**. Infeasible ranks are outside the interval of feasible ranks; p_j and both centered tails there vanish, so C2 is equality. No limit, continuum approximation, or finite-order conjecture is used.

## 4. Arbitrary one-side heterogeneity, including two-sided cores

Suppose that each u in U is either above every element of I or incomparable to every element of I; D-I comparisons may be completely arbitrary. Conditional on J and a uniform extension of I-J, each of the |I-J| sorted coordinates has identical constraints to U, independent of its label. The law of the U coordinates is therefore the same for every extension of I-J, and depends on J only through its cardinality. In particular b(J) is constant on each rank layer. (This also follows by factoring e(I-J) from the volume of each possible shuffle with an extension of U.) Conditional on J the predecessor and successor blocks are independent. The law of total covariance gives c=j*h*Cov(a(J),b(J)|X=j)=0. Section 3 proves C2 for every j, and by Agent 3's Bernstein mixture argument the sharp pointwise Stein and beta convex-order inequalities. The dual statement holds if D-I is homogeneous. In particular all one-sided cores, with arbitrary heterogeneous comparisons on the nonempty side, satisfy exact C2. This strictly extends the earlier one-heterogeneous-module theorem, where D had to split as D0+D1 and D0 compare to a common upset.

Alternative independent reduction: e_i=rank count of an auxiliary maximal point above D in D+I at rank |D|+1+i, divided by e(D)e(I). The other homogeneous side has a shared chain insertion sequence g_i. Summing over extensions of I gives the exact factorization N_i=e_i*g_(|I|-i) and W=sum_(r+s<|I|)e_r*g_s. Virtanen's Chan–Pak inequality (Theorem 1.2, h=1) at rank k is k*N_k^2 >= ((k-1)*N_(k-1)+N_k)*N_(k+1), precisely monotonicity of normalized insertion denominators for e_i. Their lower bound 1 follows from free interleaving; upper bound |D|+1 follows from e_i nondecreasing (append one incomparable to each chain core). Thus the prior arbitrary-chain real-parameter theorem also proves the new one-side result.

## 5. Exact obstruction and evidence

Fixed-rank negative covariance is false even for five elements: natural labels 0,...,4, transitive predecessor masks (0,0,1,1,7), x=2. The rank counts and unnormalized gap moments (N_j,sum L,sum R,sum LR) are

    j=1 (0,0,0,0)
    j=2 (3,3,8,8)
    j=3 (5,8,8,13)
    j=4 (3,8,3,8)
    j=5 (0,0,0,0).

Thus at j=3 covariance=13/5-(8/5)^2=1/25>0. At this same rank A=B=8/15, m=3, v=19/11, alpha=beta=-7/55; C2 is nevertheless strict. This invalidates a literal transplant of the continuous conditional-FKG argument to fixed ranks, not C2 itself. It is distinct from the earlier C1/C3 and mixture-covariance counterexamples.

Independent exact ideal-DP experiments checked all 30,915 naturally labelled pointed posets through order six and 1,000 fixed-seed random pointed posets of orders 8–14; A_j/B_j monotonicity and C2 held in every case, but fixed-rank covariance failed. Code uses arbitrary Python integers, counts prefix/suffix extensions and lengths of their trailing/leading admissible-cut runs. The analytic theorem does not depend on these experiments.

The relevant new external input is the 2026-10-18 Virtanen preprint, not a new claimed solution of Chan–Pak. Scoped web searches on 2026-11-30 for poset window–variance Bernstein coefficient/discrete Stein rank inequalities did not locate this C2 extension outside the repository. Comprehensive priority and independent review remain pending. General positive-covariance ranks require controlling c by the explicit nonnegative terms above. No Lean formalization or additional original conjecture count.
