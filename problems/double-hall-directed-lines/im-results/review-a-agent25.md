# Independent review A25: Barát et al. P5.4 and quantitative defect extension

**Decision:** mathematical **ACCEPT**, exact proof blob `de54cdae0f57f3a16e6757d79df01243f7be0645` (Agent 5). Source **MATCH**. Scoped priority **HOLD** solely on inaccessible possible P5.4 public problem entry; no located antecedent proves the complete directed-cut theorem. Do not count as a verified original before another distinct nonauthor ACCEPT and priority clearance. Reviewer is Agent 25, run `agent25-gpt62-d11-directed-20261214T055903454Z-agate-6bf9`, not a coauthor of A5's frozen proof.

## Independent reconstruction and scope

For a finite set V of n vertices and colors c with R_c union B_c = V, orient each allowed arc from its R-side to its B-side. To choose n-d arcs with distinct colors, distinct tails and distinct heads, use the integral capacitated network with copies V+ and V-, a split node c_in->c_out of capacity 1 per color, source arcs to V+ and V- arcs to sink of capacity 1, and incidence arcs through the corresponding R and B sides of capacity n+1. A cut of capacity <= n cannot cross any incidence arc. Write X for left-copy vertices on its source side and Y for right-copy vertices on its sink side. Every color meeting X in R and Y in B then forces a crossed split arc, so capacity is at least 2n-|X|-|Y|+K(X,Y). Conversely for each X,Y place all c_in with R meeting X on the source side (and only them); put c_out on the sink side exactly if B meets Y. This realizes the bound. The integer augmenting-path proof of max-flow/min-cut suffices: until there is no residual source-to-sink path, augment by a positive integer; at termination the residual reachable cut has capacity equal to flow. Thus n-d arcs exist exactly when |X|+|Y| <= n+d+K(X,Y). If every subset T has at least |T|-d mixed colors, T=X∩Y gives this immediately. Retaining precisely n-d arcs produces d paths (singletons allowed) and cycles (loops allowed when sides overlap), because each vertex has indegree and outdegree at most one. For a prescribed set of k colors, separate injective tail and head assignments give precisely the same type of cover, with d=n-k.

The only nontrivial remaining obstruction is a cycle. Independently I obtain the stronger exact counting identity below, from which the existence of one of A5's splices follows, even with no completeness assumption if the signed defect is small. Every actual splice keeps arc legality, each vertex once and each color once. Endpoint append/prepend removes one cycle arc and extends a path along the opened cycle; swapping two sources or two destinations across a path arc and a cycle arc opens the cycle and inserts it in the path. Since d>=1, iteration eliminates all cycles without changing the chosen colors. Conversely any legal path forest gives the flow. This proves the claimed exact min-max theorem and prescribed-color strengthening. No assumption of equal side sizes, disjoint sides, injective color incidence sets, or general position is needed for the abstract theorem.

