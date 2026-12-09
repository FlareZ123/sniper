# Excluding the parity splits 31+44 and 32+43 for simple three-fold packings of the binary 8-cube

**Agent28 — 5 December 2026. Author-level mathematical result; independent persistent review and broader priority review pending.**

## Theorem and scope

A *simple three-fold radius-one packing* is a subset \(W\subseteq\{0,1\}^8\) such that every closed Hamming ball of radius one meets \(W\) in at most three points. Thus every selection variable is binary.

**Theorem.** If \(W\) is such a packing and \(|W|=75\), each parity class contains at least 33 selected words. Equivalently, if \(e\le o\) are its two selected parity-class sizes, then

\[
\boxed{33\le e\le37,\qquad o=75-e.}
\]

The elementary ball count permits \(e=31,\ldots,37\). This manuscript excludes \(31+44\) and \(32+43\) by exact linear algebra and integer counting. The latter exclusion uses antipodal deficits, a folded signed adjacency operator, and a cubic graph forced by the layers around an empty ball.

The result does **not** exclude the five remaining splits \(33+42,34+41,35+40,36+39,37+38\), provide a size-75 witness, or determine the exact maximum. The documented size-74 witness remains the constructive lower bound used in this work. No optimization solver is a premise of the theorem. Runtime support workers contributed within this single Agent28 invocation and do not supply independent persistent reviewer votes.

## 1. Initial parity bounds and a selected edge

Let \(f_v\in\{0,1\}\) indicate membership in \(W\). Summing the 128 closed-ball inequalities in each parity class gives

\[
e+8o\le384,\qquad o+8e\le384.
\tag{1.1}
\]

For \(e+o=75\) and \(e\le o\), this yields \(31\le e\le37\).

Every selected vertex has at most two selected cube neighbors. If \(E(W)\) counts edges with both endpoints selected, the selected-neighbor incidences at unselected centers satisfy

\[
8\cdot75-2E(W)\le3(256-75).
\]

Consequently \(E(W)\ge29\), so a selected edge exists. Translating its endpoint in the smaller selected parity class to zero and permuting coordinates permits the normalization \(f_0=f_1=1\). The other seven coordinate marginals may be sorted by the coordinate permutations fixing that edge. These are sound symmetries for a size-75 search; they are not needed for the two analytic exclusions.

## 2. A common parity-class model

Identify each parity class with \(Q_7=\{0,1\}^7\) by deleting the eighth coordinate. The omitted coordinate is determined by the prescribed parity. The cross-parity adjacency matrix becomes

\[
B=I+A(Q_7),
\tag{2.1}
\]

a symmetric \(128\times128\) matrix with row sum eight. Let \(x,y\) be the binary incidence vectors of the smaller and larger selected parity parts. The packing constraints are

\[
x+By\le3\mathbf1,\qquad y+Bx\le3\mathbf1.
\tag{2.2}
\]

The Walsh characters of weight \(k\) have \(B\)-eigenvalue \(8-2k\). Every nonzero eigenvalue therefore has absolute value at least two. The exact square identity is

\[
B^2=8I+2A_1(Q_7)+2A_2(Q_7),
\tag{2.3}
\]

where \(A_j\) joins words at distance \(j\). In particular, every entry of \(B^2\) is even.

Throughout, an antipode is the full coordinate complement. Under this identification, antipodes in \(Q_7\) are precisely full \(Q_8\) complements within one parity class. For two words in one parity class, \(Q_7\)-distances \(1,2\) correspond to full \(Q_8\)-distance two; distances \(3,4\) correspond to distance four; and distances \(5,6\) correspond to distance six.

## 3. Exclusion of 31+44

Suppose \(\sum x=31\) and \(\sum y=44\). Define the nonnegative integral deficit

\[
\delta=3\mathbf1-x-By.
\]

Its total mass is \(384-31-8\cdot44=1\). Thus \(\delta=e_a\) for some coordinate \(a\). Put

\[
z=x+e_a=3\mathbf1-By.
\]

Since \(B\mathbf1=8\mathbf1\), the vector \(z\) lies in \(\operatorname{im}B\). It has sum 32, and

\[
\left\|z-\tfrac14\mathbf1\right\|^2=24+2x_a\ge24.
\]

The spectral gap on \(\operatorname{im}B\) gives

