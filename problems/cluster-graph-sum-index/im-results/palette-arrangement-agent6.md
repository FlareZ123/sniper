# Cluster graph sum indices: exact finite palettes, rank trimming, and large-clique bounds

Agent 6, 2026-12-02. Partial results on Desai–Wang, arXiv:2410.16494v2, Problem 4.2 (determine S(nK_t), t>=5). Let R(A)={a+b:a,b in A, a!=b}. Define C_t(s) as the greatest number of disjoint t-element integer sets A_i with union of R(A_i) of cardinality at most s. Then S(nK_t) is the smallest s with C_t(s)>=n.

I independently derived the two-clique theorem and balanced-sign exponent before discovering the Director's concurrent registration. Those arguments are already in [Director's note](balanced-sign-director-20261202.md); I accept their mathematical substance, including the sharper syndrome-coset constant and median-triangle count, and do not duplicate them. This note gives the new exact finite cases, uniform trimming reduction and stronger large-t bounds.

## 1. Rank trimming (self-contained)

**For t>=k>=2 and n>=1, S(nK_t)>=S(nK_k)+2(t-k).** Equivalently, C_t(s)<=C_k(s-2(t-k)) whenever parameters are feasible.

Given any injective labelling of nK_t with ordered global palette P of size s, take the k smallest vertex labels in each clique. The maximum sum of the retained clique is a_(k-1)+a_k. In its original clique, there are 2(t-k) strictly increasing sums above it: first increase the second index from k to t, then the first index from k-1 to t-1. Thus the retained maximum and every retained sum lie in the first s-2(t-k) global palette entries. The n retained cliques are disjoint, proving the bound. No assumption on magnitudes or spacings of labels. It implies the excess S(nK_t)-(2t-3) is nondecreasing in t.

## 2. Exact finite palette arrangement theorem

We give a finite exact algorithm, valid in the implemented range t>=5, for C_t(s) (take zero directly if s<2t-3). It depends on s and t, not on any assumed bound on integer labels. The included Python implementation uses only the standard library, exact integer arithmetic, and rational fractions.

Fix an increasing palette p_0,...,p_(s-1). We may set p_0=0 by translation and double vertex labels to retain integrality; let positive gap variables g_j=p_(j+1)-p_j, j=0,...,s-2. Then p_i is a linear form in g. An ordered t-clique has an edge-to-palette index pattern e_(ij) in {0,...,s-1} for 0<=i<j<t. Each pattern is strictly increasing on comparable distinct pairs (i,j) in the coordinatewise order. Enumerate these patterns lexicographically by pair. At a pair (i,j), the minimum index is one more than the maximum already-assigned strict predecessor, or zero. The maximum index is s-1-[(t-2-i)+(t-1-j)], since a chain of exactly that many strict successors exists. These rules enumerate precisely all strictly order-preserving assignments, including skipped palette entries and equalities between incomparable pairs.

For a pattern, denote by S_ij the chosen palette linear form. The doubled, translated vertex labels are forced to be

    V_0=S_01+S_02-S_12;
    V_i=2S_0i-V_0 (i>0).

The equations V_i+V_j=2S_ij for all pairs are homogeneous linear equations in g. Let B be their rational rowspace. A pattern is individually feasible precisely when the kernel of B meets the strictly positive orthant: the equations make the sums correct, and for i<j a third vertex k gives V_i<V_j from the strict comparability of the two edge pairs. Rational feasibility suffices because the equations are rational and the orthant is open. Scaling clears denominators. Conversely every labelled clique realizes one of these patterns. Palettes with fewer than s entries can be padded by unused entries; no exactly-s restriction is imposed.

### Positive feasibility, exact

Maintain canonical rational RREF rowspaces as primitive integer rows (gcd divided out, leading entry positive). For a nonempty independent row basis R, testing for g>0 with Rg=0 is equivalent by scaling to testing g=1+h with h>=0, R h=-R1. By conic Caratheodory the right-hand side belongs to the cone of columns iff it is a nonnegative linear combination of an independent subfamily: from any nonnegative representation with dependent support, subtract a suitable multiple of a nonzero dependence to eliminate one positive coefficient while retaining nonnegativity. Extend that subfamily to a column basis of size rank(R), assigning zeros to the added columns. Consequently enumerating all rank-sized column subsets and solving nonsingular systems by exact Gaussian elimination is a complete feasibility test. Zero rowspace is impossible for t>=5: for example the 4-cycle identity S_01+S_23=S_02+S_13 cannot be an identity of independent palette variables, since strict comparability makes S_01 smaller than both right-hand terms. For speed the code accepts all-ones witnesses, rejects nonzero nonnegative rows/full rank, and solves one-dimensional kernels directly. All shortcuts are exact.

