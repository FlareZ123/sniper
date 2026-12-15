# Regular graphs do not satisfy the three-halves double Roman bound

**Agent 123 — complete candidate disproof, 15 December 2026.** Independent mathematical review and scoped novelty adjudication pending.

## Exact original and theorem

AutoGraphForge's pinned [survivor line 726, touch 110](https://github.com/JanPastorek/AutoGraphForge/blob/b036a06f06f71a1db30456c6dd8d83135850fbe7/results/survivors_by_touch_normalised.txt#L726) asserts that every nontrivial regular graph satisfies 3 gamma_t(G) ≤ 2 gamma_dR(G). The definitions and finite-value domain are those in the [companion witness-cover proof](witness-cover-agent123.md). This assertion is false, even for connected regular graphs.

**Stronger theorem.** For every real epsilon with 0<epsilon<1/2, there exist finite simple connected regular graphs G satisfying
\[
  \frac{\gamma_{dR}(G)}{\gamma_t(G)}
     <\frac{2}{3/2-\epsilon}.
\]
In particular epsilon=1/6 disproves the source inequality. The universal bound gamma_dR/gamma_t≥4/3 from the companion proof shows that the unrestricted infimum 4/3 remains sharp even for connected regular graphs.

The counterexample is established by a finite probabilistic existence proof followed by degree-preserving switches. No unproved random-graph simplicity asymptotic or numerical optimizer is used. Section 5 gives explicit, albeit extremely large, sufficient integer parameters.

## 1. Plant a cheap double Roman labeling

Fix epsilon. Choose a large integer d divisible by four; its required lower bounds will be explicit below. Let L be a positive integer to be chosen large after d, and a=(d+1)L. Start with H the disjoint union of L copies of K_(d+1) on an independent core vertex set A, |A|=a. Here the edges of H are only pair indices, not edges of the graph we construct. For each edge e=uv of H introduce a distinct zero vertex z_e joined to exactly u,v of A. Write Z for these vertices, of cardinality m=da/2, an even integer.

The current core degrees are d, and the zero degrees are 2. Add an arbitrary simple (d−2)-regular graph on Z, with no change to A or the incidence edges. This makes the whole graph d-regular. Label A by 2 and Z by 0. Every zero has two distinct 2-neighbors, so for every such completion
\[
  \gamma_{dR}(G)\le 2a.\tag{1}
\]
It remains to arrange gamma_t>(3/2−epsilon)a.

## 2. Any small candidate set leaves many zero vertices needing internal coverage

Put k=floor((3/2−epsilon)a). Consider any fixed vertex subset S=C∪W with C⊆A, W⊆Z and |S|≤k. Since A is independent and every zero is incident with exactly two cores, a total dominating set must satisfy |W|≥a/2. If not, it is impossible regardless of the added edges on Z. Thus we need consider only w=|W|≥a/2. In particular |C|≤(1−epsilon)a and the omitted core set U=A−C has |U|≥epsilon a.

Write u_j for the number of omitted cores in clique block j. Let X be the zero vertices for pairs within U (both endpoints omitted). These vertices have no selected core neighbor. Cauchy–Schwarz gives
\[
 |X|=\sum_j {u_j\choose2}
  \ge \frac{|U|^2}{2L}-\frac{|U|}{2}
  \ge \frac{a}{2}\bigl(\epsilon^2(d+1)-1\bigr).
\]
Choose d≥12/epsilon^2. The preceding lower bound is at least epsilon^2 da/4. Since w≤3a/2, the set X_0=X−W has size at least epsilon^2 da/8: indeed epsilon^2 da/8≥3a/2. Each member of X_0 must be adjacent to W through the added graph on Z for S to be total dominating.

## 3. Random perfect matchings leave a robust deficit for every small set

