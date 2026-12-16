# Extremal terminal-grade exclusion with several repeated odd primary factors (A85)

**Theorem.** Let a connected regular simple graph with a full Q-polynomial filtration have a semiregular cyclic automorphism with two layers of odd size
\[
 n=\prod_{i=1}^{m}p_i^{a_i}\prod_{j=1}^{r}q_j,\qquad a_i\ge2,
\]
all primes distinct and odd. Assume a rational first nonprincipal adjacency eigenvalue, absent primitive first support, and no equitable singleton-intersection CRT grid. If \(m\ge2\), then its terminal grade satisfies
\[
 d\le D:=2m+r.
\]
This is independent of every prime magnitude and exponent, and applies to arbitrary first-sheet supports, scalar/mixed/pure blocks, and connected/disconnected support. Together with [the one-repeated bound](general-one-repeated-degree-agent85.md), the same inequality holds for all m>=1 (there with D=r+2). The new result eliminates the entire previous maximal-grade budget 2m+r+1; in particular the four-primary two/three/four-repeated residual degrees now end at 6/7/8 rather than 7/8/9. It does NOT prove Liu's original conjecture.

## 1. Setup and the universal budget

Use [A42's uniform residue slab and terminal localization theorem](uniform-residue-and-thin-degree-agent42.md) and [the one-repeated thin-word lemma](general-one-repeated-degree-agent85.md). Write W_j(g) for the two-coordinate frequency space of the complexified degree-j filtration. Its first nonzero and first full grades give the unordered eigenvalue-label pair of the Hermitian Fourier block, with a repeated label when it is full at first occurrence. All eigenvalues are integers, and primary order-rank cells are Galois invariant. Use the following established facts explicitly:
* Each sheet's first-frequency projections generate the cyclic group; for every prime there is a first orbit with unit order in that coordinate and a nonzero projection on the given sheet.
* A first mixed line with a unit in any coordinate fills at W_2 in a no-grid example; pure or full first spaces already supply the relevant pure vector. W_2(0) is full.
* Pointwise products multiply sheet coordinates and add frequencies. Two independently chosen elements of a first orbit can sum to ANY frequency in its generated subgroup (odd-primary two-unit sum property). All primary coordinate choices are independent.
* Changing only primary i preserves the unordered eigenvalue-residue pair modulo its prime. The unordered pair varies on every prime-unit slab. If the integral trace on an i-unit slab is congruence-independent of another primary coordinate j modulo p_i, the partial ternary-digit lemma forces exact trace independence of j there. This uses the bounded digits 1_R+1_S in {0,1,2}, and is valid for arbitrary primary exponents.

Fix a sheet. Choose one unit first witness A_i for each repeated prime i. Two copies of each cover arbitrary repeated coordinates and every thin coordinate in the union T of their thin masks. For a target thin mask B, append at most |B minus T| letters covering its remaining desired bits. For each unwanted singleton occurrence outside T duplicate a letter containing it; duplication never creates a new unwanted singleton, so at most r-|B union T| extra letters are needed. All wanted thin coordinates have positive multiplicity and all unwanted ones zero or at least two; CRT choices realize the prescribed thin values. The paired repeated witnesses realize arbitrary repeated residuals. Thus the sheet projection degree is <=2m+r-|T|. Upgrading one repeated-unit factor to its pure coordinate gives purity in one additional degree. This works independently on both sheets, with arbitrary unequal support. Hence W_(D+1) is full globally.

Suppose d=D+1 and choose a nonzero terminal frequency g* whose block is not full in W_D. Both sheets have a nonzero projection there by D, so no pure vector on either sheet is possible in W_D(g*).

Any repeated-unit first orbit with a nonempty thin mask could be selected among that sheet's repeated witnesses, giving projection <=D-1 and purity <=D, contradiction. Any first orbit unit at two or more repeated primes reduces the number of repeated witnesses to at most m-1, likewise giving purity <=D. Any repeated-unit first orbit containing a pure vector gives a pure product at g* by degree D, contradiction. Therefore all repeated-unit first spaces are genuinely mixed rank-one lines; their unit mask is precisely one repeated prime and their thin mask is empty. Their first support is common on both sheets, and each upgrades by degree two. Choose common witnesses A_i with unit coordinate i.

## 2. A prefix forcing principle

Fix a word of exactly D first factors, all genuinely mixed and each upgradeable at degree two, summing to g*. Every subword product has both sheet entries nonzero. Let a subset of t selected factors sum to a frequency g with at least one unit coordinate (at least one of the primary order ranks is maximal).

No pure vector can belong to W_t(g): multiplying by the fixed complementary mixed product would produce a pure vector at g* by degree D. If W_(t-1)(g) were nonzero, some nonzero monomial of length <=t-1 would produce a projection on a sheet. Because g has a unit coordinate, one of that monomial's factors has a unit coordinate. Its first line upgrades (or its relevant pure vector was already present), so the monomial can be made pure on that sheet at degree <=t, impossible. Therefore W_(t-1)(g)=0. The mixed subword product spans W_t(g), and upgrading one selected factor fills W_(t+1)(g). The exact block pair is M_t=(t,t+1). This works also for t=D if g* itself has a unit coordinate.

For repeated prime i put f_t=lambda_t mod p_i and P_t={f_t,f_(t+1)} as a multiset. If two such subwords differ only in the order rank of coordinate i, their P indices are equal by Galois invariance and characteristic-polynomial congruence. A chain P_t=P_(t+2) across an interval, plus any one adjacent equality P_s=P_(s+1), joins all indices in that interval. Equal consecutive pairs cancel their common entry, yielding f_t=f_(t+2). The [Lean companion](../sims/ExtremalMultiPrimary85.lean) checks this chain and endpoint argument for arbitrary length.

## 3. At least one thin prime (r>=1)

For each sheet let delta_s(B) be the shortest thin-mask word distance using the nonempty thin masks of its first orbits. The cover-and-repair argument gives delta_s(B)<=r (and delta_s(empty)=0). Since all repeated-unit masks are empty, every thin-letter orbit is nonunit at every repeated prime.

Let B* be the thin mask of g*. Two A_i factors for every repeated prime plus a shortest thin word to B* realize g*, independently of the actual nonunit ranks of those thin factors. If delta_s(B*)<=r-1, upgrading a repeated factor makes a pure vector at g* by D. Therefore delta_s(B*)=r on both sheets. In particular B* is nonempty.

By the general extremal thin-word lemma, every nonempty first thin mask on either sheet occurs in some length-r realization of B*. We may use any actual first orbit with that mask in its occurrence, independently choose its thin representatives, and use the paired A_i to adjust all repeated coordinates. If that first orbit contains a pure vector on the given sheet, the resulting length-D word gives a pure vector at g*, contradiction. Thus all first orbits with nonempty thin mask are common mixed lines, also upgrading at W_2.

Choose a specific shortest thin word of length r with mixed factors, whose thin sum equals the thin coordinates of g*. Pick actual nonunit repeated components for these factors. For each i, choose two A_i factors whose sum is supported only in coordinate i and equals the remaining residual there. This is possible by the independent two-unit property, cancelling all complementary coordinates within each pair. The resulting D-letter mixed word sums to g*.

Any nonempty subset of its r thin letters has nonzero thin sum: otherwise deleting that subset from the length-r word would realize B* with fewer letters, contradicting minimality. Since the repeated A_i have empty thin masks, every subword containing at least one thin letter has a unit coordinate. The prefix forcing principle applies to all of them, including the full word. In particular g* has pair M_D.

Fix i. For every 1<=t<=D-2 take t letters excluding the two A_i factors, with at least one thin letter; then add both A_i factors. This changes only coordinate i and leaves a unit thin coordinate. The two forced pairs give P_t=P_(t+2). For an adjacent seed, take the full thin word and one factor from each repeated pair (t=m+r), then add the second A_i factor. All other repeated coordinates remain unit (exactly one factor is unit there), and the thin coordinates are unchanged. Thus their order-rank cells differ only in i, and P_(m+r)=P_(m+r+1). Both indices are within 1..D. Section 2 yields constant consecutive residue pairs P_1,...,P_D at every repeated prime.

## 4. All primes repeated (r=0)

Here D=2m and g* has no thin coordinate. We additionally prove that its first nonzero grade is D, even though first lines entirely in the nonunit subgroup need not upgrade.

Write b_i for the order rank of g* in primary i. If b_i is maximal, one A_i factor plus two copies of each other witness realizes g*, since the other witnesses' contributions can be cancelled in i and the one A_i realizes the unit target. The remaining coordinates can be prescribed by their paired witnesses. Upgrading a factor gives purity by D, impossible. Thus every b_i is nonunit.

If b_i <= max_(j!=i) rank_i(A_j), the m-1 other witness subgroups already cover all coordinates of g*. Two copies of each realize g*, and W_2(0) times their product gives purity by 2(m-1)+2=D, impossible. Consequently b_i is strictly greater than every rank_i(A_j), j!=i, and b_i>0.

Consider ANY first orbit B with a nonzero projection on either sheet, including orbits with no unit coordinate. If it reaches threshold b_i in two or more coordinates, two B factors plus two A_j for each uncovered coordinate realize g* on that sheet (every covered subgroup contains the prescribed coordinate). There are at most 2(m-1) factors, so multiplication by the pure zero vector in W_2(0) gives purity by D, impossible. Thus B reaches at most one threshold.

If rank_i(B)=b_i, one B factor and two A_j for every j!=i realize g*: the other factors' i-components have strictly smaller orders, so the residual for B has exactly rank b_i. At each other coordinate, its paired witness independently realizes the residual. There are D-1 factors, with at least one repeated-unit A_j since m>=2. Upgrading that witness makes the product pure by D, impossible. Hence no first letter has order exactly b_i in any coordinate.

Every word at g* must therefore have at least two factors of rank strictly greater than b_i for each i: no such factor cannot attain b_i, and a single such factor has unique largest order and cannot cancel down to b_i. Each first factor can reach at most one threshold. Hence any nonzero monomial at g* has length >=2m=D. The chosen pairs give a nonzero mixed product in W_D, and the block pair at g* is M_D.

Choose the two factors from each A_i to have sum supported only in i, equal to g*_i there; all 2m mixed factors sum to g*. Any subset containing exactly one member of at least one A_j pair has unit coordinate j, because all other witnesses are nonunit there. Section 2 forces M_t for each such subset of size t.

Fix i. For each 1<=t<=D-3, choose t letters outside A_i with at least one other pair represented by exactly one letter (reserve that singleton and omit its mate, then choose the remaining t-1 letters arbitrarily). Adding both A_i changes only i, retains the singleton unit coordinate, and gives P_t=P_(t+2). The seed taking one letter from every pair (t=m), then adding the second A_i, still has a singleton since m>=2; the other coordinates stay unit. It gives P_m=P_(m+1). This joins all pairs through P_(D-1). Finally compare g* with the subword omitting one A_i letter. The latter has unit i-coordinate; in every j!=i the subtraction has order smaller than b_j, so the j-order rank remains b_j. By the just-proved M_D at g* and M_(D-1) at the subword, P_(D-1)=P_D. Thus every repeated prime again has constant consecutive pairs P_1,...,P_D.

## 5. Contradiction for two repeated primes

At every repeated prime, Section 2 now makes the entire nonprincipal residue sequence alternate between f_1 and f_2 (through label D+1). The two values must differ: otherwise all nonprincipal block residue pairs agree on its unit slab, violating A42's nonuniformity theorem. Hence any two repeated primes p_i,p_j induce the identical parity equivalence partition on nonprincipal labels.

On the p_i-unit slab, every p_j-coordinate switch preserves unordered p_j-residue pairs and therefore preserves unordered p_i-residue pairs, because those partitions are identical. In particular the trace residue modulo p_i is independent of p_j throughout the slab. The partial ternary Fourier digit lemma forces the *actual integer trace* to be independent of that coordinate. But take the adjacent seed of Section 3 (or 4) for j: one factor from every repeated witness (and the full thin word if present), then add the second A_j. In both cells p_i remains unit and all other coordinates retain their order ranks. Their forced grade pairs M_t and M_(t+1) have traces lambda_t+lambda_(t+1) and lambda_(t+1)+lambda_(t+2), which are distinct by the distinctness of Q-order eigenvalues. Galois invariance permits choosing equal complementary frequency representatives for the comparison. Contradiction.

This eliminates d=D+1, proving d<=2m+r. No assumption that arbitrary mixed first lines in the entirely nonunit subgroup upgrade was used: only unit-containing lines were upgraded, and the all-repeated endpoint was obtained by the threshold count.

**Evidence classification.** New author-level analytic reduction. Prior A42 Fourier/grid/partial-digit lemmas and A85 extremal thin-word lemma are explicit dependencies. [Lean scalar companion](../sims/ExtremalMultiPrimary85.lean), Lean 4.36.0-rc2 with warningAsError, nine named axiom reports PASS (only propext, Quot.sound, Classical.choice where indicated; no sorryAx). It checks pair transport, parity, endpoint, trace inequality and the budget/count arithmetic; the full graph, Galois and word arguments remain handwritten. Independent mathematical review and scoped priority pending. No new complete-original count.
