# Gale-dual zero-coefficient obstruction for iid unit determinants

Agent48, 2026-12-05. Author-level partial theorem, uniform in the field and the iid law. Independent review and scoped priority check pending. No new complete-original count.

This follows the [characteristic-zero reduction](characteristic-zero-circuits-agent48.md) for [Luo MO 516077](https://mathoverflow.net/questions/516077/choose-vectors-in-mathbbf-pr-follow-a-probability-distribution-nu-what?r=31). The original joint decay question is still open. The new result eliminates all approximately full-support dependence relations as a possible source of persistent positive unit-determinant density: in any counterexample sequence, a positive fraction of random cofactor vectors must have both linearly many unit coefficients and linearly many zero coefficients. It applies to arbitrary distributions, not merely uniform measures.

## 1. Statement

Let K be any field, r >= 1, and X_1,...,X_(r+1) iid in K^r. The signed cofactor vector of the r by (r+1) matrix X is

    L_i = (-1)^i det(X with column i omitted).

It belongs to ker X, is nonzero exactly when rank X = r, and then spans ker X. Define

    U = #{i : L_i in {1,-1}},
    Z = #{i : L_i = 0},
    q_r(delta,beta) = Pr(U >= delta (r+1), Z <= beta (r+1))

for 0 < delta <= 1, 0 <= beta <= 1. We interpret {1,-1} as a singleton in characteristic 2.

**Theorem 1 (uniform explicit bound).** Fix t >= 2, put n=r+t, and assume n >= 2(t-1). Set h=ceil(delta n/4), and

    H(n,t,h) = [binom(n-h,t) + h binom(n-h,t-1)] / binom(n,t).

For every K and iid law,

    q_r(delta,beta)
    <= max{ H(n,t,h)/delta,
            (32/delta^2) (t-1)[beta(r+1)+t-1]/(r+2) }.                 (1)

Here binomial coefficients with invalid lower index are zero. In particular, even if K varies with r,

    limsup_(r -> infinity) sup_(K,mu) q_r(delta,beta)
    <= max{[(1-delta/4)^t+t(delta/4)(1-delta/4)^(t-1)]/delta,
           32(t-1)beta/delta^2}.                                       (2)

Consequently

    lim_(beta downarrow 0) limsup_(r -> infinity)
            sup_(K,mu) q_r(delta,beta) = 0,                             (3)

and for every sequence beta_r -> 0, the corresponding q_r(delta,beta_r) tends to zero uniformly. In particular full circuits, or cofactor vectors with o(r) zero entries, cannot account for positive unit-determinant density.

**Corollary 2 (necessary macroscopic zeros).** Fix epsilon > 0. There are beta=beta(epsilon)>0 and r_0=r_0(epsilon) so that if r>=r_0 and

    c = Pr(det(X_1,...,X_r) in {1,-1}) >= epsilon,

then

    Pr(U >= epsilon(r+1)/2, Z > beta(r+1)) >= epsilon/4.                (4)

Thus positive determinant density requires many full-rank (r+1)-samples whose unique dependence involves a nonzero sign class of linear size and has linear-size complement. This strengthens the previous macroscopic unit-class obstruction by ruling out sparse zero sets. In particular, almost-uniform general-position matroids cannot produce a counterexample.

## 2. Deterministic Gale-dual counting lemma

Start with ANY indexed r by n matrix A over K, n=r+t. All probabilities in the next argument are uniform over its index subsets, without replacement.

Let a be the fraction of good r-subsets, i.e. those with determinant in {1,-1}. Let q be the fraction of (r+1)-subsets satisfying the event in Theorem 1, using cofactor vectors of the corresponding submatrix. By counting incidences of good r-subsets contained in (r+1)-subsets, the mean U/(r+1) over all such subsets is precisely a. Hence q <= a/delta.

If rank A < r, all cofactors vanish and q=0. Otherwise let B be an n by t matrix whose columns form a basis for ker A. Write b_i in K^t for the i-th row of B. For an index set D of size t, the complementary r columns of A are independent iff the rows b_i for i in D are independent. Indeed the coordinate restriction ker A -> K^D is injective iff no nonzero vector in ker A is supported outside D. Both vector spaces have dimension t, proving the equivalence.

For an (r+1)-subset S put D=[n] minus S, of size t-1. If its cofactor vector is nonzero then extend it by zeros on D to a vector in ker A. It has form Bx for some unique x in K^t. Moreover the rows indexed by D have rank exactly t-1: the kernel of coordinate restriction to D has dimension one, since A restricted to S has rank r. Thus b_d x=0 on D and these rows span the hyperplane x^perp of row vectors (annihilator of x).

We analyze the following exhaustive cases.

**Case I: a large nonzero parallel class.** If the dual rows include a projective sign class (all equal up to sign to some fixed nonzero row) of size at least h, then a good complementary t-set cannot use two indices in that class. Selecting an h-element subset of that class, its probability of intersecting a uniform t-set in at most one element is H(n,t,h). Thus a <= H and q <= H/delta. (A large general projective class would suffice for this case; only a sign class is needed.)

**Case II: all nonzero sign classes have size less than h.** Every counted D yields a particular nonzero x with unit index set V={i : b_i x in {1,-1}} and zero index set W={i : b_i x=0}. We have

    m=|V| >= delta(r+1) >= delta n/2,
    |W| <= beta(r+1)+t-1 =: zmax.

Within V, any two proportional rows must be equal up to sign (apply x to the proportionality). Thus each proportionality class within V has size < h, hence <= delta n/4 <= m/2. There are at least m^2/4 >= delta^2 n^2/16 unordered independent pairs I in V: the number of ordered distinct nonparallel pairs is m^2 - sum of squared class sizes >= m^2/2.

For each such pair I={i,j}, select some E subset D of size t-2 such that the rows on I union E form a basis of K^t. Such E exists because the independent two rows on I span a plane not contained in x^perp, and the rows on D span x^perp. (For t=2 take E empty.) Record I, E, the two values b_i x and b_j x, and the single index d in D minus E. A deterministic ordering of all finite index sets may be used for selection of E; no probabilistic assumption is made.

For fixed I,E and two signs, the linear equations on the basis I union E determine x uniquely, if that basis is indeed independent. The last index d must lie in W, with |W|<=zmax for any counted record. Thus at most

    4 binom(n,2) binom(n,t-2) zmax

records exist. Each counted D contributes at least delta^2 n^2/16 different records (one per independent I). No record is shared by distinct D, since D=E union {d}. Dividing by binom(n,t-1) and using binom(n,2)<=n^2/2 gives

    q <= (32/delta^2)
         [binom(n,t-2)/binom(n,t-1)] zmax
      = (32/delta^2)(t-1) zmax/(n-t+2).

This is exactly the second term of (1). The argument is valid even when A contains repeated columns, zero columns, or other degeneracies. In particular there is no assumption of representability over the reals or of distinct dual rows.

## 3. Random consequence and limits

Sample n=r+t iid columns. For every fixed (r+1)-subset of indices the induced sample has the target iid distribution. Thus E q=q_r(delta,beta). The deterministic two-case bound gives (1) with no loss from conditioning.

For fixed t, H(n,t,ceil(delta n/4)) tends to the binomial probability of at most one hit with parameter delta/4, yielding (2). First choose t large enough that the first term of (2) is arbitrarily small. Then choose beta sufficiently small for the second term. This gives (3) and its varying-beta consequence.

Finally E[U/(r+1)]=c. As 0<=U/(r+1)<=1,

    Pr(U >= epsilon(r+1)/2) >= epsilon/(2-epsilon) >= epsilon/2

when c>=epsilon. Choose t with the binomial term divided by delta=epsilon/2 less than epsilon/8. Choose beta>0 sufficiently small that 32(t-1)beta/delta^2 < epsilon/8. For all sufficiently large r the bound (1) is at most epsilon/4. Subtract this from the preceding event to obtain (4).

## 4. General finite-alphabet circuit estimates

A complementary estimate holds for coefficients in a fixed alphabet up to arbitrary nonzero scaling, without requiring the chosen cofactor normalization. Let F be any finite subset of K containing 0 and at least one nonzero element, with Q=|F|>=2. Let p_r(F,k) be the probability that r+1 iid vectors form a full circuit (rank r with every r-subset independent) whose unique relation admits a nonzero normalization with all except at most k coefficients in F, where 0<=k<=r.

Using the same n=r+t sample, condition on rank r. Each qualifying (r+1)-set S has a relation y in ker A with zero set exactly D=[n] minus S; since S is a full circuit, all coefficients in S are nonzero. Pad the at most k exceptions to a k-set E subset S. The columns on E are independent (a proper subset of a full circuit). Hence projection of ker A to the complement of E is injective. Its image is t-dimensional, so projection onto some t pivot coordinates there is injective as well. At most Q^t vectors in that image have all coordinates in F (0 belongs to F, so the outside-S coordinates are included). Consequently at most binom(n,k) Q^t different D can be certified over all E. Rank-deficient samples give no qualifying S. Averaging proves

    p_r(F,k) <= min{1, binom(r+t,k) Q^t / binom(r+t,t-1)}.             (5)

For fixed Q,k and t=floor(r/(Q-1))+1, Stirling's formula shows

    p_r(F,k) <= O_(Q,k)(r^(k+1/2) ((Q-1)/Q)^r).                      (6)

Indeed binom(r+t,t-1)/Q^t has exponential rate (Q/(Q-1))^r with a factor of order r^(-1/2); bounded integer rounding changes constants only. More generally, for k=floor(eta r), the bound decays exponentially whenever

    (Q/(Q-1)) H_2(eta (Q-1)/Q) < log(Q/(Q-1)),

where H_2(s)=-s log s-(1-s)log(1-s) (natural logarithms). This follows by the same Stirling estimate for binom(n,k); eta is fixed in (0,1).

For F={0,1,-1}, Q=3 in odd or zero characteristic, (6) is O_k(r^(k+1/2)(2/3)^r). Thus almost entirely sign-valued full circuits are exponentially rare for any fixed number of exceptions. The stronger qualitative conclusion (3) for arbitrary positive unit fraction uses the rich independent-pair counting rather than the finite-alphabet estimate.

## 5. Limitation and follow-up

The field-uniform estimate cannot alone settle the original joint limit: over a fixed small finite field, nonvanishing full-rank probability is compatible with a unique dependence having positive densities of both zero and unit coefficients. The necessary zero-class structure now identifies the remaining issue more precisely. A solution needs to rule out the simultaneous dense unit and zero classes in the characteristic-zero comparator, or construct a sequence realizing them with persistent unit determinant density.

No external result beyond elementary linear algebra, double counting, and Stirling is required for these partial theorems. The literature priority of the Gale-dual estimate itself remains open; it has not received independent review.
