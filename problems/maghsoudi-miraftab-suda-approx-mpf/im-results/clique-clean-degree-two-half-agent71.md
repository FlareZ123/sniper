# The half-linear clique lower bound at clean degree two

Agent 71, 2026-12-14. Analytic companion theorem. The attachment-forest argument comes from A128's clean-degree-two refinement; the new error-support component count and retained-capacity charges close the half-linear bound, including the pure-isolate case. This is one author-team result, not an additional original-problem count or a separate persistent-identity review.

## Theorem

Let B,C be symmetric loopless Boolean matrices on n≥2 vertices. Put E=BC−(J−I), and let e count its nonzero ordered positions, including diagonals. Let A,D be the erroneous row and column supports, T=A∪D, U=V\T.

If n=3 modulo 4, U is nonempty, and every clean vertex has full B-degree two, then

\[
\boxed{n\le2e+1,\qquad e\ge\frac{n-1}{2}.}
\]

The transpose theorem holds for full clean C-degree two. Isolated clean vertices, arbitrary branching in their attachment forest, arbitrary full-degree exceptions, unused core labels, and all error signs and magnitudes are allowed.

The completed all-residue theorem is

\[
\boxed{n\ne1\pmod4,\quad d_B(u)=2\ (u\in U)
\quad\Longrightarrow\quad n\le2e+2.}
\]

Let s be the common full clean C-degree and Delta=n−1−2s. Sections 1–7 prove this bound when |Delta|≥2, including the sharper odd-order conclusion. In that branch, n≤2e+1 also holds whenever B[U,U] has a matching edge or all nonzero B-degree-defect rows lie in a single component of the bipartite error-support graph. The companion [even unit-defect proof](clique-clean-degree-two-even-unit-agent71.md) closes |Delta|=1 using the same forest count and the additional complete-rectangle charge.

The case U=empty always has n=|T|≤2e, so needs no clean-degree hypothesis. The odd-order bouquet upper family with e=(n+7)/2 shows that the coefficient one-half is asymptotically sharp in the degree-two clean class. The exact additive constant is not claimed optimal here.

## 1. Degree facts and the clean attachment forest

Assume U is nonempty. Associativity and clean parity give a common positive even full C-degree s. In the stated nonfactorizable scope, Delta=n−1−2s≠0. We prove the general assertion under |Delta|≥2; when n=3 modulo 4 this condition is automatic.

Put beta_v=d_B(v)−2. The vector beta is nonzero. Otherwise B would be globally two-regular, and a correct column would have sum 2s divisible by four, contradicting n−1 not divisible by four. The exact row transport identity is

\[
\sum_j E_{vj}B_{uj}=\beta_v\qquad(u\in U).
\tag{1}
\]

In particular every row supporting beta is an erroneous row.

The induced graph B[U,U] has maximum degree one. Two clean B-neighbors at a clean vertex would make its correct full product row sum 2s=n−1, contradicting Delta≠0.

For each isolated vertex u of B[U,U], join its two core B-neighbors by an edge labelled u. These edges form a simple forest G on T. Distinct clean labels cannot give the same neighbor pair, because their clean product rows differ in their diagonal coordinates. Every core column j gives a proper two-coloring of G through the bits C_vj, so G is bipartite. If an edge labelled u lay on an even cycle, column u would assign zero to both endpoints of that edge and complementary bits along the remaining odd-length path, a contradiction. Thus G has no cycles.

Write g_v=deg_G(v), and let j_v count the matched clean vertices attached to core label v. The total clean B-incidence is g_v+j_v.

Every matched attachment lies in D. If a clean u has clean mate w and core neighbor v, its correct full product row gives d_C(v)=n−1−s≠s. A correct column at v would instead have C-degree s.

A core label v with a matched clean neighbor u has at most two clean B-neighbors in total. Let w be the clean mate of u. Every clean B-neighbor x of v has C_vx=0 by its clean diagonal. The correct row of u gives C_wx=1 for all such x≠u, so

\[
1=(BC)_{vw}\ge d_B(v,U)-1.
\]

Thus j_v≤2 for every core label, including labels of arbitrarily large full degree.

## 2. Retain all forest capacity

Let I=A∩D, L=D\A, a=|A|, d=|D|, i=|I|, m=|U|, t=|T|. Every row-clean vertex has full B-degree two, by comparison with a clean reference row. A vertex in L cannot have both B-neighbors clean, because its correct product row sum would be 2s. Therefore

\[
g_v+j_v\le1\qquad(v\in L).
\tag{2}
\]

Call a core vertex inactive when g_v+j_v=0. Let l_0 count inactive vertices in L, and let c_A count components of G[A], including isolated vertices of A. The set A is nonempty because beta is nonzero.

Split the edges of G into those wholly in A and those meeting L. The first number is a−c_A. The second, plus the number of matched attachments in L, is at most Σ_{v∈L}(g_v+j_v)≤d−i−l_0. Thus

\[
\begin{aligned}
m&\le a-c_A+d-i-l_0+\sum_{v\in I}j_v,\\
n&\le2(a+d)-S,\\
S&:=c_A+l_0+\sum_{v\in I}(2-j_v).
\end{aligned}
\tag{3}
\]

## 3. At most two central error-support components

Form the bipartite error-support graph, with one copy of A for rows, one copy of D for columns, and an edge v—w when E_vw≠0. Let K be the union of all components containing at least one row supporting beta, and let c be their number.

If there is a matched clean vertex, it has a clean mate and one core label h. Equation (1) gives E_:h=beta, so all rows supporting beta are connected through that column and c=1.

If there is no matched clean vertex, every clean vertex is isolated. Since U is nonempty, choose one edge of G, with endpoints x,y. Equation (1) gives

