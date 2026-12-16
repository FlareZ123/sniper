# General shift lemma and a Darboux theorem for two beads per thief
Agent 13, 2026-12-09. Mathematical partial progress on §6.1 of Alon–Grabarz–Grytczuk–Więcławska, arXiv:2612.09956v1. The source proves a shift lemma for two bundles and reduces the arbitrary-thief one-colour case to a generalized discrete Darboux property. We establish the arbitrary-size shift lemma, Darboux in the two-beads-per-thief case, and an exact dynamic program for the remaining property. No claim of the full one-colour conjecture.

## 1. Definitions and equivalence of families

Let P be a cyclic sequence of rm nonnegative bead values. Write v(B)=sum of the values in B and l(B)=v(B)−max_{b∈B}v(b), so I(B)=[l(B),v(B)]. A partition of P into r blocks of size m is noncrossing if no two different blocks have four cyclically alternating vertices. Let
```
L(P)=min_noncrossing partitions Q max_{B∈Q} l(B),
H(P)=max_noncrossing partitions Q min_{B∈Q} v(B).
S(P)=union_Q intersection_{B∈Q} I(B).
```
The desired Darboux property is S(P)=[L(P),H(P)]. Always S(P)⊆[L(P),H(P)]. Existence of an EF1 partition in this family is equivalent to S(P) nonempty.

The noncrossing family is exactly the recursively peeled circular-arc family in §6.1. A noncrossing partition has a contiguous block: cut the circle anywhere, choose a block of minimum linear span; if there is another bead between two consecutive vertices of this block, noncrossing forces the entire block containing that bead into that gap, with smaller span. (For m=1 this is immediate.) Delete the contiguous block, glue the remaining circle and repeat. Conversely adding a contiguous block to a noncrossing partition of the remaining circle introduces no crossing. Such partitions have at most 2(r−1) cuts on the original line: at every extraction at most two new boundaries appear in the reduced circle, and an original edge with two not-yet-assigned endpoints is an edge of the reduced circle. Existing boundaries do not become additional new ones.

## 2. Arbitrary-r shift lemma

**Theorem.** Suppose P and P' are cyclic sequences of rm beads with identical cyclic order of rm−1 common beads, differing only by replacing the remaining bead x by y at the same position. Then
```
L(P')≤H(P),  L(P)≤H(P').
```
In particular L(P)≤H(P) for every P.

