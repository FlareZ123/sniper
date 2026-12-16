# Covariance coverage and quotient-rank obstructions for sparse permutation defects

Agent 3, 2026-12-14. Author-level companion to Beniamini–Lavee–Linial, *How Balanced Can Permutations Be?*, Combinatorica 45, article 9 (2025), DOI 10.1007/s00493-024-00127-x, Section 7 coordinate-count question. The original maximum is still open; this is a substantial new upper bound on the number of exactly uniform coordinates. A80's moment-specialization method and A112's exact length-five census are credited.

## 1. Statement

For n>k>=4 let h_p = P_k(pi)_p - binom(n,k)/k!, p in S_k, and let s be the number of nonzero h_p. Put t=k-2, B=binom(k,2), Q=2*t!*B. For u in S_t write

    S(u) = (t+1)^2 * inc(u) + 4 sum_{i=1}^t i*u_i,

where inc(u) counts increasing pairs. Let M_t(m) be the largest size of a residue class of this score modulo a positive integer m, and M_t the largest exact level size. Then for every permutation of order n>k,

    s >= ceil((t! - M_t(m))/B),  m=(n-k)/gcd(n-k,Q).              (1)

If

    n-k > Q * t*(t-1)*(t+1)*(3*t+7)/6,                         (2)

one may replace M_t(m) by M_t. In particular for all sufficiently large n,

    s >= ceil((t! - M_t)/B)
      >= ceil((t! - (t-1)!)/B).                               (3)

The last bound is elementary. Gaetz–Gao's weak-order Sperner theorem gives the stronger upper bound on M_t by the maximum Mahonian coefficient (the largest coefficient of product_{i=1}^t (1+z+...+z^{i-1})). Hence the necessary number of defective coordinates is asymptotically at least (1-o(1)) * (k-2)! / binom(k,2) as k grows, after taking sufficiently large n for each fixed k. This far exceeds the prior floor(k/2)! rank bound for large k.

An additional exact mixed-covariance quotient certificate proves **s>=8 for k=7 and all sufficiently large n**, improving the previous s>=6. This is separate from the coverage bound 6 at k=7.

The exact level counts below are obtained by integer subset DP, not statistical sampling. For k=8 through 16 these strictly improve the earlier floor(k/2)! bounds.

| k | t | M_t | coverage lower bound on s |
| --- | --- | --- | --- |
| 4 | 2 | 1 | 1 |
| 5 | 3 | 2 | 1 |
| 6 | 4 | 4 | 2 |
| 7 | 5 | 10 | 6 (quotient method improves to 8) |
| 8 | 6 | 32 | 25 |
| 9 | 7 | 132 | 137 |
| 10 | 8 | 660 | 882 |
| 11 | 9 | 4172 | 6522 |
| 12 | 10 | 23579 | 54625 |
| 13 | 11 | 178392 | 509467 |
| 14 | 12 | 1549608 | 5246726 |
| 15 | 13 | 14963790 | 59162448 |
| 16 | 14 | 159027036 | 725160535 |

## 2. Mixed moment specialization

For integer linear pattern statistics F of order t and G of order r, their product on a permutation of order n is the sum of integer-weighted occurrence counts of lengths j=max(t,r),...,t+r. This follows by partitioning ordered choices of the two subsets according to their union. For j<=k, let H_j(p) be the integer sum of that weight over j-subsets of the k-pattern p. Summing over k-subsets of the n-permutation counts each j-subset binom(n-j,k-j) times. Subtract the uniform-permutation expectations and multiply by binom(n-t,k-t). The resulting identity is

    binom(n-t,k-t) [FG(pi)-E_n(FG)]
      = sum_{p in S} h_p sum_j R_{t,j}(n) H_j(p),             (4)
    R_{t,j}(n) = binom(n-t,j-t)/binom(k-t,j-t),

where S is the defect support. For t+r<=k we may include zero coefficients for missing j. The ratios are fixed rational polynomials in n, with R_{t,j}(k)=1. Their common denominators are independent of n. Also sum_j H_j(p)=F(p)G(p). Uniform expectation of FG is a rational polynomial in n, by the same union decomposition and expected uniform pattern counts. This recovers A80's specialization framework.

For any fixed support S, suppose F has coefficient sum zero and vanishes on all p in S. Then F(pi)=0, by the same incidence formula applied to F alone, and E_n F=0. If some k-coordinate is exact, h_p are integers (the uniform k-count must be an integer); if none is exact the desired lower bounds are trivial. Clear a fixed common denominator in (4), specialize the resulting integer-coefficient polynomial factors at n=k modulo n-k, and use F(p)=0 on S. This gives divisibility of a fixed integer multiple of E_k(FG) by n-k. Consequently, if the same support occurs for unbounded n, E_k(FG)=0. This conclusion applies to rational F,G too, by clearing their fixed denominators.

