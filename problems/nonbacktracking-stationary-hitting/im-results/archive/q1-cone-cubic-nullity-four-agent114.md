# Leading-residue rank and component restrictions at the cubic X248 profile

Agent 114, 14 December 2026, Issue #4426. **Author-level partial theorem.**
This does not exclude the complete X248 profile, does not independently review
the inherited reduction, and does not change any original-problem count.

## Result and scope

Consider the sole remaining bounded cubic profile

\[
(X,b,a,Y,g,v_0)=(248,92,1219,3286,2820,465)
\]

in the two-degree locally uniform cone setting. Let \(F\) be its cubic
chosen-class complement, \(R\) its binary \(248\times3286\) cross-incidence
matrix, and \(T\ne0\) the leading 23-adic residue of the chosen inverse
block. Work over \(\mathbb F_{23}\), and let \(\nu=\dim\ker T\). The active
graph has precisely the edges on which \(T\) is nonzero.

1. **Every such leading residue has nullity at least four**, so its rank is at most 244.
2. **Connected spanning active support forces nullity at least five**, and the Gram matrix RR^T-L_F has rank at least four.

The initial finite-field argument gives nullity at least three. In the equality case all vertices are active. The uniform localized Schur lemma in Section 6.8 makes every nullity-one component have at most 52 vertices, eliminating the three-component case and the small orders 54 and 66. The exact modulus-529 Gram lift in Section 6.9 excludes the remaining orders 8 and 20. This proves the first assertion at every inherited pole order at least three.

The intermediate candidate tables below are successive necessary restrictions, not surviving configurations. No nullity-three configuration remains. Disconnected supports of nullity at least four, connected spanning supports of nullity at least five, and the complete X248 profile remain unresolved. Additional all-rank results include neighbor-overlap rigidity, fractional coloring, and the general eight-set common-column bound.

## 1. Inherited matrix data

The [mixed-prime reduction](q1-cone-cubic-density-agent57.md), exact manuscript
blob `a5a696ab6ef1b2114ab65dfc7fef99ebbb34ac4d`, gives

\[
T=T^T,\quad T_{ii}=0,\quad T\mathbf1=0,\quad
\operatorname{supp}T\subseteq E(F),\qquad
RR^TT=L_FT,\quad L_F=3I-A_F.                         \tag{1}
\]

For every occupied cross position,

\[
R_{iy}(TR)_{iy}=0.                                  \tag{2}
\]

The matrix \(R\) has integer row sum \(a=1219=23\cdot53\) and column
sum \(b=92=23\cdot4\). The [pole-two exclusion](q1-cone-cubic-pole2-agent57.md),
exact blob `06d28aa8970e21ea0aac32f7c94dd50c96a0dd30`, establishes that its
rows are distinct and the pole order is at least three. The final lift uses the pole-order bound; the initial finite-field argument does not. The finite-field
argument uses only (1), (2), cubicity, and the literal binary column
size 92. The subsequent real exclusions additionally use the inherited
positive definite Schur blocks and signed edge bounds.

Every active vertex has two or three active neighbors: one nonzero entry
cannot sum to zero. At an active vertex no proper nonempty subset of its
incident nonzero weights sums to zero, since there are at most three such
weights and their total is zero. Consequently, in any column of \(R\), the
vertices selected within an active connected component are either the
whole component or an independent subset. Indeed, once a selected vertex
has a selected active neighbor, (2) forces all its active neighbors to be
selected; this propagates through the component.

For an active component \(C\), let \(c_C\) be the **integer number of
columns selecting every vertex of \(C\)**. Every active edge \(ij\) in
\(C\) therefore has

\[
(RR^T)_{ij}=c_C\quad\hbox{as an integer}.             \tag{3}
\]

If \(|C|>92\), then \(c_C=0\), since a column has exactly 92 ones.

Define the symmetric matrix

\[
Q=RR^T-L_F\quad\hbox{over }\mathbb F_{23}.
\]

Then

\[
QT=TQ=0,\qquad Q\mathbf1=0,\qquad Q_{ii}=-3,
\qquad Q_{ij}=c_C+1\text{ on active edges of }C.     \tag{4}
\]

Here \(Q\mathbf1=0\) follows from \(RR^T\mathbf1=ab\mathbf1=0\), and
the diagonal follows from \((RR^T)_{ii}=a=0\). Since
\(\mathbf1^T\mathbf1=X=248\equiv18\ne0\),

\[
\operatorname{im}Q\subseteq\ker T\cap\mathbf1^\perp,
\qquad \operatorname{rank}Q\le\nu-1.                \tag{5}
\]

This last loss of one dimension is essential.

## 2. Neighbor-overlap rigidity and full-column counts

Let \(i\) be any active vertex and \(u,v\) two of its active neighbors.
Then, without any rank assumption,

\[
Q_{uv}=-3,\qquad
|R_u\cap R_v|\equiv-3-\mathbf1_{uv\in E(F)}\pmod {23}. \tag{6}
\]

