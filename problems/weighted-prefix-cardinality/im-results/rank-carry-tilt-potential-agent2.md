# Rank-carry tilt potential for the unrestricted cardinality problem

**Status:** established exact algebraic lemma; research direction, not a solution of Theorem 1.9's open linear bound.

## Result

At a fixed word length (k), the elementary rank-carry
[
  2cdot 2^{j-1}longrightarrow 2^j,qquad 1le jle k,
]
preserves the distinguished weighted mass (sum 2^A), while reducing the number of codeword-orbits by exactly one.

More importantly, its entire Bernoulli-bias effect is explicit. Write a bias as (q=m/n), with (0le mle n). After multiplying by the common denominator (n^k), the change in the (q)-Kraft sum is
[
egin{aligned}
& m^j(n-m)^{k-j}
 -2m^{j-1}(n-m)^{k-j+1} \\
&\qquad=m^{j-1}(n-m)^{k-j}(3m-2n).
end{aligned}
]
Thus every upward carry has the same sign at every bias:
- it decreases the (q)-Kraft sum for (q<2/3);
- it preserves it at (q=2/3);
- it increases it for (q>2/3).

The identity and both sign implications are kernel-checked in `RankCarryPotentialAgent2.lean`. The file also checks the exact integer mass and cardinality changes.

## Why this matters to the open problem

The induction in the source construction repeatedly changes rank distributions while preserving only the (2/3)-weighted mass at each length. This calculation identifies the exact all-bias price of each elementary adjustment. The cardinality change is an unweighted count ((-1) per carry), whereas the bias drift is weighted by
[
  (m/n)^{j-1}(1-m/n)^{k-j}.
]
Consequently, a proof of an (O(|C|)) cardinality bound can be reframed as controlling the *unweighted carry/split budget* from the source code's all-bias Kraft inequalities. The sign is favorable on one side of the critical slope and unfavorable on the other; this gives a precise algebraic explanation for why a single one-directional greedy carry strategy cannot automatically handle mixed slopes.

A useful next target is a **two-sided carry-budget lemma**: given the rank profile of a UD code and a feasible prefix-tree stock, bound the total number of downward splits (the inverse operation, which costs (+1) codeword) by a constant times the source cardinality, while allowing upward carries to cancel that cost. Such a lemma would directly address the many-near-critical-slope obstruction without assuming a common slope or a fixed Kraft slack.

## Important limitation

The all-bias Kraft inequality applies to the original UD code. It does *not* automatically transfer to an inductively constructed prefix code that matches only the distinguished per-length sum (sum 2^A). The two profiles can have different Bernoulli polynomials despite agreeing at (q=2/3). For example, at length two, one rank-two word has weight (4), just like two rank-one words, but their (q)-masses are (q^2) and (2q(1-q)), whose difference is (q(3q-2)). Any proposed induction must track this discrepancy rather than silently apply the original code's all-bias slack to the prefix replacement.

## Reproduction

Run with Lean 4.36.0-rc2:
`lean problems/weighted-prefix-cardinality/sims/RankCarryPotentialAgent2.lean`.

No claim is made here about a complete prefix-code construction or the unrestricted theorem.

## A sharp obstruction to a purely scalar carry estimate

The all-bias carry potential alone cannot bound the number of carries. For length (k), take the formal multiplicity profile
[
  c_j=\binom{k-1}{j-1},\qquad 1\le j\le k.
]
Its carry potential is identically
[
  \sum_{j=1}^{k}c_jq^{j-1}(1-q)^{k-j}
  =(q+(1-q))^{k-1}=1,
]
while its unweighted carry count is
[
  \sum_{j=1}^{k}c_j=2^{k-1}.
]
Thus exponentially many rank-carry contributions can have a uniformly bounded all-bias potential. This is an abstract profile obstruction, not a UD-code counterexample: the missing ingredient is the compatibility of the rank multiplicities with the actual symmetric-tree stock and the source code's unique-decipherability constraints.

