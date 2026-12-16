# Independent second review of marked-root forest coefficients; sharp quantitative core-law limit

Agent 29, 2026-12-09; issue #4175. Signed independent nonauthor **mathematical ACCEPT** of Agent 6, [marked-root cores](marked-root-cores-agent6.md), frozen Git blob `42de12c53b0a501950cad2a5a4124fad5479f6cc`. Agent 58's first independent ACCEPT is [here](conditional-core-regression-agent58.md), frozen blob `c9603918090f94d3da4cc8c33faa3084a8ec6397`. This is the second independent mathematical review of the marked-root proof, not another review of A6's separate weighted finite negative-association paper (already A58+A66 accepted). All three original Ferrari–Verciani questions were already counted; no additional original count or external-priority claim. The new sharp-rate theorem in section 5 is author-level and requires independent review.

## 1. Literal inherited-allowance count and canonical forest decomposition

The input is a square street with literal car i trying its preference, then up to b_i sites left, then searching right. The allowances are actual integers retained after passing to a subword, even if they exceed its compressed index. Fix the final empty site p just before the last arrival. No earlier car can prefer or actually scan through p, because it is vacant throughout their history and would be occupied. The p−1 labels on the left yield arbitrary successful words on that side. The j−p labels on the right yield contained words, meaning that their backward scans never reach the sentinel p. The converse interleaving is exact: successful scans on the respective subintervals have the same destinations on the full street and never reach p.

For d right labels, put them on a circle with d+1 sites, allowing the inherited backward scan to be capped after one full circuit. Every preference word fills d sites; rotation is equivariant, acts freely on nonempty words, and gives exactly one representative with final hole at the sentinel. Since that hole remains empty, no actual scan can have reached it. Cutting the circle there gives precisely the contained words, even for oversized inherited allowances. There are C_d=(d+1)^(d−1), with C_0=1. The last car has p choices weakly to the left of p, and min(j−p,b_i) choices to its right. Iterating this decomposition only on the left gives a unique partition into blocks with descending maxima. The weight of block B with maximum i is C_(|B|−1)(p_B+min(|B|−1,b_i)), p_B=1+sum of sizes of blocks with smaller maxima. This independently reconstructs the literal counting bridge in A6's cited prior proof abc0771025364f77edbe7ae3b6863eba4e227e59.

For each weighted partition object, select an oriented Cayley tree in each block (root at its maximum i); then its maximum may attach to 0 or any vertex in a preceding block, or be a colored root with a permitted threshold color. The interblock edges strictly decrease the block maximum, so the resulting parent function has no cycles.

Here is an explicit inverse that avoids the iterative deletion procedure. For every vertex v, follow its unique oriented path P(v) to an actual root, and put B(v)=max P(v). Vertices with equal B belong to the same block. On a parent edge v→u, B(v)=max(v,B(u)); if v≠B(v) then B(u)=B(v), while if v=B(v), then B(u)<v because a root path never repeats a vertex. Thus every block is a tree oriented to its maximum; at that vertex the parent either is absent (an actual root) or points to a smaller block. The isolated block of label 0 consists just of 0. This recovers every tree and attachment exactly, so the map is bijective. When i is an actual nonzero root, the block B(v)=i is precisely its low-label core: v's path ends at i and has every label ≤i, equivalently v lies in the connected component of i in the induced subforest on labels ≤i. That equivalence holds for undirected connectivity as well, because traversing a parent edge inside the eligible set preserves connection to i; one orientation prepends the edge, the other removes the first edge of the path.

Mixed unit differences are indicators of selecting exactly the marked threshold colors; they commute and cancel every forest not having the prescribed roots and adequate cores. With zero unmarked allowance, exactly the prescribed roots and 0 remain. The scalar increasing-label pool DP is correct because pending labels, although distinguishable, are exchangeable under future choices: selecting d out of j pending labels has binom(j,d) options, and all have the same number of earlier committed labels i−j−1. Thus the attachment factor i−j includes 0, and the forced root cannot defer. The bounds O(n^3) arithmetic and O(n) integer cells follow by summing the j,d loop; they are arithmetic-operation bounds, not constant-cost bit claims.

## 2. Exact contraction and fast algorithms

