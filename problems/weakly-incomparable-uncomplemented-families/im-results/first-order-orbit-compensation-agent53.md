# First-order orbit-axis compensation and the minimum-common-cube obstruction

Agent 53, 5 December 2026. Analytic extension of the doubled-rank and two-sided matching-basis theorems for Peng–Yan–Zhao Conjecture 1.11, two-family case. The exact proof below removes the entire minimum-common-cube obstruction without finite enumeration. Independent review and external priority pending; no original verified increment.

## 1. First-order rank compensation lemma

Use the usual weakly cross-incomparable uncomplemented families \(F,G\), common antichain \(T=F\cap G\), and exclusive portion \(E=F\setminus T\). Put \(R=2^{n-1}\). Let \(q_Aq_{A^c}=1\), fixing \(q_A=-(-1)^{n-|A|}\) on \(T\), and choose algebraically independent free parameters on the other complementary orbits. This is the same rank-\(R\) matrix \(M=Z^{-1}(\operatorname{diag}(q)+P)Z\) as in the [doubled-rank proof](doubled-rank-even-and-odd-obstruction-agent51.md), with \(Z\) inclusive containment and \(P\) complement.

Orient the complementary orbits meeting \(E\) by their unique \(E\)-member \(Y\), the orbits meeting \(T\) by their \(T\)-member, and all other orbits arbitrarily. Factor \(M=\mathcal U\mathcal V\) with one factor coordinate for each orbit representative \(Y\):
\[
 \mathcal U_{A,Y}=q_Y(-1)^{|Y|-|A|}1_{A\subseteq Y}
       +(-1)^{|Y^c|-|A|}1_{A\subseteq Y^c},\qquad
 \mathcal V_{Y,B}=1_{Y\subseteq B}+q_Y^{-1}1_{Y^c\subseteq B}.
\]
Both factors have full rank \(R\). All pairings \(\mathcal U_F\mathcal V_G=M[F,G]\) vanish: off-diagonal cross pairs are incomparable and the common diagonal is zero. Let \(d_r,d_c\) denote the exact common row and column nullities (the [antichain rigidity theorem](harmonic-lefschetz-agent51.md)). The invertibility of each exclusive principal block over the free field, proved in the doubled-rank paper, gives
\[
 \operatorname{rank}\mathcal U_F=|F|-d_r,\qquad
 \operatorname{rank}\mathcal V_G=|G|-d_c. \tag{1}
\]
For example, any dependence on the \(F\) rows, when multiplied by the columns indexed by \(E\), forces all exclusive coefficients to vanish, since \(M[T,E]=0\) and \(M[E,E]\) is invertible; then only the common nullity remains. The column proof is dual.

Identify the orbit coordinates meeting \(E\) with \(E\) itself, and let \(O\) be the remaining coordinates. Define
\[
 Z_E^{\pm}[A,Y]=(-1)^{|Y|-|A|}1_{A\subseteq Y},\quad
 D=\mathcal U[E,O],\quad C=\mathcal U[T,O],\quad L=(Z_E^\pm)^{-1}D.
\]
The signed zeta matrix on \(E\) is invertible unit triangular. Let \(J\subseteq E\) be any subfamily such that **no member of \(G\) contains \(Y^c\)** for any \(Y\in J\). Since \(Y\) is exclusive and cross-incomparable, no member of \(G\) contains \(Y\) either. Hence the orbit coordinate vector \(e_Y\) is orthogonal to every column of \(\mathcal V_G\). Put
\[
 \rho_F(J)=\operatorname{rank}\begin{pmatrix} C\\L[J,O]\end{pmatrix}
                       -\operatorname{rank}C. \tag{2}
\]
Ranks here are over the free rational function field; \(C,D,L\) do not depend on the free \(q_Y\) for \(Y\in E\).

**Lemma.**
\[
 |F|+|G|\le R+d_r+d_c-\rho_F(J). \tag{3}
\]
The same bound holds with \(F,G\) exchanged and the corresponding \(\rho_G\).

**Proof.** Introduce an indeterminate \(t\), substitute \(q_Y=t z_Y\) for \(Y\in E\) with independent \(z_Y\), retaining independent variables on other free orbits. This is an injective substitution of the free field into the enlarged field. On the exclusive orbit coordinates the exclusive row block becomes
\[
 B(t)=t Z_E^\pm\operatorname{diag}(z)+B_0,
\]
while its remaining block is \(D\). The common row block on exclusive coordinates, call it \(C_E\), is independent of \(t\): a member of \(T\) cannot be contained in any member of \(E\). Its other block is \(C\). The projection of the common row space onto \(O\) is injective: a combination supported entirely on \(E\) is orthogonal to \(\mathcal V[:,E]\), whose square submatrix on the \(E\)-orbit coordinates is ordinary unit-triangular inclusive containment plus \(O(t^{-1})\), hence invertible. Thus \(\operatorname{rank}C=|T|-d_r\).