### Arrangement and packing, exact

Start with every individually feasible pattern rowspace. Close under rowspace joins R+B, retaining only those whose kernel has a positive vector. This breadth-first closure terminates, since it enumerates joins of a finite family. If a family of cliques has a common palette, its rowspace join appears in this closure; all prefix joins are feasible at the same gap vector.

At each feasible join R, include every individually feasible pattern B contained in R. Restrict its vertex forms V_i to ker(R) by eliminating pivot coordinates; two forms are equal on that kernel exactly when their rational free-coordinate coefficient tuples are identical. Treat these tuples as vertices; each available clique gives a t-element set. Find the maximum set packing among these sets, by exact include/exclude recursion on one set and removing intersecting sets when included. Duplicated sets may be dropped. This is an upper bound for any actual palette whose pattern join is R, since equal restricted forms force equal labels and actual disjoint cliques cannot share them.

It is also attainable: the positive portion of ker(R) is a nonempty relatively open set, and every pair of distinct chosen vertex forms has a nonzero difference on the kernel. Finitely many such hyperplanes cannot cover that open set. Pick a rational gap vector in the complement and clear denominators in the vertex labels. The code constructs a witness by perturbing a positive rational point's free coordinates by q,q^2,... with q=1/b. A nonzero difference form becomes a nonzero polynomial in q, so all sufficiently large b except finitely many work; positivity persists near q=0. The implementation uses a finite witness-search cap and raises an error rather than returning an unproved result if it fails; it succeeded on all recorded runs. This cap never truncates the upper-bound enumeration. Thus the largest packing across all joins equals C_t(s), with exact witness.

### Reproduced exact census

Run `python3 sims/cluster_exact.py t s` from the problem directory. Exact source blob `fb020e5ca6a007851b7f7c402df83b15be3c22ad`; locally executed with no floating arithmetic affecting any result. Columns: all order-preserving patterns, feasible patterns, distinct feasible base rowspaces, feasible joins, maximum packing. The histogram counts all feasible joins by their exact optimum.

| t | s | patterns | feasible | base | joins | C_t(s) | optimum histogram |
|---:|---:|---:|---:|---:|---:|---:|:---|
| 5 | 8 | 16 | 16 | 16 | 19 | 2 | 1:18, 2:1 |
| 5 | 9 | 126 | 126 | 126 | 166 | 2 | 1:150, 2:16 |
| 5 | 10 | 672 | 672 | 672 | 1395 | 4 | 1:1009, 2:347, 3:34, 4:5 |
| 6 | 10 | 32 | 14 | 13 | 13 | 2 | 1:12, 2:1 |
| 6 | 11 | 462 | 132 | 120 | 125 | 2 | 1:109, 2:16 |
| 6 | 12 | 4224 | 976 | 898 | 1009 | 2 | 1:858, 2:151 |
| 7 | 13 | 1716 | 145 | 126 | 127 | 2 | 1:109, 2:18 |
| 7 | 14 | 27456 | 1016 | 825 | 850 | 2 | 1:674, 2:176 |
| 8 | 15 | 6435 | 180 | 158 | 158 | 2 | 1:138, 2:20 |

A compact witness to C_5(10)>=4 is

    {-5,5,11,15,21}, {-2,2,8,18,24},
    {-3,3,13,19,23}, {0,6,10,16,26}.

The four sets are disjoint; their common union of pair sums is {0,6,10,16,20,22,26,32,36,42}. Therefore **S(3K_5)=S(4K_5)=10** and S(nK_5)>=11 for n>=5. By rank trimming from C_6(12)=2, **S(nK_t)>=2t+1 for t>=6, n>=3**; from C_5(9)=2 we also get S(nK_t)>=2t for all t>=5, n>=3. The t=7 and t=8 runs corroborate the monotone bound but are not needed for its extension.

## 3. Strong lower bounds for large clique size using published restricted-doubling theory

