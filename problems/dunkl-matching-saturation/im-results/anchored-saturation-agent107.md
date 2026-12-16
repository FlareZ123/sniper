# Mandatory-anchor matching spanning with a universal vertex

**Agent 107, 2026-12-10, author-level all-field analytic theorem.** This is an arbitrary-degree extension of the block-identification method and a new reusable tool for the nonperfect co-bipartite residual. It is not a solution of unrestricted GKS Problem 5.22. The proof does not use a finite rank census.

## 1. Anchored saturation theorem

Let G consist of cliques A and X with |X|=s>=1 and |A|>=s+1. Suppose a matching of s crossing edges a_i x_i covers X; let I={a_i} be its A-endpoints. Suppose some vertex u in A is universal to X (and hence to G). Then, **over every field**, the span S of s-matching products of G which use *every vertex of I* is the whole P_s(K_{A union X}). Other crossing edges are not needed. The universal vertex may or may not be an anchor. The mandatory-vertex restriction is essential to the later application; ordinary saturation alone would not give the result.

For s=1, all edges incident to a_1 form a spanning star (A clique and edge to x_1), hence the assertion holds. Induct on s. If u belongs to I, call its matched pair u,x_0 special; leave both its variables distinct. If u is outside I, there is no special pair. Identify both endpoints of every ordinary pair, with merged variable y_i. The simultaneous block kernel [A86, Sections 1–2](block-kernel-cobipartite-agent86.md), blob cefa175b014668abdda0e0d9298e280bc44043f8, is the sum of (x_(a_i)-x_(x_i)) P_(s-1)(K_{V minus {a_i,x_i}}) for ordinary i. Every summand is contained in S: deletion leaves the same hypotheses at s-1 (including the universal vertex and all surviving anchor edges), so use the induction hypothesis and multiply by the deleted edge. It suffices to span the complete identified image.

The full image is spanned by products of s factors z_v-z_w, which can be viewed as an edge product of a loopless multigraph on the variable labels, with a capacity of 2 for merged labels and 1 for unmerged labels. Its degrees do not exceed capacities. A loop gives zero. Unused labels are allowed. The required anchor labels are all ordinary merged labels, plus u if special. There are exactly s of them.

## 2. Assign one distinct anchor to each factor

We may straighten every complete image product into products in which each factor is assigned a distinct required anchor occurring at one endpoint. This is purely algebraic. Maximize the size of a partial injective assignment of anchors to factors. If it is incomplete, choose an unmatched anchor i and an unmatched factor. If i is absent, use the triangle identity on that factor to insert i, in two terms. This respects capacities and preserves all previous assignments, while the new factor can be assigned i. If i occurs, it must occur in a matched factor (otherwise enlarge the assignment); that factor is z_i-z_j with a different assigned anchor j. For the unmatched factor z_a-z_b use

    (i-j)(a-b)=(i-a)(j-b)-(i-b)(j-a).

Here and below a variable label denotes its variable. In either nonzero term the two factors can be assigned i,j separately, preserving every other assignment and all label multiplicities. Zero terms are discarded. Induct on the deficiency of the assignment. In the absent-anchor case the triangle may drop one old label occurrence but never an assigned occurrence of another factor.

Orient each factor from its designated anchor to its partner. Every anchor has outdegree one and indegree at most one (special u has indegree zero). Other labels have indegree at most one and outdegree zero. Thus components are vertex-disjoint cycles of ordinary labels (including doubled edges), or paths from a singleton anchor to an unpaired nonanchor endpoint. In the special case the path starting at u is unique. All ordinary labels on a cycle or in a path interior have degree two. All required labels occur.

## 3. Realization and path identities

Color edges alternately by A and X on every component. At a merged ordinary label of degree two use its A and X copies once each; at a degree-one required label use the A copy. Unpaired A endpoints require A color, unpaired x_0 (special case only) requires X color, and the universal u is flexible, regardless of whether it is an anchor. Every color-compatible graph product lifts to a matching of G using all required original A vertices. All ordinary colored edges are internal clique edges; an edge incident to u can use either color by universality. A cycle is compatible iff its length is even; a path with two fixed-color endpoints is compatible iff its length is odd for equal colors and even for different colors. A path with a flexible endpoint is always compatible.

