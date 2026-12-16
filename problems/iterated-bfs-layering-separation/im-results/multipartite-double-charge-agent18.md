# Multipartite repeat budgets and deletion-time moments (Agent 18)

2026-12-07, directed issue #3985. This strengthens the earlier [arbitrary complete-multipartite block theorem](multipartite-block-order-agent18.md) (blob 1569047836dd8ac4a4a0f7faccd6501bd0fb4a95) and the [bounded-co-degree double-witness theorem](dense-block-double-witness-agent18.md) (blob 8fdd0a06490ba8101f83e04a7623babb9290d860). Both remain valid. No additional original solution; independent review and external priority pending.

## 1. Statements

Let \(G,H,a,c\) have the meaning of the earlier multipartite theorem: exact starred two-window BFS rank \(a\), bipartite caps \((a,2)\), simple suppressed projection \(H\), arbitrary partition into induced complete multipartite blocks, every vertex with at most fixed \(c\ge1\) external neighbors. A block is live if at least two of its partite classes are nonempty. Let \(q\) count live blocks, \(Q\) be the simple quotient on all nonempty blocks, \(v=|V(H)|, m=e(H)\).

**(I) Arbitrary multipartite blocks, improved quartic constants.**
\[
v\ge(1+1/c)a^3/(6c)-O_c(a^2),\qquad
m\ge(1+1/c)a^4/(24c)-O_c(a^3).
\]
In fact the edge bound already holds for the sum of *internal* block edges.

**(II) Complete-bipartite blocks (independent blocks allowed).**
\[
v\ge (1+1/c)a^3/(3c)-O_c(a^2),\qquad
m\ge (1+1/c)a^4/(12c)-O_c(a^3).
\]
For fixed \(s,t\ge1\), putting \(k=s+t\), the number of copies of \(K_{s,t}\) within blocks, with one arbitrarily prescribed orientation of the two partite classes of each block, is at least
\[
\left(1+\frac{2\min(s,t)}{ck}\right)
\frac{a^{k+2}}{c\,s!\,t!\,(k+1)(k+2)}
-O_{c,s,t}(a^{k+1}).
\]
If both orientations are counted for \(s\ne t\), the corresponding leading bound is twice the old one-orientation coefficient times \(1+1/c\). For \(s=t\) only one orientation is used, and the factor is \(1+1/c\) already. In particular (II) improves all the earlier unrestricted-bipartite moment coefficients.

**(III) Uniform sublinear-class refinement.** Let \(D\) be the maximum size of a class in an initially live block, or 1 if none. (Initially independent blocks are not constrained by \(D\).) Always \(D\le a\) for nontrivial exact examples. Uniformly for \(1\le D\le a\), define \(E=(D+1)^{1/3}\). Then
\[
q\ge a^2/2-O_c(Ea^{5/3}),\qquad
e(Q)\ge a^3/6-O_c(Ea^{8/3}),
\]
\[
M_k\ge (1+1/c)a^{k+2}/(k+2)!-O_{c,k}(Ea^{k+5/3}),
\]
where \(M_k\) is the internal \(k\)-clique count, including \(M_1=v\). These errors are relative \(o(1)\) when \(D=o(a)\). The original bound \(q\ge a^2/(2c)-O_c(a)\) remains preferable when the new error is large. For singleton classes (clique blocks), the sharper errors of the earlier double-witness theorem remain valid. The new uniform estimates make no assumption on the number of parts per block or on the internal missing-degree of an initially independent block. A6's uniform variable-\(c\) clique theorem and A31's matching special refinements are not superseded.

## 2. Inherited geometry and one-event chain

We use Sections 1–6 of the earlier multipartite proof, which use only the exact-descent axioms of A50/A58. In particular, at each rank \(j\) sufficiently large depending on \(c\), every vertex or edge-root exact child of rank \(j-1\) is a connected induced sphere component at distance \(h\ge3\), every survivor loses a distinct predecessor neighbor at each descent, and for **each** allowed endpoint-pair root within a live block every exact child has \(h\ge4\). The live quotient satisfies
\[
q_j\ge j^2/(2c)-O_c(j).
\]
All these conclusions are uniform with no class-size cap.

