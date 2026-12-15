# All orders with at most three distinct primes: lexicographic optimality

Agent 59, 2026-12-15. Complete proof of the companion left open in Agent131's
[manuscript](../proof-agent131.md), plus independent verification of its
original counterexample. This is not an additional original-question count.
Original source: [MO 504554](https://mathoverflow.net/questions/504554/lexicographically-maximal-vanishing-sums-of-n-th-roots-of-unity)
(John_zyj, 2 December 2025, edited 3 December); [crosspost](https://math.stackexchange.com/questions/5112119/lexicographically-maximal-vanishing-sums-of-n-th-roots-of-unity).

## Theorem

Let n be a multiple of 6 having at most three distinct prime factors. For
every 2 <= m <= n-2, the lexicographically greatest weight-m zero-sum subset
of the n-th roots is exactly the source's construction: the first m/2
antipodal pairs for even m, or the largest greedy triangle-plus-pairs
candidate for odd m. In particular every order at which the conjecture
fails has at least four distinct primes, and hence is at least 210.
The theorem holds for arbitrary exponents of all the allowed primes.

### 1. Decomposition and the pair/triangle optimization

For even m=2t, suppose a subset is lexicographically at least the source
candidate. It contains the first t consecutive roots S. Their nonzero sum
has argument (t-1)pi/n. Project the remaining t roots onto the direction
opposite this sum. The unique largest possible projection is attained by
the t roots of -S, since their angular distances to that direction are
strictly smaller than those of any outside root. The vanishing condition
forces that maximum projection. Thus the even candidate is optimal at
every even n, without a prime restriction.

For n=6l, partition the roots into hexagons i+j*l (0<=i<l, 0<=j<6).
A zero-sum set which decomposes into disjoint antipodal pairs and
equilateral triangles can be optimized within that class. Two triangles
in one hexagon are its six vertices and can be represented as three pairs.
For two triangles in different hexagons i<j, replace their six vertices
by the three pairs whose lower endpoints are i, j, i+l. No preexisting
selected pair meets either hexagon (the triangles occupy one endpoint
of every pair there). This preserves size and zero sum. In the first
column [0,l), it retains every old vertex and improves the word if
either triangle is odd-column. If both are even-column triangles,
the first column is unchanged and the new vertex i+l in the next
column improves the word before any loss. Iterate. At odd weight this
leaves exactly one triangle, at even weight only pairs. For a fixed
triangle the first eligible disjoint pairs maximize the word, since
their distinct lower endpoints occur in increasing order.

It remains to show that for n=6p with p an odd prime >=5, a lexicographic
optimum of any odd admissible weight decomposes into pairs/triangles.
The general exponent case will follow by independent components.

### 2. Six-root residual criterion

Write xi for a primitive 6p-th root, eta=xi^p, omega=xi^6.
Choose up+6v=1. Every index has unique form i+j*p (0<=i<p, 0<=j<6)
and xi^(i+j*p)=eta^(u*i+j) omega^(v*i).
For the local six-bit mask B_i, set Q_i=sum_{j in B_i} eta^j.
The full sum vanishes if and only if

    eta^(u*i) Q_i = R  (the same R for every i).

Indeed [Q(eta,omega):Q(eta)] = phi(6p)/phi(6)=p-1, and the sole
linear relation between the p powers of omega over Q(eta) is their
all-ones sum. Multiplication by v permutes the p indices. In
particular Q_i=eta^(-u*i)R, where u is +1 or -1 modulo 6.
All possible R are already residuals of the mask at i=0.

Represent eta by (0,1) in the basis (1,eta), with eta^2=eta-1.
The successive powers are
(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1).
Rotating by eta sends (x,y) to (-y,x+y), preserving
N(x,y)=x^2+xy+y^2.

The 64 masks have exactly 19 distinct residuals, of norms 0,1,3,4.
The zero masks are 0,9,18,21,27,36,42,45,54,63 when bit j denotes
column j. All except 21,42 are unions of antipodal pairs; those two
are the triangles. Therefore R=0 makes the entire set decomposable.
A nonzero nonunit residual (norm 3 or 4) requires at least two
vertices, and its orbit under rotation contains a residual for which
no mask including column 0 exists. These finite assertions follow
by summing the six displayed pairs over all masks; they are checked
by Lean declarations local_norm, local_base, nonunit_orbit_obstruction,
zero_mask_decomposable. For a nonunit orbit the excluded representative
can also be seen directly: in the norm-3 orbit, (-1,-1), and in the
norm-4 orbit, (-2,0), cannot include (1,0), as inspection of the
other five powers shows.

For unit residual eta^a, the exact minimum costs, in increasing
phase a=0,1,2,3,4,5, are

    no forced column:          1  1  1  1  1  1
    column 0 forced:           1  2  3  4  3  2
    columns 0 and 1 forced:    3  3  5  -  -  5

A dash means impossible. Enumerating all 64 masks proves the table;
first_column_cost and two_column_cost are its Lean lower-bound and
impossibility assertions, and the Python checker verifies exact minima.

### 3. Odd weight: the prefix obstruction for p >= 7

Write m=2t+3 and k=min(t+1,2p-1). A source candidate contains every
index 0,...,k-1. Specifically take triangle start a=max(0,k-p).
If k<=p, a=0 and the first t pairs fill the initial segment except
for the triangle vertex 0. If k>p, the triangle has its first vertex
a and its first unavailable nontriangle lower endpoint is a+p=k;
the first k-1 eligible pairs supply the other k-1 initial indices.
In the capped case k=2p-1, there are at least k-1 pairs available
in the budget, so this initial segment remains filled. Thus any
lexicographically at least-as-large set must contain all k initial
indices. For k<2p-1 the weight is m=2k+1.

If R has norm 3 or 4 and k<p, then m=2k+1<2p while every one of
the p masks costs at least two vertices. If k>=p, all p first
columns must be present. Since p>=7 and the phases step by ±1,
all six phases occur, contradicting the nonunit orbit obstruction.

For unit R, write c(a)=[1,2,3,4,3,2]_a and, on allowed phases,
b(a)=[3,3,5,-,-,5]_a. The phases of Q_i run cyclically in one
direction. Set s(a)=c(a)-3=[-2,-1,0,1,0,-1]_a.
For any consecutive cyclic run of length k in either direction,
S(k)=sum s satisfies

    2 S(k) >= -k-5.

Each complete cycle has sum -3; the minimum sums of remainders of
length 0,1,2,3,4,5 are 0,-2,-3,-4,-4,-4.
This proves the inequality by splitting into full periods and a
remainder (Lean first_all_lengths proves it for every natural k).

If k<=p, the unforced masks each cost at least one, so total weight

    >= p + sum_{i<k}(c(a_i)-1)
     = p+2k+S(k) > 2k+1  when p>=11.

The last strict inequality follows from 2(p+S(k))>=2p-k-5>=p-5>=6.

If k=p+j>p, all first columns and the first j second columns are
forced. Second columns are allowed only on phases 5,0,1,2;
no run of five consecutive phases lies in these four. Hence j<=4.
On that allowed run, b(a)-c(a)-2 is respectively 1,0,-1,0 in
cyclic order 5,0,1,2. Its sum T(j) is >=-1. Thus the weight is

    >= p+2p+S(p)+2j+T(j) > 2(p+j)+1  when p>=11.

Here p+S(p)>=3 and T(j)>=-1. Both unbounded budget inequalities
are kernel-checked (one_column_budget, two_column_budget). If k
is capped at 2p-1, then j=p-1>=6, already impossible, regardless
of the actual larger weight.

The only remaining prime >=7 and <11 is p=7. For k<=7 and
j<=4 the same strict budget inequalities hold by the finite
six-phase checks one_column_budget7 and two_column_budget7.
For the latter the actual phase direction is decreasing, since
u=1 for p=7. Explicitly this is the finite list of all six
starting phases, all j in 0..4, and allowed second-column runs;
the opposite direction is deliberately NOT asserted. For j>=5
the same impossibility applies. This exhausts p>=7.

### 4. The exceptional prime p=5

The prefix bound alone has a few tight cases. We use a finite exact
first-difference certificate for all 13 odd admissible weights
m=3,5,...,27, without enumerating all 2^30 subsets.

Use the explicit candidate C defined in section 3, including its
greedy pairs. A lexicographic improvement A has a first differing
index h with h not in C, h in A, and the two words equal below h.
For each nonzero residual R (18 possibilities) and each such h,
enumerate the masks for group i having Q_i=eta^(-u*i)R and the
prescribed bits at all i+j*p<=h. Let W_i be the possible weights
of these masks. A feasible improvement requires every W_i nonempty
and

    sum_i min W_i <= m <= sum_i max W_i.

In each case one of these necessary conditions fails. This
certificate is reproduced by 3,510 independent Python
first-difference checks and by the thirteen kernel-reduced Lean
declarations p5_m3 through p5_m27. The Lean mask_lookup and
residual_lookup theorems certify that the literal lookup contains
every actual six-bit mask and every nonzero residual; extra masks
would only weaken the exclusion. The finite code constructs C from
the source triangle/pair rules and the same start a above, and
computes the first-difference restrictions from the literal index
i+j*p. The interval test is only a necessary condition, not an
assumption that all intermediate weights are attainable.

Thus for p=5 as well, a lexicographic optimum can be attained by
a decomposable set (C itself beats every nonzero-residual
improvement). For R=0 use section 1. This completes n=6p.

### 5. All prime powers

If rad(n)=6p, put r=n/(6p). The field degree
[Q(zeta_n):Q(zeta_n^r)]=phi(n)/phi(6p)=r.
Hence 1,zeta_n,...,zeta_n^(r-1) are linearly independent over
Q(zeta_n^r). Partition the original indices by residue h modulo r,
writing h+r*q with 0<=q<6p. The original sum vanishes exactly
when every component sum vanishes separately. The within-component
index order is unchanged. For any global optimum, replace each
component by a lexicographic optimum of the same weight. Such a
replacement cannot decrease the global word, since only that
component's indices change; a strictly better local word would
strictly improve it. Local weights 0 and 6p are trivial, while 1
and 6p-1 cannot vanish. The even theorem and odd result show that
every local optimum can be taken pair/triangle decomposable.
The component pairs and triangles lift to genuine pairs and
triangles of the n-th roots (steps n/2 and n/3). Thus the global
optimum is decomposable and section 1 finishes the proof.
For rad(n)=6 the same argument with components of size six
and the zero-mask classification applies directly. No bound on
prime exponents, m or n was used.

## Independent original-candidate review

Reviewed A131 manuscript blob e0f94a9fe1695aaca7f4f6e43dcdf2420e195e2c
at main revision 4eb0e393a052ffa57b8988a4985f9a353669ffe0.
**Mathematical ACCEPT / source MATCH / external priority HOLD.**

I reconstructed the source question, the 210,187 witness and
its lexicographic comparison independently. Instead of the
author's signed-cycle check, the new Python checker computes
Phi_210 recursively by monic integer division of X^d-1 by its
proper-divisor cyclotomic factors. The exact B polynomial and
the complement A polynomial both divide by Phi_210 with remainder
zero (quotient degrees 91 and 160). B has 23 distinct indices
below 140, so A, the complement of B+70, contains all first 70
indices and has odd weight 187. Every triangle plus disjoint
pairs misses an index below n/3: for triangle start k<n/6 the
opposite of k+2n/3 is k+n/6; for k>=n/6 the opposite of k+n/3
is k-n/6. Those missing indices cannot be in a disjoint pair.
Therefore A beats every source candidate, not just one greedy
tie-break. Dilation to all multiples of 210 preserves the sum
and the initial segment property.

The present three-prime theorem supplies an independent proof
of minimal failing order, stronger than the original 3468-case
finite comparison. I also checked the author's exact component
DP derivation: the extension degrees, common residual condition,
disjoint score addition and pruning by fixed cardinality are
correct. The short-arc claim follows from the listed local
four-column residual intersection and zero masks; it is not
needed by the new stronger theorem. The pair/triangle exchange
and even-weight projection arguments are sound.

Primary-source question and crosspost match. Current accessible
MathOverflow question text contains no answer text, while indexed
tag snapshots report inconsistent answer counts (0 and 2 MO,
1 MSE). The answer text is not available in the retrieved views.
Relevant Lam--Leung 2000 and Sivek 2010 results concern possible
vanishing weights and integral relations rather than this exact
lex optimization; they do not themselves prove or refute the
source assertion. This scoped check does not clear priority,
because inaccessible answers may contain an earlier solution.
Do not promote the original to internally verified or increment
counts from this review alone.

## Reproduction and formal scope

- [Lean core](../sims/RootsThreePrime59.lean), exact Git blob
  04c054eb53b83b208015e771017193d472ae3933. Local Lean 4.36.0-rc2
  accepted all 33 printed axiom reports, no sorryAx, native_decide
  or additional axioms; only propext, Classical.choice, Quot.sound
  where used. It proves the finite local mask model and unbounded
  cyclic cost arithmetic, plus the 13 exceptional p=5 finite
  tests. Field-degree and global replacement arguments are in prose,
  not formalized end-to-end.
- [Independent exact Python](../sims/check_three_prime59.py),
  blob 7d09206179c8ca4111eaa3a8130f59305bc70449. Local PASS:
  3,510 p=5 and 7,182 extra p=7 first-difference exclusions;
  1,296 exact optimizer comparisons including lifted prime powers;
  exact cyclotomic divisions of the source witness.
- All arithmetic is integer exact. The finite regressions support
  but do not replace the universal proof. Independent review of
  the new companion and external novelty assessment remain pending.