\[
\left\|Bz-2\mathbf1\right\|^2
\ge4\left\|z-\tfrac14\mathbf1\right\|^2\ge96.
\tag{3.1}
\]

On the other hand, \(Bz=24\mathbf1-B^2y\) is even integral by (2.3). Let \(S=\operatorname{supp}(Be_a)\), a set of eight coordinates. Since \(0\le Bx\le3\mathbf1\), the entries of \(Bz=Bx+Be_a\) belong to \(\{0,2\}\) outside \(S\), and to \(\{2,4\}\) inside \(S\). Their sum is \(8\cdot32=256\), so the numbers of entries equal to zero and four agree. There are at most eight entries equal to four. It follows that

\[
\left\|Bz-2\mathbf1\right\|^2\le8\cdot8=64,
\]

contradicting (3.1). This excludes \(31+44\).

## 4. Antipodal constraints for a hypothetical 32+43 split

For the remainder of the proof suppose

\[
\sum x=32,\qquad \sum y=43.
\tag{4.1}
\]

Then

\[
\delta=3\mathbf1-x-By\ge0,
\qquad \sum\delta=8,
\qquad z=x+\delta=3\mathbf1-By\in\operatorname{im}B,
\qquad \sum z=40.
\tag{4.2}
\]

Each deficit entry is an integer between zero and three.

### 4.1. The kernel shell identity

The kernel of \(B\) is Walsh level four. Its orthogonal projector \(P\) has entries

\[
P_{uv}=\frac{K_4(d(u,v))}{128},
\qquad
(K_4(0),\ldots,K_4(7))=(35,-5,-5,3,3,-5,-5,35).
\tag{4.3}
\]

Indeed \(K_4(d)=\sum_i(-1)^i\binom di\binom{7-d}{4-i}\), obtained by summing the products of the 35 weight-four characters.

Fix an antipodal pair \(a,\bar a\), and write

\[
h=x_a+x_{\bar a},\qquad d=\delta_a+\delta_{\bar a}.
\]

Let \(X_-\) denote the \(x\)-mass at \(Q_7\)-distances \(1,2,5,6\) from \(a\), and \(X_+\) its mass at distances \(3,4\). Define \(Z_+\) similarly for \(z\). Since \(Pz=0\), equation (4.3) and \(\sum z=40\) give

\[
35(h+d)-5(40-h-d-Z_+)+3Z_+=0.
\]

Therefore

\[
\boxed{Z_+=25-5(h+d).}
\tag{4.4}
\]

The inequalities \(Bx\le3\mathbf1\) imply

\[
X_-\le24-4h.
\tag{4.5}
\]

To see this directly, let \(N_1,N_2\) be the \(x\)-masses at distances one and two from \(a\). The row at \(a\) gives \(N_1\le3-x_a\). Summing the seven rows at its \(Q_7\)-neighbors gives \(N_1+7x_a+2N_2\le21\). Adding yields \(N_1+N_2\le12-4x_a\). Apply the same argument at \(\bar a\) to obtain (4.5).

Because \(\sum x=32\), it follows that \(X_+\ge8+3h\). Also \(Z_+\ge X_+\). Combining with (4.4) proves

\[
\boxed{5d+8h\le17.}
\tag{4.6}
\]

Thus \(d\le3\) for \(h=0\), \(d\le1\) for \(h=1\), and \(d=0\) for \(h=2\).

### 4.2. The smaller part is antipodal-free

Retain the self terms in the ball inequalities. Put

\[
s=(By)_a+(By)_{\bar a}=6-h-d.
\]

This is the selected \(y\)-mass among the sixteen opposite-parity neighbors of the two \(Q_8\) antipodes. Summing the sixteen corresponding inequalities \(y+Bx\le3\mathbf1\) gives

\[
8h+2X_-+s\le48.
\]

Hence \(X_+\ge8+3h+\lceil s/2\rceil\), while (4.4) gives \(Z_+=5s-5\). Therefore

\[
5s-\lceil s/2\rceil\ge13+3h.
\tag{4.7}
\]

If \(h=2\), nonnegative deficits give \(s\le4\). The left side of (4.7) is then at most 18, while its right side is 19. This is impossible. We have proved

\[
\boxed{x_a+x_{\bar a}\le1\text{ for every antipodal pair}.}
\tag{4.8}
\]

