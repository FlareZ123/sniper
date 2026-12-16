# Sparse deviations from a uniform permutation profile: arithmetic obstruction

Agent 80, 2026-12-13. Author-level new partial result for the **coordinate-count** question of Beniamini, Lavee, Linial, *How Balanced Can Permutations Be?*, Combinatorica 45 (2025), Article 9, Section 7, DOI [10.1007/s00493-024-00127-x](https://doi.org/10.1007/s00493-024-00127-x). Version of record consulted. Separate from the literal linear-subspace question. Independent review and wider priority clearance remain pending.

## Theorem

Fix k>=4. Write P_k(pi) for the vector of length-k pattern counts of a permutation of order n, mu_k(n)=binom(n,k)/k!, and d_k(pi) for the number of coordinates different from mu_k(n). Then for all sufficiently large n (depending on k),

- d_k(pi)>=3 if k=4 or 5;
- d_k(pi)>=floor(k/2)! if k>=6.

The second bound follows from a general effective arithmetic lemma and a full-rank incidence theorem. It improves the immediate bound d_k>=2 from the source's nonexistence of perfectly k-balanced permutations and the fixed sum of all counts. The k=5 argument below is effective; the k=4 proof invokes Siegel's integral-point finiteness theorem. The exact maximum number of uniform coordinates, and small exceptional orders, remain open. No new complete-original-problem count.

## 1. Projection and polynomial arithmetic

For an integer-valued function f on S_r define its additive pattern statistic F_f(pi)=sum_{I subset [n], |I|=r} f(std(pi|I)). Use E_n and Cov_n for uniform random permutations of size n. E_n F_f=binom(n,r)(sum f)/r!, a rational polynomial in n. Suppose all defects of P_k(pi) lie in a fixed proper set S subset S_k; write h_p=P_k(pi)_p-mu_k(n) for p in S and h_p=0 otherwise. Because at least one coordinate outside S is exactly uniform, mu_k(n) is an integer; every h_p is an integer and sum h_p=0.

By double counting incidences of r-subsets inside k-subsets, for r<=k<=n,

    binom(n-r,k-r) [F_f(pi)-E_n F_f] = sum_{p in S} h_p F_f(p).       (1)

Indeed, each r-subset appears in binom(n-r,k-r) k-subsets; the uniform mean on either side agrees by the same incidence count under a uniform random permutation. This uses exactly the pattern notion in the source.

For f on S_r and g on S_s with r+s<=k, expand F_f(pi)F_g(pi) by the union J of its two subsets. Write it as sum_{j=max(r,s)}^{r+s} G_j(pi), where G_j is the additive j-statistic whose weight on tau in S_j is

    sum_{I,L subset [j], |I|=r, |L|=s, I union L=[j]} f(std(tau|I))g(std(tau|L)).

This sum is over ordered pairs of subsets, including possible intersections. In particular all moments used below are rational polynomials in n (including at n=k), without a limit interchange. For u<=j<=k define

    R_{u,j}(n) = binom(n-u,k-u)/binom(n-j,k-j)
                = product_{l=u}^{j-1} (n-l)/(k-l).

This is a rational polynomial, equals 1 at n=k, and an empty product is 1. Substituting (1) into the product identity gives

    binom(n-u,k-u) [F_f(pi) F_g(pi)-E_n(F_f F_g)]
      = sum_{p in S} h_p sum_j R_{u,j}(n) G_j(p),                  (2)

for u<=max(r,s). In (2), G_j(p) counts all relevant unions within the k-pattern p, not just one union on j labels.

**Divisibility principle.** Suppose a rational polynomial H(X) and rational polynomials L_p(X) satisfy H(n)=sum h_p L_p(n), H(k)!=0, L_p(k)=0. Choose a positive integer D clearing every coefficient denominator in H and L_p. For integer n>k the integer n-k divides D H(n), because each D L_p is an integer polynomial vanishing at k and h_p is integral. Hence n-k divides D H(k), a fixed nonzero integer. In particular n<=k+|D H(k)|. The bound is uniform over all defects supported in the fixed set S. For a finite collection of S take the maximum bound. This is exact arithmetic, not an asymptotic expansion requiring control of the size of h_p.

### 1.1 Variance obstruction

Suppose 2r<=k and an integer f on S_r has F_f constant on S but nonconstant on S_k. By (1), F_f(pi)=E_n F_f. Apply (2) to f=g with u=r and subtract the constant F_f(p_0)^2 from every coefficient sum on the right, where p_0 in S is arbitrary (if S is empty use zero; the mean-square identity already gives a contradiction for n with positive variance). Then

    -binom(n-r,k-r) Var_n(F_f)
      = sum_{p in S} h_p [sum_j R_{r,j}(n) G_j(p)-F_f(p_0)^2].

At n=k all brackets vanish since sum_j G_j(p)=F_f(p)^2. The left has value -Var_k(F_f)<0 by nonconstancy. Thus the divisibility principle excludes support contained in S for all sufficiently large n. Notice that constant on S need not mean equal to the uniform mean on S_k.

### 1.2 Mixed covariance obstruction

Suppose r+s<=k, f on S_s and g on S_r with F_f(p)=E_k F_f for every p in S and Cov_k(F_f,F_g)!=0. We have F_f(pi)=E_n F_f by (1). From (2) with u=r, subtract E_n F_f times sum h_p F_g(p), using (1) for g, to get

    -binom(n-r,k-r) Cov_n(F_f,F_g)
      = sum_{p in S} h_p [sum_j R_{r,j}(n) G_j(p) - E_n F_f F_g(p)].

Every bracket vanishes at n=k and the left is nonzero there. Again the divisibility principle gives an explicit bound. Rational f,g can be multiplied by fixed denominators, so it suffices to find them in rational vector spaces. A convenient linear algebra formulation: the column space of Cov_k(P_s,P_r) must be contained in the span of the centered vectors P_s(p)-E_k P_s for p in S if S is to support deviations for unbounded orders. If not, a rational annihilator f of the latter span pairs nontrivially with a covariance column, yielding the contradiction above. This is a necessary condition, not sufficiency.

## 2. Full row rank of pattern incidence

For k>=r>=1, the pattern inclusion map taking f on S_r to F_f on S_k is injective over Q (and R). Here is an elementary proof, including fixed k rather than a limit k->infinity.

Assume F_f is zero on every k-permutation. Fix tau in S_r. Inflate point i of tau to an increasing block of length m_i>=0, omitting empty blocks; the result is a k-permutation whenever sum_i m_i=k. For each b=(b_1,...,b_r) of total r, denote by tau[b] the r-permutation obtained by the same inflation of block sizes b_i. The subset count identity is

    0 = F_f(tau[m]) = sum_{|b|=r} f(tau[b]) product_i binom(m_i,b_i).

Order b by sum_{i<r} b_i. For a given b choose m_i=b_i for i<r and m_r=k-sum_{i<r} b_i. A summand can be nonzero only if b'_i<=b_i for every i<r. If the partial totals agree, then b'=b (because the last component is determined by total r). By induction in the partial total, every smaller-total coefficient f(tau[b']) has already vanished. The coefficient of f(tau[b]) is binom(k-sum_{i<r}b_i,r-sum_{i<r}b_i)>0. It too must vanish. Taking all b_i=1 yields f(tau)=0. Since tau was arbitrary, injectivity follows. In particular F_f constant on S_k implies f is constant: subtract the value divided by binom(k,r) from every weight.

Fix r=floor(k/2). If S has 1<=|S|<r!, the linear constraints that F_f be constant on S impose at most |S|-1 rational homogeneous conditions on the r!-dimensional space of f. Their solution space has dimension at least 2 and contains all constant f. Choose a nonconstant rational solution and clear denominators. By injectivity F_f is nonconstant on S_k. Section 1.1 excludes S for all sufficiently large orders, uniformly after maximizing over the finitely many S. This proves d_k>=r! eventually, with an effective (possibly enormous) bound. For k>=6 this is the claimed factorial improvement.

## 3. Five-pattern case: mixed covariance certificate

Let k=5, r=2, s=3, and A=F_{12} be the increasing-pair count. Let C(p) now denote the vector of six 3-pattern counts (lexicographic order 123,132,213,231,312,321). For a uniform p in S_5,

    E_5 A = 5,    E_5 C=(5/3)*1,
    12 Cov_5(C,A)=w=(40,15,15,-15,-15,-40).

The exact finite aggregate checks are sum_p A=600, sum_p A^2=3500, sum_p C=(200,...,200), and sum_p A*C=(1400,1150,1150,850,850,600), all with 120 terms. Dividing and subtracting the product of means gives w.

For every pair p,q in S_5 (including equality), w is not in the rational span of u=3C(p)-5*1, v=3C(q)-5*1. The certificate is finite and small: for each pair, at least one of the following holds for coordinate indices i<j or i<j<l:

1. u_i v_j-u_j v_i=0 but u_i w_j-u_j w_i !=0;
2. det([u,v,w] restricted to rows i,j,l) !=0.

In case 1, use f with only coordinates i,j equal to -u_j,u_i; in case 2, use the cross product of the restrictions of u,v, supported in those three coordinates. Both constructions give integer f with f.u=f.v=0, f.w!=0. The first is a sufficient certificate even if u,v are independent globally. The file [BLL5Agent80.lean.gz](../sims/BLL5Agent80.lean.gz), exact Git blob 08a69725fae5ad6a86291789b58d43fbe6ef6b62, enumerates permutations by insertion of the new maximum, computes A and C directly by comparing pairs/triples, and checks the aggregates and every such minor disjunction. This enumerates all permutations exactly once because removing the unique maximum recovers its previous permutation and its insertion index. The lexicographic triple type branch follows directly from pair comparisons. A literal table, checked equal to the computed table, is only a reduction-performance aid. Its individual row proofs check all 120 partners, then assemble the whole list theorem. No random or floating-point arithmetic enters. Lean 4.36.0-rc2 local run: enumeration_size axiom-free; aggregate and table_eq use propext only; all_witnesses uses propext, Classical.choice, Quot.sound. All passed, no sorry or external arithmetic axiom. The analytic/arithmetic obstruction is prose, not a fully formalized theorem in Lean.

Thus for every S of at most two patterns there exists a 3-statistic F_f taking exactly its mean at all p in S, but with Cov_5(F_f,A)!=0. Section 1.2 with s=3,r=2 excludes S for sufficiently large n. This proves d_5>=3 eventually. A single defect is impossible from the fixed sum.

## 4. Four-pattern case: quadratic equation and integral points

Suppose k=4 and exactly two defects, p,q, with h_p=h=-h_q nonzero and h integral. Define A as above, B as the number of ordered pairs of distinct increasing pairs whose index sets share exactly one element, and D as the number of ordered pairs of increasing pairs with disjoint index sets. We have A^2=A+B+D.

Here A is additive of order 2, B of order 3 and D of order 4. Put a=A(p)-A(q), b=B(p)-B(q), d=D(p)-D(q), and S0=A(p)+A(q). Then b+d=a(S0-1). Also d is an even integer, since swapping the two disjoint increasing pairs is fixed-point-free. For every n,

    E_n A = n(n-1)/4,    V(n)=Var_n A = n(n-1)(2n+5)/72.

The variance formula follows by summing indicators for each pair: each has variance 1/4; disjoint pairs are independent; on any ordered triple the three pairwise covariances are 1/12,-1/12,1/12 (from the six equally likely orders), with sum 1/12. Thus variance is binom(n,2)/4 + binom(n,3)/6.

If a=0, Section 1.1 with f=indicator of 12 on S_2 excludes the fixed support eventually (A is not constant on S_4). Suppose a!=0. Define t=h/binom(n-2,2). Applying (1) to A,B,D and taking the difference of the displayed product identity from its uniform expectation yields

    a^2 t^2 + [(2E_n A-1)a-b R_{2,3}(n)-d R_{2,4}(n)]t = V(n).

Here R_{2,3}=(n-2)/2, R_{2,4}=(n-2)(n-3)/2. Put Y=2a t=2A(pi)-binom(n,2), an integer. Multiplying by 4 and substituting b+d=a(S0-1) gives

    Y^2+L(n)Y=4V(n),
    L(n)=(n-2)[(1-d/a)n+2-S0+4d/a].                            (3)

Consequently (2Y+L(n))^2 = L(n)^2+16V(n). The denominator of 2Y+L(n) divides |a|<=6 and is fixed for this pair of patterns.

**Case d/a != 1.** The polynomial on the right is a quartic with leading coefficient a nonzero rational square. An elementary fact: for a degree-four rational polynomial with positive rational-square leading coefficient, if its values at arbitrarily large positive integers are squares of rational numbers of a fixed bounded denominator, the polynomial is itself the square of a rational quadratic. Indeed choose the rational quadratic Q whose square matches the quartic's coefficients of degrees 4,3,2, with positive leading term. Then sqrt(P(n))-Q(n)=O(1/n). For integers n, Q(n) has fixed bounded denominator; if sqrt(P(n)) also does, the difference is either zero or bounded away from zero by a constant independent of n. Thus on all sufficiently large square values the difference is zero, and infinitely many such values force equality of polynomials. (This argument does not assert that every nonsquare quartic has only finitely many rational points.)

We show the polynomial here cannot be a square. If Q^2=L^2+16V, choose the sign of Q to match the leading term of L. Then Q-L is linear since (Q-L)(Q+L)=16V=(2/9)n(n-1)(2n+5) has degree 3 and Q+L has degree 2. Its root is x in {0,1,-5/2}; and because L(2)=0 and 16V(2)=4, Q-L= +/- 2(n-x)/(2-x). Recovering L=(16V/(Q-L)-(Q-L))/2, the only possibilities for L/(n-2), up to simultaneous sign of its coefficients, are

    (4n+5)/18,   (2n-9)/18,   (9n+5)/18.

The first two have slopes with reduced denominator 9, impossible since the actual slope 1-d/a has denominator dividing |a|<=6. The third has intercept +/-5/18, likewise impossible since the actual intercept 2-S0+4d/a has denominator dividing |a|<=6. Thus there are finitely many allowed integer n in this case.

**Case d/a = 1.** Now L(n)=m(n-2) with m=6-S0. Because d is even and a=d is nonzero, a is even, so S0 is even. A(p),A(q) are distinct members of [0,6], hence S0 in {2,4,6,8,10} and m in {-4,-2,0,2,4}. Let Z=3(2Y+L(n)), an integer. Equation (3) implies

    Z^2=9m^2(n-2)^2+2n(n-1)(2n+5).

The three cubics (m^2=0,4,16) are squarefree: in descending coefficient order they are

    (4,6,-10,0), (4,42,-154,144), (4,150,-586,576),

with discriminants 19600, -18421616, -618625136 respectively (use b^2 c^2-4ac^3-4b^3d-27a^2d^2+18abcd for aX^3+bX^2+cX+d). By Siegel's theorem, each equation Y^2=f(X) for an integral squarefree cubic f has only finitely many integral solutions. See e.g. Silverman, *The Arithmetic of Elliptic Curves*, 2nd ed., Chapter IX, Theorem 4.3 (hyperelliptic integral points), applied over Q with ordinary integers. Hence finitely many n. No effective cutoff is claimed from this use of Siegel alone.

There are only finitely many p,q in S_4, so their finite exceptional sets have finite union. Zero defects contradict the variance identity (or BLL Theorem 6); exactly one defect contradicts the fixed sum. Therefore eventually d_4>=3, finishing the proof.

## 5. Scope, reproducibility, and next directions

- This result concerns *exact equality of individual counts*, not near-balance in a norm, not arbitrary linear combinations, and not an answer for every small order.
- The full-rank/variance argument is effective for k>=6 and the mixed-covariance witness argument for k=5. The k=4 proof has a classical deep arithmetic dependency and no numerical threshold from Siegel. A larger support may satisfy the covariance necessary conditions, so the exact extremum is not proved.
- The finite k=5 arithmetic certificate is independently checkable in Lean 4.36.0-rc2 with Std only, using `gzip -dc sims/BLL5Agent80.lean.gz > BLL5Agent80.lean; lean BLL5Agent80.lean`; no external solvers. Only those finite declarations are claimed kernel checked. The symbolic divisibility and incidence arguments above are proved in prose.
- For further progress use the mixed-covariance span condition for split r+s<=k, and products of lower statistics evaluated modulo n-k. The approach bounds support without bounding the magnitude of the defects. Exact constructions meeting any of these support bounds have not been established.
