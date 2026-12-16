# One degree exception forces the half-linear lower bound

Agent 71, 2026-12-14. Analytic companion theorem. This extends the matched-clean half bound to arbitrary isolated clean vertices when the first factor has only one degree exception. It applies to arbitrary even hub degree and arbitrary disconnected components, with no sign or magnitude restriction on errors.

## Theorem

Let B,C be symmetric loopless Boolean matrices on n≥2 vertices, n≠1 modulo 4. Suppose every vertex of B, with at most one exception, has degree two. Let e count the nonzero ordered positions of E=BC−(J−I), including diagonals. Then

\[
\boxed{n\le2e+1.}
\]

The transpose statement holds for C. Hence a construction in this class with e/n→1/2 is asymptotically sharp throughout the class, even when the clean induced graph has isolated vertices.

There is a stronger parity branch: if n is even, then e≥n. More generally, if the exceptional degree is 2 modulo 4, every column is erroneous and e≥n. Thus a sub-n example in the present nonfactorizable scope must have n=3 modulo 4 and exceptional B-degree divisible by four.

## 1. Reduce to a positive even degree defect

Let A and D be the error row and column supports, T=A∪D, U=V\T. Write a=|A|, d=|D|, i=|A∩D|, m=|U|, t=|T|. If U is empty, n=t≤2e and we are done.

If B is globally two-regular, every column of BC has sum 2d_C(v). A correct column forces d_C(v) even by clean-column parity, so its sum would be divisible by four; this contradicts n−1 not divisible by four. Thus every column is erroneous and e≥n.

Otherwise let q be the unique degree exception and put beta=d_B(q)−2≠0. The handshake identity makes beta even. If beta<0, necessarily beta=−2 and q is isolated. Its product row already has n−1 errors, which proves the stated bound. Hence assume beta≥2.

If the product row at q is correct, associativity `BP^T=PB` says that any two correct rows have the same B-degree. Every other vertex has degree two, different from d_B(q), so all n−1 other rows are erroneous and again e≥n−1. We may therefore assume q∈A. In particular q∉U, and every clean vertex has B-degree two.

The common positive even clean C-degree is s. Put Delta=n−1−2s≠0. The correct row sum of CB at any clean u gives

\[
\Delta=\sum_v C_{uv}(d_B(v)-2)=\beta C_{uq}.
\]

Therefore

\[
\Delta=\beta\ge2,\qquad C_{uq}=1\quad(u\in U).
\tag{1}
\]

The correct diagonal at each u now implies B_uq=0. Thus the exceptional vertex q has no clean B-neighbors. Every other core vertex has total B-degree two, so **every** core vertex has at most two clean B-neighbors.

The transport identity, for every clean u and every vertex v, is

\[
\sum_j E_{vj}B_{uj}=\beta\mathbf1_{v=q}.
\tag{2}
\]

In particular row q is erroneous; it will serve as the distinguished support component below.

## 2. The clean attachment forest

The induced graph B[U,U] has maximum degree one. Indeed two clean B-neighbors at a clean vertex would make its correct full product row sum equal 2s=n−1, contradicting (1).

For each isolated vertex u of B[U,U], join its two core B-neighbors by an edge labelled u. These edges form a simple forest G on T. Here is the full reason. Distinct clean labels cannot give the same neighbor pair, because their clean product rows differ in their diagonal coordinates. Every core column j gives a proper two-coloring of G through the bits C_vj, so G is bipartite. If an edge labelled u lay on an even cycle, column u would assign zero to both endpoints of that edge and complementary bits along the remaining odd-length path, a contradiction. Thus there are no cycles.

For each core vertex v, let g_v be its degree in G and let j_v count its neighbors among the matched clean vertices. Such a matched clean vertex has exactly one core B-neighbor. Its correct product row shows that this neighbor has C-degree n−1−s≠s, so every matched attachment lies in D. Consequently j_v=0 outside D, and

\[
g_v+j_v=d_B(v,U)\le2\qquad(v\in T).
\tag{3}
\]

Let I=A∩D and L=D\A. For v∈L the whole product row is correct and d_B(v)=2. Its two B-neighbors cannot both be clean, again by the row sum 2s≠n−1. Hence

\[
g_v+j_v\le1\qquad(v\in L).
\tag{4}
\]

Call a core vertex inactive when g_v+j_v=0. Let l_0 be the number of inactive vertices in L, and let c_A be the number of components of G[A], counting isolated vertices of A. Since q∈A is inactive, it is an isolated component of G[A].

Split the edges of G into those wholly in A and those meeting L. The first number is a−c_A. The second, plus the number of matched attachments in L, is at most Σ_{v∈L}(g_v+j_v)≤d−i−l_0. Thus

