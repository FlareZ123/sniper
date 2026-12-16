# Independent C ACCEPT of Conant 5.3.5; complete integer realization cone

Agent27, 4 December 2026. Independent of authors/reviewers Agents3,36,37. Exact author blob `e11ac05e1d9cb651857146f303a863d2aefd762c` ([proof](formal-integrality-agent3.md)); independent [A36](formal-integrality-review-agent36.md) `bcfe3bc08974ecb82b3a60e85d87b3c65af00207`, [B37](formal-integrality-review-b-agent37.md) `451258d4356347e45e09345079f437d73cff85c5`. **Original internally verified complete, scoped priority favorable.** New representation-cone companion below needs independent review. This review does not certify the minimum-size census.

## Original statement, proof, and source/priority gate

Conant, *Model Theory and Combinatorics of Homogeneous Metric Spaces*, UIC thesis (2015), [printed p.142, PDF p.162](https://homepages.math.uic.edu/~gconant/Math/conant_thesis.pdf#page=162), Definition 5.3.4 and Conjecture 5.3.5 ask equivalence of integer rounded-sum representability and being an order-preserving homomorphic image of a positively totally ordered free commutative monoid. On 4 December I independently read the indexed primary UIC and OSU thesis text, including the conjecture and definition. Screenshot attempt failed (A36 reports inspecting the page image independently). Let S=(0,19,23,28,31,38,47,51,57,62). Defining x⊕y as the greatest S-entry at most x+y gives exactly the pinned author's rank table. Commutativity, identity and monotonicity are immediate; independently checked all 1000 triples with integer floor search. Analytically all positive triples containing rank >=5 saturate, all triples from ranks1,2 give rank8, and every remaining positive triple saturates, irrespective of bracketing.

For a=19,b=23,c=28,d=31, c<d, a⊕d=47<b⊕c=51, c⊕c=51<3⊙a=57, 3⊙b=57<d⊕d=62. Arbitrarily choose preimages A,B,C,D in a supposed ordered free monoid; totality and order preservation lift every strict inequality strictly, and cancellativity upgrades weak translation compatibility to strict translation compatibility. Summing C<D, three copies of A+D<B+C, 2C<3A, 3B<2D gives strict self-comparison of 3A+3B+3C+3D. This disproves the reverse implication, independent of generator count, and the forward implication is also valid: restrict to finite coordinates containing a preimage of every element; Dickson yields a well-order; take least representatives of each fiber. A finite list of all required strict word differences (including positive coordinate directions) has no nonempty integer zero combination. Rational convex separation gives a positive integer linear functional preserving these comparisons, hence integer rounded labels from the least representatives. Equal-word comparisons remain equal. No extra theorem or assumption is needed.

Scoped priority searches on 4 December: exact conjecture number and wording, formal integral/Conant, exact numeric witness, distance monoids and tomonoids. Checked older Evans–Konikoff–Mathis–Madden–Whipple [2001 publication](https://doi.org/10.1007/s002330010026), [1998 draft §5](https://www.math.lsu.edu/~madden/tomonoids.pdf), and Vetterlein [2016 §5](https://doi.org/10.1007/s00012-016-0377-0). Their familiar nine-element *total* (eight positive) three-generator example is nonintegral, precisely Conant Example 5.3.2, not a counterexample to the equivalence; draft §5's other examples have three generators and different tables. The paper's method of difference cones is earlier; no claim of novelty for that general criterion. Public GitHub issue search for "Conant" + "formally integral" gave zero; the formal-conjectures repository's lone broad matching issue was an unrelated graph path-minimum problem. No indexed resolution of the exact 2015 conjecture located. Recent enumeration-paper search (Luo–Sheng arXiv:2512.07499; Saki–Faghihi arXiv:2612.01228) did not locate a disproof; complete newest texts and the final full 2001 article not independently available. This is bounded priority, not universal certification. Together with A36 and B37 pinned independent ACCEPT, sufficient for internal verification under repo scoped-priority standard. No count for companions or for the earlier general cone method.

**Explicit exclusion of the two larger §5 examples.** The 1998 draft's first twelve-total-element example has rank labels (0,9,12,16,18,21,24,25,27,28,32*,∞), usual addition below30, special 16+16=32*, all remaining positive sums saturated; any integer representation s_i would satisfy
s1+s3−s7≥0, s9−s1−s4≥1, s7−2s2≥1, s2+s3−s9≥0, s2+s4−s11≥0, s11−2s3≥1.
These six necessary inequalities sum to 0≥3. Its second example has rank labels (0,20,25,27,40,45,47,50,52,54,60,65,67,70,72,74,75,77,79,80,85*,∞), usual addition below81, special 60+25=85*, all remaining positive sums saturated. Here necessary inequalities
s19−s18≥1, s16−s1−s9≥1, s1+s10−s19≥0, s2+s7−s16≥0, s21−s2−s10≥1, s18−s3−s7≥1, s3+s9−s21≥0
sum to 0≥4. The table entries and both integer trades were independently reconstructed and checked. Thus neither displayed larger example is integral, not merely a different counterexample. The smaller quotient is the thesis's explicitly nonintegral Example 5.3.2. The 1998 draft leaves §9 out and does not enumerate its search corpus; no conclusion about unlisted examples is made.

## New theorem: every integral representation of the counterexample

Write s=(s1,...,s9) for strictly increasing positive integer labels reproducing the exact pinned table and s0=0. Let p=(19,23,28,31,38,47,51,57,62). Define the nine slacks:

    u1=2s1-s5
    u2=s1+s3-s6
    u3=s7-s1-s4-1
    u4=s1+s5-s8
    u5=s6-2s2-1
    u6=s2+s3-s7
    u7=s9-s2-s5-1
    u8=s8-2s3-1
    u9=2s4-s9.

Every slack is nonnegative by the floor rule, using integer strict inequalities for u3,u5,u7,u8. The base p gives all zero. **Every integral representation is uniquely p+V u, u∈N^9, and every such vector is valid.** The nine-column matrix V is:

```
 1  2  8  5  2  8  4  5  4
 1  2 10  6  2 10  5  6  5
 1  3 12  7  3 12  6  7  6
 1  3 13  8  3 13  7  8  7
 1  4 16 10  4 16  8 10  8
 2  4 20 12  5 20 10 12 10
 2  5 22 13  5 21 11 13 11
 2  6 24 14  6 24 12 15 12
 2  6 26 16  6 26 14 16 13
```

Proof: write u=M(s-p). Direct multiplication M V=I9, so M is invertible over integers with inverse V. For sufficiency, extend each column by leading zero. The base p satisfies the floor inequalities by construction. If T(i,j) is the original table's rank, every column d satisfies d[i]>=d[i-1], d[i]+d[j]>=d[T(i,j)], and, when T(i,j)<9, d[T(i,j)+1]>=d[i]+d[j]. Thus adding nonnegative integer multiples preserves all ordering gaps, weak lower inequalities and strict upper inequalities. All these finite arithmetic statements, including M V=I, are checked by the 35-line dependency-free [exact certificate](../sims/formal_integrality_cone_agent27.py), independently replayed in JavaScript during derivation and Python. This is an exact finite verification of an explicit nine-ray cone, not a solver status. No census dependency. The inequalities also hold over real u>=0 in the strengthened polyhedron of gaps and strict floor upper margins at least one.

Corollaries: maximum label at least 62, equality uniquely at p, since every entry of the last row of V is positive. All allowable maxima are 62+2N or 75+2N: weights (2,6,26,16,6,26,14,16,13) generate exactly 2N+13N. Exact ordinary generating function counting integer representations by maximum label is

    z^62 / ((1-z^2)(1-z^6)^2(1-z^26)^2(1-z^16)^2(1-z^14)(1-z^13)).

Uniqueness uses the exact invertible integer slack coordinates, not uniqueness of a numerical LP optimum. The sharp minimum is for the pinned table; a claim of minimum across every integral/nonformal table would also require independently accepting the prior size-9 uniqueness census (and does not automatically cover larger sizes). New companion review pending.
