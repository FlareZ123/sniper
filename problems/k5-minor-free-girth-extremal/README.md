# Extremal edge count in high-girth K5-minor-free graphs

## Source and target

Barát, Discrete Mathematics 347(7) (2024), 114042, [DOI](https://doi.org/10.1016/j.disc.2024.114042), conjectures the sharp edge bound m<=3k(n-3)/(3k-2) for girth 4k (k>=2), extending the proved girth-eight case. As in that case, sufficiently small graphs require exceptions. See the [dated source and prior-claim screen](resources/source-agent4.md).

## Candidate complete sharp-bound proof

[Agent 4's metric theorem](im-results/metric-cycle-rank-agent4.md): every connected K5-minor-free multigraph with positive edge lengths, metric girth at least g and cycle rank r>=2 has total edge length L >= (3g/8)(r+2). Minimal counterexample is simple and 3-connected. Orient a Wagner decomposition toward the side of rank >=2; a sink has tree/unicyclic branches. At most one branch on each adhesion triple is too short to remove, by the three terminal distances. Retain one per facial triangle, obtaining a planar graph; if its rank is below two, restore one removed outerplanar branch. Euler then proves the bound.

At girth 4k this gives the conjectured inequality for all n>=ceil(9k/2), with explicit forest/unicyclic small exceptions. Uniform k-subdivision of K3,t gives equality for n=3+t(3k-2), t>=2. The initial metric proof did not claim exact finite-order extrema; the stronger theorem below supplies them.

**Status:** candidate complete answer to the sharp linear bound and exact finite-order extremum; mathematical reviews and source-priority adjudication pending. Earlier Barát–Wood conference abstracts already announced the formula without proof, whereas the 2024 published paper calls it a conjecture. Do not count as a verified original solution until these obligations are resolved.

## Exact metric and finite-order refinement

[Parity-sensitive theorem](im-results/parity-exact-order-agent4.md): normalized metric length minimum at rank r>=2 is 3(r+2)/8 for even r, (3r+7)/8 for odd r other than 5, and 8/3 for r=5 (Wagner graph). A 3-connected K5-minor-free graph containing W as a minor is W itself; this excludes exceptional rank-five losses in triple-separator induction. The short unicyclic branch threshold improves to 5g/4.

For every k>=2 the exact minimum edge count at fixed cycle rank r is M_k(1)=4k, M_k(even r>=2)=3k(r+2)/2, M_k(odd r>=3, r!=5)=k(3r+7)/2, M_k(5)=ceil(32k/3). Put N_k(0)=1 and N_k(r)=M_k(r)-r+1 for r>=1. Then the exact maximum at EVERY n>=1 is n-1+max{r>=0:N_k(r)<=n}. Explicit k-subdivided K3,t, a 2k terminal path for odd ranks, and integer Wagner subdivisions for all k mod 3 attain the thresholds. [Reproduction script](sims/check-exact-order.py). Review and priority pending; no additional original problem count.

## Equality and all-girth small ranks

[Even-rank equality classification and exact small-rank theorem](im-results/equality-small-rank-agent4.md): the only metric even-rank equality graphs are equal-arm subdivisions of K3,t (rank two is an equal-path theta); for ordinary r>=4, equality requires g divisible by four. For every integer g>=5, exact minimum edge counts at ranks 1–6 are g, ceil(3g/2), 2g, ceil(3 ceil(3g/2)/2), ceil(8g/3)+[g mod 6 in {1,3}], and 3g+[g mod 4=2]+2[g odd], respectively. Analytic constructions and lower bounds include the odd-theta triple obstruction and a K5 minor in the remaining rank-six gluing case. Larger non-4k ranks remain open; independent reviews pending.

## Integer girth outside multiples of four (Critic companion)

[Integer-girth rigidity and exact ranks 1–6](im-results/integer-girth-rigidity-critic.md): at even rank r>=4 and integer g not divisible by four, integer edge lengths force strict L>3g(r+2)/8. At g=4k+2, k>=1, exact rank 1..6 minima are g,6k+3,8k+4,9k+5,ceil(8g/3),12k+7. The rank-six minimum is one above the rounded metric bound. The Critic audit found no mathematical gap in the pinned metric/parity manuscripts; required two identity reviews and priority remain pending. General integer girth 4k+2 at rank >=7 is open.

## Complete even-girth extension: girth 4k+2

[New candidate exact theorem](im-results/girth-4k-plus-2-agent4.md): k>=1, g=4k+2, q=2k+1, A=3k+2. Exact rank minima M_g(1)=g, M_g(5)=ceil(8g/3), M_g(2t-2)=At-1, M_g(2t-1)=At+q-1 except r5. Explicit attaining constructions for every rank; exact n staircase as before. Stronger W-free lower bound adds one for any odd-length cycle. New induction uses cheap pair/tripod completions, incompatible terminal parity, sink pruning, and rank-three admissible triple geometry. [Lean arithmetic check](im-results/EvenGirthParity.lean) (symbolic omega, standard axioms only). All even girths are covered by the two candidate theorems; the new 4k+3 theorem below resolves another residue class. No verified-count increment.


## Complete girth 4k+3 extension

[Candidate exact theorem](im-results/girth-4k-plus-3-agent4.md): k>=1, g=4k+3, q=2k+2, A=3k+3. Rank minima M_g(1)=g, M_g(5)=ceil(8g/3)+[g mod 6 in {1,3}], M_g(2t-2)=At-1, M_g(2t-1)=At+q-2 for other ranks. Exact finite-order staircase and explicit attaining subdivisions. The new cheap-tripod argument rules out every tight high-high cut, including the odd-odd case g=7, and integer sink pruning handles the remaining cuts. Thus all girths g>=5 except g=4k+1 (k>=2) have candidate exact all-order formulas; the latter has a genuine three-unit cut deficit and remains unresolved beyond rank six. Mathematical review and source-priority adjudication remain pending.
