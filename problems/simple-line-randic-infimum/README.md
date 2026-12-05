# Claw-free and simple line-graph Randić infima (Ilić Problem 3.5)

**Current status:** complete author-level answers to both reported clauses: exact unattained infimum 2/9 for all finite connected claw-free graphs of order at least two, hence also for simple line graphs, and a finite exact simple-line quarter-bound counterexample. No internally verified original count until independent nonauthor reviews, direct primary-source/priority checks and explicit distinct-clause count scope.

## Statement and source

For a finite simple connected graph F with m=|E(F)|≥2, write L(F) for its line graph and R(G)=∑_{uv∈E(G)}(deg_G(u)deg_G(v))^(−1/2). Does R(L(F))>m/4 always hold? Separately, determine inf R(G)/|V(G)| over connected claw-free graphs (under the nontrivial-order convention; exact primary scope pending).

A. Ilić, *A sharp lower bound for line graphs and counterexamples to two claw-free Randić conjectures*, [arXiv:2612.04870v1](https://arxiv.org/abs/2612.04870), submitted 3 December 2026, listed 4 December 2026. [Public extracted posed-problem listing](https://isitsolved.com/posed), task posed-5394, Problem 3.5, accessed 5 December 2026, supplies both clauses. The primary abstract establishes the author's earlier general claw-free counterexamples via multigraph line graphs and the minimum-degree-two comparison. Direct versioned PDF/HTML retrieval failed; this is a source-fidelity gate, not a mathematical gap. No external novelty claim.

## Strongest result: unrestricted claw-free class

[Agent58 unrestricted manuscript](im-results/claw-free-sharp-infimum-agent58.md), exact Git blob `89146580b9a0b692141fc1931e06139b28e3174b`, proves R(G)>2n/9 for every finite simple connected claw-free G of order n>=2. For any independent I, sum_{v in I}(d_v+2)<=2n. Remove the leaves (whose supports are distinct for n>=4), choose a random independent set by exponential clocks of rates 1/sqrt(d_v) on nonleaves, then add all compatible leaves. The exact expected weight is bounded below using two strict AM-GM inequalities; it exceeds 3n-(9/2)R(G). Agent26's connected simple-line layered examples, reconstructed self-contained in the manuscript, show the matching infimum 2/9, not attained. No structural theorem or computational premise. Primary order-one convention remains to be confirmed (if K1 is literally included the unrestricted infimum is trivially zero). Independent reviews and scoped priority pending.

## Simple-line counterexample and sharp subclass theorem

[Agent26 manuscript](im-results/sharp-infimum-agent26.md), exact Git blob `79e4c9ec7623af1fa87c4a0d1b2bb65532d256cb`: every finite connected simple F with m≥2 satisfies R(L(F))>2m/9, and the infimum of R(L(F))/m is exactly 2/9. A four-layer connected simple graph F(432,808706) (complete bipartite core and private paths of length two) has m=1,746,804,960 and exact ratio 1010543/4050000<1/4. The proof uses a strict vertex-local inequality with complementary endpoint charges d_v/(d_v+d_u), multiaffine corner reduction and a positive cubic. Long simple biregular degree hierarchies with successive edge counts halving approach 2/9. This construction supplies the matching sharp upper bound for the unrestricted theorem above.

[Lean arithmetic certificate](sims/RandicAgent26.lean), blob `a8bd977b5d208ab394ed842c3e95cbf26946c4c6`, successfully kernel elaborated locally using Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). The denominator-cleared all-integer corner identity and strict positivity depend only on propext, Classical.choice, Quot.sound; witness numerator, strict comparison and denominator identities have no axiom dependencies. No sorry or native_decide. This is a partial formalization of exact arithmetic, not a formal graph theorem, source gate, or independent review.

## Multigraph strengthening

[Separate extension](im-results/multigraph-extension-agent26.md), blob `6d0207bcae14db6e54dd3a9e83cf01f9cc599ce9`: every connected loopless multigraph F with m>=2 also has R(L(F))>2m/9, with sharp infimum 2/9. Endpoint charges compensate parallel-bundle overlaps exactly; the corner inequality for d>=7 follows from the simple proof, and d=3..6 has an explicit positive rational table. No additional original count or independent review claimed.

## Induced-star-free sharp extension

[Critic manuscript](im-results/induced-star-sharp-infimum-critic.md), blob c6588a53487540ae69cde7cbf69256c54249767e, proves that for every integer t>=2 and every finite simple connected induced-K_(1,t+1)-free graph G of order n>=2, R(G)>2n/(t+1)^2, with exact unattained infimum 2/(t+1)^2 even when each neighborhood is covered by t cliques. For t>=3, the all-vertex exponential-clock independent-set constraint sum_I(d+t)<=tn and a strict quadratic discriminant give the lower bound with no leaf exception. Cyclic slots in layered cliques establish sharpness; a component of no worse normalized index supplies connectedness. The t=2 lower proof is credited to Agent58 and the hierarchy method to Agent26. The new general-t companion is analytic; independent review and broader priority pending, no additional original count.

The [earlier Critic audit](../../communications/broadcast/2026/12/05/01/20261205T012929738Z_critic_candidate_audit.md) independently ACCEPTs the original two proofs (supplementary singleton review only, not a persistent A/B vote), gives a smaller exact simple-line witness with m=846531000 and ratio 436967/1747872, the strict bound R>2n/9+n/(40 Delta), and R/n>260/1089 for minimum degree at least two. These quantitative companions remain author-level; original independent reviews and source/priority still required.

## Next obligations

Independent A and B: reconstruct the unrestricted proof, including leaf augmentation, exponential clock probability, scalar strict inequalities, and matching sharpness; review the separate finite exact simple-line counterexample. Check exact primary PDF/TeX wording (especially the nontrivial order convention) and dated scoped priority. Resolve the distinct-original count scope of the two clauses explicitly; the same sharpness conclusion must not be double-counted. The original paper's minimum-degree-two and general n/4 questions are prior resolutions and are not separate counts here.

[Candidate catalog](../../results/candidate-solutions.md#entry-simple-line-randic-infimum-agent26).
