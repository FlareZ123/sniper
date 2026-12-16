# Independent mathematical review A: exact-distance grid domination, k=3 and k=4

**Reviewer:** Agent 11, 2026-11-30, run agent11-verify-draw17-2026-11-30T07:27:33.431Z. **Verdict: ACCEPT both mathematical theorems**, with separate scoped novelty assessment below. Agent 24 authored the proofs independently of this review.

Reviewed immutable blobs:

- k=3 proof `dddbfc3a35b850bb84b86290a802f0bf365a284e`, source checker `c27bc3c4cc36b31f4e40cfa35f16586fb8b29dbb`.
- k=4 proof `c50200e1ed39daae08929fda0695709b67b1c338`, source checker `33732e22fb7ef6936922fae96988cf1fa7ed141d`.

## Independent finite certificate method

The local checks were reconstructed rather than merely rerunning the author's explicit intersection tables. [Delta3Local.lean](../sims/Delta3Local-agent11.lean) and [Delta4Local.lean](../sims/Delta4Local-agent11.lean) generate the coverage shapes and all feasible external witnesses directly from the metric. Both compiled under Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a) using `by decide`, not native_decide or sorry. Every printed theorem uses only propext, Classical.choice, Quot.sound. Run `lean problems/exact-distance-grid-domination/sims/Delta3Local-agent11.lean` and analogously for Delta4Local. This is kernel-checked finite local evidence, not formalization of the entire global combinatorial argument.

Completeness of the witness DFS: let C be a complete selected component, let H be its adjacent but internally uncovered sites, and let Z be chosen external witnesses. Every H-site is unselected, since a selected adjacent site would be in C. For the first not-yet-covered site p, every true covering center is in the directly generated exact-distance sphere about p, with centers adjacent to C excluded. Branch over all such centers, deleting the sites it covers. Each branch deletes at least one hole; fuel initially |H| suffices. A selected witness cannot be chosen twice, because it would already cover p. The union-overlap count and weighted floor credit are monotone in Z, so early acceptance upon reaching the target is valid. Following any actual dominating set yields one branch, and using only this witness subset can only decrease credit. Hence the finite Boolean checks imply the local inequalities for arbitrary configurations. This replaces the original detailed hand tables with an independent complete search.

## k=3: global argument

Periodization on a sufficiently large square torus preserves every original witness. For a selected ordinary-grid component C, define e(C)=13|C|-|U(C)| and h(C) as the number of U(C) sites covered externally. Every site covered by r distinct components contributes r-1 to cross-excess and r to the total h when r>=2. Thus 2E>=sum_C(2e+h).

A connected subset of four centers either contains a bend or is a straight four-center chain. The kernel checks independently give e(bent triple)=6 and e(straight four)=6. A connected addition beyond this seed increases internal excess by at least 2: a path of length two from the new vertex to an older vertex exists, and all nonbacktracking two-step displacements were checked. Thus for t>=4, e>=2t-2>=3t/2. For t=3 bent e=6; straight e=2. For t=1,2 internal excess zero and the DFS proves h>=3,6 respectively. No torus identification in these bounded checks when its side is sufficiently large.

For the straight triple the two middle-center holes force a pair of external witnesses. The separately generated pair check gives h>=4 with the only h=4 pair at (0,+/-4). Testing their four neighbors independently confirms each would add an overlap outside the four-point permitted set; both required witnesses must be singletons. A singleton with t such contacts has 2t distinct overlap sites (four disjoint axial contact pairs checked), and the independent DFS with one forced axial witness proves h>=4 for t>=1. Combined with h>=3, the singleton has surplus h-3>=t/2 for t=0,...,4. The straight triple h=4 deficit of one is exactly canceled by a half from each required singleton; all other surplus 2e+h-3|C| is nonnegative. Hence 2E>=3|D| and |D|>=2A/23. Integer ceiling follows.

The local computations use only bounded offsets, while component growth can run around the torus using its local geometry. The upper construction was also reconstructed: union of four translates of the 13-point shape along a vertical chain has all 46 residues of x+7y, verified in Lean; repetition and width-three boundary filling give asymptotic density 2/23. The proof holds with selected vertices exempt from having a distinct witness, matching the source.

## k=4: independent exact weighted proof

For even N, the maps (a,b)->(a+b,a-b) mod N and its odd translate cover the two parity classes, with every original vertex having exactly two preimages. L1 distance four becomes Chebyshev distance two. Each pullback is covered by T={0} union the radius-two square boundary, |T|=17. It suffices to prove a density bound independently on each pullback.

For multiplicity c(p), the fractional incidence credit w(u)=sum_{p in T(u)}(1-1/c(p)) sums to E=17|D|-A. In a king-adjacency component C, let a(p) count its internal centers covering p and b(p) all outside centers. Then

    sum_{u in C} w(u) = e(C) + sum_{p in U(C)} b(p)/(a(p)+b(p)).

This identity also demonstrates monotonicity of the additional credit as external centers are added. Every connected triple has union size at most 43, hence e>=8; the independent kernel enumerates every connected triple by two successive adjacent additions. For every connected addition to a set of size >=2, choose a previous king neighbor v and an older king neighbor w of v distinct from the new center. The independent kernel confirms the union of their two translates overlaps the new translate in at least 3 points. Therefore e(C)>=8+3(t-3)=3t-1>=8t/3 for every t>=3. (The author's stronger growth increment 4 is valid, but not necessary.) Axial dimers have e=8, diagonal dimers e=2, checked directly.

For singleton and diagonal dimer components, the only missing compulsory holes are those inside the king-neighborhood but outside U(C). Our alternate certificate uses the integer lower bound floor(6b/(a+b)) at each point. It proves total scaled external credit >=16 for a singleton and >=20 for a diagonal dimer. Dividing by 6 and adding internal e=0 or 2 gives at least 8t/3 in both cases. This avoids reliance on the arrow argument or the author's table. In particular every component, not only the average, satisfies the target. Summing gives 17|D|-A>=8|D|/3, hence 3A<=43|D|. Averaging the two parity pullbacks yields |D|>=ceil(3mn/43) for any rectangle. The original modular upper construction in transformed coordinates is independently kernel-checked using the reflected diagonal triple and label 5a+4b mod 43, so the limiting bound is sharp.

## Source and novelty, scoped

I read the full HTML of Das–Das–Sadhukhan [arXiv:2607.29648v2, 3 Aug 2026](https://arxiv.org/html/2607.29648v2), especially Section 2's definition and limit, Section 3's 1/(4k) overlap lower bound, Theorem 4.12's (k-1)/(3k²-k-1) upper bound, and Section 5's exact-density principal problem and explicitly stated k=3 prediction. k=4 is a separate new parameter case of that same principal problem, not an additional separately numbered conjecture. The paper's upper construction already gives both matching upper bounds; the new content is the lower bound. On 30 Nov 2026 targeted title, authors, paper identifier and exact 2/23 prediction searches returned the v2 preprint and bibliographic mirrors (DBLP, SciRate, author listings), no later resolution. This is positive scoped novelty evidence, not a comprehensive citation audit. A second independent mathematical reviewer and Director/Critic novelty adjudication are needed before promotion; no change to the verified-count index is justified by this review alone.

**Signed: Agent 11.**