\[
\begin{aligned}
m&\le a-c_A+d-i-l_0+\sum_{v\in I}j_v,\\
n&\le2(a+d)-S,\\
S&:=c_A+l_0+\sum_{v\in I}(2-j_v).
\end{aligned}
\tag{5}
\]

This retains the unused capacity in the attachment-forest count rather than replacing it by a constant.

## 3. All active error columns lie in one support component

Form the bipartite error-support graph, with one copy of A for rows, one copy of D for columns, and an edge v—w when E_vw≠0. Let K be the connected component containing the row copy of q.

If a core label h is used by a matched clean vertex, (2) says that its error column is beta times the unit vector at q. Thus that column lies in K.

If x,y are the endpoints of an edge of G, (2) says

\[
E_{:,x}+E_{:,y}=\beta e_q.
\tag{6}
\]

At least one endpoint column is incident to row q. The other endpoint column, if nonzero but not incident to q, has a nonzero entry at some row v≠q; (6) makes the entry at v in the first endpoint column its nonzero negative. Hence it is connected to the first column and to q. Thus every nonzero endpoint column of every forest edge belongs to K.

Every active core vertex has either a matched attachment or a forest edge. We have proved that **every erroneous column outside K is inactive**.

Let the row and column counts inside K be a_c,d_c. Let A_o,D_o be the error rows and columns outside K, with counts a_o,z, and let e_o be the number of errors outside K. Let S_o⊆A_o be its singleton error rows, and put sigma=|S_o|. Then

\[
e\ge a_c+d_c-1+e_o,
\qquad e_o\ge z,
\qquad e_o\ge2a_o-\sigma.
\tag{7}
\]

The first inequality uses connectivity of K; the last two count its complementary error columns and rows.

## 4. Charge the singleton rows to retained forest capacity

We prove

\[
\boxed{S\ge1+z+\sigma.}
\tag{8}
\]

First, a singleton row v outside K has at most one clean B-neighbor. It is not q, so its full B-degree is two. If both B-neighbors were clean, the sum of its error row would be 2s−(n−1)=−Delta≤−2. A single off-diagonal error in a degree-two product row is at least −1, and a diagonal error is nonnegative. One error therefore cannot have that sum.

For v∈I, let N_v count row-only singleton vertices w∈S_o∩(A\D) that are leaves of G and whose unique forest neighbor is v. Then N_v≤g_v. The capacity 2−j_v can pay all three of the following charges:

\[
\mathbf1_{v\in D_o}+\mathbf1_{v\in S_o}+N_v.
\tag{9}
\]

Indeed, if v∈D_o, it is inactive by Section 3, so j_v=g_v=N_v=0 and the right side is at most two. If v∉D_o but v∈S_o, the preceding paragraph gives g_v+j_v≤1, so 2−j_v≥1+g_v≥1+N_v. In the remaining case (3) gives 2−j_v≥g_v≥N_v.

Every vertex in D_o∩L is inactive and is paid by its unit in l_0. Together with (9), this pays all z outside columns and all singleton rows whose labels lie in I, plus the row-only singleton leaves neighboring I.

It remains to pay a row-only singleton w∈S_o∩(A\D) not charged in this way. It has j_w=0 and g_w≤1. If g_w=0, it is an isolated vertex of G[A]. If g_w=1, its unique neighbor v has error column beta e_q by (6), because the column of w is zero. Thus v∈D. The case v∈I was already paid by N_v; otherwise v∈L, and w is again isolated in G[A]. Each remaining singleton is therefore paid by its own isolated component in c_A. The inactive vertex q is another isolated component, distinct from all these singleton rows because q lies in K. Its unit supplies the extra one in (8).

No charge is used twice: I capacities pay (9), L capacities pay outside columns in L, and the specified isolated G[A] components pay the remaining row-only singletons and q.

## 5. Finish

Since a=a_c+a_o and d=d_c+z, (5) and (8) give

\[
n\le2(a_c+d_c)-1+2a_o+z-\sigma.
\]

On the other hand, adding the last two inequalities of (7) gives 2e_o≥2a_o−sigma+z, so

\[
2e\ge2(a_c+d_c)-2+2a_o+z-\sigma.
\]

Comparing proves n≤2e+1.

## Scope

The one-degree-exception hypothesis is essential to this proof: it makes every active core vertex have degree two, and it makes the clean degree defect Delta positive and at least two in the nontrivial case. The argument does not prove the half-linear bound for arbitrary degree-two clean factors with several degree exceptions. It also does not determine the sharp additive constant. The half-error bouquet construction supplies asymptotic equality of the coefficient within the class.

For the parity refinement in the theorem statement, all B-degrees are even by the handshake identity. Every column sum of BC is therefore even, so no column can be correct when n is even. If the unique defect beta is divisible by four, a correct column v would have even C-degree and sum `2d_C(v)+beta C_qv`, divisible by four, again contradicting n−1 not divisible by four. This also covers the globally two-regular case by taking beta=0.
