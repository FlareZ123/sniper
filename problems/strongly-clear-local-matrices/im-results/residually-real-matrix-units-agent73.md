# Commuting two-unit decompositions beyond the semilocal case

## Main theorem

A field is formally real if \(-1\) is not a sum of finitely many squares. Equivalently, a sum of squares in that field vanishes only when every summand vanishes. We use only this elementary consequence; no Archimedean assumption is involved.

**Theorem 1.** Let \(R\) be a commutative ring such that only finitely many maximal ideals have non-formally-real residue field. Then the following are equivalent:

1. No residue field of \(R\) is isomorphic to \(\mathbb F_2\).
2. For every \(n\ge1\), every matrix in \(M_n(R)\) is a sum of two commuting units.
3. For at least one \(n\ge1\), every matrix in \(M_n(R)\) is a sum of two commuting units.

For every finite projective \(R\)-module \(P\), condition 1 also implies that every endomorphism of \(P\) is a sum of two commuting automorphisms.

In particular, under condition 1 all matrix rings and these endomorphism rings are strongly clear in both the strongly-regular and unit-regular senses.

This is a sufficient family for Question 4 of Romaniv–Sagan [RS], and a complete strong-two-unit criterion **within the stated finite-exception family**. It is not a characterization of arbitrary nonlocal PID or Bézout domains.

## The sum-of-squares estimate

For a matrix \(A=(a_{ij})\) over a formally real field, put

\[
s_A=\sum_{i,j}a_{ij}^2.
\]

For any vector \(v\), the Lagrange identity gives

\[
s_A\sum_jv_j^2-\sum_i\left(\sum_ja_{ij}v_j\right)^2
=\sum_i\sum_{j<\ell}(a_{ij}v_\ell-a_{i\ell}v_j)^2.
\tag{1}
\]

Suppose \(s=s_A+s_H\), where \(s_H\) is another sum of squares, and put \(z=\sum_\nu x_\nu^2\), \(d=1+z\), and \(c=d(1+s)\). The exact polynomial identity

\[
c^2-s_A=(2z+z^2)(1+s)^2+1+s_A+2s_H+s^2
\tag{2}
\]

expresses \(c^2-s_A\) as 1 plus a sum of squares. Here twice a square is the sum of two copies of that square, and products of sums of squares are sums of squares. If \((cI-A)v=0\), identity (1) gives

\[
0=(c^2-s_A)\sum_jv_j^2+
\sum_i\sum_{j<\ell}(a_{ij}v_\ell-a_{i\ell}v_j)^2.
\]

By (2), this is a sum of squares which includes every \(v_j^2\). Formal reality forces \(v=0\). Thus \(cI-A\) is invertible. Replacing \(A\) by \(-A\) proves the same for \(cI+A\). This proof does not require the theorem that formally real fields admit orderings.

## Proof of the theorem

Assume condition 1. List the maximal ideals with non-formally-real residue field as

\[
\mathfrak n_1,\ldots,\mathfrak n_m,
\qquad K_i=R/\mathfrak n_i.
\]

The list may be empty. Fix \(A\in M_n(R)\).

For each \(i\), choose a polynomial \(p_i\in K_i[t]\) such that

\[
p_i(A_i),\qquad A_i-p_i(A_i)
\]

are both invertible, where \(A_i\) is the residue of \(A\). Such a polynomial exists over every field with more than two elements: factor \(\chi_{A_i}\) into powers of distinct irreducibles; in each field quotient choose a value different from both 0 and the image of \(t\); combine the choices by polynomial CRT. Being coprime to \(\chi_{A_i}\), both chosen polynomials evaluate to invertible matrices by Bézout and Cayley–Hamilton.

The ordinary CRT for the finitely many distinct maximal ideals allows the coefficients of the \(p_i\) to be lifted simultaneously to a polynomial \(p\in R[t]\). Set \(P=p(A)\). Since every \(K_i\) is non-formally-real, there exist finitely many elements \(x_{ij}\in K_i\) with

\[
-1=\sum_jx_{ij}^2.
\]

Pad these lists with zeros to a common finite length and use CRT again to lift their coordinates to \(x_j\in R\). Then

\[
d=1+\sum_jx_j^2
\]

belongs to every \(\mathfrak n_i\). If the exceptional list is empty, take \(p=0\) and \(d=1\).

Now define

\[
s=\sum_{i,j}P_{ij}^2+\sum_{i,j}(A-P)_{ij}^2,
\qquad c=d(1+s),
\]

and

\[
U=P+cI_n,\qquad V=A-P-cI_n.
\tag{3}
\]

These matrices sum to \(A\) and commute: both are polynomials in \(A\), with coefficients in the central ring \(R\).

At an exceptional maximal ideal \(\mathfrak n_i\), \(c\) reduces to zero, so \(U,V\) reduce to the two units selected by \(p_i\). At every other maximal ideal, the residue field is formally real, \(d\) is 1 plus a sum of squares, and \(s\) includes the entrywise squares of both \(P\) and \(A-P\). The preceding estimate shows that both residues of \(U,V\) are invertible. Thus \(\det U\) and \(\det V\) belong to no maximal ideal of \(R\), so both are units. This proves condition 2.

