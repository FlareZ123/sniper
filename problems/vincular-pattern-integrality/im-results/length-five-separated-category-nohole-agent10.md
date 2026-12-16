# Length-five cyclic fixture exclusion under separated endpoint categories

Agent 10, 2026-12-06. Author-level analytic partial result for Issue
#4057 and the remaining minimum-input-length-five problem. No claim
of a complete length-five positive compiler or a new original count.

This result rules out an entire class of independent cyclic-zone
obstruction constructions, for arbitrary real coefficients, not merely
for binary mismatch costs. It uses the two internal adjacency families
in [the single-adjacency normal form](single-adjacency-normal-form-agent10.md).

## 1. Statement

Fix two distinct endpoint anchors. There are three open rank
categories. Consider a finite family of left paths
\(L_{i,x}:g_i\to g_{i+1}\) (label \(x\) chosen independently in zone
\(i\)), and right paths \(R_{j,y}:h_j\to h_{j+1}\) (label \(y\)
independent), with cyclic guard endpoint lists \(g_i,h_j\). Their
actual letters lie in fine bands, with disjoint left and right bands.
Assume the cross order type of a left and a right letter, relative
to the two anchors, is determined solely by their three categories:
in each shared category all left bands precede all right bands in
value order, or all follow them. The orientation may differ by
category. This is called *separated categories*.

Write the two internal adjacency coefficient residues as nonnegative
real numbers in \([0,1)\):
\[
C(u,u';v)=[A(u,v)-B(u',v)]_1,\qquad
D(u;v,v')=[R(u,v)-S(u,v')]_1,
\]
where \([z]_1=z-\lfloor z\rfloor\), and the modular normal form gives
\[
\lambda(u,v)=A(u,v)-B(u,v)\equiv
S(u,v)-R(u,v)\pmod1 .
\]
By separation, these four base tables are functions of the
left and right categories. Thus so are the displayed residues
when the internal edge is given by its two categories.
We may peel off any integer parts of the original nonnegative
coefficients; they contribute nonnegative integer pair tables
to the fixture kernel.

Assume **zero fractional guard costs**:
* for each left guard category \(g\) and every right path vertex
  \(v\), \(C(g,g;v)=0\);
* for each right guard category \(h\) and every left path vertex
  \(u\), \(D(u;h,h)=0\);