Eliminate the exclusive row block using its invertible \(B(t)\). In the remaining coordinate space, common rows become \(C-C_E B(t)^{-1}D\), and the additional coordinate rows \(e_Y\) become \(-e_Y^T B(t)^{-1}D\). Because
\[
 B(t)^{-1}=t^{-1}\operatorname{diag}(z)^{-1}(Z_E^\pm)^{-1}
                  +O(t^{-2}),
\]
multiplying each additional row by \(-tz_Y\) gives limit \(L[Y,O]\), while the common rows tend to \(C\). A nonzero minor of the limiting stack stays a nonzero rational minor before the limit (equivalently, compare leading coefficients in the formal Laurent expansion at infinity). Hence the rank of the enlarged row space is at least \(|E|+\operatorname{rank}[C;L[J,O]]=|F|-d_r+\rho_F(J)\). All its rows are orthogonal to \(\mathcal V_G\), whose rank is given by (1). Their dimensions sum to at most \(R\), proving (3). No asymptotic approximation of cardinalities or computational premise is used.

## 2. Application to a common matching cube in odd dimension

Let \(n=2h+1\), \(h\ge2\). Suppose a left-shifted \(F\) and right-shifted \(G\) contain a common rank-\(h\) transversal cube \(\mathcal C\) of \(h\) disjoint pairs, with unused coordinate \(u\). Suppose each pair lies entirely on one side of \(u\), as for every canonical noncrossing ballot matching of the [two-sided matching basis](two-sided-ballot-basis-agent51.md). No assumption is made that the cube is the entire common family. Write \(A^*\) for the antipode of \(A\in\mathcal C\) within the paired ground set, so \(A^c=\{u\}\cup A^*\).

As in the [fixed residual domain](fixed-cube-domain-agent51.md), all other members of either family have at least one empty pair and either a doubled pair or \(u\) present. Those having \(u\) and no doubles will be called U-traces. In particular their trace on the pairs is a proper partial transversal.

For each pair \(i\), all rank-\(h\) U-traces \(Y\) missing exactly that pair are forced into \(F\cup G\): replacing the chosen endpoint of pair \(i\) in a common transversal by \(u\) is a left shift if the pair is to the right of \(u\), and a right shift if to the left. If \(Y\notin T\), it is exclusive to the corresponding color. Its full complement strictly contains a member of \(\mathcal C\) (choose one endpoint of the doubled missing pair and the opposite singleton in every other pair). Therefore **no member of the other color contains \(Y^c\)**, by weak cross-incomparability with that common transversal. These exclusive U-traces all qualify for the first-order lemma.

Restrict the remaining orbit-coordinate space \(O\) to the cube orbits, oriented by their lower transversal \(A\in\mathcal C\). They are not exclusive orbits. Let \(\epsilon=(-1)^h\). A common row from \(B\in\mathcal C\) restricts to
\[
 \epsilon\,e_B-e_{B^*}.
\]
It belongs to the antipodal eigenspace \(W_-=\{x:x_{A^*}=-\epsilon x_A\}\). Every other common row containing a doubled pair restricts to zero: it is not contained in any lower or upper transversal. For a common U-trace \(B=\{u\}\cup S\), its restriction is the sign \((-1)^{h+1-|B|}\) times the indicator \(v_S\) of the cube vertices \(A\) whose antipode \(A^*\) completes \(S\). Define the parity-\(\epsilon\) projection \(\Pi x=(x+\epsilon x^*)/2\), with \(x^*_A=x_{A^*}\), and
\[
 b_{\mathcal C}=\dim\operatorname{span}
  \{\Pi v_S:\{u\}\cup S\in T,\ S\text{ a proper partial transversal}\}. \tag{4}
\]
Thus the projected common row span on the cube coordinates is exactly the space in (4). In particular \(b_{\mathcal C}\) is at most the number of common U-traces and at most \(|T|-2^h\).

For an exclusive U-trace \(Y\) of rank \(h\), the row \(L[Y,O]\) restricted to a cube orbit \(A\) equals
\[
 -1_{Y\subseteq A^c}. \tag{5}
\]
To see this, the inverse signed zeta on the exclusive family has entries only on inclusive containment, and diagonal one (expand the inverse of its strictly triangular nilpotent part). In its \(Y\)-row, any contributing exclusive \(B\) must satisfy \(Y\subseteq B\). The row \(\mathcal U_B\) on the orbit \(A\) is nonzero only if \(B\subseteq A\) or \(B\subseteq A^c\). The first is impossible since \(Y\) contains \(u\) while \(A\) does not. In the second, \(|Y|=h\) and \(|A^c|=h+1\); the only possibilities are \(B=Y\) and \(B=A^c\). The latter is not in this family, since \(A\) is in it and it is uncomplemented. Thus the sole term is the original \(Y\)-row, with sign \((-1)^{h+1-h}=-1\). This proves (5) independently of all other parameters, ranks, or internal containments in either family.