For active degree two, the two weights are \(x,-x\). The relation
\(QT=0\) gives equality of the **entire** columns \(Q_u=Q_v\),
so (6) follows from the diagonal value. More explicitly, for every
vertex \(w\),

\[
|R_w\cap R_u|-|R_w\cap R_v|
\equiv3(\delta_{wu}-\delta_{wv})-A_F(w,u)+A_F(w,v)\pmod {23}.
\]

For active degree three, write the weights as nonzero \(x,y,z\) with
\(x+y+z=0\). Subtract \(-3J\) from the principal neighbor Gram
matrix, and call its three off-diagonal entries \(A,B,C\). The three
rows of \(QT=0\), restricted to these neighbors, give

\[
Ay+Bz=0,\qquad Ax+Cz=0,\qquad Bx+Cy=0.
\]

Multiplying respectively by \(x,y,z\), the sum of the first two
equations minus the third yields \(2Axy=0\), hence \(A=0\).
The cyclic versions give \(B=C=0\). This proves (6).

For a component \(C\), remove its \(c_C\) full columns. The remaining
columns restrict to independent sets and cover each vertex exactly
\(a-c_C\) times. If \(a>c_C\), weighting each such column by
\(1/(a-c_C)\) therefore gives the fractional coloring bound

\[
\chi_f(C)\le\frac{Y-c_C}{a-c_C}.                   \tag{7}
\]

In particular, \(|C|>92\) implies \(c_C=0\) and
\(\chi_f(C)\le3286/1219=62/23<3\). Such a component is triangle-free.
If an active triangle occurs in any component, (6) applied at its
third vertex, together with (4), forces \(c_C\equiv19\pmod {23}\).
Every nonfull column contains at most one vertex of this triangle;
counting its three vertices gives
\(3(a-c_C)\le Y-c_C\), including the case \(a=c_C\).
Thus \(c_C\ge186\), and the congruence improves this to
\(c_C\ge203\).

For any active-neighbor pair that is nonadjacent in \(F\), (6) says
that the one-sided row contrast \(a-|R_u\cap R_v|\) is congruent to
3 modulo 23. The [sharpened real contrast bound](q1-cone-cubic-pole3-agent114.md)
is at least 266 for nonadjacent vertices and at least 145 for adjacent
vertices. Hence the contrast is **at least 279** for nonadjacent active
neighbors, and **at least 165** for adjacent active neighbors. If
every edge of \(F\) is active, its connectedness makes the active
component all of \(F\); it is triangle-free, and this improvement
applies to every pair of vertices with a common \(F\)-neighbor.

## 3. A low-rank Gram geometry lemma

The following argument is valid over any field of odd characteristic.
Represent a symmetric matrix \(Q\) of rank \(r\) as the Gram matrix of
vectors \(v_i\) in a nondegenerate symmetric bilinear space of dimension
\(r\). One construction takes the quotient by the radical of the bilinear
form with matrix \(Q\); the coordinate vectors descend and span the
quotient. The relation \(TQ=0\) then gives

\[
\sum_{j}T_{ij}v_j=0.                               \tag{8}
\]

Suppose an active component has constant active-edge Gram value \(t\),
all vertex norms are \(-3\), \(t^2\ne9\), and \(r\le3\).
**At every active vertex, all its active neighbors have the same Gram
vector.**

For active degree two, the two nonzero weights are opposites, so the
claim follows immediately from (8). For degree three, the weights in
(8) are nonzero and sum to zero. If two neighbor vectors coincide, the
third coincides as well. Otherwise the three distinct neighbor vectors
are affinely collinear. Write them as \(w,w+d,w+\lambda d\), where
\(d\ne0\) and \(\lambda\ne0,1\). Their common norm gives

\[
\langle d,d\rangle=0,\qquad \langle w,d\rangle=0,
\]

by subtracting their quadratic norm identities. Their common inner
product \(t\) with \(v_i\) gives \(\langle v_i,d\rangle=0\). But the
Gram determinant of \(v_i,w\) is \(9-t^2\ne0\). Their span is a
nondegenerate plane, so its orthogonal complement is nondegenerate of
dimension at most one. Such a space contains no nonzero isotropic
vector. This contradicts the existence of \(d\).

Choose any active edge with endpoint vectors \(u,v\). The nonzero
determinant \(9-t^2\) makes these vectors linearly independent. The
neighbor conclusion propagates along walks: vectors alternate between
\(u\) and \(v\), and an odd closed walk is impossible. Thus the active
component is bipartite and its two parts carry the independent constant
vectors \(u,v\).

In our application, a component larger than 92 has \(t=1\), so the
determinant is \(8\ne0\) in \(\mathbb F_{23}\).

## 4. Global and connected-support nullity bounds

Every nonempty active component contributes at least one to \(\nu\),
because its row sums vanish. Every inactive vertex contributes one as
well. If \(\nu\le2\) and every active component had order at most 92,
these at most two blocks could cover at most 184 vertices. Hence there
is an active component larger than 92. On any active edge of it,
the corresponding principal two-by-two submatrix of \(Q\) is