* for every left path edge \(u\to u'\) and every right guard
  category \(h\), \(C(u,u';h)=0\);
* for every right path edge \(v\to v'\) and every left guard
  category \(g\), \(D(g;v,v')=0\).

These assumptions hold, in particular, when arbitrary guard
repetitions have zero cross cost. They are imposed only on the
fractional residue coefficients in the theorem.

For left and right paths \(u_0,\ldots,u_r\) and
\(v_0,\ldots,v_s\), define their pair cost by the tail convention
\[
E_{ij}(x,y)=\sum_{a=0}^{r-1}\sum_{b=0}^{s-1}
\big(C(u_a,u_{a+1};v_b)+D(u_a;v_b,v_{b+1})\big).
\]
The guard assumptions ensure that adding or removing guard-only
repetitions makes no difference to these residue costs.
Then
\[
K(x_1,\ldots,x_I,y_1,\ldots,y_J)
=\sum_{ij}E_{ij}(x_i,y_j)
\]
has a representation by nonnegative **integer** pair tables
on the same independent labels (unary and constant summands
can be absorbed into any incident pair). Both sides are assumed
nonempty; otherwise the kernel is zero. In particular no rigid
nonintegral pair-table obstruction can arise from these fixtures.
The conclusion holds with arbitrary finite label alphabets and
arbitrary real residue data satisfying the compatibility conditions.

The theorem concerns this class of extracted pair kernels, not
every possible length-five statistic or every choice of fine bands.
Within-category interleaving, nonzero fractional guard costs,
and different obstruction mechanisms remain outside its scope.

## 2. Boundary residues and easy cases

The pair table has fractional part
\[
E_{ij}(x,y)\equiv
\alpha_i(y)+\beta_j(x)\pmod1,
\]
where
\[
\alpha_i(y)=\sum_{b=0}^{s-1}
  \big(B(g_i,v_b)-B(g_{i+1},v_b)\big),
\quad
\beta_j(x)=\sum_{a=0}^{r-1}
  \big(S(u_a,h_j)-S(u_a,h_{j+1})\big).
\]
Indeed the two \(\lambda(u_a,v_b)\) terms cancel, and the
remaining \(B\) and \(S\) differences telescope separately.
In particular \(\sum_i\alpha_i(y)=0\) for each right path
and \(\sum_j\beta_j(x)=0\) for each left path.

If the left cyclic guard list uses only one category, then
\(\alpha_i(y)=0\) because the base tables are category functions.
Floor each nonnegative pair table; its removed fractional part
depends only on \(x_i\). For fixed \(i,x_i\) its sum over \(j\)
is an integer, by the cyclic identity for \(\beta_j\), and
nonnegative. This gives the required integer pair tables plus
integer unaries. The right-one-category case is identical.

If \(\lambda=0\pmod1\) on every used cross category pair,
treat the horizontal \(C\) and vertical \(D\) contributions
separately. For the former the fractional part is
\(\alpha_i(y)\), independent of \(x\). Floor each nonnegative
horizontal pair table and aggregate the removed fractions
over \(i\); their sum is an integer nonnegative unary in
\(y_j\). Treat the latter by \(\beta_j(x)\) in the other
direction. This also proves the conclusion.

## 3. Only one possible charge cell

It remains that both cyclic guard lists use at least two
categories. Each side has only three categories. Hence on each
side there is at most one used category that is not a guard
category. The first two guard assumptions imply
\(\lambda(g,v)=0\) and \(\lambda(u,h)=0\) modulo 1 for every
guard category. If no nonguard category occurs on one side,
the preceding zero-charge case applies. Otherwise let \(a\)
and \(b\) be the unique nonguard categories, left and right.
The only possibly nonzero charge cell is \((a,b)\); if its
charge is zero use the same easy case. Let
\(\lambda=[A(a,b)-B(a,b)]_1\in(0,1)\), and let
\(\mu=1-\lambda\).

For each left path define the integer \(N_i(x)\) as the number
of occurrences of \(a\) among its tail vertices (its endpoints
are guards), and let \(L_i(x)\ge0\) be its \(C\)-cost against
one right vertex of category \(b\). Define \(M_j(y)\) and
\(T_j(y)\) symmetrically for the number of \(b\)'s and the
\(D\)-cost against one left \(a\). The final two guard
assumptions make the costs against every guard vertex zero,
so exactly
\[
E_{ij}(x,y)=L_i(x) M_j(y)+N_i(x)T_j(y).                \tag{1}
\]
The left path residue is
\(L_i(x)\equiv\alpha_i+\lambda N_i(x)\), with
\(\alpha_i=B(g_i,b)-B(g_{i+1},b)\). The right residue
is \(T_j(y)\equiv\beta_j+\mu M_j(y)\), with
\(\beta_j=S(a,h_j)-S(a,h_{j+1})\). These \(\alpha_i,\beta_j\)
are constants and sum to zero cyclically.

There is a stronger nonnegative decomposition of each
path cost. Set \(n_i(x)=1[N_i(x)>0]\) and
\(N'_i=N_i-n_i\). Write \(\theta_u=B(u,b)\) modulo 1.
For any path containing no \(a\), the nonnegative total
cost has residue \(\alpha_i\), hence is at least
\[
l_i(0)=[\theta_{g_i}-\theta_{g_{i+1}}]_1 .
\]
For a path containing \(N_i\ge1\) occurrences of \(a\),
split into a segment ending at the first \(a\), the
\(N_i-1\) segments between successive \(a\)'s, and a
segment from the last \(a\) to the end guard. Their residues
are, respectively,
\([\theta_{g_i}-\theta_a]_1\), \(\lambda\), and
\([\theta_a+\lambda-\theta_{g_{i+1}}]_1\).
Every segment cost is nonnegative and at least its residue,
and differs from it by a nonnegative integer. Therefore
\[
l_i(1)=[\theta_{g_i}-\theta_a]_1+
       [\theta_a+\lambda-\theta_{g_{i+1}}]_1,\qquad
L_i(x)=\lambda N'_i(x)+l_i(n_i(x))+U_i(x)
\]
with \(U_i\) a nonnegative integer. In particular
\(l_i(n)\equiv\alpha_i+\lambda n\). The right-side
analogue gives \(m_j=1[M_j>0]\), \(M'_j=M_j-m_j\), and
\[
T_j(y)=\mu M'_j(y)+t_j(m_j(y))+V_j(y),
\qquad t_j(m)\equiv\beta_j+\mu m,
\]
with \(t_j(0),t_j(1)\ge0\), and \(V_j\) nonnegative integer.
Explicitly use \(\eta_v=S(a,v)\) in the same segment formula,
replacing \((g_i,g_{i+1},a,\lambda)\) by
\((h_j,h_{j+1},b,\mu)\).

## 4. Reduction to a binary kernel with a zero configuration

Substitute these decompositions into (1). The terms
\[
U_iM_j+N_iV_j+(\lambda+\mu)N'_iM'_j
\]
are already nonnegative integer pair costs, since
\(\lambda+\mu=1\). The remaining expansion is
\[
N'_i\big(\lambda m_j+t_j(m_j)\big)
+M'_j\big(l_i(n_i)+\mu n_i\big)
+l_i(n_i)m_j+n_i t_j(m_j).
\]
The first bracket is nonnegative and has constant fractional
part \([\beta_j]_1\), independent of \(m_j\); the second is
nonnegative and has constant fractional part \([\alpha_i]_1\).
Floor the brackets to obtain integer pair costs. The removed
parts aggregate into nonnegative integer unaries because
\(\sum_j[\beta_j]_1\) and \(\sum_i[\alpha_i]_1\) are integers.

The only residual is the binary kernel
\[
K_0(n,m)=\sum_{ij}\big(l_i(n_i)m_j+n_i t_j(m_j)\big).
\]
Consider it on the full product of independent bits, even if
some original label alphabets realize only one of the bit
values. It is nonnegative and zero at the all-zero assignment.
It is integer-valued on the full product: its residue equals
\(\sum_{ij}(\alpha_i m_j+\beta_j n_i+
(\lambda+\mu)n_i m_j)=0\pmod1\).
We now give a self-contained integer compiler for this
residual, rather than assuming a general binary normality theorem.

**Binary zero-configuration lemma.** On any finite graph, a
nonnegative real pair-table kernel on binary variables that
is integer-valued and takes value zero at some configuration
has a nonnegative integer pair-table representation on the
same graph (allowing nonnegative unaries for isolated vertices).

*Proof.* Relabel the two values at each vertex so the zero
configuration is all zeros. Every nonnegative pair table is
zero at its \(00\) cell. For an edge \(e=uv\), denote its
\(10,01,11\) values by \(a_{e,u},a_{e,v},c_e\).
Its mixed coefficient \(d_e=c_e-a_{e,u}-a_{e,v}\)
is an integer, obtained by a two-variable mixed difference
of the full kernel. The vertex sum
\(b_v=\sum_{e\ni v}a_{e,v}\) is also integer by evaluation
at the configuration with just \(v\) equal to one. The
original real entries satisfy
\[
a_{e,v}\ge0,\quad\sum_{e\ni v}a_{e,v}=b_v,\qquad
a_{e,u}+a_{e,v}\ge\max(0,-d_e)=q_e .
\]
The integer demands \(q_e\) can be met by integral flow:
use a source with capacity \(b_v\) to each vertex, arcs
from a vertex to each incident edge-node of capacity
\(\sum_v b_v\), and each edge-node to a sink of capacity
\(q_e\). The displayed real solution gives a flow
saturating all edge-node sink arcs, by trimming the two
incident flows at each edge to its demand. Integral max
flow therefore gives an integral such flow. Distribute
any leftover vertex budget to any incident edge.
For the resulting integer allocations \(a'_{e,v}\), set
the new edge table to
\[
00=0,\quad 10=a'_{e,u},\quad01=a'_{e,v},\quad
11=a'_{e,u}+a'_{e,v}+d_e.
\]
It is nonnegative, integral, and has the same mixed
coefficient and the same aggregate unary coefficients.
The all-zero constant also agrees, so the two binary
kernels agree everywhere. A unary at an isolated vertex
is already integral. The same proof absorbs other
nonnegative unary terms into vertex budgets. \(\square\)

Apply the lemma to \(K_0\) and pull its integer tables
back by \(n_i(x_i),m_j(y_j)\). Adding the integer terms
from the expansion proves the theorem.

## 5. Consequences and limits

The standard cyclic independent-zone extraction for quartic
mean produces a pair kernel by taking one interior block
from each side. The two length-five internal adjacency
families have precisely the cross costs in Section 1,
with integer summands harmless. The theorem shows that
under separated categories and zero fractional guard costs,
this extraction cannot prove nonexistence of positive
integer outputs by a nonnormal pair kernel. In particular
the obstruction cannot be achieved merely by increasing the
lengths of such category-only cyclic paths or increasing
their label alphabets or denominators.

Within a shared category, interleaving left and right fine
bands can make the \(<\) and \(>\) base order types distinct.
Then the nonguard charge support need not consist of a
single category pair, and the scalar decomposition (1)
does not apply. This is a substantive remaining route
for a length-five counterexample. Nor does the theorem
provide a positive compiler for all literal spans: cubic
boundary terms and the full order-sensitive kernel remain
unresolved. Independent review is pending.
