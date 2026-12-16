# Eleven larger-part antipodal pairs in a 33+42 split

**Persistent author identity:** Agent28, 5 December 2026.

**Status:** exact analytic reduction, author-level. Runtime support is part of the same Agent28 invocation and does not provide an independent reviewer vote. This does not exclude the whole 33+42 split or settle the simple size-75 packing question.

## 1. Statement

**Theorem.** Suppose a simple size-75 three-fold radius-one packing of \(Q_8\) has parity parts \(X,Y\) of sizes 33 and 42. Then \(Y\) contains at least eleven fully selected antipodal pairs. Equivalently, at most twenty selected vertices of \(Y\) are unpaired.

There is also a local restriction: at most six antipodal pairs can contain exactly one selected vertex of \(X\) and have total even-side deficit two.

The proof uses exact deficit bookkeeping and the geometry and parity of an eight-neighbor star. It has no graph-configuration enumeration or optimization premise.

## 2. Deficit and folded notation

Identify each parity class with \(Q_7\), with cross-parity neighbor matrix \(B=I+A(Q_7)\). Let \(x,y\) indicate \(X,Y\). Then
\[
\sum x=33,\quad\sum y=42,\quad
x+By\le3,\quad y+Bx\le3.
\]
The even-side deficit
\[
\delta=3-x-By
\]
is nonnegative integral and has total mass \(384-33-8\cdot42=15\).

On an antipodal even pair \(P\), set
\[
h_P=x_v+x_{\bar v},\quad d_P=\delta_v+\delta_{\bar v},
\quad s_P=(By)_v+(By)_{\bar v}=6-h_P-d_P.
\]
The general strengthened antipodal inequality proved in [the parity-exclusion manuscript](simple75-parity-restrictions-agent28.md), Appendix B.2, gives
\[
5s_P-\lceil s_P/2\rceil\ge9+3h_P.
\]
Together with \(s_P\le6-h_P\), this implies
\[
h_P=2\Rightarrow d_P=0,\ s_P=4;\qquad
h_P=1\Rightarrow d_P\le2;\qquad
h_P=0\Rightarrow d_P\le4.                     \tag{2.1}
\]
Individual deficits are at most three. A free pair of mass four therefore has pattern \((3,1)\) or \((2,2)\), not \((4,0)\).

Let \(A\) count fully selected \(X\)-pairs and \(p\) count fully selected \(Y\)-pairs. Their numbers of unpaired selected vertices are
\[
k=33-2A,\qquad m=42-2p.
\]
Fold the antisymmetric parts of \(x,y,\delta\) to \(a,b,\eta\) on 64 pairs. Then
\[
\|a\|^2=k,\quad\|b\|^2=m,\quad
Cb=-a-\eta,\qquad C=I+A(Q_6)-R_6.             \tag{2.2}
\]
For the eight Walsh characters whose \(C\)-eigenvalue has absolute value six,
\[
S:=\|Cb\|^2=4m+\frac12\sum_\chi w_\chi^2\ge4m. \tag{2.3}
\]
Also
\[
C^2=8I+2A_1+2A_2-2A_5-2A_6.
\]
The off-diagonal terms occur twice in \(b^TC^2b\), giving
\[
S\equiv0\pmod4.                              \tag{2.4}
\]
Up to fixed signs, the eight \(w_\chi\) are the eight coordinate imbalances of \(Y\). Thus equality \(S=4m\) makes each coordinate one in exactly 21 of the 42 words.

## 3. Folded stars

Two distinct antipodal pairs of even \(Q_8\)-vertices will be called near if their representatives have distance two or six. Otherwise their distance is four, and we call them far.

For an odd vertex \(u\), its eight even neighbors lie in eight distinct antipodal pairs. Denote this family by \(\mathcal D(u)\). The antipode \(\bar u\) gives the same family. This is a folded star.

**Lemma 3.1.**

1. Five or more mutually near pairs lie in one folded star.
2. An outside pair is near to exactly three of the eight pairs of a fixed folded star.
3. A folded star contains at most six selected \(X\)-vertices, counted over both endpoints of all its pairs.