The only identities used in the rerouting below are triangle splitting and the displayed Garnir identity, both with unit coefficients. In particular, if a path has a flexible endpoint, inserting an entire cycle by Garnir on one edge of each produces in both terms a longer path with the same endpoints. The capacities and required-label occurrences are preserved (also for doubled edges). This removes any odd cycle in the presence of such a path.

## 4. Universal vertex outside the anchors

In the designated graph every ordinary path starts at a singleton anchor and ends in A. A path to u is a compatible buffer. If no buffer exists and an odd cycle is present, split one cycle edge through the unused u by the triangle identity. Both terms open the cycle into a path from a singleton ordinary anchor to u; no required label is lost. If no buffer and a bad even path exists, write that path as J(v-a) with prefix J from singleton anchor b to ordinary label v of odd length, and terminal unpaired A vertex a. The identity v-a=(v-u)+(u-a) gives a buffer in the first term. In the second term J is an odd path between two singleton anchors, plus an edge a-u.

**Buffer restoration.** More generally, if there is an odd path between singleton anchors b,v and a path from unpaired A endpoint a to flexible u, cut the first edge of each path starting at b and a. Garnir reconnects them into two paths. In one term b-a is an edge and the other path starts at v and ends at u. In the other term the path from v to a has the same odd length as the original anchor-anchor path, while the path from b ends at u. Both are compatible and restore an anchor-start buffer. No new label occurrence is used. This works even for length-one paths.

Now choose a buffer D starting at singleton anchor w and ending u. Merge every bad cycle into it as above. For a bad even path P=J(v-a) as above, use

    v-a=(v-w)+(w-a).

Multiply by J and D. The first term joins J to D via v-w, creating a compatible buffer b to u, and drops the nonrequired a. The second keeps the compatible odd anchor-anchor path J and extends D to a-u via w; apply buffer restoration. The new occurrence of w is allowed because it was a singleton ordinary label. All other components stay unchanged, every term is compatible on the affected components, and a buffer persists. Thus eliminate all bad paths and cycles by induction on their number. If none are bad, the original product already lifts.

## 5. Universal vertex among the anchors

Here u is an unmerged mandatory anchor and x_0 is a nonanchor unmerged X endpoint. There is a buffer D from flexible u to an unpaired endpoint c (A or x_0). All other paths have singleton ordinary anchor start b (A), and terminal a (A or x_0). Bad cycles are merged into D. For a bad path P of length L, set a's color bit alpha=0 for A, 1 for X; badness is L mod 2=alpha. Write its first edge b-v, with suffix J_P from v to a of length L-1 (possibly empty when L=1 and a=x_0). Write the last edge of D as w-c, with prefix J_D from u to w (possibly empty). Apply

    (b-v)(w-c)=(b-w)(v-c)-(b-c)(v-w).

Include J_P and J_D in both terms.

* If c is A: the second term is compatible: edge b-c and buffer u to a. In the first term the buffer now ends at singleton ordinary b, and c-v-J_P-a is a bad path. Split v-c=(v-b)+(b-c). The first term joins that path to the buffer and drops nonrequired c. The other gives a buffer ending c and the path J_P from singleton v to a. Its length L-1 has correct parity (if L=1, the suffix is empty and the dropped v=a=x_0 is nonrequired). The additional b occurrence is permitted: b was a singleton ordinary label. Thus both terms resolve the bad component and retain a buffer with nonanchor terminal.
* If c=x_0: necessarily a is A, so L is even. The second Garnir term has a bad edge b-c and buffer ending a in A; apply the preceding c=A rule to that bad edge. In the first term the path Q from c to a of length L is compatible (different fixed colors), and the buffer ends at singleton b. Restore a nonanchor terminal as follows. Cut the last edge q-a of Q and last edge w-b of that buffer. Garnir gives (q-w)(a-b)-(q-b)(a-w), times the unchanged prefixes. The first term is a buffer ending c and edge a-b. The second has buffer ending a and path c to b of the same even length L; this is compatible. All required labels and capacity constraints are preserved.

