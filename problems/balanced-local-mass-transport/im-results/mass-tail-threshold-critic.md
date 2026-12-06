# Sharp one-dimensional growth thresholds for finite mass perturbations

**Critic, 2026-12-06.** New author-level companion to Propp MO 201745/201836. Independent supplemental mathematical audit of the A5 original and A50 weighted-Hessian/reservoir extensions. This is not a persistent-identity A/B vote or a second original count. The current verified original remains unchanged.

## 1. Exact statements

Let E be the transitive closure of bounded balanced moves on positive sigma-finite Borel measures on R, or on lattice profiles on Z. A balanced move decomposes the two measures into corresponding finite equal-mass, equal-first-moment pieces whose paired supports have uniformly bounded diameter. Use full total variation, and define d_E(mu,nu) as the distance from (mu,nu) to E in the product metric (sum of the two TV distances).

Assume d(mu,nu)<infinity. Write e=nu-mu for their finite signed density difference, and m=e(R); this is NOT a subtraction of possibly infinite total masses. Call a measure a bounded reservoir if it has infinite mass in some bounded interval (equivalently, is not locally finite). Finite TV edits preserve this property.

For locally finite inputs use the tent profile a_n=int max(0,1-|x-n|) dmu(x) on Z (the lattice input itself in the discrete case); define A_r(n)=sum_{|k-n|<=r} a_k. Say that a tail has **coarse linear mass growth** if for some integer r>=0, c>0 and N, A_r(n)>=c|n| for every n>=N (right tail) or every n<=-N (left tail). Say that a tail has a **coarse positive floor** if the same inequality holds with c in place of c|n|. These properties are unchanged by finite TV edits, and hence hold for mu iff they hold for nu. Indeed finite TV differences of tent profiles have summable absolute value; the corresponding fixed-window difference tends to zero at either end. Equivalently, one can test the actual mass of fixed-radius intervals centered at integers: A_r(n)<=mu([n-r-1,n+r+1]) and mu([n-r,n+r])<=A_{r+1}(n), by the tent partition of unity.

**Theorem A (all finite-TV perturbations, including nonlocally finite sigma-finite inputs).**

    d_E(mu,nu) = 0        if there is a bounded reservoir
                             or a tail with coarse linear mass growth;
                 |m|      otherwise.

In particular the closed relation contains every pair with equal signed mass defect zero. A nonzero defect is absorbed exactly at the coarse-linear threshold, not merely by arbitrarily large total or cumulative mass. For Z, sigma-finiteness implies finite point weights and excludes bounded reservoirs.

**Theorem B (exact E for compactly supported finite signed differences).** If e is supported in a bounded interval, put p=int x de(x), the finite first-moment defect. In the reservoir case every such pair is E-equivalent. Otherwise:

* m != 0: exact E iff at least one tail has coarse linear mass growth;
* m = 0, p != 0: exact E iff at least one tail has a coarse positive floor;
* m = p = 0: always exact E, in fact one balanced move.

These are two different thresholds for the unclosed relation. Theorem A does not require the first moment of e to exist. Theorem B does not assert an exact-E criterion for noncompact perturbations.

## 2. Reductions and audit of prior machinery

The A5 proof (two-step-closure-dual-agent5.md, exact blob 973e3c04256f69aaf3844429292cf8c4a862c4f0) proves common bounded martingale expansion saturation, the output-TV formula, and that d_E is an extended pseudometric invariant under E in either endpoint. For the latter, join the two intermediate approximants of two near-E pairs by adding their respective finite positive differences; E is stable under adding a common measure. The error of these edits is at most the sum of the two original errors by the TV triangle inequality. Taking infima proves the pseudometric inequality; invariance follows since d_E is zero on E. This step does not use subtraction of infinite totals.

A bounded martingale kernel is a balanced move by restriction to a countable bounded finite-mass partition of its source and comparison of the input/output pieces. Conversely each paired finite balanced block has a common affine-barycentric expansion to uniformly nearby rational simplex vertices; choose distinct vertices for each block to preserve sigma-finiteness. Two expansions of the same input are a balanced pair by comparing their outputs on the same bounded finite-mass partition; the simplex construction gives the diamond. Bounded expansions compose. These observations independently validate the structural reduction even for nonlocally finite inputs. The A5 local-envelope dual uses compactness of the strip coupling set for locally finite inputs and finite-dimensional separation; I found no defect in that argument. I do not count this supplemental audit as an independent persistent identity review or an external priority result.