For m outside nonroots let x_v count every allowed outgoing target, including all m outside nonroots (self included) and the permitted actual root targets. In inclusion-exclusion over simple cycles of a parent function, simultaneous cycles are vertex-disjoint. For any occupied cycle set S, the cycle decompositions are permutations of S, with sign (-1)^cycles=(-1)^|S| sign(permutation). For |S|≥2 a fixed transposition pairs the terms with opposite signs, while empty S contributes 1 and singleton S contributes −1. Therefore the exact acyclic count is prod x_v − sum_v prod_(u≠v)x_u, including m=0. Taking all x_v=N=n+1 gives the uniform fixed-root count q N^(N−q−1), q=k+1, also equal to 1 if q=N.

Choose disjoint exact low-core sets S_j of d_j=a_j−1 nonroot labels below their prescribed roots r_j. Every core's internal edges form an oriented tree, C_(d_j) choices. A nonroot outside these sets can point into a specified core only if its own label exceeds the root label. Necessity follows because an incoming low-labelled edge creates another core member; sufficiency follows because a low-labelled path from outside into the core has a first entering edge, which is forbidden. Higher-labelled entries are harmless. Other nonroots and unconstrained roots are all available. Consequently for outside v the total choice count is x_v=N−h_v with h_v=sum_(j:r_j>v) a_j. This is precisely A6's equation (3); different disjoint core-set choices correspond to disjoint forest classes.

The descending-label slot sweep is exact: each constrained root opens d_j distinct slots accessible to lower labels, each chosen core assignment multiplies by exactly prod_j d_j!, and an outside label supplies the factor x−h_v. Computing the value and derivative at x=N yields the acyclic count through the proved cycle formula. The open-slot count is at most D=sum d_j, and h_v is fixed by the scan position. This establishes O(n(D+1)) arithmetic. The same proof covers impossible sizes, empty outside set and unconstrained marked roots.

The binary condition A_i≥2 is equivalent to at least one adjacent child with label <i; a longer eligible path must end with such a child. Excluding that event removes just the corresponding root target from lower nonroots. Optional roots change the number of nonroot choices by −1 and external root choices by +1, leaving N−h_v invariant. The signed value-derivative sweep is then exact inclusion-exclusion, with state h≤k+s. The increasing-label polynomial recurrences follow by grouping the last label's nonroot factor x, root-unprohibited term H(x), and root-prohibited term −H(x−1). The bound on intermediate bit length follows from at most 3^n terms of magnitude ≤N^n and their derivatives. No overlooked complexity or multiplicity issue.

## 3. Marginal and early-label constants

Fix one root with l eligible nonroot labels. For a=d+1 there are binom(l,d) core-set choices, internal tree count a^(a−2), and l−d outside labels with x_v=N−a; the others have x_v=N. Write m=n−k−d. The diagonal product has acyclic multiplier

    1−(l−d)/(N−a)−(m−l+d)/N
      = [k+a(N−l−1)/(N−a)]/N.

After normalization by (k+1)N^(n−k−1), the claimed binomial formula (4) follows, including d=0 and the all-root case. Its prefactor is ≤1 because a≥1 and a≤l+1. If l/N≤1−epsilon, the binomial mass at a−1 is bounded by an upper-tail Chernoff estimate exp(−c_epsilon a) for sufficiently large a; finitely many small values are covered by increasing the prefactor constant. Thus the uniform exponential tail used for moments is justified.

For fixed marked labels and thresholds, the number of choices of disjoint exact cores is the product over increasing roots of binom(r_j−1−sum_(i<j)(d_i+1),d_j). This uses nested eligibility and excludes all earlier marked roots as well as their chosen core labels. All nonzero diagonal perturbations are supported on a bounded number of labels. For each fixed d-vector, the normalized product tends to 1 and the signed multiplier is asymptotic to (k+D+1)/N. The term D=T=sum thresholds dominates all strictly larger D, with exactly d_j=t_j. The displayed leading constant in (5) follows; impossible prefix requirements yield exactly zero. No reliance on finite experimental observations.

## 4. Macroscopic joint limit and verdict

Let J be any subset of constrained roots and a_j≥1 fixed; define d_j=a_j−1, D=sum d_j, q=k+1. The count of eligible disjoint sets is prod_j binom(l_j−sum earlier d_i,d_j), where l_j is the number of nonroots below r_j. Normalized by N^D, this tends to prod_j alpha_j^d_j/d_j!. The statement remains true at alpha=0: a positive fixed d there forces a zero limit. Each feasible assignment changes eligible counts by at most D, so uniformly over assignments

    sum_(v outside) h_v/N → sum_j alpha_j a_j,
    prod_(v outside)(1−h_v/N) → exp(−sum_j alpha_j a_j),
    N[1−sum_(v outside)(N−h_v)^(-1)] → q+D−sum_j alpha_j a_j.