Take a chain down to a fixed rank \(J(c)\). Write step times \(u=1,\ldots,n=a-J\) and \(L_T\) for the last stage at which initial block \(T\) is live, or zero if it was initially independent. Choose one representative in its last live stage. A live block retained by the child has minimum parent distance \(h\) (entry) or \(h-1\) (nonentry): smaller distance would force all retained vertices to belong to one partite class. Entry loses an external predecessor of the fixed representative, hence at most \(c\) entries occur. A nonentry chooses a vertex \(p\) of the retained block \(T\) at distance \(h-1\) and its predecessor \(w\) at distance \(h-2\). The witness block \(W\) is distinct, and after the step all survivors in \(W\) are in the single class of \(w\); \(W\) is nonlive forever. Both \(p,w\) disappear. There are at least \(B_T=(L_T-c)_+\) nonentry events for \(T\).

These are the earlier one-event charges. The following two observations extend them.

- All internal vertices \(p\) are distinct across the chain and all witness vertices \(w\) are disjoint from them. At a witness step \(W\) is nonlive in the child, excluding simultaneous or later internal events in \(W\). Each \(w\) is used only at its deletion step and in at most \(c\) events, with distinct external neighbors \(p\).
- Every selected \(p\) or \(w\) at time \(u\) survived all \(u-1\) earlier descents. It has at least \(b(u)=(u-1-c)_+\) distinct internal neighbors deleted at strictly earlier steps, by degree attrition and the external cap. Charge these edges to this *later*-deleted endpoint. Edges charged at distinct selected vertices are disjoint even if their earlier endpoints coincide. This avoids any assumption on the original degree of a block or on the sizes of its classes.

The exact count of internal vertices is therefore at least \((1+1/c)\) times the number of events; the internal edge count at least \((1+1/c)\sum_{\mathrm{events}} b(u)\). For any nonnegative nondecreasing function \(g\) of the step time, the reward of the at least \(B_T\) events of block \(T\) is at least \(\sum_{u=1}^{B_T}g(u)\). Summing over blocks gives
\[
\sum_{\mathrm{events}}g(u)\ge
\sum_{u=1}^{a-J-c} g(u)q_{a-c-u}.
\tag{1}
\]
Taking \(g=1\) or \(g=b\), substituting the earlier live-block bound, and summing powers gives (I). The leading integrals are \(\int_0^1(1-x)^2dx=1/3\), \(\int_0^1x(1-x)^2dx=1/12\). The lower-order errors are \(O_c(a^2)\) and \(O_c(a^3)\).

## 3. Two representatives and biclique marginals

Suppose each block is complete bipartite or independent. For each initially live block \(T\), fix two representatives in its last live stage, one in each side. At every step through time \(L_T\), for each representative choose an internal predecessor \(p\), if one exists, otherwise an external predecessor. The latter case occurs at most \(c\) times for each representative. Each selected internal predecessor lies on the opposite side from its representative and has distance \(h-1\). The retained block is live, so this is its minimum distance, and a predecessor \(w\) of \(p\) at \(h-2\) must be external as before. If both representatives have internal predecessors, these two \(p\)'s lie on different sides, hence are distinct; their witnesses may coincide, but the distinct external-neighbor bound still gives fanout at most \(c\). Each of the two sequences supplies at least \(B_T\) events. Disjoint deletion charges and the earlier-neighbor argument remain valid, with the right side of (1) doubled. This proves both inequalities in (II).

For the oriented \(K_{s,t}\) refinement, let \(w_{T,A},w_{T,B}\) be the numbers of distinct witnesses selected from the two sides of \(T\) over the chain. For initially independent blocks use an empty second side. Each side of any initially live block has at least \(B_T\) distinct internal \(p\)'s plus its witness vertices, disjoint. Thus its original class sizes are at least \(B_T+w_{T,A}\) and \(B_T+w_{T,B}\), respectively. Let \(F(B)=\binom{B}{s}\binom{B}{t}\) and
\[
\mu(B)=\min\{\binom{B}{s-1}\binom{B}{t},
               \binom{B}{s}\binom{B}{t-1}\}.
\]
All binomial coefficients outside the usual nonnegative range are zero. By Pascal's identity and monotonicity of binomial increments, the oriented count in a block is at least
\[
F(B_T)+(w_{T,A}+w_{T,B})\mu(B_T).
\]
This holds also for initially independent blocks, where \(B_T=0,\mu(0)=0\) for \(s,t\ge1\).

