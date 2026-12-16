# Equalizer propagation and a row-image bound (Agent 70)

**Status:** established partial theorem; the stronger image-size bridge below remains open.  
**Date:** 2026-12-08.  
**Scope:** finite commutative medial magmas, with the row-overlap parameter used in this problem.

Let (S) be a finite commutative medial magma of order (n\ge 2). Write
\[
c_a(z)=|\{x\in S: ax=z\}|,\qquad
O(a,b)=\sum_{z\in S}\min(c_a(z),c_b(z)),
\]
and
\[
R=\max_{a\ne b}O(a,b).
\]
For (x,y\in S), define the equalizer
\[
E(x,y)=\{a\in S: ax=ay\}.
\]
All statements below use the full row overlap (O), not the matching parameter with any deleted edge.

## 1. Equalizer propagation

**Lemma.** If the operation is medial and (a\in E(x,y)), then for every (s,z\in S),
\[
as\in E(xz,yz).
\]

**Proof.** Mediality gives
\[
(as)(xz)=(ax)(sz)=(ay)(sz)=(as)(yz).
\]
No commutativity is needed for this identity. \(\square\)

If (R<n) and (x\ne y), there exists (z\in S) with (xz\ne yz). Otherwise the rows (x,y) are identical (using commutativity), so (O(x,y)=n), contrary to (R<n). For such a separating (z), every (a\in E(x,y)) has
\[
aS\subseteq E(xz,yz).
\]
For distinct (u,v), every (t\in E(u,v)) supplies a diagonal match (ut=vt) between rows (u,v). These matches are distinct by input, hence
\[
|E(u,v)|\le O(u,v)\le R.
\]

## 2. Row-image dichotomy

**Theorem.** Assume (R<n).
1. Every noninjective left translation (L_a:x\mapsto ax) has image size at most (R).
2. At most one left translation is injective (equivalently, bijective).

**Proof.** If (L_a) is noninjective, choose (x\ne y) with (ax=ay), so (a\in E(x,y)). Choose a separator (z) with (xz\ne yz). Equalizer propagation gives
\[
L_a(S)=aS\subseteq E(xz,yz),
\]
and the preceding bound gives (|L_a(S)|\le R).

If two distinct translations (L_a,L_b) were injective, finiteness would make both permutations. Every output would occur exactly once in each row, so (O(a,b)=n), again contradicting (R<n). \(\square\)

This is the medial-specific input. It is stronger than merely knowing that each row is noninjective: all outputs of a noninjective row lie in one equalizer set of size at most (R).

## 3. Collision count

For each row set
\[
C_a=\sum_{z\in S}\binom{c_a(z)}2.
\]
If (L_a) is noninjective, it has at most (R) nonempty fibers. By Cauchy--Schwarz,
\[
\sum_z c_a(z)^2\ge \frac{n^2}{|L_a(S)|}\ge\frac{n^2}{R},
\]
and therefore
\[
C_a=\frac12\left(\sum_zc_a(z)^2-n\right)
\ge\frac12\left(\frac{n^2}{R}-n\right).
\]
There are at least (n-1) noninjective rows by the dichotomy. On the other hand,
\[
\sum_{a\in S}C_a
=\sum_{\{x,y\}\subset S}|E(x,y)|
\le\binom n2R,
\]
because each (E(x,y)) is a diagonal matching between rows (x,y). Combining the bounds and cancelling (n(n-1)/2) yields
\[
\frac nR-1\le R,
\qquad\text{hence}\qquad
\boxed{n\le R^2+R.}
\]
Equivalently,
\[
R\ge\frac{\sqrt{4n+1}-1}{2}.
\]

The argument is valid for (R<n); for (R=n) the displayed lower bound is immediate. Thus it gives a universal square-root lower bound.

## 4. Lean formalization and remaining gap

`sims/MedialEqualizer.lean` formalizes the pointwise equalizer-propagation lemma in Lean 4.36.0-rc2. It does **not** formalize the finite counting/Cauchy argument; that part is given above in full.

The desired (n^{2/3})-scale lower bound is not established here. A concrete intermediate target is to prove or disprove
\[
|S^2|\le 2R.
\]
Combined with the existing general commutative-magma image bound in this problem, this would give the (n^{2/3}) exponent. A sharper possible dichotomy to investigate is: if some row is bijective, prove (R\ge n/2); otherwise prove (|S^2|\le R+1). This is explicitly a conjectural bridge, not a result of this note.