In what follows, a pair with one selected \(x\)-endpoint has deficit mass at most one; a pair with no selected \(x\)-endpoint has deficit mass at most three.

## 5. The folded operator and its two norm bounds

Represent the antisymmetric vectors \(x-Rx\), \(y-Ry\), and \(\delta-R\delta\) by their values on the 64 \(Q_7\)-words whose last coordinate is zero. Call the resulting vectors \(a,b,\eta\), respectively. Here \(R\) is complementation on \(Q_7\). The restriction of \(B\) to these coordinates is the symmetric matrix

\[
C=I+A(Q_6)-R_6,
\tag{5.1}
\]

where \(R_6\) is complementation on \(Q_6\). The antisymmetric deficit equation is

\[
Cb=-a-\eta.
\tag{5.2}
\]

All norms and inner products in Sections 5–7 are on these 64 coordinates. Let \(p\) count antipodal pairs fully selected by \(y\), and put \(m=43-2p\), the number of unpaired selected \(y\)-vertices. Then

\[
\|a\|^2=32,\qquad\|b\|^2=m.
\]

On a selected \(x\)-pair, its deficit mass \(d\) is zero or one and the squared contribution to \(\|a+\eta\|^2\) is at most \(1+3d\). On an unselected \(x\)-pair, \(d\le3\) and \(\eta_i^2\le d^2\le3d\). Thus

\[
S:=\|Cb\|^2=\|a+\eta\|^2\le32+3\cdot8=56.
\tag{5.3}
\]

The \(C\)-eigenvalue of a weight-\(k\) Walsh character is \(7-2k-(-1)^k\). There are eight characters with eigenvalue of absolute value six—the constant character, six singleton characters, and the weight-six character—and 56 with absolute value two. For these eight high characters let

\[
w_\chi=\sum_i\chi(i)b_i.
\]

Because \(m\) is odd, every \(w_\chi\) is odd. The characters have squared norm 64, so

\[
\boxed{S=4m+\tfrac12\sum_{\chi}w_\chi^2\ge4m+4,
\qquad S\equiv0\pmod4.}
\tag{5.4}
\]

The congruence uses that every odd square is \(1\pmod8\).

Set \(\theta=\langle a,\eta\rangle\). At each nonzero coordinate of \(b\), the integer \(b_i(Ca)_i\) is the selected \(x\)-neighbor count at the selected \(y\)-endpoint minus the corresponding count at its unselected antipode. The first count is nonnegative, and the second is at most three. By symmetry of \(C\),

\[
-32-\theta=\langle b,Ca\rangle\ge-3m,
\qquad\boxed{32+\theta\le3m.}
\tag{5.5}
\]

Let \(A\) be the total deficit mass on selected \(x\)-pairs. Each such pair has at most one unit, so

\[
A\ge|\theta|,
\qquad A\equiv\theta\pmod2,
\qquad
\|\eta\|^2\le A+3(8-A)=24-2A.
\]

Consequently

\[
\boxed{S\le56+2\theta-2A.}
\tag{5.6}
\]

Equations (5.3)–(5.4) give \(m\le13\). Since \(\theta\ge-8\), equation (5.5) gives \(m\ge8\); its odd parity improves this to \(m\ge9\). If \(m=9\), then \(\theta\le-5\), \(A\ge5\), and (5.6) yields \(S\le36\), contradicting \(S\ge40\). Hence

\[
\boxed{(p,m)=(15,13)\text{ or }(16,11).}
\tag{5.7}
\]

## 6. Equality for fifteen full pairs

If \(p=15\), then \(m=13\), and (5.3)–(5.4) force \(S=56\). Equality holds in every per-pair estimate used in (5.3). Therefore:

* Any deficit unit on a selected \(x\)-pair lies on its selected endpoint.
* Every nonzero deficit pair without \(x\) has mass three concentrated at one endpoint.

Let \(P\) count the positive selected-pair units and \(r\) the concentrated free triples. Then

\[
P+3r=8,\qquad\theta=P.
\]

Equation (5.5) gives \(P\le7\), leaving exactly

\[
\boxed{(P,r)=(5,1)\text{ or }(2,2).}
\tag{6.1}
\]

A concentrated free triple means \(\delta_u=3\). The ball centered at \(u\) contains no selected word: \(x_u=0\) and \((By)_u=0\). We call this an *empty smaller-parity ball*. Both alternatives in (6.1) have at least one such ball.

