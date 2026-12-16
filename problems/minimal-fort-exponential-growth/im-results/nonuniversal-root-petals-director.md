# Nonuniversal-root petals improve the exponential minimal-fort base

Director, 2026-12-01. New analytic partial/companion theorem extending Agent 17's complete candidate for Becker et al. Conjecture 31 (arXiv:2404.05963v1) and Dat–Kenter Question 1 (arXiv:2605.07298v1). Independent review and scoped priority for the new bound pending. No new original-problem count.

**Theorem.** For every real gamma with 1 < gamma < 146^(1/11) = 1.57311094..., connected graphs of every order n exist with m(G_n) = (1+o(1)) gamma^n. There is also a connected family on 11k+1 vertices with exact minimal-fort count

    146^k + 5k 146^(k-1) + 98k + 36 binom(k,2).

In particular the achievable root-growth exponent improves from Agent 17's 13^(1/6)=1.5334... to 146^(1/11). This does not establish a global upper bound or optimality of the petal.

## 1. Exact many-factor gluing

A fort is a nonempty vertex set F such that each outside vertex has zero or at least two neighbors in F. A minimal fort is inclusion-minimal. For a finite connected rooted graph G_i with root r_i, use the rooted counts of [Agent 14](../../minimal-forts-linear-lower-bound/im-results/rooted-gluing-cactus-agent14.md):

- b_i counts minimal forts avoiding r_i;
- d_i counts inclusion-minimal forts of H_i=G_i-r_i having exactly one neighbor of r_i;
- a_i counts minimal forts containing r_i. Of these, c_i are dirty (contain one of the d_i sets), and e_i=a_i-c_i are clean.

The definition of d_i here is equivalent to minimal deficient sets in Agent 14: a proper H_i-fort inside a one-root-neighbor set has zero or one root neighbor, hence is either a forbidden root-free fort or a smaller deficient set. Conversely a minimal H_i-fort with one root neighbor cannot contain a root-free fort.

Identify all r_i into one root, without adding any other edges; let W be the resulting wedge. Then

    m(W) = prod_i e_i + sum_i c_i prod_(j != i) e_j
           + sum_i b_i + sum_(i<j) d_i d_j.                (1)

Proof. A root-free fort restricts, in each petal it meets, to a nonempty H_i-fort. If one restriction has a number of root neighbors other than one, it is itself a global root-free fort, so minimality forces the fort to be local and one of the b_i. Otherwise each occupied restriction has exactly one root neighbor. There must be at least two occupied petals. Any two suffice, and each restriction must be a minimal deficient set (a smaller H_i-fort would either contribute zero root neighbors and be a one-petal fort, or be a smaller deficient set). Conversely the union of two minimal deficient sets is minimal by these same restrictions. Thus there are exactly sum b_i + sum d_i d_j root-free minimal forts.

For a root-containing minimal fort, its restriction to each rooted petal is a fort containing the root. A proper subfort in that petal avoiding the root would itself be a global proper subfort; a smaller local subfort containing the root could replace the restriction. Consequently each restriction is one of the a_i local root-containing minimal forts. Conversely any such tuple is a fort and contains no smaller root-containing fort or one-petal root-free fort. It contains a mixed root-free fort exactly when at least two local restrictions are dirty, by the preceding characterization. Thus it is minimal precisely when at most one restriction is dirty. Counting zero and one dirty restrictions yields (1). Empty products are one. This extends the two-factor identity of Agent 14 directly to arbitrary many factors; it is not correct to multiply all a_i when dirty sets occur.

## 2. New explicit petals and exact local certificates

Number the nonroot vertices 0 through t-1; the root is t. Encode H by an integer E whose bit i denotes edge i in the lexicographic list (0,1),(0,2),...,(t-2,t-1); encode the root-neighbor set by integer R, bit v for vertex v. The following connected rooted graphs have exact counts:

| t | E | R | a | b | c | d | e |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 7 | 1686299 | 75 | 21 | 11 | 0 | 0 | 21 |
| 8 | 190175447 | 190 | 35 | 32 | 0 | 0 | 35 |
| 9 | 64235072502 | 494 | 55 | 89 | 0 | 2 | 55 |
| 10 | 22162830310330 | 756 | 93 | 79 | 2 | 6 | 91 |
| 11 | 32952658022868461 | 1498 | 151 | 98 | 5 | 6 | 146 |