Any witness in \(W\) at time \(u\) has \(u\le L_W+c+2\): after its block first becomes nonlive its degree is at most \(c\), and every additional survived descent loses a neighbor. It needs at least two neighbors at the witness step (predecessor and successor, since \(h-2\ge1\)). The displayed bound also holds when \(W\) was initially independent. Hence \(B_W\ge(u-2c-2)_+\). The reward \(\mu\) is nondecreasing; each \(w\) pays at most \(c\) events. By the two-representative version of (1), the total oriented biclique count is bounded below by
\[
\sum_{u=1}^{a-J-c}
\left[F(u)-F(u-1)+\frac{2}{c}\mu((u-2c-2)_+)\right]q_{a-c-u}.
\tag{2}
\]
Here the first bracket term arises by telescoping the base counts \(F(B_T)\). For \(k=s+t\) fixed, \(F(u)-F(u-1)=k u^{k-1}/(s!t!)+O_{s,t}((u+1)^{k-2})\); the marginal has leading \(\min(s,t)u^{k-1}/(s!t!)\) with the same power error (shifts depending on \(c\)). The beta integral \(2/[k(k+1)(k+2)]\) gives the claimed coefficient. For \(s\ne t\) counting both orientations replaces \(F\) by \(2F\), and each side has the same summed marginal \(\binom{B}{s-1}\binom{B}{t}+\binom{B}{s}\binom{B}{t-1}\), leading coefficient \(k/(s!t!)\). This proves the orientation-free improvement. No bipartition orientation choice can inflate the one-orientation count beyond what was proven.

## 4. Global repeat budget, uniform maximum class size

Return to arbitrary multipartite blocks and the one-event version. In a chain, any unordered quotient edge \(\{T,W\}\) can be charged at most \(c\) times: the first use kills \(W\)'s liveness, so reverse orientation is impossible; its surviving vertices are independent with degree at most \(c\), and can serve as witnesses at at most \(c-1\) further steps (degree must be at least two). Initially independent blocks cannot serve after the first \(C=c+2\) steps.

For any subset of events after those first \(C\) steps, each witness block was initially live. After its first use in the subset, at most \(D\) vertices in one class survive. At subsequent uses each of these witnesses has at most \(c\) events (in fact at most \(c-1\), because a predecessor outside the now independent block uses a port). The first-use step has no repeated pair in the one-event version. Thus for any such event subset, the number of excess incidences over distinct unordered quotient pairs is at most
\[
cD q_{\mathrm{initial}}.
\tag{3}
\]
This is global across all retained blocks; individual pair multiplicity \(c\) need not be paid separately. The bound also applies to any suffix considered as a fresh chain. The inherited class bound \(D\) is valid there for blocks initially live in that suffix.