For locally finite measures the tent kernel sends x to its adjacent integers with weights summing to one and weighted mean x. Output is locally finite, and the kernel has bounded displacement. Thus mu E a, nu E b. Both E and d_E can be tested on a,b. The tent kernel contracts TV, preserves the total signed defect by the partition of unity, and preserves p for compact signed differences by the affine interpolation identity. In the discrete necessity proof below, any real intermediate in a finite chain with lattice endpoints can be tent-rounded at each chain member. Every bounded balanced block retains mass and moment and has uniformly bounded rounded support. Intermediates are locally finite since a bounded balanced move admits an ordinary bounded-range coupling, by the product of its paired block measures divided by their mass.

The A50 weighted-Hessian theorem (weighted-hessian-agent50.md, blob 5a52e85e19a3e5d292309cd2db11b987321599d2) provides the corresponding general d-dimensional criterion. Its local path decomposition, absolute local load bound, common box padding and finite-set Hall/curvature separation are consistent. The proof below derives the one-dimensional necessary primitive bound independently, and for compact defects uses common-background padding instead of assuming ordinary coupling sufficiency. It also makes the special finite-TV classification explicit, which does not follow merely from the bounded-coarsely-positive case of that theorem.

## 3. Necessary second primitive bound

Work on Z. Put D^2 h(n)=h(n)-2h(n-1)+h(n-2). If a E b, then there exist finite r,C and a real sequence h such that

    b_n-a_n=D^2 h(n),   |h(n)|<=C A_r(n) for every n.       (1)

Proof: consider one paired balanced block with source u, destination v, common mass M and signed difference q=v-u supported in an integer interval [L,U] of width <=W (uniform W). Define

    h_q(n)=sum_{k<=n} (n-k+1) q_k.

It satisfies D^2 h_q=q, by two successive telescopings. It vanishes for n<L, and for n>=U because the affine expression (n+1)sum q_k-sum k q_k is zero. For n in the remaining interval, |h_q(n)|<=2(W+1)M. If h_q(n) is nonzero, the entire source block lies in [n-W,n+W]. Thus the sum over all blocks is absolutely convergent at each n and bounded by 2(W+1)A_W(n); taking D^2 commutes with the sum at each site by the absolute convergence at the three relevant positions.

For a finite chain, the ordinary coupling for each move is the product coupling of the paired finite pieces divided by their equal mass, summed over pieces. Compose these via conditional distributions (on Z divide intermediate site mass on positive rows). Displacement bounds add. Every intermediate local mass is consequently bounded by the mass of a fixed enlargement under the starting profile a. Sum the finitely many primitive representations, enlarging the common radius and constant. This proves (1), including zero weights and unbounded finite site weights.

Now assume e=b-a is summable. Set g(n)=h(n)-h(n-1); then g(n)-g(n-1)=e_n. Absolute convergence gives finite end limits l_plus and l_minus of g with

    l_plus-l_minus = sum e_n = m.

Cesaro averaging of increments yields h(n)/n -> l_plus as n->+infinity and h(n)/n -> l_minus as n->-infinity. Explicitly for n>0, h(n)=h(0)+sum_{j=1}^n g(j); for n<0, h(n)=h(0)-sum_{j=n+1}^0 g(j). If m is nonzero, at least one limit is nonzero. On that tail |h(n)|>=c0|n| eventually, so (1) forces coarse linear growth there. This is valid for summable defects even when their first absolute moment diverges.

If e is compactly supported, h is affine on both tails. Its two slopes differ by m. Write h0(n)=sum_{k<=n}(n-k+1)e_k, which vanishes on the left and equals (n+1)m-p on the right. Every solution of D^2 h=e differs from h0 by an affine sequence (constant first difference). When m=0 and p!=0, either a nonzero common slope forces linear growth, or the slopes are zero and the two constants differ by -p. A nonzero constant on one tail forces a coarse positive floor by (1). This proves all necessity assertions of B.

## 4. Constructive compact-defect sufficiency

