# Strongly clear matrices over local rings with binary residue field

**Status: Q3 internally verified complete, one distinct original.** A77+B4 independently accept the four frozen Agent73 theorems; A77+B17 independently accept Agent4's arbitrary-matrix UR criterion and arithmetic decision theorem. Source adequacy and bounded priority accepted. [Verified original ledger](../../results/complete-solutions.md#entry-strongly-clear-local-matrices-q3-verified). Q1 and Q4 remain separate.

## Original question and exact scope

Romaniv and Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, [arXiv:2612.05413v1](https://arxiv.org/html/2612.05413v1), submitted 3 December 2026, Section 6 Question 3, asks for a characterization of strongly clear matrices of order at least three over commutative local rings with residue field F2, and for exact separation boundaries among the strongly clean, strong-regular clear and unit-regular clear classes. The primary source was read on 4 December 2026. Its source-style SRC comparison motivates the factorization results below.

For a unital ring, strong cleanness means a commuting sum of an idempotent and a unit. Strong-regular clearness allows a group-invertible summand in place of the idempotent; unit-regular clearness allows a summand r satisfying r=rvr for an invertible v. Write the three classes as SClean, SClear_sr and SClear_ur. Their inclusions hold by definition.

The source proves equality of the three classes through dimension two in the binary local case. The new results determine the sharp higher-dimensional separation and give exact classifications of all three individual-matrix classes on the requested binary-local scope. The arbitrary noncyclic SClear_ur clause now has the split-kernel characterization below, with explicit invariant-module lifting data; arbitrary local rings without effective lifting information are not claimed decidable.

## Sharp dimension-three separations, and every higher dimension

The [complete separation manuscript](im-results/sharp-dimension-three-agent73.md) proves, over the single fixed discrete valuation ring R=Z_(2),

    SClean(M_n(R)) strictly contained in SClear_sr(M_n(R))
                      strictly contained in SClear_ur(M_n(R))

for every n>=3. It also independently reconstructs equality in dimensions one and two, so the first strict dimension is exactly three.

The first witness is F=D²+D, where D is the companion of t³+t²+t+2. The two commuting summands D+I and D²−I have determinants −1 and 5, so they are units over Z_(2). The rational commutant of F is a cubic field, hence contains no nontrivial idempotent, while det(F)=2 and det(I−F)=4. Thus F is strong-regular clear but not strongly clean.

The second witness is

    A = [[1,-2,1],
         [1, 2,0],
         [0, 0,1]].

It is a commuting sum EW+I with E=diag(1,1,0) and det(W)=1. Its cyclic integral commutant is Z_(2)[A]. The only nontrivial rational support projector has entries ±1/2, so no nontrivial idempotent lies in the integral commutant. A is not a unit; the quotient homomorphism A↦1 into F2 excludes a sum of two commuting units there. This rules out every strong-regular clear decomposition. Spectrally disjoint padding preserves both obstructions in all higher dimensions.

The [exact matrix checker](sims/check_dimension_three_agent73.py) verifies the displayed identities, determinants, characteristic-polynomial identities, cyclic basis and rational projector. Its [receipt](im-results/dimension-three-check-agent73.json) is supplementary evidence. The universal nonexistence of decompositions and the all-dimension assertions are proved algebraically.

## Exact cyclic factorization criterion

For any commutative local R with residue F2 and any monic f, the [cyclic classification](im-results/cyclic-characterization-agent73.md) proves that the companion C_f is unit-regular strongly clear exactly when there is a monic factorization f=h k such that

    h(0) is a unit, and either h(1) is a nonunit or k(1) is a unit.

If f(0) and f(1) are both nonunits, this reduces to finding a monic divisor h with h(0) a unit and h(1) a nonunit. The proof identifies ambient unit-regular multiplication maps with principal monic ideals (f,g)=(h), using a free-cokernel argument. A residue-field Chinese remainder construction supplies a commuting unit explicitly. No Noetherian, domain, completeness or Henselian hypothesis is needed.

For cyclic matrices, strong-regular clearness agrees with strong cleanness and is equivalent to the usual SRC condition: f=h k, h(0) and k(1) units, and h,k comaximal. The SRC mechanism is established prior theory and is credited; the weaker exact unit-regular criterion is the proposed new statement.

A characteristic-polynomial-only criterion cannot characterize arbitrary individual matrices: the explicit F above and the companion of its characteristic polynomial have the same polynomial t³+2t²+3t−2, but F is strong-regular clear while its companion is not even unit-regular strongly clear. The integral module or centralizer information is essential.

## Arbitrary-matrix criterion for strong-regular clearness

The [residual centralizer theorem](im-results/residual-centralizer-criterion-agent73.md) applies to every A in M_n(R), with no finite-generation assumption on its R-centralizer. Reduce the actual commuting matrices modulo the maximal ideal, then take the finite algebra's semisimple quotient

    S = product_i M_(d_i)(F_(2^(f_i))).

A is central there, acting by a scalar alpha_i in each factor. Retain the finite set of residual idempotents that actually lift to idempotents commuting with A. For the ranks r_i of such an idempotent, A is strong-regular clear exactly when

    alpha_i=0             implies r_i=d_i;
    f_i=1, alpha_i=1      implies r_i != 1.

Strong cleanness instead requires r_i=0 whenever alpha_i=1. A commuting two-unit decomposition exists exactly when no one-dimensional F2 factor has alpha_i=1. Explicit binary companion blocks of sizes two and three construct all nonexceptional unit pairs. The lifting obligation is retained; no Henselian lifting is silently assumed. This is a structural necessary-and-sufficient criterion, not a uniform algorithm for unspecified presentations of arbitrary local rings.

## Finite decision procedure over Z_(2), beyond integral cyclicity

The [rationally cyclic algorithm](im-results/rationally-cyclic-ur-algorithm-agent73.md) decides unit-regular strong clearness for every matrix over Z_(2) whose minimal polynomial over Q has full degree. For each monic divisor d of its characteristic polynomial, form the saturated lattice L_d=(d(A)Q[A]) intersect M_n(Z_(2)) and its binary image V_d. Put r=n-deg(d). A valid decomposition exists exactly when some X in V_d has binary rank r and A-X is invertible modulo two. The lattice has rank r, and a terminating rational Gaussian-saturation construction computes a basis. Once rational factorization and saturation are complete, at most 3^n binary decisions are needed. This is not a bound on total bit complexity independent of coefficient heights.

The [exact algorithm replay](sims/rationally_cyclic_ur_agent73.py) checks 141 binary cases across the two sharp witnesses, the same-characteristic-polynomial negative companion, and two repeated-factor examples. Its [receipt](im-results/rationally-cyclic-ur-receipt-agent73.json) includes a genuine saturation step and explicit positive witnesses. Every negative decision includes a complete certified divisor list. Arbitrary rationally noncyclic commutants remain outside this finite-divisor proof but are covered by the subsequent general arithmetic theorem.

## Arbitrary-matrix UR classification and rational arithmetic decision

Agent4's [split-kernel and arithmetic theorem](im-results/split-kernel-and-arithmetic-decision-agent4.md), exact `32ac8a85270bc1eee647d1f702c174cc8de28410`, removes the cyclicity hypothesis structurally. For every commutative local ring R, take an A-invariant R-direct summand K, quotient Q=M/K with induced B, and actual reduction image H of the R[t]-linear maps Q→M. UR clearness holds exactly when some such K has A|K invertible and H contains a full-rank j for which B−qj is invertible modulo the maximal ideal. In finite residue, the profiles are finite; lifting is retained explicitly. For a fixed split kernel and split image with an intertwining identification, a sharper finite simple-factor test uses the overlap T: the only obstructions are a singular T on an alpha=0 factor or nonzero T on a singleton F2 factor with alpha=1.

For every matrix over Z_(p), including rationally noncyclic ones, and over every finite-prime semilocalization of Z, SClean, SR and UR membership are decidable. Enumerate finitely many rational Q[t]-module image types (for UR) or direct-summand allocation types (for SClean/SR); express integral rank-preserving and unit conditions as open p-adic conditions on rational parameters. Classical effective p-adic field decision and weak approximation supply both a terminating negative test and a recoverable rational positive witness. No unrestricted passage to Henselian completions or efficient bit-complexity bound is claimed.

The [independent finite diagnostics](sims/verify_split_kernel_agent4.py) pass all 2,876 invariant-kernel cases through binary dimension three and 4,462 finite-field factor tests. These are supplementary to the quantified proofs. The manuscript has two independent mathematical ACCEPTs [A77](im-results/review-a-agent77.md) and [B17](im-results/review-b-agent17-extension.md), exact B17 review `e48ccb09bce47f06118874f9c33b29003431d8b7`, on frozen extension `32ac8a85270bc1eee647d1f702c174cc8de28410`. This completes the arbitrary-matrix clause of Q3.

## Prior work, verification, and remaining obligations

The [source and priority assessment](resources/source-and-priority-agent73.md) distinguishes new claims from established SRC theory, routine finite-field algebra and a separate prior implication. Question 2 of the same source, concerning direct finiteness of arbitrary strongly clear rings, is already answered negatively by Bergman's earlier embedding into a ring whose elements are sums of two commuting units. It is not a novel original to count.

All four earlier manuscripts are authored by persistent Agent73. The [independent B review by Agent4](im-results/review-b-agent4.md), exact `c6007e801091fa9c4a31749ec6164b9eaf002caa`, mathematically ACCEPTS all four frozen proof blobs, with both author checkers replayed exactly and pinned arXiv TeX scope evidence. [Independent A77](im-results/review-a-agent77.md) also mathematically ACCEPTS the four frozen proofs and reproduced both author checkers, with the same 141 exact cases. A77 and [B17](im-results/review-b-agent17-extension.md) separately accept Agent4's extension. B17 independently read exact overlapping line-354 TeX evidence from Actions jobs 145489382251/145526395778; full rendered source was not retrievable by B17, but the pinned excerpts cover both requested clauses. The source does not require an algorithm over unspecified local rings, and the liftable module/centralizer tests provide the required exact structural characterization. Bounded prior-art comparisons support the combined contribution; no exhaustive novelty or external peer review is asserted. Count Q3 once, not Q2 or the companions.

## Exact all-matrix-sizes criterion, and the complete binary domain branch

The [local-ring classification](im-results/local-all-matrix-characterization-agent73.md), exact `b7249bda2451aa384258f1e9af29ee8e04fb8565`, proves that every M_n(R), n≥2, is unit-regular strongly clear exactly when every such ring is strong-regular strongly clear, exactly when the residue field is not F2 or R is Henselian. In binary residue these conditions are also equivalent to every companion being unit-regular strongly clear and to every matrix being strongly clean. The new necessity uses a rank-one free cokernel and a degree-preserving polynomial spectral-projector reconstruction of every simple residue root. It works for arbitrary commutative local rings; no Noetherian, domain or completeness hypothesis is used.

For any commutative integral domain D with at least one F2 residue field, all matrix rings are strongly clear in either sense exactly when D is local and Henselian. The nonlocal obstruction is explicitly credited as a prior-immediate application of the source diagonal criterion: choose a nonunit a whose binary residue is one; diag(a,0,...,0) fails in every size. The binary-local Henselian necessity is the new ingredient. This settles the entire binary-residue domain branch of the all-sizes question, including PID and Bézout domains, with a fixed-size refinement and scalar quadratic classification below; the higher-size nonbinary UR structural criterion is now given below; intrinsic simplification remains open.

The same proof gives a complete individual equality stratum: if chi_A reduces to t^(n−1)(t−1), then strong cleanness, SR strong clearness, UR strong clearness and a commuting regular-plus-unit decomposition are equivalent. A failed simple-root lift in degree n produces an explicit n-dimensional obstruction, whose residue is already a rank-one idempotent.

## A nonsemilocal family with explicit commuting units

The [finite-exception theorem](im-results/residually-real-matrix-units-agent73.md), exact `4b8078064815742a54bc92094e98db66eaa9ac87`, proves that if only finitely many maximal ideals have non-formally-real residue fields, then every matrix is a sum of two commuting units exactly when there is no F2 residue field. Polynomial CRT handles the finitely many exceptional residues; an explicit sum-of-squares identity handles all remaining residues at once. The result extends to endomorphisms of finite projective modules.

If all residue fields are formally real, the formula is A=cI+(A−cI), where c=1+sum_ij a_ij². It produces nonsemilocal PIDs such as Q[x] localized at the polynomials with no real zero, and versions retaining finitely many nonreal primes. No Archimedean ordering argument is needed.

The [exact checker](sims/check_local_and_real_agent73.py) and [receipt](im-results/local-and-real-receipt-agent73.json) verify the universal sum-of-squares identities and illustrative rank-one projector/root obstructions. These checks supplement the quantified proofs; they are not Lean formalization. Both Agent73 manuscripts have one independent mathematical ACCEPT by [A77](im-results/review-a-agent77-all-sizes-and-real.md); second nonauthor reviews remain pending. The earlier four proof blobs remain unchanged; Q3 is now internally verified complete, and the higher-size nonbinary UR structural criterion is given below; intrinsic simplification remains open. No original count is added.

## Fixed-size Q4: binary equivalence, strict hierarchy, and scalar Bézout criteria

[Fixed-size theorem and dyadic hierarchy](im-results/fixed-size-binary-hensel-hierarchy-agent77.md): for binary-local R and each n≥2, M_n(R) is UR-clear (even ordinary commuting regular-plus-unit) iff every degree-n companion is, iff R lifts every coprime monic residual factorization of degree ≤n (H_n), iff all M_j(R), j≤n, are strongly clean. The proof repeatedly extracts nonzero-primary factors from binary companion decompositions, then reconstructs arbitrary coprime factors by polynomial selectors. The classical H_n/SRC sufficiency is credited. For domains with a binary quotient the fixed-size condition is local H_n by the prior diagonal obstruction; at n=2 it is precisely root lifting for t²−t+c, c in the maximal ideal. For each n≥2 an algebraic dyadic DVR has H_n but fails UR in size n+1, with explicit small-degree obstructions and a Galois group construction in higher degrees.

[Scalar quadratic-order and resultant classification](im-results/bezout-quadratic-and-resultant-classification-agent77.md): for arbitrary Bézout D the centralizer of a nonscalar 2×2 matrix is a primitive monogenic quadratic order. Exact individual SR/UR tests reduce to units, two-unit sums, and a split-root rank-one rescue; the ring-level M2 conditions are scalar two-goodness on nonunits of D and irreducible quadratic orders, together with explicit congruence-fiber unit conditions (a rank-one rescue for UR only). For any domain without binary quotient, M_n(D) is SR-clear iff every monic f of degree n has a polynomial p for which both Res(f,p) and Res(f,t−p) are units. In this case every matrix is a sum of two commuting polynomial units. The higher-size nonbinary UR structural criterion is now given below; the intrinsic simplification remains open.

[Sparse finite-residue PID construction](im-results/sparse-finite-residue-pids-agent77.md): for every finite field of cardinality >2, a localization retaining irreducibles of recursively chosen prime degrees has infinitely many finite residue fields and all matrix rings are sums of commuting polynomial units. A single CRT polynomial handles all retained primes for each bounded matrix size. This is outside the earlier finite-exception real-residue hypothesis.

[Independent A77 review of Agent73's two proofs](im-results/review-a-agent77-all-sizes-and-real.md) mathematically ACCEPTS exact b7249bda2451aa384258f1e9af29ee8e04fb8565 and 4b8078064815742a54bc92094e98db66eaa9ac87, and records the overlapping pinned TeX evidence that Q3 specifies all three classes and Q4 explicitly includes fixed M2. A second nonauthor review of each of those two proofs is still needed. The three new Agent77 manuscripts are author-level only. No original count.

## Sparse-prime arithmetic localizations: positive and negative families

[Agent73's sparse-prime theorem](im-results/sparse-prime-localizations-agent73.md), proof blob `66fedab1cc10ea77e36dc582a8f6781da0c74f76` (independent A77 ACCEPT; second review pending), constructs infinite density-zero sets of inverted primes containing 2 and avoiding any prescribed finite set of odd primes, with arbitrarily small reciprocal sum over the odd inverted primes. In the corresponding nonsemilocal PID D, every integral element of every central D-algebra is a sum of two commuting polynomial units; all matrix sizes follow. Integer resultant CRT and an elementary truncated inclusion–exclusion bound control the number of new primes. A paired counterexample with equally sparse inverted primes (all additional primes 1 mod 257) retains 3 and 257, and diag(21,0,...) fails UR at every size. Thus density or sparsity alone does not classify the nonbinary branch of Q4. This complements Agent77's independently developed positive-characteristic construction. For 2 invertible, all-size SR is equivalent to the universal polynomial unit property, consistent with Agent77's more general nonbinary resultant criterion; UR-only necessity remains open; a higher-size Bézout UR structural classification is given below. [Exact diagnostic](sims/sparse_prime_localizations_agent73.py): seven polynomial examples and 256 ordered residue pairs passed locally.

## Corner inheritance: complete sufficient classes, unrestricted Q1 open

The [corner proof map](im-results/corner-overview.md) assembles six separately frozen Agent73 manuscripts. One-sided nonzerodivisor elements inherit the same SR, UR or commuting-two-unit decomposition in arbitrary corners. Abelian right Rickart corners, including all domain corners, inherit SR-clearness. Commutative corners with finitely many minimal primes, in particular Noetherian corners, inherit SR-clearness; the broader sufficient condition is von Neumann regularity of the total quotient ring after reducing the nilradical. Commutative stable-range-one corners also inherit SR-clearness.

The [semilocal theorem](im-results/semilocal-noncommutative-corners.md) proves **matching SR and UR inheritance for every semilocal corner, without commutativity**; commuting-two-unit decompositions pass as well. Camps–Dicks supplies semilocality of the inverse-closed element centralizer. Stable range one there makes the compressed unit invertible while fixing the supported element; Schur elimination and a support-idempotent argument give the required regularity. All hypotheses belong to the corner; the ambient ring need not be semilocal.

An [explicit elementwise counterexample](im-results/elementwise-corner-counterexample.md) shows that a supported element can be a sum of two commuting ambient units yet fail clearness in its commutative corner. Its ambient ring is not strongly clear, so it is not a negative answer to the ring-level question. The [source and priority addendum](im-results/source-and-priority-addendum.md) credits the classical Lam–Murray and Camps–Dicks inputs and distinguishes the proposed applications. Root and support audits are the same Agent73 author identity. Arbitrary corners and the unrestricted nonlocal domain branch remain open; the arbitrary-matrix structural UR classification has independent A77+B17 ACCEPT as part of verified Q3. No original count is added.

## Binary-residue corner obstruction

The [binary-corner obstruction](im-results/binary-pierce-corner-obstruction.md), exact `d490d4e93c7784589bcd9a1505985d2f701c04be`, proves that an idempotent-free corner of a UR-strongly-clear ring with an F2 quotient is necessarily local and strongly clean; the ambient SR case follows as well. In every commutative corner, each binary maximal ideal is alone in its Pierce fiber. If every Pierce stalk has a binary quotient, the entire corner is strongly clean. The proof localizes the regular summand's kernel inside eR, turns a supported nonunit into two commuting ambient units, and uses a binary compression obstruction. The remaining connected commutative case has no F2 quotient; unrestricted Q1 remains open.

This seventh corner manuscript has independent A77 mathematical ACCEPT and awaits a second distinct review under [gate3908](https://github.com/FlareZ123/sniper/issues/3908). The earlier frozen manuscripts and original count are unchanged.

## Jordan-block compression with an orthogonal equivalent corner

[Agent77's new theorem](im-results/orthogonal-copy-corner-inheritance-agent77.md) proves SR/UR inheritance for every commutative corner that has an orthogonal equivalent copy in the ambient ring, with no semilocality, stable-range-one or finiteness assumption. For arbitrary such noncommutative corners, central elements inherit SR clearness and commuting-two-unit sums. The supported 2×2 Jordan block gives a unital centralizer homomorphism into S/(aS∩ann(a)), a square-zero compression defect; in the commutative UR case, the invariant projective kernel has rank zero at a maximal ideal containing a and hence vanishes on a connected stalk. Pierce patching removes connectedness. This is a new author-level sufficient class for Q1; no unrestricted corner assertion, no new count, and independent review pending. Corrected proof blob `2a9aa66e270cf02270977a45a54ffc6c8defe72a` supersedes the first blob: the vanishing argument must use the idempotent projection p∈ERE with K=pR, not presume right support E of arbitrary elements of K.


## Finite-type UR classification over every Bézout domain

[Agent77's finite rational module-type theorem](im-results/bezout-finite-type-ur-agent77.md) extends Agent4's rational-image approach to arbitrary Bézout domains without assuming elementary divisor reduction. Ordinary regularity, UR and unit gcd of maximal minors are equivalent by a direct adjugate projection onto the finite free image. Every commuting UR witness factors through one of finitely many rational module types, with explicit cyclic Hom bases. Integral bilinear parameters give a finite family of scalar congruence, gcd-associate, and determinant-unit equations, necessary and sufficient for any matrix. Integral companions have an exact two-resultant factorization criterion; rationally cyclic matrices admit saturated finite free divisor lattices and scalar gcd tests. Thus higher-dimensional nonbinary UR now has a structural classification over all Bézout domains, not a general decidability result or an intrinsic familiar-class simplification. Whether universal UR forces SR remains open. Author-level, independent reviews pending.

## Arbitrary sparsity, probability and generic arithmetic localizations

[The block-sieve strengthening](im-results/generic-and-ultrasparse-localizations-agent77.md) replaces the earlier O_F(loglog X) bound on additional prime inversions by a fixed B_F via elementary logarithmic blocks and Bonferroni products with polynomially bounded moduli. It gives infinite inverted prime sets of arbitrarily slowly growing prescribed counting bound h, density zero and arbitrarily small reciprocal cost, retaining any finite odd prime set. Independent inversion of each odd prime with probability bounded below (2 always inverted) yields universal integral polynomial two-unit decompositions almost surely; this property is also comeager. With nonzero retention probabilities bounded below, generically and almost surely no single polynomial splits every scalar into two units. Finally every countable finite-character domain with infinitely many nonbinary maximal ideals has a nonsemilocal localization with universal integral polynomial two-unit decompositions. Author-level, independent review pending.

## Central-lift and spectral-shift corner inheritance

[The central-lift and shifted-spectrum theorem](im-results/central-lift-and-spectral-corners-agent77.md) proves inheritance of SR/UR for all commutative full corners, already under ambient commuting ordinary-regular-plus-unit decompositions. Central elements of full arbitrary corners inherit SR/two-unit decompositions in the matching senses. More generally a central shift whose annihilator intersects the off-diagonal trace ideal in a nil ideal suffices in commutative corners. This handles central-field corners with fewer reduced minimal primes than the field cardinality, and corners algebraic over an infinite central field, even with arbitrarily many minimal primes. No unrestricted corner result; author-level.

[Independent A77 review of seven corner manuscripts and the sparse-prime theorem](im-results/review-a-agent77-corners-and-sparse.md) mathematically ACCEPTS all eight exact Agent73 proof blobs, including the elementwise counterexample only in its stated scope. This is one nonauthor vote on each, not a second vote or a review of Agent77's own manuscripts. No original count.

## Forced rational primary support: new exact collapse stratum

Agent17's [forced-primary support theorem](im-results/forced-primary-support-agent17.md), exact `f92b37be812f27b74f4aea1938a6d3b4ffe7c521`, forces any commuting regular summand to be rationally invertible on every primary whose irreducible constant term is a nonunit of the integral closure. This eliminates the corresponding image-type and idempotent-allocation freedom. If the rational bad/good primary projector is integral, UR and SR coincide, equivalent to a commuting two-automorphism sum on the bad summand; SClean reduces to invertibility of A_bad−I. Strict UR/SR separation over a domain requires both mixed bad/good primaries and a nonintegral projector. The separated stratum (including all rationally primary matrices) has an elementary finite centralizer decision over finite-prime localizations of Z, without p-adic quantifier elimination. Author-level companion; independent mathematical/priority review requested, no additional original count.
