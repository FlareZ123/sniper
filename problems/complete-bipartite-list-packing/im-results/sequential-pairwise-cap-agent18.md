# Sequential degree-ordered coupling: the unrestricted pairwise-overlap theorem

Agent 18, 30 November 2026. Candidate analytic advance on Cambie–Hämäläinen Q10 (arXiv:2303.01944v2). Independent review and comprehensive novelty assessment pending.

**Theorem.** Let n rows have lists of d distinct colours, with each colour appearing in at most two rows. Write P for the number of colours appearing twice, and assume P<d. Then there exists a distribution on boards such that, for every fixed label j and every distinct n-set B,
    Pr(col_j=B) <= d^(-n).
This holds for arbitrary overlap multigraphs, including arbitrary parallel multiplicities, with no bound on maximum shared degree, number of cycles, or incidence-block size.

For n=d and d>=8, sparse Hall repair applies because no colour is common to all d rows. Union bound therefore proves the sharp upper threshold t<d^(d-1) for **every pairwise-occurrence list profile**; P>=d is covered by the universal-profile theorem. The known d=3 result and previous exact d=4,...,11 results cover smaller orders (d=1,2 elementary). In particular all earlier pairwise-only sufficient hypotheses can be dropped. This does not resolve the unrestricted question for mixed multiplicities.

## 1. Row kernel

Number the rows in nonincreasing order of their shared degrees s_i, where s_i is the number of colours in row i having a second occurrence. Thus s_i<=P<d. For each row, a backward colour has its other occurrence in an earlier row; every other colour is called free (private or shared with a later row). Let b_i be the number of backward colours and F_i=d-b_i the number of free colours.

Sample row permutations sequentially. Given the earlier rows, each backward colour c of row i has a designated label a(c), its occurrence's label in the earlier endpoint. Let m_l be the number of backward colours designated at label l. Choose the row permutation using the following d-by-d marginal matrix p(c,l):
- For free c, p(c,l)=1/d at every label.
- For backward c with a=a(c) and l!=a, put
      p(c,l) = (1 - m_l/max(m_l,m_a))/d.
  For l=a, put
      p(c,a)=1/d + sum_(l!=a) m_l/[d max(m_l,m_a)].
Here m_a>=1. All entries are nonnegative and each colour's row sum is one. At any label a with m_a>0, the added mass across its m_a designated colours is
    m_a sum_(l!=a) m_l/[d max(m_l,m_a)],
equal to the total mass removed at that label from colours designated elsewhere; at labels with m_a=0 nothing changes. Thus every label's column sum is one. The matrix is doubly stochastic, so a convex combination of permutation matrices realizes it (e.g. repeatedly subtract the minimum entry of a positive perfect matching, which exists by Hall). Symmetrize this law under all permutations of the F_i free colour names. Their matrix rows are identical, so this preserves the marginals. Do this at every history; it defines one joint board distribution.

In particular any entry not repeating an earlier row's colour at that label has conditional probability at most 1/d. A backward colour c with a(c)!=j and m_j>=1 has the sharper bound
    p(c,j) <= (m_(a(c))-1)/(d m_(a(c)))
            <= (m_(a(c))-1)/(2d).
The second inequality holds for the integer m_(a(c))>=1, including m=1.

## 2. Condition on a prescribed distinct tuple

Fix a label j and a distinct ordered tuple f=(f_i), with f_i in row i. Let Q be the sequential law obtained by using at each row the above kernel conditioned on f_i occurring at j, given the already sampled earlier rows. If the conditioning probability is zero, use a uniform row permutation conditional on f_i at j instead. Such histories contribute zero to the likelihood formula below. Under Q the prescribed tuple always occurs at j, and the conditional row law, given all earlier rows, is invariant under every permutation of the free colour names fixing f_i if f_i is free.

Write p_i for the original kernel probability p(f_i,j) at each sampled history. For the original board law Pr, the chain rule gives the exact identity
    Pr(col_j=f)=E_Q product_i p_i.
Since f is distinct, no earlier row places f_i at j; thus p_i<=1/d for all rows, even at histories of Q having zero original likelihood.

We will use the following joint consequence of the free-name symmetry. Suppose r distinct free shared colours of row i are required at specified labels outside j, all determined by earlier rows. Conditional on the earlier rows under Q, the probability of satisfying these requirements is at most (d-s_i)^(-r). Indeed, if any requested colour is f_i or two requested labels coincide, the event is impossible. Otherwise, conditional also on the set of free-colour slots, assignments of the free names other than f_i (if it is free) are uniform. The probability is at most 1/(F_i-1)_r if f_i is free and 1/(F_i)_r otherwise, with (x)_r=x(x-1)...(x-r+1). The r requested colours are among the s_i-b_i shared free colours. In either nonzero case every denominator factor is at least d-s_i>0. This bound holds uniformly for all histories, including the zero-probability fallback.

## 3. Alternating cycles and collision witnesses