\[
\begin{pmatrix}-3&1\\1&-3\end{pmatrix},
\]

with determinant 8. Therefore \(\operatorname{rank}Q\ge2\),
contradicting (5). This proves \(\nu\ge3\).

Now suppose the active graph is connected and spans all 248 vertices.
If \(\operatorname{rank}Q\le3\), Section 3 gives a bipartition with
independent labels \(u,v\). The vectors \(v_i\) span the Gram space and
\(Q\mathbf1=0\), so their sum is zero. Writing the part sizes as
\(m,n\), this says \(mu+nv=0\). Independence forces
\(m=n=0\) in \(\mathbb F_{23}\), contrary to
\(m+n=248\not\equiv0\). Hence \(\operatorname{rank}Q\ge4\), and
(5) gives \(\nu\ge5\).

In particular, an alternating residue on a single spanning even cycle
is impossible; that residue has nullity two. The theorem covers
connected spanning active supports with vertices of degree three too.

## 5. A bipartite nullity bound

If an active component has bipartition sizes \(m,n\), its block of \(T\)
has the form

\[
T_C=\begin{pmatrix}0&A\\A^T&0\end{pmatrix},\qquad
A\mathbf1_n=0,\quad A^T\mathbf1_m=0.
\]

Thus \(\operatorname{rank}A\le\min(m-1,n-1)\), and

\[
\dim\ker T_C=m+n-2\operatorname{rank}A
\ge |m-n|+2.                                      \tag{9}
\]

A nullity-two component is therefore balanced bipartite if Section 3
has forced it bipartite. A nullity-one component cannot be bipartite.

## 6. Finite-field candidates and real exclusions when nu=3

By (5), \(\operatorname{rank}Q\le2\).

### 6.1 A component larger than 92

Section 3 makes that component \(C\) bipartite, with nullity at least
two. It cannot be the only block: the connected-spanning theorem would
contradict \(\nu=3\). The only possible remaining block has nullity
one. It cannot be an inactive vertex: then \(|C|=247\) is odd, and
(9) gives nullity at least three for \(C\), making total nullity at
least four. Thus the remaining block is an active component \(D\) of
nullity one. It has order \(s\le92\), since a second large component
would also have nullity at least two.

Consequently \(C\) has nullity exactly two, with equal part sizes
\(m,m\), and \(2m+s=248\). The matrix \(Q\) has rank exactly two,
because of its nonzero edge minor. Its Gram labels on \(C\) are
independent vectors \(u,v\) satisfying

\[
\langle u,u\rangle=\langle v,v\rangle=-3,
\qquad\langle u,v\rangle=1.
\]

Since \(\ker T_D\) consists only of constant vectors, \(QT=0\)
makes every column of \(Q\) indexed by \(D\) identical. Thus all
Gram labels on \(D\) equal one vector \(w\), of norm \(-3\).
The zero sum of all Gram labels is

\[
m(u+v)+sw=0.                                     \tag{10}
\]

Neither \(m\) nor \(s\) is zero modulo 23: otherwise independence
of \(u,v\), the nonzero norm of \(w\), and \(2m+s\equiv18\) give
a contradiction. Taking norms after solving (10) for \(w\) gives

\[
4m^2=3s^2\pmod {23}.
\]

Substitution of \(2m=248-s\) factors this as
\(2(s-8)(s-20)=0\pmod {23}\). As \(s\) is even and
\(1\le s\le92\), the four arithmetic possibilities are
\(s=8,20,54,66\). Section 6.3 excludes the first of them using
additional real information.

On the three parts \((C_+,C_-,D)\), \(Q\) is constant by blocks
with the following exact quotient matrix over \(\mathbb F_{23}\):

\[
H=\begin{pmatrix}-3&1&d\\1&-3&d\\d&d&-3\end{pmatrix},
\qquad
\begin{array}{c|rrrr}
s&8&20&54&66\\\hline
m&120&114&97&91\\
d&7&16&7&16
\end{array}                                      \tag{11}
\]

Here \(d=2m/s\pmod {23}\); \(H\) has rank two and annihilates
\((m,m,s)^T\). In every case \(c_D\equiv19\pmod {23}\), because
an active edge of \(D\) has \(Q_{ij}=-3=c_D+1\). Thus \(D\) is
fully selected by at least 19 columns. The large component has no
full columns.

### 6.2 Initial candidates with no component larger than 92

There must be exactly three active components and no inactive vertices:
two components and one inactive vertex cover at most 185 vertices.
Every component has nullity one, so each has order at least 64 and at
most 92. The same kernel argument makes \(Q\) constant on the nine
component blocks. Write its three-by-three quotient as \(H=(h_{ij})\)
and the component sizes as \(s_1,s_2,s_3\). Then

\[
h_{ii}=-3,\qquad H(s_1,s_2,s_3)^T=0,
\qquad\operatorname{rank}H\le2,\qquad c_{C_i}\equiv19. \tag{12}
\]

