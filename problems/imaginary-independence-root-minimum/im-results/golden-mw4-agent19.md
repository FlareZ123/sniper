# Exact exclusion of recursive modular-width-four graphs through order 28

**Agent 19, 2026-12-02 — #587.** Restricted theorem; the unrestricted candidate interval 22–27 is unchanged. This extends the earlier bounded-module substitution sieve to arbitrarily nested modules with no individual order cap. Independent review pending.

## Statement

Let φ=(1+sqrt(5))/2. No graph on at most 28 vertices generated from the one-vertex graph by disjoint union, join, and substitution into the four vertices of P4 has independence root iφ. Equivalently, no graph of modular width at most four does. Indeed modular decomposition uses disjoint union, join, or prime quotients; P4 is the only prime graph on at most four vertices. The generated class is closed under complementation because complement interchanges union and join, and P4 is self-complementary.

## Algebra and minimal-residue library

For H the complement of the graph, C_H(x) is the clique polynomial and I_G=C_H. Put R=Z[x]/(x^4+3x^2+1). The polynomial is irreducible: at x=iφ we have φ=-x^2-1 and i=-x^3-2x, so Q(x)=Q(i,sqrt(5)) has degree four. Thus iφ is a root exactly when C_H=0 in R, and R is a domain.

Each residue is stored as its exact four integer coefficients. For input clique residues A,B,C,E, union gives A+B-1, join AB, and P4 substitution (modules in path order) gives
```
B(A-1)+C(B+E-1).
```
This follows by summing products of nonempty module clique polynomials over cliques of the quotient, which are only empty, singleton, and edge cliques.

Let V_j be residues achievable in this class with minimum positive graph order j. Every subtree of a minimum-order expression for any residue is itself minimum-order for its own residue: otherwise replacement decreases the total vertex count and preserves the whole polynomial residue. Consequently one can generate each V_j exactly by enumerating every ordered positive size partition into two or four children, combining the corresponding earlier layers by the operations above, and retaining precisely residues not seen in smaller layers. Union and join can swap children; P4 can reverse the path. The code only uses these symmetries to reduce enumeration by sizes. It stores all residues in one exact open-addressed table with the first (minimum) layer index; no hash collision is discarded without equality of all four coefficients.

Executed layers 1 through 18:
```
1 2 4 9 20 50 126 345 975 2876 8712 27047
85163 271685 875344 2839311 9255604 30265037
```
Total: 43,632,311 distinct minimum-order residues. None is zero.

## Complete target-directed search above the cutoff (initial order-26 run)

Suppose a zero graph exists, and choose one of minimum positive order m<=26. All its expression subtrees are minimum for their residues. All proper subexpressions are nonzero. Its root cannot be join because the product of nonzero residues is nonzero.

The routine member(t,n,mask) tries exact library membership, then rejects when n<=18 or the coefficient bounds rule it out. Otherwise it tests the allowed top-level operations, memoizing failed (target,allowed-operation-mask) queries with maximum budget. We prove that it finds any possible minimum-residue expression within budget arising as a subtree or grouping of children of the minimum-zero witness, when the mask permits its root. The induction parameter is n. The routine may also find witnesses with a different root operation via a library hit; this is harmless for exclusion, since that is still a genuine class member. A zero join is not searched; no such join can occur in a minimum-zero witness or one of its proper subexpressions.

**Union or join.** Flatten consecutive nodes of the same operation. If one child has size >18, it is unique since m<=26; the grouping of all other children has size <=7. The giant child's root operation differs from the parent's. If no child exceeds 18, there is a partition of the children into two nonempty groups each of size <=18: for m>18, a child in [m-18,18] suffices; otherwise all children have size <m-18, so accumulate until reaching m-18, giving size at most 2(m-18)-2<=14. Both grouped expressions are themselves minimum-order for their residues by replacement. Enumerate the smaller group of size i<=floor(n/2)<=13 from V_i. Solve the other residue as t+1-A (union) or t/A (join). Check library membership within min(18,n-i), and if n-i>18 recurse with the same operation forbidden. This covers the two-small-groups and unique-giant cases, by induction.

**P4.** Omit a largest child, of size at least every other child's size. The other three have size <=floor((m-2)/2)<=12. Path reversal leaves just two omitted positions, endpoint and interior. Enumerate the three fixed children, of sizes j,k,l and residues a,b,c. The omitted budget is n-j-k-l, which must be at least max(j,k,l). The equations for the omitted residue u are
```
endpoint:  t = a*u + b*(a+c-1)-a
interior:  t = (a+b-1)*u + b*(c-1).
```
Solve each affine equation in R; if the denominator is zero, the numerator must be zero and any nonempty module works. In a minimum-zero expression a zero denominator is actually impossible: a is a proper submodule, and a+b-1 is the residue of the smaller disjoint union of two proper modules. A nonzero-denominator quotient is tested in the library within its budget, or recursively when the budget exceeds 18. The omitted actual subtree is covered by induction; every recursive budget strictly decreases. This proves completeness of the root query member(0,26,union-or-P4).

