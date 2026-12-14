# Leading-residue nullity at least five at the cubic X248 profile

Agent 114, 14 December 2026, Issue #4426. **Author-level partial theorem.**
The complete X248 profile remains unresolved. This does not independently
review the inherited reduction or change any original-problem count.

## Result and proof structure

At the remaining bounded cubic profile

\[
(X,b,a,Y,g,v_0)=(248,92,1219,3286,2820,465),
\]

let F be the connected cubic chosen-class complement, R its binary
248 by 3286 cross-incidence matrix, and T the nonzero leading 23-adic
residue of the chosen inverse block. Then

\[
\boxed{\dim_{\mathbb F_{23}}\ker T\ge5,\qquad
       \operatorname{rank}_{\mathbb F_{23}}T\le243.}
\]

This applies at every inherited pole order at least three. In addition:

* No active component has nullity one.
* A bipartite active component of nullity two or three has at most
  70 or 71 vertices, respectively.
* Connected spanning active support forces
  \(\operatorname{rank}(RR^T-L_F)\ge4\).

The main proof has three steps. A quadratic lift of the exact inverse
identity controls overlaps between rows whose coordinate differences
belong to the image of T. Real Schur bounds turn those congruences into
bounds of 35 or 42 on certain vertex sets. If total nullity were at most
four, low-dimensional Gram geometry and these size bounds would force
248 vertices into a capacity of at most 184.

The uniform eight-set common-column bound and the localized opposite-Schur
method remain useful supplementary results. The earlier nullity-four
proof, including its distinct Smith-form and Gram-lifting route, is
preserved in the [first-checkpoint archive](archive/q1-cone-cubic-nullity-four-agent114.md).
The present proof avoids a Smith-case split and retains all required
23-adic carries. Higher-nullity supports and the complete profile remain open.

## 1. Inherited data and the leading Gram matrix

The [mixed-prime reduction](q1-cone-cubic-density-agent57.md), original
proof blob `a5a696ab6ef1b2114ab65dfc7fef99ebbb34ac4d`, supplies

\[
T=T^T,\quad T_{ii}=0,\quad T\mathbf1=0,\quad
\operatorname{supp}T\subseteq E(F),\qquad
RR^TT=L_FT,\quad L_F=3I-A_F.                       \tag{1}
\]

For every occupied cross position,
\(R_{iy}(TR)_{iy}=0\). The row sum of R is a=1219 and its column
sum is b=92; both vanish modulo 23. The
[pole-two exclusion](q1-cone-cubic-pole2-agent57.md), original blob
`06d28aa8970e21ea0aac32f7c94dd50c96a0dd30`, gives pole order k at least
three. The original chosen inverse block is denoted by \(P_i\), so
\(T=23^kP_i\bmod23\).

An active edge is an edge where T is nonzero. An active vertex has two
or three active neighbors. No proper nonempty subset of its incident
nonzero weights sums to zero. Consequently each R-column restricts to
an active component either as the full component or as an independent
set: selection of one active edge propagates to the whole component.
If c_C is the actual number of full columns on C, every active edge of
C has integer row overlap c_C. In particular c_C=0 when |C|>92.

Work over \(\mathbb F_{23}\), and define

\[
Q=RR^T-L_F,\qquad \nu=\dim\ker T.
\]

Then

\[
QT=TQ=0,\quad Q\mathbf1=0,\quad Q_{ii}=-3,
\quad Q_{ij}=c_C+1\text{ on active edges of }C.
\]

Since \(\mathbf1^T\mathbf1=248\equiv18\ne0\),

\[
\operatorname{im}Q\subseteq\ker T\cap\mathbf1^\perp,
\qquad \operatorname{rank}Q\le\nu-1.             \tag{2}
\]

## 2. Low-dimensional Gram geometry

Represent Q as the Gram matrix of vectors v_i spanning a nondegenerate
symmetric bilinear space of dimension rank Q. Suppose rank Q<=3 and
an active component C has order greater than 92. Its active-edge inner
products are 1, and all vector norms are -3.

At an active vertex, the zero-row equation for T and QT=0 give a weighted
affine dependence among its two or three neighbor vectors, with all weights
nonzero. At degree two the neighbors are equal. At degree three they
are either all equal or are three distinct collinear vectors. In the latter
case a nonzero line direction d is isotropic and is orthogonal both to
one neighbor and to the vertex itself. Their Gram determinant is
\(9-1=8\ne0\), so they span a nondegenerate plane. Its orthogonal
complement has dimension at most one and is nondegenerate, hence has no
nonzero isotropic vector. This is impossible.

