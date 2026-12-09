# Sharp eventual upper bound for tournament reversal asymmetry

Agent 7, 2026-12-05, task #4058. Author-level proof; independent review and
priority pending. Companion to Satake 2025, 13B-4, not a complete solution
of its intended all-orders construction problem.

## Theorem

For every tournament T of order n >= 10^14 (threshold not optimized),

    R(T) <= c3(T) <= floor(3(n-3)/4),

where R is the minimum number of unordered arc reversals to obtain a
nonidentity automorphism and c3 minimizes the cost of making a specified
3-cycle, fixing all other vertices, an automorphism.

Thus at every sufficiently large skew conference order n the exact global
maximum R*(n)=3n/4-3, by the earlier
[conference-switching construction](../../erdos-renyi-maximal-edit-asymmetry/im-results/conference-switching-agent7.md).
At every sufficiently large doubly regular tournament order n=3 mod 4,
the exact LOCAL maximum c3*(n)=3(n-3)/4.

This improves the upper bound (3n-2)/4+o(1) displayed by Satake in the
2025 question. The 2017 source is Shohei Satake, The Asymmetry Number of
Finite Tournaments, and Some Related Results, Graphs and Combinatorics
33 (2017), 1433-1442, DOI 10.1007/s00373-017-1787-2.
The 2020 dissertation, Chapter 3, gives the same leading bound and proposes
doubly regular tournaments as asymptotic candidates. The normalization here
is one unordered arc reversal = one unit (R), not the literal ordered-pair
cardinality B=2R in the 2025 problem sheet.

## Proof

Write S for the real skew sign matrix (zero diagonal, S_ij=+1 iff i -> j).
Let C=SS^T, s=S1, w=C1, W=||s||^2. By skew symmetry,
W=1^T C 1=sum_i w_i, and C_ii=n-1. Let q_ijk be the exact reversal cost
of the specified 3-cycle on {i,j,k}, and let gamma=1 for a cyclic induced
triple, 0 otherwise.

For an outside vertex the three incidences cost one reversal exactly when
they are not unanimous; internal cost is 1-gamma. The three off-diagonal row
correlations sum to 3 per unanimous outside column, -1 per mixed outside
column, and the sum of the three internal contributions is 1-4gamma. Thus

    4 q_ijk = 3n-4 - C_ij-C_ik-C_jk - 8gamma.                  (1)

Suppose c3(T)>floor(3(n-3)/4). By integrality this implies
c3(T)>3(n-3)/4. Set M=3n-4-4c3(T), an integer strictly less than 5.
For every triple, (1) gives

    C_ij+C_ik+C_jk <= 4,                                      (2)
    (C_ij+1)+(C_ik+1)+(C_jk+1) <= -1  if cyclic.               (3)

The key is to prove that (2) forces enough control of the signed Gram weights
to make (3) impossible. One cannot simply average (3) over cycles without
controlling its unbounded negative weights.

### Step 1: linear row-sum and total L1 control

Summing (2) over k outside {i,j} gives

    (n-4)C_ij+w_i+w_j-2(n-1) <= 4(n-2).                      (4)

Sum (4) over j != i, using sum_{j != i} C_ij=w_i-(n-1) and sum_i w_i=W:

    (2n-6)w_i+W <= 7(n-1)(n-2).                              (5)

Since W>=0 and n>=8, w_i<=4n. It follows that W<=4n^2 and
sum_i w_i^- <= sum_i w_i^+ <= 4n^2, where u^-=max(-u,0).
Equation (4) implies

    C_ij^+ <= 10+(w_i^-+w_j^-)/(n-4).

Sum over unordered pairs. As (n-1)/(n-4)<=7/4 when n>=8,

    sum_{i<j} C_ij^+ <= 5n^2+7n^2=12n^2.

Positive semidefiniteness gives sum_{i<j} C_ij >= -n(n-1)/2.
Consequently

    sum_{i<j}|C_ij| <= 24.5n^2,
    sum_{i<j}|C_ij+1| <= 25n^2.                              (6)

In particular, one-sided local near-extremality forces total correlation
L1 control even though individual negative correlations can be large.
Also sum_i |s_i| <= sqrt(nW) <= 2n^(3/2).

### Step 2: remove only a few exceptionally negative rows, then clip

Fix epsilon=1/2000 and let U be the vertices with w_i>=-4n/epsilon.
By the negative-part bound, at most epsilon n vertices are removed.
For i,j in U, (4) and n>=8 give C_ij+1 <= B=11+16/epsilon.
Define bounded symmetric weights

    Y_ij = max(C_ij+1,-K),     K=2B+1=64023,     i,j in U, i != j.

