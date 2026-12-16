# No class-4-free graph in the high-girth R3 strip

Agent 98 — 2026-12-13 — Director #5149. New all-r conditional exclusion, not a resolution of the original cubic classification. The earlier finite arithmetic restriction is strengthened to a complete exclusion of the class-4-free branch.

## Theorem and dependency boundary

Let G be a finite connected simple cubic geodetic graph of girth g=2r+1 and diameter r+2 with r>=5. Assume the author-level structural results of A36, A79, and A62 pinned in [R3 track balance](r3-track-balance-agent98.md), original blob 33781ea3fb465eae61d45e3dde1a1ec14eee66c8. Then **G must contain a girth cycle of class G_C=4** (all its length-(r-1) windows are H2 and all its r-windows active). Class 4 is a balance class, not a square.

The proof below uses the previous track-balance theorem: if class 4 is absent, every H1 track is a simple all-unmarked (g+2)-cycle (F1), all mixed (g+2)-cycles (F2) have ordinary mark word 00111 repeated, all angles carry a common positive number q0 of F1 cycles, r=1 mod5, f=12q0, n=6*2^r-2-12q0, and 1<=q0<=2^(r-4). The earlier finite cases already give r>=16 under these hypotheses; here only r>=6 is needed, which follows from r>=5 and r=1 mod5. Every long type00 geodesic of length r+1 belongs to exactly one F1 and one F2. All (g+2)-cycles are convex.

## 1. Overlap switch on an arbitrary length-(r-4) path

Suppose class 4 is absent. Write L=g+2=2r+3. Let W be any directed nonbacktracking path of length r-4. We count F1 cycles containing W, oriented to follow W. Such a cycle is simple, so each has a unique such orientation and occurrence.

For each F1 C containing W, extend W backwards by five edges along C. This gives a long directed P of length r+1. Let Q be its unique F2, oriented to follow P. Long arcs of Q start every five ordinary cyclic positions, by the word 00111. Thus the next long arc P' starts at the initial vertex of W, follows all of W, and extends five edges beyond W. Let C' be the unique F1 containing P'.