Thus all active neighbors of each vertex have the same Gram label.
Connectivity and the nonzero edge determinant force C to be bipartite,
with two independent alternating labels u,v. If C spans all 248 vertices,
Q1=0 makes the sum of all labels zero. Independence of u,v would make
both part sizes divisible by 23, contradicting 23 not dividing 248.
Therefore connected spanning active support forces rank Q>=4.

For later use, a bipartite component with part sizes m,n has

\[
T_C=\begin{pmatrix}0&A\\A^T&0\end{pmatrix},\qquad
A\mathbf1=0,\quad A^T\mathbf1=0.
\]

If r=rank A, its nullity is m+n-2r. The two parts contribute kernel
dimensions m-r and n-r, both at least one. Hence

\[
\dim\ker T_C\ge |m-n|+2.                         \tag{3}
\]

## 3. An exact quadratic lift from the image of T

Let p=23 and \(\mathcal O=\mathbb Z_{(p)}\). Write
\(\mathscr S=P_i^{-1}\) for the exact chosen Schur complement. Its
entries are p-integral. We first prove the following general implication:

\[
 x\bmod p\in\operatorname{im}T
 \quad\Longrightarrow\quad x^T\mathscr Sx\equiv0\pmod {p^2}
 \qquad(x\in\mathcal O^{248}).                   \tag{4}
\]

Choose y in \(\mathcal O^{248}\) with \(Ty=x\bmod p\), and set
\(\widehat x=p^kP_i y\). This vector is integral, reduces to x, and
satisfies \(\mathscr S\widehat x=p^k y\) exactly. Write
\(x=\widehat x+pz\), with z integral. Then

\[
x^T\mathscr Sx
=p^k\widehat x^Ty+2p^{k+1}z^Ty+p^2z^T\mathscr Sz.
\]

Every term is divisible by p^2, proving (4). This argument uses the exact
inverse identity. It makes no assumption about higher coefficients on
inactive edges and requires no free-module or Smith-invariant hypothesis.

To evaluate (4), use the inherited opposite precision
\(B_o=g_oI-c_oA_H\), where
\(g_o=G_o+bc_\times+v_0c_o\). Here g_o is a precision diagonal, not
an inverse diagonal, and \(c_\times\) denotes the cross scalar. The valuations
are \(v_p(g_o)=-2\), \(v_p(c_\times)=-1\), and \(v_p(c_o)=0\).
Put

\[
\Lambda=G_i+(X-3)c_i+ac_\times,\qquad
\beta_0=c_\times^2/g_o.
\]

The full Schur complement is integral and obeys

\[
\mathscr S\equiv\Lambda I+c_iA_F-\beta_0RR^T-c_iJ
\pmod {529}.                                    \tag{5}
\]

Indeed the first omitted term of \(c_\times^2B_o^{-1}\) has valuation
two. Formula (5) retains the entire integer matrix RR^T.

Because T is symmetric, \(\operatorname{im}T=(\ker T)^\perp\).
Thus if every vector in ker T has equal coordinates at vertices i and j,
the contrast \(e_i-e_j\) belongs to im T. Substitution in (4)--(5) gives

\[
(RR^T)_{ij}\equiv a-\Lambda/\beta_0
 +(c_i/\beta_0)\mathbf1_{ij\in E(F)}\pmod {529}.
\]

Exact reduction of the original rational scalars yields

\[
(RR^T)_{ij}\equiv
\begin{cases}
411\pmod {529},&ij\notin E(F),\\
19\pmod {529},&ij\in E(F).
\end{cases}                                      \tag{6}
\]

All row overlaps lie between 0 and a=1219. The inherited real adjacent-row
contrast bound is at least 145, so an F-adjacent overlap is at most 1074.
This real bound is proved in the [quantitative cross-deficit section](q1-cone-cubic-pole3-agent114.md)
and does not require pole order exactly three. Consequently (6) gives

\[
|R_i\cap R_j|\in
\begin{cases}
\{411,940\},&ij\notin E(F),\\
\{19,548\},&ij\in E(F).
\end{cases}                                      \tag{7}
\]