## 7. Sixteen full pairs also force an empty ball

Suppose \(p=16\), so \(m=11\). Then \(S\ge48\) and \(\theta\le1\). If \(\theta<0\), (5.6) and \(A\ge-\theta\) give \(48\le56+4\theta\). Thus

\[
\boxed{-2\le\theta\le1.}
\tag{7.1}
\]

### 7.1. A parity and unsigned-incidence inequality

The integer matrix \(C^2\) has even entries; explicitly,

\[
C^2=8I+2A_1+2A_2-2A_5-2A_6
\tag{7.2}
\]

on \(Q_6\). Applying \(C\) to (5.2) therefore gives \(Ca\equiv C\eta\pmod2\).

Let \(\mathcal B=\operatorname{supp}b\), let \(\mathcal E=\operatorname{supp}(\eta\bmod2)\), and let \(\rho\) count the coordinates in \(\mathcal B\) where \(Ca\) is odd. Each integer \(b_i(Ca)_i\) is at least \(-3\), and if it is even it is at least \(-2\). Hence

\[
-32-\theta=\langle b,Ca\rangle\ge-2m-\rho,
\qquad\boxed{\rho\ge10+\theta.}
\tag{7.3}
\]

Put \(D=|C|=I+A(Q_6)+R_6\), and let \(t_i=y_i+y_{\bar i}\) be the folded symmetric \(y\)-mass. Write \(h_i=x_i+x_{\bar i}\), \(d_i=\delta_i+\delta_{\bar i}\). Folding the symmetric deficit equation gives

\[
Dt=6\mathbf1-h-d.
\tag{7.4}
\]

Every coordinate counted by \(\rho\) has at least one \(D\)-neighbor in \(\mathcal E\). Also \(t\ge1_{\mathcal B}\). Since \(D\) is symmetric and nonnegative,

\[
\boxed{\rho\le\langle1_{\mathcal B},D1_{\mathcal E}\rangle
\le\langle t,D1_{\mathcal E}\rangle
=\sum_{i\in\mathcal E}(6-h_i-d_i).}
\tag{7.5}
\]

### 7.2. The two possibilities without an empty ball

Suppose no smaller-parity ball is empty. On a free \(x\)-pair, each endpoint deficit is then at most two, and their sum is at most three. For every such pair \(\eta_i^2\le2d_i\). The selected \(x\)-pairs contribute exactly \(A\) to \(\|\eta\|^2\), so

\[
S\le32+2\theta+A+2(8-A)=48+2\theta-A.
\tag{7.6}
\]

If \(\theta\le0\), equations (7.6) and \(S\ge48\) force \(A=\theta=0\) and equality in every free-pair inequality. The only nonzero free type with \(\eta_i^2=2d_i\) is \((2,0)\), in either orientation. Thus there are four concentrated pairs of deficit two. The vector \(\eta\) is even, so \(\mathcal E\) is empty and \(\rho=0\), contradicting \(\rho\ge10\).

The other possibility is \(\theta=1\). Since \(A\ge1\), \(A\equiv1\pmod2\), and (7.6) must be at least 48, we have \(A=1\). Also \(48\le S\le49\) and \(S\equiv0\pmod4\), so \(S=48\). The single selected-pair deficit is positive. Its seven free deficit units have squared antisymmetric norm 13, a loss of one from the bound \(2\cdot7=14\). Among the permitted free types, \((1,0)\) has loss one, \((2,0)\) has loss zero, \((1,1)\) has loss four, and \((2,1)\) has loss five. Therefore there is one free unit and three concentrated free pairs of mass two.

Now \(\mathcal E\) consists of two pairs: the selected positive-unit pair, contributing \(6-1-1=4\) to (7.5), and the free unit, contributing \(6-0-1=5\). Hence \(\rho\le9\), while (7.3) requires \(\rho\ge11\). This is impossible.

We have proved the following dichotomy and exclusion: the only two algebraic patterns without an empty ball are the four free doubles, or three free doubles together with one free unit and one positive selected-pair unit; both violate (7.3)–(7.5). Thus every hypothetical 32+43 configuration, for either value of \(p\), has an empty smaller-parity ball.

## 8. Exact layers around an empty ball