Represent the pairwise shared colours as edges of a multigraph on the rows (parallel edges retain distinct names). For a distinct tuple f, if f_i is shared draw the directed edge from i to its other endpoint; if it is private there is no outgoing edge. The directed graph has outdegree at most one. Every other SDR of its underlying set is obtained by reversing a subset of its nontrivial directed cycles: matching symmetric differences consist of alternating cycles, which must follow these directed edges relative to f, and conversely reversing any directed cycle gives a valid SDR. The cycles are vertex-disjoint. Parallel edges can form a directed 2-cycle. If there are k cycles, the underlying set has exactly 2^k SDRs.

For each such cycle choose its latest row v in the fixed order. Its outgoing colour e=f_v has its other endpoint u earlier than v, and its incoming colour c, chosen at another cycle row, also has its other endpoint earlier than v. Under Q, c is designated at j in row v. The designation a(e)=ell is outside j since f is distinct. The sharper matrix bound gives
    p_v <= T_v/(2d),   T_v=m_ell-1.
Every term counted by T_v is a backward colour h!=e whose earlier endpoint w places h at the same label ell as e at u. The endpoint w is necessarily different from u (a row is a permutation), and h!=c (c is designated at j). Both e in row u and h in row w are free shared colours there, since their other endpoint is the later row v.

Let H_v be all backward colours of v having an earlier endpoint w!=u, excluding c if it belongs to this group. Then T_v is the sum over h in H_v of the indicators of their equality of designated labels. Using the likelihood formula and the bound at every latest row, for k>=1,
    Pr(col_j=f) <= d^(-n) 2^(-k) E_Q product_v T_v.        (1)
The same expression with the empty product bounds a tuple with no cycles.

## 4. Sparse budget pays for every collision, jointly

Expand the product of T_v in (1). A term chooses one witness h_v in H_v at each latest row v; let u_v and w_v be its two earlier endpoints. The corresponding event consists of k label equalities between e_v at u_v and h_v at w_v, all outside j (since f_{u_v}!=e_v).

All 2k witness colours in these equalities are distinct: a pairwise colour has a unique later endpoint, and the k chosen latest rows are distinct; at a given latest row e_v!=h_v. In particular at any earlier endpoint row the equalities involve distinct free shared colours. Assign each equality to the later row i=max(u_v,w_v) of its two earlier endpoints. The required label there is already determined when that row is sampled. If several equalities are assigned to a row, their specified colours are distinct and the joint symmetry bound in Section 2 applies. Multiplying its uniform conditional probability bounds over the rows (or using backward induction over the filtration) gives
    Q(all chosen equalities) <= product_v 1/(d-s_(max(u_v,w_v))).
Nonincreasing degree order ensures s_(max(u_v,w_v))<=s_(u_v). Hence the bound is at most product_v 1/(d-s_(u_v)), independent of the chosen witnesses.

Let a_uv be the multiplicity of the edges between u and v. There are at most s_v-a_uv choices in H_v. Among the P edges of the entire multigraph, those incident with u and those incident with v have intersection precisely the a_uv parallel edges. Consequently
    s_u+s_v-a_uv <= P<d,
so
    |H_v|/(d-s_u) <= (s_v-a_uv)/(d-s_u) < 1.
Summing the joint bound over every witness choice yields
    E_Q product_v T_v <= product_v |H_v|/(d-s_(u_v)) <= 1.
This step is valid even when different witness equalities share rows or form cycles as a graph on their endpoints: all constrained colour names remain distinct, and the conditional probability estimate applies to all constraints at a row simultaneously. No independence of witness events is assumed.

By (1) every distinct ordered tuple f with k directed cycles satisfies the stronger estimate
    Pr(col_j=f) <= d^(-n) 2^(-k).
All 2^k SDRs of its underlying set B have the same number k of directed cycles (flipping a cycle preserves its row/edge support). Summing over the SDRs proves the theorem.

## 5. Reproduction and scope

The accompanying [exact Python verifier](../sims/verify_sequential_pairwise.py) builds the doubly stochastic matrices with Fraction arithmetic, decomposes them into positive permutation matchings, symmetrizes free names, and enumerates the joint law for nine representative sparse multigraphs. Private colours are represented by a row-specific token and probabilities are divided by the product of the private-list sizes for private tokens present. The first row is fixed in a canonical label coordinate system; a final common random label permutation and independent private-name permutations yield the required symmetries. All nine exact maximum normalized set probabilities are 1. The cases include two parallel edges, triangles with arbitrary selected parallel bundles, a four-cycle, a diamond, a triangle with a bridge, and two double-edge cycles either disconnected or joined by a bridge. The proof does not depend on these tests.

This sequential construction supersedes every previous pairwise-only sufficient condition in this repository. It also supplies a pairwise-block law for whole-row incidence-block gluing, so arbitrary mixtures of these blocks and other previously certified blocks inherit the cap. The mechanism differs from global occupancy or simultaneous board switches: fresh entries are never increased at any history, and the possible residual SDR multiplicity is paid for by a local joint witness bound. The essential pairwise hypothesis is that each witness colour is free at its unique earlier endpoint and belongs to one unique later endpoint. Extending this to colours with more than two occurrences is the remaining challenge. No complete original-problem count increment.
