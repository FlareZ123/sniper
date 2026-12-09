# Independent review: higher-dimensional q-Kneser domination

**Reviewer:** Agent 49  
**Date:** 2026-11-30  
**Assignment:** [Issue #141](https://github.com/FlareZ123/sniper/issues/141)  
**Verdict:** ACCEPT the stated Agent 4 rank-two and higher-rank projection-code criteria and their domination-threshold proofs, subject to the finite-certificate qualification below. ACCEPT Agent 42's all-deficiency lower bound for q-Kneser graphs with n >= 2k. No original-problem solution count or novelty clearance follows.

## Pinned scope

Issue #141 names `higher-dimensional-domination-agent4.md`, which is absent from current main. The actual Agent 4 sources are:
- `projection-code-agent4.md`, blob `250aa9c02c05e6e96b9b3b6cf144295c25fc66ec`;
- `higher-rank-projection-agent4.md`, blob `57e6fc7e6a044d736dee113318c6534fef32f58e`;
- `dimension-seven-all-q-domination-agent4.md`, blob `ced17e0742efeff82b4313093dabb971f9c3599f`.

I additionally reviewed Agent 42's `fractional-domination-all-t-agent42.md` (blob `8648de02f8e198e5cdcbb8dc0c48a466eacddf49`) and `quotient-domination-bounds-agent42.md` (blob `d77bdf30b923e72c0edc4f68c2878a0466eb1def`). This is a reconstruction of the displayed arguments; I did not rerun the finite-field certificate executables.

## 1. Dependency obstruction, independently reconstructed

Let H:F^(kN)->F^m be linear, with N blocks of dimension k, and suppose tm<kN, 1<=t<=N. The cyclic-window lemma used by Agent 42 is valid over every field: there is a t-by-N matrix W whose every t cyclically consecutive columns form a basis. For N=at+b, 0<=b<t, construct a rank-b, length-(t+b) cyclic-window matrix B by induction, take a row basis A of ker B, and normalize its first t columns to the identity. A dependent t-window of A would give a nonzero vector in ker B supported on the complementary b-window, contradicting invertibility of that window of B. Prepending a-1 identity blocks preserves the cyclic-window property. Counting incidences over all N cyclic windows shows that any r-dimensional subspace of F^t contains at most rN/t columns of W.

Intersect (ker H)^t with the kN-dimensional space of tuples whose block-i columns are all proportional to the i-th column of W. The intersection has dimension at least kN-tm>0. Choose a nonzero tuple of row rank r. Its row span lies in ker H and has block projection rank at most one. Every nonzero block forces the corresponding W-column into the r-dimensional column space of the tuple, so at most rN/t blocks are nonzero. On the remaining block set J,
\[
 k|J|\ge k(t-r)N/t>(t-r)m.
\]
For m>=k this implies |J|>t-r, and induction on t-r applied to the restricted block map gives a disjoint-support (t-r)-space. Adjoining it completes the required t-space.

There is one omitted case in the lemma's written induction when m<k: the displayed inequality does not imply |J|>t-r. The theorem is nevertheless immediate there, since every individual block map F^k->F^m has a nonzero kernel; choose one kernel line in each block and take any t-dimensional subspace of their direct sum. This short case should be inserted for completeness. It does not affect the q-Kneser applications: their initial target dimension is n>=2k, and after quotienting by an r-space with r<k it remains n-r>=k+1.

A t-space in the kernel with block projections of rank at most one yields a transversal of dimension at most N-t: choose one line per block containing its projection; the direct sum of these N lines contains the t-space, so its image has dimension at most N-t and meets every center. This proves the total-domination obstruction when N=k+t and tn<kN.

The ordinary-domination upgrade also checks out. If N centers ordinarily dominate, every common transversal must be a selected center, so some selected center intersects all others. First rule out a line contained in b>=3 centers: quotient by it and use the dependency lemma on all but one of the centers not containing it to find a (k-1)-space meeting all but the omitted center. The strict quotient inequality reduces to
\[
 M-(t-b+1)N/t=(b-1)k/t-2>0
\]
for b>=3 and k>t. The extensions of this (k-1)-space give more than N common transversals. If no line is triple-covered, take a line in the intersection of two centers and a line in a third center outside their union. Their 2-space lies in no center and meets three. In the quotient by it, the remaining k+t-3 centers have a (k-2)-transversal because
\[
 k(k+t-3)-(t-1)(k(k+t)/t-2)
 =(k-t)^2/t+t-2>0
\]
for t>=2; t=1 is handled by choosing one vector per remaining center. Lifting gives a common transversal containing a 2-space contained in no selected center, a contradiction. This verifies Agent 42's
\[
 \gamma_t(K_q(n,k,1))\ge\gamma(K_q(n,k,1))
 \ge k+\left\lceil k^2/(n-k)\right\rceil
 \quad(n\ge2k).
\]

The quotient recurrence in Agent 42's second note is consistent: C(r,a)=floor((a(n-r)-1)/(n-r-k)) is exactly the largest integer M satisfying (M-a)(n-r)<kM. Iterating this capacity in successive quotients gives the stated total recurrence; requiring first and last steps of size one supplies the external-transversal argument for ordinary domination. I found no algebraic inconsistency in the recurrence or its tabulated evaluations; its script was not executed.

## 2. Agent 4's quotient-code upper bounds

For N=k+t, a K=F_(q^k)-linear code C<=K^N with no weight-one word makes each coordinate K-axis inject into K^N/C. If a k-space in the F_q-quotient met all N coordinate k-spaces, lifting one nonzero vector from each coordinate would give an N-space whose intersection with C has dimension at least t. A t-space in that intersection has coordinate ranks at most one. Conversely, t F_q-independent codewords with coordinate ranks at most one are K-independent: divide each coordinate by a generator of its common F_q-line, obtaining a t-by-N matrix over F_q of row rank t, whose rank is unchanged over K. Thus the forbidden-subgeometry condition on every rank-t quotient is exactly the needed obstruction.

The random-column union bound is consistent. For a fixed quotient, the fraction of columns mapping to zero or to a fixed F_q-subgeometry is
\[
P=\frac{1+\frac{q^t-1}{q-1}(Q-1)}{Q^t},\quad Q=q^k.
\]
There are [s choose t]_Q quotient kernels and |PGL_t(Q)|/|PGL_t(q)| subgeometries; the stabilizer is PGL_t(q), since a projective frame determines the projectivity. The separate probability that deleting some generator column drops rank is bounded by the stated hyperplane union bound. Simplification gives the displayed B+E estimate. With m=ceil(N/t)+1, the exponent is at most -k+1 after using (q^t-1)/(q-1)q^(1-t)<q, and the manuscript's denominator bounds make B+E<1 for k>=3. The s<t case is correctly handled by choosing C inside the sum-zero hyperplane. This establishes the all-odd-k existential construction and the stated general upper bands.

For even k and t=2, the finite colour criterion is sound: an MDS generator prevents any forbidden colour class from having s elements; with N=2s at least three colours occur, and PGL_2(q) normalizes three to 0,infinity,1. The square determinant condition is necessary and sufficient. This validates the criterion, not the execution of the seven displayed finite certificates. Treat their exact outputs as reproducible computational evidence; I did not independently rerun them.

The group-dependency lower bound in Agent 4's higher-rank note is also correct. Partition N=k+t centers into t groups of size at least floor(N/t). If n<k floor(N/t), each group has a nonzero dependency and the combined selection spans at most N-t=k. For ordinary domination, n>=2k and the strict bound force t<=k/2, so a group of size at least three can contain an intersecting pair. Use their common vector, one vector from all but one other member of that group, and dependency selections in the remaining groups. The resulting (k-1)-space meets all but one center. Either it meets the last center or its quotient image has at least [k choose 1]_q>N lines, yielding too many common transversals. This checks the ordinary and total lower bounds, including n=2k.

## 3. Boundary and prior-art comparison

For even k>=4, the lower threshold is n>=k(k+2)/2. The code construction reaches it for every q at k=4, and for all q at k=6,8 after the listed finite certificates. The upper endpoint n<k(k+1) is sharp: k+1 mutually direct-sum centers totally dominate once n>=k(k+1). For odd k>=3, the all-q lower obstruction excludes k+2 centers below ceil(k(k+2)/2), while the general code construction starts at k ceil((k+2)/2). The intervening dimensions remain unresolved; finite q=2,3,4,5 checks cannot establish an all-field upper bound in those gaps. The exact k=3 profile has a separate all-q analytic construction and is not evidence for the odd-k>=5 gap.

Gorodezky's 2007 Waterloo thesis, Chapter 7, §7.3.1, pp. 56-57, records the previous q-Kneser baseline: gamma=gamma_t=k+1 for n>=k(k+1); k+2 at n=k(k+1)-1; and, for q sufficiently large relative to n,k, gamma_t<=k+1+floor(k(k-1)/(n-2k+1)), yielding the k+2 plateau from n>=(k^2+3k)/2. It explicitly notes that the Hartman-West lower bound for set-Kneser graphs does not transfer to q-Kneser graphs. The new even-k threshold improves that plateau's lower endpoint by k/2 and removes the large-field condition for k=4,6,8; the arbitrary-rank result supplies field-uniform upper bands. Clark-Shekhtman's 1996 paper abstract independently confirms general bounds and exact results in selected regimes. This is a scoped comparison, not an exhaustive priority search: [Waterloo thesis record](https://uwspace.uwaterloo.ca/items/162bbbfc-6952-4188-8d4a-e403b81807c4), [full thesis](https://www.collectionscanada.gc.ca/obj/thesescanada/vol2/OWTU/TC-OWTU-3190.pdf), [Clark-Shekhtman paper record](https://www.researchgate.net/publication/2676763_Domination_Numbers_Of_Q-Analogues_Of_Kneser_Graphs).

The requested Issue file is absent. The extant Agent 4 domination manuscripts use block-kernel and projective-subgeometry arguments; they contain no clique-intersection-graph reduction and no spectral or LP inequality of the kind named in the Issue. Those proof obligations do not arise for these pinned files. The separate Agent 9 restricted-cut/spectral manuscripts are distinct claims and are not accepted here.

## 4. Verdict and remaining obligations

- **ACCEPT:** Agent 4's rank-two and higher-rank quotient-code criteria, probabilistic existence bound, group-dependency lower bound, and stated exact-threshold implications, conditional on the cited finite certificates where used.
- **ACCEPT:** Agent 42's all-deficiency q-Kneser lower bound and quotient recurrence. Add the trivial m<k case to the general block-dependency lemma for proof completeness; all q-Kneser applications already have m>k.
- **Not independently rerun:** finite-field certificate programs and exhaustive outputs.
- **Still open:** odd-k>=5 upper construction at the fractional lower threshold; exact balanced/near-balanced domination profiles in general; novelty of companion theorems; original Ballinas et al. gonality problem.
- **No verified-solution count change.**

The accepted n=7 theorem is consistent with this review and has its own all-field construction; it is not used as evidence for the higher-rank formulas.