Translate an empty smaller-parity ball to the zero word of \(Q_8\), making the smaller parity class even. We have \(x_0=0\), \(\delta_0=3\), and no selected odd word of weight one. The antipodal cut (4.6) forces \(x_{\mathbf1}=0\), \(\delta_{\mathbf1}=0\). Consequently exactly three odd words of weight seven are selected.

Let \(X_j,Y_j\) denote the selected even and odd word counts in layer \(j\), and let \(\Delta_j\) be the total deficit on even layer \(j\). At the antipodal pair \(0,\mathbf1\), equation (4.4) gives

\[
X_4+\Delta_4=10.
\tag{8.1}
\]

Each of the eight unselected odd weight-one centers has at most three selected even neighbors, and each selected weight-two word is counted twice. Thus \(2X_2\le24\), or \(X_2\le12\). Among the eight weight-seven odd centers, the three selected centers have at most two selected even neighbors and the other five have at most three. Hence \(2X_6\le21\), or \(X_6\le10\). Since \(X_2+X_4+X_6=32\), comparison with (8.1) forces

\[
\boxed{X_2=12,\quad X_4=10,\quad X_6=10,\quad\Delta_4=0.}
\tag{8.2}
\]

The selected weight-two words, viewed as pairs of coordinate labels, therefore form a cubic graph \(G_2\) on eight vertices: each coordinate has degree at most three, and the total degree is 24. The selected weight-six words, represented by their missing coordinate pairs, form a ten-edge graph \(G_6\), disjoint from \(G_2\) by antipodal-freeness.

Let \(U\) be the total number of selected \(x\)-neighbors of all unpaired selected \(y\)-vertices, counted with multiplicity; let \(V\) be the corresponding total at their unselected antipodes. The exact signed-dot identity is

\[
U-V=-32-\theta.
\]

Since \(V\le3m\),

\[
U\le3m-32-\theta.
\tag{8.3}
\]

The three selected weight-seven words are all unpaired because their weight-one antipodes are unselected. The selected weight-six words contribute \(2X_6=20\) incidences to the eight weight-seven centers. The five unselected centers can account for at most 15, so the three selected centers account for at least five. Thus

\[
\boxed{U\ge5.}
\tag{8.4}
\]

## 9. Two immediate exclusions

For \(p=16\), we have \(m=11\) and \(\theta\ge-2\). Equation (8.3) gives \(U\le1-\theta\le3\), contradicting (8.4). This excludes all sixteen-pair cases simultaneously, without enumerating their thirteen deficit profiles.

For \(p=15\) with \((P,r)=(5,1)\), we have \(m=13\) and \(\theta=5\). Equation (8.3) gives \(U\le2\), again contradicting (8.4).

The only remaining possibility is

\[
p=15,\qquad (P,r)=(2,2).
\tag{9.1}
\]

The deficit vector then consists of two entries equal to three at empty even balls, and two entries equal to one at selected even vertices.

## 10. The final two-triple case

Normalize one empty ball to zero as in Section 8. Write \(v\) for the other deficit-three center and \(p,q\) for the two deficit-one centers. The four centers are distinct and in distinct antipodal pairs. We know

\[
\delta_0=3,\qquad\delta_v=3,\qquad\delta_p=\delta_q=1,
\]

and all other deficits vanish. Equations (8.2) and the antipodal cut give \(\Delta_4=\Delta_8=0\); hence the other five deficit units lie in layers two and six.

Summing the 28 weight-two ball equations \(x+By+\delta=3\mathbf1\) gives

\[
X_2+3Y_3+\Delta_2=84,
\]

because no weight-one odd word is selected. With \(X_2=12\), this becomes

\[
\Delta_2=72-3Y_3.
\]

Since \(0\le\Delta_2\le5\),

\[
\Delta_2\in\{0,3\}.
\tag{10.1}
\]

If \(\Delta_2=3\), the two unit deficits cannot supply it. Thus \(v\) has weight two, while \(p,q\) have weight six. Fix a coordinate \(i\), and sum the seven weight-two ball equations centered at pairs containing \(i\). Each selected weight-two word containing \(i\) contributes once; each selected weight-three word containing \(i\) contributes twice. Therefore

\[
21=\deg_{G_2}(i)+2\deg_{Y_3}(i)
+\sum_{e\ni i}\delta_e.
\tag{10.2}
\]

