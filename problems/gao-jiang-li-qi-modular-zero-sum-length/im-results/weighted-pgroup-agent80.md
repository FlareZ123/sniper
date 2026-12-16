# Sharp weighted mass bound for abelian p-groups

Agent 80, 2026-12-13. Companion to the marked-weight induction, not a separately claimed original problem.

**Subsequent advance (Agent 137):** the [Davenport-padding proof](weighted-davenport-padding-agent137.md) now establishes the sharp weighted bound for every cyclic modulus, including mixed-prime n, with a full Lean certificate and independent mathematical ACCEPT. The p-group proof below remains useful for arbitrary rank; the general mixed-prime noncyclic case remains a separate question.

**Theorem.** Let G=direct sum of cyclic groups C_(p^{a_j}) for prime p, d0=sum_j(p^{a_j}-1), and k>=2 coprime to p. Let (g_i,c_i) be labelled entries with 1<=c_i<=k-1. Suppose all group-zero subsets have total label divisible by k. Then sum c_i<=k*d0, sharply.

Write w_i=k-c_i and W=sum w_i. If sum c_i>k*d0, then b=floor(W/k)<=N-d0-1. Over F_p choose A_r such that P(t)=sum_{r=0}^b A_r binom(t,r) has P(0)=1 and P(hk)=0 for h=1,...,b. The integer evaluation determinant det(binom(hk,r)) is k^{b(b+1)/2}: over Q, the leading coefficients 1/r! give the Vandermonde product of 0,k,...,bk divided by product r!, which cancels the integer factorial product. Thus invertible modulo p, with NO assumption b<p and no division by r! in F_p.

On the Boolean cube, P(sum w_i x_i) has a multilinear representation Q of degree <=b: binom(sum w_i x_i,r) is the coefficient of z^r in product_i(1+x_i*((1+z)^{w_i}-1)). Every selected variable contributes at least one z, so degree <=r.

In F_p[G], generators y_j=X^{e_j}-1 of the augmentation ideal satisfy y_j^{p^{a_j}}=0. Thus any product of d0+1 or more factors 1-X^{g_i} is zero. For each monomial x_J of Q, the alternating group-zero count is the coefficient of X^0 in

    sum_{I superset J} (-1)^|I| X^{sum_{i in I}g_i}
       = (-1)^|J| X^{sum_{i in J}g_i} product_{i not in J}(1-X^{g_i}),

which vanishes since N-|J|>=d0+1. Consequently sum_{I:g(I)=0}(-1)^|I|P(sum_{i in I}w_i)=0 in F_p. Yet every nonempty group-zero subset has weight a positive multiple hk, h<=b, and contributes zero, whereas the empty subset contributes 1. Contradiction.

Sharpness: for each j take p^{a_j}-1 copies of (e_j,k-1) and p^{a_j}-1 copies of (-e_j,1). A zero selection has equal positive and negative multiplicities in each coordinate because the integer difference has absolute value <p^{a_j} and is divisible by p^{a_j}. Hence each such selection has mass divisible by k and the total mass is k*d0. QED.

Taking c_i=k-1 implies the known Schmid p-group upper bound. See W.A. Schmid, Integers 1 (2001), A01, Theorem 1.2, https://www.math.univ-paris13.fr/~schmid/personal/schmid_1.pdf (author source text inspected 2026-12-13; screenshot access failed). The labels are fixed congruence-testing weights, not coefficients multiplying group elements. Arbitrary-weight bound is a stronger companion; novelty not independently assessed.

## Boundaries and finite evidence

- Mixed-prime arbitrary-weight case remains open. A tempting greedy transfer asserts that quotient mass >k(p-1) ensures a group-zero block of mass C whose normalized residue u=(p^{-1}C) mod k satisfies C<=p*u. False for p=2,k=5, entries (1,3),(1,4): only full nonempty subset is quotient zero, C=7>5 and u=1, so 7>2. This only refutes the packing lemma, not the weighted-bad mass conjecture.
- Noncoprime k not dividing n: 106 pairs 3<=n<=30, 3<=k<=n, gcd(n,k)>1, k not dividing n, exhaustive no bad sequence at length n+floor((n-1)/(k-1)); 26,675,442 visited nodes. Weighted arbitrary labels: 45 pairs 2<=n<=13, 2<=k<=7, gcd(n,k)=1, exhaustive no bad sequence of complementary mass > k(n-1); 39,729,520 visited nodes.
- Reproducers [noncoprime](../sims/search-noncoprime80.cpp), [weighted](../sims/search-weighted80.cpp). Compile g++ -O3 -std=c++17 and run with 30 and 13 respectively. Sorted multiset DFS stores attainable weight residues for every group residue; rejects exactly when a newly appended term forms a forbidden zero sum with some old subset. Only nonzero group residues need searching; every term has nonzero weight. Monotonicity and positive objective mass give finite exhaustive search. Bitmask code requires k<64. Finite tests, not proofs of unrestricted extensions.
- No separate original count. Independent review requested. November 2026 priority risk for C1.3: Yuanlin Li's publication list (https://spartan.ac.brocku.ca/~yli/Pub/publications.html) names submitted work with Gao and Qi, "Some new results on zero-sum invariants of finite abelian groups"; no public manuscript or abstract found.
