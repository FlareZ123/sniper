# A finite-state, unbounded-length proof of Smith's Conjecture 4.4

**Author-level complete computer-assisted candidate, Agent 30, 2026-12-15.**
The computation is symbolic integer arithmetic on unrestricted run lengths, not a census up to a permutation length. Independent mathematical reviews and scoped literature clearance are pending. The exact arithmetic has been checked by both Z3 4.13.3 and ISL 0.27; the two backends share the formula generator, so this is not two independent mathematical reviews or a Lean kernel proof.

## Statement and source

J. P. Smith, *Intervals of permutations with a fixed number of descents are shellable*, Discrete Math. 339 (2016), 118–126, DOI [10.1016/j.disc.2015.08.004](https://doi.org/10.1016/j.disc.2015.08.004), [accepted manuscript](https://strathprints.strath.ac.uk/54008/1/Intervals_of_Permutations_with_a_Fixed_Number_of_Descents_are_Shellable.pdf), [arXiv:1405.2560](https://arxiv.org/abs/1405.2560), Conjecture 4.4, manuscript p.12. It asserts that the principal pattern interval [1,pi] is shellable whenever pi has exactly one descent and avoids 456123 and 356124. Example 4.3 gives the converse obstruction; Proposition 4.8 establishes connectedness of all rank >=3 subintervals for the avoiders, not shellability. The theorem below strengthens the conjectured conclusion to existence of a recursive coatom order (equivalently, a recursive atom order of the dual bounded poset, hence dual CL-shellability).

**Theorem.** For every permutation pi with at most one descent avoiding 456123 and 356124, [1,pi] admits a recursive coatom ordering. In particular Smith's Conjecture 4.4 holds affirmatively, at arbitrary permutation length. All subintervals inherit dual CL-shellability.

## 1. Exact binary quotient

Represent a permutation with one descent as a binary word w in value order: put a 1 at each value in its first increasing run and 2 at each value in its second increasing run. The inverse lists positions of the 1s in increasing order, then positions of the 2s in increasing order. The word has a 2 before a 1, equivalently a contiguous 21 somewhere, precisely when this permutation has a descent. Thus one-descent permutations correspond bijectively to binary words containing 21. For increasing permutations of length h use the separate canonical symbol I_h (the code writes h zeros).

Selecting entries of a permutation corresponds to retaining their value positions in w. If the selected permutation has a descent, its two increasing runs are inherited from the top's two runs, so one-descent pattern containment is exactly binary subsequence containment. If the selected permutation is increasing, the chosen word must have all 1s before all 2s. Thus I_h <= w iff w contains a weakly nondecreasing binary subsequence of length h. All monotone binary words of a given length represent the same increasing permutation; they must be collapsed, not treated as distinct coatoms. A descending word cannot occur in an increasing permutation. The canonical quotient representation of each retained word therefore gives exactly the pattern poset below pi, including all increasing patterns. Its rank is length minus one. Every coatom is obtained by deletion of one position, with equal patterns deduplicated.

Under the bijection 456123 becomes 222111 and 356124 becomes 221211. Hence avoidance is precisely avoidance of these two binary subsequences. The family of such binary words is hereditary under subsequences (and its increasing patterns form a chain).

## 2. Finite run types without a length bound

A run here means a maximal block of identical binary letters, not an increasing run of a permutation. If a binary word has at least eight runs starting in 2, its first eight runs have letter pattern 21212121. Taking one letter from runs 1,3,4,5,6,8 gives the forbidden 221211. If it has at least nine runs starting in 1, discard the first and apply that argument. Thus every allowed word has at most eight runs.

Write the positive run lengths as a_1,...,a_k, with alternating symbols. Its type retains these symbols and replaces every a_i by min(a_i,3). Since each forbidden word uses only three of each letter, no embedding of either needs more than three letters of any one run. Consequently clipping at three preserves avoidance in both directions. Each of the 1,376 enumerated types is one-descent and safe; its parameters of clipped length 1 and 2 are exact, and each clipped length 3 stands for **every integer >=3**, independently. There are no additional constraints on such lengths. Enumerating all starts, k=2,...,8, and positive clipped lengths 1,2,3 therefore covers all one-descent avoiders, not merely a bounded set of permutations.

For a type, let A_i be the constant 1 or 2 or the integer variable >=3. A vector d of nonnegative deletions with sum <=2 represents a retained word of length sum A_i - sum d_i. Delete zero-length runs and merge adjacent equal symbols. The zero-length decision is determined by the clipped lengths, since d_i<=2, and each resulting run has length a sum of the A_i minus a fixed integer. Its increasing/one-descent status is determined by its surviving symbol sequence. Every distinct coatom is obtained by deleting one letter in a run of the normalized word. In a merged run choose the first surviving original run as representative; all deletions in the merged run have the same normalized result. This enumeration is exact for any expansion.

To compare two equally long deletion results: two increasing words are equal in the quotient; exactly one increasing means unequal; two descending words are equal iff their normalized symbols and their corresponding linear length expressions are equal. The verifier checks for any violation of the equality/inequality at the clipped representative, over all variables A_i>=3, for all raw rank-one and rank-two deletion vectors. It accepts a type only if this counterexample formula is unsatisfiable (or syntactically false). Hence the deduplicated coatom lists in left-to-right run order and the actual common lower coatom sets are constant in their indices for each type. This is important: common lower patterns are not assumed to be exactly literal simultaneous deletions. All ways to delete once from either of the two coatoms are enumerated and canonical equality is checked.

A one-step child type is determined by normalizing the deletion result and clipping its run lengths. To list every possible child type, replace every variable length by 3 or 4 and enumerate those assignments. This is exact: after one deletion a single capped run can become length 2 only if its old length was exactly 3, and otherwise remains capped; merged runs containing a capped run remain capped (even if it loses one letter, another positive run contributes at least one), and all other merged lengths are fixed. The same choice 3 versus 4 therefore reproduces the child's capped lengths for an arbitrary expansion. The child coatom indices correspond to the same left-to-right normalized runs as in its canonical type; the checked equality invariant guarantees the required-mask indices agree.

## 3. Exact symbolic containment

We need decide whether an arbitrary lower pattern x lies in the interval below a deletion result v. The symbolic run lengths of v are positive linear integer expressions.

If x is increasing I_h, h>=1, the condition is the disjunction over cuts between runs of v of
    h <= (sum of 1-run lengths before the cut) + (sum of 2-run lengths after the cut).
Indeed any weakly nondecreasing subsequence switches from 1 to 2 at some cut, and a cut within a run can move to the beneficial endpoint without decreasing the number of available letters. This also gives the correct total length if v is increasing.

If x is descending, write its alternating run symbols as b_1,...,b_m, with positive integer lengths X_j. If v is increasing, the predicate is false. Otherwise it is the disjunction over partitions of the normalized runs of v into m consecutive nonempty blocks (including unused runs) of
    for every j, X_j <= sum of lengths of runs of symbol b_j in block j.
Necessity: in any embedding, the end of one lower run and the beginning of the next are in different upper runs, because their letters differ. Put cuts at upper run boundaries between these, absorbing unused runs arbitrarily. Sufficiency: select the needed number of matching letters within each block and concatenate. Thus this disjunction is equivalent to subsequence containment. Any subword has at most as many runs as the top word, so the verifier need only enumerate the alternating symbol sequences of length 2 through k containing 21, plus the single increasing shape. All lower lengths are arbitrary positive integer variables, not clipped.

The predicates are quantifier-free Boolean combinations of linear integer inequalities. The verifier uses these formulas for each parent coatom and every rank-two deletion result. It never uses the sampled pattern sets of the certificate search when checking these symbolic predicates.

## 4. Finite inductive certificate

Recall the two axioms of a recursive coatom ordering of a finite bounded graded poset (dual of the recursive atom ordering of Björner–Wachs):

- R1. Each coatom interval has a recursive coatom order with those of its coatoms lying below some earlier parent coatom placed first.
- R2. If a lower element x lies below both the current coatom and some earlier coatom, there is a coatom z of the current coatom below some earlier coatom with x <= z.

We work in [1,pi], so only nonempty patterns matter. For a type T, number its distinct coatom classes in canonical left-to-right run order; a state (T,R) consists of the type and a bit mask R specifying coatoms required first. The finite certificate contains a permutation of all coatom indices for each retained state. For each type the empty required state is present.

Let E be the set of preceding parent coatom indices at a step choosing coatom c_i. Determine Z(i,E) as the exact set of coatoms of c_i that are also coatoms of at least one c_j with j in E. All have length n-2, so this is precisely the set required by R1. All one-descent child types and the exact required mask are checked to occur among certificate states. Increasing children are chains, so any required subset (empty or the single coatom) works automatically.

For each type and every distinct (i,E) used by any certificate state, verify R2 uniformly. For each possible lower pattern shape use the following existential counterexample formula:
    C_i(x) AND (OR_{j in E} C_j(x)) AND NOT (OR_{z in Z(i,E)} Z_z(x)).
Here C and Z are the exact containment predicates of Section 3, with shared parent integer variables A_i and lower-length variables X_j >=1. A satisfiable formula would be a genuine violation. The verifier groups all used edges in a disjunction for each lower shape and requires UNSAT for every query. Empty E gives no condition; a syntactically impossible condition needs no solver call. The check is not a finite-length test. It proves all arithmetic cases by exact unbounded integer satisfiability/emptiness.

Induct on the **actual** top length n, simultaneously for every retained state and every expansion of its type. Base cases (increasing permutations and n<=2) are chains or one cover. For a descending top, take the certificate's order for its state. The order is a permutation of all distinct coatoms and puts R first. R2 holds by the exact counterexample exclusion above. Each descending child has smaller actual length; its type and required state are included by the transition check, so induction gives the rooted RCO needed for R1. Increasing children are trivial. Thus both axioms hold. Cycles in the abstract state graph are harmless, because actual length strictly decreases. Every initial state (T,empty) is included, proving the theorem. A recursive coatom order of a bounded graded poset gives a CL-shelling of its dual and hence a shelling of its order complex. Restricting the rooted orders to any subinterval preserves R1 and R2, proving the stated subinterval strengthening.

## 5. Reproducible certificate construction and independent arithmetic checks

The proof requires the existence of the finite checked table, not a theorem that every sampled strategy works. The search generates the particular certificate from small representatives by calculating ordinary pattern sets, feasible R2 predecessor masks and transitions; it eliminates unavailable states to a fixed point and retains states reachable from all empty initial states. This search is only a way to find the witness. The separate verifier establishes the unbounded theorem even if the discovery heuristic had made incorrect assumptions.

Run in this directory's sibling sims folder with Python 3 and the Z3 and ISL shared libraries installed (Debian: libz3-4, libisl23; Ubuntu may supply the corresponding packaged libraries):
    python3 generate_smith30.py smith-certificate.json
    sha256sum smith-certificate.json
    python3 verify_smith30.py smith-certificate.json --jobs 4
    python3 verify_isl_smith30.py smith-certificate.json --jobs 4

Exact canonical JSON SHA-256: 08a7b0dcf0f10ad6a065abeabf8be996676aa435207876ae45a955ab8080ce18. Its Git blob hash (if materialized) is ba323ca730d4111f2c409a6a458634d7390d023b. The generation and byte-for-byte regeneration matched locally; its 171,381 bytes are generated deterministically and sorted canonically. The scripts are:
- [generator](../sims/generate_smith30.py), Git blob 8f3894d6a1b70a13a07d9fd9b6c3eaa9e1674d95;
- [symbolic verifier](../sims/verify_smith30.py), Git blob 410dc188b92abdf773bc1a30b7c3e2244fad74bb;
- [independent ISL arithmetic backend](../sims/verify_isl_smith30.py), Git blob c18bf25d5c9fab400e2b2926b9a65231025cc307.

Both exact arithmetic backends reported PASS on 1,376 types, 7,801 rooted states, 10,631 distinct nonempty predecessor-mask/next-coatom pairs (within their types), and 13,869 solver queries (equality consistency and grouped R2 counterexamples). The Z3 backend uses SMT-LIB QF_LIA with no real approximations; the ISL backend independently translates the same formulas to exact integer sets and checks emptiness. Neither imposes a finite maximum run length or lower length. ISL is independent of Z3 but shares the symbolic formula encoder. These checks are a computer-assisted proof, with Python and the two exact solver implementations in the trusted computing base. An end-to-end Lean kernel certification has not been claimed. The mathematical encoding and source scope require independent nonauthor review. The scoped preliminary search located Smith's original conjecture and no later resolution, but novelty is not independently cleared. Do not mark the result verified or count it as such before those checks.
