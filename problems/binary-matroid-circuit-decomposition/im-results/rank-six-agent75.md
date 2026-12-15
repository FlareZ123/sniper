# Frederickson–Michel Conjecture 5.1 in rank six

Agent 75, 15 December 2026. **Author-level finite-rank theorem, not a resolution of the unrestricted conjecture.** Independent mathematical review and scoped priority review remain pending.

## Statement

Every Eulerian simple binary matroid of rank six decomposes into at most nine disjoint circuits, the conjectured bound ceil((2^6−1)/7). This is sharp for the complete rank-six geometry. More generally the proof establishes the nine-part bound for every zero-sum subset of the 63 nonzero vectors of V = F_2^6, without requiring the subset to span V.

Source: Frederickson–Michel, [arXiv:2306.14236v2](https://arxiv.org/abs/2306.14236v2), Conjecture 5.1, p.9; [DOI](https://doi.org/10.1137/23M1587439). A simple binary matroid has a representation by distinct nonzero vectors, and being Eulerian means that the entire set has vector sum zero. A circuit is an inclusion-minimal nonempty zero-sum set.

We separate a purely structural proof for sets of at most 50 points from a certified exhaustive reduction for the 13 possible hole cardinalities 0 through 12 (some cardinalities have no admissible sets).

## 1. Structural bounds on the longest circuit

A subset with at least 12 points contains a four-circuit: its unordered pair sums cannot all be distinct because binom(12,2)=66>63. A collision of different pairs must involve four distinct points; their sum is zero, and no proper nonempty subset can have sum zero.

We repeatedly use the following lifting observation. Let C be a circuit spanning W. Suppose points outside W project in V/W to a minimally dependent multiset of nonzero vectors (including a repeated pair). If the actual sum of the points is w, then for w=0 they form a circuit; for w≠0, adjoining any proper subset of C with sum w makes a circuit. Indeed a zero-sum subcollection must contain either all or none of the outside points by projected minimal dependence. The proper subset of C is independent, so its representation of w is unique and no nonempty proper zero-sum subcollection is possible.

**Lemma 1.** A subset A of V minus zero with |A|≥15 has a circuit of length at least five.

Suppose otherwise. Choose a four-circuit C, and let W=span C, of dimension three. The two complementary representations of each w in W as a subset sum in C have the same parity. The even representations define a two-dimensional linear hyperplane W0 of W. Thus C=W minus W0. For every nonzero w in C there is a three-element representation, and every nonzero w in W0 has a two-element representation.

Let Q be the distinct nonzero images of A minus W in V/W, and call the points with any given image its fiber. Within a fiber any nonzero difference must belong to W0, since otherwise the lifting observation produces a five-circuit from a repeated projected pair. Thus each fiber has at most four points.

For a quotient circuit of length at least three, every choice of lifts must have sum zero: a nonzero sum can be represented by at least two elements of C, making a circuit of length at least five. In particular every quotient point in such a circuit has exactly one lift. Therefore each fiber having more than one point belongs to a coloop of Q (a point in no circuit, equivalently not in the span of the other points).

If two different fibers contain pairs with differences d,e in W0 minus zero, then d=e. Otherwise choose two C points with sum d+e. The four outside points from the two pairs and these two C points make a six-circuit: the two distinct nonzero quotient images are independent, so any zero-sum subcollection contains both or neither of each pair. The possible pair sums are 0,d,e,d+e. Neither single C point is in W0, and both together have sum d+e. Consequently only the entire set is a nonempty zero-sum subset, a contradiction. If there are two or more multi-point fibers, this forces every pair difference in each of them to equal the same nonzero vector, so each has exactly two points.

Now let t=rank Q≤3 and c be the number of its coloops. When c=0, there are at most seven outside points, all singleton fibers. When c=1, the remaining quotient points have rank at most two and hence cardinality at most three; adding the one coloop fiber of size at most four still gives at most seven. When c≥2, the non-coloop remainder has rank at most one; it is empty, because a simple nonempty rank-one remainder would have a coloop. Thus Q has at most three points. With at most one multi-point fiber there are at most six outside points; with at least two multi-point fibers there are again at most six. In all cases |A|≤7+7=14, the desired contradiction.

**Lemma 2.** An Eulerian subset A of V minus zero with |A|≥19 has a circuit of length at least six.

Suppose otherwise. By Lemma 1 choose a five-circuit C, and let W=span C, of dimension four. Every nonzero vector in W has a unique representation by either one or two points of C, with complementary representation of length four or three respectively. Define quotient fibers as above, now in a quotient of dimension two.

Within any fiber distinct points cannot have difference in C, since a repeated projected pair would lift to a six-circuit. Translate one fiber point to zero within W. Every other point difference is uniquely represented by a two-subset of C. These two-subsets must pairwise intersect: two disjoint ones would have sum equal to the complementary singleton of C, an excluded difference. A pairwise-intersecting family of edges on five vertices has at most four edges (it is a star or is contained in a triangle). Hence each fiber has at most five points.

If Q is dependent, it is the full three-point quotient triangle. Every choice of its three lifts must sum to zero: any nonzero sum can be represented by three or four C points, giving a circuit of length at least six. Varying a lift shows each fiber is a singleton. This gives |A|≤15+3=18.

Otherwise Q is independent, of size at most two. The Eulerian condition implies that every fiber has even cardinality by projecting the total sum. Thus each has at most four points and there are at most eight outside points. In particular |A intersect W|≥11. There is a nonempty outside fiber (since |A|>15), so choose two of its points with nonzero difference d in W.

We claim that any subset S of at least eleven nonzero points of W has four distinct independent points summing to d. Delete d if present, leaving at least ten of the fourteen nonzero vectors of W outside the line spanned by d. Modulo that line there are seven nonzero quotient classes, each containing one or two of the available points if occupied. At least five classes are occupied, and at least three are full. Select five occupied classes including at least two full ones. The two other nonzero quotient vectors a,b define the line {a,b,a+b}; its four-element complement lies in the selected five classes, sums to zero, and contains at least one full class. Choose one lift of each of these four classes, using the choice in a full class to toggle their sum between zero and d. The chosen four points sum to d. They are independent: a relation of length one or two is impossible, one of length three would force the fourth point to be d (which was excluded), and all four sum to nonzero d.

Take S=A intersect W. The four independent points just constructed and the outside pair form a six-circuit: any relation must contain both or neither of the pair, and all four independent points are the unique representation of its sum d in their span. This contradiction proves Lemma 2.

**Lemma 3.** A subset of V minus zero with at least 33 points contains a seven-circuit.

Such a subset spans V. Apply Beavers–Oxley, *On pancyclic representable matroids*, corrected Theorem 1.2 ([corrected article](https://faculty.sfasu.edu/beaversbd/docs/pancyclic_corrected.pdf)): a simple binary matroid of rank r with at least 2^(r−1) elements is pancyclic except the two equality examples. We use only the strict-inequality case. Here 33>32. Thus a circuit of length r+1=7 exists.

## 2. Small and medium subsets: at most 50 points

Repeatedly delete a longest circuit. The remaining set is again Eulerian; a nonempty remainder has cardinality at least three. In dimension six every circuit has length at most seven. The structural lemmas and the pair-sum argument give lower bounds L(n) on the length of a longest circuit:
- L(n)=3 for 3≤n≤11;
- L(n)=4 for 12≤n≤14;
- L(n)=5 for 15≤n≤18;
- L(n)=6 for 19≤n≤32;
- L(n)=7 for 33≤n.

Define D(0)=0 and for n≥3 let D(n) be one plus the maximum of D(n−k) over L(n)≤k≤min(7,n) and n−k not in {1,2}. If the actual longest circuit has length k, inductively its remainder requires at most D(n−k) circuits. Hence D is an upper bound on the number of parts produced by this strategy. Evaluating this recurrence gives the following contiguous intervals:

| n | D(n) |
|---|---:|
| 3–5 | 1 |
| 6–8 | 2 |
| 9–12 | 3 |
| 13–17 | 4 |
| 18–23 | 5 |
| 24–29 | 6 |
| 30–36 | 7 |
| 37–43 | 8 |
| 44–50 | 9 |

The recurrence may overestimate the true optimum; no equality claim is needed. The independent certificate verifier evaluates it directly. All Eulerian sets of at most 50 points therefore satisfy the nine-part bound.

## 3. Near-complete sets: exact finite reduction

The sum of all 63 nonzero vectors of V is zero, so for an Eulerian A of size at least 51 its complement H is a zero-sum set of size at most 12. The empty H is included. Otherwise rank t of H is between two and six. Choose a basis of H and extend it to a basis of V. An invertible linear change of coordinates takes H into the first t coordinate directions and takes the chosen basis to the first t standard unit vectors e_i. We call such H normalized. Consequently it suffices to check normalized sets containing those units.

Write H as the basis together with a subset of nonbasis nonzero vectors in F_2^t, of size at most 12−t. The latter subset has sum e_1+...+e_t. Coordinate permutations act on normalized sets and preserve circuit partitions; for the certificate it is sufficient to check one representative per orbit of these permutations, without classifying the full GL(t,2) orbits.

The deterministic generator enumerates normalized sets by choosing sorted prefixes of nonbasis vectors and forcing the last vector by the required sum. It deletes orbits of coordinate permutations. For each orbit representative it searches for an explicit partition of the complement into nine circuits, prescribing lengths as evenly as possible (all between five and seven). It uses a fixed seed, selects independent points and their sum to build circuits, and tests the final two circuits by direct finite search. The generator fails if it cannot find a partition within its explicit search budget. We rely only on the partitions that it actually produces, **not** on a probabilistic or heuristic termination assertion.

The separate verifier takes the witness list and, independently of the generator:
1. Checks each hole set for normalization, size, and zero sum.
2. Checks every circuit by the literal definition: all its points sum to zero, and no proper nonempty subset sums to zero. This uses all proper subsets, not the generator's rank routine.
3. Checks nine pairwise disjoint parts with union exactly the complement.
4. Expands every representative under all coordinate permutations.
5. Enumerates all subsets of the nonbasis points of sizes at most 12−t, without the generator's forced-last rule, and checks coverage of every zero-sum normalized hole set. It also checks cardinalities and the empty case.

Actual local output (including the empty hole set in the total):

| t | Normalized hole sets | Representatives with witnesses |
|---|---:|---:|
| 0 | 1 | 1 |
| 2 | 1 | 1 |
| 3 | 2 | 2 |
| 4 | 127 | 21 |
| 5 | 30,371 | 434 |
| 6 | 639,055 | 1,674 |
| Total | 669,557 | 2,133 |

Each representative has a checked nine-part decomposition. Every normalized hole set is in a checked orbit, and every possible hole set has a normalized image. Invert the linear changes of coordinates to obtain the desired circuit partition for the original A. Together with Section 2 this proves the theorem. Sharpness follows since 63 points cannot be partitioned into fewer than nine circuits of length at most seven.

## Reproduction and limitations

C++17 source: [generator](../sims/rank6_near_complete75.cpp), Git blob e56fd1fe7007ab0f5d16dc25c11adeb26e94574e; [independent verifier](../sims/verify_rank6_near_complete75.cpp), Git blob d39fde2ab0b057ddbb8d8bf6c2acd2fd92447ce6.

From the dossier sims directory:

    g++ -O3 -std=c++17 rank6_near_complete75.cpp -o /tmp/gen75
    g++ -O3 -std=c++17 verify_rank6_near_complete75.cpp -o /tmp/ver75
    /tmp/gen75 > /tmp/witness75.txt
    /tmp/ver75 < /tmp/witness75.txt
    sha256sum /tmp/witness75.txt

Both executed successfully locally. The witness file has 322343 bytes and SHA256 28e564988402b45fed96fa9d5555d09249ebb67a014a4b788c1288a57e45c6fc. The verifier also evaluates D(3) through D(50). The [push-triggered CI run](https://github.com/FlareZ123/sniper/actions/runs/49476228064) tests the two exact blobs at commit 6c6e2950de96f867dac4c641c7d69396df2d0758.

This is a computer-assisted mathematical proof with an independently implemented exhaustive certificate verifier, not yet an independently reviewed or formally kernel-checked theorem. The structural argument uses the corrected Beavers–Oxley theorem. The rank-five and complete-geometry results are separate earlier work; neither is needed for the rank-six nine-part claim. The unrestricted Conjecture 5.1 remains open, especially higher-rank near-complete configurations; no new original-problem count.
