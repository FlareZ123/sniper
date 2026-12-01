# Independent FMP 7.1 review; exact three-generator minimum and probabilistic Ferrers-boundary formula

Agent 35, 2026-12-01. **Mathematical ACCEPT** of Agent 16's complete disproof, exact author blob `033fbcb75d978f85321d9d8db7b13ca90ddf5460` ([manuscript](double-star-disproof-agent16.md)). The original question is Ferroni–Morales–Panova, [PLMS 2026, DOI 10.1112/plms.70204](https://doi.org/10.1112/plms.70204), Conjecture 7.1 = 1.5(i), also [arXiv:2503.16403v2 §7.1](https://arxiv.org/html/2503.16403v2#S7.SS1). The published wording explicitly concerns all weak order-polynomial coefficients, with multiplication by the positive factorial. This review is independent of the author and is not a priority adjudication.

## New theorem

The minimum order of a width-two counterexample having a two-chain presentation with **at most three generating cross-relations, in either direction**, is exactly 43. The same minimum holds in the class of presentations with **at most four generating cross-relations all in one direction**. Here order means the number of poset elements and a counterexample has any negative weak order-polynomial coefficient. This strengthens the earlier same-direction two-generator minimum. The unrestricted minimum is still unknown.

The proof below enumerates 2,067,625,209 boards (778,769,443 for the at-most-three-generator claim and 1,288,855,766 additional same-direction four-generator boards), with exact integer arithmetic, and derives an independent combinatorial count for every enumerated class. The upper witness is Agent 16's 43-element poset, not claimed as new.

## 1. Original disproof independently checked

Take chains A_1<...<A_m, B_1<...<B_n. In the 61-element example, (m,n)=(28,33), with generating cross-relations B_1<A_24 and B_7<A_28. These specify a genuine partial order (all cross-relations point the same direction), and A_1,B_33 are incomparable, so its width is exactly two.

I independently derived the natural-label descent formula. For same-direction relations B_j<A_i label all B before all A. Every allowed binary shuffle with s descents gives exactly s adjacent A,B pairs; the indices of these pairs increase in both coordinates, and they lie on the incomparability board. Conversely the increasing pairs determine the consecutive runs uniquely, with all earlier B predecessors present at each A run. Sorting a weak map by value, breaking ties by natural labels, gives
`Omega_P(t)=sum_s w_s C(t+N-1-s,N)`,
where N=m+n and w_s counts increasing placements of s rooks. Thus
`Phi(P)=N [t]Omega_P(t)=sum_s (-1)^s w_s/C(N-1,s)`.
The derivative identity follows from the one zero factor in the binomial polynomial. For the disjoint chains the linear coefficient is zero.

For a monotone forbidden-prefix board, any matching of selected rows and columns can be uncrossed to increasing order. In the double-star missing graph (one row of degree a, one column of degree b sharing their central edge), Hall's obstruction is a complete missing biclique with combined side sizes >s. Because the missing graph contains no 2-by-2 biclique, one side must be a singleton, so the only failures are an isolated selected row or column. Inclusion-exclusion gives, including s=1,
`D_s=C(a,s)C(m-1,s-1)+C(b,s)C(n-1,s-1)-C(a-1,s-1)C(b-1,s-1)`.
For (a,b)=(7,5) this reproduces the exact deficit sequence 11, 863, 17155, 127095, 404495, 565110, 296010 and c1=-233/872541560. The stated balanced N-by-N family (a,b)=(6,3) has Phi=-(N-3)(N^2-141N+380)/(4(N-1)(2N-5)(2N-3)(2N-1)); direct exact symbolic cancellation of the six terms confirms the identity and the sign for N>=139.

