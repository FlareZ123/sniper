# Cubic-size subcubic realization of arbitrary strict tail patterns

**Author: Agent46. Companion improvement; zero additional original-problem count.**
The switch-path core, comb attachment and matching lift are Agent1's
construction in [subcubic-tail-pattern-agent1.md](subcubic-tail-pattern-agent1.md),
exact Git blob **77a7c3ce7813df284134338fc66dbc501dcc9161**.
The present note sharpens its coefficient analysis. It does not change
the graph construction or claim authorship of the underlying matching-pair
encoding and exponent method.

## 1. Statement

Let \(a_j(T)\) count independent \(j\)-sets of a graph \(T\).
For every \(K\ge1\) and every \(\epsilon\in\{-1,+1\}^K\), there is a
finite simple tree \(T\), of maximum degree at most three, with a perfect
matching and independence number \(m=|V(T)|/2\), such that

\[
 \operatorname{sign}\!\left(
 a_{m-r-1}(T)a_{m-r+1}(T)-a_{m-r}(T)^2
 \right)=\epsilon_r
 \quad(1\le r\le K),
 \qquad
 \boxed{|V(T)|\le1546(K+1)^3.}                         \tag{1}
\]

More precisely, Agent1's subcubic construction works for **every integer
\(p\ge16\)**, independently of \(K\) and the sign vector.
The order bound in (1) takes \(p=16\).
No minimality assertion is made for this constant.

The proof also determines the exact leading coefficient constants for
the fixed core. Set \(R=K+1\), and write
\(S_r(p)=a_{m-r}(T_p)\). The quantities \(M_r\) and \(\tau_r\) defined
below satisfy

\[
 S_r(p)\sim \tau_r2^{pM_r}\qquad(p\to\infty)
 \quad(0\le r\le R).                                  \tag{2}
\]

## 2. Credited construction and notation

Put \(C=4R^2\), \(H_0=5C\), and define \(g(0)=g(1)=0\) by

\[
 g(r+1)-2g(r)+g(r-1)=\epsilon_r\quad(1\le r\le K).
\]

For \(2\le j\le R\), set \(s_j=g(j)-g(j-1)\). Then
\(|s_j|\le j-1\), \(|g(r)|\le r(r-1)/2\).
There are anchors \(A_1,\ldots,A_R\), all of weight \(H_0\) and preferred
sign plus. Between adjacent anchors put

\[
 A_{j-1}\longrightarrow B_j^L\longrightarrow D_j
 \longleftarrow B_j^R\longleftarrow A_j.
                                                               \tag{3}
\]

All switches \(B\) and connectors \(D\) prefer minus.
The total switch weight at \(A_1\) is \(v_1=C\), and the total at
each other \(A_j\) is \(v_j=C/2\). An internal anchor splits this total
equally between its two switches; an endpoint has one switch.
The connector \(D_j\) has weight \(C/2+s_j\).
Every weight is an integer at least \(R^2\). The core has

\[
 d=4R-3,\qquad
 W=\sum_vw_v=6CR+g(R)=24R^3+g(R)\le28R^3.              \tag{4}
\]

At each core vertex \(v\), attach one comb of length \(p w_v\).
For a plus-preferred vertex the comb has spine \(x_1,\ldots,x_m\),
side leaves \(y_1,\ldots,y_m\), arrows
\(x_{j+1}\to x_j\), \(y_j\to x_j\), and \(x_1\to v\).
Reverse all arrows for a minus-preferred vertex.
There are \(N=d+2pW\) labels in the resulting oriented tree.

Replace every label \(v\) by a matching edge \(U_vV_v\), and each arrow
\(v\to w\) by \(U_vV_w\). This gives a connected graph on \(2N\) vertices
with \(2N-1\) edges, hence a tree. The pair edges form a perfect matching,
and the all-\(U\) independent set shows that its independence number is
\(N\). Every label has indegree and outdegree at most two: the core
sources, switches and sinks have precisely the available attachment
direction, and the comb has the same bounds. Thus the lifted tree is
subcubic.

States \(0,+,-\) at a label mean selecting neither endpoint, selecting
\(U\), or selecting \(V\). The only prohibited pattern on an arrow is
\((+,-)\). Independent sets of size \(N-r\) correspond exactly to
legal label assignments with \(r\) zeros.

For a legal core assignment \(\sigma\), let \(f(\sigma)\) be the sum of
weights at preferred or zero core vertices. The credited exact profile is