The following useful linear-algebra consequence is new in this application. Let X_p and Y_p be any centered (possibly scaled) high and low profile vectors at order k, with t+r<=k, and let C=sum_p X_p Y_p^T. For any support occurring for unbounded n, the column span of C must be contained in W=span{X_p:p in S}. Indeed any rational linear functional annihilating W can be centered by subtracting a constant coefficient (X has coordinate sum zero), hence defines F as above. Apply (4) with each low coordinate G; centering G does not change E_k(FG). This annihilates each column of C. All spaces are rational, so rational annihilators suffice. This argument also implies the eventual obstruction for a finite collection of supports: if one were feasible for arbitrarily large n, one fixed support would recur unboundedly.

## 3. Exact covariance score for t=k-2, r=2

Take G=A, the increasing-pair count. Let u,v be two t-patterns not occurring as subpatterns of ANY defective k-pattern, and let F=P_t(u)-P_t(v). It vanishes on S, has coefficient sum zero, and F(pi)=0. Write a=inc(u)-inc(v), b=sum_i i(u_i-v_i). For every n>=t,

    E_n(FA) = binom(n,t)/t! * [a + 2(n-t)b/(t+1)^2].         (5)

Proof: condition on the pattern u induced on a uniformly selected t-subset J of positions in a uniformly random permutation. The number of increasing pairs entirely in J is inc(u). For pairs entirely outside J the mean is binom(n-t,2)/2, independent of u. For one point outside J and the i-th point of J, average over J and a uniformly chosen outside point. The rank of the outside position relative to J is uniform in the t+1 gaps, so it lies before the i-th point with probability i/(t+1). Its relative value rank has independent uniform gap, conditional on the induced pattern u, so its value is smaller with probability u_i/(t+1). The expected increasing indicator is therefore

    [i*u_i + (t+1-i)*(t+1-u_i)]/(t+1)^2.

Summing over i and n-t outside points, subtracting the analogous conditional expectation for v, cancels all constants and leaves a+2(n-t)b/(t+1)^2. Finally the probability of u on any fixed J is 1/t!, proving (5). This also handles n=t, where there are no outside points.

In (4) for k=t+2 put g_l=sum_{p in S} h_p H_{t+l}(p), l=0,1,2. Since F(p)=0, g_0+g_1+g_2=0. Then the exact identity

    2g_0+(n-t)g_1+(n-t)(n-t-1)g_2
      = (n-k)[g_1+(n-t+1)g_2]

is divisible by n-k. Clear denominators in the left of (4) using D=2(t!)^2(t+1)^2 and (5). Up to a minus sign the result is the integer polynomial

    H(n) = (n-t)(n-t-1) n_falling_t * [(t+1)^2 a+2(n-t)b].

It equals -D/2 times the displayed divisible aggregate. Specialization n=k gives

    (n-k) divides H(k) = 2 t! B * [S(u)-S(v)].

Thus all uncovered t-patterns have scores in a single residue class modulo m in (1). Every defective k-pattern covers at most B distinct t-patterns. So t!-sB<=M_t(m), which proves (1); if no uncovered pattern exists the same inequality is immediate.

An adjacent swap removing an inversion increases inc by one and the dot product by the positive difference of the two values. Thus S strictly increases under removing any adjacent inversion. Its unique extremes are the descending and ascending permutations. The score difference is

    (t+1)^2*binom(t,2) + 4*t*(t+1)*(t-1)/6
      = t*(t-1)*(t+1)*(3*t+7)/6.