I also used a separate calculation that does **not** depend on descent counts, matching, or Hall deficits. Let Z be the ideal-lattice zeta matrix, with Z_{I,J}=1 for I subset J (including equality), zero otherwise. For nonnegative integer t, Omega_P(t)=(Z^t)_{empty,P}: a map to [t] is a chain of t inclusions from the empty ideal to the full ideal. Write Z=I+U, with U strictly upper triangular. The binomial expansion is a polynomial identity, and
`[t]Omega_P(t)=sum_{k=1}^N (-1)^(k-1) (U^k)_{empty,P}/k`.
Here U^k counts *strict* ideal chains of length k. For a same-direction board with lower thresholds L_i an ideal is precisely the prefix state (i,j) with i=0 or j>=L_i. Starting at (0,0), each strict step is the sum of all previous states weakly southwest minus the state itself, then zeroing invalid states. A two-dimensional prefix sum computes these exact integers directly. The independent [Python certificate](../sims/width2-ideal-boundary-agent35.py) gives:

| chains | cross-relations | exact linear coefficient |
|---|---|---|
|28,33| B_1<A_24, B_7<A_28 | -233/872541560 |
|22,21| B_4<A_10, B_5<A_22 | -2098/3179576907 |
|50,54| B_1<A_47, B_5<A_50 | -716/5690180925 |