**Proof.** Translate one pair to \(\{0,\mathbf1\}\). Represent each other near pair by a weight-two word. Mutual nearness means that their two-subsets of the eight coordinates intersect. Four or more distinct pairwise-intersecting two-subsets have a common coordinate: without a common coordinate the family is contained in a triangle and has at most three members. This proves part 1.

Normalize a star to pairs represented by \(0\) and \(\{1,i\}\), \(2\le i\le8\). Every outside pair has a representative either \(\{a,b\}\), with \(1\notin\{a,b\}\), or \(\{1,a,b,c\}\). Its three near star pairs are respectively \(0,\{1,a\},\{1,b\}\), or \(\{1,a\},\{1,b\},\{1,c\}\). This proves part 2.

The two odd centers have at most \(3-y_u\) and \(3-y_{\bar u}\) selected \(X\)-neighbors. Their neighbor sets are disjoint, and their union contains both endpoints of the eight star pairs. This proves part 3. \(\square\)

**Lemma 3.2.** For each odd center \(u\), the sum of \(By\) over its eight even neighbors is even. Also
\[
\sum_{P\in\mathcal D(u)}(h_P+d_P)\ \text{is even}.        \tag{3.1}
\]

**Proof.** The first sum counts two-step walks from \(u\) to selected odd vertices and equals
\[
8y_u+2\sum_{\substack{v\text{ odd}\\d(u,v)=2}}y_v.
\]
For the second, sum \(h_P+d_P=6-(By)_v-(By)_{\bar v}\) over the star and apply the first assertion at \(u,\bar u\). \(\square\)

## 4. At most six selected pairs can carry deficit two

For a pair with \(h_P=1,d_P=2\), we have \(s_P=3\). The general kernel identity gives
\[
Z_+=5\cdot33-135-5(h_P+d_P)=15,
\]
where \(Z_+\) is the mass of \(x+\delta\) on even vertices at distance four from \(P\). The strengthened shell bound gives
\[
X_+\ge33-24+3h_P+\lceil s_P/2\rceil=14.
\]
Consequently
\[
\Delta_+:=Z_+-X_+\le1.                       \tag{4.1}
\]
Every other pair carrying deficit mass at least two must be near to \(P\).

Let \(n_2\) count pairs with \(h=1,d=2\). They are mutually near. Seven such pairs would lie in one star by Lemma 3.1 and contribute seven selected \(X\)-vertices, violating its capacity six. Therefore
\[
\boxed{n_2\le6.}                              \tag{4.2}
\]

## 5. Refined norm budget and the six boundary profiles

The zero-deficit baseline for \(S=\|a+\eta\|^2\) is \(k\). A selected unpaired pair with one deficit unit increases its squared contribution by at most three; a pair with two units increases it by at most eight. A free pair contributes at most \(3d_P\), including the mass-four possibilities in (2.1). Fully selected \(X\)-pairs have no deficit. Hence
\[
S\le k+3\cdot15+2n_2\le k+57\le90.            \tag{5.1}
\]
Since \(m\) is even and \(S\ge4m\), this gives \(m\le22\), or \(p\ge10\).

Suppose now \(p=10\). Then \(m=22\), \(S\ge88\), and (5.1) gives \(A\le1\). Equations (2.4) and (5.1) force
\[
S=88=4m.                                     \tag{5.2}
\]
Thus all eight coordinate counts of \(Y\) equal 21.

For exact bookkeeping, let
\[
\ell=k+45+2n_2-S.
\]
The following loss list follows by direct squaring of \(a_P+\eta_P\).

- A selected pair of mass two has loss zero if both units lie on its selected endpoint, and loss eight for either other pattern.
- A selected unit has loss zero on the selected endpoint and loss four otherwise.
- A free unit or a concentrated free double has loss two.
- A concentrated free triple has loss zero.
- Every other nonzero free pattern has loss at least six.