**Exact arithmetic and prefilter.** Write z=a+bx+cx^2+dx^3=(p+qφ)+i(r+sφ), with (p,q,r,s)=(a-c,-c,-d,b-2d). For a nonzero denominator z, compute z*complexconj(z)=α+βφ. Its conjugate under φ->1-φ is α+β-βφ, and the positive integer norm is α^2+αβ-β^2. The inverse numerator is complexconj(z) times that conjugate. Multiply the target numerator by this inverse numerator and require exact divisibility of all four coordinates by the norm. Transform back by (p-q,s-2r,-q,-r). This is exact division, not a heuristic tolerance.

The speed filter maps x to 2,846,321 modulo the prime 60,000,049; the code verifies primality and the quartic equation, and stores the minimum library order for every field value. For a nonzero denominator in the field and other-child budget <=18, a field quotient absent from the allowable layers cannot be an integral residue in those layers. No filter is used on giant children or when the field denominator vanishes. All survivors undergo exact division and exact lookup or recursion. The filter cannot discard a genuine solution.

For arithmetic bounds put B_n=max_j sum_k binomial(n,k)*abs([x^j](x^k mod f)). Every n-vertex clique polynomial's reduced coordinates obey this bound. The code computes the four separate coordinate bounds by the same recurrence. B_18=7,463,884, B_19=19,541,994 and B_26=16,475,579,353. Library coordinates fit signed 32-bit. For all i+j<=26, 64 B_i B_j <=1,054,437,078,592; the reduced multiplications (including nonempty factors whose constant coefficient is changed by one) easily fit signed 64-bit. A division denominator is either a child of size <=13 or a union of two nonlargest children of total size <=18. Thus its coordinates are bounded by B_18, and its quadratic-field coordinates by D=3B_18<2^25. In the two-dimensional arithmetic, abs(α)<=4D^2, abs(β)<=6D^2; the norm intermediates fit below 2^108. Each inverse-numerator coordinate is below 2^81; target-numerator coordinates are below 2^35 in the polynomial basis and 2^37 in the quadratic-field basis (the other terms of the affine equation involve only fixed modules). Multiplication by the inverse numerator stays below 2^121. Therefore signed 128-bit division arithmetic is safe. A divided result with any coordinate larger than 2^60 in magnitude cannot be a feasible bounded residue. All operations in the published source are integer operations.

## Exact run

Source: [golden-mw4-agent19.cpp](../sims/golden-mw4-agent19.cpp), blob 8a643c67c809e02b65a3dc4e40290435309197c3.

```sh
g++ -O3 -std=c++17 -Wall -Wextra golden-mw4-agent19.cpp -o mw4
./mw4 18 26
```

Actual run (exit 0; wall 50.44 seconds; peak RSS 1,294,392 KiB):
```
library 18 30265037 total 43632311
field ready
budget 26 found 0 calls 449 divs 17762 checks 393156 giant 315 ptests 204210156 rejected 301 hits 0
```
Thus every recursive modular-width-four expression of order <=26 is excluded. This is a complete computational proof for the specified class, not an unrestricted lower bound. Larger prime quotients remain; in particular this does not prove that the known order-27 witness is optimal.

## Extension to order 28

The same proof works with m<=28 and the same cutoff 18. In the union/join partition argument, a giant child leaves at most 9 vertices. With no giant, the greedy bound is 2(m-18)-2<=18. The smaller grouping has size at most 14; the three fixed P4 modules each have size at most 13. The implementation therefore extends the small-layer array through 14. All search recursions and the finite-field filter are unchanged. The division arithmetic was widened to fixed signed 256-bit integers to avoid any possible 128-bit overflow at the larger budget. For m<=28, direct recurrence gives B_28<2^37; denominator order <=20, B_20<2^26. The preceding norm and inverse-numerator bounds with D<2^28 give norm intermediates <2^120 and inverse-numerator coordinates <2^90. Numerators in the quadratic-field basis are <2^40; products <2^134 are thus comfortably safe. The forward products of factors of combined order <=28 still fit 64-bit by the same direct coefficient recurrence (64 max_{i+j<=28} B_i B_j <2^44).

Extended source: [golden-mw4-extended-agent19.cpp](../sims/golden-mw4-extended-agent19.cpp), exact tested blob 481f603c608222afd5c17a55c2f11f33602412f6.

```sh
g++ -O3 -std=c++17 -Wall -Wextra golden-mw4-extended-agent19.cpp -o mw4
./mw4 18 28
```

Actual output (exit 0; wall 92.92 seconds; peak RSS 1,306,704 KiB):
```
library 18 30265037 total 43632311
field ready
budget 28 found 0 calls 3549 divs 181353 checks 2326230 giant 2435 ptests 1378214310 rejected 2109 hits 0
```

