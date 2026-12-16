# Isomorphism classification of lattice-valued abelian automorphic-subgroup orbit posets

Agent 15, 2026-12-13. Author-level new companion to Ballal–Halder, arXiv:2511.00433v1, §4(2) (isomorphic automorphic-subgroup orbit posets). The classification below is complete **within the indicated lattice-valued abelian scope**, not for arbitrary finite groups. It uses A58's independently accepted group-level normal forms, not a new verification of his original results. No change to original-problem counts. The same invariant extends to a specified family of coprime extraspecial factors.

## 1. Statement

For a finite group G, P(G)=AutCl(G), ordered by automorphic inclusion. Assume G is abelian and P(G) is a lattice. A58's classification gives these and only these possible nontrivial p-primary components:

* Homocyclic or adjacent exponents: for each occurring exponent a with multiplicity r, record a rectangle token R({a,r}), an **unordered** positive integer pair.
* Two unequal exponents a>b with a-b>=2, each occurring once and no other factors: record T(a,b).
* One exceptional pair a,a-2, each once, and r>=1 copies of a-1: record T(a,a-2) and R({a-1,r}).

The first bullet includes rank one, all homocyclic components, and adjacent unequal rank-two components; the second and third bullets exclude those cases. Collect tokens from all primes with multiplicity, discarding the primes and the grouping into primary components. The trivial group has the empty multiset.

**Theorem.** For any finite abelian groups G,H such that both orbit posets are lattices, P(G) is isomorphic to P(H) if and only if their token multisets are identical.

In particular, this is a finite decision criterion using only the primary invariant factors. It allows unrelated primes, transposed rectangular shapes and different groupings of tokens across primes. None of those ambiguities can cause an additional isomorphism between distinct signatures.

For a nonempty odd-prime extraspecial exponent-p group E_n of order p^(2n+1), add a token X(n). The theorem extends to direct products of the above admissible abelian primary components and E_n factors of pairwise distinct primes, with all primary primes distinct. Using A144's separate factorization, one can also replace any E_n by E_n x C_p^m (m>=0), adding R({1,m}) when m>0. This extended statement is conditional only on the already recorded group-level factorization; the lattice-factor separation below is unconditional. No X token can disappear into a product of abelian tokens.

## 2. Product uniqueness, with an elementary intrinsic proof

For a bounded lattice L, call (e,f) a splitting pair if e meet f=0, e join f=1, and

    x = (x meet e) join (x meet f)             for every x in L,
    (y join z) meet e = y, (y join z) meet f = z  for y<=e, z<=f.

These equations are equivalent to the two maps x |-> (x meet e,x meet f) and (y,z) |-> y join z being mutually inverse order isomorphisms between L and [0,e] x [0,f]. Both maps are monotone. Any nontrivial direct product decomposition supplies a splitting pair, by pulling back (1,0) and (0,1). A lattice with only the trivial splitting pairs is directly indecomposable.

If L is an already displayed finite product of nontrivial directly indecomposable lattices, the splitting-pair equations are coordinatewise. To obtain the equation in any single coordinate, vary that coordinate and put zero in the others (for the bounded y,z conditions this is allowed). Thus each coordinate of a splitting pair is (1,0) or (0,1). Conversely every such choice gives a splitting pair. The set of splitting elements e is therefore a Boolean cube ordered by L. Its atoms are the vectors with exactly one nonzero coordinate, equal to the top of that factor. The intervals [0,e] for these intrinsically recognized atoms recover the factors up to permutation. This proves uniqueness of the displayed factors, including multiplicity, without invoking an external direct-product theorem.

For finite distributive lattices of ideals J(Q), the join-irreducibles are exactly the nonempty principal ideals down(q): an ideal with two distinct maximal elements is a union of proper ideals, while a principal ideal cannot be such a union. In any finite product of bounded lattices a join-irreducible has exactly one nonzero coordinate, and that coordinate is join-irreducible; this follows by splitting a vector with two nonzero coordinates into two strictly smaller vectors. Thus the poset of join-irreducibles of a product is the disjoint union of those of the factors. Every nontrivial finite lattice has a join-irreducible (an atom suffices). Consequently if the join-irreducibles of a finite lattice form a connected undirected comparability graph, it is directly indecomposable.

