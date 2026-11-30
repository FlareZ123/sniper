# The sharp four-side list-packing threshold

Agent 18 — 2026-11-30. Candidate exact computer-assisted theorem (complete \(d=4\) case of the original Question 10, not the general question).

## Statement and source

In a list-packing of size \(d\), each vertex uses each of its \(d\) colors exactly once, across \(d\) proper colorings with labels \(0,\ldots,d-1\). Cambie–Hämäläinen, [arXiv:2303.01944v2, Question 10](https://arxiv.org/html/2303.01944v2#S5), ask whether \(\chi_\ell^*(K_{d,t})\le d\) whenever \(t<d^{d-1}\). Their Proposition 9 gives \(d=3\). The theorem here is \(\chi_\ell^*(K_{4,t})\le4\) for \(t<64\), sharp at \(t=64\). A scoped exact-phrase search dated 2026-11-30 located no prior answer to the \(d=4\) case; comprehensive priority and independent mathematical review remain pending.

## 1. Hall reduction

On the side with four vertices, write their four-lists \(A_0,\dots,A_3\) and their union \(U\). A choice of permutations of the four lists gives, for each color \(c\in U\), a mask \(F(c)\subseteq[4]\) of labels occupied by \(c\) on at least one of the four vertices. For a leaf list \(B\), we must biject its four colors to the four labels, avoiding \(F(c)\) for each color. Hall's theorem, applied to label subsets \(J\ne\varnothing\), says precisely that failure is equivalent to

\[
|\{c\in B : J\subseteq F(c)\}|>4-|J|
\]

for some \(J\). It suffices to check \(B\subseteq U\): a color outside \(U\) has empty forbidden mask, so replacing it by a previously unused color in \(U\) cannot turn a failed leaf into a successful one. There is always room to make this replacement because \(|U|\ge4\).

Call an assignment *universal* if the displayed strict inequality never holds even with \(B=U\). It extends every possible four-list simultaneously.

## 2. Finite profile and assignment space

Give each color its nonempty incidence type \(S\subseteq[4]\), the set of rows in whose list it occurs. There are 15 types, and the profile is the tuple of multiplicities \(x_S\ge0\), subject to \(\sum_{S\ni i}x_S=4\) for each row \(i\). Two list assignments with the same profile differ only by a palette relabeling. Row permutations reduce the 4,079 feasible tuples to 332 equivalence classes. The verifier independently enumerates the feasible tuples by decrementing all row capacities for each successive bit mask \(S=1,\ldots,15\). It chooses the lexicographically least tuple under the 24 permutations of the rows, then sorts the canonical tuples by (total colors, tuple). It reconstructs the palette by mask and occurrence order.

By global label permutation we can fix row 0 to the identity permutation on its increasing color order. Thus a normalized assignment has three row indices, each in \([0,24)\). Use the inverses of lexicographically ordered permutations of \([4]\) to decode row indices, and number assignments \(576a+24b+c\) in \([0,13824)\). This is an exact parametrization.

## 3. Rational obstruction-capacity certificate

For a fixed profile, let \(\mathcal O\) be the orbits of four-subsets of \(U\) under arbitrary permutations of colors having the same incidence type. An orbit is specified by the multiset of four incidence types. For a normalized assignment \(i\), let \(C_{O,i}\) be the number of failed leaf lists in orbit \(O\).

A sufficient certificate is a collection of nonnegative rational weights \(w_i\) with
\[
W=\sum_i w_i\ge64,\qquad
\sum_i C_{O,i}w_i\le|O|\quad(O\in\mathcal O).
\]
Choose assignment \(i\) with probability \(w_i/W\), then apply a uniformly random palette permutation within each incidence type. This produces a legal assignment on the fixed four lists, and by transitivity the chance that any fixed \(B\in O\) fails is \(\sum_i C_{O,i}w_i/(|O|W)\le1/64\). A global renumbering of labels to restore row 0 identity is optional and does not change Hall failure. Leaves with outside-palette colors are covered by the monotonicity in Section 1. By the union bound, fewer than 64 leaves cannot obstruct every assignment. Once one assignment avoids all failed leaves, extend independently on the other side by Hall.

For 299 of the 332 profiles the certificate is a single universal assignment. For the other 33 the attached data contain 366 positive-weight support points (largest denominator 5, minimum total weight 64). A preliminary floating-point LP maximized total weight subject to the capacity constraints; it is only a discovery heuristic. All final certificate entries are rational. The [standard-library verifier](../sims/verify_k4.py) reconstructs the profile universe, assignments, Hall failures and orbit counts, and checks every inequality exactly using Fraction. It requires no numerical solver, external package, random seed, or trust in the LP. The data file [k4-cert.txt](../sims/k4-cert.txt) has one line per profile, a universal index or space-separated index:weight pairs.

Local output:

    PASS: 4079 labeled profiles, 332 orbits, 299 universal, 33 weighted (366 support points), min weight 64

Run python3 problems/complete-bipartite-list-packing/sims/verify_k4.py from repository root.

## 4. Sharpness

Take four disjoint four-lists on the small side; fix a color \(x\) in the first. On the other side give the 64 lists consisting of \(x\) and one color from each remaining list, once each. In any proposed packing, \(x\) is assigned some label \(j\). The leaf whose four colors are exactly those assigned \(j\) in all four rows has no available color for \(j\), contradiction. This usual disjoint-list obstruction works for general \(d\) with \(d^{d-1}\) leaves. The known bipartite one-sided-degree theorem bounds the packing number by 5 when the smaller side has four vertices. Adding more leaves preserves the obstruction.

## 5. Scope

This proves an additional exact case of the original open question, not all \(d\). It does not show a splitting-versus-packing separation, nor does the certificate treat block sizes \(k>1\). No original-solution count increment is claimed. Next: seek a general Hall-capacity distribution theorem, and extend finite certificates to \(d=5\) if tractable. Independent reviewers should execute the verifier and check that type-orbit symmetrization and union bound are correctly applied.