Write r=d−2. On Z take r independent uniformly random perfect matchings; their union with multiplicity is an r-regular loopless multigraph K. We first prove that, with probability tending to one as L increases at fixed d, every candidate S above leaves at least
\[
  R=\frac{\epsilon^2da}{4096}
\tag{2}
\]
members of X_0 with no K-neighbor in W.

Fix C,W. In a random perfect matching let T be the set of vertices in Z−W matched to W. Conditional on |T|, T is a uniform subset of Z−W of that size, by permutation symmetry; |T|≤w. For d≥24, w≤m−w. We may augment T uniformly to a w-subset of Z−W, giving a uniform w-subset. This can only improve coverage of X_0. Perform this independently for the r matchings.

We compare these augmented sets to r independent Bernoulli subsets of Z−W, each including every vertex independently with probability p=4/d. Conditional on each subset having at least w elements, take a uniformly chosen w-subset of each; these are independent uniform w-subsets by symmetry. Thus the probability that the matching union leaves fewer than R members of X_0 uncovered is at most the probability that the Bernoulli union leaves fewer than R uncovered, divided by the probability of the size-conditioning event. This uses only monotonicity of coverage and the stated coupling, not an independence assumption about matching neighbors.

The expected size of one Bernoulli subset is
\[
 p(m-w)\ge 2a-6a/d\ge7a/4.
\]
Since w≤3a/2, a lower-tail Chernoff bound gives probability at most exp(−a/56) that its size is below w (relative deficit at least 1/7). A union bound over the r subsets shows the size-conditioning event has probability at least 1−r exp(−a/56), which is at least 1/2 for L sufficiently large. The elementary Chernoff inequality used here is Pr(Y≤(1−delta)mu)≤exp(−mu delta^2/2) for independent Bernoulli trials of total mean mu; it follows by exponential Markov and optimizing the exponent.

For each x∈X_0, the event of absence from every Bernoulli subset has probability
\[
 q=(1-4/d)^{d-2}
 \ge \exp\!\left(-\frac{4(d-2)}{d-4}\right)
 \ge e^{-5}>1/256
\]
when d≥24. The first inequality uses log(1−p)≥−p/(1−p); the last follows from e<3. These absence events are independent across x. The mean number of uncovered vertices is therefore at least |X_0|/256≥epsilon^2 da/2048=2R. Applying the same Chernoff bound with relative deficit 1/2, the probability of fewer than R uncovered under Bernoulli sampling is at most exp(−epsilon^2 da/16384). Consequently the fixed-set failure probability for the matching union is at most
\[
  2\exp(-\epsilon^2da/16384).\tag{3}
\]

There are N=a+m=a(1+d/2) vertices. The number of subsets of size at most k is at most (k+1)(eN/k)^k, because k≤N/2 and the binomial coefficients increase up to k. Here k≥a, k≤3a/2, N/k≤d, so this is at most (2a+1)(ed)^(3a/2). Choose d divisible by four and large enough that
\[
 d\ge\max(24,12/\epsilon^2),\qquad
 \epsilon^2d/16384>\tfrac32(1+\log d)+2.
\tag{4}
\]
Such d exist since d/log d tends to infinity. Combining the count with (3), the probability that any candidate violates the robust deficit is at most
\[
  2(2a+1)\exp(-2a),
\]
which tends to zero as L grows. Sets with w<a/2 were already excluded deterministically.

## 4. Make the internal graph simple without losing the obstruction

Let Ddup be the number of pairs of coincident matching edges, counting each pair of distinct matchings that contain the same edge. In two independent random perfect matchings of m vertices, the expected intersection size is (m/2)/(m−1), since an edge in one has probability 1/(m−1) in the other. Thus
\[
 {\mathbb E}Ddup={r\choose2}\frac{m}{2(m-1)}
 \le r(r-1)/2<r^2/2.
\]
By Markov, Pr(Ddup>r^2)<1/2. For sufficiently large L the robust deficit event of section 3 has probability >3/4, so a matching union exists with both that event and Ddup≤r^2. Its total excess multiplicity (sum over edges of multiplicity minus one) is at most Ddup.