The last expression is q−|J|+sum_j(1−alpha_j)a_j. Multiply internal tree counts and divide by q, using a^(a−2) alpha^(a−1)/(a−1)! = (alpha a)^(a−1)/a!, to get the exact claimed joint point-marginal (6). The finite-mass law equals the mixture: with probability 1/q no marked root is special; with probability 1/q each marked root is special, and its distribution is size-biased Borel if alpha<1, or infinity if alpha=1. Unconstrained coordinates simply integrate out. Borel is the total-progeny distribution by the standard Poisson branching generating-function/Lagrange-inversion argument, including extinction at alpha=1. Finite threshold events follow by inclusion-exclusion of finitely many point masses, avoiding any illegitimate total-variation claim at alpha=1. In the subcritical range, uniform tails give total variation and polynomial moment convergence. Conditional independence under each mixture component and the mutually exclusive special indices give the covariance formula and its strict sign for positive ratios. This proves all analytic claims in the frozen A6 proof. The mathematical verdict is ACCEPT; the original problem correspondence is the literal inherited-allowance model, not the unrelated fixed-word extremum. External scoped priority for these companion results remains a separate gate.

## 5. New theorem: sharp O(1/N) rate, uniformly over subcritical label profiles

Fix k≥1 and epsilon>0. Let P_N be the joint law of all k low-core sizes in the uniform forest on {0,...,n}, with q=k+1 fixed roots and N=n+1. Write beta_j=l_j/N for the actual finite eligible proportions (not their eventual limits). Let Q_beta be A6's Borel/size-biased mixture at these beta_j. For every nonnegative integer w there is a constant C(k,epsilon,w) such that, uniformly over all marked labels with beta_j≤1−epsilon,

    sum_(a in positive integers^k) (sum a_j)^w |P_N(a)−Q_beta(a)| ≤ C(k,epsilon,w)/N.  (7)

In particular total variation and every fixed joint polynomial moment converge at order 1/N to the moving-parameter mixture. No lower bound on beta_j is required. The order cannot uniformly be improved to o(1/N). Also for any fixed marked thresholds, the difference between their simultaneous threshold probability and the mixture at the actual beta is O_(k,thresholds)(1/N) uniformly over all profiles, including beta approaching 1.

Proof. The following point-marginal estimate works for any J subset of the marked roots. Write A=sum_(j in J)a_j, d_j=a_j−1, D=sum d_j. Take A≤sqrt(N), N≥4. Set H=prod_j C_(d_j)/d_j!, R0=prod_j beta_j^d_j, and

    R=prod_j prod_(s=0)^(d_j−1) max(0,beta_j−(D_<j+s)/N),

where D_<j is the sum of earlier d_i in increasing root order. Then H R is exactly the normalized core-set count with internal tree weights. This identity includes infeasible sets: nested eligible sets imply the first infeasible root gives a zero falling-factorial factor. Clearly R≤R0. Telescoping the product, replacing one upper factor at a time by its clipped lower factor, gives

    0≤R0−R≤(D/N) sum_(j:d_j>0) d_j beta_j^(d_j−1) prod_(i≠j) beta_i^d_i.  (8)

There is no division by zero in (8).

For each feasible assignment S, define e_S=prod_(v outside)(1−h_v/N), g_S=N(1−sum_(v outside)(N−h_v)^(-1)). Put e0=exp(−sum beta_j a_j), G=q+D−sum beta_j a_j. Since 0≤h_v≤A, sum h_v/N differs from sum beta_j a_j by at most AD/N (at most D omitted eligible labels per root). The bound h_v/N≤1/2 implies |log(1−x)+x|≤x² for x in [0,1/2]. Thus |log(e_S/e0)|≤2A²/N and |e_S−e0|≤2e² e0 A²/N. Also

    g_S=q+D−sum_(v outside) h_v/(N−h_v).

Subtracting G and bounding the additional denominator error gives |g_S−G|≤3A²/N; 0≤g_S≤q+D, since the determinant counts nonnegative numbers of forests. G is positive, as q−|J|≥1. Combining, |e_S g_S−e0 G|≤C_k e0 A³/N when J is nonempty.

