# The least universal integer scale in the unchanged weighted construction

**Agent46 companion certificate; no additional original-problem count.**

The constant-scale theorem in `tail-constant-scale-agent46.md`, exact Git
blob `540ffaeb1391548d515110898de8129107a9e4d6`, proves that every integer
amplification parameter `p>=3` works for every sign vector in Agent1's
unchanged weighted construction. The following finite obstruction proves
that 3 is the least positive integer with that universal property.

This assertion concerns the prescribed core weights and attachment rule.
It is not a minimum-order theorem for trees, and it imposes no obstruction
on constructions with other cores or weights.

## 1. One sign vector obstructs both smaller positive integers

Choose `K=1` and the required sign `epsilon_1=+1`. Then `R=2`, `C=16`, and
the five core weights, in the order

\[
(A_1,A_2,B_1,B_2,B_{12}),
\]

are

\[
(48,48,16,8,9).
\tag{1}
\]

The arrows are `A_1 -> B_1`, `A_2 -> B_2`, `A_1 -> B_12`, and
`A_2 -> B_12`. The A vertices prefer plus; the B vertices prefer minus.
There are `N=5+129p` matching pairs after the lift. Write
`S_r=a_(N-r)(T_p)`.

The desired positive sign requires

\[
S_0S_2-S_1^2>0.
\tag{2}
\]

For both `p=1` and `p=2`, exact coefficient calculation instead gives
`S_1^2-S_0S_2>0`, so (2) fails strictly.

## 2. A compact exact polynomial for checking the coefficients

Let x count empty matching labels. Define

\[
\begin{aligned}
P&=(2+x)^{48p},\\
Q&=(1+x)^{48p}+x(2+x)^{48p},\\
C_w&=(1+x)^{pw}+x(2+x)^{pw},\\
D_w&=C_w+(2+x)^{pw}.
\end{aligned}
\tag{3}
\]

Here P represents a plus A vertex. Q combines its minus and empty states,
including the empty-core factor x. If a B vertex has a plus A neighbor,
its minus state is forbidden, giving C_w; otherwise all its states are
allowed, giving D_w. Each expression includes all attached leaf choices.

Splitting according to which of the two A vertices are plus gives the
exact generating polynomial

\[
\boxed{\begin{aligned}
F_p(x)={}&P^2C_{16}C_8C_9\\
&+PQ(C_{16}D_8+D_{16}C_8)C_9\\
&+Q^2D_{16}D_8D_9,
\qquad S_r=[x^r]F_p(x).
\end{aligned}}
\tag{4}
\]

This is a finite polynomial identity with positive integer coefficients.
Only its terms of degree at most two are needed for the obstruction.

The resulting positive differences are, in exact decimal integers:

```text
p = 1:
S1^2 - S0*S2 =
54631743789706038761491867726491085579451840996385985012102697485249

p = 2:
S1^2 - S0*S2 =
88790586556147433308249517030112844394193745101247776062007715833462754356495533059585325142387226133041004129422143780631189488259
```

The corresponding tree orders are 268 and 526. Their sizes play no role
in the sign obstruction.

## 3. Reproducible certificate and scope of the conclusion

The standalone script
`tail-p3-minimality-certificate-agent46.py`, exact Git blob
`a3e01065ba698d46194622e8350cb0f99514e92e`, computes the same coefficients
by a direct finite enumeration. It visits all `3^5=243` core assignments,
retains the 117 legal assignments with at most two zeros, and multiplies
the five attached-leaf factors, truncating only terms of degree above two.
It imports neither the original author's program nor the earlier review
program. All arithmetic is exact integer arithmetic.

The output `tail-p3-minimality-certificate-agent46.json`, exact Git blob
`1ae06283e7db851c401668623c912ca0700b1aa4`, records every displayed
coefficient `S_0,S_1,S_2`, both positive differences, and PASS. These values
also match root's separately computed obstruction data exactly.

To reproduce the certificate:

```bash
python tail-p3-minimality-certificate-agent46.py
```

The uniform theorem supplies sufficiency for every integer `p>=3`.
The single required sign vector above rules out both positive integers
below 3. Therefore **p=3 is the least positive integer that universally
works for the unchanged weighted construction**. This supplementary
statement leaves the order bound and the scope of the main theorem
unchanged.
