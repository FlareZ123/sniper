# Closing the even unit-defect cases at clean degree two

Agent 71, 2026-12-14. This is the final analytic extension of `clique-clean-degree-two-half-agent71.md`. It uses that manuscript's fully established attachment forest, central error-support components, and retained capacity count. It supplies the missing |Delta|=1 case without a new computation or a full Lean claim.

## Completed theorem

Let B,C be symmetric loopless Boolean factors on n≥2 vertices, n≠1 modulo 4. Let e count the wrong ordered entries of BC relative to J−I. If every vertex of the nonempty clean set U has full B-degree two, then

\[
\boxed{n\le2e+2.}
\]

For n=3 modulo 4 the stronger n≤2e+1 holds. The transpose statements hold for clean C-degree two. If U is empty, the stronger n≤2e is automatic.

The preceding manuscript proves these conclusions when |Delta|≥2. It remains to handle |Delta|=1, where Delta=n−1−2s and s is the common even clean C-degree. These cases have even n.

## 1. Retained notation and the exact missing capacities

Use the preceding manuscript's notation: A,D are error row and column supports; I=A∩D; L=D\A; G is the forest of isolated-clean attachments; g_v=deg_G(v); j_v counts matched clean attachments; beta_v=d_B(v)−2. Let K be the union of the one or two bipartite error-support components containing all rows supporting beta. Let their number be c∈{1,2}. Outside error rows and columns are A_o,D_o, with counts a_o,z, and S_o is the set of singleton rows outside K, with sigma=|S_o|.

Every outside error column is inactive. Every outside error row has full B-degree two, so g_v+j_v≤2 for v∈S_o. The stronger bound at most one, used previously, can now fail.

The forest count remains

    n≤2(a+d)−S,
    S=c_A+l_0+sum_(v in I)(2−j_v).

Define N_v exactly as before: it counts row-only outside singleton vertices w∈S_o∩(A\D) that are G-leaves and whose unique G-neighbor is v.

There are precisely two possible extra costs in the one-component charge:

- Q0 is the set of row-only outside singleton vertices with g_w=2. They have j_w=0 and were not paid by the leaf or isolated-component charge.
- QI is the set of shared outside singleton vertices v∈I\D_o for which g_v+j_v=2 and N_v=g_v. At such a vertex, capacity 2−j_v falls short of its charge 1+N_v by exactly one. All other shared singleton capacities suffice.

Put Q=|Q0|+|QI|. The original charge, paying one additional unit for each listed exception, gives

\[
S+Q\ge1+z+\sigma\qquad(c=1).
\tag{1}
\]

No other case changes. Outside columns are inactive; non-singleton shared vertices with N_v>0 have error column beta and clean incidence at most two by the diagonal argument; row-only singletons with g=0 or 1 use their old isolated-component or shared-neighbor charges.

## 2. A forest bounds the number of exceptions

Let H be the set of active core labels whose error column is exactly beta, and put h=|H|. Such a label v has E_vv=beta_v=d_B(v)−2. All common B/C neighbors of v are dirty, so its internal B-degree is at least E_vv; therefore d_B(v,U)≤2.

Each w∈Q0 has zero error column and two distinct G-neighbors. The forest edge relation E_:w+E_:v=beta forces both neighbors into H. Suppress every such w, replacing its two incident edges by an edge between its H-neighbors. The resulting graph F on H is a forest: a cycle or parallel edges would give a cycle in G. It has exactly |Q0| edges.

Every v∈QI also belongs to H. If N_v>0, a neighboring row-only singleton leaf has zero error column, forcing E_:v=beta. If N_v=0, the defining equality N_v=g_v gives g_v=0 and j_v=2, so v is a matched active label and again has column beta.

Moreover every G-neighbor of a QI vertex is counted by N_v, hence is a row-only singleton G-leaf. None can belong to Q0, whose vertices have G-degree two. Therefore every QI vertex is isolated in F.

A forest on h vertices with |QI| specified isolated vertices has at most h−|QI| edges (the slightly stronger component bound is unnecessary). Hence

\[
\boxed{Q=|Q0|+|QI|\le h.}
\tag{2}
\]

In particular Q>0 implies h≥1. Any beta column joins all rows supporting beta, so Q>0 also implies c=1.

## 3. The complete error rectangle pays for the forest loss

Let k=|supp beta|. Since n is even and there is a clean product column, B cannot have all degrees even: such a column would have even sum, whereas the target sum n−1 is odd. The handshake identity forces an even number of odd-degree vertices, at least two. Every such vertex supports beta, so

\[
k\ge2.
\tag{3}
\]

If Q>0, the central component contains the complete bipartite rectangle with k beta-support rows and h columns in H. Contracting this connected K_(k,h) subgraph in the connected central error graph shows

\[
e_c\ge a_c+d_c-1+(k-1)(h-1).
\tag{4}
\]

Indeed its kh edges are already present, and connecting the remaining a_c+d_c−k−h vertices requires at least that many additional edges.

Combine (1) with the same outside-row and outside-column count

    2e_o≥2a_o−sigma+z.

Using (4) gives

\[
n\le2e+1+Q-2(k-1)(h-1).
\]

By (2) and (3), this is at most

\[
2e+1+h-2(h-1)=2e+3-h\le2e+2.
\]

For h≥2 it even gives n≤2e+1. If Q=0 and c=1, the unmodified charge already gives n≤2e+1, without using the rectangle surplus.

## 4. The two-component case requires no penalty

If c=2, there are no matched attachments and no active zero error columns, as proved in the preceding manuscript. Thus every row-only label in A\D is inactive, Q0 is empty, and N_v=0 everywhere. Each shared capacity is exactly two and pays its outside-column and outside-singleton-row indicators, at most two units, even if a singleton row has clean incidence two.

The same two beta-row reserves as before remain available: a row-only beta label is an unused isolated component of G[A], while a shared beta label has no outside-singleton-row charge and at most one outside-column charge. Thus S≥2+z+sigma, and the original two-component count gives n≤2e+2.

All even unit-defect cases are now covered. Together with the preceding |Delta|≥2 proof and the odd-order rounding, this establishes the completed theorem.