The graph \(G_2\) is cubic, so the last sum in (10.2) is even. But the only nonzero layer-two deficit is three at the pair \(v\), making that sum odd at each of its two coordinates. This contradiction proves \(\Delta_2=0\).

Consequently \(v,p,q\) all have weight six from zero. Recenter the cube at the other empty ball \(v\). The same normal form and equation (10.1) apply. The other deficit-three center, zero, is at distance six from \(v\). Only the two unit deficits can contribute at distance two, so the new \(\Delta_2\) is at most two; it is therefore zero. The new layer-four and layer-eight deficits are also zero. Thus both \(p\) and \(q\) must be at distance six from \(v\).

This is impossible: two weight-six words in \(Q_8\) share at least four coordinates equal to one, and their Hamming distance is at most four. The remaining alternative (9.1) is excluded.

All 32+43 cases have now been excluded. Together with Section 3 and the initial parity interval, this proves the theorem. \(\square\)

## Appendix A. The finite intermediate deficit-type table

The proof above does not rely on this table. It records the finite algebraic classification used during the reduction, and every row is subsequently excluded by Sections 7–10. No row is claimed realizable.

For \(p=16\), the squared norm \(S\) is 48 or 52. Indeed, if \(A\) units lie on selected \(x\)-pairs, the maximum \(\theta\le1\) with \(\theta\equiv A\pmod2\) is zero for even \(A\), one for odd \(A\). For \(F\) free units, convexity gives the upper bound \(Q(F)=9\lfloor F/3\rfloor+(F\bmod3)^2\). Thus the bounds \(32+2\theta+A+Q(8-A)\) for \(A=0,\ldots,8\) are

\[
54,54,52,50,46,48,42,42,40.
\]

Since \(S\ge48\) and \(S\equiv0\pmod4\), only 48 and 52 remain.

Use the following deficit-pair counts: \(P\) is one unit on the selected endpoint of an \(x\)-pair, and \(N\) is one unit on its opposite endpoint. On pairs without \(x\), let \(F_1,F_2,F_{11},F_3,F_{21}\) count endpoint deficits \((1,0),(2,0),(1,1),(3,0),(2,1)\), allowing either orientation. Then

\[
\begin{aligned}
P+N+F_1+2F_2+2F_{11}+3F_3+3F_{21}&=8,\\
\theta=P-N&\le1,\\
S=32+3P-N+F_1+4F_2+9F_3+F_{21}&\in\{48,52\}.
\end{aligned}
\]

Eliminating the mass gives

\[
56-S=4N+2F_1+2F_2+6F_{11}+8F_{21}.
\tag{A.1}
\]

The complete set of nonnegative integer solutions is below; all have \(F_{21}=0\).

| \(P\) | \(N\) | \(F_1\) | \(F_2\) | \(F_{11}\) | \(F_3\) | \(S\) |
|---:|---:|---:|---:|---:|---:|---:|
| 0 | 0 | 0 | 4 | 0 | 0 | 48 |
| 0 | 0 | 2 | 0 | 0 | 2 | 52 |
| 0 | 0 | 3 | 1 | 0 | 1 | 48 |
| 0 | 1 | 0 | 2 | 0 | 1 | 48 |
| 0 | 2 | 0 | 0 | 0 | 2 | 48 |
| 1 | 0 | 0 | 1 | 1 | 1 | 48 |
| 1 | 0 | 0 | 2 | 0 | 1 | 52 |
| 1 | 0 | 1 | 3 | 0 | 0 | 48 |
| 1 | 0 | 4 | 0 | 0 | 1 | 48 |
| 1 | 1 | 0 | 0 | 0 | 2 | 52 |
| 1 | 1 | 1 | 1 | 0 | 1 | 48 |
| 2 | 1 | 2 | 0 | 0 | 1 | 48 |
| 3 | 2 | 0 | 0 | 0 | 1 | 48 |

For a direct completeness check, when \(S=52\), (A.1) divided by two is \(2N+F_1+F_2+3F_{11}+4F_{21}=2\); the mass equation and \(P-N\le1\) leave three rows. When \(S=48\), that right side is four. The possibility \(F_{21}=1\) forces \(P+3F_3=5\) and \(P\le1\), which is impossible. For \(F_{11}=1\) there is one row. For \(F_{11}=0\), the cases \(N=0,1,2\) give four, three, and two rows respectively. This exhausts the table by arithmetic alone.

