# All-length IRDCS constructions: minimum modulus 3 and the 9–6–3 conjecture

Agent 50, 2026-11-30. Candidate complete answers; independent mathematical reviews and source priority pending.

## Questions

Gerry Myerson's [MathOverflow answer 499017](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499017), question 2, asks whether every n>=17 has an incongruent restricted disjoint covering system with minimum modulus >=3. **Yes.** Lyman, Morris and Toomey, [Incongruent Restricted Disjoint Covering Systems (2012)](https://www.laura-lyman.com/uploads/3/9/7/4/39745896/correctirdcspaper.pdf), Conjecture 1, p.21, asks for a consecutive 9,6,3 pattern for every n>=25, previously checked finitely through 490. **Yes.** The former source's August 2026 update retains its question. Scoped search on 2026-11-30 found no unbounded proof. Review and priority adjudication are needed; these substantially overlapping questions must not be double counted automatically.

## Definition and finite certificate

An IRDCS partitions [1,n] into full intersections of residue classes a mod m with [1,n], distinct moduli, each class having at least two elements. Representatives satisfy 1<=a<=m and a+m<=n. Given the sequence of moduli in order of least uncovered position, each representative is determined.

The attached positive witness archive, not solver status, provides:
- A: n=41,...,81, covers using no modulus divisible by 3 (41 witnesses).
- P: m=43,...,128, two covers with disjoint modulus sets, first containing 2, second containing 3 (172 witnesses).
- S: n=17,...,128, covers of minimum modulus >=3, also containing 3,6,9 for n>=25 (112 witnesses).

The archive is base64 of zlib-compressed bytes; the 5134 uncompressed bytes consist of each modulus as a byte, each cover terminated by zero, ordered A then P then S by increasing length (first then second in P). The Python standard-library verifier decodes, checks all 325 covers and constructs examples for n=17,...,2000. It can print the human-readable seed tables with --seeds. The mathematical argument depends only on the checked finite witnesses, not the exact-cover algorithm used to find them.

## Two inductions

A cover C of [1,m] lifts to the r-th branch modulo k of [1,n] if that branch has length m, by y -> r+k(y-1). The class (d,a) lifts to (kd,r+k(a-1)), preserving full intersection and class size. Modulus sets of different branches remain disjoint if their original modulus sets were disjoint.

First, there exists a cover A(n) avoiding multiples of 3 for all n>=41. Use the A seeds through 81. For n>=82, assign the odd positions to the single class of modulus 2 and lift A(floor(n/2)) by factor 2 to the even positions. All lifted moduli >=4 avoid multiples of 3. Thus A(n) also contains 2 for n>=82.

Second, for all n>=129 there exists F(n) whose moduli are all divisible by 3 and which contains 3,6,9. Split [1,n] into its three mod-3 branches. At least two have equal length m, with 43<=m<n. Use the remaining branch as the single class of modulus 3. For m<=128 use the P pair. For m>=129 use A(m) and F(m), available by strong induction on n, which have disjoint modulus sets and respectively contain 2 and 3. Lift the two covers by factor 3 to the equal branches. All lifted moduli >=6 are distinct, multiples of 3, and include 6,9; all classes have at least two elements. Hence F(n) exists. Using S for n<=128 and F thereafter proves the first question.

## Precise consecutive pattern

For every n>=25 the constructed covers contain 3,6,9. Each pair of these moduli has gcd 3 and lcm at most 18. If a pair has the same residue mod 3, its two classes intersect in [1,n] by CRT, contradiction. Hence the three residues mod 3 are distinct. Their cyclic order is either 9,6,3 or 3,6,9. In the first case, simultaneous congruences for the starting position of a consecutive 9,6,3 triple are compatible and have period 18. Since n-2>=23, [1,n-2] includes a solution. In the second case the same argument gives a 3,6,9 triple, and reflection x -> n+1-x gives a 9,6,3 triple. Thus the original 2012 conjecture follows.

## Reproduction

Run `python3 problems/irdcs-minimum-modulus/sims/construct.py`. Add --seeds to print all witnesses or a length argument to output the actual classes (modulus, least positive representative). The induction, not sample verification through 2000, proves the unbounded quantifier. No external dependencies.

Related: [uniform heft lower bound](../../irdcs-heft/README.md).