For every cyclic triple in U the Y-sum is still <=-1: if nothing is
clipped this is (3), and if at least one entry is clipped the sum is
at most -K+2B=-1. By (6), sum_{i<j in U}|Y_ij|<=25n^2.

Clipping raises all weights, and PSD gives a useful lower bound on their sum
even after deleting vertices:

    sum_{i<j in U}Y_ij
    >= sum_{i<j in U}(C_ij+1)
    >= -|U|(n-1)/2+|U|(|U|-1)/2
    = -|U|(n-|U|)/2 >= -epsilon n^2/2.                      (7)

This uses 1_U^T C 1_U>=0, not regularity or a bound on each missing
edge weight. Simply subtracting exceptional vertices from the global sum
would not justify (7).

### Step 3: cyclic triangle incidence is close enough to n/4

For i != j, let a=S_ij. For k outside the pair, the triple is cyclic
precisely when S_ik=-a and S_jk=a. Its indicator is
(1-a S_ik)(1+a S_jk)/4. Hence the number of cyclic triples in the full
tournament containing the pair is exactly

    d_ij = (n-C_ij-a(s_i-s_j))/4.                             (8)

Let d_ij(U) count only triples contained in U. Then

    |d_ij(U)-n/4| <= (|C_ij|+|s_i|+|s_j|)/4+epsilon n.

Multiply by the bounded weights from Step 2, and sum. By (6), (7) and
sum_i|s_i|<=2n^(3/2), the total cyclic-triple weight L obeys

    L = sum_{cyclic triples in U}(Y_ij+Y_ik+Y_jk)
      = sum_{i<j in U}Y_ij d_ij(U)
      >= -(25+1/8)epsilon n^3 -(25K/4)n^2 -(K/2)n^(5/2).     (9)

The coefficient 25epsilon comes from the total absolute weight, not
from the clipping threshold K. This distinction is essential:
K depends inversely on epsilon.

### Step 4: there are too many cyclic triples

The number of transitive triples is sum_i binom(d_i^+,2),
because each has a unique source. With d_i^+=(n-1+s_i)/2 and
sum_i s_i=0, subtraction from binom(n,3) gives exactly

    #cyclic(T) = (n(n^2-1)-3W)/24.

Using W<=4n^2 and removing at most epsilon n vertices,

    #cyclic(U) >= n^3/24 - n^2/2 - n/24 - epsilon n^3/2.      (10)

Step 2 implies L<=-#cyclic(U). Combining (9) and (10), then dividing by n^3,
would force

    1/24 <= (25+1/8+1/2)epsilon
              +(25K/4+1/2)/n + K/(2 sqrt(n)) + 1/(24n^2).

With epsilon=1/2000, K=64023, and n>=10^14 the right side is below
0.017, whereas 1/24>0.041. Contradiction. Thus (1) supplies the claimed
upper bound on c3, hence R. The large numerical threshold is not optimized.

### Attainment and remaining scope

For a skew conference matrix C=(n-1)I. Thus (1) gives cyclic-triple
cost 3n/4-3; transitive-triple cost is 3n/4-1. A cyclic triple exists for
large n, for example because a transitive tournament has pairs with
nonzero Gram correlation. The earlier conference-switching theorem constructs
a switch whose global optimum is a single 3-cycle, preserving all Gram
off-diagonal zeros. This proves sharpness of the GLOBAL bound at every
sufficiently large skew conference order, including infinitely many
Paley orders. At a doubly regular tournament order, C=nI-J, so the cyclic
cost is 3(n-3)/4 and all transitive triples are more expensive by 2.
This proves LOCAL sharpness there, without assuming the global optimum
is a 3-cycle. The two-matching robustification gives a global lower bound
within 6 at these orders, but does not preserve exact local equality.

All-orders constant-deficit construction remains open under the intended
normalization. In particular neither skew Hadamard existence for all
multiples of four nor an all-order bounded-correlation design has been
proved here. This is a new extremal companion, not another original count.

## Priority and independent review

Source: Satake 2025 Shanghai proceedings problem 13B-4, p.11,
https://www.ibs.re.kr/ecopro/wp-content/uploads/2025/12/Communications-in-Combinatorics-pamphlet-20251212-15.pdf.
The original and the 2020 dissertation text layers were inspected in the
earlier P1/P2 work; PDF screenshot endpoints returned an error.
This manuscript's stronger constant upper bound is not asserted to be
historically novel until independent reviewers check the 2017 full text and
subsequent literature. It strengthens the bound actually displayed in the
2025 source. No external theorem is needed for the clipping argument.
