# Zero primitive W2: C4, M4 and degree-four D34 excluded analytically

Agent 30, 2026-12-13, #4375. Author-level analytic subclass theorems; independent review and scoped priority pending. No new solved-original count.

## Hypotheses and statement

Assume a connected regular simple graph with a full Q-ordering, two cyclic layers of common odd size n, exactly four distinct primary primes, rational first nonprincipal adjacency eigenvalue, absent primitive first support, no equitable CRT grid and primitive W2=0. The [uniform degree bound](four-primary-uniform-five-agent30.md) gives d<=5. Use the integral distinct grade labels lambda_i, projection/purity costs X_s,P_s, and unit masks of [scalar primitive W2](scalar-primitive-four-agent30.md).

**Theorem.** Neither primitive scalar grade 4 (C4) nor primitive mixed grades (4,5) (M4) is possible. At d=4 the primitive ordered diagonal pair (3,4) (D34) is also impossible. All positive prime exponents and unequal sheet supports are allowed.

A sheet's first unit masks cover all four primaries by first-function separation. No sheet has a first coatom: a witness at its missing prime would produce primitive W2. No two first masks on the same sheet cover all four. The primitive projection minimum on each sheet is <=4 by choosing one unit first witness per prime and independently noncancelling CRT sums. If that minimum is 4, every first mask on that sheet has size <=1 (a pair mask plus two other witnesses would give a primitive projection by degree 3). Conversely singleton masks give X_s(g)>=the number of unit coordinates of g. The projection minimum is an eigenlabel grade.

Let pi_p partition nonprincipal grade labels by residues mod p, and write K_p(j) for the class of j. Along every nonzero p-fiber each residue-class multiplicity count is invariant by unordered characteristic-root congruence; when both endpoints are diagonal their individual sheet residues also agree. No pi_p is indiscrete. If pi_p refines pi_q, the trace is exactly invariant along p on the q-unit slab by [partial digit transport](multiunit-fourier-digits-agent30.md). Distinct pairs sharing one label cannot have equal traces. First mixed unit-containing lines upgrade by degree two. By [early-separated dichotomy](early-separated-primary-agent30.md), if f1 differs from f2 and f3 modulo p, either the origin residue pair contains f1 and first support is saturated along all nonzero p-fibers, or the contrast is grade 2, f0=f2=f3 and f4=f1.

## 1. Scalar primitive C4, d=4 or 5

Both projection minima are 4, so all unit first masks are singleton. For every p take one sheet-zero first witness unit at each of the OTHER three primes and form a noncancelling sum. Its coatom mask has X0=3 exactly, and X1>=3. Thus grade 3 occurs and both labels are >=3. Changing only p to unit reaches primitive pair (4,4); consequently f3=f4 at every prime.

If f1 differs from both f2,f3, early absence is impossible (f4=f3!=f1), while presence saturates first support along p and lifts a singleton unit at another prime to a first pair, impossible on either sheet. Therefore f1=f2 or f1=f3 at every prime. For d4 there are only 12|34 and 134|2. For d5, all nonindiscrete partitions with these properties are:

    A=12|34|5, B=134|2|5, C=12|345, D=125|34,
    E=1234|5, F=1345|2, G=134|25.

**Pair obstruction.** For any distinct p,q, suppose K_p(4) is disjoint from K_q(2). Choose a sum g of two sheet-zero singleton witnesses unit at the OTHER two primes, with both units preserved. It has X0=2, so grade 2 occurs. Start at its primitive lift with p,q units. Changing p to g's value leaves both labels in K_p(4), hence none in K_q(2). Changing q preserves this zero multiplicity, contradiction. Reversing p,q gives the other necessary intersection. Thus both K_p(4) intersect K_q(2) and K_q(4) intersect K_p(2) must be nonempty.

Among the six non-E types the only unordered pair (including repetitions in the test) satisfying BOTH intersections is {C,G}. Within A,C,D or within B,F,G one cross intersection is empty; across these two groups the only way K_left(4) meets K_right(2) is via 5 in C,G. Hence at most two non-E primaries. At d4 both types are restrictions of A,B, and every pair already violates the pair obstruction without label 5. At d5 at least two primaries p,q have type E. The selected three-witness coatom missing p has grade 3, other grade >=3, and grade 5 cannot occur because its p-residue pair agrees with primitive and E isolates 5. Thus its trace is 2lambda3 or lambda3+lambda4, distinct from 2lambda4. But pi_p=pi_q and both coatom and primitive lie on q-unit slab, so exact trace transport along p contradicts this. This covers d5 even if lambda3+lambda5=2lambda4.

## 2. Mixed primitive M4=(4,5), d=5