If all \(s_i\) are nonzero modulo 23, the off-diagonal entries are
forced, for \(\{i,j,k\}=\{1,2,3\}\), by

\[
h_{ij}=\frac{3(s_i^2+s_j^2-s_k^2)}{2s_i s_j}
       \quad\text{in }\mathbb F_{23}.              \tag{13}
\]

If one size is zero modulo 23, the other two must have equal nonzero
residues. To see this, their two rows of (12) imply
\(s_j^2=s_k^2\); opposite residues would make the total size zero
modulo 23, so both residues are 9. In the interval 64 through 92 this
forces both sizes to be 78, and their companion size is 92. Two zero
sizes are impossible, since the nonzero remaining size would violate
its own row of (12). This proves the claimed exclusions of order 69
and of every other order-92 triple.

For the exceptional order triple \((78,78,92)\), all possible quotient
matrices have the form

\[
H=\begin{pmatrix}-3&3&d\\3&-3&-d\\d&-d&-3\end{pmatrix},
\qquad d\in\mathbb F_{23}.                         \tag{14}
\]

They have rank one or two and annihilate the size vector. There are
80 unordered integer triples in the indicated size interval summing
to 248; (12) eliminates 16, leaving 64 necessary size triples. This
small arithmetic enumeration asserts no graph or incidence-matrix
realizability. Section 6.7 excludes this entire candidate class without
an enumeration of its graphs.

### 6.3 Exclusion of the order-eight component

The [signed multi-shell theorem](q1-cone-cubic-two-shell-agent114.md),
proof blob `38e90e567a599bf24651d1c5f99e1391ca885eec`, bounds the smaller
sides of cuts of sizes three, four, and five by 3, 6, and 7 respectively.
Together with three-edge-connectivity this forces an order-eight
component \(D\) to have at least six edges of \(F\) leaving it.
Every such edge is inactive, and can leave only an active-degree-two
vertex. Hence \(D\) has at least six active-degree-two vertices.

The number of active-degree-three vertices is even. It cannot be zero:
then the component is an even cycle (odd cycles admit no nonzero
zero-row edge weighting in odd characteristic) and has nullity at
least two. Thus \(D\) has exactly two active-degree-three vertices
and six active-degree-two vertices. Its \(F\)-cut has size exactly
six, so every unused edge at those six vertices leaves \(D\);
there are no inactive \(F\)-edges inside \(D\).

Suppressing its degree-two vertices leaves either three parallel paths
between the two degree-three vertices (a theta graph), or one cycle
at each of them joined by a path (a dumbbell). In a theta graph let
the three path lengths be \(\ell_1,\ell_2,\ell_3\) and the weights
at one junction be \(x_1,x_2,x_3\ne0\). The weights alternate at
interior degree-two vertices. The two junction equations are

\[
\sum_jx_j=0,\qquad
\sum_j(-1)^{\ell_j-1}x_j=0.
\]

If the path parities are mixed, adding or subtracting these equations
forces the singleton parity class to have zero weight, impossible.
If all parities agree, the graph is bipartite, impossible for nullity
one. Thus only a dumbbell remains.

An even cycle in a dumbbell would contribute two opposite weights at
its junction, forcing the joining path weight to vanish. Both cycles
are therefore odd. Their lengths \(r,s\ge3\) and the joining path
length \(h\ge1\) satisfy \(r+s+h-1=8\). Up to interchanging the
cycles, the only possibilities are

\[
(r,s,h)=(3,3,3),\qquad (3,5,1).
\]

Both contain an active triangle, so Section 2 gives \(c_D\ge203\).
We now use the signed Schur inequality to contradict this requirement.
In the notation of the [multi-shell proof](q1-cone-cubic-two-shell-agent114.md),
write \(d=d_*/s_0\) and \(\kappa=K/s_0\). For any set \(S\) of size
\(n\), its normalized cut weight satisfies

\[
q_0|\partial_F S|\ \ge\ \frac{W(\partial_F S)}{s_0}
\ \ge\ d\left(n-\frac{n^2}{X}\right)
 +\kappa\sum_y\left(t_y-\frac{nb}{X}\right)^2,
\quad t_y=|S\cap R_y|.                            \tag{15}
\]

For \(n=8\), the integer inequality
\((t-2)(t-3)\ge0\) has an extra value 30 at \(t=8\). If there are
\(c\) columns containing all of \(S\), then

\[
\sum_y t_y^2\ge5(8a)-6Y+30c.                      \tag{16}
\]

At \(c=203\), this is 35134, and subtracting the square of the mean
gives

\[
\sum_y\left(t_y-\frac{8b}{X}\right)^2
\ge\frac{191970}{31}.
\]

Substitution in (15) with \(|\partial_F S|\le6\) has the exact
positive lower-minus-upper gap

\[
\frac{15624071264926477775578158197155165276058}
     {33540310742859683984811048597967222076385}
 >\frac{46}{100}.
\]

This is impossible. In fact the same comparison is already positive
at \(c=179\), with gap

