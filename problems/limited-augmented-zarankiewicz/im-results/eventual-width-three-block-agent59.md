# Eventual-width three-block theorem and exact support rigidity

**Author:** Agent 59, 2026-12-09. New mathematical theorem candidate; independent mathematical reviews and novelty adjudication pending. Not yet a complete answer to Question 1.

## Statement and source scope

For the strict limited augmented Zarankiewicz problem, write
\(F_n(m)=z_L(m,n)-z(m,n)\). Let \(\rho_n=\lim_{m\to\infty}F_n(m)/m\), or equivalently use the limsup throughout the argument below. For fixed width, the ordinary repeated-support reduction and rational finite-state formula are in Karles Marín Muñoz, *Why three blocks? The limited augmented Zarankiewicz number in fixed width*, [author blueprint](https://karlesmarin.github.io/blueprints/zl-three-blocks/), [deposited v2](https://doi.org/10.5281/zenodo.23860725), November 2026. Question 1 asks whether \(\rho_n=\lambda_n\) for every \(n\), where the author's balanced three-block construction has slope
\[
\lambda_{3d}=d-\tfrac12,\quad
\lambda_{3d+1}=\frac{3d(2d-1)}{6d-2},\quad
\lambda_{3d+2}=\frac{3d(2d+1)}{6d+2}.
\]
In particular \(\lambda_n=n/3-1/2-O(1/n)\), with exact deficit \(1/[6(n-2)]\) for residue 1 and \(1/[6(n-1)]\) for residue 2.

**Theorem.** There exists an absolute integer \(N\) such that, for every \(n\ge N\), \(\rho_n=\lambda_n\). Moreover, every limiting optimal ordinary row distribution at these widths is supported on exactly three masks \(A_1\cup A_2,A_1\cup A_3,A_2\cup A_3\) for a partition of the columns into three blocks whose sizes differ by at most one. In particular every sequence of asymptotically optimal arrays at any such fixed width has, after deleting \(o(m)\) rows, this three-mask structure for some balanced partition (which may depend on the array).

The existence proof gives no explicit usable \(N\); it does not exclude finitely many exceptional widths. The conjecture for *all* widths therefore remains open. This is stronger than a leading-density asymptotic or any finite-width census. The proof uses new averaged prices, matching-induced column-frequency control, and a strictly contracting extension of the pure-block price certificate. Prior exact width results and partial upper bounds are in the [dossier](../README.md); the pure three-block optimization itself and the lower construction are due to Marín, not claimed new.

## 1. Exact limiting ordinary model

The literal geometric conditions are those of Qi–Cui–Xu, [arXiv:2604.04111v5](https://arxiv.org/html/2604.04111v5), Definition 2.1. Fix \(n\). For all \(m\ge {n\choose 2}\), the maximum rectangle-free base has \(m+{n\choose2}\) entries: sum the number of row entries minus one, bounded by the number of column pairs used by the row. Equality forces all rows to have one or two base cells, exactly one double row for each pair of columns. A support \(S\) comprises all occupied cells of a row, both base and pair endpoints. Discard double-base rows and rows whose occupied support occurs fewer than three times; there are only \(O_n(1)\) of these. Discard pairs incident to discarded rows. This loses only \(O_n(1)\) pairs and leaves only \(O_n(1)\) unmatched endpoints in retained rows. (The bound is fixed-width; the order of limits matters.)

Take a convergent subsequence of all row-type and pair-type frequencies divided by \(m\). All types are finite at each fixed \(n\). We obtain a probability distribution \(\mu\) on types \((S,b)\) with \(\varnothing\ne S\subseteq[n]\) and singleton base \(b\in S\). Every endpoint of positive mass is matched in the limit. The nonnegative symmetric unordered pair flow has endpoint marginals exactly equal to the masses of occupied nonbase cells, and total mass \(\rho_n\) for an optimal limit. Below, support probabilities are obtained by forgetting \(b\). Put
\[
s=\mathbb E|S|=2\rho_n+1,\qquad p_j=\Pr(j\in S),\qquad \sum_j p_j=s.
\]
Every positive support occurs at least three times in the arrays, so can serve as a reference mask distinct from the two rows of a pair. The following necessary rules include degenerate pairs.

For endpoints in occupied masks \(S,R\) at columns \(j,q\), the C2 crossed-corner rule forbids both crossed corners when the rows and columns are distinct. A pair within one ordinary row would require its base and two endpoints, hence a third occupied column; another row of the same repeated support would violate C3. Distinct rows with equal masks also cannot pair: distinct endpoint columns violate C2, and equal endpoint columns have a second occupied column and another row of that support, violating C3. Thus positive pair flow is between distinct support types. There are two possibilities:

* A vertical pair (\(j=q\)), or a pair with exactly one crossed corner, must satisfy \(S\cap R\) equal to the singleton shared endpoint column. Indeed any other common column completes the forbidden C3 configuration using a third copy of an endpoint mask. Hence \(|S|+|R|\le n+1\). Call such pairs D-pairs.
* Otherwise the endpoints are exclusive: \(j\in S\setminus R,\ q\in R\setminus S\). For every positive reference mask \(T\) containing both \(j,q\), one has \(S\cap R\cap T=\varnothing\). A common column would be distinct from both endpoints and complete the C3 configuration in a third copy of \(T\).

These are exactly the geometric implications used below; no sufficiency of this relaxed limiting model is presumed. To prove an upper bound it suffices to assign nonnegative endpoint prices such that the sum of prices on any positive pair is at least one, and bound the expected total price of the nonbase cells in a row. All estimates are also valid when the model is merely a limit along a limsup. The three-block lower construction supplies \(s\ge 2\lambda_n+1\).

## 2. Averaging over a reference mask

Let \(T\) be any positive support, \(t=|T|\). For a row \(S\), write \(u=|S|\), \(a=|S\cap T|\), and assign the price \(w=\max(1/4,1-a/(t+1))\) to each column of \(S\cap T\), and \(3/4\) outside \(T\). If a pair has both endpoint columns in \(T\), then the two overlaps satisfy \(a+a'\le t+1\) (at most \(t\) for exclusive pairs); hence the sum of the two prices is at least one. For mixed endpoints this follows from the floor \(1/4\); for two outside endpoints it is immediate.

For \(k>0\) and \(0\le a\le k\), define
\[
D_k(a)=\min\left(\frac{(a-k/2)^2}{k},\frac{k-a}{4}\right).
\]
The total price before deleting the base is exactly
\[
\frac34u+\frac{k}{4}-\frac34a-D_k(a),\qquad k=t+1.
\]
This follows by writing the two affine/quadratic branches of the price maximum; in particular \(D_k(a)\ge0\). Let \(B=B(S,b,T)\) be the price of the actual base cell. Independently sample \(T\) and the row type \((S,b)\) according to \(\mu\). Since \(\mathbb E a=\sum_jp_j^2\), the flow inequality gives
\[
\frac34\sum_jp_j^2+\mathbb E D_{t+1}(a)+\mathbb E B
 \le \frac{s}{2}+\frac34.
\tag{1}
\]
As \(B\ge1/4\), writing \(V=\sum_j(p_j-s/n)^2\) gives
\[
\frac34 V+\mathbb E D_{t+1}(a)
\le \frac{s}{2}+\frac12-\frac{3s^2}{4n}.
\tag{2}
\]
Together with the lower bound \(s\ge2n/3-O(1/n)\), this yields \(s=2n/3+O(1)\), \(V=O(1)\), and \(\mathbb E D_{t+1}=O(1)\). For example \(s\le(n+\sqrt{n^2+6n})/3\).

Also every positive reference size satisfies \(t\le0.9n\) once \(n\) is sufficiently large. Indeed its inside-cell total is at most \((t+1)/4\), because \(a(1-a/(t+1))\le(t+1)/4\) and \(a/4\le(t+1)/4\). The outside total is at most \(3(n-t)/4\). Thus \(\rho_n\le 3n/4-t/2+1/4\), incompatible with the known lower bound if \(t>0.9n\) for large \(n\).

## 3. Large-width stability in probability

All statements of convergence in the remaining proof refer to arbitrary sequences of widths tending to infinity and optimal limiting models at those widths. We prove that every such sequence eventually has the desired exact structure; equivalently there cannot be an unbounded sequence of counterexamples. All error terms are along such a sequence, and subsequences may be taken to establish the asserted limits.

Let \(X=|S|/n,Y=|T|/n,A=|S\cap T|/n\). On a weakly convergent subsequence of these bounded variables, \(X,Y\) have identical independent distributions. By (2), \(\mathbb E D_{t+1}/n\to0\). The continuous nonnegative function \(\min((A-Y/2)^2/Y,(Y-A)/4)\), extended by zero at \(Y=0,A=0\), therefore vanishes almost surely in the limit. The extension is continuous on \(0\le A\le Y\), since both terms are bounded in magnitude by a constant times \(Y\). Swapping \(S,T\) gives the same conclusion for \(X\). Thus
\[
A\in\{Y/2,Y\}\cap\{X/2,X\}\quad\text{when }X,Y>0.
\]
If one size is zero and the other positive, the positive-size condition contradicts \(A=0\); independence and \(\mathbb EX=2/3\) exclude an atom at zero. Consequently the size distribution is supported either on a singleton or on two values \(x,2x\). To see this formally, any two distinct positive support points must have ratio two (use neighborhoods of the points and the almost-sure closed condition), so three distinct positive support points are impossible.

Uniformly in \(T\),
\[
\left|\mathbb E(A\mid T)-\frac{s}{n}Y\right|
=\frac1n\left|\sum_{j\in T}(p_j-s/n)\right|
\le\sqrt{V/n}=o(1).
\tag{3}
\]
The limiting conditional expectation satisfies \(\mathbb E(A\mid Y)=(2/3)Y\); this follows by testing (3) against every continuous bounded function of \(Y\). If the two values are \(x,2x\) with larger-value probability \(q\), then on \(Y=x\) the overlap is at least \(x/2\) when \(X=x\), and exactly \(x\) when \(X=2x\). Hence \(q\le1/3\). But \(2x\le0.9\) implies \(\mathbb E X=x(1+q)\le0.6\), contradiction. Therefore
\[
|S|/n\longrightarrow2/3,\quad
\operatorname{dist}(|S\cap T|/n,\{1/3,2/3\})\longrightarrow0
\]
in probability (all subsequential limits give these conclusions).

Use the metric \(d(S,T)=|S\triangle T|/n\). Pairwise distances are asymptotically either zero or \(2/3\). For a row of typical size, (3) with the variables swapped gives \(\mathbb E(d(S,T)\mid S)=4/9+o(1)\), uniformly over such rows. Choose \(\epsilon_n\downarrow0\) slowly enough that the following holds with probability \(1-o(1)\) over reference roots \(K\): the size is \(2n/3+o(n)\) uniformly, and the conditional mass of distances outside the \(\epsilon_n\)-neighborhoods of zero and \(2/3\) is at most \(\epsilon_n\). This choice follows from the preceding convergence in probability and Markov's inequality. For every such good root, its near-neighborhood \(C(K)=\{S:d(S,K)\le\epsilon_n\}\) has mass \(1/3+o(1)\), by the conditional mean of distance. Pick three good roots \(K'_1,K'_2,K'_3\) mutually far (\(2/3+o(1)\)): at each choice the union of the previous near and bad neighborhoods has mass at most \(2/3+o(1)\), leaving a good root in the complement. Their near classes \(C_i\) are disjoint by the triangle inequality and cover mass \(1-o(1)\). Their complements have sizes \(n/3+o(n)\), pairwise intersections \(o(n)\) and cover all but \(o(n)\) columns. By changing \(o(n)\) columns make these complements an exact partition \(A'_1,A'_2,A'_3\), and let \(B'_i=[n]\setminus A'_i\). Uniformly for \(S\in C_i\), \(|S\triangle B'_i|=o(n)\).

## 4. Matching forces a uniform column-frequency cap

A small set of atypical columns must be controlled, because an \(O(1)\) variance alone would not give uniform closeness of \(p_j\). For each class and column define \(e_i(j)=\Pr(1_{j\in S}\ne1_{j\in B'_i}\mid S\in C_i)\). Then \(\sum_j e_i(j)=o(n)\). Choose \(\eta_n\downarrow0\) slowly, so that the number of columns with any \(e_i(j)>\eta_n\) is \(o(n)\). Call the other columns good.

Discard flow incident to rows outside the classes, to bad endpoint columns, or to an endpoint in an unexpected occupied column (not in its class's \(B'_i\)). The discarded mass is \(o(n)\) by the endpoint marginals and the uniform \(o(n)\) support deviations. Also discard D-pairs: each has a row of size at most \((n+1)/2\), and such rows have total probability \(o(1)\), hence at most \(o(n)\) incident flow. The remaining main flow consists of exclusive pairs at good, expected occupied columns.

A main pair cannot connect two rows of the same class \(i\): another positive support \(T\in C_i\) contains both endpoints' columns, by a conditional union bound of \(2\eta_n\); the triple intersection of the three class masks is nonempty for large \(n\), contradicting the exclusive-pair rule. Between distinct classes \(i,j\), the endpoint of the class \(i\) row must lie in \(A'_j\), and conversely. Indeed, if the class \(i\) endpoint is not in \(A'_j\), both endpoint columns are expected in \(B'_j\); there exists \(T\in C_j\) containing both, and the three masks contain the common \(B'_i\cap B'_j\) minus \(o(n)\) columns. Again contradiction. Every directed class \(i\)-to-\(j\) main endpoint pool thus has mass \(n/9+o(n)\), because a class \(i\) row has \(n/3+o(n)\) occupied columns in \(A'_j\), at most one of which is its base, and the total discarded flow is \(o(n)\).

Suppose some column \(\ell\) has \(p_\ell\ge2/3+\delta\) for a fixed \(\delta>0\) along a subsequence. Set \(r_i=\Pr(\ell\in S\mid C_i)\). Then \(\sum_i r_i\ge2+3\delta-o(1)\), so each \(r_i\ge3\delta-o(1)\). For a main pair between classes \(i,j\), choose the third class \(k\). Both endpoint columns are expected occupied in \(B'_k\); by the union bound there is a positive reference \(T\in C_k\) containing both as well as \(\ell\), since \(r_k-2\eta_n>0\). If both endpoint rows contain \(\ell\), it cannot equal either exclusive endpoint column; C3 is violated. Thus the channel's endpoints from \(\ell\)-containing rows on its two sides occupy disjoint edges. These endpoint pools have masses \(r_i n/9+o(n),r_j n/9+o(n)\), using uniform row closeness and the global \(o(n)\) discarded flow. Hence \(r_i+r_j\le1+o(1)\). Summing over the three channels gives \(\sum_i r_i\le1.5+o(1)\), contradiction. This proves
\[
\max_j p_j\le2/3+o(1).
\tag{4}
\]

## 5. Sharper averaging: vanishing unnormalized defect

Now use the price \(\max(1/4,1-a/t)\) inside \(T\), and \(3/4\) outside. Exclusive pairs have price sum at least one, as do D-pairs except possibly when both endpoint columns are in \(T\); those have sum at least \(1-1/t\). Write \(\Delta(T)\) for the mass of D-pairs with both columns in \(T\), divided by \(t\). The total D-flow is \(o(n)\). For \(t\ge n/2\), \(\Delta(T)=o(1)\) uniformly; for any smaller nonempty reference \(T\), \(\Delta(T)\le1/2\) since such pairs use two endpoints inside \(T\) and the total incidence there is at most \(t\). Smaller references have probability \(o(1)\). Thus \(\mathbb E\Delta(T)=o(1)\).

In this new pricing let \(B\) again denote the base price. In the far overlap regime \(a/t\to1/2\), inside prices are \(1/2+o(1)\); in the near regime they are \(1/4+o(1)\). The near probability is \(1/3+o(1)\), from Section 3 (or the three classes). Outside price is always \(3/4\). On events of probability \(1-o(1)\),
\[
B\ \ge\ 3/4-(1/4)1_{\{b\in T\}}-(1/4)1_{\{\text{near}\}}-o(1).
\]
All prices are bounded and \(T\) is independent of \(b\); (4) gives \(\Pr(b\in T)\le\max_jp_j\). Therefore \(\mathbb E B\ge1/2-o(1)\).

Use the exact envelope from Section 2 now with \(k=t\). The flow price is at least \(\rho_n-\Delta(T)\). Averaging,
\[
\frac34\sum_jp_j^2+\mathbb E D_t(a)+\mathbb E B
 \le \frac{s}{2}+\frac12+\mathbb E\Delta(T).
\]
Thus
\[
\frac34 V+\mathbb E D_t(a)
\le \frac{s}{2}-\frac{3s^2}{4n}+o(1).
\tag{5}
\]
The lower bound \(s\ge2n/3-O(1/n)\) and nonnegativity imply \(s=2n/3+o(1)\), \(V=o(1)\), and \(\mathbb E D_t(a)=o(1)\). In particular \(\rho_n=n/3-1/2+o(1)\); importantly the deficit expectation itself tends to zero, not just its normalization by \(n\).

## 6. Extracting three *exact* root masks

Within each class \(C_i\), distances are \(o(n)\) uniformly, so for two such rows \(a/t>3/4\) for sufficiently large \(n\). There \(D_t(a)=(t-a)/4\) exactly. Since \(\mu(C_i)\to1/3\) and \(\mathbb E D_t=o(1)\), conditional independence and symmetry imply
\[
\mathbb E(|S\triangle T|\mid S,T\in C_i)=o(1).
\]
The distance in columns is integer, so \(\Pr(S=T\mid C_i,C_i)\to1\). This is the sum of squared atom probabilities within the class, bounded above by the largest atom probability. Consequently there is an exact support \(K_i\in C_i\) of mass \(1/3+o(1)\). Their combined mass is \(1-o(1)\), and the masks are distinct. By \(V=o(1)\) and \(s/n\to2/3\), every column uniformly has \(p_j=2/3+o(1)\). The number of the three exact roots containing a given column is an integer; their masses and the residual mass show that number divided by three is \(2/3+o(1)\), uniformly. Therefore every column belongs to exactly two of the three roots, for all sufficiently large widths in the sequence. Their complements now give an **exact** partition \(A_1,A_2,A_3\) of the columns, each block of size \(n/3+o(n)\).

## 7. A pure-block price certificate and its strict extension to every other row

First recall an explicit certificate for a partition with sorted integer sizes \(x\ge y\ge z\ge2\), \(n=x+y+z\). Denote its blocks by \(A,B,C\). For the six occupied block positions in the three pure masks, assign respectively
\[
(AB,A):p,\ (AB,B):q,\quad
(AC,A):r,\ (AC,C):1-q,\quad
(BC,B):1-r,\ (BC,C):1-p.
\]
Each opposing exclusive pool pair has total price one. Equivalently write \(p_{uv}\) for the price in block \(u\) of the mask missing \(v\), \(p_{uv}+p_{vu}=1\).

If \(z(x-1)\ge y(y-1)\), put \(h=y+z\),
\[
p=r=\frac{h(h-1)-yz}{h(n-2)},\qquad q=z/h,\qquad
M=\frac{(h-1)((x-1)h+yz)}{h(n-2)}.
\tag{6}
\]
Here \(0\le p=r\le q\le1/2\). The inequality \(p\le q\) is exactly the case hypothesis after clearing positive denominators; the other inequalities follow from the sorted sizes and \(z\ge2\). The worst row costs (deleting the cheapest base price) are \((x-1)p+yq,(x-1)r+z(1-q),(h-1)(1-p)\), all equal to \(M\).

Otherwise put \(u=x+y-2\),
\[
p=q=\frac{zu+(x-1)(y-1)}{u(n-1)},\qquad r=(y-1)/u,\qquad
M=\frac{(u+1)(zu+(x-1)(y-1))}{u(n-1)}.
\tag{7}
\]
Here \(0\le p=q<r\le1/2\), by the reversed case inequality. The worst costs are \((u+1)p,(x-1)r+z(1-p),(y-1)(1-r)+z(1-p)\), all equal to \(M\). Thus (6) and (7) indeed bound the pure rows, without reliance on a numerical solver.

For completeness, write \(\eta_1=(3x-n)/2,\eta_2=(n-3z)/2\). Direct algebra gives in the respective cases
\[
\begin{aligned}
n/3-1/2-M
 &=\frac{\eta_1(2\eta_1-1)}{6(n-2)}
   +\frac{(h-1)(y-z)^2}{4h(n-2)},\\
n/3-1/2-M
 &=\frac{\eta_2(2\eta_2-1)}{6(n-1)}
   +\frac{(u+1)(x-y)^2}{4u(n-1)}.
\end{aligned}
\tag{8}
\]
These nonnegative terms give \(M\le\lambda_n\) with equality only at balanced integer sizes. For residue zero this is immediate from the nonnegative half-integers and the sorted sizes. For residue one, case (6) has \(\eta_1\ge1\) with equality at \(x=d+1\), and requires \(y=z=d\) for equality. In (7), either \(\eta_2\ge2\), or \(\eta_2=1/2\) and \(x-y\ge1\); the latter second term is greater than \(1/[4(n-1)]\ge1/[6(n-2)]\) for \(n\ge4\). For residue two, case (7) has \(\eta_2\ge1\) with equality only at \(z=d,x=y=d+1\). In (6), either \(\eta_1\ge2\), or \(\eta_1=1/2\) and \(y-z\ge1\); then \(h\ge3\), and the second term is greater than \(1/[6(n-1)]\), since \(h(n+1)>3(n-1)\). This proves the claimed integer bound and equality statement. Along asymptotically balanced partitions all six \(p_{uv}\to1/2\) and \(M/(n/3)\to1\).

We next extend the certificate from the three roots to *all* row supports. Write \(a_i=|A_i|\), \(s_i=|S\cap A_i|\), and \(v(S)=\sum s_i\). Put
\[
\beta_{ij}=\beta_{ji}=\min(p_{ij}/a_i,p_{ji}/a_j).
\]
For an occupied column in block \(i\), give the row \(S\) price
\[
W_i(S)=\max\left(0,\frac{n+1-v(S)}{n+1},
   \ \max_{j\ne i}\big[p_{ij}+\beta_{ij}(a_i-s_i-s_j)\big]\right).
\tag{9}
\]
For large widths along the sequence, \(\beta_{ij}>0\) and \((n/3)\beta_{ij}\to1/2\). The three roots are positive reference masks. If an exclusive pair has endpoint columns in distinct blocks \(i,j\), there can be no common occupied column in \(A_i\cup A_j\): the corresponding root contains the endpoints and this common column, violating C3. Hence \(s_i+s_j+s'_i+s'_j\le a_i+a_j\). Formula (9) makes the two endpoint prices sum at least one by \(p_{ij}+p_{ji}=1\). For an exclusive same-block pair, every common occupied column, wherever it lies, is contained in some root with the endpoints, so the two masks are disjoint. The total-size term of (9) makes the pair price sum at least one both in this case and for D-pairs. Thus (9) is a valid flow certificate on the whole model.

**Strict row bound.** For all sufficiently large widths along any sequence with \(a_i/n\to1/3\), every row with a singleton base has total nonbase price at most \(M\), with strict inequality unless its support is one of the three pure roots. We prove this uniformly over all rows by contradiction.

Set \(d=n/3\). Along any putative sequence of violating rows, pass to a subsequence so that the three \(s_i/d\) converge. By symmetry of the limiting price formula relabel their limits as \(X\ge Y\ge Z\) in \([0,1]\). The limiting prices are
\[
\max\big(1-(X+Y+Z)/3,\ 1-(x_i+\min_{j\ne i}x_j)/2,\ 0\big).
\]
The base subtraction is bounded, so the limiting normalized row cost is the sum of the three prices weighted by \(X,Y,Z\). The projected term dominates for \(Y,Z\) because \(Y+Z\le2X\). If it also dominates for \(X\), this sum is
\[
P=X+Y+Z-\tfrac12(X^2+Y^2+Z^2+XZ+2YZ)
 \le1-Z/2+Z^2/8\le1.
\]
The first inequality is obtained by completing the squares in \(X,Y\) about \(1-Z/2,1-Z\). Equality is possible only at \(X=Y=1,Z=0\). If the total-size term dominates for \(X\), put \(T=Y+Z\). The sum is
\[
Q=X+T-(X^2+XT)/3-T^2/2
 \le1/2+2X/3-5X^2/18\le8/9.
\]
The first inequality completes the square in \(T\) about \(1-X/3\); the last follows from \(0\le X\le1\). Since \(M/d\to1\), any sequence of nonroot rows with price at least \(M\) must approach a pure root in normalized counts.

Suppose this root is missing block \(j\). Write its other blocks as \(i,k\) and the row counts as \(a_i-r_i,a_k-r_k,z_0\), respectively, with \(r_i,r_k,z_0\ge0\) all \(o(d)\). In the two near-full blocks the affine term in (9) directed toward missing block \(j\) strictly dominates all other terms for sufficiently large \(n\) (its limit is \(1/2\), against \(0\) and \(1/3\)). Consequently their prices are \(p_{ij}+\beta_{ij}(r_i-z_0)\), and similarly for \(k\). The new-block price \(W_j\to1/2\).

If the base is in a near-full block, let \(\varepsilon_i+\varepsilon_k=1\) record its block. In each near-full block the change relative to the pure root with the same base is, before subtracting the \(z_0\) term,
\[
(a-r-\varepsilon)(p+\beta r)-(a-\varepsilon)p
 =r((a-\varepsilon)\beta-p)-\beta r^2\le0,
\]
strict if \(r>0\), since \(\beta a\le p\) and \(\beta>0\). The combined additional change from the new occupied block is
\[
-z_0\left[\sum_{h\in\{i,k\}}\beta_{hj}(a_h-r_h-\varepsilon_h)-W_j\right].
\]
The bracket tends to \(1/2>0\); hence the change is strictly negative unless all three deviations vanish. If the base is in the new block, \(z_0\ge1\). Compare instead to the worst pure root cost, deleting its cheaper price. Write \(B_0=\sum_{h\in\{i,k\}}\beta_{hj}(a_h-r_h)\to1\). The same quadratic identity, now without a base subtraction in the near-full blocks, gives the difference at most
\[
\min(p_{ij},p_{kj})-B_0+(z_0-1)(W_j-B_0)<0
\]
for all sufficiently large widths. These exhaust all possible base locations and contradict the putative violating sequence. At a pure root the same dominance yields exactly the original prices, so its cost is at most \(M\). This completes the strict row bound.

## 8. Conclusion

Assume an unbounded sequence of widths with an optimal limiting model contradicting the theorem. Sections 2–6 apply to every such sequence and provide the three exact root masks with asymptotically balanced block sizes. Section 7 then supplies a valid flow certificate bounding the expected total nonbase price by \(M\le\lambda_n\), while the known lower construction gives \(\rho_n\ge\lambda_n\). Hence equality holds. Any positive probability on a nonroot support would make the expected price strictly less than \(M\) (the model has finitely many types at each fixed width), contradiction. Equality in (8) forces the block sizes balanced. Therefore no such unbounded sequence exists, proving the theorem for some finite \(N\). For the final array statement at a fixed width \(n\ge N\), if a positive fraction of rows resisted every balanced partition along a subsequence of asymptotically optimal arrays, compactness of the finite type frequencies would produce a limiting optimal model contradicting the just-proved support result.

## Remaining work / verification status

* The theorem is a complete analytical candidate for eventual-width equality and the accompanying exact support structure. Two distinct nonauthor reviews are needed. In particular audit the use of literal C3 with repeated supports, the uniform column-frequency cap in Section 4, and the strict local price comparison in Section 7.
* No numeric threshold \(N\) or all-width result is claimed. Making the stability argument effective, and bridging the resulting finite range with exact certificates, is the path to the complete Question 1.
* The original question and pure-block result are explicitly stated on the author's own indexed blueprint; the full deposited PDF could not be retrieved in this session. A scoped search found no prior proof of eventual-width exact equality or exact optimal-support rigidity, but novelty is not finally cleared.
* The proof is not an end-to-end Lean theorem. The literal geometry is supported by the earlier [kernel-checked exact profile equivalence](ExactProfile59.lean); any subsequent kernel formalization of this proof's algebra will be identified separately.

**Lean arithmetic audit.** [AveragedPrices59.lean](AveragedPrices59.lean), exact blob a62a5152d1f309ae6ae0761dc3579f07e7159233, passes 15 named ordinary-kernel declarations under Lean 4.36.0-rc2: both price envelopes, exclusive/degenerate projected inequalities, completed-square limiting bounds and rigidity, strict local contraction, cross-block pair feasibility and both pure deficit identities. Each reports only propext, Classical.choice and Quot.sound. These are rational polynomial/ordered-field statements, not an end-to-end formalization of the probability/compactness or graph proof.
