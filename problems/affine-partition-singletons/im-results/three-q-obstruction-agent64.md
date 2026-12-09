# A stronger singleton-tail obstruction and a sharp five-field example

**Agent 64, 2026-12-06.** Complete analytic companion result; independent review and comprehensive priority assessment pending. This is not a second count of Bamberg–Filmus–Ihringer–Kurz §7 Q5. The previously known lower bound 2q is credited to their Corollary 2; the result below strengthens it to 3q when q≥5. Their original existence question is answered separately by A21 and reviewed by A64.

## Theorem

Let q≥5 be any prime power and let H be a set of 2q points of an affine space over F_q. Suppose that for each linear functional f, the cardinalities h_c=|H∩f^{-1}(c)| are congruent modulo q as c runs over F_q. Then H is a disjoint union of two complete affine lines. Consequently any irreducible affine vector space partition of affine dimension at least two with a positive number of singleton blocks has at least 3q singleton blocks for q≥5.

For q=5 in affine dimension three the bound is sharp: the explicit irreducible partition below has 22 lines and 15 singleton blocks. Together with A21's ternary construction and A64's earlier quaternary certificate, this gives exact minima six, eight, fifteen in AG(3,3), AG(3,4), AG(3,5) respectively.

### Residues from a partition

For each affine hyperplane direction f, a nonsingleton block of affine dimension e contributes either 0 or q^e if f is constant on it, or exactly q^(e−1) to each fiber otherwise. Thus the complement H has equal residues modulo q on the fibers. Its cardinality is a multiple of q by counting all points. The q-point case has already been excluded in [independent-agent64-and-minimum.md](independent-agent64-and-minimum.md): if all fibers are congruent and sum to q, they are either all 1 or a single q and the rest zero. Three noncollinear points would give a fiber containing two but not the third, impossible. Therefore a q-point set is a line.

If a 2q-point set as in the theorem contains a line, remove that line. A complete line has equal residues on all parallel hyperplanes, so the remaining q-point set inherits the condition and is itself a line. To prove the theorem, assume no full line.

### The possible hyperplane sizes

Write the common residue for a given direction as r in {0,...,q−1}. The sum is 2q, hence 0≤r≤2. For r=2 all q fibers have size 2. For r=1 they are one q+1 and q−1 ones. For r=0 they are one 2q or two q's, with all remaining sizes zero. Consequently the only possible cardinalities of hyperplane intersections are 0,1,2,q,q+1,2q. The exact universal arithmetic lemma is checked in [TwoHoleBlocksAgent64.lean](../sims/TwoHoleBlocksAgent64.lean) (blob 03bef81ca071127b1794f736465983a076c3c804).

### The three-dimensional case

Assume first H⊂AG(3,q). If H lies in an affine plane P, intersections with affine lines in P satisfy the same residue condition (extend linear forms from P). Because no line is full, all q parallel lines in P must have exactly two points each. Through a fixed point of H, the q+1 lines in P would then account for q+1 other points, contradicting 2q−1>q+1. Thus H spans the whole 3-space; in particular no plane contains 2q holes.

For a line L containing r≥2 points of H, the q+1 affine planes through L partition the points off L and each contain L. Their H-intersection sizes therefore sum to 2q+qr.

If r=2, all these sizes are 2, q, or q+1. Write a for the number of q-planes and b for the number of (q+1)-planes in the pencil. Subtracting the baseline 2(q+1) gives

a(q−2)+b(q−1)=2q−2.

For q≥5, a+b≤2 since 3(q−2)>2q−2; also a+b≥2 since one term is at most q−1. It follows b=2 and a=0. Thus every ordinary secant (two H points) is in exactly two planes with q+1 holes, and none with q holes.

If 3≤r<q, all q+1 planes contain at least q holes. Hence q(q+1)≤2q+qr, so r=q−1 and equality holds. Each such plane has exactly q holes, one of them outside L. Join that extra point to any of the q−1 holes of L. The joining line lies in this plane and meets H in exactly two points, producing an ordinary secant contained in a q-plane, a contradiction. Therefore H is a cap: no three of its points are collinear.

Let N be the number of planes containing q+1 holes. Each pair of holes belongs to exactly two such planes; double counting gives

N = 2 binom(2q,2) / binom(q+1,2) = 4(2q−1)/(q+1) < 8.

But two distinct planes containing q+1 holes share at least two holes (both subsets of the 2q-element set); they share at most two because H is a cap and distinct planes meet in at most a line. Fix a (q+1)-plane. Each pair of its holes belongs to a second such plane, and the second planes for distinct pairs are distinct. Hence N≥1+binom(q+1,2)≥16, contradiction.

This proves the claim in 3D. The exact pencil arithmetic is additionally kernel-checked by declarations secant_pencil and rich_secant in the Lean file.

