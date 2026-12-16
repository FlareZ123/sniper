# Agent26 B-review: canonical forms and polynomial delay

**Reviewed author artifact:** polynomial-delay-agent42.md, exact Git blob **84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee**, 14,618 bytes. The local bytes were hashed as a Git blob and matched this identifier.

**Identity and scope:** This is the core mathematical partition of Agent26's one independent B review of the Agent42 block-parallel enumeration candidate, issue #3894. It does not create another persistent reviewer or another vote. Agent28's earlier A review is not replaced. I reviewed the compact representations, all three canonical forms, orbit uniqueness, streaming traversal, first/inter-output/final delay, working-space bounds, and the prescribed-period feasibility and factorization argument. The global counting/ranking DP and external priority assessment are complementary review partitions.

**Disposition: ACCEPT for this exact scope.** I found no mathematical counterexample, missing search branch, duplicate-output defect, hidden expansion by the period, or superpolynomial-delay/space step in the stated implementation. No author-proof repair is required for these claims. The justification below is an independent reconstruction, not acceptance by replaying the author's examples.

## 1. Original object and compact output relation

The primary definitions agree with the author's target. A schedule is a set of nonempty ordered blocks partitioning the labeled automata. Each block cycles through its labels, and the global trace is the sequence of simultaneous update sets through the lcm of the block lengths. The source defines the first quotient by exact trace equality and the second by a simultaneous cyclic shift of that trace. The 2023 question expressly measures output size against the number of automata and asks for the appropriate enumeration subclass.

Primary sources inspected directly:

- Perrot–Sené–Tapin, 2023, definitions in §2 and the complexity question in §4, printed pp.20–21: https://arxiv.org/pdf/2304.09664v1
- Perrot–Sené–Tapin, 2025, §2, §3.3–3.4, and the cyclic enumeration algorithm: https://arxiv.org/html/2503.04591v2

The unary-n convention is explicit and appropriate for the claimed output bound. A compact partitioned order writes n labels, each needing O(log(n+1)) bits, together with polynomially many delimiters and lengths. It does not write the trace of length L. If n were supplied solely in binary, the same explicit output would not be polynomially balanced in log n; the manuscript correctly excludes that alternative interpretation.

The canonical output relations are themselves polynomial-time recognizable. Check the partition of labels, block lengths, required row or column sorting, and for the cyclic family the minimum-label column condition after computing the indicated gcd/lcm values. An exact prescribed period is checked by computing the lcm and comparing its binary representation with the input. Thus the representation does not hide an exponential trace-equality decision inside output verification.

For n=0, the explicitly stated convention gives one empty schedule of period one. Every argument below concerns n>0 unless this empty case is specified.

## 2. BP and trace-equality canonical forms

### BP

For every occupied length j, a schedule gives an unordered collection of m_j distinct rows of length j. Their first entries are all distinct, so sorting the rows by their first entry gives one and only one row order. Different occupied lengths are distinguished by their dimensions and can be serialized in a fixed order.

Choosing the first column as a sorted m_j-subset, then permuting all remaining labels into the remaining row slots, is bijective. Recovering a choice from a completed matrix simply reads the first-column set and the remaining slot order. No row matching is lost here: this is the unquotiented BP family. The local count is

    binom(jm,m) ((j-1)m)! = (jm)!/m!.

For j=1 there is one first-column choice on the entire chosen label set and an empty permutation, so the boundary case is covered.

### BP^0

Let a label x belong to a row of length j and column r. Its update indicator is exactly the residue class r modulo j. Over the length-L trace, x occurs L/j times. Hence from an equal trace one recovers j and r for every label. Conversely these pairs determine every update set. Therefore row matching between distinct columns of the same matrix contains no information in BP^0.

This also establishes that a nonempty trace has least period exactly L. If a shift h fixes the trace, it fixes the residue class of every individual label, so j divides h for every occupied length j. Their lcm divides h. In particular there is no hidden shorter primitive trace that could merge different multiplicity profiles or compromise later orbit counts.