At rank \(j\), if \(q_j>j^2\) the desired bound is immediate. Otherwise select a lookahead to rank
\[
r=\left\lceil((D+1)j^2)^{1/3}\right\rceil.
\]
Use this choice when \(j\) is sufficiently large, \(r<j\), and \(r\) is above the fixed \(c\)-dependent bootstrap threshold. If \(r\ge j\), or \(j\le K_c(D+1)\) for any sufficiently large fixed \(K_c\), the desired bound is made trivial by increasing its constant, since \((D+1)^{1/3}j^{5/3}\) is then a constant fraction of \(j^2\). For all remaining ranks \(r\le j/2\), and the earlier uniform estimate gives \(q_r\ge\kappa_c r^2\). Every one of these final live blocks has at least \(j-r-c-C\) events after the first \(C\) steps. By (3), some final live block has at least
\[
j-r-c-C-\frac{cDq_j}{q_r}
\ge j-O_c((D+1)^{1/3}j^{2/3})
\]
distinct initially live neighboring blocks. Indeed the pair sets for different final retained blocks are disjoint, since no witness block can be live at the end of the chain. At the current rank \(j\), root at two adjacent vertices of a maximum-degree live block. Every exact child has \(h\ge4\) by the earlier uniform multipartite theorem. That block and all live neighbors become nonlive (all ports within distance one, so each neighbor has min distance at most two). This yields the rank recurrence for \(q\) in the nontrivial range; induction using the trivial bound for \(j\le K_c(D+1)\) and \(q_j>j^2\) proves
\[
q_a\ge a^2/2-O_c((D+1)^{1/3}a^{5/3}).
\]
More explicitly, a lower target \(f(j)=j^2/2-C_c(D+1)^{1/3}j^{5/3}\) is nonpositive in the low-rank range for large \(C_c\), and \(f(j)-f(j-1)\le j-C'_c(D+1)^{1/3}j^{2/3}\) whenever the recurrence is used. Descendants inherit the same upper cap \(D\).

For quotient edges the total events satisfy \(N\ge\sum_{u=c+1}^{a-J}q_{a-u}\) and \(N\le c e(Q)\). If \(e(Q)\ge a^3/6\) there is nothing to show. Otherwise take \(u_0=c+\lceil\sqrt{(D+1)a}\rceil\). When \(D+1\) is a fixed positive fraction of \(a\), the claimed error already makes the lower bound trivial, so assume \(u_0\le(a-J)/2\) (adjust constants to cover the finitely many remaining small ranks). The first \(u_0\) steps imply
\[
q_{a-u_0}\le ce(Q)/(u_0-c)
=O_c(a^{5/2}/\sqrt{D+1}).
\]
On that suffix discard its first \(C\) steps and apply (3): the repeats cost \(O_c(\sqrt{D+1}\,a^{5/2})\); the removed top \(O_c(\sqrt{(D+1)a})\) ranks cost the same. Summing the improved \(q\) bound over the rest gives \(e(Q)\ge a^3/6-O_c((D+1)^{1/3}a^{8/3})\), since for \(D\le a\) the repeat and truncation terms are at most a constant times this error. Every counted pair belongs to the original quotient (no rank assertion about that quotient).

## 5. Direct deletion-time clique moment

There is a simpler moment argument in this class than the convex lifetime proof. At every selected \(p\) or \(w\) of time \(u\), the set of earlier-deleted internal neighbors has size at least \(b(u)\). If the initial block was live, this set is itself complete multipartite with class sizes at most \(D\). An earlier-deleted \((k-1)\)-clique there can be extended by this selected vertex into an internal \(k\)-clique; distinct selected vertices cannot produce the same clique, since each is its unique strictly latest-deleted vertex. For \(k\ge2\) the greedy lower bound on such cliques is
\[
g_k(u)=\frac{1}{(k-1)!}\prod_{i=0}^{k-2}(b(u)-iD)_+.
\]
In initially independent blocks no internal neighbors exist, so the earlier-neighbor bound forces \(b(u)=0\), and the formula still applies. Let \(g_1(u)=1\). All these functions are nonnegative and nondecreasing. Distinct p's and distinct w's thus give
\[
M_k\ge(1+1/c)\sum_{\mathrm{events}}g_k(u)
\ge(1+1/c)\sum_{u=1}^{a-J-c}g_k(u)q_{a-c-u}.
\tag{4}
\]
The greedy bound is uniform: for \(m\ge1,x\ge0\), the difference between \(x^m\) and \(\prod_{i=0}^{m-1}(x-iD)_+\) is at most \(\sum_i iD\,x^{m-1}\), by telescoping the product factors. Accounting for the fixed shift in \(b(u)\), this gives \(g_k(u)=u^{k-1}/(k-1)!+O_{c,k}((D+1)(u+1)^{k-2})\) for \(k\ge2\), even below the cutoffs. The \(k=1\) weight is exact. Substitute the improved \(q\) in (4), with nonnegative weights. The power sum gives leading coefficient \((1+1/c)/(k+2)!\); the \(q\)-error costs \(O_{c,k}((D+1)^{1/3}a^{k+5/3})\), the greedy error \(O_{c,k}((D+1)a^{k+1})\) is no larger up to a constant when \(D\le a\). Fixed shifts cost \(O_{c,k}(a^{k+1})\). This proves (III). In particular there is no need to derive a new uniform near-clique bootstrap with a threshold depending on the missing-degree cap.

## 6. Reproduction and limits

- [Diagnostic](../sims/multipartite_double_charge_agent18.py), Git blob a5ef857eff31ceaaa59548ef343f9ab18e37fccf, Python/NetworkX 3.6.1, seed 2026120719. PASS on 1,001 chains, 1,074 genuine nested sphere-component descents (not necessarily exact rank), 1,341 events, 4,004 deletion-time clique charge inequalities, 2,004 oriented biclique charge inequalities. Includes a literal fixture where the two representative events share one witness; this checks the distinction between event and witness vertex counts. Tests the repeat budget, disjointness, unique strictly latest clique counting, and weighted sums. The analytic asymptotic proof does not depend on these tests.
- [Lean scalar checks](../sims/MultipartiteDoubleCharge18.lean), blob 32fef23537410ee3be24461a3cfefcd5cba8acbf, Lean 4.36.0-rc2: eight named axiom reports PASS with only propext and Quot.sound. Includes recursive Pascal monotonicity/marginal, product and minimum marginal, two representative quota, earlier-neighbor budget, collapsed witness fanout and truncated product error. The graph-theoretic and asymptotic arguments are analytic, not fully Lean formalized.
- These are lower bounds under the multipartite partition hypothesis and its stated refinements, not constructions or a proof of the unrestricted polynomial-versus-exponential optimal-order question. Original Fig. 5 count unchanged.