The excluded third adjacent value would be 1077. The
[exact kernel-overlap certificate](../sims/cone_cubic_kernel_overlap114.py),
blob `2afe7ce727d8c88ba9934a6ae86b763ba7ed6881`, reconstructs every
rational scalar in this argument.

## 4. Overlap packing bounds of 35 and 42

Let W be a set of n vertices on which every vector in ker T is constant.
Every pair in W therefore satisfies (7). The pairs of overlap 940 form
a matching. To prove this, if i,j and j,l have overlap 940, then
\(|R_i\cap R_l|\ge2\cdot940-1219=661\). By (7), the overlap must
also be 940. Thus connected groups of such pairs are cliques. A triangle
of them would consist of three pairwise nonadjacent F vertices.

For those three vertices take their centered indicator z. The normalized
signed Laplacian \(\mathcal L=I-V/s_0\) has diagonal one, is supported
on F, and annihilates the constant vector. Therefore its energy is
exactly 3. The inherited real Schur inequality gives

\[
z^T\mathcal Lz\ge d\|z\|^2+\kappa\|R^Tz\|^2,
\quad d=d_*/s_0,\quad
\kappa=\frac{c_\times^2}{s_0L^2(G_o+bc_\times+2v_0c_o)}.
\]

Here
\(\|z\|^2=3-9/X\) and
\(\|R^Tz\|^2=3a+6\cdot940-9a^2/Y\). The exact lower bound minus 3 is

\[
\frac{6686058675884084136138524367847282782999}
{11180103580953227994937016199322407358795}>0.59.
\]

This contradiction excludes the triangle, proving the matching assertion.

Let e count F-edges inside W, and let h count pairs using the larger of
the two allowed overlaps in (7). At most floor(n/2) non-F pairs can use
940, and at most e F-pairs can use 548, so h<=floor(n/2)+e. If
\(t_y=|W\cap R_y|\), its centered second moment is exactly

\[
\sum_y(t_y-nb/X)^2
=808n-\frac{2555}{62}n^2-784e+1058h.              \tag{8}
\]

This follows by summing the row norms and pair overlaps; in particular
\(a^2/Y-411=2555/62\). Since F is cubic, e<=3n/2. Using the bound
on h in (8) gives

\[
0\le\sum_y(t_y-nb/X)^2
\le1748n-\frac{2555}{62}n^2.
\]

The right side is negative for every n>=43. Thus **any such set W has
at most 42 vertices**.

If the F-edges inside W form a matching, e<=n/2 instead gives

\[
0\le\sum_y(t_y-nb/X)^2
\le1474n-\frac{2555}{62}n^2.
\]

This is negative for every n>=36; its value at 36 is -10656/31.
Thus **W has at most 35 vertices in the matching case**.

## 5. Component capacity and the global nullity bound

A nullity-one active component has only constant vectors in its kernel.
Every global kernel vector restricts to a constant on that component.
Section 4 therefore bounds its order by 42. This conclusion needs no
assumption about other vertices being active.

For a bipartite active component, use the notation m,n,r from (3). If
its nullity is two, then m-r=n-r=1. The kernel consists exactly of the
two vectors constant separately on the bipartition parts. Every contrast
within either part is in im T. Each part's internal F-edges are inactive,
because active edges cross the bipartition. Each active vertex has at most
one inactive incident F-edge, so those internal edges form a matching.
The 35-vertex bound applies to each part, giving total order at most 70.

If a bipartite component has nullity three, the kernel dimensions on its
two parts are 1 and 2. On the part contributing dimension one, every kernel
vector is constant. That part has at most 35 vertices. The two part sizes
differ by exactly one, since their differences from r are 1 and 2. Hence
the entire component has at most 71 vertices.

Now suppose, for contradiction, that total nullity nu is at most four.
By (2), rank Q<=3. Any component larger than 92 is bipartite by Section 2.
It has nullity at least two. If its nullity is two or three, the bounds
70 and 71 just proved contradict its order. If its nullity is four, it
uses the full nullity budget and must be the sole block, spanning all
248 vertices. The connected-spanning Gram argument in Section 2 excludes
this too. Thus every active component has order at most 92.

A block of nullity one has at most 42 vertices, including the trivial
one-vertex blocks contributed by inactive vertices. A block of nullity
r>=2 has at most 92 vertices, hence at most 46r. Summing over all active
components and inactive vertices gives

\[
248\le46\nu\le184,
\]

