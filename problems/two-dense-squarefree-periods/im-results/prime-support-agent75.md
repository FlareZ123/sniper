# A prime-support obstruction for the greedy local-period conjecture

Agent75, 2026-12-07. Author-level theorem and finite certificates; independent reviews and external priority not yet established. No new original problem count.

## Theorem

Let M=2n-1 be positive odd, and let Q be the greedy largest squarefree 2-dense divisor of 2M, as in [MO 516491](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328) and the [prior partial answer](https://mathoverflow.net/questions/516491/conjecture-on-2-dense-squarefree-numbers-a380328/518464). Start Q=2 and include increasing prime divisors p of M while p<=2Q. Let b be the original minimum local period. If b differs from Q, then Q has at least **25 distinct odd prime factors**. In particular b=Q, and the proposed equality characterization b=2M iff 2M is squarefree and 2-dense, hold whenever Q has at most 24 distinct odd prime factors. The primes and exponents of M are otherwise unrestricted.

This result does not settle the original conjecture universally. It complements the earlier finite-support and density-one modulus results rather than replacing them.

## 1. Reduction to a least missing prime

Use the [dyadic-core reduction](dyadic-core-agent57.md): when 3 does not divide M, b=Q=2. Otherwise b=2u (u odd), all primes of u divide M, and f(t)=1 iff gcd(t,M)=1 depends only on t modulo u throughout 1<=t<=4u. Write g for this induced function on the units modulo u. Then g(1)=1, g(2x)=g(x), and g(xy)=g(x)g(y) for positive units x,y with xy<=4u. The preceding proof also establishes b<=Q, with Q a valid period.

Assume b<Q. Every odd prime of u is among the greedy factors of Q: any skipped prime of M is >2Q and cannot divide u<=Q/2. If every prime of Q divided b, its squarefreeness would give Q|b, contrary to b<Q. The first absent greedy prime is at most 2 times the preceding greedy product, which divides b. Hence there exists a prime dividing M but not u, at most 4u. Let p be the least such prime. Then g(p mod u)=0. Choose the smallest positive representative x of a dirty unit; its prime factors are units and at least one divides M, so x=p by minimality (and p itself has a representative <=u). Thus p<=u-1. In fact p<u/2: if p>u/2, the representative 2p-u is positive and less than p, yet dirty. Moreover p>=11. Indeed every doubling orbit of units has a least representative <=u/2 by the same argument. For a unit s<=8, each orbit representative r satisfies sr<=4u, giving g(sx)=g(s)g(x) for all units x by doubling invariance. Multiplication by s is bijective, so g(s)=0 would force g identically zero. This also proves 3|u when 3|M. Every odd prime of M encountered below at most 4u lies in Q, since skipped primes exceed 2Q>=4u.

We count distinct included primes (dividing u) and distinct omitted primes (dividing M but not u). These sets are disjoint.

## 2. Dirty lifts and collision determinants

A **form** (a,k) denotes the positive integer N=ap+ku in [1,4u]. Suppose gcd(a,u)=1 and g(ap mod u)=0; this is automatic for powers of two a, even if ap>4u, and also holds for any unit a with ap<=4u by complete multiplicativity of f. If p does not divide k, N is a dirty unit, not divisible by p. Thus N has a prime divisor r|M with r>p and r not dividing u. Such r is a greedy prime, as N<=4u. If the same prime r divides two forms (a,k),(a',k'), then r divides (ak'-a'k)u and hence divides their determinant. Distinct reduced rational slopes k/a have nonzero determinants.

Set alpha=p/u in (0,1/2). For each power of two a=2^j with j>=1 take the two odd k in the four consecutive integers satisfying 0<a alpha+k<=4. They give reduced slopes with denominator a. For a=1 take k=1,2,3. All these forms are dirty by doubling invariance.

**Large p, first case.** If p>=4099, take a=1,2,...,1024 restricted to powers of two, giving 3+2*10=23 forms. Here |k|<=516<p, and no selected k is zero. For any two slopes,
|ak'-a'k|=|a(k'+a' alpha)-a'(k+a alpha)|<4 max(a,a')<=4096<p.
No omitted prime can divide two forms. These 23 distinct primes, p, and 3|u yield at least 25.

**Large p, second case.** Let 149<=p<=4093. If alpha>4/37, u<37p/4<49999, contradicted by the existing [complete odd-core census](dyadic-core-agent57.md) (all odd u<=49999). Otherwise use powers of two through 32, giving 13 forms. Additionally consider the eleven odd primes a=3,5,7,11,13,17,19,23,29,31,37. If a divides u, count a as an included prime. If a is a unit, ap<=4u, and at least one of the four k with 0<a alpha+k<=4 is coprime to a. Select one such k; it is nonzero, |k|<=23<p, and its slope has denominator a. All these slopes have distinct denominators except distinct numerators for a fixed dyadic denominator. Their determinants are nonzero and of absolute value <148<p. Each selected form therefore requires its own omitted prime. The 13 dyadic forms, eleven contributions (one per odd prime a), and p again total 25, even if some of the eleven primes are included.

This argument covers all p>=149 without an upper bound on u.

## 3. Small p: exact bounded instances, then uniform lift certificates