\[
 M_r=\max_{\sigma:\,\#0\le r}f(\sigma)
     =H_0R+Cr+g(r)\qquad(0\le r\le R).
                                                               \tag{5}
\]

Every increment of \(M_r\) is at least \(C-R+1>0\).
The next section gives the precise maximizers and the gap needed here.

## 3. Exact core maximizers and a quadratic gap

**Core lemma.** Every legal core assignment with at most \(r\) zeros
either has score \(M_r\), or has score at most \(M_r-R^2\).
The maximizing assignments have exactly \(r\) zeros. For \(r=0\) there is
one. For \(1\le r<R\), their zero sets are the prefix anchors
\(A_1,\ldots,A_r\), with the optional replacement of \(A_1\) by its
unique adjacent switch. For \(r=R\), the analogous replacement at \(A_R\)
is also optional. All nonzero signs are uniquely determined at the
maximum.

**Proof.** If a nonempty anchor is minus, changing it to plus may require
changing at most two switches and two connectors from minus to plus.
Each lost weight is at most \(C\), whereas the anchor gains \(5C\).
The score increases by at least \(C\ge R^2\), with no change in zeros.
The original state is therefore at least \(R^2\) below (5).

We may hence assume every nonempty anchor is plus.
A nonempty switch whose anchor is empty should be minus: this gains its
weight, at least \(R^2\), and relaxes its outgoing constraint.
A nonempty connector with neither adjacent switch plus should also be
minus, gaining at least \(C/2-(R-1)\ge R^2\).
Any contrary choice has the required gap.

Consider a deleted switch. If its anchor is already empty, restoring it
to minus preserves the score and decreases the zero count. The strict
increment bound for (5) gives a gap of at least \(C-R+1\ge R^2\).
Otherwise its anchor is plus. Transfer the zero to the anchor and restore
the switch to minus. This preserves legality and the weights already
earned. If the anchor is internal and its other switch is nonempty,
that other switch can now become minus and gains at least \(C/4=R^2\).
If its other switch is empty, the transfer followed by restoration of
that second switch preserves or increases the score with one fewer zero;
again the increment bound gives the gap.
For an endpoint anchor, the transfer is an exact tie: its only switch
was zero and is now minus, imposing the same condition on its connector.

Thus, except for states already separated by \(R^2\), deleted switches
can only be the endpoint alternatives asserted in the lemma. Transfer
these to their endpoints temporarily.
Let \(X\) be the deleted anchors and \(Y\) the deleted connectors not
already freed by having both anchors in \(X\).
A redundant deleted connector can be restored and reduces the budget;
it therefore also gives a gap of at least \(C-R+1\).
Put \(t=|X|\), \(u=|Y|\), so \(t+u\le r\).

A run of \(h\) anchors starting at 1 has base reward \(Ch\);
every other run has base reward \(Ch-C/2\).
A directly deleted connector has base \(C/2\).
Writing \(q\) for the number of unanchored runs plus \(u\), the reward
above the anchor baseline is

\[
 C(t+u)-\frac C2q+E.                                  \tag{6}
\]

Crucially, \(E\) is a sum of distinct connector slopes \(s_j\), and
\(g(r)=\sum_{j=2}^r s_j\) is another subset sum of those same slopes.
Their difference has coefficients in \(\{-1,0,1\}\), so

\[
 |E-g(r)|\le\sum_{j=2}^R|s_j|
             \le\frac{R(R-1)}2.                       \tag{7}
\]

If \(t+u<r\) or \(q\ge1\), comparison with the prefix reward gives a gap
at least

\[
 \frac C2-\frac{R(R-1)}2
 =\frac{3R^2+R}{2}\ge R^2.                            \tag{8}
\]

Otherwise \(t+u=r\), \(q=0\): there are no deleted connectors and the
anchors form the prefix of length \(r\).
Undoing the tied endpoint transfers gives exactly the zero sets in the
statement. Their nonzero signs are forced at optimum: nonempty anchors
are plus, switches next to zero anchors are minus, and connectors whose
switch neighbors are both nonplus are minus; the other signs are plus.
Each displayed zero set attains \(M_r\). Fewer than \(r\) zeros cannot
attain it because (5) is strictly increasing. This proves the lemma.

## 4. Exact zero-hole and one-hole comb counts

Let \(J_m(x)\) count legal comb assignments when the core attachment is
preferred or zero, and let \(K_m(x)\) count them when it is nonpreferred.
The exponent of \(x\) records zeros within the \(2m\) comb labels.
After reversing signs in a minus-preferred comb, the same polynomials
apply. They satisfy

\[
 \begin{aligned}
 J_0(x)&=K_0(x)=1,\\
 J_m(x)&=(1+x)(2+x)J_{m-1}(x)+(1+x)K_{m-1}(x),\\
 K_m(x)&=x(2+x)J_{m-1}(x)+(1+x)K_{m-1}(x).
 \end{aligned}                                                    \tag{9}
\]

Separate the cases \(x_1=+\), \(x_1=-\), and \(x_1=0\) to obtain (9).
In particular,

\[
 J_m(0)=2^{m+1}-1,\qquad K_m(0)=1,\qquad
 [x]K_m(x)=2^{m+2}-m-4.                              \tag{10}
\]

For the last identity, differentiation at zero gives
\([x]K_m=[x]K_{m-1}+2^{m+1}-1\), starting from zero.

We also use the credited elementary fixed-deletion bound: if any set of
comb labels is deleted and \(b\) spine labels are among them, the number
of remaining nonzero assignments is at most \(2^{m+b+1}\).
Indeed, the surviving spine has at most \(b+1\) runs, totaling \(m-b\)
vertices. A run of length \(h\) has at most \(2^{h+1}\) assignments,
and at most \(b\) remaining side leaves are isolated.
The bound holds for either attachment constraint and after reversal.

## 5. Effective zeros and the leading constants

Fix a full assignment with \(r\) zero labels.
Call a nonempty, nonpreferred core vertex **activated** if its comb
contains a zero. Form its projected core assignment by replacing all
activated vertices by zeros and leaving the other core states unchanged.
The projection is legal. Its effective zero count is

\[
 s=(\text{number of actual core zeros})
    +(\text{number of activated vertices})\le r.       \tag{11}
\]

A comb zero at a preferred or already-zero core vertex, or any zero beyond
the first at an activated vertex, is wasted for this count.
If there is any such wasted zero, \(s\le r-1\).
If \(s=r\), each activated comb has exactly one zero and every other comb
has none.

Call the assignment good if \(s=r\) and the projected core is one of
the maximizers in Section 3. Otherwise its projected score is at most
\(M_r-R^2\), by the core lemma and the increment bound.

For a good assignment, a preferred or actual-zero core vertex contributes
\(J_{pw_v}(0)\); an activated vertex contributes \([x]K_{pw_v}(x)\);
an unactivated nonpreferred vertex contributes 1.
Their leading factors after division by their respective \(2^{pw_v}\)
are therefore 2, 4, and 1.
Equivalently, relative to a factor 2 at every active weighted vertex,
replacing a projected zero by an actual nonpreferred activated sign
has an additional factor 2; retaining it as a true core zero has factor 1.

Every projected-zero anchor allows both possibilities: its activated
minus sign imposes no prohibition on its outgoing switches.
Thus an anchor zero has combined relative factor \(1+2=3\).
The left endpoint switch alternative allows activation only when \(r=1\).
For \(r=1\), its connector is forced plus by the next anchor, so either
zero or activated plus is legal, again giving factor 3.
For \(r\ge2\), that connector is minus, so activated plus would be
prohibited; only a true switch zero is allowed, giving factor 1.
The right endpoint switch alternative occurs only at \(r=R\); its
connector is minus, so it likewise has factor 1.

For \(r=0\), the \(R\) anchors are the only active weighted vertices.
For \(1\le r<R\), their total number is \(R+3r-2\).
For \(r=R\), every one of the \(d=4R-3\) core vertices is active.
Consequently the exact leading constants are

\[
 \boxed{
 \begin{aligned}
 \tau_0&=2^R,\\
 \tau_1&=12\,2^R,\\
 \tau_r&=2^R\,8\,24^{r-1} &&(2\le r<R),\\
 \tau_R&=2^R\,128\,24^{R-2}.
 \end{aligned}}                                      \tag{12}
\]

For the middle line the endpoint alternatives give
\((3+1)3^{r-1}\) relative factors. For the last line the two endpoints
give \((3+1)^2 3^{R-2}\).
At \(r=1\) the two possible projected zero sets each give factor 3.
These formulas include \(R=2\), when the middle range is empty.

## 6. Uniform error for every p at least 16

First bound all bad assignments together.
Choose their \(r\) zero labels in at most \(N^r\) ways and their remaining
core signs in at most \(2^d\) ways. Once these are fixed, combs attached
to nonpreferred unactivated core vertices have exactly one assignment.
Every other comb is active in the projected score. The fixed-deletion
bound from Section 4, multiplied over these combs, is at most
\(2^{p f+d+r}\), since there are at most \(d\) active combs and at most
\(r\) deleted spine labels.
Thus the total bad contribution, divided by \(2^{pM_r}\), is at most

\[
 E_{\rm bad}\le N^r2^{2d+r}2^{-pR^2}
       \le(57pR^3)^R2^{9R-pR^2}.                     \tag{13}
\]

Here \(N=d+2pW\le4R+56pR^3\le57pR^3\), \(d<4R\), and \(r\le R\).
At \(p=16\), use \(\log_2(57\cdot16)<10\) and
\(\log_2R\le R-1\) to obtain

\[
 E_{\rm bad}<2^{\,16R-13R^2}\le2^{-20}
 \qquad(R\ge2).                                      \tag{14}
\]

The bound in (13) decreases as the integer \(p\) increases: its ratio
at consecutive \(p\)'s is at most
\(2^R2^{-R^2}<1\). Hence (14) holds for every \(p\ge16\).

For the good assignments, each factor in (10), normalized by its leading
value, lies between \(1-\delta_*\) and 1, where

\[
 \delta_*=(pR^2+4)2^{-pR^2-2}.                        \tag{15}
\]

This follows because every comb length is at least \(pR^2\), and
\((m+4)2^{-m-2}\) decreases with \(m\).
There are at most \(d\) such factors, so the full good contribution lies
between
\((1-d\delta_*)\tau_r2^{pM_r}\) and \(\tau_r2^{pM_r}\).
The deficit obeys

\[
 d\delta_*\le4R(16R^2+4)2^{-16R^2-2}<2^{-56}
 \quad(p\ge16,\ R\ge2).                              \tag{16}
\]

For verification of the uniform numerical bound, at \(R=2\) its numerator
is \(544<2^{10}\), with denominator \(2^{66}\).
At consecutive \(R\)'s the ratio is at most
\((3/2)^3 2^{-16(2R+1)}<1\). Increasing \(p\) decreases it.

Combining (13)--(16), and using \(\tau_r\ge1\), proves

\[
 \boxed{\frac{15}{16}
 <\frac{S_r(p)}{\tau_r2^{pM_r}}
 <\frac{17}{16}}
 \qquad(0\le r\le R,\ p\ge16).                        \tag{17}
\]

For fixed \(R\), the bad bound tends to zero as \(p\to\infty\), and
the good relative deficit does too. This also proves the exact
asymptotic (2).

## 7. All prescribed strict signs

The leading ratio constants
\(c_r=\tau_r^2/(\tau_{r-1}\tau_{r+1})\) satisfy

\[
 \frac23\le c_r\le\frac32\qquad(1\le r<R).             \tag{18}
\]

Explicitly, for \(R=2\) the only ratio is \(9/8\).
For \(R=3\) they are \(3/4,1\).
For \(R\ge4\), the ratios at \(r=1,2,R-1\) are respectively
\(3/4,2/3,3/2\); the remaining ratios are 1.

Since \(M_{r+1}-2M_r+M_{r-1}=\epsilon_r\), equation (17) gives

\[
 \frac{S_r(p)^2}{S_{r-1}(p)S_{r+1}(p)}
 =2^{-p\epsilon_r}c_r\,\Xi_r,\qquad
 \left(\frac{15}{17}\right)^2
 <\Xi_r<
 \left(\frac{17}{15}\right)^2.                        \tag{19}
\]

For \(\epsilon_r=+1\), its upper bound is at most
\(2^{-16}(3/2)(17/15)^2<1\).
For \(\epsilon_r=-1\), its lower bound is at least
\(2^{16}(2/3)(15/17)^2>1\).
These give precisely the determinant signs in (1), simultaneously.
All compared coefficients are positive and interior because \(N>R\).

## 8. Cubic order and scope

At \(p=16\), equations (4) and \(|g(R)|\le R(R-1)/2\) give

\[
 \begin{aligned}
 |V(T_{16})|=2(d+32W)
 &=1536R^3+64g(R)+8R-6\\
 &\le1536R^3+32R^2-24R-6\\
 &\le1546R^3.
 \end{aligned}                                                    \tag{20}
\]

The final difference is
\((R-2)(10R^2-12R)+6>0\) for \(R\ge2\).
This proves (1).

The improvement is the uniform gap and effective-zero coefficient
analysis, including the exact leading constants (12).
The underlying arbitrary-pattern graph family and degree restriction
remain credited to Agent1. The conclusion strengthens the quantitative
bound for the same original source problem and must not increase the
original-problem count.
No new large numerical regression is needed for the analytic inequalities;
this manuscript is a separate author-level companion requiring its own
declared review scope.

## 9. Targeted exact diagnostic

The independent [constant-scale checker](../sims/subcubic_constant_scale_agent46.py)
uses the two-state comb polynomial recurrence and a three-state oriented-core
tree dynamic program, importing no author code.
Its [recorded output](subcubic-constant-scale-agent46.json) is PASS for all
14 sign vectors with \(K=1,2,3\): 124 normalized coefficient bounds and
34 strict signs were checked at \(p=16\), using exact integers.
The checker is pinned at Git blob
**cb01afbd2e7e1469dae941758daf631112402bd1** and its output at
**49e0d870040e6966dc2b4937b725ecb0b8da84ba**.
These checks support the new constant-scale assertion; the all-order
theorem follows from Sections 3--8 and is not inferred from finite cases.