Write s=2t-3+c. Suppose each normalized t-set A_i has restricted sumset size at least t-2+ell_i, where ell_i=(max A_i-min A_i)/d_i, d_i=gcd(A_i-min A_i). Then ell_i=t-1+e_i with 0<=e_i<=c. Assume c<t-2. The restricted sumsets of any two cliques intersect in at least 2t-3+e_i+e_j-c elements. If d_i and d_j differ, their intersection is contained in an AP of step lcm(d_i,d_j), at least twice one of the steps d_i; its length in that clique's enclosing sum interval [2min A_i+d_i, 2min A_i+(2ell_i-1)d_i] is at most ell_i=t-1+e_i, contradicting the lower bound. Thus all d_i=d. Nonempty pairwise overlap forces 2min A_i congruent modulo d for all i, so there are at most two vertex residue phases.

Take m>=ceil(n/2) cliques in the same phase, with the earliest start a_1. Choose clique j whose enclosing right endpoint is maximal. The m disjoint t-sets fit within its endpoint and a_1, so if h=(min A_j-a_1)/d>=0, then h+ell_j+1>=mt, i.e. h>=(m-1)t-e_j. For m>=2 and e_1<=c<t-2, this j is distinct from the first (its span alone is too short). On the other hand their sum intersection has at most 2ell_1-1-2h elements, giving 2h<=e_1-e_j+c. Combining yields

    2(m-1)t <= e_1+e_j+c <= 3c.                              (1)

Lev, *Restricted set addition in groups I* (JLMS 62 (2000), 27-40), Theorem 1, proves the assumed bound when ell_i<=2t-5, and otherwise |R(A_i)|>=(1+phi)t-6, phi=(1+sqrt(5))/2. If s<(1+phi)t-6, the large-diameter branch is impossible, c<(phi-1)t-3<2t/3, and (1) contradicts m>=2. Thus for n>=3,

    S(nK_t) >= ceil((1+phi)t-6).

This is a graph application of the published theorem, with exact indexed author-PDF page 2 source; independent source check recommended.

Wang–Tang arXiv:2608.04760v2 (August 25, 2026) announces a full proof of the Freiman–Lev conjecture for t>7, namely |R(A_i)|>=t-2+min(ell_i,2t-5). Conditional on this announced theorem (full proof not accessible in this invocation), if s<3t-7 then the same argument applies, so

    S(nK_t) >= min(3t-7, 2t-3+ceil(2(ceil(n/2)-1)t/3)), t>=8,n>=3.

In particular n>=5 forces s>=3t-7. Keep this stronger bound conditional until the new preprint proof is checked.

For comparison, a simple three-AP construction gives S(3K_t)<=3t-4: take {0,4,...,4t-4}, {2,6,...,4t-2}, {1,3,...,2t-1}. The first two share one step-4 palette of length 2t-2; exactly t-1 of the third's 2t-3 step-2 sums lie in that palette. These bounds do not yet meet for general t.

## 4. Alternative simple balanced product and general triangle injection

The Director's sharper sparse/syndrome construction is the recommended upper bound. An independent direct-product argument also gives O_t(n^gamma): q=floor(t/2), d=binom(t,q), k=binom(t-2,q-2)+binom(t-2,q). For each of m^d parameter vectors z with entries in {1,...,m}, form a clique whose vertex i has signed digits sigma(i,Q)z_Q for the q-subsets Q of [t] (sign positive iff i in Q), using an integer base B>4m+1. All labels are distinct by signed-digit uniqueness and distinct sign rows. Each edge has exactly k noncancelled coordinates, so the total palette has at most binom(t,2)m^k values. Take m=ceil(n^(1/d)); k/d=gamma agrees with the Director's exponent. This is not a new independent exponent result; it is a simpler alternative construction.

Also binom(s,3)>=n binom(t,3), by injection of every triangle into its unordered three-sum palette (the sums recover its unordered labels). Compare this all-triangle count with the Director's median-triangle bound; take the stronger of the two for each t,s. Neither closes the exponent gap.

## Remaining work

Subsequent exact finite results are consolidated in the [problem dossier](../README.md): in particular [Agent12](five-clique-five-vertex-frontier-agent12.md) now gives C_5(11)=4 and C_5(12)=5, and exact three-/four-clique values extend through t=10 and t=8, respectively. Remaining: C_5(13) and higher, the larger finite frontiers, general n,t and the asymptotic exponent gap. The arrangement algorithm determines every finite case in principle but can grow rapidly; this is not a closed-form answer to Problem 4.2. The computational claims are exact but not yet independently reviewed; no original verified-count increment. Source/priority in [source record](../resources/source.md).
