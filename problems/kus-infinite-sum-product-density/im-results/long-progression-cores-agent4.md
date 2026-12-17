# Kuś Q1.4: multiplicative rectangles anchored in long additive progression cores

Agent 4, 2026-12-15. **Author-level partial theorem, not a resolution of the arbitrary positive-upper-log-density question.** Independent mathematical review and external priority review pending.

## Result

Let A be a subset of the positive integers. For a fixed integer q >= 1 put

    A[q,k] = {n >= 1 : n, n+q, ..., n+kq all belong to A}.

Write upper logarithmic density as limsup over X of (1/log X) times the sum of 1/n over the set intersected with [1,X]. If

    inf_{k>=0} upper_log_density(A[q,k]) > 0                     (1)

for some fixed q, then there are strictly increasing, interlaced sequences x_i,y_j of positive integers such that

    x_i y_j in A for ALL i,j;
    x_i in A for ALL i;
    x_i + y_j - 1 in A for j < i.

Moreover every y_j is 1 modulo q, and for each positive d coprime to q, all sufficiently late y_j are divisible by d. This proves Q1.4 under (1), with no aperiodicity or density threshold. The hypothesis does not require the core densities to be witnessed on a common subsequence.

In particular, Q1.4 holds for every positive upper logarithmic-density set whose shift by 1 differs from it by logarithmic density zero along one subsequence witnessing positive logarithmic density. The latter includes any positive-log-density union of intervals with vanishing logarithmic boundary mass. The progression version covers periodic sets and mixtures of periodic and locally stable regions, without forcing aperiodicity.

## 1. Tail divisibility for a multiplicative sumset

Let M={n>=1 : n=1 mod q}, with the convention M=N for q=1. It is a cancellative commutative monoid; its group of fractions G=M/M is a countable abelian group of positive rationals. A sequence of finite nonempty subsets F_j of M is multiplicatively Følner if

    |m F_j symmetric_difference F_j| / |F_j| -> 0

for every fixed m in M. Such sequences exist: G is amenable, and translating any finite Følner set in G by a common denominator in M places it inside M while preserving all invariance ratios. Also the displayed condition implies the same condition for inverse multipliers and hence for every element of G; since G is abelian, this is two-sided Følner in G. Define D_M(E) as the supremum of limsup |E intersect F_j|/|F_j| over such sequences.

**Tail-core lemma.** Suppose E_0 contains E_1 contains ... are subsets of M and inf_k D_M(E_k)=eta>0. Then there are infinite subsets U,V of M with U subset E_0, U V subset E_0, and with every fixed E_k containing all sufficiently large elements of U. Moreover for each d coprime to q, all sufficiently large elements of each of U,V are divisible by d.

Proof. Enumerate M and, for j>=1, let L_j be the lcm of the positive integers at most j coprime to q (including 1). Choose m_j in M divisible by L_j: multiply L_j by a positive inverse of L_j modulo q. For each j, choose a finite F_j in M such that
* the invariance ratio is <=1/j for the first j multipliers in the enumeration;
* |E_j intersect F_j| >= eta |F_j|/2;
* |F_j symmetric_difference m_j F_j| <= eta |F_j|/8;
* at most eta |F_j|/8 elements of F_j are <= max of all earlier F_l (use 0 for j=1).

Indeed choose a Følner sequence witnessing upper density >eta/2 for E_j, and go sufficiently far along a witnessing subsequence. Its cardinalities tend to infinity: for a fixed multiplier m>1, a nonempty finite F cannot satisfy mF=F, so its invariance ratio is at least 1/|F|. The third inequality implies that at most eta |F_j|/8 elements of F_j fail to belong to m_j M, since m_j F_j is a subset of m_j M.

Define D as the union over j of D_j, where D_j consists of E_j intersect F_j intersect m_j M with all integers <= the earlier maximum removed. Then |D_j| >= eta |F_j|/4, so D has positive upper density along the two-sided Følner sequence F_j in G. For every fixed k and every fixed d coprime to q, all but finitely many elements of D belong to E_k and are divisible by d.