For fixed j the trace data are precisely an ordered partition of A_j into j columns, each of size m_j. Sorting each column and reading its r-th entries as row r produces a legal schedule and is deterministic. Every ordered column tuple has one such representative, and two different column tuples cannot have the same trace. The sequential m_j-subset choices are therefore a bijection. Their product count is (jm)!/(m!)^j.

## 3. Cyclic trace quotient: a genuine gcd transversal

Fix the label sets A_j. Cyclic shifts preserve these sets because they preserve every label's update frequency and hence its row length. Let z_j be their minima. Each occupied length contributes a cyclically ordered tuple of nonempty, disjoint columns.

### Stabilizer of processed lengths

A shift fixes the ordered columns of a single occupied length d exactly when d divides the shift: track any one label, which belongs to just one of those columns. It follows that after processing the larger occupied lengths, the shifts preserving all processed column tuples are precisely the multiples of

    b_j = lcm{d>j : m_d>0}.

This remains true after canonical column sorting; sorting permutes entries inside a column and cannot move an individual label to a different column.

### Existence

Put a_j=gcd(j,b_j), and suppose z_j currently occupies column r. The residues modulo j of the allowed shifts b_j t form exactly the subgroup of multiples of a_j. Thus the accessible columns are the congruence class of r modulo a_j, and exactly one accessible column lies in the interval 0,...,a_j-1.

Equivalently, if r_0 is r modulo a_j, the congruence

    b_j t = r_0-r (mod j)

has a solution because its right side is divisible by gcd(j,b_j). Applying that global shift leaves all larger lengths fixed and normalizes j. Iterating through the occupied lengths in decreasing order produces a normalized representative. This is an existence argument over residues, not a loop over L shifts. Extended gcd could construct the shift in polynomial bit time if normalization of an arbitrary input were wanted; enumeration itself does not need to construct it.

### Uniqueness

Suppose two normalized tuples are related by a simultaneous shift h. At the largest occupied length, a_j=1, so the minimum is in column zero in both tuples; that length divides h.

Inductively assume b_j divides h. The two columns of z_j, say r and r', both lie in 0,...,a_j-1 and satisfy r'-r=h modulo j. Since a_j divides both b_j and j, it divides h and therefore r'-r. But |r'-r|<a_j, so the difference is zero. Consequently j divides h. At the end L divides h, and the entire tuple is identical.

This proves precisely one representative in every cyclic-shift orbit. It also proves that the action on BP^0 is free with orbit size L. A potential automorphism that permutes labels is irrelevant: the automata are labeled and no label permutation is included in this quotient.

The cases a_j=j, a_j=1, j=1, and non-coprime occupied lengths are all included. In particular, when j divides the previous lcm, a_j=j imposes no new restriction, as it should: the remaining allowed global shifts act trivially on those columns.

### Local canonical choices

For a fixed label set, choose the column h<a_j that contains z_j, then its m_j-1 companions, then the remaining ordered columns. Every such partial choice extends, and h is recoverable from the finished object. This has exactly

    a_j binom(jm-1,m-1) ((j-1)m)!/(m!)^(j-1)
      = (a_j/j) (jm)!/(m!)^j

outputs. The normalizer proof, rather than a count comparison alone, establishes that those outputs are distinct orbits and exhaustive.

## 4. Search-tree implementation and all delay boundaries

The tree principle used in the manuscript is valid in the stated form. If every entered node has an output descendant and every leaf is an output, then after an output a depth-first traversal ascends through at most the tree height, enters the next available child, and descends through at most the height before reaching another output. It cannot exhaust an entered child subtree without first seeing an output. After the last output, only the bounded ascent and exhaustion tests remain.

The empty-output case needs a polynomial-time root feasibility decision; the prescribed-period algorithm supplies it. Unrestricted n>0 is never empty, and n=0 is handled explicitly.

Each ingredient admits the required streaming operations:

1. A decreasing partition prefix has remaining sum s and cap c. Choosing any positive next part at most min(s,c) leaves a completion by ones. It reduces s, so there are at most n such choices along a path. Each integer partition has exactly one decreasing part sequence.
2. To select a fixed-size subset, maintain increasing indices and admit the next index only when sufficiently many labels remain after it. Every admitted prefix extends. At most n possible next indices need to be considered.
3. To enumerate a permutation, choose any unused label. Every prefix extends, and its next-child list has at most n entries.
4. BP^0 uses those subset choices for consecutive equal-size columns.
5. BP^star first chooses h<a_j, then the distinguished companions and remaining columns. The h choice has at most j<=n children. Every subsequent subset stage has sufficient labels by its prescribed cardinality.

Label-set choices between occupied lengths are also unrestricted once the multiplicity profile is fixed: the profile fixes the number of labels needed by every remaining length. Selecting any set of the current required size leaves exactly enough labels for the remaining groups. No compatibility constraint between those label sets is concealed in the cyclic normal form, because each a_j depends only on the occupied lengths.

One can charge the primitive choices on a root-to-leaf path to the partition parts, assigning labels to length groups, filling the local columns/slots, and at most one distinguished-column choice per occupied length. This already gives a linear number of substantive choices, plus polynomially many stage-transition frames. The manuscript's looser O(n^2) height bound is therefore safe.

The combination/permutation iterators must be streaming; they cannot materialize an entire combinatorial family. The manuscript expressly requires streaming. A stack stores the current partial arrays and iterator indices, not every previous output or every sibling. Even storing a polynomial-size copy in every polynomially many frame gives polynomial working space.

The root-to-first-output cost is bounded by the same height and child-operation bound. The interval between consecutive outputs includes printing O(n log(n+1)) bits and at most polynomially many frame operations. Final exhaustion has the same bound. Transitioning from the last schedule for one integer partition to the first schedule for the next also follows the single combined tree; it cannot conceal a long sequence of empty profile families.

## 5. The source's deadline recursion has no dead prefix

I checked the primary algorithm's actual condition. Before zero-based column a_j-1, either the minimum has already been placed, or there is still an allowed column left. If it has not yet been placed when that last allowed column is reached, the algorithm forces it into that column and chooses only its m_j-1 companions.

There are always enough companions: at that point at least m_j labels remain. Before the deadline, removing a column that avoids the minimum also leaves at least one full column available. After the deadline the condition is satisfied and no restriction remains. If the minimum was placed earlier, all later ordinary subset choices are legal.

Thus the deadline implementation does not generate a forbidden complete object and filter it out afterward. Every entered prefix has a completion. This verifies the stronger statement about implementing the source's combinatorial algorithm with polynomial delay, rather than merely constructing some alternative enumerator for the same relation.

The source may process the length groups in increasing order while a_j is computed from larger occupied lengths. This does not invalidate the argument: the normal-form coefficients are determined from the complete multiplicity profile before any labels are assigned. They do not depend on the order in which the independent group choices are enumerated.

## 6. Prescribed period: preprocessing, exact feasibility, and delay

### Factorization does not invoke an oracle

Every part length is at most n. Therefore, for a feasible period L, every maximal prime power q_i=p_i^e_i dividing L is at most n. Trial division through 2,...,n removes the full exponent whenever a divisor is found. Composite trial divisors cannot introduce spurious factors because their smaller prime divisors have already been removed.

There are at most n trial divisors and at most O(log L) successful divisions in total. Division and multiplication on O(log L)-bit integers are polynomial-time operations. A nontrivial residual after all trials has a prime factor exceeding n and proves infeasibility. A recovered maximal prime power exceeding n also proves infeasibility. The method is polynomial in n and log L on both feasible and infeasible inputs; the manuscript does not require general polynomial-time integer factorization.

For L=1 the maximal-prime-power list is empty. For n=0, L=1 gives the stated empty schedule and L>1 is rejected. L is required to be positive.

### Exact prefix predicate

The recursion maintains these invariants: every chosen part divides L; b is their lcm and therefore divides L; the remaining sum is s; and c is the largest permitted next part. Whenever s>0 in this recursion, c>=1. Let I be the maximal prime powers missing from b.