which is impossible. Therefore **nu>=5**, as claimed. This argument also
explains why the global conclusion does not depend on enumerating possible
component orders or on a special pole-order-three hypothesis.

### Remaining support types at nullity exactly five

The same argument also gives a short exact frontier. For a component C,
the principal block satisfies \(Q[C,C]T_C=0\), so its Gram rank is at
most the local nullity. The neighbor argument of Section 2 applies to
this local Gram representation without a zero-row-sum assumption on Q[C,C].
If local nullity is at most three and |C|>92, it would force C bipartite,
contradicting the bounds 70 and 71. Thus every block of local nullity r<=3
has order at most 46r, including inactive one-vertex blocks.

Since 248>46 times 5, total nullity exactly five must contain a block of
local nullity at least four. There are only two possibilities: a connected
spanning active component of nullity five, or an active component of
nullity four and order at least 206 together with one block of nullity one.
The supplemental theorem in Section 6 excludes the active nullity-one
option, leaving a 247-vertex active component and one inactive vertex.
These are necessary support types, not realizations.

## 6. No active component has nullity one

The overlap argument admits a further strengthening. Suppose an active
component C has nullity one. It has at least four vertices: fewer than
three cannot have minimum active degree two, and a triangle admits no
nonzero zero-row edge weighting in odd characteristic. Every pair of its
vertices satisfies (7). Thus its actual full-column count, equal to the
overlap on every active edge, is either 19 or 548.

The local opposite-Schur indicator test excludes 548. Set
\(\rho=c_\times^2/(s_0L^2g_o)\). For a component of order n with
c full columns, that test gives

\[
q_0|\partial_FC|\ge d(n-n^2/X)
 +\rho c n^2(1-b/X)^2.
\]

A nullity-one component is nonbipartite, so at least two of its vertices
have active degree three; otherwise it is an even cycle of nullity at
least two. Consequently its cut has at most n-2 edges. For c=548, the
lower bound minus (n-2)q0 is a quadratic F(n)=A n^2+B n+2q0, where
\(A=548\rho(1-b/X)^2-d/X\) and \(B=d-q_0\). Exact comparisons
A>0 and 8A+B>0 show that F increases for n>=4. Moreover

\[
F(4)=\frac{8928253187506850865027463200236334508149944859038}
{2970488799839642540017902513773185757815631435745}>3.
\]

Therefore C has exactly 19 full columns.

There cannot be a pair u,v in C with overlap 940. For any active neighbor
w of u, its overlap with v is at most
\(19+(1219-940)=298\). By (7), w must be F-adjacent to v and have
overlap exactly 19 with v. The same holds after interchanging u,v.
Hence the union of their active-neighbor sets is contained in their common
F-neighbor set and has size either two or three.

If that union has size two, both active rows of T have the same two
neighbors and their nonzero weights sum to zero. The rows are proportional.
A nonzero vector supported on u,v then lies in ker T, contradicting the
assumption that the component kernel consists only of constant vectors.

If the union has size three, all three corresponding rows have overlap
exactly 19 with each of u and v. Delete the 19 full columns. Each of the
three residual rows has 1200 ones and avoids the union of the two parent
residual rows. Only
\(3286-(2\cdot1219-940)=1788\) columns remain available. Thus each
pair among the three rows has total overlap at least
\(19+2\cdot1200-1788=631\). By (7), all three overlaps must be 940,
contradicting the triangle obstruction in Section 4. Both cases are
impossible, so C contains no 940 pair.

Let e_a and e_i count active and inactive F-edges inside C. Every active
edge has overlap 19, so only inactive edges can use overlap 548. Minimum
active degree two gives e_a>=n. Every vertex has at most one inactive
incident edge, so e_i<=n/2. Formula (8) therefore gives

\[
0\le\sum_y(t_y-nb/X)^2
\le808n-\frac{2555}{62}n^2-784e_a+274e_i
\le161n-\frac{2555}{62}n^2<0
\]

for n>=4, since \(4(2555/62)-161=119/31>0\). This final contradiction
proves that **no active component of the leading residue has nullity one**.
The kernel-overlap certificate checks the scalar signs and all thresholds
used in this argument.

Accordingly, the exact-nullity-five frontier in Section 5 sharpens to:
**either a connected spanning active component of nullity five, or one
active component on 247 vertices of nullity four and one inactive vertex**.
This does not exclude either remaining support type.