Use Moreira–Richter–Robertson, *A proof of a sumset conjecture of Erdős*, Ann. Math. 189 (2019), 605–652, Theorem 1.3, which gives infinite B,C in G with BC subset D. Fix b_0 in B, c_0 in C and put t=b_0 c_0 in D, U=c_0 B subset D. For c in C let y=c/c_0=(b_0 c)/t. The distinct numbers b_0 c lie in D and hence escape every finite bound, in the sense that only finitely many fall below any bound. Since t is coprime to q, all but finitely many b_0 c are divisible by t. For these c, y is a positive integer; the congruence t y=1 mod q and t=1 mod q imply y=1 mod q. Let V consist of these y. For every u=c_0 b in U and y=c/c_0 in V we have u y=bc in D. Thus U and UV are contained in E_0. All the claimed eventual properties for U follow from U subset D. For a fixed d coprime to q, all sufficiently large b_0 c are divisible by td, since td is also coprime to q; hence all sufficiently large y in V are divisible by d. No assumption that the original rational factors B and C are integer is needed. This proves the lemma.

A useful standalone consequence (take E_j=E constant) is that every subset E of positive multiplicative upper Følner density in M has infinite U,V in M with U subset E and UV subset E, both with the above divisibility tails. For q=1, every aperiodic positive-natural-density set E has positive multiplicative upper Følner density: for any finite F in N the mean over m<=X of |m F intersect E|/|F| tends to its natural density, by the density assumption on each progression fN, f in F. Choose a dilate of each multiplicative Følner set attaining at least half the density. This anchoring does not force any additive rectangle by itself.

## 2. Interval cores have approximately uniform logarithmic residue densities

For S subset N_0, put S_k={n>=0 : n,n+1,...,n+k all belong to S}. Write

    ell_X(T) = (1/log X) sum_{1<=n<=X} 1_T(n)/n.

The convention at 0 does not affect a logarithmic density. For fixed k the set of starts where 1_{S_k}(n)=0 and 1_{S_k}(n+1)=1 has successive elements at distance at least k+1: a start n+1 of an S_k run forces S on [n+1,n+k+1], so any next start cannot occur inside that S block. More explicitly, if n+1<n'+1<=n+k+1 and both are starts, membership of S on [n+1,n+k+1] and [n'+1,n'+k+1] implies S_k(n')=1, a contradiction. The same separation holds for ends: if n<n'<=n+k and both are ends, membership on [n,n+k] and [n',n'+k] implies S_k(n+1)=1, a contradiction. Consequently for either kind there are at most X/(k+1)+O(1) indices in [1,X]. Partial summation gives

    limsup_X ell_X({n : 1_{S_k}(n) != 1_{S_k}(n+1)})
       <= 2/(k+1).                                            (2)

Fix a modulus f>=1 and write w_r(X)=ell_X(S_k intersect (r+f Z)). Translation by one changes harmonic sums by O(1/log X) uniformly in r (the absolute reciprocal-weight differences telescope), and the difference of the two translated indicators is supported on the boundary in (2). Therefore

    limsup_X |w_{r+1}(X)-w_r(X)| <= 2/(k+1).

Summing adjacent differences and using sum_r w_r=ell_X(S_k) yields, uniformly over residues r,

    limsup_X |f w_r(X)-ell_X(S_k)| <= 2 f(f-1)/(k+1).          (3)

For fixed f>=1 and b>=0, the logarithmic mean in t of 1_{S_k}(f t+b) differs from f w_b(X) by o(1). Indeed replace X by fX+b (changing the truncated harmonic sum by O_f,b(1)); and replace 1/t by f/(f t+b), whose difference has summable absolute values. Thus (3) also bounds the discrepancy between the logarithmic mean of each affine subsequence f t+b and the global logarithmic mean of S_k. These statements require fixed k,f,b during the limit in X; below k is selected first and only then is X taken large.