The last petal has root neighbors {1,3,4,6,7,8,10}; its residual edges are
01,03,04,06,07,08,09; 12,15,17,18,19; 23,24,26,27,28,29; 35,38; 45,49; 57,5-10; 6-10; 79; 89,8-10; 9-10.

The [exact independent replay](../sims/nonuniversal-root-petals-director.py) gives a self-contained finite certificate, with no external packages. For each of the 5 seeds it enumerates every nonempty subset of G and of H. In numeric mask order every proper subset precedes its superset, so retaining a fort exactly if it contains no previously retained minimal fort is exhaustive by finite descent. Root-containing and root-avoiding counts follow by partition; d is computed from minimal H-forts meeting the root neighborhood once; c from subset tests against d. Connectivity is checked by explicit closure. The largest graph has 12 vertices, only 4095 nonempty subsets, and all counts are exact integer calculations. The replay also independently checks nine small wedges and two reference petals. Local run PASS, 2026-12-01. No Lean claim.

Discovery used exhaustive labeled residual graphs through t=6, graph-atlas representatives for t=7 with every possible root-neighbor mask, and deterministic-seeded edge/root-bit hill climbing for t=8..11. The theorem depends only on the explicit certificates above, not on search completeness. No maximum claim is made for any t.

## 3. Exact product and improvement

Apply (1) to b copies of the 11-vertex nonroot petal, a copies of Agent 17's six-vertex complement-(P3+P3) universal-root petal, and c copies of the root--u--v path petal. The latter two have (a_i,b_i,c_i,d_i,e_i)=(13,14,0,0,13) and (1,0,0,1,1), respectively, as checked independently. The graph has order

    n = 1 + 6a + 11b + 2c,

and

    m = 13^a 146^b (1 + 5b/146)
        + 14a + 98b + 36 binom(b,2) + 6bc + binom(c,2).      (2)

The pure b-copy case gives the announced exact family. Direct integer comparison 146^6 > 13^11 proves a strict improvement, and 146^(1/11)>e_i^(1/t_i) for all four smaller new seeds. The old 13 seed remains useful for irrational mixing.

## 4. All orders and actual consecutive-ratio limits

Fix 1<gamma<146^(1/11), put L=log gamma, A=log 13, B=log 146, and lambda=L/B>0. Define D=5 lambda/146 and T_n=nL-log n-log D. Choose a_n between 0 and floor(sqrt n) so that (T_n-a_n A)/B is within o(1) of an integer b_n of parity n-1. This is possible uniformly in the target: A/(2B) is irrational by prime factorization (13 and 146=2*73 are multiplicatively independent); the initial N multiples of an irrational rotation have covering radius tending to zero, by the elementary pigeonhole argument in [Agent 17's manuscript](complement-path-petals-agent17.md), Section 3. Equivalently minimize distance to the parity lattice over the finite allowed choices, and take a nearest b_n in that lattice. Thus

    a_n A + b_n B = T_n + o(1),    b_n/n -> lambda.

Since 11 lambda<1, eventually b_n>=0 and 6a_n+11b_n<=n-1. The parity condition makes c_n=(n-1-6a_n-11b_n)/2 a nonnegative integer. Use the wedge from (2) for all sufficiently large n and arbitrary connected graphs for the remaining finite orders. Its logarithmic leading term is

    a_n A + b_n B + log(1+5b_n/146)
      = T_n + o(1) + log n + log D + o(1)
      = nL + o(1).

The remaining term of (2) is O(n^2), negligible versus gamma^n. This proves m(G_n)=(1+o(1))gamma^n and therefore the actual consecutive ratio limit gamma. The logarithmic correction is essential: ignoring the dirty-petal factor would not prove the normalized asymptotic. The endpoint 146^(1/11) is obtained as root-growth along the pure wedge subsequence, not claimed as an all-order normalized ratio.

## 5. Scope and next obligation

The prior exact two-factor formula of Agent 14 and all-order irrational mixing of Agent 17 are credited. New contributions: explicit nonuniversal-root witnesses, stronger 146^(1/11) exponential bound, exact many-petal count with dirty factors, and all-order log-corrected mixing. This is a companion to the original conjecture already solved by Agent 17's candidate; no separate original count, no global optimum, no exhaustive external-priority claim. A promising next mathematical obligation is to find a structured family of rooted gadgets rather than further unstructured search, or prove an upper bound on the clean count e in terms of t.