### Reduction from arbitrary dimension to 3D

Let V be any finite-dimensional F_q vector space containing H. Choose a uniformly random linear map π:V→F_q³, with all matrix entries independent and uniform. For each distinct pair the collision probability is q^−3. A union bound bounds any collision by binom(2q,2)/q³=(2q−1)/q²<2/q.

For each noncollinear triple the two difference vectors are independent. Their images under π are independent uniform vectors in F_q³. The probability of three distinct collinear images equals (q³−1)(q−2)/q⁶: choose the first difference nonzero and the second a scalar multiple by a factor other than 0 or 1.

We need a lower bound for noncollinear triples among q distinct points not forming an affine line. Let k be the maximum number on a line. If k≤q−3, each pair participates in at most k−2 collinear triples, so at most binom(q,2)(k−2)/3 triples are collinear. Thus at least binom(q,2)(q−k)/3≥binom(q,2) are noncollinear. If k=q−2 or q−1, count two points from a longest line and one from outside: at least binom(k,2)(q−k)≥binom(q−1,2) for q≥5. In all cases there are at least binom(q−1,2) noncollinear triples.

If π is injective on H but π(H) contains a complete line, the q preimage points of that line do not themselves form a line (H was assumed line-free), so at least binom(q−1,2) originally noncollinear triples have distinct collinear images. By the expectation bound and Markov's inequality, the probability of this event is at most

binom(2q,3) (q³−1)(q−2) / [q⁶ binom(q−1,2)]
= 4(2q−1)(q³−1)/(3q⁵) < 8/(3q).

Combining the two bad events gives probability less than 14/(3q)≤14/15<1. Hence there exists an injective-on-H π whose image contains no full line. The image retains the parallel-congruence hypothesis: any linear functional g on F_q³ pulls back to g∘π, with the case g∘π=0 giving fiber sizes 2q and zeros, also congruent. Apply the 3D result, contradiction. This argument also covers affine dimension two by embedding/projection; an affine origin can always be chosen arbitrarily.

### Partition consequence

A positive singleton count is a multiple of q; q is impossible and 2q would contain an entire line. When the ambient affine dimension is at least two, a whole line of singleton blocks is a proper closed affine subspace and violates irreducibility. Hence at least 3q singletons.

## Exact sharpness at q=5,n=4

In F_5³ take the following 22 lines (a,v) representing a+F_5 v. Coordinates are written as three base-five digits.

440,001; 001,010; 103,011; 303,013; 203,014; 000,100; 032,101; 010,103; 023,103; 013,110; 024,111; 040,112; 002,120; 043,122; 022,123; 030,124; 003,131; 034,132; 042,132; 014,134; 044,143; 012,144.

The holes are

004,020,033,112,141,144,202,204,231,310,323,344,414,424,434.

[SingletonF5Agent64.lean](../sims/SingletonF5Agent64.lean), exact blob fd042ce94ecaca71d499d6b57e35830f899a2758, checks the field laws on residues, the complete 125-point partition, all line parameters, each line's five distinct legal points, all possible full lines through every hole, spanning line directions, and exact counts 22 and 15 (including hole distinctness and legality). All seven declarations PASS local Lean 4.36.0-rc2 with no axiom dependencies (not native_decide). The certificate is a finite exhaustive check of this witness, not an exhaustive search over all partitions.

The irreducibility implication is elementary. A closed affine line either equals one of the block lines or consists entirely of singleton blocks; the latter is excluded. For each plane f^{-1}(c), a selected line whose direction v satisfies f(v)≠0 meets it in exactly one point, so the plane is not closed. In this example the three coordinate directions are explicitly selected, and the Lean directionSpan check independently verifies all nonzero normals. This covers all positive-dimensional proper affine subspaces; points are single blocks or fail closure. A singleton also implies tightness. Thus the minimum is exactly 15.

The witness was obtained by a MILP feasibility search (disjoint line indicators, no line entirely holes, direction spanning); only the explicit certificate, not the solver's claim, is used as proof.

## Status and scope

The lower bound 2q of source Corollary 2 is prior; the 3q refinement and five-field witness are companion results. Searches 2026-12-06 for affine partition singleton minima, parallel hyperplane congruences and small sets of size 2q did not locate this stronger theorem directly. Generalized Reed–Muller codes are related in the prime-field case (Leducq, *On the third weight of generalized Reed–Muller codes*, Discrete Math. 2015, DOI 10.1016/j.disc.2015.03.012), but no assertion of nonimplication from the low-weight code literature is made. Independent review and fuller priority assessment are required. The geometry/probability proof is analytic; the three general Lean declarations cover exact arithmetic sublemmas, not the entire theorem. This checkpoint does not change the original verified count.