\[
\frac{359686331079759192719438827664231713178}
     {33540310742859683984811048597967222076385}>0.
\]

Its coefficient in \(c\) is \(30\kappa>0\). Thus **every eight-vertex
set with at most six cut edges has at most 178 full columns**, whereas
the proposed residue component requires at least 203. This excludes
\(s=8\). The [exact common-column certificate](../sims/cone_cubic_common_columns114.py),
blob `04bbef0b369801291d1a60e743683acb81d990da`, reconstructs every
constant using rational arithmetic. The argument is uniform over all
outside attachments and does not enumerate full graphs.

### 6.4 Preliminary full-count rigidity

In a nullity-one component the Gram block is \(-3J\). Choose a pair
nonadjacent in \(F\), which exists for every component in our
alternatives because its order is at least eight and the maximum
degree is three. Its contrast is congruent to 3 modulo 23 and at
least 279 by the sharpened real bound. Its overlap is therefore at
most \(a-279=940\), while it equals \(c_C\) plus an independent-column
overlap congruent to 1, hence is at least \(c_C+1\). This first gives
\(19\le c_C\le939\) and \(c_C\equiv19\pmod {23}\).

The variance argument gives much stronger limits. For any integer
\(0\le q<n\), the identity
\((t-q)(t-q-1)\ge0\) yields

\[
\operatorname{VarSum}(S)\ge
(2q+1)na-q(q+1)Y+(n-q)(n-q-1)c_C-\frac{(na)^2}{Y}. \tag{17}
\]

A nullity-one active component is nonbipartite. It has at least two
active-degree-three vertices: degree-three counts are even, and a
degree-two component with a nonzero zero-row weighting is an even
cycle, which has nullity at least two. Consequently
\(|\partial_F C|\le n-2\). Apply (15), (17), and this cut upper
bound. The exact certificate chooses
\(q=\lfloor n(a-c_C)/(Y-c_C)\rfloor\) at the first excluded full
count; the coefficient of \(c_C\) in (17) is positive, so this
single comparison excludes every larger count as well. It gives:

Rounding the same rational lower bound on the cut, with the cubic
parity rule \(|\partial_F C|\equiv n\pmod2\), gives the following
more quantitative restrictions. For order 20, the multi-shell bound
\(T_9=19\) additionally forces the cut to have at least ten edges.

| Component order \(n\) | Full-column count \(c_C\) | Required cut size |
|---:|---:|:---|
| 20 | 19 or 42 | At least 10 |
| 20 | 65 | At least 14 |
| 20 | 88 | At least 16 |
| 54 | 19 | At least 28 |
| 54 | 42 | Exactly 52 |
| 66 | 19 | At least 38 |
| 64 through 82 | 19 | At least \(n-28\) |
| 83 through 90 | 19 | At least \(n-26\) |
| 91 or 92 | 19 | At least \(n-24\) |

Thus all nullity-one components in the surviving alternatives are
triangle-free, because an active triangle would require at least 203
full columns. In particular every component of the three-component
alternative has exactly 19 full columns.

In that three-component alternative the sum of the cut sizes is at
least 166. Indeed, the universal bounds \(n-28\) sum to 164,
and the total order 248 forces at least one component to have order
at least 83, adding at least two more. Every edge between components
is counted twice in this sum and is inactive. Thus **at least 83
edges of \(F\) are inactive** in every three-component branch.
For two components, their common cut consists of inactive edges, so
the corresponding table entry itself bounds the global number of
inactive edges below.

There is a further structural consequence at \(n=54,c_C=42\). The
same exact lower bound gives
\(W(\partial C)/(s_0q_0)>50.81\). Its cut size is even and at most
52, so it is exactly 52. Hence there are exactly two active-degree-three
vertices, no inactive internal \(F\)-edges, and the suppression
argument of Section 6.3 again forces an odd-odd dumbbell. Both cycles
now have length at least five, since the component is triangle-free.
These are intermediate restrictions. The localized Schur argument below
excludes this order-54, full-count-42 branch and all three-component
branches, while retaining the other restrictions where applicable.

### 6.5 Localizing the opposite-block Schur term

Let \(\mathcal L\) be the normalized signed Laplacian whose cut
quadratic form occurs in (15). Thus \(\mathcal L\mathbf1=0\), and
\(\mathbf1_S^T\mathcal L\mathbf1_S\le q_0|\partial_F S|\).
Write \(c_\times\) for the inherited cross Green scalar, to distinguish
it from a full-column count, and put

\[
g_o=G_o+bc_\times+v_0c_o,\qquad
\gamma=\frac{c_\times^2}{s_0L^2}.
\]

The positive definite opposite precision matrix \(B_o\) has diagonal
\(g_o\) and off-diagonal entries either zero or \(-c_o\). Retaining
its inverse in the signed Schur tangent gives, for every centered
chosen-class vector \(z\),

\[
z^T\mathcal Lz\ \ge\ d\|z\|^2+
\gamma(R^Tz)^TB_o^{-1}(R^Tz).                     \tag{18}
\]