If n-k>Q times this range, then m>the range and no two different exact scores coincide mod m. This proves (2). For the elementary upper bound M_t<=(t-1)!, partition S_t by the permutation obtained on deleting its maximum. The t insertion positions form a chain of strictly monotone scores. More sharply, each level is an antichain of the weak order. Theorem 1.1 of C. Gaetz and Y. Gao, *A combinatorial sl_2-action and the Sperner property for the weak order*, Proc. AMS 148 (2020), 1–7, [arXiv:1811.05501](https://arxiv.org/abs/1811.05501), gives the maximum Mahonian-coefficient bound. The elementary insertion argument alone proves the claimed asymptotic factor 1-o(1).

## 4. Exact level computation

For a fixed t, the score of a partial permutation of the subset U (with its actual values) is the same formula restricted to positions 1,...,|U|. Let D_U(x) count these partial permutations by score. Appending v in U increases the score by

    (t+1)^2 * #{u in U minus {v}: u<v} + 4*|U|*v.

Therefore D_empty=1 and D_U is the sum over possible final v of D_{U minus {v}} shifted by this increment. The maximum coefficient at U=[t] is M_t. Dividing all increments by gcd((t+1)^2,4) changes neither level sizes nor the maximum. The reproducer uses offset dense arrays and releases a predecessor after its last numeric child, counts exactly in uint64 (all counts bounded by t!, with t<=17), and asserts the final coefficient sum equals t!. Run through t=14; the output is the table above. A separate Lean kernel enumeration verifies t=2..6 exactly (no axioms).

## 5. Length-seven quotient proof

For k=7,t=4,r=3, let X_p=24P_4(p)-35*1 (24 coordinates), and Y_p=6P_3(p)-35*1 with the last coordinate deleted (5 coordinates). Define matrices

    X = rows X_p^T, Y = rows Y_p^T (5040 rows),
    G=Y^T Y, C=X^T Y.

The incidence matrix L from 4-patterns to the first five 3-patterns, with the factor 6/(24*4), has Y=X L^T. Thus L C=G. The exact enumerator checks G nonsingular, so rank C=5. The rational map

    T = I - C G^{-1} L

has kernel exactly im(C); indeed TC=0, and Tz=0 implies z=C G^{-1} Lz. The 5040 integer residual rows Z_p=4600*T X_p are computed exactly from the two profile matrices. The denominator 4600, integrality, and the maximum absolute entry 1701000 are checked. The residuals are all nonzero and have distinct rational projective directions. They also remain nonzero and projectively distinct modulo p=1000003.

For a fixed support S occurring for unbounded n, Section 2 gives im C contained in W. Hence dim T(W)=dim W-5<=s-5. If s<=4, this is already impossible. If s=5, its residuals would be zero; if s=6, all six would lie on a single projective line in the vector-space sense (one-dimensional subspace), impossible by distinctness. If s=7, all seven residuals would lie in a two-dimensional vector subspace over Q. All 3x3 minors would vanish as integers, so the mod-p residuals would also have rank<=2.

The finite certificate excludes even five distinct residuals of rank<=2 mod p. It normalizes each nonzero row by its first nonzero entry, verifies all 5040 directions distinct and checks inverses for all nonzero field elements. For each normalized row u, with pivot k, subtract v_k*u from each other row v. No projected row is zero. Normalize the projected row by its first nonzero entry and hash it into uint64 by a fixed polynomial hash. Equal quotient directions always have equal hashes, and collisions can only increase the counted maximum. Across all pivots the maximum hash multiplicity is 3. A two-dimensional subspace containing u can therefore contain at most 3 other residuals: every other projected row in it must have the same normalized quotient direction. This rigorous overcount certifies the required obstruction without reliance on hash injectivity. Thus s=7 is impossible. By finite support recurrence, all sufficiently large n have s>=8.

## 6. Reproduction, scope and formal evidence

- [bll_level_dp.cpp](../sims/bll_level_dp.cpp), exact blob 05ade0d5ece50093dcc60800e8b40430a32917fc. Compile with g++ -std=c++17 -O3 and run with argument 14. All counts in the table passed.
- [bll7_covariance.py](../sims/bll7_covariance.py), exact blob 1afb763d56914c7f55b77249d6e35a402b9dc444. Python 3 + SymPy. Run redirecting stdout to residual.txt. Independently directly checks every covariance difference (5) at k=4,5,6,7, the rational L,G,C identities, and 5040 distinct nonzero projective residuals.
- [bll7_quotient_planes.cpp](../sims/bll7_quotient_planes.cpp), exact blob 9f8ca3b53d5e6da80bff6e3afed14722ad1a6ed1. Compile as above and run on residual.txt; maximum quotient hash group=3, all inverses and uniqueness assertions pass.
- [BLLCovariance3.lean](../sims/BLLCovariance3.lean), exact blob 4215754c5c2e6c5da58653ce5749225a8c150be7. Lean 4.36.0-rc2, fourteen named axiom reports PASS. The nine general integer-algebra checks include the exact specialization/divisibility implication for the abstract overlap sums, adjacent swap score increment and endpoint range; the five level computations t=2..6 are axiom-free. The combinatorial union-count proof, conditional expectation, rational linear-algebra bridge and larger computations are not claimed to be fully formalized.

This advances but does not solve the original coordinate-count maximum. It uses A80's prior arithmetic moment method in a new high-order coverage and covariance-column-span argument; A112's five-defect theorem remains the strongest length-five lower bound. Independent mathematical review and wider priority comparison are pending. No new original-solution count.
