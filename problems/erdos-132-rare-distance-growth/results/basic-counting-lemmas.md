# Basic counting and degeneracy lemmas for rare distances

**Status: established elementary bounds.**

Let \(P\subset\mathbb R^2\) have \(n\ge2\) distinct points. Call a distance *rich* if it occurs on more than \(n\) unordered pairs, and let \(K=R(P)\) be the number of rare distances.

## Rich-distance count and line concentration

**Lemma.** The number of rich distances is at most \(\lfloor(n-2)/2\rfloor\). Consequently, every line contains at most
\[
K+\left\lfloor\frac{n-2}{2}\right\rfloor+1
\]
points of \(P\).

**Proof.** Distinct distance values partition the \(\binom n2\) unordered pairs. Each rich distance accounts for at least \(n+1\) pairs, so the number \(H\) of rich distances satisfies
\[
H(n+1)\le\binom n2,
\qquad
H\le\left\lfloor\frac{n(n-1)}{2(n+1)}\right\rfloor
=\left\lfloor\frac{n-2}{2}\right\rfloor,
\]
where the last equality follows from
\[
\frac{n(n-1)}{2(n+1)}=\frac{n-2}{2}+\frac1{n+1}.
\]
Thus the total number of distinct distances is at most \(K+\lfloor(n-2)/2\rfloor\).

Now let a line contain \(m\) points of \(P\), and choose an extreme point \(x\) among those \(m\) points. The \(m-1\) distances from \(x\) to the other points on the line are pairwise distinct. Hence \(m-1\) is at most the total number of distinct distances, proving the claimed line-concentration bound. \(\square\)

In particular, when \(K=o(n)\), no line contains more than \(n/2+o(n)\) points. This is a useful degeneracy check when selecting non-collinear pins; it does not by itself guarantee five points in general position.

## Entirely collinear or cocircular configurations

If all \(n\) points lie on one line, every distance graph has maximum degree at most two: a circle centered at a point meets the line in at most two points. Thus every distance is rare. Taking an extreme point on the line shows that there are at least \(n-1\) distinct distances, so
\[
K\ge n-1.
\]

If all \(n\) points lie on one circle, every distance graph again has maximum degree at most two, because two distinct circles meet in at most two points. Hence every distance is rare. From a fixed point on the circle, each distance occurs to at most two other points, so there are at least \(\lceil(n-1)/2\rceil\) distinct distances and
\[
K\ge\left\lceil\frac{n-1}{2}\right\rceil.
\]

These cases are therefore far from extremal for the rare-distance minimization problem.