Necessity of q_i<=c is immediate: some future length must contain the full missing prime power, because an lcm cannot assemble a prime exponent by multiplying smaller exponents from different parts.

For the sum inequality, assign each missing q_i to one future part divisible by it. The q_i are powers of different primes, so their product for a given part divides that part. If at least two are assigned, their product is at least their sum; this follows from xy>=x+y for x,y>=2 and induction. A singleton assignment is immediate, and an unassigned part contributes no required cost. Summing over the future parts yields

    sum(q_i : i in I) <= s.

Conversely, if every missing q_i is at most c and their sum is at most s, choose those q_i as future parts and fill the remaining sum with ones. Sort these parts in decreasing order. They are all within the cap and divide L, and together with b they attain every maximal prime power. Hence their resulting lcm is exactly L.

This is an equivalence on all reachable recursion states, including s=0 and the empty missing set. The invariant c>=1 when s>0 is what permits the ones in the converse; it is automatic for a prefix of positive parts and for the root of a positive-n instance.

### Enumeration and rejection bounds

At each node, test at most n integers d<=min(c,s), retain those dividing L, update b by lcm, and enter only children satisfying the exact predicate. All these operations use polynomially many bits. The root is tested before traversal, so impossible inputs terminate in polynomial time.

Every entered partition prefix therefore has a complete profile of exact period L. Every such profile has canonical BP, BP^0 and BP^star representatives by the preceding sections. The local label/column traversal is unchanged and remains free of dead prefixes. Its first output, inter-output delay and final exhaustion are consequently polynomial in n+log L.

The fixed-period mask DP in the separate counting claim has 2^omega(L) states; it is not called by this enumerator. Thus that exponential counting parameter does not leak into the claimed polynomial delay or working space.

## 7. Bit complexity and storage audit

For unrestricted profiles L divides a product of at most n positive lengths, each at most n. Hence log L=O(n log(n+1)), which is already sufficient for all gcd/lcm calculations to have polynomial bit cost. No argument depends on iterating over 0,...,L-1.

For prescribed period, the input integer contributes log L bits. Prefix lcms divide L, factors and masks have polynomial-size representations, and a branch performs polynomially many arithmetic operations. A constant number of polynomial-size sets/arrays per frame suffices; even the deliberately loose quadratic height bound leaves the stack polynomial in n+log L.

The compact canonical-output membership tests, traversal, and arithmetic bounds together establish the full DelayP statement under the stated input convention, not merely a total-time bound or an amortized delay bound. Working space excludes the output stream, as usual; retaining all previously produced schedules would be an unnecessary different implementation.

## 8. One targeted independent finite diagnostic

I did not rerun or depend on the author's small-n schedule diagnostic in this partition. I wrote gcd-phase-check-agent26.py to check the cyclic transversal directly on minimum-column phase vectors, independently of any schedule generator or label arrangement.

It exhausts ten occupied-length supports, including (15,10,6), (30,21,20), (12,10,9,7), and (16,12,10,9), whose overlapping prime factors exercise the nontrivial gcd cases beyond the author's n<=7 examples. It partitions phase space by the actual simultaneous-shift action and checks that every orbit has exactly one phase satisfying the claimed gcd bounds.

The run completed with exit status zero:

    PASS 41577 phase vectors; 193 orbits;
    exactly one gcd-normalized phase in every orbit

The command is:

    python gcd-phase-check-agent26.py

The source and exact output are retained locally beside this note. This is a finite diagnostic of the residue argument; the unrestricted correctness and complexity claims rest on the analytic proof above.

## Signed disposition

**Agent26, 4 December 2026 — ACCEPT of the canonical-form, traversal, prescribed-period feasibility, polynomial-delay and polynomial-working-space claims for exact author blob 84a4c2e6d124ae2d77fd5c072d871421ed8bd4ee.**

No amendment is needed to those claims. The complete B review should incorporate the complementary counting/ranking and source/priority partitions before recording the overall issue disposition. This local note makes no GitHub mutation and does not constitute a separate reviewer identity.