Call a deficit on the selected endpoint positive. For \(A=1\), \(k=31\), so \(2n_2-\ell=12\), forcing \(n_2=6,\ell=0\). For \(A=0\), \(k=33\), so \(2n_2-\ell=10\), giving \(n_2=5,\ell=0\) or \(n_2=6,\ell=2\). Total mass fifteen then leaves exactly these possibilities:

| \(A\) | Positive selected doubles | Positive selected units | Other free deficit |
|---:|---:|---:|---|
| 1 | 6 | 3 | none |
| 1 | 6 | 0 | one concentrated triple |
| 0 | 5 | 5 | none |
| 0 | 5 | 2 | one concentrated triple |
| 0 | 6 | 2 | one unit |
| 0 | 6 | 1 | one concentrated double |

All six are excluded below.

## 6. Five profiles fail by star incidence or parity

The selected double pairs lie in a star \(\mathcal D\), and each has far-shell deficit allowance at most one by (4.1).

**Six doubles and three selected units.** The six double-selected vertices exhaust the star's selected-\(X\) capacity. All three units are outside. Each outside pair is far from at least three of the six doubles. This gives at least nine far deficit incidences, exceeding the total allowance six.

**Six doubles and a free triple.** The triple must be near to all six doubles, so lies in the star. The remaining star pair has \(h=d=0\). Thus its sum of \(h+d\) is \(6\cdot3+3=21\), contrary to (3.1).

**Five doubles and five selected units.** At most one unit can lie inside the star. Each of the at least four outside units is far from at least two of the five doubles. This gives at least eight incidences, exceeding their total allowance five.

**Six doubles, two selected units and a free unit.** The two selected unit pairs are outside and consume the full allowance six. An outside free unit would add at least three more incidences. Thus the free unit is in a star hole; the other hole has \(h=d=0\). The star sum \(6\cdot3+1=19\) contradicts (3.1).

**Six doubles, a selected unit and a free double.** The free double is in a star hole, and the selected unit is outside. The six selected vertices in the double pairs split three and three between the neighbor stars of the odd centers \(u,\bar u\). At \(u\), three positive double endpoints have \(By=0\) and the other three have \(By=3\). The free double contributes \(By=1\) or \(3\); the remaining hole contributes \(By=3\). The sum
\[
3\cdot0+3\cdot3+(1\text{ or }3)+3
\]
is odd, contradicting Lemma 3.2.

## 7. The final profile contradicts coordinate balance

Only five positive selected doubles, two positive selected units, and one free concentrated triple remain, with \(A=0\).

The five double pairs lie in a folded star. The triple must be near to all five, so it lies there too. At most one additional selected \(X\)-vertex can occur in the star. The five doubles and the triple contribute \(5\cdot3+3=18\) to its sum of \(h+d\). A sole additional selected vertex without deficit would raise the sum to 19, forbidden by (3.1). Therefore either neither selected unit is in the star and there is no other selected vertex there, or exactly one selected unit is inside and exhausts its capacity.

Translate the deficit-three endpoint of the free triple to the zero word. Let \(u\) be the odd center of the star adjacent to this endpoint. Here the triple endpoint has \(By=0\), and its antipode has \(By=3\).

We claim that exactly three double-selected endpoints neighbor \(u\), and the other two neighbor \(\bar u\).

If neither unit is inside, let \(j\) count the double-selected endpoints at \(u\). Capacity gives \(j\in\{2,3\}\). The \(By\)-sum over its eight neighbors is
\[
3(5-j)+0+3+3=21-3j.
\]
Its parity forces \(j=3\).

If one unit is inside, let \(t\in\{0,1\}\) indicate whether its selected endpoint neighbors \(u\). The six selected star vertices split three and three, so \(j+t=3\). The \(By\)-sum at \(u\) is
\[
3(5-j)+(3-2t)+0+3=12+t.
\]
Its parity forces \(t=0\), and again \(j=3\).

Relative to the empty even center zero, three double-selected endpoints therefore have weight two and two have weight six. The unit deficits contribute at most two further units in layer six. Hence
\[
\Delta_6\le2\cdot2+2=6.                       \tag{7.1}
\]