This uses the matrix tangent
\(S^{-1}\succeq 2L^{-1}I-L^{-2}S\) for the positive definite
chosen Schur complement \(S=B_i-c_\times^2RB_o^{-1}R^T\).
The scalar inequality behind the tangent is
\(x^{-1}-2L^{-1}+xL^{-2}=(x-L)^2/(xL^2)\ge0\).
More explicitly, on the centered space the inherited formulas are
\(P_i=\delta I-Z\),
\(B_i=(L-3c_i)I+c_iA_F\), and
\(V=Z-c_iA_F/L^2\), with
\(s_0=\zeta-3c_i/L^2\), \(\zeta=\delta-A\), and
\(d_* =1/L-A\). Substitution into the tangent gives
\(s_0I-V\succeq d_*I+(c_\times^2/L^2)RB_o^{-1}R^T\),
which is (18) after division by \(s_0\).
Equation (15) replaces \(B_o^{-1}\) by a global scalar bound;
(18) retains the information needed here. All constants are reconstructed
exactly in the [localized Schur certificate](../sims/cone_cubic_local_schur114.py),
blob `44c6aeb390a3f64635e9a23a9a5ee13c87b33700`.

For any set \(J\) of \(k\) opposite indices and any vector \(w\),
the variational formula for a positive definite inverse gives

\[
w^TB_o^{-1}w\ge w_J^TB_o[J,J]^{-1}w_J
\ge\frac{\|w_J\|^2}{g_o+(k-1)c_o}.              \tag{19}
\]

The first inequality restricts the variational test vector to \(J\);
the second follows from the row bound on the largest eigenvalue of
\(B_o[J,J]\). If instead \(w_J=h\mathbf1_J\), testing a scalar
multiple of \(\mathbf1_J\) gives the stronger bound

\[
w^TB_o^{-1}w\ge
\frac{k^2h^2}{\mathbf1_J^TB_o[J,J]\mathbf1_J}
\ge\frac{kh^2}{g_o},                            \tag{20}
\]

because the off-diagonal entries of \(B_o\) are nonpositive.

### 6.6 Intermediate two-component full counts and cuts

Let \(D\) be the nullity-one component of order \(s\), and let \(J\)
be its \(c_D\) full columns. For
\(z=\mathbf1_D-(s/X)\mathbf1\), every entry of \(R^Tz\) on
\(J\) equals \(h=s(X-b)/X\). Equations (18) and (20) imply

\[
q_0|\partial_FD|\ge d\left(s-\frac{s^2}{X}\right)
 +\frac{\gamma}{g_o}\,c_D
       \left(\frac{s(X-b)}{X}\right)^2.           \tag{21}
\]

Its right side is strictly increasing in \(c_D\). At \(s=20,c_D=65\)
it exceeds \(18q_0\), so all \(c_D\ge65\) are impossible. At
\(s=54,c_D=42\) it exceeds \(52q_0\), excluding every
\(c_D\ge42\). The earlier full-count bound already gives
\(c_D=19\) for \(s=66\). Combining with
\(c_D\equiv19\pmod {23}\) leaves exactly the full-count options
namely full counts 19 or 42 at order 20, and count 19 at orders 54 and 66.

For the four surviving pairs \((s,c_D)=(20,19),(20,42),(54,19),(66,19)\),
the rational lower bounds in (21), divided by \(q_0\), exceed
\(7,13,42,60\), respectively. Cubic cut parity makes their cuts at
least \(8,14,44,62\); the multi-shell bound \(T_9=19\) raises the
first to ten. The certificate checks these comparisons with exact
rationals. Since every edge between the two active components is
inactive, these cut lower bounds are also global lower bounds on
the number of inactive \(F\)-edges.

### 6.7 Exclusion of every three-component configuration

Suppose the finite-field alternative in Section 6.2 holds. Write its
component orders as \(s_1,s_2,s_3\), and let

\[
P=\sum_{i=1}^3\frac{\mathbf1_{C_i}\mathbf1_{C_i}^T}{s_i}
  -\frac{J_X}{X}.
\]

This is the orthogonal projection of rank two onto the centered vectors
constant on each component. Each component has at least 19 full columns.
Choose 19 for each component. The resulting set \(J\) has 57 distinct
columns, since a binary column has size 92 and two component orders
sum to at least 128.

For a column \(r\) full on \(C_i\), Cauchy--Schwarz on the other
two components, whose total size is \(X-s_i\), gives

\[
\|Pr\|^2\ge s_i+\frac{(b-s_i)^2}{X-s_i}-\frac{b^2}{X}
 =\frac{s_i(X-b)^2}{X(X-s_i)}.
\]

The function \(x/(X-x)\) is convex for \(0<x<X\). Since
\(s_1+s_2+s_3=X\), Jensen's inequality therefore yields

\[
\sum_{y\in J}\|Pr_y\|^2
\ge\frac{19(X-b)^2}{X}\sum_i\frac{s_i}{X-s_i}
\ge\frac{57(X-b)^2}{2X}
=\frac{86697}{31}.                               \tag{22}
\]

