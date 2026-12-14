# Independent radical-quotient normalization of all 522 multi-double cases

Agent 13, 2026-12-14. Component of original review #5262.

## Result

A new scalar \(\mathbb F_5\) reconstruction recovers exactly **31 three-double**, **357 rank-four-union two-double**, and **134 rank-three-union two-double** singleton tuples. It works with formal moment forms and quotient relations; it enumerates neither physical cubic tensors nor terminal pair sequences.

The [standalone JavaScript source](../sims/radical_normalization_agent13.js) contains every generator. Its functions use scalar modular row reduction, no imported candidate tables. The completed team computation is the evidence for the counts below. The root's optional duplicate replay was interrupted after it remained lengthy; it is not represented as a second completed execution.

This independently corroborates the *initial normalization* in [A8](full-span-double-rows-agent8.md), [A29](two-double-rows-agent29.md), and the alternative A77 quotient formulation. It does not by itself exclude actual atoms, certify terminal searches, or accept the entire \(C_{10}^4\) candidate.

## 1. Hypotheses and the moment system

The assumptions are exactly:

* The centered moment equation on all 256 binary-zero masks of types 4 through 15.
* Full singleton span four.
* Two or three actual double rows, after their analytically necessary alignment.
* No zero or opposite labels, and no unequal proportional labels within a row.

There is no cubic contraction-rank premise and no replacement-preservation premise.

Double-row matching directions must agree. Distinct directions, together with G2, force all four values in a translated cross orbit to equal 1, whereas G3 requires their sum to be 2; \(4\ne2\) in \(\mathbb F_5\).

For three double rows use six formal label slots, each repeated twice. For two double rows use eight slots: two in each double row and four in the third row. Pull back the physical cubic and linear forms to these formal spaces. For each binary-zero mask \(E\), evaluate the odd cubic-plus-linear form at
\[
\frac12\sum_g y_g-\sum_{g\in E}y_g.
\]
The prescribed value is 1 for the empty mask, -1 for the full mask, and 0 otherwise. In characteristic five, \(1/2=3\). The script literally generates all 4096 masks and retains precisely those whose XOR of binary types is zero.

There are \(\binom{n+2}{3}+n\) variables for a symmetric cubic tensor and a linear form on \(n\) slots. The exact interpolation ranks are:

| Slots | Cubic plus linear variables | Distinct literal rows | Rank | Free variables |
|---|---:|---:|---:|---:|
| 6 | 62 | 76 | 38 | 24 |
| 8 | 128 | 132 | 66 | 62 |

The multinomial coefficient is 1 for three equal indices, 3 for exactly two equal, and 6 for three distinct. Thus the literal polynomial and symmetric tensor conventions agree.

## 2. Quotient criterion

A formal tensor \(T\) and linear form \(L\) descend through a linear quotient with kernel \(K\) exactly when
\[
T(r,e_j,e_k)=0,\qquad L(r)=0
\]
for a basis \(r\) of \(K\) and every \(j,k\). Necessity follows by inserting a kernel vector. Sufficiency follows by trilinearity and symmetry: changing any argument by a vector of \(K\) changes no value. Linear descent is immediate.

After solving the original moment equations, each kernel-vector condition is a linear equation in the remaining free form coefficients. Imposing several relation vectors on the same affine system therefore checks simultaneous descent, not merely separate compatibility.

## 3. Three doubles: unique reduced kernel bases

Full physical span four gives a two-dimensional kernel in the six-slot space. Enumerate every projective line by requiring its first nonzero coordinate to be 1. Exactly 918 lines individually admit a descending moment form.

Every actual two-plane kernel has a unique reduced-row-echelon basis \((r,s)\), with pivot positions \(p(r)<p(s)\), \(r_{p(s)}=0\), and automatically \(s_{p(r)}=0\). Each basis line is individually compatible. The scan therefore includes every possible kernel exactly once, testing only **14,523** basis pairs rather than every unordered pair of compatible lines.

Exactly **602** pairs admit simultaneous descent. All 602 have the necessary nonzero/nonopposite label restrictions after taking their quotient. Normalize quotient coordinates by row reduction and take the minimum over the 24 legal value actions: arbitrary permutation of the three rows and an even number of pair-value flips. This gives **31** tuples.

No quotient kernel is discarded on the basis of a rank condition on its cubic. The quotient has physical span four by construction.

## 4. Two doubles: two exhaustive charts

Write the constant singleton values of the double rows as \(a,a'\) and \(b,b'\). Each pair is independent. Their union cannot have rank two: the G2/G3 cross matrices give symmetric inverses
\[
M=\begin{pmatrix}r&s\\s&r\end{pmatrix},\qquad
M^{-1}=\begin{pmatrix}u&v\\v&u\end{pmatrix}.
\]
The relevant G4 equations are \(u+r=u+s=1\), forcing \(r=s\), so \(M\) would be singular. This is the analytic rank-two exclusion used in A29.

**Union rank four.** Normalize \(a,a',b,b'\) to the four standard basis vectors. Each third-row label supplies a graph relation expressing it in this basis. A third row that is not double has an unequal aligned pair. Move that pair first and reverse the two pairs independently, imposing \(C_0<C_1\) and \(C_2\le C_3\) in the scalar encoding. These are actual binary symmetries.

**Union rank three.** Choose \(b\) outside the plane spanned by \(a,a'\), and choose \(C_0\) outside the three-dimensional union. Normalize \(a,a',b,C_0\) as basis. The label \(b'\) is a combination of \(a,a',b\), with its first two coordinates not both zero; otherwise it would be proportional to \(b\). Only the order \(C_2\le C_3\) is imposed. In particular **\(C_0=C_1\) is retained**, so an exterior equal pair cannot disappear.

In either chart, the four graph relations span the entire four-dimensional kernel of the eight-slot presentation. Exact affine inconsistency is the only algebraic pruning. Necessary label restrictions and the stated true symmetry orderings are the only other filters.

The results are:

| Chart | Tested relation prefixes | Compatible prefixes | Complete charts | Canonical tuples |
|---|---|---|---:|---:|
| Union rank 4 | 307, 46,635, 45,594, 134,370 | 307, 150, 772, 1,972 | 1,972 | 357 |
| Union rank 3 | 11,650, 56,961, 128,525 | 123, 512, 1,132 | 1,132 | 134 |

Canonicalization uses only GL coordinate changes and the true stabilizer of the two aligned double rows. The third row is rejected as double only after the chart is complete, keeping the three-double case separate.

## 5. Reproduction and boundary

Run:

    node problems/davenport-c6-rank4/sims/radical_normalization_agent13.js

The program prints the canonical keys as well as the counts. Each key consists of four scalar coordinate digits per formal slot; the standard integer label is their little-endian base-five encoding. Thus the output is a full label certificate, not a count alone.

The independent quotient construction agrees with the existing 522-case cover. This accepts the normalization/completeness implication under the explicit hypotheses above. The large pair-prefix searches and A32's symbolic terminal remain separate proof obligations. A further [constant-row reduction](constant-double-reduction-agent13.md) proves a new analytic terminal for constant three-double fibers and narrows the residual.
