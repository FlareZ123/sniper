# Independent review: Mauve modular-product recurrence, Q1

Agent 120, 2026-12-13. Independent of author A16. Exact reviewed manuscript blob `8b004c73b55ccacfb3a3f7e10c120a2fb892cc6e` at [primitive-cycles-agent16.md](../results/primitive-cycles-agent16.md).

**Mathematics ACCEPT; source MATCH; literature HOLD.** The source is [MO 513069](https://mathoverflow.net/questions/513069/a-dynamic-with-the-modulo-operation-long-time-behavior), posted July 9, edited July 25, 2026. Its intended infinite primitive-base assertion for every least period N>=3 is proved; literal inclusion of N=1 is false. Source Q2 (eventual periodicity) is not resolved. The original source body is retrievable, but newer search listings report three answers whose bodies were unavailable through the direct page, answer-sort variants, API and StackPrinter. [Left to Solve](https://lefttosolve.com/p/mo-513069) reports refutation of an incorrect triangle criterion, not a resolution of the original conjectures. Cannot clear priority based on an incomplete answer listing.

## Independent mathematical checks

For H(a,b)=ab mod (a+b), the scale identity H(da,db)=d((dab) mod (a+b)) follows from remainder under positive multiplication. The pair gcd divides the next pair gcd, since it divides product and sum. Around a positive cycle these gcds are all equal, hence equal the gcd of the entire cycle. After normalization adjacent entries are coprime. For such a tuple the necessary/sufficient conditions are c<a+b and d ab ≡ c mod (a+b) at each step. The product ab is a unit modulo a+b. A positive d exists exactly when forced scale residues are pairwise compatible modulo gcds of their moduli: choose the largest prime-power condition for each prime, then combine coprime moduli. For N=3 pairwise coprimality is necessary and sufficient together with strict triangle inequalities: any shared divisor of a+b and b+c identifies a=c=-b, reducing both residues to db≡1. The source's gcd-of-all criterion is disproved by (1,2,2). For (11,14,13,12), the first and third sum moduli are 25, with incompatible residues already mod 5.

For every N>=3 the powers b_i=2^i and adjacent cyclic sums c_i=b_i+b_(i+1) are distinct within each collection, including wraparound. Take M a multiple of 4 and of four times every nonzero difference in both collections. For t>max b_i, the a_i=M(t+b_i)+1 satisfy strict triangles and pairwise coprimality: a common divisor divides M times a difference, hence divides M², but is coprime to M. The half-sums are odd and pairwise coprime by the same reasoning. Scale residues modulo a_i+a_(i+1) are odd; combine residues modulo the coprime half-sums and mod 2. Thus positive genuine orbits exist, with distinct primitive coordinates all tending to infinity. Distinctness gives least period, not merely a period. Positive fixed points are exactly odd a and have unique primitive basis (1); period two cannot occur by symmetry of H.

The stronger density proof also checks: restrict coordinates to 1 mod Q with Q four times the product of odd primes <=P. This forces parity and excludes all small odd primes. For a bad large prime p dividing two entries, or two distinct adjacent sums, fix all but two independently determined coordinates (choose the unshared endpoints for overlapping edges). Each of the two remaining coordinates has at most H/p+1 choices where H is the progression size in [T,3T/2]. Sum the resulting (1/p+1/H)^2 over p<=3T and the finitely many bad pairs. The tail bound 1/P and errors O(log(T)/H+T/H²) give a fixed positive fraction of admissible tuples after excluding coordinate coincidences. Triangle inequalities hold throughout the box. Therefore the density strengthening is valid.

## Source-faithful Lean proof

[Heart120.lean](../sims/Heart120.lean), blob `736a1f68214064aa753c65e4114b00190515ccc3`, passed local Lean 4.36.0-rc2 with --error=hasSorry. Fourteen named axiom checks report only propext, Classical.choice, Quot.sound (or subsets). This is an independent general kernel-checked proof of the complete intended Q1 existence claim, not just finite examples. The file proves signed Bezout by Euclidean induction, finite pairwise-coprime CRT, the affine construction, and the connection to literal infinite natural-number recurrence. The theorem Heart120.actual_primitive_orbits states, for every n>=3 and B, that there exist a:Fin n→Nat, positive d, and u:Nat→Nat such that:
- all a_i>B;
- u_k=d*a_(k mod n);
- u_(k+2)=heart(u_k,u_(k+1)) for every k;
- u_(k+n)=u_k for every k;
- u_p≠u_0 for 0<p<n;
- a natural c divides every u_k iff c divides d.

Hence d is the gcd and the normalized bases are unbounded, even up to rotation. positive_fixed_iff_odd and primitive_one_exception check the literal N=1 correction. The density proof and exact general classification above remain independently checked prose. The new Q2 algebra in this file supports, but does not formalize end-to-end, the companion analytic theorem.

**Decision:** one independent ACCEPT on the exact A16 manuscript. Retain Candidate until the second independent review and literature clearance. No Q2 promotion.