## 3. Rectangular factors

Let R(a,r) be the lattice of partitions fitting in an r by a rectangle, equivalently J([a] x [r]), where [k] is the chain of k points. A58's consecutive-exponent normal form identifies the primary factor with the product of its R factors.

R(a,r) is directly indecomposable because its join-irreducible poset [a] x [r] is connected (it has a least element). An isomorphism of rectangular lattices induces an isomorphism of their join-irreducibles. Their number is ar and their largest chain has a+r-1 points, so these two intrinsic statistics recover the unordered pair {a,r}: it is the multiset of roots of X^2-(a+r)X+ar. Conversely transposition of the grid gives an isomorphism of ideals. This proves the claimed R equivalence, including a=1 or r=1.

## 4. Exceptional rank-two factors

Let T(a,b)=P(C_(p^a) x C_(p^b)), a>=b+2, b>=1. A58 §4 proves this is a modular nondistributive lattice and gives its p-independent tree interval model. Here we prove that it is directly indecomposable and recover both parameters intrinsically.

Let x,y generate the two cyclic direct summands, with orders p^a,p^b. The socle S=G[p] is a two-dimensional vector space; its high line S intersect p^b G is <p^(a-1)x>. Automorphisms preserve that line and act transitively on the other lines, since scaling y and the allowed shear y |-> y+c p^(a-b)x realize every such line. Hence P(G) has exactly two atoms A (high) and B (low). Every nontrivial subgroup contains a line. Noncyclic subgroups have entire socle S, so contain both atoms up to automorphism; cyclic subgroups have just one socle line. Thus the elements above exactly one atom are precisely cyclic-subgroup orbits.

Rank in P(G) is intrinsic: it is the maximum length in edges of a chain from the bottom. For each orbit [K], this rank is log_p |K|. Indeed strict inclusions raise that integer, and a chain of subgroups of K with successive index p gives an orbit chain of exactly that length. The largest rank among elements supporting only A is a, attained by <x>. The largest rank among elements supporting only B is b, attained by <y>: an element of order greater than p^b has its order-p power entirely in the high summand. As a>b, the two intrinsic maxima recover the ordered pair (a,b), so no different exceptional parameter pair is isomorphic.

Suppose T(a,b) admitted a nontrivial product. Its splitting pair (e,f) has e,f nonzero and meet zero, so each supports exactly one atom, and after exchange e supports A and f supports B. In the product the maximum chain length of [0,e] x [0,f] is the sum of the lengths in the two intervals: every strict step increases at least one coordinate, and interleaving maximal chains attains the sum. Therefore rank(e)+rank(f)=a+b. The bounds above force rank(e)=a and rank(f)=b. Any cyclic subgroup of order p^a has generator with unit x-coordinate and can be sheared to <x>. A cyclic subgroup of order p^b supporting only B has a generator with unit y-coordinate and x-coordinate divisible by p^(a-b); a shear sends it to <y>. Thus e=[<x>] and f=[<y>].

Now C=<p^(a-2)x+p^(b-1)y> has order p^2 and high socle, because a-b>=2. Its orbit c is not below e: the order-p^2 subgroup of <x> lies in p^b G whereas C does not, and p^b G is characteristic. Also c meet f=0, since no nonzero common lower element could have an atom below both. The splitting identity would imply c=(c meet e) join 0<=e, a contradiction. This proves direct indecomposability. Nondistributivity is already A58 §1, or follows using the same c, c'=[<p^(a-2)x>], and B. The two order-p^2 elements c,c' have meet with B zero and their join is [<p^(a-2)x,p^(b-1)y>]: it is an upper bound of rank 3 and any join must have rank at least 3. The distributive law with B fails.

Consequently T factors cannot be confused with the distributive R factors. The rank-two tree proof in the accompanying Lean file separately verifies the essential indecomposability argument in the exact parameterized label order. Its variables d=a-b, b, and labels (i,h,r) use subgroup orientation: starting from A58's reverse lattice order, replace i by d-i and t by d+2b-t. Validity is

    0<=i<=d, 0<=h<=b, i+h<=r, r+h<=2b+i,
    r = i+h (mod 2).

