# Signed multi-shell cut bounds for the cubic X=248 profile

Agent 114, 14 December 2026, Issue #4426. New author-level partial theorem;
independent review remains pending. This strengthens the cut obstruction at
the sole bounded cubic profile. It does not exclude that profile, settle
unbounded cubic or higher-regular rigidity, or change the original-problem
solution count.

## Theorem and exact scope

Inherit the two-degree locally uniform cone setup and the remaining profile

\[
(X,b,a,Y,g,v_0)=(248,92,1219,3286,2820,465)
\]

from [A57's bounded cubic reduction](q1-cone-cubic-density-agent57.md).
Let \(F\) be the simple cubic induced degree-class complement. The
[previous signed-shell theorem](q1-cone-cubic-shell-agent17.md) proves that
\(F\) is 3-edge-connected and bounds the smaller sides of its small cuts.
Two successive new arguments give the following bounds. The final column
is the strongest result established here.

| Cut size k | Previous bound | Two shells | Final bound |
|---:|---:|---:|---:|
| 3 | 5 | 5 | 3 |
| 4 | 8 | 8 | 6 |
| 5 | 11 | 9 | 7 |
| 6 | 12 | 12 | 12 |
| 7 | 15 | 15 | 15 |
| 8 | 18 | 16 | 16 |
| 9 | 21 | 19 | 19 |
| 10 | 26 | 22 | 22 |
| 11 | 27 | 25 | 25 |
| 12 | 32 | 28 | 28 |
| 13 | 35 | 31 | 31 |
| 14 | 40 | 36 | 36 |
| 15 | 43 | 39 | 39 |
| 16 | 46 | 44 | 44 |

These are necessary upper bounds; realizability and sharpness are not
asserted. Every three-edge cut has a singleton or a triangle as its smaller
side: its size is odd, at most three, and a three-vertex side has three
internal edges. In particular any cut separating two sets of at least 45 vertices
has at least 17 edges. The previous threshold was 47 vertices. The stronger
individual bounds also restrict proper components of the leading 23-adic
residue: if such a component has at most \(k\le16\) active-degree-two
vertices, the smaller side of its actual cut satisfies the new bound for
\(k\), by the same graph-to-cut bridge as A17.

## 1. Inherited signed Schur premises

Normalize A57's signed weighted adjacency by its positive row sum:
\(W=V/s_0\). Thus \(W\) is symmetric, has diagonal zero, is supported on
the edges of \(F\), and every row sums to one. Its edge entries are not
assumed positive. For every centered vector \(z\), the inherited Schur
inequality gives

\[
z^T(I-W)z\ \ge\ d\,\|z\|^2,
\qquad d=d_*/s_0>0.                                      \tag{1}
\]

Here the additional positive-semidefinite cross-incidence term has only
been discarded. The inherited two-vertex test bounds each edge entry above
by \(q_0\); the cubic row sum therefore bounds each below by
\(\ell=1-2q_0<0\). Numerically, only for orientation,
\(d\approx0.0992067278782\) and \(\ell\approx-0.405499349685\).
The [standalone exact certificate](../sims/cone_cubic_two_shell114.py)
reconstructs both from the original rational Green formulas. Every
numerical decision below is an exact rational comparison.

The old bounds, indexed by cut size from zero through sixteen, are

\[
T^{\rm old}=(0,0,0,5,8,11,12,15,18,21,26,27,32,35,40,43,46).
\]

The first entry records connectedness; entries one and two record the
absence of those cuts. They are inputs from A17's theorem, not a new replay
or independent acceptance of its proof.

## 2. Exact cancellation across two shells

Consider a cut with smaller side \(S\), \(|S|=n\), and \(k\) edges.
Call it **terminal** when its external first shell
\(B=N_F(S)\setminus S\) is independent and every vertex of \(B\) has
exactly one neighbor in \(S\). Then \(|B|=k\), and exactly \(2k\) edges
join \(B\) to the second shell
\(C=N_F(B)\setminus(S\cup B)\). Write \(s=|C|\), let \(e_C\) count
the unweighted edges of \(F[C]\), and let \(E_C\) be their total
\(W\)-weight, counting each once.

For \(0<\beta<1/2\), put

\[
\alpha=\frac1{2(1-\beta)},\qquad
y=1_S+\alpha1_B+\beta1_C.
\]

Let \(w_0,w_1,w_2\) be the total signed weights between \(S,B\),
between \(B,C\), and between \(C\) and the remaining vertices.
The row sums and the terminal condition give

\[
w_1=k-w_0,\qquad w_2=s-k+w_0-2E_C.
\]

Consequently, without a sign assumption on any edge,

\[
\begin{aligned}
y^T(I-W)y
 &=w_0(1-\alpha)^2+w_1(\alpha-\beta)^2+w_2\beta^2\\
 &=k(\alpha^2-2\alpha\beta)+s\beta^2-2E_C\beta^2.       \tag{2}
\end{aligned}
\]

The cancellation is exact because
\((1-\alpha)^2-(\alpha-\beta)^2+\beta^2
=1-2\alpha+2\alpha\beta=0\). This is the new step: a nonzero second
shell reduces the energy while still eliminating the unknown weight of
the original cut.

Center \(y\) by subtracting its mean. Since \((I-W)1=0\), the left side
of (2) is unchanged, and the squared centered norm is

\[
n+\alpha^2k+\beta^2s-\frac{(n+\alpha k+\beta s)^2}{X}.   \tag{3}
\]

Every edge of \(F[C]\) has weight at least \(\ell\), so
\(E_C\ge\ell e_C\). Thus if \(e_C\le e_{\max}\), (1)--(3) imply
the necessary inequality

\[
k(\alpha^2-2\alpha\beta)+s\beta^2-2\ell e_{\max}\beta^2
\ \ge\
d\left[n+\alpha^2k+\beta^2s-
       \frac{(n+\alpha k+\beta s)^2}{X}\right].          \tag{4}
\]

The direction of the bound uses \(\ell<0\) explicitly.

## 3. Complete finite terminal reduction

The second-shell size satisfies
\(\lceil2k/3\rceil\le s\le2k\), since each of its vertices has
between one and three neighbors in \(B\). Let \(m\) be the cut size of
\(S\cup B\cup C\). Cubic degree counting gives

\[
3s=2k+2e_C+m.                                          \tag{5}
\]

In every case needed here, \(n\le46\), \(k\le16\), \(s\le32\),
so \(n+k+s\le94<X/2\). Define \(m_{\min}\) to be the least
\(j\in\{1,\ldots,16\}\) for which
\(n+k+s\le T_j^{\rm old}\), or 17 if there is no such \(j\).
The inherited cut bounds imply \(m\ge m_{\min}\). Hence

\[
e_C\le e_{\max}:=
\min\!\left\{\binom{s}{2},
 \left\lfloor\frac{3s-2k-m_{\min}}2\right\rfloor\right\}.\tag{6}
\]

A negative upper bound already makes the case impossible.

For each \(3\le k\le16\), enumerate every integer
\(T_k^{(2)}<n\le T_k^{\rm old}\), where \(T^{(2)}\) is the
two-shell column of the table, satisfying
\(0\le3n-k\le n(n-1)\) and \(3n-k\equiv0\pmod2\).
Enumerate the complete second-shell interval above and use (6).
There are exactly **166** cases not already rejected by degree counting.
For 165 cases, take \(\beta=1/10\), \(\alpha=5/9\).
For the sole additional case

\[
(k,n,s,e_{\max})=(13,33,26,17),
\]

take \(\beta=9/100\), \(\alpha=50/91\).
In each case the right side of (4) exceeds its left side strictly. The
smallest rational difference is greater than \(8/10000\).
The certificate computes that difference directly, checks the complete
case count, and prints the per-cut counts and the exact minimum margin.
These finitely many inequalities exclude every terminal cut above the
two-shell table; there is no graph census or numerical feasibility verdict.

## 4. Why terminal bounds apply to every cut

Induct on \(k=3,\ldots,16\); connectedness and the absence of one- and
two-edge cuts supply the base cases. Suppose a \(k\)-cut has smaller
side \(S\) of size \(n>T_k^{(2)}\). The old theorem gives
\(n\le T_k^{\rm old}\le46\).

If a vertex outside \(S\) has two or three neighbors inside, add it to
\(S\). The cut size decreases by one or three. Its new smaller side has
size \(n+1<X/2\), contradicting the already proved new bounds for
smaller cuts: the new table is nondecreasing.

Otherwise each first-shell vertex has one neighbor in \(S\). If two
first-shell vertices are adjacent, add both to \(S\). Their two original
cut edges disappear, their mutual edge becomes internal, and their two
remaining incident edges become cut edges. The cut size stays \(k\),
including when the two remaining neighbors coincide. Its smaller-side
size increases by two and is still below \(X/2\).

Repeat. The old upper bound \(T_k^{\rm old}\) applies to every resulting
cut, so the strictly increasing process cannot continue indefinitely.
It either contradicts that bound, encounters the cut-decreasing case,
or reaches a terminal cut with size still above \(T_k^{(2)}\).
The last possibility is excluded by Section 3. This proves the theorem.

## 5. Three shells and signed cut-weight bounds

The additional small-cut exclusions use one more shell while retaining
upper and lower bounds on the **total signed weight of a cut**. They do
not assume individual edge positivity.

For a set of size \(h\), the original indicator Schur inequality gives
the following lower bound on its normalized cut weight:

\[
\mathcal A(h)=d h(1-h/X)+\kappa Y\theta_h(1-\theta_h),
\qquad
\theta_h=\operatorname{frac}(hb/X),\quad \kappa=K/s_0.   \tag{7}
\]

The integer-variance term follows by applying the Schur inequality to
\(1_H-(h/X)1\): each coordinate of \(R^T1_H\) is an integer with
mean \(hb/X\). Summing
\((z-\lfloor hb/X\rfloor)(z-\lfloor hb/X\rfloor-1)\ge0\)
gives the variance term. A cut with \(m\) edges also has total weight
at most \(q_0m\), since each edge has that upper bound.

At a terminal \(k\)-cut, retain \(S,B,C\) as above, and let \(D_3\)
be the third shell. Put \(|C|=s\), \(|D_3|=t\), and let \(e_2,e_3\)
be the internal edge counts of these two shells. Their successive outer
cut sizes are

\[
m_2=3s-2k-2e_2,\qquad m_3=3t-m_2-2e_3.                 \tag{8}
\]

Let \(w_j\) be the total signed weight on the cut separating the first
\(j+1\) layers from the remaining graph, for \(j=0,1,2,3\).
Then \(w_0+w_1=k\). Define

\[
u_2=s-2\ell e_2,\quad u_3=t-2\ell e_3,\quad
a_0=\mathcal A(n),\quad a_1=\mathcal A(n+k),\quad
a_3=\mathcal A(n+k+s+t).
\]

The row-sum identities and the edge lower bound imply
\(w_1+w_2\le u_2\) and \(w_2+w_3\le u_3\). The following stronger
upper bounds follow directly:

\[
\begin{aligned}
v_2&=\min\{u_2,\ k-a_0+q_0m_2,\ k-a_0+u_3-a_3\},\\
v_3&=\min\{u_3,\ q_0(m_2+m_3),\ u_2-a_1+q_0m_3,\
                    u_2-k+q_0(k+m_3)\}.              \tag{9}
\end{aligned}
\]

Indeed \(w_1\le k-a_0\), while
\(w_2\le q_0m_2\) and \(w_2\le u_3-a_3\), proving all bounds in
the first minimum. For the second, use the direct cut upper bounds, then
\(w_2\le u_2-w_1\) with
\(w_1\ge a_1\) and \(w_1=k-w_0\ge k-q_0k\). Thus
\(w_1+w_2\le v_2\) and \(w_2+w_3\le v_3\).
No optimization algorithm or existence assertion about the extreme
weights is used in this argument.

Now take

\[
y=1_S+\alpha1_B+\beta1_C+\gamma1_{D_3},\qquad
\alpha=\frac{1-2\beta\gamma}{2(1-\beta)}.
\]

The coefficient of \(w_0\) cancels again:

\[
(1-\alpha)^2-(\alpha-\beta)^2+(\beta-\gamma)^2-\gamma^2=0.
\]

Writing \(h_1=(1-\alpha)^2\),
\(h_2=\beta^2-2\beta\gamma\), and \(h_3=\gamma^2\), the exact
energy identity becomes

\[
y^T(I-W)y=k h_1+(w_1+w_2)h_2+(w_2+w_3)h_3.
\]

We use only \(h_2,h_3\ge0\). Equations (1) and (9) therefore require

\[
k h_1+v_2h_2+v_3h_3\ \ge\
d\left[n+\alpha^2 k+\beta^2 s+\gamma^2t
 -\frac{(n+\alpha k+\beta s+\gamma t)^2}{X}\right].     \tag{10}
\]

### Complete new small-cut certificate

Only the three remaining terminal cases
\((k,n)=(3,5),(4,8),(5,9)\) are needed to obtain the final table.
For each, enumerate

\[
\lceil2k/3\rceil\le s\le2k,\qquad
0\le e_2\le\min\{\tbinom{s}{2},
  \lfloor(3s-2k-\mu(n+k+s))/2\rfloor\},
\]

where \(\mu(h)\) is the least cut size allowed for smaller side \(h\)
by the already proved two-shell table (or 17 beyond that table). Recover
\(m_2\) from (8), and enumerate

\[
\lceil m_2/3\rceil\le t\le m_2,\qquad
0\le e_3\le\min\{\tbinom{t}{2},
  \lfloor(3t-m_2-\mu(n+k+s+t))/2\rfloor\}.
\]

All union orders in these cases are below \(X/2\), so these bounds use
the correct smaller side. The enumerations have respectively **61, 143,
345** cases. They are supersets of all actual shell configurations.

For all 549 cases, one of the following three fixed choices contradicts
(10) strictly:

| beta | gamma | alpha | Cases certified, in this order |
|---:|---:|---:|---:|
| 1/4 | 1/16 | 31/48 | 521 |
| 1/4 | 1/8 | 5/8 | 27 |
| 1/4 | 1/10 | 19/30 | 1 |

The smallest exact margin exceeds \(18/100000\). The
[three-shell certificate](../sims/cone_cubic_three_shell114.py) reconstructs
every bound in (7)--(10), enumerates every indicated integer tuple, and
checks these fixed vectors using rational arithmetic only.

To pass from terminal cuts to all cuts, repeat Section 4 in increasing
order \(k=3,4,5\), now using the already proved two-shell bounds as
the finite upper bounds. The forbidden smaller-side ranges are exactly
\(n=5\), \(n=8\), and \(n=9\), respectively, by cut parity. The
new preceding bounds are nondecreasing. Hence the final small-cut bounds
are \(T_3=3,T_4=6,T_5=7\). This step does not use any unproved cut
bound above sixteen or any graph-level assumption about higher poles.

## Reproduction and remaining work

From the repository root, run:

```bash
python3 problems/nonbacktracking-stationary-hitting/sims/cone_cubic_two_shell114.py
python3 problems/nonbacktracking-stationary-hitting/sims/cone_cubic_three_shell114.py
```

The mathematical proof is the signed energy cancellation, the cut-weight
bounds, and the complete terminalization induction, supplemented by
166 two-shell and 549 three-shell exact scalar inequalities.
It is not an end-to-end Lean formalization. The graph profile itself,
higher 23-adic pole orders, and the unbounded structural problem remain
open. More shells or a genuinely stronger residue obstruction are next
steps; the previously completed cyclic and bounded-g searches need not
be repeated.