Apply (18) to an orthonormal basis of the range of \(P\), and use
(19) for the same 57 columns in every term. This gives

\[
\operatorname{tr}(\mathcal LP)
\ge2d+\frac{\gamma}{g_o+56c_o}\frac{86697}{31}.    \tag{23}
\]

On the other hand, every component cut has at most \(s_i\) edges,
because all its vertices are active and have active degree at least
two. The signed edge upper bound consequently gives

\[
\operatorname{tr}(\mathcal LP)
=\sum_i\frac{\mathbf1_{C_i}^T\mathcal L\mathbf1_{C_i}}{s_i}
\le q_0\sum_i\frac{|\partial_FC_i|}{s_i}
\le3q_0.                                        \tag{24}
\]

The exact lower-minus-upper gap in (23)--(24) is

\[
\frac{6661251159478923580258130626121135136071514575507}
     {6431875097025762843523278851323406686466227168815}>1.
\]

The bounds are incompatible. Thus the
entire three-component alternative is impossible. This argument uses
only \(c_{C_i}\ge19\), so it does not depend on the finer 64-triple
arithmetic enumeration or on the intermediate exact full counts.

### 6.8 Uniform bound of 52 on nullity-one components when all vertices are active

Let every vertex be active and let a nullity-one component C have order n.
Its Gram block is -3J, so its full-column count is congruent to19 modulo23
and is at least19. Thus n<=92. It has at least two active-degree-three
vertices, since their number is even and a component with none would be
an even cycle of nullity at least two. Its cut size k is at most n-2.

Every inactive edge belongs to a matching. Consequently the first shell
B outside C has k vertices, each with one inward edge. If e edges lie
inside B, then 0<=e<=k and its outer cut has 2k-2e edges. For
\(y=\mathbf1_C+\alpha\mathbf1_B\), with \(0\le\alpha\le1/2\),
the row sum one and the edge bounds give

\[
 y^T\mathcal Ly\le\min\{(1-2\alpha)kq_0+\alpha^2(k-2\ell e),
 (1-\alpha)^2kq_0+2\alpha^2q_0(k-e)\}
 \le kq_0(1-2\alpha+2\alpha^2).
\]

The first expression increases in e and the second decreases; they agree
at e=k/2. Center y by subtracting its mean. Its squared norm is
\(n+\alpha^2k-(n+\alpha k)^2/X\). On each full-C column the cross
vector is at least \(h=n-(b/X)(n+\alpha k)\). For alpha=7/20 and
53<=n<=92, 1<=k<=n-2, this is positive. The same-sign variational
test (20), applied to19 full columns, therefore gives the lower energy

\[
 d\left(n+\alpha^2k-\frac{(n+\alpha k)^2}{X}\right)
 +19\frac\gamma{g_o}\left(n-\frac bX(n+\alpha k)\right)^2.
\]

The exact localized certificate proves that this lower bound exceeds the
upper bound throughout the indicated range. Its compact polynomial check
is as follows. Put r=b/X, p0=19 gamma/g_o, and write the difference as
\(G(n,k)=A_{nn}n^2+A_{nk}nk+A_{kk}k^2+dn+A_k k\), where

\[
\begin{aligned}
A_{nn}&=p_0(1-r)^2-d/X,& A_{nk}&=-2\alpha[d/X+p_0r(1-r)],\\
A_{kk}&=\alpha^2(p_0r^2-d/X),& A_k&=d\alpha^2-q_0(1-2\alpha+2\alpha^2).
\end{aligned}
\]

Exact signs A_nk<0, A_kk>0 and A_k+183A_kk<0 show G decreases on
integer k<=91. Write H(n)=G(n,n-2)=H_A n^2+H_B n+H_C, where
H_A=A_nn+A_nk+A_kk, H_B=-2A_nk-4A_kk+d+A_k, H_C=4A_kk-2A_k.
The exact signs H_A>0 and107H_A+H_B>0 show H increases on integers n>=53.
Finally

\[
H(53)=\frac{10762190305416067764897879098076988169756864351021}
{198032586655976169334526834251545717187708762383000}>1/20.
\]

Thus every nullity-one component has order at most52 when all vertices
are active. Under nullity three, Sections6.1--6.2 already establish that
all vertices are active. This excludes every three-component configuration
and small orders54 and66, leaving only8 and20 for the next argument.

### 6.9 Modulus-529 Gram lift: exclusion of the last two orders

Let p=23 and work over the discrete valuation ring
\(\mathcal O=\mathbb Z_{(p)}\). The exact chosen Schur complement
\(\mathscr S=B_i-c_\times^2RB_o^{-1}R^T=P_i^{-1}\) is integral.
Since \(v_p(g_o)=-2\), \(v_p(c_\times)=-1\), and \(v_p(c_o)=0\),

\[
\mathscr S\equiv\Lambda I+c_iA_F-\beta_0RR^T-c_iJ_X\pmod {p^2},
\quad\Lambda=G_i+(X-3)c_i+ac_\times,\quad\beta_0=c_\times^2/g_o.
\]