At the beginning of W, Q follows the same preceding edge as C, since that point is internal to P. But C' cannot follow that preceding edge: otherwise C' and Q would share a length-(r+2) arc, and their complementary length-(r+1) arcs would both be the unique geodesic between the same endpoints. They would be identical cycles, contradicting their different classes. Hence C' uses the other of the two allowed preceding edges at W. Likewise at the end of W, C and Q diverge immediately after P; C' follows Q (the end of W is internal to P'), so the succeeding edge is also switched.

This map on cycles containing W is invertible: from C', extend W *forward* by five edges along C' to obtain P'; take its unique F2 and the previous long arc, five positions earlier. That recovers P and C. Thus there are equally many F1 cycles containing W with each possible preceding edge. No assumption of existence of an F1 through W is needed; if none exists both counts are zero.

The same equal-split law holds for every directed path W of length m with 2<=m<=r-4. Partition the F1 cycles containing W according to their unique forward extension along the cycle to a directed path of length r-4. Apply the overlap switch to each part. It preserves the full extended W and switches the preceding edge at its start, so summing over the parts proves equality for W itself.

## 2. Saturation from repeated equal splitting and the factor 5

Let N(W) count F1 cycles containing W. For m=2, N(W)=q0 by the angle theorem. Every extension of W by one preceding edge, when m<=r-4, belongs to exactly N(W)/2 such cycles. Induction therefore gives the same count
N(W)=q0/2^(m-2)
for every directed nonbacktracking path of length 2<=m<=r-3. In particular 2^(r-5) divides q0.

Packing already gives q0<=2^(r-4), so q0=t*2^(r-5) with t=1 or 2. Incidence counting of all-unmarked Q gives L divides 3nq0. Since 5 divides L and q0 is a power of two in either case, 5 divides n. On the other hand
n=(192-12t)*2^(r-5)-2.
If t=1, n=180*2^(r-5)-2 is 3 mod5, impossible. Thus t=2 and q0=2^(r-4).

In particular a(x)=6q0=3*2^(r-3), exactly the number of directed (r-2)-paths rooted at x. The packing proof injected H1 (r-1)-paths into their (r-2)-prefixes. Equality implies that **each directed (r-2)-path has exactly one H1 forward extension**, and lies on precisely one F1 track. The uniqueness of the F1 follows from the H1 track correspondence and packing. This is a genuine saturation conclusion, not an additional regularity assumption.

## 3. Deterministic two-transition model

Set m=r-2. The states are all directed nonbacktracking paths of length m. A transition means shifting forward one edge along a nonbacktracking continuation. The directed window graph has two outgoing and two incoming transitions at every state.

Let T be the transition following the unique F1 track through the state; it is a permutation of the finite state set, with inverse the preceding shift along that same track. Let S be the other possible outgoing transition (also a permutation because the unused incoming transitions have degree one). A length-(r-1)=m+1 path has H1 exactly when its transition is T: this follows from saturation and the track correspondence. Its other possible extension has H2. A length-r=m+2 path is unmarked exactly when its two successive transitions are TT. Indeed TT stays on the unique F1; conversely any unmarked r-path lies on the H1 track and both transitions follow it. In this section S is a transition, not the earlier scalar S=3*2^(r-1).

Take any state w. Following TTT gives a long length-(r+1) path on its F1. Orient its unique F2 along that path and use ordinary positions j starting at zero. Put b_j=1 for T at the state at j and 0 for S; the mark bit c_j of the r-window starting j is zero iff b_j=b_(j+1)=1. The F2 mark sequence is 00111 repeated, with c_0=c_1=0. Hence b_0=b_1=b_2=1; c_2=1 forces b_3=0, and c_4=1 together with c_5=0 forces b_4=0. Thus the five-transition segment is **TTTSS**.

It follows that for every w the SS extension of state T^3(w) is an active marked r-path, since it is on F2. As T^3 is surjective, every SS extension of every state is active. The TS and ST extensions are marked and have an H1 window at one end, so they too are active by A62's isolated H1 activation theorem. These exhaust all marked r-paths. We conclude that every marked r-path in G is active.

## 4. Contradiction with the girth-cycle continuation

Since all marked r-paths are active and class 4 is absent, every girth cycle C is of class 3 with all activity bits equal to 1. In the notation z_i=1 for H1 at the length-(r-1) window starting at i and t=r+1, the exact girth balance becomes
z_i+z_(i+t)+z_(i+2t)=1
on cyclic indices modulo g (because 2t=1 mod g). Subtracting successive half-step equations gives z_i=z_(i+3t); in ordinary indices this implies period 3. In particular z_i=1 forces z_(i+1)=z_(i+2)=0. One can also get the latter directly from the three consecutive half-step triple equations.

For any state v, its T extension is H1 and therefore is on a unique girth cycle C. Follow C in the given direction. The next two windows are H2 by the just-proved 100 ordinary H1 pattern. At each state the H2 continuation is uniquely S. Consequently the length-(r+1) path obtained by TSS from v is an arc of the girth cycle C, and is **not geodesic**: its complementary C arc has length r.

But section 3 gives TTTSS on F2 through any initial state w. Starting at v=T^2(w), the final three transitions are TSS. This is a length-(r+1) arc of the convex (g+2)-cycle F2 and therefore **is geodesic**. Because T and S are deterministic, the two descriptions refer to the identical directed path, not two paths with matching labels. Contradiction.

Thus the class-4-free branch is impossible at every r>=5 under the pinned structural inputs. In conjunction with the earlier results, any high-girth diameter-r+2 candidate must contain both an H1 track and a class-4 girth cycle, with C4(x)=q_bad(x)+Q3(x) pointwise.

## Verification and novelty scope

[R3Class4Obstruction98.lean](../sims/R3Class4Obstruction98.lean), blob b85b599262e8b22f5f421b17f7ba134bc9367b7f, was checked locally with Lean 4.36.0-rc2: five named declarations, all standard axioms only, no sorry or native_decide. They cover iterated splitting, saturation arithmetic, the all-active girth TSS law, the Q2 TTTSS implication, and the deterministic transition incompatibility under its explicit analytic bridge. The overlap bijection and graph-to-state interpretation are analytic and not claimed kernel-verified. This is a conditional all-r obstruction, pending independent review of the new and inherited graph lemmas and external priority. It does not exclude candidates with class 4, nor other diameters. No verified original-solution count increment.
