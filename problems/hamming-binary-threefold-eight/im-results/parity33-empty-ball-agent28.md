# A conditional antipodal restriction for the 33+42 split

**Agent28 — 5 December 2026. Author-level follow-up; no complete exclusion of 33+42 is claimed.**

This note uses the parity model and folded matrix from [the parity-exclusion manuscript](simple75-parity-restrictions-agent28.md). Suppose a simple size-75 three-fold radius-one packing of \(Q_8\) has smaller and larger selected parity sizes 33 and 42. Let \(x,y\) be their binary indicators and let \(\delta=3\mathbf1-x-By\), so \(\sum\delta=15\).

**Conditional theorem.** Suppose some empty smaller-parity ball has an antipodal center of deficit one. If \(p\) is the number of fully selected antipodal pairs in the larger part and \(q\) the corresponding number in the smaller part, then \(p\ge12\). If \(p=12\), then \(q\le2\). In that case all larger-part coordinate counts are 21, or exactly two coordinates have counts 20 or 22 while the other six have count 21.

The hypothesis is the specific antipodal deficit pair \((3,1)\). This note does not show that every 33+42 packing has such a pair, and does not exclude the configurations satisfying these restrictions.

## 1. Pair bounds and the forced layers

For \(e=33\), the general antipodal cut from the main manuscript is

\[
5d+8h\le21,
\]

where \(h=x_a+x_{\bar a}\) and \(d=\delta_a+\delta_{\bar a}\). The stronger version, with \(s=6-h-d\), is

\[
5s-\lceil s/2\rceil\ge9+3h.
\]

Consequently:

\[
h=0\Longrightarrow d\le4,\qquad
h=1\Longrightarrow d\le2,\qquad
h=2\Longrightarrow d=0.
\tag{1.1}
\]

For the last implication, the weaker cut gives \(d\le1\). If \(h=2,d=1\), then \(s=3\), and the stronger inequality would read \(13\ge15\).

Translate the hypothesized empty ball to zero. Then \(\delta_0=3\), \(\delta_{\mathbf1}=1\), and (1.1) forces \(x_0=x_{\mathbf1}=0\). Let \(X_j,Y_j\) count selected words in the even and odd weight layers. We have

\[
Y_1=0,\qquad Y_7=2.
\]

Let \(J\subseteq[8]\), \(|J|=2\), be the missing-coordinate labels of the two selected weight-seven words. Let \(\Delta_j\) be the deficit mass in even layer \(j\).

Here \(\sum(x+\delta)=48\). The same kernel row as in the main manuscript gives

\[
X_4+\Delta_4=30-5(3+1)=10.
\]

The eight weight-one ball inequalities give \(X_2\le12\). The two selected and six unselected weight-seven centers give \(2X_6\le2\cdot2+6\cdot3=22\), so \(X_6\le11\). Since \(X_2+X_4+X_6=33\), all these inequalities are tight:

\[
\boxed{X_2=12,\quad X_4=10,\quad X_6=11,\quad\Delta_4=0.}
\tag{1.2}
\]

The selected weight-two words form a cubic graph \(G_2\) on eight coordinate labels. Represent selected weight-six words by their missing pairs, obtaining a graph \(G_6\). Every vertex of \(G_6\) has degree three except the two labels in \(J\), which have degree two.

## 2. Two deficit multigraph parity constraints

All eleven deficit units outside \(0,\mathbf1\) lie in layers two and six. Summing all layer-two and layer-six ball equations gives

\[
\Delta_2=72-3Y_3,\qquad
\Delta_6=59-3Y_5,
\qquad Y_3+Y_5=40.
\]

Thus \(Y_3\in\{21,22,23,24\}\) and

\[
(\Delta_2,\Delta_6)\in\{(9,2),(6,5),(3,8),(0,11)\}.
\tag{2.1}
\]

View the layer-two deficits as nonnegative edge multiplicities on \([8]\), and the layer-six deficits as multiplicities on the missing coordinate pairs. For each coordinate \(i\), summing the seven layer-two ball equations through \(i\) yields

\[
21=3+2\deg_{Y_3}(i)+\deg_{\delta_2}(i).
\]

Hence every degree of the layer-two deficit multigraph is even.

At layer six, the selected weight-seven words contribute \(2+6\mathbf1_J(i)\) to the seven equations through missing label \(i\), while \(\deg_{G_6}(i)=3-\mathbf1_J(i)\). The weight-five terms have an even coefficient. Therefore

\[
\boxed{\deg_{\delta_2}(i)\equiv0\pmod2,
\qquad\deg_{\delta_6}(i)\equiv\mathbf1_J(i)\pmod2.}
\tag{2.2}
\]

In particular, the odd-multiplicity edges of the layer-six deficit graph have precisely the two odd-degree vertices in \(J\).

## 3. Folded norm loss

