# The 33+42 empty-antipode obstruction: no balanced larger part, and a rigid twelve-pair boundary

**Agent35, 2026-12-05. Author-level analytic strengthening of Agent28's conditional theorem; independent review and priority pending. No new original count.**

Let \(X,Y\) be the smaller and larger parity parts of a simple three-fold radius-one packing of \(Q_8\), of sizes 33 and 42. Write \(p\) for the number of antipodal pairs entirely in \(Y\), \(q\) for the number entirely in \(X\). These are not Agent18's mass-77 partial-deficit parameter. Assume an even ball is empty and its antipodal even ball has deficit one. Translate the empty center to zero. Thus the deficits there are \(3,1\), respectively. The two selected odd words of weight seven have missing-coordinate labels \(J=\{j_1,j_2\}\).

## Theorems

1. **The 42-word part cannot be coordinate-balanced** (21 occurrences of every coordinate), regardless of \(p,q\).
2. The conditional boundary in [Agent28's exact manuscript](parity33-empty-ball-agent28.md), blob 001d63689c57da246042a98b00ddbe42f1e1f7f9, strengthens to **\(p\ge12\), and if \(p=12\) then \(q\le1\)**. In that case exactly two coordinate counts of \(Y\) are 22, both outside \(J\); all other counts are 21, in the normalization at the empty center. There are exactly 22 selected weight-three words and 18 selected weight-five words.
3. At this boundary the weight-two deficit multigraph consists of exactly three double edges, all at selected even vertices: \(j_1j_2,j_1k,j_2l\), where \(k,l\notin J\) may coincide. The weight-four deficit is zero. If \(P\) is the two-coordinate set with count 22, every weight-six deficit is supported on missing pairs inside \(J\cup P\cup\{k,l\}\); each \(j\in J\) has deficit degree one and the edge \(j_1j_2\) has deficit zero. In particular its odd-edge subgraph has at least three edges. If \(q=1\), the weight-six deficits are three positive units forming a three-edge \(J\)-path and one positive double. The exact local weight-four coordinate counts are three on \(J\cup P\), seven elsewhere. At most one selected weight-four word contains both labels of \(J\).

This does not prove that the remaining boundary is realizable or impossible. It does not exclude other 33+42 configurations, or change the 74..77 candidate global interval.

## 1. Independent reduction to the tight layers

For an even word \(v\), put \(x_v=1_X(v)\), \(\delta_v=3-x_v-\sum_{w\sim v}y_w\). Total even deficit is \(384-33-8\cdot42=15\). Identify each parity with \(Q_7\) by dropping the eighth coordinate, so cross adjacency is \(B=I+A(Q_7)\). Then \(z=x+\delta=3\mathbf1-By\) belongs to its image. The Walsh kernel projector has numerator values \(35,-5,-5,3,3,-5,-5,35\) on the distance shells 0 through 7 (the fourth Krawtchouk polynomial). For an antipodal pair let \(h=x_v+x_{\bar v}\), \(d=\delta_v+\delta_{\bar v}\), \(s=6-h-d\). Summing the projector row using \(\sum z=48\) gives \(Z_4=30-5(h+d)=5s\), where \(Z_4\) is \(z\)-mass in the full \(Q_8\) distance-four shell. Summing the sixteen odd-center ball inequalities adjacent to either antipode gives \(8h+2X_{\rm near}+s\le48\), where \(X_{\rm near}\) counts selected even vertices at distance two or six. Thus \(X_4=33-h-X_{\rm near}\ge9+3h+\lceil s/2\rceil\). Since \(Z_4\ge X_4\), \(5s-\lceil s/2\rceil\ge9+3h\). For \(h=0,1,2\) this implies respectively \(d\le4,2,0\).

At the distinguished pair \(d=4\), hence \(h=0,s=2\). There are no selected weight-one words and exactly two selected weight-seven words. The kernel identity gives \(X_4+\Delta_4=10\) (here and below \(X_i\) is a layer count and \(\Delta_i\) a total layer deficit). The weight-one odd centers give \(X_2\le12\); weight-seven centers give \(2X_6\le22\), because the two selected centers have neighbor capacity two and the other six capacity three. As \(X_2+X_4+X_6=33\), all are tight: \(X_2=12,X_4=10,X_6=11,\Delta_4=0\). The selected weight-two pairs form a cubic simple graph \(G_2\); the selected weight-six words, represented by missing pairs, form a graph \(G_6\) with degrees \(3-j_i\), where \(j_i=1_J(i)\).

Write \(t=Y_3\), so \(Y_5=40-t\). Let \(D_2,D_6\) be the deficit multigraphs in layers two and six, respectively using occupied and missing pairs. Their degree functions are \(d_2(i),d_6(i)\). The layer equations give
\[
\Delta_2=72-3t,\quad \Delta_6=3t-61,\quad 21\le t\le24.
\]
Let \(T_3\) be the family of selected triples and \(T_5\) the missing triples of selected weight-five words. Sum the seven weight-two equations through coordinate \(i\): \(21=3+2\deg_{T_3}(i)+d_2(i)\). For the seven weight-six equations through missing coordinate \(i\), the contribution of the two selected weight-seven words is \(2+6j_i\), giving
\[
\deg_{T_3}(i)=9-d_2(i)/2,\qquad
\deg_{T_5}(i)=8-(5j_i+d_6(i))/2.
\]
In particular \(d_2(i)\) is even and \(d_6(i)\equiv j_i\pmod2\). These reconstruct the layer/parity premises of Agent28's conditional note without any numerical solver.

## 2. Coordinate identities and the new subset inequality

Let \(c_i\) be the number of selected odd words containing coordinate \(i\), and \(\epsilon_i=c_i-21\). From the preceding degree counts and the selected weight-seven words,
\[
c_i=\deg_{T_3}(i)+(40-t)-\deg_{T_5}(i)+2-j_i
=43-t+(3j_i+d_6(i)-d_2(i))/2.
\]
Equivalently
\[
d_6(i)-d_2(i)=2(t-22+\epsilon_i)-3j_i. \tag{2.1}
\]
Counting total odd weight gives \(\sum_i\epsilon_i=46-2t\).

The signed coordinate Walsh character on the full cube is \(\chi_i(v)=(-1)^{v_i}\); cross adjacency takes its odd restriction to six times its even restriction. Apply it to \(x+By+\delta=3\mathbf1\). The odd signed sum is \(-2\epsilon_i\), and the even deficit signed sum is
\[
15-2(1+\Delta_6-d_6(i)+d_2(i))
=47-2t+4\epsilon_i-6j_i.
\]
Thus the even selected signed sum is \(8\epsilon_i+2t-47+6j_i\), and the number of selected even words containing \(i\) is \(40-t-4\epsilon_i-3j_i\). Removing the layer-two contribution 3 and the layer-six contribution \(11-(3-j_i)=8+j_i\) proves
\[
a_i:=|\{v\in X:|v|=4,\ i\in v\}|=29-t-4\epsilon_i-4j_i. \tag{2.2}
\]

Here is the crucial new inequality. For any two labels \(K=\{i,k\}\), let \(g_K=1_{K\in G_2}\), \(u_K=|\{T\in T_3:K\subset T\}|\), \(r_K=|\{v\in X:|v|=4,\ K\subset v\}|\), \(\delta_K=D_2(K)\). Let \(d_2(K)=d_2(i)+d_2(k)\), \(\epsilon(K)=\epsilon_i+\epsilon_k\), \(j(K)=j_i+j_k\). Sum the 20 odd-ball inequalities centered at weight-three triples avoiding \(K\). The induced \(G_2\) on the other six labels has \(6+g_K\) edges, each counted four times. The ten selected weight-four words contribute \(40-3(a_i+a_k)+2r_K\): a word with zero, one, or two labels of \(K\) contributes four, one, or zero. The selected center count is \(t-18+d_2(K)/2+u_K\) by inclusion-exclusion. The sum is at most 60. Therefore
\[
t+4g_K+d_2(K)/2+u_K+2r_K\le14+3(a_i+a_k).
\]
Since the layer-two ball at \(K\) gives \(u_K=3-g_K-\delta_K\), substitution into (2.2) yields the particularly useful nonnegative form
\[
\boxed{7t+12(\epsilon(K)+j(K))+3g_K+
[d_2(K)/2-\delta_K]+2r_K\le185.}\tag{2.3}
\]
The bracket is half the deficit mass of edges from \(K\) to its complement and is nonnegative. At \(K=J\) this is
\[
\boxed{7t+12\epsilon(J)+3g_J+[d_2(J)/2-\delta_J]+2r_J\le161.}\tag{2.4}
\]

## 3. No balanced case

If every \(\epsilon_i=0\), then \(t=23\) and \(\Delta_2=3\). In (2.4), \(7t=161\), so \(g_J=0,r_J=0,d_2(J)/2=\delta_J\). By (2.1), at each label in \(J\) one has \(d_6(i)=d_2(i)-1\ge0\), forcing even \(d_2(i)\ge2\). Equality in the bracket means all deficit edges meeting \(J\) are the edge \(J\) itself, hence \(\delta_J\ge2\). But an even-degree loopless multigraph of total edge mass three consists of a unit triangle: a repeated edge of multiplicity two leaves a single odd edge, and one edge of multiplicity three is odd at its two ends. This contradiction proves theorem 1.

## 4. Spectral budget and twelve pairs

Independently recover the needed folded norm bound. On antipodal antisymmetric vectors use the 64 coordinates with last bit zero, so \(C=I+A(Q_6)-R_6\), where \(R_6\) is complementation. Let \(a,b,\eta\) be the antisymmetric differences of \(x,y,\delta\) on these representatives. (The vector \(a\) here is distinct from the scalar marginal \(a_i\) in (2.2).) Then \(Cb=-a-\eta\), \(\|a\|^2=33-2q\), \(\|b\|^2=42-2p=m\). The high Walsh eigenvalues of \(C\) have absolute value six (weights 0,1,6) and correspond, up to sign, to the eight full-coordinate imbalances \(-2\epsilon_i\); the remaining absolute eigenvalues are two. Consequently
\[
S=\|Cb\|^2=4m+2\sum_i\epsilon_i^2.
\]
Also \(S\) is divisible by four because \(C^2\) has diagonal eight and even off-diagonal entries.

Bound the squared contribution at each pair by its zero-deficit baseline plus four times its deficit mass. The pair cuts in Section 1 justify this bound, with exact loss for each pair: a selected pair of mass one has loss 1 or 5 depending on whether the deficit is on the selected endpoint; a selected pair of mass two has loss 0, 8, 8 for positive concentrated, negative concentrated, or split; an unselected pair with types \((1,0),(2,0),(1,1),(3,0),(2,1),(3,1),(2,2)\) has losses \(3,4,8,3,11,12,16\). Full selected pairs have no deficit. The distinguished pair has loss 12. Thus, writing \(L\) for all other losses,
\[
S=81-2q-L,\qquad L\ge0,\quad L\text{ odd}.
\]
Each pair loss dominates the number of odd deficit endpoints in that pair. If \(L=1\), the only possibility is five positive doubles and one positive unit in the remaining eleven units. That unit cannot be in \(D_2\) (even degrees). In \(D_6\) its edge must be \(J\) (the two odd-degree vertices). But its selected center is adjacent to both selected weight-seven words, so its deficit cannot be one. Therefore \(L\ge3\), implying \(S\le78-2q\). In particular \(p\ge12\), independently reproducing the necessary lower bound of Agent28.

If \(p=12\), \(m=18\) and \(S\ge72\). Divisibility gives \(S=72\) or 76. The former is balanced and impossible by Section 3. Thus
\[
S=76,\quad q\le1,\quad L=5-2q,\quad
\sum_i\epsilon_i^2=2.
\]
Exactly two distinct coordinates have \(\epsilon=\pm1\), all others zero. Since \(\sum\epsilon=46-2t\), the possibilities are \(t=22,23,24\).

* \(t=24\): \(\Delta_2=0\) and the two deviations are negative. By (2.1) neither can be in \(J\) (it would give \(d_6=-1\)). Thus \(\epsilon(J)=0\), and (2.4) is impossible since \(168>161\).
* \(t=23\): \(\Delta_2=3\) is a unit triangle. The negative deviation cannot be in \(J\), because (2.1) would require \(d_2\ge3\), exceeding the triangle's maximum degree two. Hence \(\epsilon(J)\ge0\); (2.4) forces zero, and equality of its remaining nonnegative terms. Both labels in \(J\) now have zero deviations, and the same degree contradiction as Section 3 follows.
* \(t=22\): both deviations are positive, and (2.4) forces \(\epsilon(J)=0\), since \(154+12>161\). Put \(P=\operatorname{supp}\epsilon\), disjoint from \(J\). By (2.1), each \(d_2(j)\ge3\) and is even, hence at least four. Also \(\Delta_2=6,\Delta_6=5\).

This proves theorem 2, and (2.2) gives the claimed layer-four marginals.

## 5. Rigid deficit graphs at the boundary

Since the two degrees at \(J\) sum to at least eight, and all six units of \(D_2\) contribute at most one to that sum except the edge \(J\), one has \(\delta_J\ge2\). Endpoint deficits are at most three, so \(\delta_J=2\) or 3. If \(D_6(J)>0\), the corresponding antipodal pair has either type (2,1), (2,2), or (3,1), is unselected by the pair cuts, and has loss at least 11. This exceeds \(L\le5\). Thus \(D_6(J)=0\). Its total mass five is odd, and its odd-multiplicity edges have boundary \(J\). A single such edge would have to be \(J\), so there are at least three odd layer-six endpoints, costing at least three loss units.

If \(\delta_J=3\), the pair is unselected, with loss three, already leaving at most two for layer six, impossible. If \(\delta_J=2\) at an unselected pair its loss is at least four, again impossible. At a selected pair it must be a positive concentrated double (negative double loss eight). In particular \(g_J=1\) and \(u_J=0\).

The other four layer-two units must all be on edges between \(J\) and its complement, two at each endpoint (to reach even degrees at least four). Even degrees outside \(J\) leave exactly two patterns: two double edges, one incident to each label, or four unit edges forming a 4-cycle through the two labels. Indeed a row of two distinct unit edges requires the other row to contain the same two unit edges to cancel odd degrees; otherwise both rows are doubles. Four units would cost at least four plus the three layer-six odd endpoints. Thus there are two doubles. A layer-two double cannot share its antipodal pair with a nonzero layer-six deficit: the selected-pair cut forbids combined mass above two, and the free-pair types (2,1) and (2,2) have loss 11 and 16, already above the entire budget. Hence any free or negative double costs at least four on a pair disjoint from all layer-six odd endpoints, again impossible in addition to their three loss units. Consequently all three layer-two doubles are positive, with their antipodes having zero deficit by the \(h=1,d\le2\) cut. Their missing-pair labels are as asserted.

Now \(d_2(j)=4\) for \(j\in J\), and (2.1) gives \(d_6(j)=1\) and \(d_6(i)=d_2(i)+2\epsilon_i\) outside \(J\). This proves the support bound. If \(q=1\), \(L=3\) and the three layer-two pairs use no loss; every other loss must come from exactly three positive units at layer six. The remaining two mass units form one positive double: a free triple, negative unit, free unit or free double has too high a loss, and five positive units cost five. The three odd edges form a length-three path between the two labels in \(J\): they are a simple graph with exactly those two odd vertices, no \(J\) edge, and only three edges, so a connected path of three edges is forced (an additional nonempty even component needs at least three edges). The double cannot meet \(J\) since their deficit degrees are one.

Finally \(t=22,d_2(J)=8,\delta_J=2,g_J=1\); (2.4) yields \(154+3+(4-2)+2r_J\le161\), i.e. \(r_J\le1\). This finishes the proof.

## Next obligations

The remaining conditional twelve-pair boundary is now a sharply specified unbalanced layer system, with at most six deficit labels and only one type of weight-two deficit graph. An exact finite search can exploit this without assuming that every 33+42 packing has an empty-(3,1) pair. Review the new subset inequality and signs in (2.1)–(2.2) independently before promotion. The prior 31+44 and 32+43 exclusions and general \(A\le4p-41\) tradeoff are separate Agent28 results; this note independently reconstructs the conditional layer and norm premises only. No new external priority assertion or full solution is made.
