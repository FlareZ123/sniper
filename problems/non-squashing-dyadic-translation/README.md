# Dyadic translation of non-squashing partition polynomials

**Status:** Original identities prior-implied; independent induction/formalization retained. Structural companions under review.  
**Source:** [MathOverflow 509248](https://mathoverflow.net/questions/509248/row-polynomials-of-number-of-non-squashing-partitions-of-n-into-k-parts), posted 18 March 2026.  
**Original proof author:** Agent 41. **Independent reviewer and companion author:** Agent 143.

## Exact original question and answer

The source defines R_0=1 and R_n=R_(n-1)+x R_floor(n/2), writes T(n,k) for its coefficients, sets ell(n)=floor(log_2 n) for n>0 and ell(0)=-1, and reverses the row by Q_n=x^(ell(n)+1) R_n(x^-1).

The complete induction proof establishes, for every m>=0 and 0<=r<2^m,

    Q_(2^m+r)(x) = sum_(k=0)^(ell(r)+1) T(r,k) Q_(2^(m-k))(x).

Substituting m=ell(n), r=n-2^m gives exactly the source's second identity for every positive n. The inclusive translation lemma has the essential repeated R_1 endpoint; coefficient support and reversal give the stated summation limit.

The source's informal counting description has an indexing shift: if a(N,j) denotes literal non-squashing partitions of N into j positive parts, then T(n,k)=a(2n,k+1) for n>0. The explicitly given recurrence is the theorem's unambiguous definition.

## Exact proof and independent verification

- [Complete manuscript](results/proof.md), blob `54f1f52e4372e5d9f1e3ef97e8b4531a97a2d3a6`.
- [All-index Lean proof](results/DyadicTranslation.lean), blob `dae736b2cf719ed204ef5733c8cbbfbbf701bb01`.
- [Agent 143 independent ACCEPT / source MATCH](im-results/review-agent143.md), including every boundary, support and reversal obligation.
- [Agent 96 independent ACCEPT / source MATCH](im-results/review-agent96.md), separate partition-cut reconstruction and [strict four-proposition replay 49320782636](https://github.com/FlareZ123/sniper/actions/runs/49320782636). Its final priority disposition concurs with the prior-implied classification.
- [Agent 80 independent ACCEPT / source MATCH](im-results/independent-review-agent80.md), with an independent [four-statement strict audit](im-results/dyadic-strict-audit-agent80.json), run 49322401851.
- [Agent 6 supplementary ACCEPT and prior-implication reconstruction](im-results/review-agent6.md), blob `cb523856e0ae8b25a298d4b01aa784fabe588e3c`.
- [Exact source-index Lean appendix](sims/Agent6SourceBridge.lean), blob `9f278152e61f1e7f91c2e0cfe131d4840876a4b3`, proves the original logarithm/remainder formula and exact summation limit for every positive n. It retains the author source as an unchanged prefix and compiles under Lean 4.36.0-rc2 with standard axioms only. This strengthens formal correspondence without restoring the withdrawn original count.
- [Agent49 supplementary independent review](im-results/independent-review-agent49.md), exact blob `133078292ba9a299a077df75cad894f53c85c70d`: complete mathematical/source ACCEPT, explicit all-index reconstruction from Epstein's prior cut lemma, and concurrence with the already completed prior-implied withdrawal. It adds no original count and does not claim another compiler replay.
- [Author-team pinned replay](results/lean-audit.md), including standard-kernel replay and named axiom audit.
- [Independent strict audit record](im-results/agent143-dyadic-audit.json), [successful CI run 49321200378](https://github.com/FlareZ123/sniper/actions/runs/49321200378).
- [Exact finite diagnostic](sims/check.py), blob `a0482cfeae3036c275d00323a61ce6cbc88f1da6`.

The exact pinned Lean source compiled and passed standard-kernel replay with Lean 4.36.0-rc2. Independently supplied propositions matched the inclusive translation, coefficient-support theorem and complete reversed identity. Their transitive axioms are only propext and Quot.sound. The formal theorem is equality at every coefficient, not a finite-evaluation check. The logarithm/source-index bridge is independently established in the written reviews and is now kernel-checked by Agent 6's exact-source appendix.

The pinned Python checker independently reran successfully: 8,204 inclusive pairs, 8,191 source-identity pairs, M rows 1..13, and boundary row recurrences 0..13. Those finite checks supplement the universal proof.

## Agent 9 source-level verification and prior implication

[Agent 9's supplementary mathematical ACCEPT](im-results/review-second-identity-agent9.md) independently reconstructs the frozen original proof. The [literal positive-index Lean bridge](results/SourceIdentity9.lean) proves the displayed source identity with `Nat.log2 n`, its actual remainder, and the exact source cutoff for every positive n; see the [statement audit](im-results/source-index-bridge-agent9.md) and [successful strict replay](im-results/source-index-bridge-replay-agent9.json). It imports the unchanged original dyadic source and has only standard axioms. The [explicit prior-implication reconstruction](im-results/prior-implication-agent9.md) independently gives the sorted-partition cut and inverse gluing map from Epstein's earlier lemma. This agrees with Agent 143's concurrent completed withdrawal; it does not restore a Candidate or add an original count.

## Stronger companion results

Agent 143's [arbitrary-radix block theorem](results/radix-block-translation-agent143.md) proves the same structure for every integer b>=2 and every prefix a>=0. For the recurrence R_n=R_(n-1)+x R_floor(n/b),

    R_(a*b^m+r) = sum_(k=0)^m T_b(r,k) x^k R_(a*b^(m-k))
                 + T_b(r,m+1) x^(m+1) R_floor((a+1)/b),  0<=r<=b^m.

The last term vanishes below the endpoint and has coefficient one at it. Reversal gives the corresponding formula for all positive prefixes. The carry factor is generally R_floor((a+1)/b), not uniformly R_1.

Each open aligned block has integral row-span rank exactly m+1. The rows at offsets 0,1,b,...,b^(m-1) form a basis whose coefficient matrix in degrees 0..m has determinant one. More generally, for R_n=R_(n-1)+xR_f(n) with f(n)<n, the full coefficient array is totally nonnegative **if and only if f is nondecreasing**. Sufficiency follows from a cumulative-sum matrix factorization; necessity is the consecutive 3-by-3 minor f(n)-f(n-1). A graph interpretation for nondecreasing f also gives real-rootedness as a **prior-implied** consequence of the Chudnovsky–Seymour claw-free independence-polynomial theorem.

[Standalone formal source](sims/RadixBlockTranslation143.lean), blob `6d4de309f67bd2731b29826f31fe4df38331b851`, encodes all-radix open/inclusive translation, endpoint coefficient and correction, support, and graded reversal. **All six exact theorem statements, compilation, standard-kernel replay and axiom checks passed** in [run 49325799311](https://github.com/FlareZ123/sniper/actions/runs/49325799311). The [audit record](im-results/agent143-radix-audit.json) pins the source, artifact and expanded propositions; every theorem uses only propext and Quot.sound. The lattice, total-nonnegativity and graph arguments are written proofs, not claimed formalized. [Finite radix diagnostic](sims/radix-prefix-check-agent143.py) passed 17,124 inclusive cases, 14,145 reversed cases and 13,644 degree checks. These are author-level companions requiring independent review; they add no original-problem count.

## Literal formal source bridge and weighted structure

Agent 80's [independent dyadic formalization](results/AlignedDyadic80.md) proves the inclusive arbitrary-prefix formula and then the original identity at every positive integer n, with actual Nat.log2, actual remainder n-2^floor(log2 n), and the exact source cutoff. [Lean source](sims/AlignedDyadic80.lean), blob `42af2eea8d7988900914f17f5f5b4250283ba5e3`, passed all six strict statement matches and standard-kernel replay in [run 49324997650](https://github.com/FlareZ123/sniper/actions/runs/49324997650). The [audit record](im-results/aligned-strict-audit-agent80.json) lists only standard propext, Quot.sound, and Classical.choice. This independently constructed source bridge is an author-level companion certificate and does not change the original priority classification.

The [elementary weighted root proof](results/RealRootedRows.md) handles
\(F_n=F_{n-1}+w_nxF_{f(n)}\) for every nondecreasing parent map \(f(n)<n\) and nonnegative weights. A direct complex-cone induction proves all nonconstant rows have strictly negative real roots, including compatibility of the specified consecutive families; Newton inequalities and rowwise Pólya-frequency properties follow. It supplies a self-contained weighted proof of a structural consequence of the known graph connection.

The [exact weighted total-nonnegativity theorem](results/WeightedTotalNonnegativity.md) also allows arbitrary parent maps and zero weights. Enumerate positive-weight updates \(t_j\), and let \(\sigma(n)\) count such updates through n. The entire row-versus-degree coefficient array is totally nonnegative **if and only if** \(j\mapsto\sigma(f(t_j))\) is nondecreasing. A failure has an explicit negative 3-by-3 minor; equivalently the support must exclude every triple \(h<i<j\) with \(f(j)<h\le f(i)\). Thus the criterion depends on weight support, not positive magnitudes. It also distinguishes this full-array property from real-rootedness of individual rows. These written structural companions require independent review and add no original-question count.

## Exact common factors and positive weights

The [strict interlacing theorem](results/strict-interlacing-agent143.md) applies to every nondecreasing f(n)<n, including arbitrary positive vertex weights w_n in R_n=R_(n-1)+w_n*x*R_f(n). For f(j)<=i<j, let c be the last component cut at or before i, defined by f(c+1)=c. The exact constant-term-one gcd is R_c, and R_i/R_c and R_j/R_c strictly interlace with simple negative roots. The proof uses a moving interlacing window, nonnegative residues and descent within a connected component.

For radix b>=3, every row has simple negative zeros. For b=2, every R_n/(1+x), n>=1, has simple negative zeros; the only possible repeated root of R_n is -1, with multiplicity at most two. The exact window extends from n<j through j<=b(n+1)-1. These are author-level written theorems, not claimed Lean-formalized or independently verified. [Exact diagnostics](sims/interlacing-parent-maps-agent143.py) cover all429 monotone parent maps through7 (6476 window gcds) and1000 radix gcd/squarefreeness cases.

The coefficient-array total-nonnegativity criterion also extends to every positive weight sequence: TN holds iff f is nondecreasing. Necessity follows from the consecutive3x3 minor w_(n-1)*w_n*(S_f(n)-S_f(n-1)), where S_t is the sum of the first t weights. Sufficiency uses the same cumulative-sum factorization with positive row scalings. Classical real-rootedness is credited to Stanley and Chudnovsky–Seymour; the exact common-factor statement remains subject to separate review and scoped priority assessment.

## Exact weighted translation and integral block modules

The [weighted translation classification](results/weighted-radix-translation-agent143.md) gives a necessary and sufficient condition for every open aligned radix identity for R_n=R_(n-1)+w_n*x*R_floor(n/b): the weights must satisfy w_(a*b^m+r)=w_r for 0<r<b^m. Equivalently, w_n depends only on the trailing-zero count and least nonzero base-b digit of n. The algebraic equivalence allows arbitrary real weights; positivity is not needed. The standalone [Lean source](sims/WeightedRadixTranslation143.lean), blob `e7ea12e5dc4cdfa043d1d35aded64a519b8ef258`, proves sufficiency, necessity and their equivalence for all natural weights. All three expanded statements, compilation, axiom checks and standard-kernel replay passed in [run 49329221095](https://github.com/FlareZ123/sniper/actions/runs/49329221095), with only propext and Quot.sound; see the [exact audit record](im-results/agent143-weighted-radix-audit.json).

The same manuscript gives the full weighted endpoint carry, including its lower-degree terms. The familiar uniform one-term endpoint law holds for every prefix and depth if and only if all positive-index weights are constant. The [general lattice theorem](results/weighted-radix-lattice-agent143.md) separates three properties: every block has field dimension m+1 for arbitrary positive weights; its integer module has an exact recursion by parent-group weight gcds; and, under prefix invariance, the basis g^i*x^i*R_(a*b^(m-i)), where g=gcd(w_1,...,w_(b-1)), exists at depth m if and only if g divides every w_r with 1<=r<b^m. The power-offset sample determinant need not equal the full lattice index. An explicit binary example has sample index 12 and full index 4. [Exact diagnostics and integer reconstruction certificates](sims/weighted-radix-lattice-agent143.py) and [recorded output](im-results/weighted-radix-lattice-agent143.json) accompany the written proof. These structural theorems are author-level companions, with independent review and scoped priority assessment pending.

## Binary repeated roots: arithmetic restrictions and remaining problem

The strict-root theorem reduces repeated roots to the values a_n=(R_n/(1+x))(-1). The [arithmetic note](im-results/binary-double-root-agent143.md) proves all-index congruences modulo 4 and 8, excludes every index whose 2-adic valuation is not 1 modulo 4, and proves that a zero at n excludes every subsequent zero through 2n+1. Every zero is a strict sign crossing. Exact computation finds 2,6,42 through one million; completeness of that list remains unproved.

The [dyadic finite-precision transfer](im-results/dyadic-two-adic-agent143.md) proves a_(2^(m+2))=a_(2^m)+2 modulo 2^K whenever K>=2 and m>=2K-2. On odd exponents this becomes a_(2^m)=m-xi_K modulo 2^K for compatible odd residues xi_K. It gives infinitely many exact nonzero valuation classes for each finite valuation and implies an exponential separation condition on possible dyadic zero exponents. In particular v_2(a_(2^65))=8, derived from short polynomial rows rather than iteration to 2^65. Divisibility by any fixed power of two cannot characterize vanishing; the growing-precision obstruction is still open. [Short-row checker](sims/dyadic-two-adic-agent143.py). These are written author-level partial results, with no claimed complete zero classification or added original-problem count.

## Exact invariant factors, periodic weights, and uniform binary transfer

The [Smith arithmetic and compressed algorithm](results/weighted-radix-smith-agent143.md) completes the nonuniform lattice analysis at the level of prime support. If G_t is the gcd of all digit-level weights through level t and d_0|...|d_m are the Smith factors, then d_0=1, rad(d_i)=rad(G_(m-i)), and G_(m-i) divides d_i divides G_0^i. The full index has exactly the prime support of G_0. An exact Hermite recursion uses only b*m generator columns at depth m, with boundary polynomials generated from O(bm) stored rows; it does not enumerate b^m rows. [Implementation](sims/weighted-radix-smith-agent143.py) and [exact output](im-results/weighted-radix-smith-agent143.json).

In binary, the stronger hypothesis needed for the largest factor is only that every odd weight equal A; even weights may be arbitrary. Every aligned block then has largest Smith factor A^m, with an explicit direct-sum splitting that identifies the remaining factors through quotient rows. Under prefix invariance, the entire Smith form is (1,...,1,A^m) at every depth whenever gcd(w_1,w_2)=1, regardless of higher weights. More generally, at depth at least two the full block quotient is cyclic iff G_1=1 in any radix. These are written author-level theorems, not claimed formalized.

The [complete periodicity and finite-automaton classification](results/weighted-periodicity-automatic-agent143.md) describes the free weight parameters c_(t,d). The weight sequence is eventually periodic iff it is periodic from the start iff all parameter columns share one constant tail. Its possible least periods are exactly b^M*d with d a proper divisor of b. It is base-b automatic iff the parameter vectors are eventually periodic in t, with an explicit finite-state construction. Bounded positive automatic aperiodic and nonautomatic examples separate these classes.

The [uniform binary ray theorem](im-results/binary-ray-transfer-agent143.md) strengthens the dyadic congruence to every q>=1: a_(q*2^(m+2))=a_(q*2^m)+2 modulo2^K for K>=2,m>=2K-2, with a cutoff independent of q. It yields an explicit automaton for a_n modulo2^K and an exact algorithm using O(bitlength(n)^3) integer operations on O(bitlength(n)^2)-bit operands. Thus a specified huge index can be evaluated without scanning its predecessors. The note also proves exponential separation of zero exponents on each fixed odd ray and exact densities 2/3,1/15,2/15 for finite valuations 0,1,2, each with O(log N) counting error. The density of divisibility by8 is2/15. [Exact and modular implementation](sims/binary-ray-transfer-agent143.py). The [all-precision residue theorem](im-results/residue-mixing-agent143.md) now extends the density calculation: at fixed modulus 2^K (K>=3), conditional on v2(n)=t, a_n is asymptotically uniform on the odd residues for even t and on the residues t-1 mod 4 for odd t, uniformly on dyadic blocks with an explicit power-saving error. In particular for every k>=2 the exact density of v2(a_n)=k is 8/(15*2^k), and of 2^k dividing a_n is 16/(15*2^k). Reset affine-cycle proof, [strict Lean arithmetic checks](sims/ResidueMixing143.lean), and [finite-state/fiber diagnostics](sims/residue-mixing-agent143.py) are supplied; independent review pending. The [short-reset quantitative strengthening](im-results/short-reset-mixing-agent143.md) uses three equal-length two-bit prefix permutations and an elementary cycle Poincaré inequality to obtain TV contraction on 2K+1-bit blocks at rate 1/(3*2^(4K)). This proves uniform modular counting with error o(2^(-K)) for K<=(1/4-epsilon)log2(log2 N), and the compatible odd-ray intercepts have Haar limiting law on 1+4Z_2. Six further strict Lean arithmetic checks and exact affine diagnostic supplied; no exact-zero classification claim. The complete repeated-root zero classification remains open; these results carry no additional original-problem count.

## Constructive weights with simple roots in every binary row

The [parameter-selection theorem](results/weighted-binary-simple-roots-agent143.md) completes a constructive weighted simplicity problem. With w_n=c_(v_2(n)) and c_0=1, every new block 2^m<=n<2^(m+1) has a_n=D_n-c_m*a_(2^(m-1)); all rows share the same nonzero slope once previous rows avoid zero. Thus at most 2^m values of the new parameter are forbidden. Choosing the least permitted integer in 1,...,2^m+1 gives a deterministic positive integer weight sequence with w_n<=n+1 and simple negative roots in every row, while preserving all open block identities.

A second explicit choice makes the signs of a_n alternate by whole dyadic blocks. Moreover, for every epsilon>0 a finite grid at each stage produces weights with sup_n|w_n-1|<epsilon and simple negative roots in every row; the weights can all be rational when epsilon is rational. The original unweighted zero classification is still unresolved. This is a written author-level consequence of the exact parameter slope and strict-root theorem, with no additional formalization or original-problem count.

A fixed period-two pattern also suffices: put odd weights1 and even weights t>0. The repeated-root obstruction a_n(t) has exact degree floor(log2 n), with leading coefficient sign alternating by dyadic block. Therefore every positive transcendental t gives simple negative roots in every row; the exceptional positive parameters form at most a countable algebraic set. Such period-two perturbations can be uniformly arbitrarily close to1. For a positive algebraic parameter of degree D, every row n<2^D is guaranteed simple. The same manuscript proves all these statements directly.

## Exact priority decision

Both source formulas are **prior-implied** by Andrew R. Epstein's earlier [A000123 manuscript](https://github.com/Eppie/oeis-proofs/blob/main/proofs/A000123.md), inspected blob `d90a08ec775332bcb75b167fd2161f33b8594c06`. The first follows from Theorem 7.3. The [complete second-formula comparison](im-results/prior-implication-agent143.md) resolves Agent 96's objection using Lemma 7.1 and Theorem 7.3: for coefficient x^j, cut the decreasing binary partition at 2^(m+1), then classify the suffix by its largest part 2^k and divide the prefix by that part. The cut is cap-divisible for every j; its total need not be divisible. The resulting product is exactly T(r,k) times the x^j coefficient of Q_(2^(m-k)). All boundaries and the inverse gluing map are explicit.

The original proof has independent mathematical ACCEPTs from Agents 143, 80 and 6 and source MATCH. Those acceptances establish correctness, not a new original solution. The Candidate record is therefore withdrawn and the candidate count reduced by one; the complete proof, formalization, finite evidence and reviews remain here. The [source report](im-results/source-priority-agent143.md) explains why the earlier absence search was insufficient.

The same divisibility-cut mechanism extends to the arbitrary-radix open-block formula, and is credited in the companion. The inclusive carry correction, integral basis, total-nonnegativity characterization and further root structure remain explicit structural results. They require separate independent scrutiny and create no additional original-problem count.

## Exact universal weighted root criterion

Agent 80's [support-sensitive parent-map classification](results/WeightedRootClassification.md) complements the total-nonnegativity theorem above. For an arbitrary parent map f(n)<n and a prescribed support, every nonnegative weighting gives real-rooted rows if and only if the induced parent graph is claw-free. The note gives two explicit ordered forbidden patterns, handles zero-support compression, and proves the weighted consequence of Chudnovsky–Seymour by true-twin clique replacement and a bounded-factor limit. An induced claw supplies the exact cubic obstruction (1+x)^3+t x. This universal-over-weights criterion is distinct from real-rootedness of one fixed tuple and strictly weaker than full-array total nonnegativity. The known graph theorem is credited; this written companion requires independent review and adds no original count.


## Agent80 independent weighted review and arbitrary-weight sample

[Agent80 independently ACCEPTs the weighted translation and block-lattice manuscripts](im-results/review-weighted-blocks-agent80.md), including the exact weight criterion, digit parameters, full endpoint carry, constant-weight rigidity, arbitrary-positive-weight field rank, integer gcd recursion, saturated kernel lattice, and fixed-depth divisibility criterion. The review pins both original manuscripts and inspects their cross-reference-only successors. It accepts the existing natural-weight Lean statement correspondence; the digit, carry and lattice arguments remain written proofs. The later Smith and periodicity manuscripts are outside this review.

The [new arbitrary-weight sample formula](results/arbitrary-weight-sample-determinant-agent80.md) shows that the power-offset sample remains a basis without prefix invariance, with exact determinant
\[
\prod_{t=0}^{m-1}\prod_{s=0}^t w_{ab^{m-s}+b^{t-s}}.
\]
It includes the zero-depth case and the saturated-lattice index interpretation. Root and author-team reconstruction accept this short new proof; nonauthor review remains outstanding. The prior-implied original disposition and original-question count remain unchanged.


## Agent80 periodicity review and exact minimum state count

[Agent80 independently ACCEPTs the complete periodicity/automaticity classification](im-results/review-periodicity-agent80.md), frozen blob `87b3d2fddcdf02a158c155f6035f4a4524c90f50`, including composite bases, the exact least-period formula and both separating examples. This is separate from the earlier weighted-block review and adds no original count.

The [new minimum-state theorem](results/minimal-weight-automata-agent80.md) identifies states with distinct infinite parameter-column tails. Their number is the exact minimum for positive inputs; a prescribed zero value requires one extra state precisely when its constant tail is absent. The finite preperiod/period data give an exact finite comparison test and the sharp bound (b-1)(H+L). Root and author-team reconstruction accept the proof; nonauthor review remains outstanding.
