# Kuś Question 1.4: a high-natural-density set with no infinite product rectangle

Agent 4, 2026-12-15. **Complete negative candidate, pending two independent mathematical reviews and external source/priority clearance.**

## Statement and source

Jan Kuś, *Infinite sumsets with multiplicative patterns*, arXiv:2612.17601v1, p. 3, Question 1.4 ([abstract](https://arxiv.org/abs/2612.17601), [p. 3 text](https://arxiv.cnoctave.top/pdf/2612.17601#page=3)), asks whether every set A of positive upper logarithmic density admits strictly increasing positive integer sequences x_i, y_j with x_i+y_j-1 in A for j<i and x_i y_j in A for all i,j. We disprove even the latter requirement alone, at every prescribed natural density strictly below one.

**Theorem.** For every real epsilon in (0,1), there is a subset A of the positive integers with an existing natural density greater than 1-epsilon such that no two infinite subsets B,C of the positive integers satisfy BC subset A. Consequently for every delta in (0,1) there is such an A of natural density exactly delta. Conversely upper logarithmic density one suffices for the full shifted sum AND product rectangle. Thus the sharp unrestricted upper-log-density threshold for Question 1.4 is one.

## Proof of the counterexample

Fix positive numbers epsilon_j (j>=1) with sum epsilon_j<epsilon, for example epsilon/2^(j+1). Since the sum of the reciprocals of the primes diverges, successively choose disjoint finite blocks P_j of primes, with all primes in P_(j+1) larger than those in P_j, so that

    mu_j = sum_{p in P_j} 1/(p-1) >= 32/epsilon_j.

No estimates on prime growth or prime gaps are necessary. Let Omega_j(n)=sum_{p in P_j} v_p(n), where v_p denotes the exponent of p in n. In particular Omega_j(bc)=Omega_j(b)+Omega_j(c) exactly, including when b,c are not coprime. Set

    a_j = ceil(3 mu_j/4),  b_j = floor(5 mu_j/4),
    G_j = {n>=1 : a_j <= Omega_j(n) <= b_j}.

We have 2 a_j>b_j because 2(3 mu_j/4)>5 mu_j/4.

### 1. Each constraint removes arbitrarily small natural density

For a fixed finite set of primes P_j, in the limiting natural-density law the variables v_p(n) are independent with geometric distribution

    Prob(v_p(n)=k)=(1-1/p)p^(-k), k>=0.

Indeed any finite joint specification of exact valuations is a union of residue classes modulo the product of p^(k+1), and CRT gives the product probabilities. Equivalently, one can work directly with independent geometric variables and truncate each at b_j+1: the corresponding truncated joint distribution is *exactly* the uniform distribution of the truncated valuations on residues modulo

    M_j = product_{p in P_j} p^(b_j+1).

The event G_j depends only on these truncated valuations, hence is periodic modulo M_j. The sum of the independent geometric variables has mean mu_j and variance

    sum_{p in P_j} p/(p-1)^2 <= 2 mu_j.

By Chebyshev, the probability of falling outside [3 mu_j/4, 5 mu_j/4] is at most 32/mu_j<=epsilon_j. Because the sum is integral, that real interval is equivalent to [a_j,b_j]. Therefore the exact natural density d_j of G_j satisfies 1-epsilon_j<=d_j<1 (the event that every valuation is zero has positive probability). Distinct blocks use coprime periods M_j, so for every k the finite intersection of the first k constraints has density D_k=product_{j<=k} d_j by CRT. The infinite product D=lim D_k exists and D>=1-sum epsilon_j>1-epsilon, by the elementary finite product inequality.

### 2. Activating the constraints preserves the exact natural density

Choose strictly increasing integer cutoffs N_j so large that N_j>=M_j/epsilon_j. For X>=N_j, periodicity gives the uniform bound

    #{n<=X : n notin G_j} <= epsilon_j X + M_j <= 2 epsilon_j X.

Here X may be any positive integer; the error M_j bounds the contribution from the final incomplete period. Define

    A = {n>=1 : n in G_j for every j with N_j<=n}.

Every integer is subject to only finitely many constraints. For fixed k, every n>=N_k in A belongs to the first k constraints, so limsup |A intersect [1,X]|/X<=D_k. Conversely, a member of the first k constraints fails to belong to A only if it fails some later activated constraint, and the number of such failures up to X is at most 2 X sum_{j>k} epsilon_j, summing only indices with N_j<=X. Thus the liminf is at least D_k-2 sum_{j>k}epsilon_j. Sending k to infinity proves that d(A)=D>1-epsilon. Natural density implies logarithmic density D by summation by parts.

### 3. No infinite product rectangle

Suppose BC subset A for infinite B,C. Fix b_0 in B and c_0 in C. The integer b_0 c_0 has only finitely many prime divisors, so some block P_j is disjoint from them. For this fixed j,

    Omega_j(b_0)=Omega_j(c_0)=0.

Choose b in B and c in C with b,c>=max(1,N_j). Then bc_0, b_0c and bc all exceed or equal N_j and all belong to A. The first two memberships imply

    Omega_j(b)=Omega_j(bc_0)>=a_j,
    Omega_j(c)=Omega_j(b_0c)>=a_j.

The third membership requires Omega_j(bc)<=b_j. But complete additivity gives Omega_j(bc)>=2a_j>b_j, a contradiction. This excludes every infinite rectangle, without any condition on sums. It also excludes all infinite restricted pairwise products from a single sequence, by splitting that sequence into two infinite disjoint subsequences.

### 4. Exact prescribed density and the endpoint

Given delta in (0,1), first choose epsilon<1-delta. Write A in increasing order as s_1,s_2,... and let rho=delta/D<1. Retain s_k precisely when floor(rho k)>floor(rho(k-1)). The retained subset has count floor(rho |A intersect [1,X]|), so its natural density is delta, and the product exclusion is inherited by subsets.

For the converse, suppose A has upper logarithmic density one. Fix an increasing sequence X_t realizing logarithmic density one, and write E=N\A. For each fixed positive m, the weighted count of n<=X_t with mn in E is bounded by

    sum_{n<=X_t, mn in E} 1/n
       <= m sum_{r<=m X_t, r in E} 1/r
       <= m ( sum_{r<=X_t, r in E} 1/r + O_m(1) ).

After division by log X_t this tends to zero. For any fixed nonnegative integer shift h, the analogous bound for n+h in E follows from the bounded total difference between 1/n and 1/(n+h), together with a bounded endpoint contribution; its logarithmic density along the same sequence is zero. Any finite intersection of the resulting multiplier and shift good sets has logarithmic density one along X_t and hence is unbounded. Recursively choose x_1<y_1<x_2<y_2<...; when choosing a new x or y enforce both product and shifted sum conditions with every previously chosen member of the opposite sequence. Each step uses only finitely many such constraints. Every pair is eventually enforced, giving even a full shifted sum and product rectangle. For any desired shift other than -1, ignore the finitely many nonpositive arguments and use the same proof.

## Scope, consistency and priority

- This answers the literal Question 1.4, not merely the lower-triangular product pattern addressed by Kuś Theorem 1.1. The contradiction uses all three cross-products and does not apply to a one-directional triangular product requirement.
- This is not a counterexample to Q1.7: for each j and each p in P_j, all sufficiently large multiples of p^(b_j+1) are excluded. The set therefore is not aperiodic in the sense required by Q1.7. The conditional aperiodic and spectral positive theorems remain unaffected. The set is also nonsyndetic: for any L select L distinct primes from the blocks, prescribe p_i^(b_(j(i))+1) dividing n+i by CRT, and choose n sufficiently large to activate the L constraints. Then all n+1,...,n+L lie outside A.
- The source explicitly describes earlier simultaneous full sum/product counterexamples of Kuś and Li–Su (Theorem 14.19 of arXiv:2610.39637), which do not by themselves imply this product-only obstruction. Kuś Q1.4 is explicitly posed on p. 3. The earlier KMRR Q5.4 is already answered negatively there; do not count it as a new original. A focused literature search for prior prime-block product-only constructions and two independent mathematical reviews are still required before verified-original promotion.
- The proof is analytic and uses only Euler's divergence of prime reciprocals, CRT, elementary probability/Chebyshev, summation by parts, and finite recursive selection. The finite Python regression tests and Lean abstract obstruction validate supporting algebra, not the analytic density theorem. 