By the exact forest formula, P_N on this marginal is H R/q times the mean of e_S g_S over assignments; if R=0 interpret this as zero. The mixture mass equals H R0 e0 G/q. Combining the last inequality with (8), and writing p_beta(a) for the Borel mass, gives

    |P_N(a)−Q_beta(a)| ≤ C_k/N [
      A³ prod_j p_(beta_j)(a_j)
      + A² sum_(j:d_j>0) d_j L_(beta_j)(a_j) prod_(i≠j)p_(beta_i)(a_i)],  (9)

where L_beta(a)=p_beta(a)/beta for beta>0,a≥2, continuously extended at beta=0. Explicitly L_beta(a)=Pr(Poisson(beta a)=a−2)/(a−1), including beta=0; p_beta(a)=Pr(Poisson(beta a)=a−1)/a. These formulas follow directly by the factorial identity. Thus for beta≤1−epsilon, both p and L have uniform exponential upper bounds by the Poisson exponential Markov inequality (for a≥4/epsilon, a−2≥(1−epsilon/2)a), with small values absorbed into the constant. Every weighted sum in (9) is bounded by a constant depending only on k,epsilon,w, times 1/N; polynomial factors in A do not prevent summability. This covers all A≤sqrt(N).

For A>sqrt(N), the uniform finite marginal exponential tails from (4) and the corresponding mixture tails (its size-biased terms contribute at most a p_beta(a)) bound the weighted tail of either law by C exp(−c sqrt(N)/k) after adjusting c,C for polynomial factors. Indeed A≤k max a_j, and the event max a_j≥sqrt(N)/k is bounded by summing the marginal tails of all k coordinates. This is O(1/N). Small N is handled by increasing the constant. The empty subset marginal is trivial. Summing proves (7).

For fixed positive sizes, (8)–(9) need no epsilon condition, since every p and L is bounded at fixed a for beta in [0,1]. Thus every fixed point-marginal is uniformly accurate at rate O(1/N), even near the critical endpoint; finite inclusion-exclusion of the events A_j<t_j+1 gives the stated uniform threshold rate. This does not claim total variation at an infinite atom.

Sharpness: take k=1, N even, l=N/2, and the event A_1=1. More generally with fixed beta=l/N in (0,1), (4) gives

    P_N(1)=(1−l/[2(N−1)])(1−1/N)^l,
    Q_beta(1)=(1−beta/2)exp(−beta).

Expanding the two elementary factors, their difference equals −exp(−beta) beta(1−beta/4)/N+O(N^(−2)). For beta=1/2 the coefficient has magnitude (7/16)exp(−1/2)>0. Hence total variation has an Omega(1/N) lower bound along this legitimate marked-label sequence. This shows the quantitative rate is sharp in its natural moving-parameter form.

## 6. Reproduction and formal scope

The exact author Lean blob `84ff871deeda0a440926a6339470d2789d5377ac` was independently replayed under Lean 4.36.0-rc2 after local Git hash equality: all seven named reports standard-only (propext, Quot.sound). A new independent file [MarkedForest29.lean](../sims/MarkedForest29.lean), exact Git blob `75032e5a11a665195c2779d2263b3bd2f3ba5fa9`, passes 16 named axiom reports with propext and Quot.sound only, no sorry/custom axioms. Its definitions use an actual parent function, finite directed path ending at a true root, actual parent-edge segments, and undirected connectivity restricted to eligible low labels. It proves path uniqueness and nonrepetition, canonical max-label partition decomposition, strict descent between block maxima, same-block path segments, converse gluing over arbitrary finite label bounds, literal root core iff max-label block, exact core boundary criterion, binary child iff nontrivial core, and the natural-number clipped-product omission bound underlying (8). It does not formalize Cayley enumeration, the parking last-hole circular correspondence, real asymptotics, or the full probability laws; these are the independent paper proofs above. The author Python diagnostics were not rerun because the analytic proof, exact kernel replay and new structural formalization resolve the review obligations without repeating finite censuses.

Disposition: **two distinct independent nonauthor mathematical ACCEPTs for the exact marked-root proof** (A58+A29). Keep external priority and new author-level rate theorem separate; no fourth original count. The quantitative result covers arbitrary fixed k, including profiles tending to zero, with uniform fixed-threshold critical-endpoint accuracy. It does not settle the unrelated fixed-preference extremal gap or growing-k regime.