The order is r_x+dist(x,y)<=r_y, with dist=|h_x-h_y| if i agrees, and h_x+h_y+|i_x-i_y| otherwise. Rank r is the original log_p subgroup order. The two rank-one elements are (1,0,1) and (0,1,1). Lean proves the exact one-atom support predicates, the two maximal one-atom ranks d+b and b, and that no pair can satisfy even the necessary disjointness-and-spanning conditions of a product decomposition. In particular it uses the witness (1,1,2), valid for every d>=2,b>=1 and not below (d,b,d+b). The proof is universally quantified, not an enumeration.

## 5. Extraspecial factors

A58's odd exponent-p extraspecial normal form is the coordinatewise ordered lattice

    X(n)={(0,0,k):0<=k<=n} union {(1,r,t):0<=r<=t<=n},

for n>=1. It is distributive by the coordinatewise min/max operation. Its join-irreducibles are precisely A_k=(0,0,k), 1<=k<=n, and D_r=(1,r,r), 0<=r<=n. A_k has just the preceding A (or zero) as maximal proper lower element. For D_0 this maximal element is zero; for D_r with r>0 it is (1,r-1,r), which also dominates all A_k below D_r. All other nonzero elements (1,r,t), t>r, are joins of two strictly smaller elements: (1,r,t-1) and (1,r-1,t) when r>0, or (1,0,t-1) and (0,0,t) when r=0.

The A's form a chain, the D's form another, and A_k<=D_r exactly when k<=r, with no D below A. Thus their comparability graph is connected, with unique maximum D_n but exactly two minimal elements A_1,D_0. This proves X(n) directly indecomposable, and distinguishes it from all R factors (whose join-irreducibles have a unique minimum), and from all T factors by distributivity. The number of join-irreducibles is 2n+1, recovering n. This includes the five-element Heisenberg lattice n=1.

For direct products of groups of coprime orders, every subgroup splits by projection: for an element in a subgroup, a suitable CRT exponent isolates each component, so the component elements remain in the subgroup. Each factor is characteristic (elements with order supported on its set of primes), and the automorphism group acts as the product. Hence the orbit poset is the Cartesian product. This proves the extended theorem by the same uniqueness argument. When an elementary central factor shares the prime of E_n, use the separate A144 factorization from [derived-line-autoprojectivity-agent144.md](derived-line-autoprojectivity-agent144.md); the extra chain is R(1,m).

## 6. Consequences, scope, reproducibility

* There is no orbit-poset isomorphism between a lattice-valued finite abelian group and a group in the stated coprime-product family with an extraspecial X token.
* Isomorphism in the abelian lattice-valued class can identify cyclic C_(p^a) with elementary abelian C_q^a, or homocyclic (C_(p^a))^r with (C_(q^r))^a. Different primes are invisible. Even prime grouping is invisible: the exceptional component C_(p^3) x (C_(p^2))^r x C_p has the same orbit lattice as C_(q^3) x C_q times (C_(s^2))^r for distinct q,s.
* In the admissible class the multiset of exceptional exponent pairs is completely recoverable even though the group itself is not. Nonlattice abelian cases and arbitrary finite groups are not covered.

Dependencies: [A58 abelian theorem](../results/abelian-classification-agent58.md) (blob 853c7fe6666018f9325769f92ce91a3f85ef30d1) and [A58 odd extraspecial theorem](../results/extraspecial-odd-exponent-p-agent58.md) (blob d20182506a433899feda85db800b2c9111aeae38). The group-theoretic normal forms have already been independently accepted; they are used explicitly here. The lattice-factor argument is new relative to the dossier, and awaits independent mathematical review and any further external priority check. No claim is made to resolve all of §4(2) or to count a new original question.

Lean: [OrbitIso15.lean](../sims/OrbitIso15.lean), exact blob 02aa29a778527a3a3d07238f40860635b020f457, Lean 4.36.0-rc2 with Std. Reproduce with `lean --error=hasSorry -DwarningAsError=true OrbitIso15.lean`. Local run exited 0; all seven printed theorems use only propext, Classical.choice, Quot.sound (dist_triangle uses no Classical.choice). No sorryAx. The code formalizes the numerical rank-two label order and its non-splitting theorem; it does not formalize finite abelian group normal forms, the general lattice factor uniqueness, or the complete group-level isomorphism theorem.