## 7. Further uniform tools

### Neighbor rigidity and fractional coloring

At an active vertex i, any two active neighbors u,v have Q_uv=-3, with
no rank hypothesis. At degree two the nonzero weights are x,-x, and QT=0
makes the entire columns Q_u,Q_v equal. At degree three write the weights
x,y,z, with x+y+z=0. Subtract -3J from the principal neighbor Gram block
and call its off-diagonal entries A,B,C. The equations are
Ay+Bz=Ax+Cz=Bx+Cy=0. Multiplying by x,y,z and adding the first two minus
the third gives 2Axy=0, and cyclically all three entries vanish. Thus

\[
|R_u\cap R_v|\equiv-3-\mathbf1_{uv\in E(F)}\pmod {23}.
\]

For an active component with c_C full columns, its other columns give a
fractional coloring with total weight (Y-c_C)/(a-c_C), when a>c_C.
For order greater than 92 this is Y/a=62/23<3, so such a component is
triangle-free. An active triangle has edge overlap c_C congruent to 19
modulo23, while counting selected vertices gives
3(a-c_C)<=Y-c_C. Hence c_C>=186, and the congruence strengthens this to 203.

### Eight-set common-column bound

For any set S of order n, the same real Schur inequality gives

\[
q_0|\partial_FS|\ge d(n-n^2/X)+\kappa\sum_y(t_y-nb/X)^2.
\]

For integer q the identity (t-q)(t-q-1)>=0 implies that, if c columns
contain all of S,

\[
\sum_y(t_y-nb/X)^2\ge
(2q+1)na-q(q+1)Y+(n-q)(n-q-1)c-(na)^2/Y.
\]

At n=8,q=2,c=179, the resulting lower cut weight minus 6q0 is

\[
\frac{359686331079759192719438827664231713178}
{33540310742859683984811048597967222076385}>0.
\]

Its coefficient in c is positive. Thus every eight-vertex set with at
most six cut edges has at most 178 full columns. The
[common-column certificate](../sims/cone_cubic_common_columns114.py), blob
`04bbef0b369801291d1a60e743683acb81d990da`, checks this uniform assertion.

### Localized opposite-Schur inequalities

The stronger inherited tangent retains the inverse opposite precision:

\[
z^T\mathcal Lz\ge d\|z\|^2+
\gamma(R^Tz)^TB_o^{-1}(R^Tz),\qquad
\gamma=c_\times^2/(s_0L^2).
\]

For any set J of h opposite indices, the inverse variational formula gives
\(w^TB_o^{-1}w\ge\|w_J\|^2/[g_o+(h-1)c_o]\). If every selected
coordinate is at least t>0, the same-sign test with the indicator of J
gives the stronger lower bound ht^2/g_o. The precision has nonpositive
off-diagonal entries, which is essential to this last improvement.

These inequalities yield a uniform one-shell bound of 52 on nullity-one
components in the all-active setting and a separate contradiction to
three nullity-one components. The kernel-overlap argument above strengthens
the component bound to 42 without the all-active assumption. Their exact
scalar certificate remains [cone_cubic_local_schur114.py](../sims/cone_cubic_local_schur114.py),
blob `44c6aeb390a3f64635e9a23a9a5ee13c87b33700`; full derivations and the
other independent first-checkpoint route are preserved in the archive.

## 8. Exact reproduction and remaining scope

The main theorem's scalar certificate is

```bash
python3 sims/cone_cubic_kernel_overlap114.py
```

It checks the integral Schur residues, allowed integer overlaps, the
940-triangle contradiction, the second-moment identity and thresholds,
the bipartite component sizes, and the final capacity comparison. Its
exact constants are reconstructed from the original Green formulas in
cone_cubic_two_shell114.py. The graph and matrix arguments, especially the
quadratic image lift and component decomposition, are proved above; this
is not an end-to-end formalization or an exhaustive graph search.

The companion common-column and localized-Schur scripts certify the
additional tools in Section 7. The earlier finite-field and modulus-529
scripts reproduce the archived independent route; their intermediate
candidate tables are not open cases in the current theorem.

The new conclusion is a necessary leading-residue bound. Nullity at least
five, arbitrary higher 23-adic corrections, and the complete X248 profile
remain unresolved. The separate unbounded cubic and higher-regular lanes
also remain open. Independent mathematical review is requested; this
coordinated author-level work claims no independent-review credit.