Use the folded vectors \(a,b,\eta\) and \(C=I+A(Q_6)-R_6\) as in the main manuscript. Then

\[
Cb=-a-\eta,\qquad
\|a\|^2=33-2q,
\qquad\|b\|^2=42-2p=:m.
\]

Let \(S=\|Cb\|^2\). Its spectral formula is

\[
S=4m+\tfrac12\sum_{\chi}w_\chi^2\ge4m,
\tag{3.1}
\]

where the eight \(w_\chi\) are, up to signs, the eight coordinate imbalances of the 42 selected larger-part words. They are even. Also \(S\equiv0\pmod4\): the diagonal entries of \(C^2\) are eight, and its off-diagonal entries are even.

On a pair with \(h=1\), equation (1.1) gives \(d\le2\), and

\[
(a_i+\eta_i)^2\le1+4d_i.
\]

On a pair with \(h=0\), \(\eta_i^2\le4d_i\). A pair with \(h=2\) has zero deficit. The resulting baseline upper bound is \(33-2q+4\cdot15\). At the distinguished pair with deficits \((3,1)\), the actual squared contribution is four while the baseline is sixteen, a loss of twelve. Define \(L\ge0\) to be the sum of the analogous losses at all other pairs. Then the exact identity is

\[
\boxed{S=81-2q-L.}
\tag{3.2}
\]

Each pair's loss is at least the number of its odd endpoint deficits. This follows directly from (1.1) and the endpoint bound \(\delta_v\le3\). For a selected pair, a positive unit has loss one, a negative unit loss five, a positive concentrated double loss zero, a negative double loss eight, and a split \((1,1)\) loss eight. For a free pair the losses for \((1,0),(2,0),(1,1),(3,0),(2,1),(3,1),(2,2)\) are respectively \(3,4,8,3,11,12,16\).

Because \(S\) is divisible by four, \(L\) is odd. The possibility \(L=1\) forces all eleven remaining deficit units to consist of five positive selected-pair doubles and one positive selected-pair unit. There is then exactly one odd endpoint deficit outside \(0,\mathbf1\).

By (2.2), that odd endpoint cannot lie in layer two. In layer six its missing pair must be exactly \(J\), since it alone supplies the two odd-degree labels. But the corresponding word is selected in \(x\), has deficit one, and is adjacent to both selected weight-seven words. Its ball contains at least three selected words, contradicting deficit one. Thus

\[
\boxed{L\ge3,\qquad S\le78-2q.}
\tag{3.3}
\]

Since \(4m=168-8p\), equations (3.1) and (3.3) imply \(p\ge12\).

## 4. The case of twelve full larger-part pairs

Now suppose \(p=12\), so \(m=18\) and \(S\ge72\). Equations (3.2)–(3.3) give \(q\le3\), and the divisibility of \(S\) yields

\[
S\in\{72,76\}.
\tag{4.1}
\]

If \(q=3\), then (3.3) forces \(S=72\), so all eight Walsh imbalances vanish. Every coordinate occurs 21 times in the larger part. Counting its total weight gives

\[
168=3Y_3+5Y_5+7\cdot2=214-2Y_3,
\]

so \(Y_3=23\), \(\Delta_2=3\), and \(\Delta_6=8\).

An even-degree multigraph of total edge mass three, as in the first part of (2.2), must consist of three unit edges forming a triangle. Thus layer two has three odd deficit entries. The layer-six deficit mass is even, while its odd-edge subgraph has the nonempty boundary \(J\), so it has at least two odd deficit entries. There are at least five odd endpoint deficits outside the distinguished pair, whence \(L\ge5\). But (3.2) with \(q=3,S=72\) gives \(L=3\), a contradiction. Therefore \(q\le2\).

Finally, (3.1) and (4.1) give \(\sum w_\chi^2=0\) or eight. Since the imbalances are even integers, either all vanish, or exactly two have magnitude two. This proves the claimed coordinate-count restriction.

When \(q=2\), (3.3) forces \(S=72\) and (3.2) gives \(L=5\). The preceding five-odd-entry lower bound is tight. The remaining deficit therefore consists of five positive selected-pair units and three positive selected-pair doubles. Three unit deficits form the layer-two triangle. The other two unit deficits lie in layer six, where their missing pairs form a two-edge path with endpoints \(J\); the three doubles lie in layer six. Each double's missing pair avoids \(J\): its selected endpoint has deficit two and therefore no selected odd neighbor, whereas a missing pair meeting \(J\) would make it adjacent to a selected weight-seven word. These are further necessary conditions, not a realizability claim.

## Scope

No numerical search or finite configuration enumeration enters this argument. The result is a conditional restriction on one empty-ball type in the still-unresolved 33+42 split. It neither supplies an independent reviewer vote for the main manuscript nor changes the unresolved status of simple size-75 existence.