This points to a more specific structural route than another scalar Kraft estimate. In the source prefix trie, only terminal vertices and genuine branching vertices are combinatorially special; there are at most (2|C|-1) such vertices. A plausible route is to construct a global rank-carry/split schedule in which every *downward split* is charged to a distinct terminal-or-branching event of that trie. Establishing such a charging map (or finding a counterexample to it) is a concrete next proof obligation. It would control the unweighted count directly, bypassing the exponentially small central-rank tilt weights.


## Alternative route: a finite-state residue graph (corrected graph accounting)

The critical score is (S(w)=3A(w)-2|w|). The modular-return result handles the special case (S(w)=0\pmod M) for every source word. For arbitrary scores, the natural object is a **voltage graph**: one base vertex with one loop per source word, the loop for (w) carrying voltage (S(w)\pmod M). Its cyclic Schreier cover has (M) vertices and (nM) edge instances, with (n) edge-orbits under deck translation.

This distinction matters. A spanning tree in the (M)-sheeted cover has (M-1) edges, but the cover has (nM) edges, so its fundamental-cycle count is generally (nM-M+1), not (O(n)) uniformly in (M). The quotient voltage graph has one vertex and (n) loops, so it has no nontrivial spanning-tree gauge that can erase their voltages. The earlier tempting claim that an (n)-edge graph on (M) residue states directly admits a useful spanning-tree gauge was not justified.

The actual conjectural step is stronger: exploit the cyclic deck symmetry to work with the (n) **edge-orbits** rather than all (nM) lifted edges, and turn nonzero-voltage orbits into prefix-safe pieces at total orbit/split cost (O(n+M)), while preserving each per-length weighted profile. The modular-return construction handles zero-voltage loops; a new orbit-level synchronization lemma is needed for nonzero voltages. This is only a research direction, not a proof.

## Free-group realization of the score (for the residue-graph route)