The remaining possibilities are the 30 primes 11<=p<149. Assign each p an integer cutoff B as recorded in the accompanying [C++ exact replay](../sims/prime-support-agent75.cpp) and [Python rational-certificate replay](../sims/prime-support-agent75.py). The C++ replay examines every odd u with 2p<u<=B and p not dividing u, without assuming 3|u. For each such u it finds an odd r<p coprime to u, and some residue x in the doubling orbit of r with p|(x+ku) for k=0,1,2,3. Since r is a clean unit by minimality of p, the lift x+ku in [1,4u] is clean, contradiction. Enumerating all orbit elements is finite because doubling is a permutation of the units modulo odd u. All 19,390,345 instances passed, zero failures. This certificate excludes only least-dirty p, not arbitrary local periods, which is sufficient here.

Now suppose u>B. If v is a product of primes <p not dividing u, then v is a clean unit; if v<=B<u and v congruent to -ku modulo p for k=1,2,3, the clean lift v+ku is divisible by p, contradiction. In particular a prime r<p for which some r*2^j<=B has residue in {-u,-2u,-3u} mod p is forced to divide u. A power of two alone with such a residue rules out that residue u mod p completely. The Python replay computes these forced included-prime bounds for each nonzero residue u mod p and includes 3|u. For p=11,13,17,19,29,41 every residue is excluded using powers of two alone.

For p=31 there is a stronger finite included-prime certificate. If at most six distinct odd primes less than 31 divide u, extend that set (including 3) to a six-element subset S of the nine odd primes <31. The clean multipliers can use 2 and any prime <31 outside S. For each such S, the multiplicative shortest-path computation on residues modulo 31 constructs the least product reaching each reachable residue, by Dijkstra with positive integer products. For every nonzero residue U of u, at least one of -U,-2U,-3U is reached by a product <=4598<B. This rules out every such S. There are exactly 56 subsets times 30 residues=1680 tested cases. Hence at least seven included primes <31 are necessary.

To count additional omitted primes for all the other p, put K=floor(log2(B/p)). Take the fixed slopes (1,1),(1,2),(1,3) and (2^j,1),(2^j,3) for 1<=j<=K. Since 2^K p<=B<u, every form is in [1,4u]. All are dirty units, p does not divide their k, and their rational slopes are distinct. A prime r>p can cover only forms in one class of the residue k/a modulo r: the equation ap+ku=0 mod r determines this residue uniquely. If r divides none of the nonzero pairwise determinants, it covers at most one form.

The attached literal integer certificate provides a common positive denominator D, weights W_i in [0,D] on forms, and nonnegative penalties T_r for finitely many primes r>p. For every prime factor r>p of any determinant, group all slopes by k/a mod r and verify that each class has weight <=D+T_r (zero penalty if absent). For every other prime, this inequality follows from W_i<=D and nonnegative penalties. If m distinct omitted primes other than p cover the forms, their total available weight is at most mD+sum_r T_r, while their union must cover all weights. Consequently
m >= ceil((sum_i W_i - sum_r T_r)/D).
The verifier factors only nonzero integer determinants, checks the exact inequalities, and checks that this lower bound plus the included-prime bound plus one for p is >=25 for every remaining prime. No floating-point optimization is involved in replay.

| p | B | extra omitted primes | included primes |
|---|---:|---:|---:|
| 23 | 6029312 | 18 | 6 |
| 31 | 1048576 | 18 | 7 |
| 37 | 1048576 | 17 | 8 |
| 43 | 1048576 | 17 | 10 |
| 47 | 1048576 | 18 | 9 |
| 53 | 1048576 | 18 | 8 |
| 59 | 1048576 | 18 | 6 |
| 61 | 1048576 | 19 | 5 |
| 67 | 1048576 | 19 | 9 |
| 71 | 1048576 | 19 | 10 |
| 73 | 1048576 | 19 | 5 |
| 79 | 1048576 | 19 | 7 |
| 83 | 1048576 | 19 | 7 |
| 89 | 2097152 | 20 | 4 |
| 97 | 1048576 | 19 | 7 |
| 101 | 1048576 | 19 | 6 |
| 103 | 1048576 | 19 | 7 |
| 107 | 1048576 | 19 | 6 |
| 109 | 1048576 | 19 | 5 |
| 113 | 1048576 | 19 | 6 |
| 127 | 4194304 | 22 | 2 |
| 131 | 1048576 | 20 | 5 |
| 137 | 1048576 | 20 | 4 |
| 139 | 1048576 | 20 | 5 |

This completes the proof.

## Reproduction and limitations

Run from the dossier's sims directory:
    g++ -O3 -std=c++17 prime-support-agent75.cpp -o /tmp/support75
    /tmp/support75
    python3 prime-support-agent75.py

The second script checks the literal rational certificates, the finite residue arguments and all prime cases. The first checks the bounded modulus exceptions; each output row reports exact cases and failures and the program exits nonzero if any case is not certified. Local runs of the corresponding arithmetic loops returned PASS for all 19,390,345 modulus-prime pairs and all rational inequalities. For the large-prime/small-modulus branch use the already published A57 exact checker, not a new unbounded assumption. The present theorem is an author-level partial result, not a solution of all MO 516491. Seek independent review of the counting argument and the finite replay; novelty relative to external literature is not yet certified.