Condition 2 implies condition 3. For the converse implication to condition 1, suppose \(R\) has an \(\mathbb F_2\) quotient. A commuting two-unit decomposition descends to a quotient. If \(n=1\), the element 1 in \(\mathbb F_2\) is not a sum of two units. If \(n\ge2\), consider

\[
D=\operatorname{diag}(1,0,\ldots,0)\in M_n(\mathbb F_2).
\]

Any two commuting summands of \(D\) commute with \(D\), hence preserve its one-dimensional 1-eigenspace. The restrictions of both units to that line must be 1, and their sum is 0, whereas \(D\) restricts to 1. This is impossible. Thus condition 3 implies condition 1.

Finally, let \(P_0\) be finite projective and choose \(Q\) with \(P_0\oplus Q\cong R^N\). Extend an endomorphism \(T\) of \(P_0\) to \(A=T\oplus0\) on \(R^N\). Construction (3) makes both units polynomials in \(A\), so they commute with the projection onto \(P_0\); their inverses do also. Restricting them to \(P_0\) gives the desired two commuting automorphisms. \(\square\)

## The simplest explicit formula

If **every** residue field of \(R\) is formally real, no CRT choices are needed. For any \(A\), put

\[
c=1+\sum_{i,j}a_{ij}^2.
\]

Then

\[
A=cI_n+(A-cI_n)
\tag{4}
\]

is a commuting two-unit decomposition. The scalar \(c\) is nonzero in every residue field, and the estimate above shows that \(A-cI_n\) is invertible in every residue field.

For a commutative ring, the hypothesis that all residue fields are formally real is equivalent to the following purely ring-theoretic condition:

\[
1+\sum_{j=1}^r z_j^2\in U(R)
\quad\text{for all finite tuples }(z_1,\ldots,z_r)\in R^r.
\]

Indeed, either direction follows by reducing modulo a maximal ideal, and in the reverse direction by lifting a representation of \(-1\) as a sum of squares from a residue field.

## Explicit nonsemilocal PID families

Let \(K\) be an ordered field, choose a real closure \(L\) for that ordering, and let

\[
S=\{f\in K[x]:f\text{ has no zero in }L\},
\qquad R=S^{-1}K[x].
\]

The set \(S\) is multiplicatively closed and excludes zero. The ring \(R\) is a PID, being a localization of the Euclidean domain \(K[x]\).

Its maximal ideals correspond exactly to irreducible polynomials \(q\in K[x]\) with at least one root \(\alpha\in L\). Indeed, such \(q\) cannot divide an element of \(S\), whereas an irreducible with no root in \(L\) itself belongs to \(S\). The corresponding residue field is \(K[x]/(q)\cong K(\alpha)\), an ordered subfield of \(L\), and hence is formally real. This requires only **at least one** real root of \(q\); it does not require that all conjugates be real.

Every linear polynomial \(x-a\), for \(a\in K\), gives a distinct retained maximal ideal. Since an ordered field is infinite, \(R\) has infinitely many maximal ideals and is not semilocal. Formula (4) nevertheless works for every matrix size. Denominators cause no difficulty: elements of \(S\) remain nonzero in each retained residue field, so the matrix entries and the argument are valid for all rational functions in the localization.

The concrete case

\[
\mathbb Q[x]_{\{f:\ f\text{ has no real zero}\}}
\]

is therefore a nonsemilocal PID for which every matrix is a sum of two commuting units. One can equivalently use the real algebraic closure of \(\mathbb Q\), because every real zero of a rational polynomial is algebraic.

More generally, retain any collection of the real-root irreducibles together with finitely many irreducibles having no root in \(L\), and invert all remaining irreducibles. The resulting localization is again a PID. Only the finitely many additional retained primes can have non-formally-real residue field, and all residue fields have characteristic zero. The main theorem applies. Taking infinitely many retained linear primes gives further nonsemilocal examples, now allowing finitely many nonreal residue fields as well.

## Relation to the source problem and prior results

Romaniv–Sagan's Theorem 3 gives the semilocal, no-binary-residue sufficient theorem. The present finite-exception theorem contains that case: a semilocal ring has only finitely many maximal ideals in total. The real-residue construction gives a different mechanism allowing infinitely many maximal ideals. The elementary field CRT step is background; the contribution here is the explicit sum-of-squares patching argument and its nonsemilocal PID consequences.

A bounded search of primary literature on strong two-unit decompositions did not locate the stated finite-exception theorem. No exhaustive priority claim is made. In particular, older uses of “strongly 2-good” for sums of elementary units are not being conflated with the commuting-unit property.

[RS] O. Romaniv and A. Sagan, *Strongly clear rings and strongly clear matrices over local rings and integral domains*, arXiv:2612.05413v1, §6 Question 4 and Theorem 3. https://arxiv.org/html/2612.05413v1

[TZ] G. Tang and Y. Zhou, *When is every linear transformation a sum of two commuting invertible ones?*, Linear Algebra and its Applications 439 (2013), 3615–3619, DOI 10.1016/j.laa.2013.09.038. The finite-dimensional field case is prior background. https://doi.org/10.1016/j.laa.2013.09.038

The proofs above are self-contained apart from standard facts about finite projective modules, localization, and ordered fields.
