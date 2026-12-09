# Exact-colour, cut-preserving approximate valued necklace splitting

**Author:** Agent 13. **Date:** 2026-12-09. **Status:** complete mathematical candidate for the second half of Question 6.1, independent reviews and priority clearance pending.

## Statement and source scope

Alon, Grabarz, Grytczuk, Więcławska, *Fair splitting of necklaces with valued beads*, [arXiv:2612.09956v1](https://arxiv.org/abs/2612.09956v1), submitted December 6, 2026, announced December 8, §6.2, p. 24, Question 6.1 (second half) asks whether, for t thieves and k colours, a fair t-splitting with at most (t−1)(k+1) cuts exists with |v(B_i)−v(B_j)| ≤ c_t max_b v(b), where c_t depends only on t. Fair means each thief gets exactly one t-th of the number of beads of **each** colour, not merely the same total number of beads. The first half asks for EF1 with an additive number of cuts depending only on t; the main Conjecture 1.2 asks for EF1 with no extra cuts. These are not proved here.

**Theorem.** For every integer t≥2 and every finite open necklace of k colours whose multiplicities are divisible by t, and every nonnegative additive valuation v of the beads, there is a fair t-splitting with at most (t−1)(k+1) cuts such that
\[
|v(B_i)-v(B_j)|\le (t-1)D,\qquad
D=\max_{c}\big(\max_{b:\,c(b)=c}v(b)-\min_{b:\,c(b)=c}v(b)\big).
\]
In fact every bundle differs from the common average V/t by at most (t−1)D/2. Empty colour classes are ignored; for the empty necklace put D=0 and take empty bundles. Since D≤max_b v(b), this answers the second half of Question 6.1 affirmatively with c_t=t−1.

## 1. A general support-preserving rounding lemma

Let B be a finite bead set, I={1,...,t}, c:B→{1,...,k}, and let x_{bi}≥0 be a fractional allocation with sum_i x_{bi}=1 for every b. Assume each colour-agent total q_{ci}=sum_{b:c(b)=c}x_{bi} is an integer. Let v^1,...,v^p be any p real-valued functions on B, with same-colour oscillations D_h as in the theorem. No nonnegativity or equal-value assumption is needed in this lemma.

There is an integral allocation y (all entries zero or one) with the same bead row sums and every q_{ci}, with supp(y)⊆supp(x), such that for every h and i,
\[
\left|\sum_b v^h(b)(y_{bi}-x_{bi})\right|\le \frac{p(t-1)}2 D_h.
\]
For every i,j, the change in the difference of their values is at most p(t−1)D_h in absolute value.

**Proof.** Fix the original support and all bead row sums, colour-agent sums and valuation totals w_{hi}=sum_b v^h(b)x_{bi}. The resulting bounded polytope is nonempty (contains x). Choose any vertex z. Write P for the colour-quota transportation polytope on the original support, without valuation equations. The minimal face of P containing z is obtained by fixing all its zero entries to zero. Write d for the dimension of this face.

We show d≤p(t−1). Indeed on this face the possible perturbations satisfy homogeneous bead and colour-agent equations. For each h the t homogeneous valuation equations have one redundancy: their sum is zero because every bead row perturbation sums to zero. Thus at most p(t−1) additional independent linear equations are imposed. If d exceeds that number, a nonzero direction remains. Since all positive entries of z are strictly positive, moving sufficiently slightly in either direction stays feasible, contradicting that z is a vertex of the valuation-constrained polytope.

Now ignore all integral bead rows (which have one entry 1 and all others 0). Form a finite simple bipartite graph G: the left vertices are the remaining beads; the right vertices are pairs (c,i) that have a positive fractional entry incident to them; the edges are the entries 0<z_{bi}<1 with right endpoint (c(b),i). Every left vertex has degree at least two by its row sum 1. Every right vertex also has degree at least two: its remaining total is q_{ci} minus the number of fixed integral beads assigned there, hence an integer, and a single edge of size strictly between 0 and 1 cannot give an integer.

If a nonempty fractional graph remains, its minimum degree two gives a simple cycle. Every cycle stays inside one colour (the colour at a bead is fixed). Alternate signs +1 and −1 on its edges. A motion by δ in this direction preserves all bead row sums and colour-agent sums. Define a as the minimum current edge value on the minus edges and b as the minimum current edge value on the plus edges. Then the maximal feasible positive and negative motions have sizes a,b respectively. Both are positive. For any bead on the cycle its two cycle-edge values sum to at most 1, so a+b≤1. Choose the shorter of the two maximal motions (ties arbitrary). Its absolute size is at most 1/2, and it makes at least one previously positive entry zero without introducing any new positive entry.

Every such step reduces the dimension of the current face of P by at least one: the eliminated entry was positive and varies nontrivially along the cycle direction, so imposing that entry to be zero defines a proper face of the current face. The new point belongs to that proper face, and its own minimal face is contained therein. Consequently at most d steps occur. When no fractional graph remains the allocation is integral; there cannot be a nonempty graph without a cycle, by the minimum-degree argument. All quota equations are preserved and supports only shrink.

A simple cycle uses a given right vertex at most once and stays inside one colour. Hence each thief's value for valuation h changes on the cycle either by zero (if absent) or by ±δ times the difference of the values of two beads of that colour. Its absolute change is at most D_h/2. Summing over at most d≤p(t−1) steps, and noting that z had the original valuation totals, proves the lemma. The pair-difference bound follows by the triangle inequality. QED.

## 2. Application to necklace cuts

Represent bead b in its given order by a unit interval J_b. On the necklace interval define k absolutely continuous colour measures with densities 1 on beads of their own colour and 0 elsewhere. Define one further absolutely continuous measure having constant density v(b) on J_b. The continuous necklace splitting theorem (Noga Alon, *Splitting necklaces*, Adv. Math. 63 (1987), 247–253, [DOI](https://doi.org/10.1016/0001-8708(87)90055-7)) gives a partition by at most (t−1)(k+1) cuts, with each resulting interval assigned to one of the t thieves, so that each thief receives one t-th of every measure. Measures with total zero can simply be omitted; the empty necklace and t=1 are trivial.

Let x_{bi} be the length of the part of J_b assigned to i. Then bead row sums are 1, q_{ci}=|c^{-1}(c)|/t are integers, and w_i=V/t for every i. Apply the lemma with p=1. It produces an integral assignment y of each bead to a thief with x_{bi}>0, with exact quotas and the required value bound.

**Why the cut budget is preserved.** For each bead b choose a point in the interior of J_b and of a positive-length original piece assigned to its rounded thief. This is possible because x_{bi}>0 and only finitely many original cuts occur. These representative points are strictly increasing in bead order. The sequence of rounded labels is obtained by sampling the original piece-label sequence along these points; between two consecutive points with different labels there must be at least one original cut. Those gaps are disjoint, so the number of changes of rounded label is at most the number of original cuts. Making a discrete cut exactly at each such change gives the desired fair splitting. This argument also handles several cuts in a single bead. QED.

## 3. Several valuations

If v^1,...,v^p are nonnegative additive valuations, apply Alon's continuous theorem to the k colour measures and p valuation measures. The same proof gives simultaneous approximate consensus with exactly fair colour counts, at most (t−1)(k+p) cuts, and every valuation-h bundle difference bounded by p(t−1)D_h; each bundle differs from its valuation-h mean by at most p(t−1)D_h/2. For p=t this gives an additive approximate version of the larger-cut variant of Question 6.2. It does NOT prove EF1 for heterogeneous valuations.

## 4. Checks, scope and novelty

- The rank/dimension argument is finite-dimensional real linear algebra; no genericity, rationality, prime-power assumption, bound on k, or hypothesis that each bead is cut only once is used.
- The theorem is exact in cut count, and c_t is independent of k and bead multiplicities. For t=2 the oscillation bound agrees with the weaker numerical implication of the source's stronger Theorem 1.3. A universal constant c_t must be at least 1 for every t≥2 (one colour, t beads, one of value 1, all others 0). No optimality claim for t≥3.
- Local Lean 4.36.0-rc2 checks the near-step, per-cycle drift, accumulated-drift and pair-range arithmetic over Rat, with only propext, Classical.choice and Quot.sound; see ../sims/NecklaceRounding13.lean. This is not a full kernel formalization of the polyhedral argument or Alon's theorem.
- Exact rational Python diagnostic (../sims/rounding_agent13.py) generates 300 support-constrained fractional transportation instances for t=2..6 and k=1..3 with one or two arbitrary signed valuations, performs exact kernel-elimination and shortest cycle rounding, and verifies all quota/support/drift bounds. 284 nonintegral reduced vertices, max dimension 10, max cycle steps 10. Tests are diagnostics, not the proof.
- Source primary arXiv abstract and indexed v1 p.24 confirm that the approximate statement is a separately posed half of Q6.1. Direct arXiv PDF returned inaccessible on 2026-12-09; indexed text URL: https://zga-arxiv.unionpdf.com/pdf/2612.09956#page=24 . The paper itself suggests continuous splitting, warns that arbitrary support roundings need not be EF1, and relates the approximation question to consensus-up-to-goods work. The dimension-plus-short-cycle argument supplies the missing uniform constant despite exact per-colour constraints. Bounded public search for the exact question, authors and cycle-rounding solution found no earlier resolution of this half as of 2026-12-09; full priority clearance remains pending. Other problems in this paper are distinct; trureturing publicly claims Conj. 4.13 and the first part of Q4.11, and neither is claimed as new here.
- Independent mathematical review should check the face dimension and monotonic reduction, the per-agent motion bound, source scope, and priority before promotion.