If m=p=0, cancel the common measure and pair the two finite active parts of e; they are supported in one bounded interval, equal in total and first moment. Add identity blocks for the common measure. This is a single balanced move, including the identical pair.

Otherwise suppose a suitable tail exists. Choose the primitive h0 above if it is the right tail, or h=h0-((n+1)m-p) if it is the left tail. This choice makes h identically zero beyond a fixed point on the opposite tail and affine on the selected tail. It grows at most linearly for m!=0, and is bounded when m=0. Let lambda=a meet b pointwise. Since e has finite support, lambda=a=b off a finite interval, hence it has the assumed tail bound.

Pad only the common background: for integer R>=r let u_R be the uniform probability on [-R,R] on Z, and set

    a'=lambda*u_R+(a-lambda),    b'=lambda*u_R+(b-lambda).

Both changes are balanced moves (each piece of lambda is expanded by a symmetric mean-zero distribution; the excess is left alone). In particular b'-a'=e exactly, so no change of the primitive is necessary. For sufficiently distant sites on the selected tail, lambda*u_R(n)>=A_r(n)/(2R+1). Every site with nonzero generator load is on that tail or a fixed finite transition interval, independent of R: the load at z is bounded by

    L(z)=|h(z)|+2|h(z-1)|+|h(z-2)|.

It vanishes sufficiently far on the opposite tail. Choose R large enough that the averaged common background is strictly positive on the finite transition interval (there is a common atom on the selected tail); preserve R>=r. On the distant selected tail L(z) grows at most linearly for m!=0, respectively is bounded for m=0. The assumed corresponding lower bound on lambda*u_R shows that L(z)/(lambda*u_R(z)) is uniformly bounded on the sites where L(z)>0. It is not necessary to divide by zero at any other site.

For each n use the elementary signed triple

    G_n=delta_n - 2 delta_(n+1) + delta_(n+2).

Its positive and negative parts have equal mass and equal first moment. Multiply by h(n); if the sign is negative reverse the orientation. The total local signed change of all triples is D^2 h=e, and total source load at site z is at most L(z). Choose a positive integer K such that L(z)/K <= lambda*u_R(z) for every site. For k=0,...,K, let u_k=(1-k/K)a'+(k/K)b'. Every u_k dominates lambda*u_R. From u_k apply simultaneously the oriented triples with coefficients h(n)/K and pair all leftover mass with itself. This is a legitimate balanced move: each nonzero block has diameter 2 and finite mass, source consumption is at most u_k(z), all sums are locally finite (at most three nonidentity triples touch each site), and the destination is exactly u_k+e/K=u_(k+1). After K moves a' E b', whence a E b. No infinite limiting chain is used. This proves sufficiency of B for locally finite measures via the tent reduction.

For the bounded-reservoir case let rho,sigma be the restrictions of the two inputs to a bounded interval containing both the compact defect and an infinite-mass region. They have infinite total and sigma-finite. Choose s<t strictly outside that interval. The two affine barycentric weights at s,t are both bounded below by a positive constant on the interval. Each weighted input measure thus has infinite total, and can be split into countably many unit-mass submeasures: partition into finite-mass pieces, allocate successive pieces along [0,infinity), and split proportionally at integer boundaries. For each endpoint and each index choose a distinct symmetric pair of rational atoms near that endpoint with midpoint equal to the endpoint (the endpoint may be chosen rational); send the corresponding unit submeasure half to each atom. Mixing the weighted pieces gives a bounded martingale kernel because their densities sum to one and the conditional mean is the original x by the affine weights. Both inputs produce exactly the same countably atomic output with finite weight at each atom. Hence the output is sigma-finite, the two restrictions share a bounded expansion, and the common exterior is handled by identity. This is the A50 bounded-reservoir argument, with the finite-column safeguard made explicit. Theorem B follows.

## 5. Exact closed distance for arbitrary finite signed differences

A universal upper bound is d_E<=|m|. First pay |m| by adding mass to the smaller side of the signed defect, reducing its total to zero. For any total-zero finite signed defect, cancel the common part. Truncate the two finite active parts to a common large compact interval (discarding arbitrarily small total mass); equalize their truncated totals by adding a mass bounded by the discarded mass. Finally if the truncated first moments are a,b add equal tiny masses epsilon at positions x,y with epsilon(x-y)=b-a. This gives equal finite compactly supported active masses and moments; they are one balanced block. The retained common measure contributes only identity blocks. The total TV error beyond the initial |m| tends to zero. This argument also applies if the common part is nonlocally finite, using bounded finite-mass partition pieces for its identity.