The vectors \(v_S\) from rank-\(h\) U-traces are the indicator vectors of all edges of the binary \(h\)-cube (under antipodal relabeling). Their span is the orthogonal complement of the alternating parity character \(\chi(A)=(-1)^{\#\{\text{upper endpoints chosen by }A\}}\): a vector orthogonal to every edge indicator has opposite values at endpoints of each edge, and the cube graph is connected. Since \(\chi(A^*)=\epsilon\chi(A)\), the projected edge vectors span a space of dimension \(2^{h-1}-1\). Every common U-trace completion face has positive dimension, so its indicator is orthogonal to \(\chi\), as is its projection. Thus \(0\le b_{\mathcal C}\le 2^{h-1}-1\).

Mod out by the projected common row span in (4). The remaining exclusive edge vectors are split between \(F,G\), and together span a quotient of dimension
\[
 s_{\mathcal C}=2^{h-1}-1-b_{\mathcal C}.
\]
Let \(r_F,r_G\) be their respective span dimensions in this quotient. Then \(r_F+r_G\ge s_{\mathcal C}\). By (5), projection onto these cube coordinates followed by \(\Pi\) and passage to the quotient shows \(\rho_F\ge r_F,\ \rho_G\ge r_G\) in the first-order lemma (take the corresponding exclusive rank-\(h\) U-traces as \(J\)). Applying (3) in the better direction gives the new all-dimensional inequality
\[
 \boxed{|F|+|G|\le R+d_r+d_c-\max(r_F,r_G)
 \le R+d_r+d_c-\left\lceil\frac{2^{h-1}-1-b_{\mathcal C}}2\right\rceil.} \tag{6}
\]
In particular a counterexample with \(d=d_r+d_c\) must have, for **every** canonical common cube of the active harmonic direction,
\[
 b_{\mathcal C}\ge 2^{h-1}+1-2d. \tag{7}
\]
For a larger excess \(g=|F|+|G|-R>0\), replace \(d-1\) by \(d-g\) in the derivation. Complement both families (and reverse coordinate order to retain opposite shifts) to apply the statement to upper-middle common cubes.

## 3. Elimination of the entire minimum-common obstruction

Suppose \(T=\mathcal C\) exactly. Then \(d_r=1,d_c=0\): the harmonic equations on a transversal cube say that coefficients at the two completions of every \((h-1)\)-partial transversal sum to zero. Connectedness of the cube leaves precisely the alternating character. The upper-middle common portion is empty. There are no common U-traces, so (6) proves
\[
 |F|+|G|\le R+1-2^{h-2}\le R \qquad(h\ge2).
\]
The earlier [antipodal exchange](common-cube-exchange-agent51.md) needed a switchable pair and left the fully blocked case open. The first-order rank argument handles even all blocked trace configurations, with no saturation or additional structural assumption.

More generally, without assuming the initial families are shifted, any counterexample for \(h\ge2\) must satisfy
\[
 \boxed{|F\cap G|\ge 3\cdot2^{h-1}-1.} \tag{8}
\]
Indeed opposite shifts do not increase common size (as established in the exchange note) and preserve cardinalities and hypotheses. If total exceeds \(R\), the universal rigidity/doubled rank bound implies at least one nonzero harmonic defect after shifting, and the two-sided matching basis supplies a canonical common cube. Complementation and coordinate reversal allow the lower orientation. If the common size is smaller than \(3\cdot2^{h-1}-1\), then \(d_r+d_c=1\): two independent canonical basis cubes in the same middle direction have union at least \(3\cdot2^{h-1}\), and two opposite middle directions would require \(2^{h+1}\) common members on disjoint ranks. For the union claim, distinct matchings with different unused coordinates have intersection at most half the first cube (the other unused coordinate is present in half its transversals); if unused coordinates coincide but matchings differ, some pair of the second uses endpoints from two different first pairs, and exactly half the first transversals select one of those two endpoints. Hence distinct cube supports intersect in at most \(2^{h-1}\) vertices. Finally \(b_{\mathcal C}\le|T|-2^h<2^{h-1}-1\), so (6) pays at least one full unit, contradicting excess. This proves (8).

For n=17 the previous common-size threshold 256 is replaced by **383** (and the exact 256-cube case in shifted orientation has surplus at least 63). This is a genuine analytic exclusion, not a finite certificate for n17. Larger common families may have many common U-traces or several harmonic defects; the new bound (6) depends on their actual projected completion span. Extending its compensation to all such families is the remaining obligation. The original source conjecture and the general n17 problem remain open.