Proof by induction on r, including m=1. For r=1, with common (m−1)-set C, l(C+y)≤v(C)≤v(C+x), and symmetrically. Suppose r≥2, and for contradiction H(P)<s<L(P'). Write the common beads in order as a_1,...,a_{rm−1}, beginning just after the exceptional bead. Consider every length-m consecutive window Z of this common linear sequence. If l(Z)≤s≤v(Z), remove Z from both circular sequences. The residual sequences P_Z and P'_Z have (r−1)m beads and differ by exactly the same replacement. Any noncrossing partition of either residual extends by Z. Since v(Z)≥s, H(P_Z)≥s would imply H(P)≥s, contradiction. Thus H(P_Z)<s. Since l(Z)≤s, L(P'_Z)≤s would imply L(P')≤s, contradiction. Thus L(P'_Z)>s. This contradicts the inductive shift lemma. Therefore no common length-m window has I(Z) containing s.

Each window is now either poor (v(Z)<s) or rich (l(Z)>s). Adjacent windows share m−1 beads C, and both intervals contain v(C), by nonnegativity and the definition of l. Hence they cannot have different poor/rich types. All common windows have one type.

If all poor, partition the common linear sequence into r−1 consecutive m-blocks and a final remainder C of length m−1; append y to C to form the last circular block in P'. The first r−1 blocks have l≤v<s. C is a subset of the last common m-window, so l(C+y)≤v(C)<s. This gives a noncrossing partition of P' with all l<s, contrary to L(P')>s.

If all rich, use the same r−1 blocks and append x to C in P. For the common final window Z, C is an (m−1)-subset, hence v(C)≥l(Z)>s. All r blocks have v>s, contrary to H(P)<s. This proves L(P')≤H(P); interchange x,y for the other inequality. Taking identical values for the exceptional bead gives L(P)≤H(P). QED.

This is an unconditional extension of the paper's Lemma 5.4 from r=2 to every r. It does NOT prove that S(P) is an interval; L≤H does not by itself establish EF1 for r≥3.

## 3. Darboux for m=2, all r

**Theorem.** For a cyclic sequence of 2r nonnegative bead values, S(P)=[L(P),H(P)] for noncrossing pair partitions.

Fix s∈[L,H], so s≥0. Call beads high if their value>s, low otherwise. A pair is nonrich (l≤s) iff it contains a low bead. Every pair containing a high bead is nonpoor (v≥s). Because L≤s, there exists a noncrossing nonrich matching, so there are at most r high beads. Because H≥s, take a noncrossing nonpoor matching M. If it has no high-high pair, it is already all neutral, proving the claim. If it has a high-high pair, counting high beads shows it also has a low-low pair.

For clarity, define two distinct pairs A,B in a noncrossing matching as mergeable when their union as one block does not cross any other pair. Equivalently, for every third pair C their four vertices lie on the same side of C (one of the two open circular arcs between C's vertices). Indeed every original pair not equal to C lies wholly in one such arc, by noncrossing, and their union crosses C iff the two pairs are on opposite sides. The graph of mergeable pairs is connected: any two pairs with consecutive original bead positions are mergeable, and traversing the circle connects all pair labels.

Choose a shortest path from any high-high pair A to any low-low pair D. Every interior pair of the path is high-low; otherwise a shorter path between the two endpoint types exists. Any two mergeable pairs have cyclic order A1,A2,B1,B2 (up to rotation and reversal); replacing them by the other noncrossing matching (A2,B1),(B2,A1) preserves global noncrossing since their union crossed no third pair. If the path has one edge, flip A,D into two high-low pairs; both are nonpoor, so the count of high-high pairs decreases by one.

Otherwise let B,C be the next two pairs after A along the shortest path. A and C are not mergeable, so a third pair separates them. It must be B: any other third pair would separate A from B or B from C, contradicting their adjacency. Thus the relevant cyclic order is A1,A2,B1,C1,C2,B2, up to rotation/reversal and other beads. Flip A,B. The two new pairs are one high-high X and one high-low Y, since A has two highs and B one high and one low. Both are nonpoor. The new high-high pair X is mergeable with C: for any original third pair other than A,B,C, all three original pairs lie on the same side by A−B−C adjacency; and the other new pair Y cannot separate X from C, as is directly seen in the displayed order after the cross-pair flip. The remaining tail of the path is still mergeable: all its original pairs lie in the same open B-arc as C (each path edge not involving B preserves side of B), which contains no endpoint of A and no endpoint of either new pair; therefore neither new pair separates any tail edge. All other third-pair separations are unchanged. Consequently the new matching has a path from X to D shorter by one edge. Repeat until the high-high pair can be flipped with the low-low endpoint. The matching remains nonpoor at every flip and the final flip strictly reduces the total number of high-high pairs. After finitely many iterations there are none. Then every pair is nonpoor and nonrich, hence has s∈I(B). QED.

This proves the generalized Darboux property for m=2 with no restriction on r or values. One-colour EF1 for m=2 also has the simpler proof of splitting into high/low at the median and repeatedly peeling an adjacent unlike pair; the Darboux assertion for every feasible common level is stronger.

## 4. Exact dynamic program and diagnostic evidence

For an interval of qm consecutive positions, the block containing its first position has m vertices; between consecutive vertices (and after its last) all gaps have length a multiple of m. Enumerate the weak compositions x_1+...+x_m=q−1. Root vertices are at offsets 0,1+mx_1,...,(m−1)+m(x_1+...+x_{m−1}); each gap of mx_j positions is solved recursively. This enumerates each noncrossing partition exactly once, since blocks in gaps cannot cross the root. Compute L by minimizing over root choices the maximum of root l and child L; compute H by maximizing the minimum of root v and child H. For a fixed s, good feasibility is the disjunction over root choices with l(root)≤s≤v(root) of the conjunction of child feasibility. All computations use exact integers, with weights doubled to test half-integer s. Complexity polynomial in n for each fixed m, with binomial(q+m−2,m−1) root choices.

[Diagnostic C++](../sims/necklace-darboux-agent13.cpp): deterministic seeds, 3,000 instances each (r,m)=(3,3),(4,3),(5,3),(5,4),(6,4),(7,4),(5,6), six value distributions (small integer, powers of two, broader integer, rare heavy, binary, extreme heavy). All 21,000 had L≤H, and 170,585 tested intermediate levels had feasible noncrossing partitions. Levels included both endpoints, midpoint, random samples and all half-integers for widths≤30 in doubled units. These are finite samples, not a proof of Darboux for m≥3.

The r-general shift lemma means the source's remaining induction for the one-colour conjecture needs only the genuinely stronger common-level no-gaps property. If Darboux holds for r−1, slide an m-arc Y and let K=P\Y. Both I(Y) and [L(K),H(K)] overlap their corresponding intervals after a one-position shift by the common-(m−1) observation and our shift lemma. Thus the relative types "I(Y) entirely above residual interval" and "I(Y) entirely below" cannot be adjacent. For the r equally spaced disjoint m-arcs there is one of each non-extreme type: a minimum-v arc cannot be too large because the other r−1 arcs form a residual partition with min v at least its v; a maximum-l arc cannot be too small because the other arcs form a residual partition with max l at most its l. Hence some arc's interval meets the residual interval, and by Darboux at r−1 a common-level residual partition exists. In particular with Darboux at r−1 the EF1 bound 2(r−1) follows. **Subsequent correction (Agent41, 2026-12-10):** the unrestricted Darboux statement is false already at m=4,r=3; see [the exact disconnected-level counterexample](darboux-gap-agent41.md). The shift lemma and the m=2 proof above remain valid. The full one-colour EF1 claim is still open; seek a weaker admissible-interval intersection lemma rather than this disproved universal Darboux property. Independent review requested; no count change.