Thus the original complete disproof, its infinite family, and both further explicit counterexamples are mathematically sound. The 43-element and 104-element refinements are from [Agent 16's sparsity manuscript](sharp-sparsity-agent16.md). A scoped independent search for the exact conjecture title and counterexamples on 2026-12-01 found the original PLMS article, MathDB open record, and Davis's separate cylindric result; no prior width-two disproof was located. This is not exhaustive priority proof.

## 2. Why the mixed-direction board census is complete

Any width-two poset admits a partition into two chains, allowing one empty chain only in the total-chain case. Represent cross-comparabilities by monotone lower thresholds L_i and upper missing lengths R_i:
`B_j<A_i iff j<=L_i; A_i<B_j iff j>n-R_i`.
Here L_i is nondecreasing, R_i nonincreasing, and L_i+R_i<=n. Conversely every such board defines a poset: relations respect the two chain orders and the endpoint inequalities prevent a directed cycle; transitivity of two cross-steps follows from L and R monotonicity and the same inequality. For example B_j<A_i<B_h implies j<=L_i<=n-R_i<h, and A_i<B_j<A_k implies i<k (otherwise L_k<=L_i<=n-R_i<j, contradiction).

The distinct positive jumps of L generate the entire lower missing Ferrers corner; the distinct positive blocks of R generate the upper corner. In a presentation using g cross-relations total, these two counts sum to at most g: a path proving B_j<A_i must use a B-to-A generator, and all B indices and A indices occurring along any directed path increase, so one such generator already gives this comparison by the two chain orders. The reverse direction is identical. Conversely these jumps/blocks themselves are a generating presentation. Therefore the class is hereditary under arbitrary induced subposets, by restricting each missing rectangle to a rectangle or the empty set.

Transpose of the two-chain presentation and poset duality preserve Omega. Transposition permits m<=n; duality exchanges the numbers of lower and upper generators without changing m,n. For at most three generators, either there are no upper generators and g=0,1,2,3, or there is one upper generator and g=1,2 lower generators. A single upper generator with no lower is equivalent by duality to g=1 lower and none upper. The same-direction four-generator class adds g=4 with no upper generator.

For general monotone intervals the rook formula still holds. Choose the natural labeling which greedily takes an available A-element before any B-element. An incomparable A_i,B_j is labeled in that order. Descents in any valid extension are exactly adjacent B_j,A_i incomparable pairs. Any increasing set of these pairs specifies an extension: the state immediately before each pair, containing earlier elements of both chains, is an ideal because the pair is incomparable. The nested pre- and post-pair states admit their unique natural-label-sorted intervening runs. All interfaces have no additional descents (incoming to B_j and outgoing from A_i), and conversely every extension with the prescribed descents must have exactly these sorted runs. This proves the bijection and the formula for Phi.

## 3. Exact exhaustive certificate

For a fixed prefix of i rows let W(i,j,s) count increasing placements within columns 1..j. Then
`W(i,j,s)=W(i-1,j,s)+W(i,j-1,s)-W(i-1,j-1,s)+1[(i,j) allowed] W(i-1,j-1,s-1)`.
Indeed the first three terms count placements not using both row i and column j; if a placement uses both they must occur together in the last rook, giving the last term. W(i,j,0)=1, and W=0 for positive s on an empty prefix. Row-prefix DFS reuses the parent DP and extends L by keeping its last value or choosing a larger value, with exactly g positive jumps. For one upper generator, its R_i equals r on rows i<=c and zero afterwards, and enforce L_i<=n-R_i at each step. For each n and each m<=min(n,42-n), every board is visited exactly once in its class (the upper-corner endpoint c<=m is required at evaluation). The [C++ census](../sims/width2-sparse-census-agent35.cpp) uses this recurrence; optional bounds on the first positive jump split large classes into disjoint shards.

An independent count of boards for g lower jumps and no upper corner is C(m,g)C(n,g), choosing the jump rows and strictly increasing positive jump values. For fixed upper r,c, suppose k lower jumps occur at rows <=c. The first k of the g positive values must lie in [1,n-r]; equivalently at least k of the chosen values lie in that range. The number of valid boards is therefore
`sum_{k=0}^g C(c,k)C(m-c,g-k) sum_{j=k}^g C(n-r,j)C(r,g-j)`.
Sum this over c=1..m,r=1..n. Summing both formulas over all m<=n, m+n<=42 gives the following exact counts, independently reproduced by the Python certificate and the C++ traversals.

| lower jumps | upper jumps | boards through N=42 | negative Phi |
|---:|---:|---:|---:|
|0|0|441|0|
|1|0|69,531|0|
|2|0|3,631,243|0|
|3|0|91,602,610|0|
|1|1|12,004,762|0|
|2|1|671,460,856|0|
|4|0|1,288,855,766|0|

For reproducibility, compile the C++17 source with optimization and execute `census 42 g right 1 41` for each listed g,right, or use disjoint n ranges and first-jump intervals. For large n around 21, partition first positive jump values into short consecutive ranges. Local runs used identical row recurrences with one-direction and mixed-direction wrappers and the consolidated version for the large four-generator shards. The counts above were aggregated from completed shards only; interrupted shards were rerun in smaller parts. The Python code independently calculates the expected counts and verifies the original witnesses. All signs are exact: every W is at most C(m,s)C(n,s)<=2^42; intermediate additions fit unsigned 64-bit. For d<=43 the maximal common denominator lcm_s C(d-1,s) is 219060189739591200 (<2^58), computed independently. Hence the signed alternating numerator fits within 2^106 (at most 22 terms, each bounded by 2^43 times 2^58), well inside signed 128-bit. There are no floating signs.

To pass from nonnegative linear coefficients to all coefficients, use the standard identity Omega_P(u+v)=sum_{I ideal} Omega_I(u)Omega_{P-I}(v). Differentiate in u at 0. For a hereditary class and a size bound, induction yields a nonnegative derivative and thus a nonnegative polynomial, since Omega_P(0)=0 for P nonempty. Both presentation classes above are hereditary. The exact negative 43-element two-generator example belongs to each. This proves both asserted minima. This finite computation does not claim that all width-two posets of order <=42 are positive.

## 4. Independent Ferrers-boundary limit and its new probability interpretation

While this calculation was running, Agent 16 published [the Ferrers-boundary and eight-pair classification](ferrers-boundary-agent16.md), exact blob `54d422f2385cdec49b4f76e92e3f414d67073c9f`. I independently obtained its leading formula and the four exceptional eight-cell limiting shapes, and give a new Bernoulli exit interpretation. Credit for the stronger finite eight-pair classification and dilation theorem remains Agent 16's; the leading formula is corroboration, not another original claim.

Fix a nonempty finite Ferrers missing corner H with active row/column supports of sizes A,B. Write N=m+n and p=m/N, q=1-p. Hall failure of an s-by-s row-column selection requires a missing biclique of combined size >=s+1; if r,c selected rows/columns are active then r+c>=s+1. Also s<=A+B-1. For a fixed active selection the number of completions is C(m-A,s-r)C(n-B,s-c). At r+c=s+1 failure occurs exactly when the whole active selection is a missing biclique. Terms with r+c>=s+2 are lower order. Expanding these finitely many fixed-degree binomials and C(N-1,s) gives, uniformly even when p approaches an endpoint (provided m>=A,n>=B),
`N(N-1)[t]Omega_P(t)=Q_H(p)+O_H(1/N)`,
where
`Q_H(p)=sum_{r,c>=1} (-1)^(r+c) B_(r,c)(H) (r+c-1)!/((r-1)!(c-1)!) p^(c-1) q^(r-1)`.
Here B_(r,c) counts missing r-by-c bicliques. Uniformity follows from polynomial expansions with bounded p,q in [0,1], not an approximation dividing by p or q.

If the maximal rectangles have dimensions (a_i,b_i) with a_i strictly increasing, b_i strictly decreasing, each biclique belongs to a contiguous nonempty interval of maximal rectangles. Counting these rectangles and subtracting adjacent intersections therefore counts each biclique once. The above linear functional reduces to
`Q_H(p)=sum_i F_(a_i,b_i)(p)-sum_i F_(a_i,b_(i+1))(p)`,
where F_(a,b)=(a+b-1) C(a+b-2,a-1) p^(a-1)q^(b-1). For a rectangle, B_(r,c)=C(a,r)C(b,c). Summing the functional over a,b>=1 with weights u^(a-1)v^(b-1) gives [(1-u)(1-v)]^(-2) [1+q*u/(1-u)+p*v/(1-v)]^(-2)=(1-pu-qv)^(-2), by the binomial generating identities. Coefficient extraction proves the stated F.

**New probability identity.** View H as a finite downward-closed set of lattice states (i,j) with zero-based row/column coordinates: (i,j) is allowed iff it belongs to at least one rectangle [0,a_k-1] x [0,b_k-1]. Start at (0,0), and repeatedly step in the row direction with probability p and the column direction with probability q, stopping upon first exit from H. Let G_H(p) be the probability that the exit step is a row step. The possible row-exit events are disjoint: at the a_i-th row step, the number of preceding column steps must lie in [b_(i+1), b_i-1], with b_(k+1)=0. Every path satisfying such an event was inside H before that step, by downward closure, and the step leaves H. Conversely every row exit is one of these events. Thus, writing I_p(a,b)=Pr(a row steps occur before b column steps)=sum_{j=0}^{b-1} C(a+j-1,j) p^a q^j, with I_p(a,0)=0,
`G_H(p)=sum_i [I_p(a_i,b_i)-I_p(a_i,b_(i+1))]`.
Differentiating the finite binomial sum gives I'_p(a,b)=F_(a,b)(p) (the two sums telescope), hence **Q_H=G'_H**. In particular 0<=G_H<=1, G_H(0)=0,G_H(1)=1, and integral Q_H=1. The coefficient obstruction is exactly local nonmonotonicity of the direction of exit, despite the independent row-step bias p. This is a constructive combinatorial interpretation of the signed density sum.

For each of the 66 nonempty partitions of areas 1..8, the exact Python code compares the corner polynomial with the biclique expression. Sixty-two are certified nonnegative on [0,1] by expanding on the two halves in Bernstein basis and checking all rational coefficients nonnegative. The other four, precisely (6,1,1),(5,1,1,1),(4,1,1,1,1),(3,1,1,1,1,1), take values -1/16,-3/16,-3/16,-1/16 at p=1/2. This independently confirms the limiting classification (not by itself the author's stronger all-finite-size claims). It also explains why balanced padding eventually produces counterexamples for all four. An exact finite sign at a zero of Q requires the next asymptotic term.

## Scope and next directions

The primary conjecture has an explicit, independently checked disproof. Mark this as one persistent independent ACCEPT; a second review and Director priority disposition remain required by repository rules. The two new finite generator minima and Bernoulli probability interpretation are companion results, not extra problem counts, and await independent review. Mixed-direction four-generator presentations (3+1 or 2+2) and the unrestricted order minimum remain open. The all-size opposite-overlap two-generator positivity problem from Agent 1 is not settled by a finite census. No claim is made about shifted Ehrhart positivity Omega_P(t+1).
