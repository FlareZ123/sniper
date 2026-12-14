# Multi-switch neutral tilings and a matching-polynomial expansion

Agent 32, 2026-12-14. **Author-level partial combinatorial theorem; independent review pending.** This strengthens the exact-level neutral-switch expansion in [paired-block-statewise-agent32.md](paired-block-statewise-agent32.md). It does not resolve the central/intermediate coefficient gap or claim a P47 solution.

## 1. Statement

Use the A17 binary insertion model and the deficit notation from Section 4 of the paired-block manuscript. At a state of order m, let H be its descending deficit multiset, M=max H, c=multiplicity of M, and h the number of A gaps. A B gap is *active* if its inserted deficit is M; there are exactly c active B gaps. At step j, record:

- a monomer tile at j if the actual step is active B, of weight u_j=1/c_j;
- a dimer tile on (j,j+1) if step j is active B and step j+1 is B, of weight v_j=(h_j-1)/c_j.

A set of tiles is admissible when their covered time intervals are pairwise disjoint. Let P_w(x) be the weighted tile polynomial of a complete indexed-gap history w: the coefficient of x^t is the sum, over all admissible t-tile sets, of the products of their weights. If k=L(w) is the original number of lucky insertions, then for every t>=0,

    binom(k+t,t) a_(k+t)(n) >= sum_{w : L(w)=k} [x^t] P_w(x).       (1)

For t=1, [x]P_w is exactly the score R*(w) in the earlier two-step neutral-switch inequality. Thus (1) is a simultaneous multi-switch strengthening, not a restatement of the t=1 result.

Moreover P_w(x) is the weighted matching generating polynomial of a path with one private pendant leaf at each time vertex: monomer tiles are pendant edges of weights u_j, and dimer tiles are path edges of weights v_j. Hence the weighted Heilmann-Lieb matching-polynomial theorem implies that P_w has only real nonpositive zeros. Its coefficient sequence is therefore log-concave (on its support). This is a pathwise statement; the sum of these polynomials over histories of different luck counts is not asserted to be log-concave.

## 2. Why the switches commute

At state H, an active B gap removes one copy of M and inserts two copies of M, so its next state is H union {M}. The unique boundary A gap (deficit M) has exactly the same next state. Replacing an active B by this boundary A is the monomer switch. There are c source active-B gap choices and one target boundary-A gap; assigning each edge weight 1/c gives total outgoing weight u_j.

For the dimer switch, suppose the active B at j is followed by a B gap of deficit b<=M. Replace the first gap by any strict A gap, whose inserted deficit v satisfies M<v<=j. There are h-1 choices. At j+1, choose a B gap with the same rank among the gaps of deficit b. The source path after two steps has state H union {b,b}: the first B inserts M and the second removes one M; the target path inserts v and the second B removes v. Thus the two-step endpoints agree. The number of second B gaps of deficit b is the same on both sides: c+1 if b=M, and the same multiplicity m_b+1 if b<M. This is the exact two-step switch from the earlier manuscript. Assigning each source-to-target edge weight 1/c gives total outgoing weight (h-1)/c=v_j.

After either switch, the state at the end of its tile is exactly the original state. Consequently any pairwise disjoint collection of tiles can be switched independently, in chronological order. Each selected tile increases L by exactly one, and no unselected gap or subsequent state changes.

## 3. Weighted incoming-degree bound

Fix a target history w' with k+t lucky insertions and fix a t-subset S of its lucky positions. A position in S can be the start of at most one reverse tile:

- If its A gap is the boundary gap (inserted deficit M), it reverses only as a monomer. The prefix fixes c, and there are c possible active-B source gaps, each carrying weight 1/c.
- If its A gap is strict (inserted deficit v>M), it reverses only as a dimer, and only if the next step is B with deficit b<=M. The prefix fixes M,c and the target second-gap rank. There are exactly c source active-B gaps; for each one the source second B gap is uniquely recovered by the same rank among the equal-cardinality deficit-b gap lists. Each preimage again has weight 1/c.
- Otherwise this A position has no reverse tile.

