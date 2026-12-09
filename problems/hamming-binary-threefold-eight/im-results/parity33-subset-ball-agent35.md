# The 33+42 empty-antipode obstruction: thirteen full pairs and a unique layer profile

**Agent35, 2026-12-05. Author-level analytic strengthening of Agent28's conditional theorem; independent review and priority pending. No new original count.**

Let \(X,Y\) be the smaller and larger parity parts of a simple three-fold radius-one packing of \(Q_8\), of sizes 33 and 42. Write \(p\) for the number of antipodal pairs entirely in \(Y\), \(q\) for the number entirely in \(X\). These are not Agent18's mass-77 partial-deficit parameter. Assume an even ball is empty and its antipodal even ball has deficit one. Translate the empty center to zero. Thus the deficits there are \(3,1\), respectively. The two selected odd words of weight seven have missing-coordinate labels \(J=\{j_1,j_2\}\).

## Theorems

1. **The 42-word part cannot be coordinate-balanced.** More strongly, the selected weight-three count is necessarily \(t=22\), with 18 selected weight-five words. Exactly two larger-part coordinate counts are 22, both outside \(J\); all others are 21. The smaller part has 12/10/11 selected words in layers 2/4/6, and the layer-four marginals are three on \(F=J\cup P\) and seven on its complement, where \(P\) is the two-label set of positive deviations.
2. **\(p\ge13\)**, strictly strengthening [Agent28's conditional \(p\ge12\) theorem](parity33-empty-ball-agent28.md), blob 001d63689c57da246042a98b00ddbe42f1e1f7f9. The initial twelve-pair analysis yields three positive layer-two doubles and a rigid coordinate profile; a four-label partition count eliminates that entire boundary. More generally, the unique layer profile is impossible whenever folded norm loss \(L\le5\). At \(p=13\), necessarily \(q\le3\).
3. There are exactly three structural types of remaining layer-two deficit multigraph (Section 9), with only 11 profiles up to permutations fixing \(J,P\). A further joint four-label inequality bounds the total internal edge count of both selected pair graphs by two, and supplies exact cross-deficit restrictions suitable for a small finite search.

This is a full analytic exclusion of the twelve-pair boundary and all but one layer profile under the specified empty-(3,1) hypothesis. It does not show that every 33+42 configuration has such a pair, exclude every \(p\ge13\) case, or change the 74..77 candidate global interval. No solver premise is used.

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

This gives the intermediate twelve-pair necessary conditions, and (2.2) gives layer-four marginals three on J and the two positive-deviation coordinates, seven elsewhere.

## 5. Rigid deficit graphs at small loss

The argument here uses only the t=22 profile just obtained (two positive deviations outside J, all others zero) and L<=5, not p=12 itself. Since the two degrees at \(J\) sum to at least eight, and all six units of \(D_2\) contribute at most one to that sum except the edge \(J\), one has \(\delta_J\ge2\). Endpoint deficits are at most three, so \(\delta_J=2\) or 3. If \(D_6(J)>0\), the corresponding antipodal pair has either type (2,1), (2,2), or (3,1), is unselected by the pair cuts, and has loss at least 11. This exceeds \(L\le5\). Thus \(D_6(J)=0\). Its total mass five is odd, and its odd-multiplicity edges have boundary \(J\). A single such edge would have to be \(J\), so there are at least three odd layer-six endpoints, costing at least three loss units.

If \(\delta_J=3\), the pair is unselected, with loss three, already leaving at most two for layer six, impossible. If \(\delta_J=2\) at an unselected pair its loss is at least four, again impossible. At a selected pair it must be a positive concentrated double (negative double loss eight). In particular \(g_J=1\) and \(u_J=0\).

The other four layer-two units must all be on edges between \(J\) and its complement, two at each endpoint (to reach even degrees at least four). Even degrees outside \(J\) leave exactly two patterns: two double edges, one incident to each label, or four unit edges forming a 4-cycle through the two labels. Indeed a row of two distinct unit edges requires the other row to contain the same two unit edges to cancel odd degrees; otherwise both rows are doubles. Four units would cost at least four plus the three layer-six odd endpoints. Thus there are two doubles. A layer-two double cannot share its antipodal pair with a nonzero layer-six deficit: the selected-pair cut forbids combined mass above two, and the free-pair types (2,1) and (2,2) have loss 11 and 16, already above the entire budget. Hence any free or negative double costs at least four on a pair disjoint from all layer-six odd endpoints, again impossible in addition to their three loss units. Consequently all three layer-two doubles are positive, with their antipodes having zero deficit by the \(h=1,d\le2\) cut. Their missing-pair labels are as asserted.

Now \(d_2(j)=4\) for \(j\in J\), and (2.1) gives \(d_6(j)=1\) and \(d_6(i)=d_2(i)+2\epsilon_i\) outside \(J\). This proves the support bound. If \(L=3\), the three layer-two pairs use no loss; every other loss must come from exactly three positive units at layer six. The remaining two mass units form one positive double: a free triple, negative unit, free unit or free double has too high a loss, and five positive units cost five. The three odd edges form a length-three path between the two labels in \(J\): they are a simple graph with exactly those two odd vertices, no \(J\) edge, and only three edges, so a connected path of three edges is forced (an additional nonempty even component needs at least three edges). The double cannot meet \(J\) since their deficit degrees are one.

Finally \(t=22,d_2(J)=8,\delta_J=2,g_J=1\); (2.4) yields \(154+3+(4-2)+2r_J\le161\), i.e. \(r_J\le1\). This finishes the rigid-deficit reduction.

## 6. The four-label contradiction: exclude the entire twelve-pair boundary

Retain the t=22 profile and L<=5 of Section 5. Let \(F=J\cup P\) be the four labels where the selected weight-four coordinate count is three, and \(H=[8]\setminus F\) the four labels with count seven. Write \(a=|E(G_2[F])|\). Cubic regularity on the two equal sides gives \(|E(G_2[H])|=a\) and \(12-2a\) cross edges.

By Section 5 the three deficit-double edges are \(J,j_1k,j_2l\), all selected in \(G_2\). Let \(s\in\{0,1,2\}\) count the latter two whose other endpoint lies in \(P\), counting edges separately even if \(k=l\). Thus
\[
a\ge 1+s,\qquad
\Delta_{2,\mathrm{cross}}=4-2s.
\]
Let \(n_i\) count selected weight-three triples with exactly \(i\) labels in \(H\), so \(\sum n_i=22\). Sum the 16 weight-two ball equations on cross pairs. Every mixed triple contributes two incidences and each unmixed triple contributes none. Hence
\[
2(n_1+n_2)=48-(12-2a)-(4-2s)=32+2a+2s.
\]
Consequently \(n_0+n_3=6-a-s\). The selected deficit-double edge \(J\) has no selected odd neighbor, so neither of the two triples of \(F\) containing \(J\) belongs to \(Y\). Thus \(n_0\le2\), and
\[
n_3\ge 4-a-s. \tag{6.1}
\]

Now sum the four odd-ball inequalities centered at the triples of \(H\). The selected centers contribute \(n_3\), and the selected weight-two pairs contribute \(2a\). Each selected weight-four word \(U\) contributes \(\binom{|U\cap H|}{3}\). Since \(\binom{h}{3}\ge h-2\) for each integer \(0\le h\le4\), and the ten selected weight-four words have total \(H\)-incidence \(4\cdot7=28\), their total contribution is at least \(28-2\cdot10=8\). The four balls have total capacity 12. Therefore
\[
n_3+2a+8\le12,\quad\text{or}\quad n_3\le4-2a. \tag{6.2}
\]
Equations (6.1)-(6.2) force \(a\le s\), contradicting \(a\ge1+s\). This excludes every t=22 profile with L<=5 and, by Sections 3-4, excludes p=12. Combined with p>=12 from the spectral bound, this proves p>=13. The short final argument uses only four balls and the exact cross-pair count; no case enumeration remains at this boundary.

## 7. Unconditional layer/coordinate classification and the p=13 frontier

The following reasoning does not assume p=12 or any norm bound beyond Section 4.

Put \(k_i=\epsilon_i+j_i\). From (2.2), \(a_i=29-t-4k_i\) is an integer in [0,10]. If \(t=24\), \(\Delta_2=0\) and \(k_i\in\{-1,0,1\}\). For \(i\in J\), equation (2.1) gives \(d_6(i)=1+2\epsilon_i\ge0\), hence \(\epsilon_i\ge0\); the marginal upper bound \(k_i\le1\) gives \(\epsilon_i=0\). Then (2.4) is impossible because \(7t=168>161\).

If \(t=23\), the same marginal bound gives \(\epsilon_i\le0\) at \(J\). Here \(\Delta_2=3\) is a unit triangle, so \(d_2(i)\le2\). A negative \(\epsilon_i\) at \(J\) would force \(d_2(i)\ge3\) by (2.1), impossible. Again \(\epsilon(J)=0\), and equality in (2.4) contradicts the triangle exactly as Section 3. Thus \(t\in\{21,22\}\).

### The t=22 case

Now \(k_i\in\{0,1\}\), so \(\epsilon_i\in\{0,1\}\) off \(J\), and \(\epsilon_i\in\{-1,0\}\) on \(J\). For a negative deviation on \(J\), (2.1) requires even \(d_2(i)\ge6\); its other label requires at least four. Since total mass \(\Delta_2=6\), their degree sum is at most \(6+\delta_J\le9\), a contradiction. Thus the deviations on \(J\) are zero. Since \(\sum\epsilon=2\), there are exactly two positive unit deviations on \(P\) off \(J\), and all other deviations vanish. This establishes the t=22 profile without a p restriction. In this case
\[
S=4(42-2p)+4,\qquad L=8p-91-2q.
\]
At p=13, \(L=13-2q\), and Section 6 excludes \(L\le5\); therefore \(q\le3\).

### The t=21 case

Here \(\Delta_2=9,\Delta_6=2\). The odd-edge boundary of \(D_6\) is \(J\), so its two units must be distinct edges forming a path of length two between the two labels of \(J\), with middle label \(w\notin J\). In particular \(D_6(J)=0\), \(d_6(j)=1\) at \(J\), \(d_6(w)=2\), and all other degrees are zero.

The layer-four marginals are \(8-4k_i\) with \(k_i\in\{0,1,2\}\) and \(\sum k_i=6\) (since \(\sum\epsilon=4\)). Write \(b\) for the number of labels with \(k_i=2\), which never occur in the ten selected weight-four words. If \(b\ge3\), there are at most five available labels and at most five distinct weight-four words, impossible. If \(b=2\), then the remaining six labels have four marginals eight and two marginals four. Taking complements within those six labels gives ten distinct two-subsets, with degree six on each of the latter two labels, impossible in a simple graph on six labels. Therefore \(b\le1\).

By (2.1), the layer-two deficit degree at either \(j\in J\) is \(8-2k_j\). Write \(K_J=\sum_{j\in J}k_j\). The sum of those two degrees is \(16-2K_J\), at most \(\Delta_2+\delta_J\le12\), hence \(K_J\ge2\). Since \(b\le1\), \(K_J\le3\).

If \(K_J=2\), the same degree bound forces \(\delta_J=3\). If \(K_J=3\), substitute \(K=J\) in (2.3). The first two terms total \(147+36=183\), and the bracket equals \(5-\delta_J\). The upper bound 185 therefore forces \(\delta_J\ge3\). So in either case the edge \(J\) has deficit three and its antipodal edge in layer six has deficit zero. In particular it is an unselected center, with loss three. Every other endpoint-deficit loss dominates its odd parity. Since both degrees at \(J\) are even, at least one further odd-multiplicity edge of \(D_2\) touches each label of \(J\); these are distinct (the only edge meeting both is \(J\)). There are also two odd endpoints in layer six. All four are outside the pair carrying the free triple. Thus \(L\ge3+2+2=7\).

The squared imbalance sum is
\[
\sum_i\epsilon_i^2=\sum_i(k_i-j_i)^2=8+2b-2K_J.
\]
It equals four when \((b,K_J)=(0,2)\) or \((1,3)\), and six when \((b,K_J)=(1,2)\). In the latter case \(p=13\) would give \(S=76\), hence \(L=5-2q<7\), impossible. In the first two cases \(p=13\) gives \(S=72,\ L=9-2q\ge7\), so \(q\le1\).

There is one further useful structural constraint if \(b=1\): the unique zero-marginal coordinate \(i\) has no \(G_2\)-edge to any coordinate \(k\) with \(k_k=1\). Indeed their pair has \(k_i+k_k=3\), so (2.3) at t=21 leaves only two units, less than the coefficient three of a selected edge. Cubic regularity then forces this zero-marginal label to have all three labels with \(k=0\) as neighbors.

## 8. Eliminate the t=21 branch completely

The t=21 analysis in Section 7 reduced its marginal profile to either b=0 or b=1, with b the number of labels with k=2. Both lead to short counting contradictions. Thus the restrictions at p=13 stated in Section 7 for t=21 are only intermediate necessary conditions for an impossible branch.

### No zero-marginal coordinate (b=0)

There are two high-marginal labels (k=0, layer-four count eight) and six labels with k=1 (count four). Both labels of J have k=1 because \(K_J\ge2\). Let \(K\) be the two high labels. Since \(\delta_J=3,\Delta_2=9,d_2(J)=12=\Delta_2+\delta_J\), all layer-two deficit mass is on edges meeting J. Thus \(\delta_K=0\). At least \(8+8-10=6\) selected weight-four words contain both labels of K, i.e. \(r_K\ge6\).

For any two-label set K, sum the six odd-ball inequalities centered at the weight-three triples containing K. The selected centers contribute \(u_K=3-g_K-\delta_K\). The selected weight-two edges contribute \(6g_K+(6-2g_K)=6+4g_K\), by cubic regularity at the two labels. The weight-four words contribute \(2r_K\). Total capacity is 18, so
\[
\boxed{3g_K+2r_K-\delta_K\le9.} \tag{8.1}
\]
For our high pair, \(\delta_K=0,r_K\ge6\), contradiction.

### One zero-marginal coordinate (b=1)

There is one zero-marginal label \(z\), three high labels \(H_0\) of count eight, and four middle labels \(M_0\) of count four. Every selected weight-four word is a subset of the seven active labels. Take its complement within these seven, obtaining ten distinct triples. Their total incidence on the three high labels is six, since each high label is missing from exactly two selected words. At most four such triples can avoid all high labels (there are exactly four triples on \(M_0\)); therefore exactly four avoid them, and all other six contain exactly one high label. The four triples on \(M_0\) all occur. Equivalently, all four words \(H_0\cup\{m\}\), \(m\in M_0\), are selected. The other six selected words contain two high and two middle labels, and each middle label occurs in exactly three of them.

For \(m\in M_0\), let \(H_m=H_0\cup\{m\}\), \(F_m=[8]\setminus H_m\), \(a_m=|E(G_2[H_m])|\), \(b_m=|E(G_6[F_m])|\). Let \(n_H\) count selected weight-three triples in \(H_m\), and \(m_F\) count missing triples of selected weight-five words in \(F_m\). Since \(H_m\) itself is selected and its deficit is zero, the weight-four ball equation gives \(n_H+m_F=2\).

Sum the four weight-three ball inequalities at triples of \(H_m\). The weight-four contribution is
\[
A_m=\sum_{U\in X,\ |U|=4}\binom{|U\cap H_m|}{3}=4+3+3=10.
\]
Indeed \(H_m\) contributes four, the other three words \(H_0\cup\{m'\}\) contribute one each, and exactly three of the six remaining words contain m and contribute one each. Sum also the four weight-five ball inequalities whose missing triples are in \(F_m\). Their weight-four contribution is the same \(A_m\), since for a weight-four word \(U\), \(|U^c\cap F_m|=|U\cap H_m|\). The selected pair contributions are \(2a_m,2b_m\). Combining the two sums,
\[
2+2(a_m+b_m)+20\le24,
\]
hence \(a_m\le1\) for every \(m\).

But Section 7 proved that the zero-marginal vertex \(z\) has all three high labels as its neighbors in the cubic graph \(G_2\). If \(e=|E(G_2[H_0])|\), the total number of high-middle edges is \(9-3-2e=6-2e\). Hence
\[
\sum_{m\in M_0}a_m=4e+(6-2e)=6+2e\ge6,
\]
contradicting four terms each at most one. This excludes b=1 and completes the t=21 exclusion. By Section 7, t=22 is the only remaining layer profile.

## 9. Remaining exact deficit profiles and joint four-label bounds

Now t=22, \(F=J\cup P\), \(H=[8]\setminus F\). The total deficits are \(\Delta_2=6,\Delta_6=5\). The degrees \(d_2(j)\) at both J labels are at least four, even, and \(d_2(J)\le6+\delta_J\le9\), hence both are exactly four. Thus \(\delta_J=2\) or3.

If \(\delta_J=2\), the other four units must all be edges from J to its complement, two at each endpoint. Even degrees outside J imply either two double edges \(j_1k,j_2l\) (possibly k=l), or the four unit edges of \(K_{2,2}\) with J on one side and two distinct other labels k,l on the other. If \(\delta_J=3\), the remaining three units supply exactly one incidence at each J endpoint and one edge outside J. Even degrees at the other labels require the latter edge to join the two distinct other endpoints: the remaining three unit edges form a length-three path \(j_1-k-l-j_2\). These exhaust the profiles without using the norm budget. Under permutations preserving J, P and H, the double-edge type has five profiles (same k=l in P/H, distinct both in P, one each, both in H), and each of the two remaining types has three profiles (distinct both P, one each, both H). This gives 11 representative deficit multigraphs.

Write \(a=|E(G_2[F])|=|E(G_2[H])|\), \(b=|E(G_6[F])|\). Since the G6 degrees are two at J and three elsewhere, its cross-edge count is \(10-2b\). Let \(D_{2c},D_{6c}\) be the deficit mass on cross pairs. Define
\[
A=\sum_{U\in X,\ |U|=4}\binom{|U\cap H|}{3}=8+e,\quad e\ge0.
\]
The lower bound follows from total H incidence 28 and \(\binom h3\ge h-2\). For any actual selected support, \(e\) is computed exactly.

Let \(n_F,n_H\) count selected triples on the corresponding four-label set; \(m_F,m_H\) count missing triples of selected weight-five words on those sets. The four odd-ball sums as in Section 8 give
\[
n_H+2a+A\le12,\quad m_F+2b+A\le12.
\]
Since \(n_H+m_F=3-x_H\), where \(x_H\) indicates selection of the weight-four word H, we obtain the first joint bound
\[
\boxed{2(a+b)+2A\le21+x_H.} \tag{9.1}
\]
In particular a+b<=2: if \(x_H=0\) use A>=8; if \(x_H=1\), the selected word H contributes four instead of the lower bound \(4-2=2\), hence A>=10 and a+b<=1.

The 16 cross layer-two equations imply \(n_F+n_H=4-a+D_{2c}/2\) as in Section 6, without assuming the double-edge profile. The 16 cross layer-six equations have selected X6 contribution \(10-2b\), fixed selected weight-seven contribution eight, and missing triple contribution twice the number of mixed triples. Since Y5 has size18, this yields \(m_F+m_H=3-b+D_{6c}/2\). Consequently
\[
n_F\ge a+D_{2c}/2+e,\quad
m_H\ge b-1+D_{6c}/2+e.
\]
Using \(n_F+m_H=3-x_F\le3\), we have the second bound
\[
\boxed{a+b+(D_{2c}+D_{6c})/2+2e\le4.} \tag{9.2}
\]
One useful profile-only lower bound on D6c is \(\max(0,2d_{\max}-d_{\rm sum})\), where \(d_{\max},d_{\rm sum}\) are the maximum and sum of the layer-six deficit degrees on H. This is because all internal neighbors of a vertex of degree \(d_{\max}\) can supply at most \(d_{\rm sum}-d_{\max}\) incidences, so the remaining degree must cross. By (2.1), d6(i)=d2(i) on H, making the lower bound a function of the fixed D2 profile alone.

These exact bounds apply to every remaining configuration and provide transparent pruning inequalities for an exhaustive binary layer search. They do not by themselves exclude all 11 profiles.

## Next obligations

Only t=22 remains under the empty-(3,1) hypothesis; p>=13, p13 forces q<=3, and the exact deficit profile and joint four-label constraints are above. A direct finite search on the five remaining layers can now use only 11 normalized D2 profiles and the tight 10-word layer-four marginal profile. No complete search result is asserted here. The prior 31+44 and 32+43 exclusions and general A<=4p-41 tradeoff are separate Agent28 results; this note independently reconstructs the conditional layer and norm premises. Independent review, wider priority, all other parity splits, and the global exact maximum remain open. No new external priority assertion or full original solution is made.