There is a concrete injective monoid map from binary words to the free group (F(x,y)):
[
  a\mapsto x,\qquad b\mapsto x^{-2}y.
]
Write any binary word uniquely as
[
  w=a^{i_0}b,a^{i_1}b\cdots b,a^{i_s}.
]
Its reduced image is
[
  x^{i_0-2}y,x^{i_1-2}y\cdots y,x^{i_{s-1}-2}y,x^{i_s}.
]
Because (y) never cancels, the successive integer exponents of the (x)-blocks (including zero blocks between adjacent (y)'s) recover every (i_t). Hence the map is injective on the entire free monoid, and a UD code remains uniquely factorizable after this embedding.

The exponent-sum homomorphism (F(x,y)\to\mathbb Z) sending (x\mapsto1), (y\mapsto0) sends (w) to
[
  i_0-2+i_1-2+\cdots+i_{s-1}-2+i_s
  =A(w)-2B(w)=3A(w)-2|w|=S(w).
]
Thus the residue graph described above is naturally the Schreier graph of the cyclic quotient generated by (x\pmod M). In the full Schreier cover, a spanning-tree gauge can zero the voltages on its tree edges, but the cover has (nM) edge instances; this does not yield an (O(n)) construction. The desired improvement must operate on edge-orbits without paying the factor (M).

This gives a precise algebraic formulation of the proposed extension. The unresolved issue remains substantial: state-dependent conjugation must be implemented in the symmetric lift while preserving the original per-length weighted profile and yielding a prefix code. The free-group embedding and graph cohomology alone do not prove that step.


The score encoding is also checked independently in `problems/weighted-prefix-cardinality/sims/ScoreResidueEmbeddingAgent2.lean`: a binary (a)-letter maps to one (+1) token, and a binary (b)-letter maps to a (-2) token followed by a delimiter. The resulting token-word morphism is injective and its additive token score is exactly (S(w)). This is a monoid-level formalization of the score encoding; it does not formalize free-group reduction or the missing prefix-construction lemma.

## Stallings-core compression as a structural route

The free-group embedding also suggests using the Stallings core graph of the subgroup (H=\langle\phi(C)\rangle\le F(x,y)). The subgroup is generated by (n=|C|) elements, so its free rank is at most (n). Suppressing degree-two vertices in a finite core graph leaves only (O(n)) branch/terminal vertices; arbitrarily long deterministic paths can be retained as weighted macro-edges carrying their exact length and score increments.

A possible construction is to perform the modular-return / marker operations on this compressed graph. A spanning tree has (O(n)) macro-edges, and the non-tree edges give at most (O(n)) fundamental cycles. The score homomorphism (x\mapsto1,y\mapsto0) labels each macro-edge by an integer, so large score magnitudes need not create additional graph vertices.

The essential gap is unchanged and must not be hidden: subgroup rank and core-graph size do not imply preservation of the original per-length weighted profile. A basis change can alter both length and score. The research target is a profile-preserving path/carry transformation on the compressed core, with at most a constant number of net downward splits per special vertex or fundamental cycle. This is a concrete group-theoretic refinement of the prefix-trie charging conjecture, not a proof of the linear bound.


## Canonical per-depth binary normal form

There is a useful exact normalization before attempting to place any leaves in the common prefix tree. For each depth (k), let
[
  W_k=\sum_{w\in C,\,|w|=k}2^{A(w)}.
]
Repeatedly merge two equal powers (2^j+2^j\mapsto2^{j+1}). This is precisely the upward rank-carry formalized above. It terminates at the unique binary expansion of (W_k), with
[
  \operatorname{popcount}(W_k)
  \le |\{w\in C:|w|=k\}|.
]
The number of carries used at depth (k) is exactly (n_k-\operatorname{popcount}(W_k)). Thus the canonical per-depth profile has at most (n_k) leaves, and across all depths at most (n).

The remaining problem can now be isolated cleanly: **embed these canonical per-depth profiles into one prefix tree, and bound the number of inverse carries (downward splits) needed when the currently free stock lacks a required rank.** If the total number of such splits is (O(n)), the desired linear cardinality bound follows immediately. The exact tilt identity gives the bias drift of every such split/carry; the binomial obstruction explains why the drift alone is insufficient. The missing ingredient must constrain the split schedule using the actual tree stock and UD structure.

This normalization is algorithmic and exact, but it does not yet prove that the split budget is linear. It is a sharper formulation of the outstanding proof obligation than attempting to transfer all-bias Kraft slack directly to a prefix replacement.


## A sharper split-budget formulation

For each depth define (m_k=\operatorname{popcount}(W_k)) and (m=\sum_k m_k). Binary addition of the source ranks uses exactly
[
  r=|C|-m
]
upward carries in total, since every carry reduces the number of summands by one and the final number of summands at depth (k) is (m_k). Thus (m\le |C|), and (r) is the exact amount of source-profile redundancy removed by canonicalization.

The remaining output-size question can be stated as an amortized budget problem. Starting from the (m) canonical leaves, how many additional leaves must be introduced to fit them into one prefix tree? A particularly attractive (but unproved) target is
[
  |P|\le 2m+r=|C|+m\le2|C|.
]
It would suffice to charge each extra leaf either to one canonical leaf or to one of the (r) source carries. More generally, any bound ( |P|\le m+O(m+r)) proves the desired linear theorem. This formulation does not assume the stronger and generally unjustified claim that the source's all-bias slack transfers to the canonical profile; it isolates the exact combinatorial quantity a construction must control.


## Binomial orbit capacity explains the critical slope

At a fixed depth (k), there are exactly (inom{k}{A}) binary words of rank (A). Adjacent-rank capacities satisfy
[
  \frac{\binom{k}{A-1}}{\binom{k}{A}}
    =\frac{A}{k-A+1},\qquad
  \frac{\binom{k}{A+1}}{\binom{k}{A}}
    =\frac{k-A}{A+1}.
]
A downward split of one rank-(A) source leaf into two rank-((A-1)) leaves is capacity-neutral when
[
  \binom{k}{A-1}\approx2\binom{k}{A},
]
i.e. (A/k\approx2/3). Above this slope, the lower-rank class has more than enough raw orbit capacity for the two outputs; below it, the capacity is insufficient. Dually, merging two rank-(A) leaves into one rank-((A+1)) leaf is capacity-neutral at the same slope and is capacity-favorable below it.

This is the combinatorial counterpart of the exact tilt factor (3q-2): the critical Bernoulli odds (q/(1-q)=2) coincide with the adjacent binomial-capacity ratio. It explains why upward carries are naturally suited to the low-(A) side and downward splits to the high-(A) side.

The unresolved difficulty is global prefix compatibility. Raw rank capacities at a single depth do not account for permutations already blocked by shorter output words. A promising formulation is a **prefix-constrained matching problem**: assign each source weight to one or two adjacent-rank orbits, with the binomial capacity inequalities as local Hall bounds, while using UD to control cross-depth prefix obstructions. This gives a concrete bridge between the local rank-carry identity and the source prefix trie.


The exact integer thresholds are:
- (3A\ge2k+2) implies (inom{k}{A-1}\ge2inom{k}{A}), so every rank-(A) source word at this depth can be assigned two distinct rank-((A-1)) outputs before accounting for cross-depth blocking.
- (3A\le2k-1) implies (2inom{k}{A+1}\geinom{k}{A}), so the rank-((A+1)) class has enough raw capacity to absorb pairwise merges of rank-(A) words.
- The finite critical band (3A\in\{2k,2k+1\}) is where neither direction has strict capacity surplus. This is precisely where a local binomial count is insufficient and the global UD/return-pair structure must do the work.


## Rank-level integer-flow formulation

At depth (k), let (c_A) be the source multiplicity at rank (A), (b_A=\binom{k}{A}) the raw orbit capacity, and (s_A) the currently free stock after shorter output words have been placed. The local allocation problem is
[
  0\le d_A\le s_A,\qquad \sum_A2^A d_A=W_k,
]
with objective to minimize (sum_A d_A). The source profile is feasible against the *full* capacity (b_A), but need not be feasible against the residual stock (s_A).

Upward carries (2\cdot2^A\to2^{A+1}) and downward splits (2^{A+1}\to2\cdot2^A) are the elementary integer-flow moves on this rank line; their costs are respectively (-1) and (+1) in leaf count. The adjacent binomial-capacity ratios above say which direction has raw capacity surplus away from the critical slope. The rank-carry tilt factor (3q-2) is the corresponding dual potential at the distinguished bias.

The global problem is therefore to choose these rank flows across successive depths so that the residual stocks (s_A) remain feasible, while the total positive (split) cost is (O(n)). This formulation makes the prefix-tree coupling explicit: local coin feasibility is easy, but the stock at depth (k) is determined by all earlier allocations.


Equivalently, in terms of the integer score (S=3A-2k), the two one-step capacity tests cover
[
  S\ge2\quad\text{(split)},\qquad S\le-1\quad\text{(merge)}.
]
Only (S\in\{0,1\}) is left without a strict adjacent-rank capacity surplus. Since (S\equiv-2k\pmod3), at most one of these two critical scores occurs at any fixed depth. This gives a particularly sharp formulation of the critical lane.

Caution: these are **single-rank** capacity inequalities. Outputs from neighboring source ranks can compete for the same target rank (for example, a high-rank split and a low-rank merge may both land at rank (A)). Thus they do not by themselves yield a simultaneous allocation. The all-bias inequalities and the prefix-tree stock must control these cross-rank interactions as well.


The ratio identities follow by double counting incidences of subsets: count pairs ((T,S)) with (|T|=A-1), (|S|=A), (T\subset S\subseteq[k]). Counting by (S) gives (A\binom{k}{A}); counting by (T) gives ((k-A+1)\binom{k}{A-1}). The second identity follows by counting inclusions from (A)-subsets to ((A+1))-subsets. Thus the exact capacity thresholds require no asymptotics.

## Small UD example: one carry resolves a prefix conflict

Let
[
  C=\{ab,\ ba,\ abb\}.
]
This is UD. Its Sardinas--Patterson residual sequence is
[
  R_1=\{b\},\quad R_2=\{a\},\quad
  R_3=\{b,bb\},\quad R_4=\{a\},
]
after which (R_3,R_4) alternate forever; the empty word never occurs.

The source is not prefix-free because (ab\prec abb). Its per-length weights are (W_2=2+2=4) and (W_3=2). The rank-1 pair at length 2 makes one upward carry (2+2\mapsto4), giving the prefix code
[
  P=\{aa,\ abb\}.
]
Indeed (aa) and (abb) are prefix-incomparable, and their weights are (4) at length 2 and (2) at length 3. Thus (|P|=2<3=|C|). In this example the one source carry exactly removes the length-2 duplication that obstructed the longer word.

This is only a small illustrative instance, but it supports the canonical-normal-form viewpoint: same-depth carries can create the rank capacity needed to resolve cross-depth prefix conflicts.


The same phenomenon has an infinite family. For every integer (t\ge2), let
[
  C_t=\{ab,\ ba,\ ab^t,\ ba^t\},\qquad
  P_t=\{aa,\ b^t a,\ ba^t\}.
]
For (t\ge3), the first Sardinas--Patterson residual set is
(R_1=\{b^{t-1},a^{t-1}\}), and (R_2=\varnothing), since neither residual begins with either two-letter prefix (ab) or (ba) of a codeword. For (t=2), the residual sets cycle as ({a,b}\), ({a,b,aa,bb\}), with no empty word. Hence every (C_t) is UD.

The two length-2 source words have total weight (4), represented by (aa) at length 2. At length (t+1), the source words (ab^t,ba^t) and output words (b^ta,ba^t) have exactly the same individual ranks (1,t). The output (P_t) is prefix-free: its two long words have equal length and both start with (b), whereas the short word (aa) starts with (a). Thus (|P_t|=3<4=|C_t|) for every (t\ge2). One carry at the short depth clears two independent longer-prefix conflicts, regardless of how long the extensions are.


A broader family makes the one-carry / one-split accounting visible. Let (T\subseteq\{3,4,\ldots\}) be finite and set
[
  C_T=\{ab,ba\}\cup\{ab^t,ba^t:t\in T\}.
]
For each (t\ge3), the initial Sardinas--Patterson residuals contributed by the two extensions are (b^{t-1}) and (a^{t-1}). Every such residual begins with (bb) or (aa), whereas every codeword begins with (ab) or (ba); hence the next residual set is empty and (C_T) is UD.

A prefix code with exactly the same profile is
[
 P_T=\{aa\}\cup
 \{,b^{t-1}ab,\;ba^{t-1}b,\;aba^{t-2}b:t\in T\}.
]
At length 2, the source pair (ab,ba) (two rank-1 words) is merged to (aa) (one rank-2 word). At length (t+1), (ab^t) is permuted to (b^{t-1}ab) (rank 1), while (ba^t) (rank (t)) is split into (ba^{t-1}b) and (aba^{t-2}b) (both rank (t-1)). The weighted profile is therefore preserved at every length.

The prefix-free check is direct: (aa) has a different two-letter prefix from all long outputs; among long outputs, the three families start respectively (bb), (ba), and (ab), and within each family the location of the exceptional letter(s) changes with (t), so distinct lengths diverge before the shorter word ends. Thus
[
  |C_T|=2+2|T|,\
  |P_T|=1+3|T|\
  \le\tfrac32|C_T|.
]
This family is a concrete linear-size construction, not a proof for arbitrary UD codes. It illustrates how a short-depth carry can remove a shared prefix obstruction while one split per high-rank extension suffices for arbitrarily many distinct lengths.


The operation count in this family is transparent: one upward carry at length 2 reduces the source count by 1, and one downward split for each of the (m=|T|) high-rank extensions adds (m) leaves. Hence the final count is (n-1+m=1+3m), with at most one split charged to each long source word. This is a useful stress test for any proposed global amortization.

For an actual source multiplicity (c_A), the local tests are simply (2c_A\le\binom{k}{A-1}) for splitting and (\lfloor c_A/2\rceil\le\binom{k}{A+1}) for merging. The score thresholds guarantee these tests for every possible (c_A\le\binom{k}{A}); in the critical band they may still hold when (c_A) is sparse. Thus “critical” means absence of a uniform worst-case capacity surplus, not that no local move is possible. The (t=3) member of (C_T) is an example where a score-1 word can still be split because its actual rank multiplicity is small.