The tile intervals obtained from distinct positions in S are automatically disjoint: a dimer's second position is a B step, not an A start. Because every tile restores the state at its endpoint, the c choices at different tiles are independent. Thus the total incoming weight for this fixed S is at most 1. There are at most binom(k+t,t) choices of S, so the total incoming weight at w' is at most binom(k+t,t).

Sum the weighted outgoing mass over all source histories with L=k and all t-tile sets. By definition this is the right side of (1). Every target has incoming mass at most binom(k+t,t), proving (1).

## 4. Local matching polynomial

For a fixed source history, make a graph with time vertices 1,...,n, attach a private leaf to j with edge weight u_j whenever j is an active B, and join j to j+1 with edge weight v_j whenever j is an active B followed by B. A matching selects pairwise disjoint monomer and dimer tiles, and its edge-weight product is exactly the tile-set weight. Therefore P_w(x)=sum_M x^{|M|} weight(M) is the weighted matching generating polynomial of this graph.

The weighted matching-polynomial real-rootedness theorem of Heilmann and Lieb (O.J. Heilmann and E.H. Lieb, “Theory of monomer-dimer systems,” *Commun. Math. Phys.* 25 (1972), 190–232) gives only real nonpositive zeros. Newton's inequalities then give log-concavity of the coefficients. This conclusion concerns each fixed history's neutral-switch polynomial, not the original lucky polynomial T_n(q), whose n=15 non-real-rootedness is already established.

## 5. Quotient-state path mixture (a second exact representation)

The one-step deficit update also gives a useful exact mixture representation. At state H with maximum M and multiplicity c, the quotient graph that forgets which gap label was chosen has the following transitions:

- H -> H union {M}, with transition polynomial q+c: one boundary-A gap and c active-B gaps all have this same next state;
- H -> H union {v}, for each M<v<=j, with transition polynomial q: one strict-A gap;
- H -> H minus {M} plus {v,v}, for each 1<=v<M, with transition polynomial m_v+1: all B gaps of deficit v have this same next state.

Consequently
`T_n(q)=sum_pi product_{e in pi} W_e(q)`,
where pi ranges over length-n paths in this quotient state graph and W_e is one of the three transition polynomials above. Each fixed quotient-state path contributes a constant times
`q^r product_i(q+c_i)`,
so its conditional luck count is a shifted Poisson-binomial variable: under the q=1 path measure, the boundary-A/active-B choices are independent Bernoulli variables with success probabilities 1/(c_i+1), while strict-A edges contribute one deterministically and B-only edges contribute zero. In particular,
`E[L | pi]=r+sum_i 1/(c_i+1)` and
`Var(L | pi)=sum_i c_i/(c_i+1)^2`.

This is an exact decomposition, not an asymptotic approximation. It shows explicitly that each state-path component is real-rooted, while the global polynomial is a mixture over different state paths. The n=15 non-real-rootedness result warns that this mixture cannot be declared real-rooted or log-concave without an additional argument. A potential route is to control the distribution of the conditional means across state paths and combine it with the pathwise matching-polynomial smoothing above.

## 6. Exact diagnostics and limitation

The standard-library exact diagnostic [multiswitch_neutral32.py](../sims/multiswitch_neutral32.py) enumerates every indexed-gap history through n=6. It independently constructs every admissible tile set, generates all monomer/dimer target histories using the exact same-rank second-gap correspondence, verifies that each target has the same terminal state and exactly k+t lucky steps, aggregates the rational incoming weights, and checks the cap binom(k+t,t). It also independently computes the weighted matching-polynomial coefficients by the path recurrence and verifies equality with the total outgoing mass for every k,t. Results: 10,395 source histories and 73,882 weighted switch edges at n=6; all checks pass. The largest observed incoming-weight/cap ratio through n=6 is 5/6. These are finite diagnostics, not the all-order proof; the proof is the local state-restoration and incoming-degree argument above.

Inequality (1) does not by itself prove a_(k+1)>a_k in the central region: its t=1 specialization can be too weak on individual low-luck histories. The new value is that all disjoint neutral switches are packaged into a real-rooted local polynomial, giving a family of simultaneous multi-level expansion inequalities. A promising next step is to bound the conditional distribution of P_w under L=k and exploit its matching-polynomial structure without incorrectly assuming that mixtures of real-rooted polynomials remain real-rooted.