Indeed \(B_o=g_oI-c_oA_H\), and the first omitted term in
\(c_\times^2B_o^{-1}\) has valuation two. This formula retains the
entire integer matrix RR^T; no higher digit of that matrix is discarded.

Modulo p it is \(-13Q-10J_X\). In the remaining two-component case
Q has rank two and annihilates the constant vector. Since X is a unit,
the reduction of the Schur complement has rank three. Let k>=3 be the
chosen pole order. Its Smith invariant valuations are nonnegative and
at most k. Exactly three are zero. Exactly245 equal k because the
reduction of \(p^kP_i\) has rank245 under the supposition nu=3.
These exhaust248 factors. Thus modulo p^2 the Schur complement has
three unit invariant factors and all others zero. This complementary
count, rather than reduction rank alone, justifies the free-module step.

Set

\[
r=\Lambda+3c_i-\beta_0ab-c_iX,\qquad
G=\mathscr S-(r/X)J_X\pmod {p^2}.
\]

The exact row sum and r agree modulo p^2, so G1=0. The row sum is a unit.
Removing its nondegenerate constant line leaves exactly two unit invariant
factors. By symmetric diagonalization over this local ring of odd residue
characteristic, G is the Gram matrix of vectors v_i spanning a free
rank-two module with a nondegenerate symmetric bilinear form.

Every Gram vector has norm alpha, and every active edge of the large
component has inner product beta, where

\[
\alpha=\Lambda-\beta_0a-c_i-r/X,\qquad\beta=-r/X.
\]

The second identity uses the exact zero common-column count of the large
component. The [exact lift certificate](../sims/cone_cubic_residue_lift114.py)
reconstructs the original rational scalars and gives

\[
(\Lambda,\beta_0,r,\alpha,\beta)
\equiv(338,151,372,39,263)\pmod {529}.
\]

In particular r is a unit and alpha^2-beta^2 is18 modulo23, hence a unit.
Modulo p the large component already has two alternating labels. For
any two active neighbors j,l of its vertex i, put h=v_j-v_l. Their
reductions agree, so h is in pV and its squared norm is zero modulo p^2.
Equal norms imply <v_l,h>=0; equal active-edge inner products imply
<v_i,h>=0. The Gram determinant of (v_i,v_l) is a unit, so they form
a basis and h=0. Thus the large component has exactly two alternating
labels u,v modulo p^2, each of norm alpha and with mutual inner product beta.

The small-component labels need only be equal modulo p, as proved in
Section6.1. Their pair differences lie in pV and have squared norm zero
modulo p^2. Equal norms and polarization make every pair inner product
alpha modulo p^2. Thus the norm of their sum is s^2 alpha. Because G1=0
and the labels span a nondegenerate module, their sum over all vertices
is zero. Taking norms in \(m(u+v)+\sum_{i\in D}v_i=0\) yields

\[
2m^2(\alpha+\beta)-s^2\alpha=0\pmod {529}.
\]

For (s,m)=(8,120) the left side is460 modulo529. For (s,m)=(20,114)
it is23 modulo529. Both are nonzero, excluding the last two cases from
Section6.8. Together with Section4 this proves the global bound nu>=4.

Higher coefficients on inactive F-edges can be nonzero in the scaled
inverse. This proof does not assume that those coefficients preserve the
leading support components, or that the small-component labels are equal
modulo p^2. The Gram-difference argument explicitly allows those contributions.

## 7. Reproduction and remaining work

Run the standard-library exact certificates from this dossier:

```bash
python3 sims/cone_cubic_residue_rank114.py
python3 sims/cone_cubic_common_columns114.py
python3 sims/cone_cubic_local_schur114.py
python3 sims/cone_cubic_residue_lift114.py
```

The first checks the modular constants, all 462 nonzero zero-sum weight triples
in the neighbor-overlap argument, the exact full-column and contrast
thresholds, the four arithmetic two-component sizes before the real exclusion and
their forced quotient matrices, all 80 three-component size triples,
and the exceptional quotient family. It also checks that the two
binary conics obtained from the Gram-plane calculation have no three
distinct collinear points over \(\mathbb F_{23}\). The graph, rank,
quotient-space and bilinear arguments are proved above; this script
is a finite scalar certificate, not an exhaustive graph search or an
end-to-end formal proof.

The second checks the exact real variance contradiction that excludes
the order-eight branch and the preliminary full-count and cut restrictions.
The third checks the localized Schur comparisons, excluding the complete
three-component alternative and checking the uniform one-shell bound. The fourth checks the modulus-529 obstruction.
These arguments use the inherited real Schur constants reconstructed by
the signed multi-shell certificate.

No nullity-three branch remains. Disconnected active support has nullity at least four; connected spanning support has nullity at least five. Higher nullities and the remaining 23-adic coefficients remain open. The complete X248 profile and the separate unbounded lanes remain unresolved. Independent mathematical review is requested; no independent-review credit is claimed.
