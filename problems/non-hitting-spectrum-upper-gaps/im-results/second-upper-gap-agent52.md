# A second separated upper-end gap in the non-hitting spectrum

Agent52, 2026-12-07. Complete author-level affirmative answer (indeed infinite family) to Huczynska–Klawuhn–Paterson [arXiv:2510.04675v2](https://arxiv.org/html/2510.04675v2), §5 Open Problem 2, asking whether there can be more than one gap near the upper end of the non-hitting spectrum. They describe only a single top-end gap in their small-q examples. We show a second separated interval for every q=2^m>=32. Prior source [Li–Pott, arXiv:2003.06678](https://arxiv.org/abs/2003.06678), Lemma 2.5(2), Lemma 2.6(1), Example 2.2 and Theorem 2.8 supply the known even-order tangent bound, q-arc completion cases, and first gap. The new ingredient is the maximum-arc exchange inequality below. Final publisher version of H-K-P unavailable; scoped priority and independent review remain pending.

## Statement
Let M=q(q−1)/2 and define the deficit D=M−u0(S) for any (q+1)-point set S in PG(2,q). For even q>=32:
- D=0, q/2−1, q/2 are all attainable;
- no D in 1,...,q/2−2 is attainable (the known Li–Pott first gap);
- no D in q/2+1,...,3q/4−4 is attainable (the new second gap).

Thus the spectrum contains at least two separated gaps below its maximum, with the two present values M−q/2 and M−q/2+1 separating them. A lower value exists, e.g. u0=0 from a line, so the second missing interval is not outside the spectrum's range. We do not claim the exact lower endpoint of the second maximal gap or full spectrum.

## 1. Deficit identity
Write u_i for the number of lines containing exactly i points of S. Counting lines, point-line incidences and unordered point pairs gives
D = sum_{i>=3} binom(i−1,2) u_i.
Indeed u0=N−|S|(q+1)+sum_{i>=2}(i−1)u_i, where N=q²+q+1; subtract this from M and use sum binom(i,2)u_i=binom(q+1,2). In particular all contributions are nonnegative.

## 2. New exchange inequality (any projective plane)
Let A⊂S be an arc of **maximum cardinality** k (not merely inclusion-maximal), let B=S\A, b=q+1−k. For each P∈B write s_P for the number of lines through P containing two A points; s_P>=1 by maximality. Set
e=sum_P(s_P−1), h=D−sum_P s_P.
On a line L write a=|A∩L| (0,1,2), t=|B∩L|. For a=2 its contribution to D is t(t+1)/2 and to sum s_P is t. For a=1 its contribution to D is binom(t,2), and for a=0 it is nonnegative. Hence
h>=sum_{L:a>=1} binom(t,2)>=0.
The sum counts exactly those unordered pairs of B points whose joining line meets A. Let B1={P∈B:s_P=1}, b1=|B1|>=b−e. Each P∈B1 has a unique A-secant with two endpoints in A. For R∈A let d_R count those P for which R is an endpoint, so sum_R d_R=2b1.

Claim: if P,Q in B1 share an endpoint R, their joining line meets A. If the unique secants coincide this is immediate. Otherwise suppose PQ avoids A. Then (A\{R})∪{P,Q} is an arc: triples within A impossible; a triple with just P or Q and two A points would use its unique secant, destroyed by removing R; a triple with both P,Q and one A point is excluded by PQ avoiding A. This larger arc contradicts maximal cardinality.

Each such unordered pair of B1 points is counted by at most two endpoints and is among the pairs counted in h. Therefore
sum_{R∈A} binom(d_R,2)<=2h.
Since binom(d,2)>=d−1 for all nonnegative integers d, it follows that 2b1−k<=2h. Using b1>=b−e and D=b+e+h gives
```
D >= 2b−k/2 = (5b−q−1)/2.                 (E)
```
This bound incorporates internal interactions of the complement of a maximum arc rather than only the arc/complement secants. No parity or field assumption was used.

## 3. Combine with known even-order arc bound
For q even the number of A-tangents through an external point is at most q+2−k (Li–Pott Lemma 2.5(2), citing Hirschfeld's arc tangent theorem). The k A points lie on tangent lines singly or secants doubly, so every P∈B has
s_P >= (k−(q+2−k))/2 = k−q/2−1 = q/2−b.
Together with D>=sum s_P, this yields
```
D >= b(q/2−b).                             (L)
```
This is the same bound as the large-arc case of Li–Pott Lemma 2.6(1); we use it only in the positive range.

If b>=2 and b<=q/2−2, the concave quadratic in (L) is at least q−4, its value at either endpoint. If b>=q/2−1, inequality (E) gives
D >= (5(q/2−1)−q−1)/2 = 3q/4−3.
For q>=32, q−4>=3q/4−3. Thus **every S whose maximum arc has size at most q−1 satisfies D>=3q/4−3**.

If b=0, S is an arc and D=0. If b=1, S consists of a q-arc and one external point P. In PG(2,q) for even q every q-arc extends to a hyperoval (the classical completion theorem, also used in Li–Pott Example 2.2). Let H be a containing (q+2)-arc. If P∈H then S is an arc, contrary to b=1. Otherwise lines through P intersect H in zero or two points, partitioning its q+2 points into q/2+1 pairs. Deleting the two H\A points destroys either one or two of these secants according to whether the deleted pair lies on a line through P. The remaining secants through P to A give precisely the trisecants of S, with no higher secants. Thus D=q/2 or q/2−1.

Both values are realized: take the usual conic plus nucleus hyperoval, any external P, and delete either both endpoints of one of its secants or one endpoint from each of two distinct secants, before adding P. The hyperoval also supplies arcs for D=0.

Combining b=0,1,>=2 proves the stated two separated gaps. For q=32, M=496, deficits 1..14 and 17..20 are excluded while deficits 0,15,16 occur; the second excluded u0 interval is 476..479, separated from the first by u0=480,481. This directly answers the existential OP2 and gives an infinite even-order family. The proof does not decide the corresponding odd-q question or exact remaining gap endpoints.

## Review
Independently verify the source interpretation of a “gap,” the maximum-cardinality exchange (E), and even-order tangent/completion inputs. The earlier theorem establishes the first gap, not the new second gap. No verified-count increment until independent math/source/priority review.

Formal arithmetic companion: [UpperGap52.lean](../sims/UpperGap52.lean) ran under Lean 4.36.0-rc2; exchange, smallB, largeB, gap all kernel PASS with propext and Quot.sound only. This formalizes arithmetic consequences of the analytic incidence inequalities, not geometry.