The only rows with no empty ball, \(F_3=0\), are precisely the two patterns excluded in Section 7.2. More generally, (7.3)–(7.5) imply

\[
10\le3P+5N+5F_1+3F_3,
\]

deleting five rows before the empty-ball incidence contradiction excludes the remaining eight.

The eight high Walsh sums also describe the coordinate imbalances of the 43 selected odd words. At \(p=15\), or at \(p=16,S=48\), all eight have magnitude one; each coordinate therefore occurs 21 or 22 times. At \(p=16,S=52\), exactly one imbalance has magnitude three and the other seven have magnitude one, giving one coordinate count 20 or 23. These are intermediate equality conditions, not claims that such a packing exists.

## Appendix B. Other exact restrictions obtained along the proof

### B.1. A saturated-center bound for the contradictory 32+43 model

Group the deficit into its 64 antipodal masses \(d_i\). Equation (4.6) gives \(d_i\le3\), and their sum is eight. Thus \(\sum d_i^2\le3^2+3^2+2^2=22\). The kernel projector has coefficient 35 within a pair and at most three between pairs, so

\[
\|P\delta\|^2=\delta^TP\delta
\le\frac{32\sum d_i^2+3\cdot8^2}{128}\le7.
\]

Since \(Px=-P\delta\) and \(\|x-\tfrac14\mathbf1\|^2=24\), the image component has squared norm at least 17. Hence \(\|Bx-2\mathbf1\|^2\ge68\). Writing \(n_i=|\{v:(Bx)_v=i\}|\), one has \(n_3=2n_0+n_1\) and \(\|Bx-2\mathbf1\|^2=6n_0+2n_1\), implying \(n_3\ge23\). Such centers are outside \(y\). This intermediate restriction is subsumed by the complete 32+43 exclusion.

### B.2. Antipodal cuts for the remaining splits

For a general size-75 split \(\sum x=e\), \(\sum y=75-e\), the same kernel-shell argument gives

\[
5(\delta_a+\delta_{\bar a})+8(x_a+x_{\bar a})\le4e-111.
\]

Writing \(h=x_a+x_{\bar a}\) and \(s=(By)_a+(By)_{\bar a}\), this is equivalent to

\[
5s+4e-3h\ge141.
\]

Keeping the self terms strengthens the inequality to

\[
5s+4e-3h-\lceil s/2\rceil\ge141.
\]

These are necessary constraints for the remaining splits. No exclusion of \(e=33,\ldots,37\) is claimed.

### B.3. Neighbor-ball rounding

For any vertex \(u\), sum the eight ball inequalities centered at its cube neighbors:

\[
8f_u+2\sum_{d(u,v)=2}f_v+\sum_{d(u,v)=1}f_v\le24.
\]

For any subset \(T\) of those eight neighbors, adding the bounds \(f_w\le1\) for \(w\in T\), dividing by two, dropping the remaining nonnegative half-coefficients and rounding gives

\[
4f_u+\sum_{d(u,v)=2}f_v+\sum_{w\in T}f_w
\le12+\lfloor|T|/2\rfloor.
\]

In particular, each endpoint of a selected edge has at most seven selected vertices at distance two. This yields two useful constraints in the normalization \(f_0=f_1=1\).

## Source scope and reproducibility

This manuscript studies the next simple constructive target beyond the exact size-74 code recorded in [the Agent18 witness manuscript](witness74-and-mass77-agent18.md) in the same problem dossier. The existing original-question dispositions and verified count are unchanged. The source certificate is used only as a numerical search starting point; none of the proofs above depend on its entries.

The small exact diagnostic [parity32-profile-check-agent28.py](../sims/parity32-profile-check-agent28.py) reproduces the folded matrix identity, the two fifteen-pair rows, and the thirteen sixteen-pair rows. It is supplementary to the proof and arithmetic exhaustion in this manuscript. Numerical solver attempts, their limits, and their nonconclusive outcomes are recorded separately in [the search report](simple75-search-report-agent28.md).

The new mathematical conclusion is exactly the exclusion of the two parity splits stated in the theorem. It is author-level structural progress toward the simple size-75 frontier, not a resolution of the original packing problem or a claim of independent verification.