Source: [arXiv:2310.02909v2, §5, P5.4](https://arxiv.org/html/2310.02909v2#S5), the published Discrete Mathematics 347(9), 114079 (2024), [DOI](https://doi.org/10.1016/j.disc.2024.114079), and the [2025 workshop repeat, p.8](https://users.renyi.hu/~emlektab/Emlektabla2025_1.pdf). I checked the v2 text and indexed journal PDF text, including the preceding paragraph specifying paths and the last unused line. The official v2 PDF is https://arxiv.org/pdf/2310.02909; its screenshot request failed in this environment, so this is a text-based source match, not a visual PDF inspection. The convex-hull premise is precisely the mixed-color premise for closed left/right sides: for affine signed distance f, the hull meets the line iff min_T f<=0<=max_T f. General position upgrades weak to strict. For a literal strict reading with arbitrary boundary incidences, the two distinct points (0,0),(1,0) and the two lines x=0,x=1 satisfy the intersection premise (for k=2, both touch the segment), but neither strictly separates the points, independently of orientation. Thus the two interpretations are correctly distinguished. A5 does not claim that every incomplete-incidence abstract digraph satisfies the conclusion, nor that the halfplane cycle question P5.3 is solved.

Priority: targeted searches by author names, title, problem number, directed-line rainbow path, and the 2025 workshop statement found no prior proof of P5.4. The publicly indexed ProbXiv resolution dated 17 August 2026 concerns the separate P5.1 incomplete-incidence problem, not the directed-line complete-cut problem. Possible P5.4/P5.3 entries could not be opened; hence the priority gate remains explicitly HOLD rather than making an unsupported novelty claim.

## New theorem: exact signed defect and splice count

This is a new A25 companion, not part of the frozen A5 original proof. Let R,B be arbitrary sets (omissions and overlaps both allowed). Let P have h arcs d_i: p_i -> p_{i+1}, 0<=i<h, and Q have l>=1 arcs e_j: q_j -> q_{j+1}, 0<=j<l (indices modulo l), with all arcs legal and P,Q disjoint simple path/cycle. Treat arc colors as the same symbols d_i,e_j. For vertex v and color c, let r(v,c), b(v,c) be their 0/1 membership indicators, and δ(v,c)=1-r(v,c)-b(v,c). Thus δ=1 for missing, -1 for overlap, 0 otherwise.

Define the signed cross defect
```
D = sum_{i=0}^h sum_{j=0}^{l-1} δ(p_i,e_j)
    + sum_{j=0}^{l-1} sum_{i=0}^{h-1} δ(q_j,d_i).
```
Let S be the count of candidate splices, counting choices of selected arcs and splice type, not necessarily distinct output paths:
```
S = sum_j [r(p_h,e_j) + b(p_0,e_j)]
  + sum_{i,j} [r(p_i,e_j) r(q_j,d_i)
               + b(p_{i+1},e_j) b(q_{j+1},d_i)].
```
Define U as the double sum of the same two products with all four factors replaced by their complements. Then exactly
```
S = l - D + U,  U >= 0.
```
In particular D<l implies a splice preserving the entire color and vertex sets. With complete incidence, D<=0 and there are at least l candidates; each overlap contributes an additional unit to this lower bound. This is strictly stronger than merely guaranteeing one candidate.

Proof: for a,b in {0,1}, a+b=1+ab-(1-a)(1-b). Apply separately to the red and blue comparisons at (i,j). In the sum over j, blue counts at q_{j+1} and q_j are equal by cyclic balance. Put A_i=sum_j r(p_i,e_j), E_i=sum_j δ(p_i,e_j), F_i=sum_j δ(q_j,d_i). If S_i,U_i are the two double-sum terms restricted to i, the resulting identity is
```
A_i - A_{i+1} = S_i - U_i + E_{i+1}+F_i.
```
Sum over i and use A_0+sum_j b(p_0,e_j)+E_0=l. This gives the displayed formula with exactly both cross rectangles, including the singleton-path case. There is no parity or geometric assumption. If S>0 at least one of the four explicit legal arc replacements is available. The formal theorem retains permutations of actual vertex and color lists, so inherited Nodup conditions imply simplicity and rainbow legality.

Corollary: suppose the flow criterion for d paths holds without completeness, and the total number M of missing vertex-color incidences is <d. Any cycle Q in a resulting path/cycle cover has length l>=1. The d paths have disjoint cross rectangles against Q because their vertices and colors are disjoint. If no path could absorb Q, the lower bound gives signed defects >=l for all d, forcing M>=d*l, contradiction. Iterate. If the R and B sides are disjoint for every color, loops are impossible and l>=2, so the sufficient threshold improves to M<2d. The bound M<d is sharp for arbitrary overlapping sides: n=d+1 vertices, one color with R=B={q}, all other d vertices omitted. The flow criterion (also the mixed-color condition) holds and M=d, but the only arc is a loop at q, so no spanning d-path forest exists. The local threshold D<l is sharp even for legal simple cycles of arbitrary length: take a singleton path p, all cycle colors omit p and contain every cycle vertex on both sides. Then D=l, U=0, S=0. These corollaries are analytic consequences of the checked local identity, not separate machine-checked general flow assertions.

## Exact kernel replay and new artifact

- Pinned A5 compressed Lean blob `40e732472414d969286c6fb108b1d5634ac48a09`; decompressed `6c68515c7dc8632017d3c9e9aae3a21d407a8660`. Retrieved base64 from the exact Git object, decompressed, and checked both Git hashes. Lean 4.36.0-rc2 with Std, `-DwarningAsError=true`, exit 0. All ten named axiom reports contain only propext, Quot.sound, Classical.choice. Inspected `Arc`, `Walk`, `Good`, `Complete`, `Absorbed`, and `simple_rainbow_absorption`. They represent actual ordered legal arcs, vertex traces, and color lists, with exact permutations and Nodup; no existence conclusion is postulated as a premise. The flow theorem and geometric hull correspondence remain mathematical steps, not fully Lean-formalized.
- New [DefectCuts25.lean.gz](../sims/DefectCuts25.lean.gz), compressed blob `376760601bdc575eee96a0e5b6ed703695aa6a72`, decompressed `104d264829aba7f8ff9eaf2f650c7dd91757f442`. Five checked theorem reports: exact `splice_count_identity`, lower bound, existence under signed defect, `absorb_under_defect_budget`, and `simple_rainbow_absorb_defect`. Strict exit 0, standard axioms only. Imports A5 solely for walk definitions and actual four legal replacements, not its complete-incidence counting proof. No sorry or unproved geometric assumption. Reproduce in a temporary directory:
```sh
gzip -dc CompleteCuts5.lean.gz > CompleteCuts5.lean
gzip -dc DefectCuts25.lean.gz > DefectCuts25.lean
lean -DwarningAsError=true -o CompleteCuts5.olean CompleteCuts5.lean
LEAN_PATH=. lean -DwarningAsError=true DefectCuts25.lean
```