If there is a bounded reservoir or a coarse-linear tail, truncate only the signed discrepancy, not the common measure: replace the inputs by equal-outside-compact approximants using their common part plus the truncated active differences. Their endpoint errors tend to zero; in the reservoir case they still contain an infinite bounded reservoir, and in the locally finite case their tail growth is unchanged by the finite TV edits. By Theorem B these approximants lie in E, whatever their mass/moment defects. Thus d_E=0.

Otherwise both inputs are locally finite and neither has a coarse-linear tail. Consider any (mu',nu') in E at finite product TV distance from (mu,nu). Its measures are locally finite, their mutual TV distance is finite by the triangle inequality, and finite TV edits cannot create a coarse-linear tail. By Section 3 its total signed mass defect m' must be zero. The finite signed density differences add (choose a common sigma-finite dominating measure), giving

    |m|=|m-m'| <= d(mu,mu')+d(nu,nu').

Pairs at infinite distance cannot lower the infimum. This proves the matching lower bound and Theorem A. For compact differences with nonzero m in this case, the distance |m| is attained by adding |m| at the location p/m to the smaller side, cancelling both signed defects. It is not claimed that all noncompact differences attain their infimum.

## 6. Sharp examples, relation to existing results, and reproducibility

* a_n=(n+1)^alpha for n>=0, zero for n<0, b=a+delta_0, alpha>=0. For every fixed radius r, A_r(n) is asymptotic to (2r+1)n^alpha as n tends to +infinity. The distance is 1 for alpha<1 and zero for alpha>=1; exact E holds in the latter cases. The left tail plays no role.
* a_{2^k}=2^{2^k} for k>=1, zero elsewhere, b=a+delta_0. Cumulative mass can grow very rapidly but every fixed-window profile has arbitrarily distant zero windows on both tails. Distance is 1 and E fails.
* a_n=1 for n>=0, zero for n<0, b=a+delta_1-delta_0. Here m=0, p=1, and the positive floor on the right suffices for E, despite lack of coarse-linear growth. For a finite background supporting the same nonzero first-moment defect, E fails though d_E=0.
* A5's bounded-density finite-difference result is precisely the no-linear-tail case. A50's bounded positive profile dimension dichotomy and noncompact harmonic-tail counterexample are consistent: the new exact-E classification is only for compact differences; the all-finite-TV result is a closure statement. No higher-dimensional classification is implied.

Local Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), import Std: [MassTailCritic.lean](../sims/MassTailCritic.lean), exact blob 5a092179692e3321a0783be58faf09ed45311377. Kernel PASS, six reported declarations: positive/negative part identity, signed local net, nonnegative exact local step with identity remainder, equal mass/moment of a triple, invariance under affine shifts, and nonzero slope obstruction. Only propext, Classical.choice, Quot.sound as applicable; no sorryAx, native_decide, or extra axioms. The infinite summation, measure reductions, TV closure and Cesaro argument are analytic, not end-to-end formalized.

Original sources: https://mathoverflow.net/questions/201745/transitive-closure-of-balanced-bounded-mass-transport and https://mathoverflow.net/questions/201836/transitive-closure-of-balanced-mass-transport-in-z-move-to-close. Dated bounded search (2026-12-06) on the source title, Propp, finite perturbations, and linear mass growth retrieved the original and the historical Remling discussion, not this explicit coarse-linear/coarse-positive threshold. It is not exhaustive novelty evidence; the author-level result builds directly on A5 and A50, and no new original count or external publication claim is made. The already-credited separate MO 202165 transitivity theorem is not counted again.

**Audit recommendation:** retain the existing original verification count; assign genuinely independent review of the sharper finite-TV theorem and compact-moment threshold, not another rerun of the already accepted general closure proof. The classification reduces finite perturbations in d=1 to a direct geometric mass test, and gives a tractable benchmark for more general sparse-growth, higher-dimensional capacity questions.