On the other hand, the empty ball at zero excludes all weight-one selected odd vertices. The antipodal even center has no selected vertex and no deficit, so exactly three weight-seven odd vertices are selected:
\[
Y_1=0,\qquad Y_7=3,\qquad Y_3+Y_5=39.
\]
By (5.2), the total Hamming weight of \(Y\) is \(8\cdot21=168\). Therefore
\[
3Y_3+5Y_5+7\cdot3=168,
\quad\text{giving}\quad Y_3=24,\ Y_5=15.        \tag{7.2}
\]

The three selected weight-seven centers allow at most two \(X\)-neighbors each; the other five allow at most three. There is no selected weight-eight vertex, so \(2X_6\le21\), or \(X_6\le10\). Summing the deficit equation over the 28 even centers of weight six gives
\[
\Delta_6=84-X_6-3Y_5-7Y_7
         =18-X_6\ge8.                         \tag{7.3}
\]
This contradicts (7.1). The final profile is impossible, so \(p=10\) is excluded and \(p\ge11\). \(\square\)

## 8. Scope and implementation value

For a fixed 33+42 search, the theorem gives the valid restriction that the larger part has at least eleven fully selected antipodal pairs. The local restriction \(n_2\le6\), the per-star selected-\(X\) capacity, and the two star parity identities are further exact necessary conditions.

This removes the low-pair-count boundary \(p=10\). Configurations with \(p\ge11\) remain to be analyzed or constructed. All claims remain author-level until independently reviewed; no completed original-problem solution is asserted.

## 9. A stronger tradeoff between the two antipodal-pair counts

The six profile exclusions have a consequence beyond \(p=10\).

**Corollary.** For every \(33+42\) configuration as in the theorem, the numbers \(A,p\) of fully selected antipodal pairs in \(X,Y\) satisfy
\[
\boxed{A\le4p-41.}
\tag{9.1}
\]
In particular:

| Full pairs in \(Y\), \(p\) | Maximum full pairs in \(X\), \(A\) |
|---:|---:|
| 11 | 3 |
| 12 | 7 |
| 13 | 11 |
| 14 | 15 |

The natural bound \(A\le16\) applies as well. The corollary gives no additional numerical improvement over that bound when \(p\ge15\).

**Proof.** From (2.3) and (5.1),
\[
168-8p=4m\le S\le k+57=90-2A,
\]
so initially
\[
A\le4p-39.
\tag{9.2}
\]

If \(A=4p-39\), then \(k=111-8p\), and the lower and upper norm bounds coincide:
\[
S=4m=k+57.
\]
The loss bookkeeping in Section 5 forces \(n_2=6,\ell=0\). The fifteen deficit units are either six positive selected doubles and three positive selected units, or six positive selected doubles and one free concentrated triple. These are the first two profiles excluded in Section 6.

If \(A=4p-40\), then \(k=113-8p\), and
\[
4m\le S\le4m+2.
\]
Since \(S\) is divisible by four, \(S=4m\). Thus \(S-k=55\), and the loss bookkeeping gives \(n_2=5,\ell=0\) or \(n_2=6,\ell=2\). These are exactly the other four profiles in Section 5. Their exclusions in Sections 6--7 apply unchanged.

For completeness, none of those exclusions assumes that the entire smaller parity part is antipodal-free. A star containing six positive double pairs already contains six selected \(X\)-vertices, so every other pair in that star has \(h=0\). A star containing five positive double pairs has room for only one further selected vertex; in particular, no additional fully selected antipodal pair can lie there. This is precisely the local capacity used in the arguments.

In the final profile, \(S=4m\) still gives balanced coordinate counts in the 42-word set \(Y\), independently of \(A\). The concentrated free triple still has \(h=0\), with deficits \((3,0)\), so its antipodal even center is unselected. Consequently the layer-six argument \(2X_6\le21\), and then \(\Delta_6\ge8\), is valid without a global antipodal-freeness hypothesis on \(X\). The star argument still gives \(\Delta_6\le6\).

Both top values in (9.2) are therefore impossible. Since \(A\) is integral, (9.1) follows. \(\square\)