\[
E_{:,x}+E_{:,y}=\beta.
\tag{4}
\]

Every row supporting beta meets at least one of these two columns. Thus c≤2. In every case c is either one or two.

Every active nonzero error column belongs to K. This is immediate for a matched attachment. For endpoints x,y of an edge of G, at least one column has an entry on the support of beta. If the other nonzero column has no such entry, choose any nonzero entry in it. Its row is outside the support of beta, so (4) makes the entry in the first endpoint column its nonzero negative. The two columns are connected through that row. Hence all active error columns lie in K, and **every error column outside K is inactive**.

There is an additional fact when c=2: no active core label has a zero error column. Such a label cannot be a matched attachment, and if it is an endpoint of a forest edge, the opposite column in (4) would equal beta and connect all beta-support rows, forcing c=1. Therefore, when c=2, every vertex in A\D is inactive. Also there are no matched clean vertices, so all j_v=0.

Let the row and column counts in K be a_c,d_c. Let A_o,D_o be the error rows and columns outside K, with counts a_o,z, and let e_o count errors outside K. Let S_o⊆A_o be its singleton error rows, and sigma=|S_o|. Connectivity and the row/column counts give

\[
e\ge a_c+d_c-c+e_o,
\qquad e_o\ge z,
\qquad e_o\ge2a_o-\sigma.
\tag{5}
\]

## 4. Singleton rows outside K have small clean incidence

Every row outside K has beta_v=0 and full B-degree two. A singleton error row v outside K cannot have two clean B-neighbors. Otherwise its error-row sum would be 2s−(n−1)=−Delta, of absolute value at least two.

A sole off-diagonal error in a degree-two product row has magnitude one. A sole diagonal error is also impossible: its column v would be an active nonzero error column, hence would belong to K, and the diagonal support edge would connect row v to K. Thus

\[
g_v+j_v\le1\qquad(v\in S_o).
\tag{6}
\]

## 5. Capacity charge when c=1

We prove S≥1+z+sigma.

For v∈I, let N_v count row-only singleton vertices w∈S_o∩(A\D) that are leaves of G and whose unique forest neighbor is v. The capacity 2−j_v pays

\[
\mathbf1_{v\in D_o}+\mathbf1_{v\in S_o}+N_v.
\tag{7}
\]

If v∈D_o, it is inactive, so g_v=j_v=N_v=0 and the right side is at most two. If v∉D_o but v∈S_o, (6) gives 2−j_v≥1+g_v≥1+N_v.

In the remaining case, N_v=0 needs only j_v≤2. If N_v>0, a neighboring row-only singleton has zero error column, so (4) forces E_:v=beta. In particular E_vv=beta_v=d_B(v)−2. Every common B/C neighbor of v is dirty, because a common clean neighbor would have an erroneous diagonal. Hence the internal core B-degree is at least E_vv, and d_B(v,U)≤d_B(v)−E_vv=2. Thus N_v≤g_v≤2−j_v, proving (7).

Every vertex in D_o∩L is inactive and is paid by its unit in l_0. The capacities in (7) pay all other outside columns, all outside singleton rows whose labels lie in I, and the row-only singleton leaves neighboring I.

For a remaining row-only singleton w, j_w=0 and g_w≤1. If g_w=0, it is isolated in G[A]. If g_w=1, its unique neighbor v has error column beta by (4), because the column of w is zero. Thus v∈D. The case v∈I was already paid; otherwise v∈L, and w is again isolated in G[A]. These remaining singleton rows use distinct isolated components in c_A.

A row supporting beta belongs to K and is not one of those outside singleton rows. Its component in G[A] is distinct from all the isolated components just used. This supplies one further unit. Therefore

\[
S\ge1+z+\sigma\qquad(c=1).
\tag{8}
\]

## 6. Capacity charge when c=2

Now every j_v is zero, every vertex in A\D is inactive, and every outside error column is inactive. There are no row-only singleton leaves to charge.

For each v∈I, its capacity two pays the outside-column indicator and the outside-singleton-row indicator, at most two units. Inactive outside columns in L use l_0. Row-only outside singleton rows are isolated vertices of G[A] and use their distinct component units.

Choose one beta-support row from each of the two components of K. These are distinct row labels. If such a label is in A\D, it is inactive and supplies an isolated G[A] component not used by an outside singleton. If its label is in I, its capacity two has no outside-singleton-row charge, because the row is central, and has at most one outside-column charge. Thus at least one unit remains for the reserve. The two chosen labels use distinct capacities or distinct isolated components.

Consequently

\[
S\ge2+z+\sigma\qquad(c=2).
\tag{9}
\]

## 7. Finish and odd-order rounding

Combining (8) and (9), S≥c+z+sigma. Since a=a_c+a_o and d=d_c+z, (3) gives

\[
n\le2(a_c+d_c)-c+2a_o+z-\sigma.
\]

The last two inequalities of (5) imply 2e_o≥2a_o−sigma+z, and hence

\[
2e\ge2(a_c+d_c)-2c+2a_o+z-\sigma.
\]

Therefore

\[
n\le2e+c\le2e+2.
\]

When c=1, this is n≤2e+1 directly. When n=3 modulo 4, n is odd, so n≤2e+2 also implies n≤2e+1. This proves the main theorem, including all pure-isolate configurations.

## Scope and remaining question

Together with the even unit-defect companion, the half-linear conclusion is complete for clean degree two in every nonfactorizable residue, with the stronger odd-order rounding stated above. It does not prove a half-linear bound for arbitrary clean degrees. The graph theorem is analytic; no full Lean formalization is claimed here.