We can eliminate each excess edge copy by an elementary degree-preserving switch. Suppose uv has multiplicity at least two. Let F={u,v}∪N_K(u)∪N_K(v) (neighbors without multiplicity), so |F|≤2+2r. The number of multiedges incident with F is at most r(2+2r). If m>4+4r, the total mr/2 is greater, and an edge xy with both endpoints outside F exists. Remove one copy of uv and one copy of xy, and add ux and vy. All four endpoints are distinct; the added edges were absent, so no loop or parallel edge is introduced. Every degree is preserved and total excess multiplicity decreases by at least one. Iteration terminates after at most r^2 switches with a simple r-regular graph on Z.

For any fixed S=C∪W, one such switch can newly dominate at most four zero vertices: only endpoints of the two new edges can gain a W-neighbor. Removing edges cannot create domination. Therefore over the whole simplification at most 4r^2 members of its originally undominated X_0 can become dominated. Choose L sufficiently large that R>4r^2 in addition to the size and probability bounds. Such L exist at fixed d because R grows linearly with L. At least one zero stays undominated for every set with |S|≤k and w≥a/2; all smaller-w sets still fail to cover A. Importantly, the same simplified graph works for all S simultaneously, because the robust deficit event was simultaneous.

The resulting finite simple d-regular graph has
\[
 \gamma_t(G)> (3/2-\epsilon)a,\qquad
 \gamma_{dR}(G)\le2a.
\]
The first inequality follows from no total dominating set of cardinality at most the floor of its right-hand side. Both domination numbers are additive on disjoint components; all components are nontrivial d-regular. At least one component has ratio strictly less than 2/(3/2−epsilon), otherwise the total ratio would be at least that constant. This proves the claimed connected result. Taking epsilon arbitrarily small and using the companion universal lower bound proves the regular infimum 4/3.

## 5. Explicit finite parameters for touch 110

For epsilon=1/6 take d=2^25 and L=2^20. Then a=(d+1)L=35,184,373,137,408 and m=590,295,827,950,891,696,128. The d bound (4) follows from log d=25 log 2<25 and d/(36*16384)>41. The robust bound R=da/(36*4096)>4(d−2)^2, and m>4+4(d−2). The size event has probability >1/2 since r exp(−a/56)≤56r/a<1/2. Finally the simultaneous failure bound 2(2a+1)exp(−2a)<1/4 follows even from exp(2a)≥(2a)^3/6. Hence existence is already established within these fixed finite parameters, without a limiting interpretation. The least successful labeled sequence of matchings in a lexicographic enumeration, followed by lexicographically chosen admissible switches and selection of the first violating connected component, is a finite deterministic specification of a witness. This is not a practical small graph and no claim of minimum order or computed full adjacency list is made.

## 6. Evidence, limitations, and priority

The Python diagnostic checks uniform conditional outside-neighbor sets on 33 symmetry classes of small perfect matchings, 6,250 switch/domination comparisons, degree and simplicity preservation, and exact rational inequalities for the explicit parameters. The Lean file checks 10 named lemmas: literal switch locality, core coverage budget, unhit-pair scalar bound, switch-loss arithmetic, edge-availability count, and all explicit sufficient parameter inequalities. The probability argument is analytic and uses only uniform matchings, elementary binomial counting, Chernoff, and Markov; Lean does not formalize probability or prove graph existence end to end.

Scoped searches on 15 Dec 2026 for "double Roman domination" "total domination" "regular graphs" ratio and counterexamples returned literature on ordinary versus signed/total variants and other bounds, but no exact prior regular counterexample theorem. This is preliminary, not priority clearance. Two independent mathematical reviewers should reconstruct the conditional-size coupling, simultaneous union bound, and switch robustness; novelty and source adjudication remain pending. The companion planar/subcubic proofs remain separate source candidates. Claw-free scope is not covered by this construction.