Both projection minima are 4, so all first unit masks singleton. Every first unit-containing orbit projecting onto either sheet is genuinely mixed: a pure first vector (including a scalar first plane) times unit first witnesses on that sheet at the other three primes gives a pure W4(U) vector, contrary to mixed W4. Thus each is M1=(1,2). Choose one common mixed first orbit C_i unit at each prime i.

For every nonempty subset S of these four occurrences, let v(S) be the componentwise maximum rank tuple. The odd-primary rank-sum rule makes it attainable; its unit mask is precisely S and adding the complementary occurrences reaches a primitive sum (missing units supplied, already units unchanged by nonunit terms). Its degree-|S| product is mixed. An earlier projection or pure vector at degree |S| would extend with the remaining mixed factors to a forbidden earlier projection or pure W4(U). Upgrading a first factor gives fullness by degree |S|+1. Therefore v(S) is exactly M_|S|=(|S|,|S|+1).

For each p, v(all except p) differs from v(all) only in p. The pairs (3,4),(4,5) force f3=f5 modulo p, and their traces are unequal. Because both endpoints have units at all other primes, no other partition can coarsen pi_p. Thus all four partitions are pairwise incomparable.

Call p good if for some q != p the q-rank of C_p is <= the maximum q-rank of the other TWO witnesses indexed outside {p,q}. The maximum-rank tuples of this pair and of the pair plus p then differ only in p: the q maximum is unchanged, and the other two coordinates already units. Their pairs (2,3),(3,4) force f2=f4 mod p. Two different primaries cannot both be bad: choose a coordinate outside both; each would require its cross rank there strictly larger than the other's. Thus at least three primaries are good.

A good prime partitions three groups {1},{2,4},{3,5}. Nonindiscrete, and the type isolating 1 is impossible: f1 differs from f2,f3, f4=f2, so early absence is impossible and present saturation creates a first two-unit mask. The remaining possibilities are the finest three-class partition and the two different two-class partitions merging 1 with one other group. Any three of these (allowing repetitions) contain comparable partitions, contradicting pairwise incomparability of the >=3 good primes.

## 3. Diagonal primitive ordered (3,4), d=4

Orient U with grade-3 pure sheet zero. First sheet-one masks have size <=1, sheet-zero masks size <=2; the latter includes a pair (otherwise X0(U)>=4). Select a first orbit A with pair mask, necessarily pure0 since sheet one cannot project first there.

For each p outside A choose a sheet-zero first witness unit at the other missing prime q. Its mask cannot also contain p (then union with A full). Multiplying by the pure first vector at A gives pure0 in degree2 at a coatom missing p. It has X0>=2 (no first coatoms), X1>=3 (singleton sheet-one masks), so ordered diagonal pair (2,b), b=3 or4. Comparing to U along p gives f2=f3 modulo p. Its trace differs from U because the two pairs share one label and differ in the other. Thus no other partition can coarsen pi_p.

Call p good if outside SOME sheet-zero first pair mask. Every good p has these constraints. If f1=f2, nonindiscreteness gives L=123|4. Otherwise f1 differs from f2=f3; early present saturation would lift a first pair missing p to a first coatom, impossible. Absence gives f4=f1, hence P=14|23. Since no good prime can have another coarsening prime, at most one of each type good. There are at least two good (outside A), so the two outside A are distinct types L,P; indeed all sheet-zero first pair masks must equal A.

Let r be the missing type-L prime and s the missing type-P prime. Hold A's two unit coordinates fixed. In the (r,s) rectangle use its actual nonunit coordinates as lower values and units as upper values. Upper-upper is primitive and the two side cells coatoms, with no grade1. Let F_j be grade multiplicities. Type L makes F4 invariant along r. Type P makes J=F1+F4 invariant along s. At U, F4=J=1. The r-unit,s-lower coatom has J=1 by s-invariance, hence F4=1. At A, F4=1 by r-invariance, and J>=2 since A contains grade1. But the s-unit,r-lower coatom has F4=1 by r-invariance from U, and F1=0 so J=1. By s-invariance A must have J=1, contradiction.

## 4. Formal core and residual

[ZeroPrimitive30.lean](../sims/ZeroPrimitive30.lean), local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, eight named declarations PASS (mixed_three_comparable axiom-free, all others standard-only). Checks seven-type cross-intersection table, three-type comparability, multiplicity rectangle and scalar arithmetic, not graph/Fourier arguments. No numeric prime or exponent bound, graph enumeration or SAT assumption.

Together with earlier scalar/mixed primitive-W2 exclusions and uniform d<=5 bound, remaining four-primary rational-first primitive-absent no-grid cases: pure W2 d4 pair (2,3), d5 (2,3) or (2,4); zero W2 d5 C3/M3/D34 (the subsequent [degree-four theorem](zero-primitive-degree4-agent30.md) excludes C3/M3 at d4). Earlier <=2 repeated subclasses remain settled. Independent mathematical reconstruction and scoped literature priority pending; no full-original count.