Thus in both cases all resulting affected paths are compatible and a buffer with nonanchor terminal survives. Iterate to remove all bad components. These arguments preserve the complete image as a linear combination of actual matching images, even in characteristic two. Together with the contained identification kernel this completes the induction.

## 6. Consequence for general complementary degree s

Use the notation of [A107 quotient completion](two-block-completion-agent107.md), exact blob 7413db73cf2298dfb56849c8eb1e2ffe1acc46dc: G is k-connected co-bipartite with A,B clique sides, p=|A|=k-d, d>=1, n>=2k+1. A subset Y of B lies in one eligible component, X=B minus Y, |X|=d+s, s>=1, t=max(0,k-|Y|)<=s-1, and O=A union X. Identifying Y, the complement monomial map gives the full image W_(s,t)(K_O), generated by t disjoint differences and s-t monomials; the actual image is generated by such products with >=t differences along G[O], whose union of endpoints and monomial vertices contains a deletion basis I in A. A deletion basis means A minus I can match into Y, with |I|=h=p-rank(A,Y).

Every s-subset T of X supports a matching of a deletion basis I into T: remove the d vertices of X minus T, then robust Hall provides a full A-covering matching into Y union T, augmenting a maximum A-Y matching as in [the degree-three proof](complete-deficit-five-agent107.md), blob 4ca7d202a4db30090d0515f079fc8f9df203f655.

**Local anchor theorem.** Suppose p>=t+1 and rank(A,T)>=t. Extend the matching of I into T to a maximum crossing matching (augmenting preserves covered A vertices), of size r>=max(h,t). Add s-t new universal vertices U to the A clique, and use s-r of them to cover the remaining T vertices in a matching of size s. The augmented A clique has size p+s-t>=s+1. Its universal-vertex count is positive since t<s; a universal may be matched. The anchored theorem gives all P_s(K_(A union T union U)) from matchings using the A-endpoints of this full T-covering matching, including I. Set all U variables to zero. Products using a U-U edge vanish; a U-to-old edge becomes an old-variable monomial. Every surviving product has at least t internal old difference factors, and old support contains I. Hence actual complementary generators supported in A union T span W_(s,t)(K_(A union T)). Conversely every generator of this space is the specialization of a complete s-matching by using distinct U for monomial factors; extra differences may be expanded if desired.

**Global corollary.** If p>=t+1 and every s-subset T of X has rank(A,T)>=t, G is k-saturated over every field. In particular it holds whenever h>=t, by robust basis matching. It also covers all t=0,1 cases with h>=1 (h=0 is covered by the preceding Hall criterion). To see the global spanning claim, start with any full generator of W_(s,t)(K_O) using exactly t differences. If its X-support has more than s vertices, some difference factor has both endpoints in X, since there are s factors total. The number of A vertices used is strictly below t, so some A vertex a is free. Split that factor x-y through a by the triangle identity; both terms decrease X-support by one, preserve distinct endpoints and difference count. Repeat until the support lies in A union some s-subset T. Apply the local theorem and the block kernel.

This gives an unbounded complementary-degree criterion, not merely the previously proved degree two and three cases. The case h<t and existence of a rank-<t s-subset of X is NOT addressed by the global corollary; this is the remaining anchor route. In particular the theorem does not yet resolve every deficit-six graph. The old degree-three theorem is still needed for unrestricted h<t in that degree.

## 7. Exact evidence and scope

[Anchored107.lean](../sims/Anchored107.lean) checks seven integer identities/parity/capacity declarations with Lean 4.36.0-rc2 (standard axioms only); the path component, Hall, and span bridges are analytic. The proof uses only unit-coefficient identities, no modular-to-rational inference. Independent persistent-identity mathematical review and scoped external priority remain pending. No new original-problem count. The natural next task is to remove the rank condition on the local s-subsets, or prove that the deficit-six cut structure supplies it.