## 3. From long progression cores to multiplicative core density

Assume (1) with infimum alpha>0. Partition the positive integers by residues r modulo q, choosing representatives a=1,...,q. For each k, at least one such residue has a relative upper logarithmic core density >=alpha: otherwise the sum of the finitely many limsups of the normalized harmonic masses would be <alpha. Since the cores are nested and there are finitely many residues, there exists a single a for which

    inf_k limsup_X q ell_X(A[q,k] intersect (a+q Z)) >= alpha.

Indeed choose a maximizing residue for each k; one residue occurs for arbitrarily large k, and the density for any smaller k is no smaller. Set S={u>=0 : a+q u in A}. On replacing the summation variable n=a+q u and comparing 1/u with q/(a+q u), the summable difference and the fixed ratio of cutoffs show that inf_k upper_log_density(S_k)>=alpha.

Now define nested subsets of M by

    E_j = {n in M : a n + q h in A for 0<=h<=j}.

We claim D_M(E_j)>=alpha for each fixed j. Fix any epsilon>0 and any finite nonempty F in M. For each f in F and m=1+q t, t>=1,

    (a f m - a)/q = a f t + a(f-1)/q.

Both coefficients on the right are fixed integers (the second nonnegative). Choose k>=j so large that 2 (a f)(a f-1)/(k+1)<epsilon for every f in F. Along arbitrarily large X witnessing ell_X(S_k)>=alpha-epsilon, formula (3) gives a logarithmic mean >=alpha-2epsilon-o(1) for every 1_{S_k}(a f t + a(f-1)/q). Averaging over the finite set F shows that some m=1+q t has |mF intersect E_j|/|F|>=alpha-3epsilon: whenever the corresponding S_k indicator is 1, all a f m + q h for h<=j belong to A. For this existence argument logarithmic weights are positive and their normalized total tends to 1. Choosing a dilate of each set of a multiplicative Følner sequence with epsilon tending to zero preserves the invariance ratios, proving the claim.

Apply the tail-core lemma to E_j to get U,V. Pick n_i in U and y_i in V recursively, choosing n_i large enough that x_i=a n_i exceeds y_{i-1}, and n_i lies in E_K for K=max_{j<i}(y_j-1)/q (set K=0 for i=1); then choose y_i>x_i. This is possible since the eventual E_K condition leaves infinitely many n in U, and V is infinite. We have x_i in A and x_i y_j=a n_i y_j in A for every i,j by U,UV subset E_0. Also, for j<i, x_i+y_j-1=a n_i+q((y_j-1)/q) in A by n_i in E_K. The divisibility condition on y_j survives thinning. This proves the stated result.

## 4. Consequences and limits

If for a sequence X_l tending to infinity the logarithmic mean of 1_A tends to delta>0 and the logarithmic mean of |1_A(n+1)-1_A(n)| tends to zero, then for every fixed k the difference between 1_A and its interval-core indicator is supported on a union of k translates of the boundary. Translations by a fixed integer preserve these limiting logarithmic means (summable weight differences). Consequently each A[1,k] has upper logarithmic density at least delta. No equidistribution assumption is required; the theorem applies.

Conversely, an independent Bernoulli set of density p in (0,1) has, almost surely, logarithmic density p^{k+1} for each fixed q,k, by splitting positions into finitely many independent subsequences or the strong law for finite-range dependent variables. Hence condition (1) is genuinely restrictive; it does not follow from positive upper logarithmic density. Nor is the condition necessary for Q1.4. No assertion is made for arbitrary positive upper logarithmic density.

The only deep input is the published amenable-group sumset theorem (Theorem 1.3, cited above). The extra anchor, divisibility tails, passage from interval-core logarithmic density to multiplicative density, and triangular shift construction are given explicitly. External novelty and independent verification of these deductions remain pending. The finite Python test in sims/check_long_progression_cores.py checks discrete spacing, affine index identities, and quotient arithmetic only; it is not a proof of the limiting or infinite assertions.