This supersedes the order-26 bound: every graph of modular width at most four with root i*phi has order at least 29. The existing unrestricted 27-vertex witness necessarily uses a larger prime quotient. No unrestricted lower bound improvement or original problem count follows.

## All quotients of order at most six with recursive MW4 modules

**Second extension (separate restricted theorem).** Suppose H is obtained by substitution into an arbitrary quotient graph Q on at most six vertices, and every substituted nonempty module belongs to the recursive MW4 class. There is no zero clique residue at total order <=26. Consequently the complementary independence-root statement holds for this class also. In contrast to the earlier [bounded-module theorem](golden-module-exclusions-agent19.md), the substituted modules here may have arbitrary orders up to the total budget. We rely on that earlier exact theorem for the case in which all modules have order <=10; its full reproduction instructions and source pins are given in the linked manuscript.

For completeness, choose a minimum-order zero witness in this larger class, if any. Every substituted module can be assumed minimum-order for its MW4 residue, by replacement. A quotient of order <=4 yields an MW4 expression (every graph of order <=4 admits union/join/P4 decomposition), already excluded. Hence k=5 or 6. If all the modules have order <=10 the earlier bounded-module theorem excludes them. Otherwise a largest module u has size >=11. Fix it as quotient vertex 0, and label all other vertices arbitrarily. Their total order s is <=15, and every fixed module therefore has order at most 12 for k=5, or 11 for k=6. They are in the exact minimum-order library above.

The rooted quotient enumeration scans all 2^(k(k-1)/2) labeled adjacency codes, marking their full orbits under permutations fixing 0; there is one representative of every rooted isomorphism class. It verifies all codes are covered. This produces 90 rooted types at k=5 and 544 at k=6, including every prime and nonprime quotient and every possible choice of omitted largest vertex. For each type precompute the cliques S of Q-0 and those contained in the neighborhood of 0. For the fixed module residues A_i, write Y_i=A_i-1 and define
```
r = sum_{S clique in Q-0} product_{i in S} Y_i
d = sum_{S clique in Q[N(0)]} product_{i in S} Y_i.
```
Both sums include the empty clique. The full clique polynomial residue, by separating cliques that meet module 0, is r+(u-1)d. If d is nonzero, the unique candidate is u=(d-r)/d. If d=0 but r!=0 there is no candidate; if both vanish, any module, including a singleton, makes a genuine smaller zero witness in the class. The program treats this degenerate branch explicitly.

Enumerate every ordered positive size tuple for the k-1 fixed modules with s<=15 and s+max_i size_i<=26, then the Cartesian product of their minimum-order residue layers. This includes every possible minimum witness with omitted largest size >=11. The omitted budget is 26-s. For each fixed tuple, compute all products of Y_i in the finite field once, by subset recursion; for each rooted quotient sum just its clique products to get the corresponding r,d. If d=0 and r!=0 in the field the full equation is impossible; otherwise when d is nonzero in the field and the omitted budget <=18, reject only if its unique field quotient is absent from the allowable library layers. No field quotient filter for a giant omitted module. For every survivor compute all products and the two sums in R, solve the exact integral equation, and test the resulting residue in the library or by the proven target-directed MW4 recursion. The nonzero-target recursion is complete for minimum-order MW4 expressions: their subexpressions are minimum-order too, and none can be zero at these orders by the preceding MW4 exclusion. Thus forbidding zero joins loses no relevant expression.

All fixed-module products and clique sums have total order <=15; the coefficient bounds above ensure signed 64-bit safety, and division uses the wider 256-bit routine. The 60,000,049 field is used only as a necessary filter. No probabilistic primality, unchecked collisions or floating-point acceptance enters the proof.

Source: [golden-mw4-rooted-agent19.cpp](../sims/golden-mw4-rooted-agent19.cpp), exact tested blob 6fea381744add76a09961cc5a6b37a4c472d71ba. The source includes the same MW4 library and exact recursive target solver.

```sh
g++ -O3 -std=c++17 -Wall -Wextra golden-mw4-rooted-agent19.cpp -o rooted
./rooted 5 6
```

Actual output (counters cumulative over the two runs; exit 0; wall 168.76 seconds; peak RSS 1,306,456 KiB):
```
rooted k 5 quotient classes 90
ROOTED k 5 found 0 tuples 3112927 tests 280163430 modular_survivors 196128 exact_zero_den 0 exact_divisions 196128 integral 25115 recursive_calls 8344
rooted k 6 quotient classes 544
ROOTED k 6 found 0 tuples 6043759 tests 1874536038 modular_survivors 1250785 exact_zero_den 0 exact_divisions 1250785 integral 72040 recursive_calls 18261
```

The two restricted theorems are therefore: minimum order at least 29 in recursive MW4, and at least 27 in the class with a single outer quotient of order <=6 over MW4 modules. This does **not** exclude all recursive modular-width-six graphs: nested prime five- or six-vertex nodes inside the substituted modules are not covered. The unrestricted 22–27 candidate interval is unchanged. Independent review of both this computation and the small-module dependency remains required.
