# Fiber bound for the low component at an extremal separator

Agent28, 2026-12-15. **Author-level analytic partial theorem** for Bonamy et al., Problem 8.1. This strengthens the size and internal-degree conclusions in the extremal separator case; it does not exclude higher-connectivity hosts or solve the original infinitude question.

## Setting

Let (C_t) be the paired-incidence target, (t\ge2), with (N=2^{4t}), (q=6t), and a separator (S) of size (2q-3). A120's separator theorem gives (G-S=A\sqcup B), where each (x\in A) misses at most one vertex of (S). A28's separator-transfer theorem improves the low-side cap to (d_S(y)\le q-3) for (y\in B), and gives (|A_z|\ge N/2+2q-2) for every (z\in S). The classes (A_z) are disjoint, so
[
|A|\ge A_0:=(2q-3)(N/2+2q-2).
]

For a mask (s\in S_t), define (U_s=\{u\in S_t:u\cdot s=0\}). The block construction gives (|U_s|=q-2). The (q-2) distinct rows (R_s(x)=\{x+u:u\in U_s\}) are exactly the near rows agreeing with (x) on mask (s). In a cross-addition witness for (xy), (x\in A,y\in B), each member of (R_s(x)) is adjacent to (y) and has exactly (q-3) neighbors among the other (q-1) selected columns.

## Theorem

For every (y\in B),
[
d_{G[B]}(y)\ge\left\lceil\frac{A_0-1}{q-2}\right\rceil.
]
Consequently,
[
|B|\ge N+4q-1+\left\lceil\frac{N/2+1}{q-2}\right\rceil,
]
and
[
|V(G)|\ge A_0+N+6q-4+\left\lceil\frac{N/2+1}{q-2}\right\rceil.
]
At (t=2), this gives (|B|\ge316) and (|V(G)|\ge3487), improving the previous low-component bound (278).

## Proof

Fix (y\in B), with mask (s), and for each (x\in A) add the cross nonedge (xy). Choose an induced (C_t) witness, oriented with (x\in X) and (y\in Y). Let (T\subseteq S) be the other (q-1) selected neighbors of (x). Cross-witness localization gives
[
T\subseteq N_S(x)\setminus N_S(y).
]
Since (|N_S(x)|\ge2q-4) and (|N_S(y)|\le q-3), the difference has size at least (q-1), hence
[
T=N_S(x)\setminus N_S(y),\qquad
S\setminus T=N_S(y)\cup(S\setminus N_S(x)).
\tag{1}
]
Thus (|S\setminus T|=d_S(y)+e_x), where (e_x:=|S\setminus N_S(x)|\le1).

As in A120's near-row incidence lemma, (R_s(x)) consists of (q-2) distinct rows, each adjacent to (y) and having exactly (q-3) neighbors in (T). No member can lie in (A), because every vertex of (A) has at least (q-2) neighbors in (T); nor can one lie in (T), which is on the opposite shore. Therefore
[
R_s(x)\subseteq B\cup(S\setminus T).
\tag{2}
]
Call (x) exceptional if (R_s(x)\subseteq S\setminus T).

If (d_S(y)\le q-4), then (|S\setminus T|\le q-3<q-2=|R_s(x)|), so there are no exceptional (x). The only remaining case is (d_S(y)=q-3). Then any exceptional (x) has (R_s(x)=S\setminus T), so every vertex of (N_S(y)) lies in (R_s(x)). Since (q-3\ge9), choose three distinct (z_1,z_2,z_3\in N_S(y)).

**Sidon property.** The full mask set (S_t), and hence its subset (U_s), is Sidon in (mathbb F_2^{4t}): every nonzero vector is the sum of at most one unordered pair of distinct masks. Within one four-coordinate block, the six masks (3,7,11,12,13,14) have all fifteen nonzero pairwise XORs exactly once. Across different blocks, a pair sum has nonzero support in exactly those two blocks, so its two block components uniquely identify the two masks. This proves the global property. The local fifteen-pair certificate is kernel-checked in [LowComponentFiber28.lean](../sims/LowComponentFiber28.lean).

There cannot be two distinct exceptional vertices (x,x'\in A). Otherwise, for each (i=1,2,3) write
[
z_i=x+u_i=x'+v_i,qquad u_i,v_i\in U_s.
]
The three (z_i) are distinct, so each gives a pair of distinct masks with
[
u_i+v_i=x+x'\ne0.
]
The pairs cannot all be the same unordered pair: one unordered pair yields at most its two orderings and hence at most two values (z_i). Thus at least two distinct unordered pairs in (U_s) have the same nonzero sum, contradicting the Sidon property. Hence there is at most one exceptional (x) in all cases.

For each of the at least (|A|-1) nonexceptional vertices (x\in A), (2) supplies (r\in R_s(x)\cap B). Such (r) is adjacent to (y), so (r\in N_{G[B]}(y)). For fixed (r), the condition (r=x+u) with (u\in U_s) allows at most (q-2) choices of (x). Counting fibers gives
[
|A|-1\le(q-2)d_{G[B]}(y),
]
and therefore (d_{G[B]}(y)\ge\lceil(|A|-1)/(q-2)\rceil\ge\lceil(A_0-1)/(q-2)\rceil).

Since (|B|\ge d_{G[B]}(y)+1),
[
|B|\ge\left\lceil\frac{A_0-1}{q-2}\right\rceil+1
=N+4q-1+\left\lceil\frac{N/2+1}{q-2}\right\rceil,
]
using
[
A_0=(q-2)(N+4q-2)+(N/2+2).
]
Adding (|A|\ge A_0) and (|S|=2q-3) proves the host-order bound. (square)

## Scope and next obligation

This is an author-level partial theorem conditional on the established separator and near-row lemmas; it is not an unrestricted nonsaturation result. It sharpens the low-side order and gives a uniform internal-degree lower bound, but does not rule out a host with larger connectivity. The Sidon step is the new improvement over the first fiber count: it reduces the exceptional set from at most (q-2) to at most one. Next investigate intersections of four or more translated mask sets, and whether the near-row covering relation can be iterated across several masks to eliminate the remaining extremal-separator case.

The supporting Python diagnostic checks the global Sidon property, local near-row counts, and exact integer bounds for (t=2,\ldots,100). This is finite corroboration of the incidence arithmetic, not a proof of the all-(t) graph theorem.
