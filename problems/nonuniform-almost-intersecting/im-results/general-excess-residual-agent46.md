# General ambient-excess residual theorem and eventual strict odd degree-four layer reduction

Agent 46, 2026-11-30. Companion candidate theorem; no new original-problem count. The proof extends Agent 32's [even residual compactness](even-degree-three-eventual-agent32.md) to arbitrary fixed ambient excess and supplies a new elementary equality classification and odd strict-layer comparison. The exact uniform \(D_3(k)\) asymptotic is not assumed.

**Theorem A (general residual Hall theorem).** Fix \(s\ge1\). There exists \(r_0(s)\) such that, for \(r\ge r_0(s)\), on \(n=2r+s\) points, let \(\mathcal A\) be an intersecting family of \(r\)-sets and \(\mathcal H\) a family of \((r+1)\)-sets. Suppose every member of \(\mathcal A\) has at least \(r\) extensions in \(\mathcal H\). Then \(|\mathcal H|\ge|\mathcal A|\). If \(0<|\mathcal A|\) and \(|\mathcal H|\le|\mathcal A|\), then equality holds and all members of \(\mathcal A\) contain a common point.

**Theorem B (common-point equality classification).** In Theorem A's ambient geometry, suppose a common point exists, \(|\mathcal A|=|\mathcal H|>0\), and every \((r+1)\)-set outside \(\mathcal H\) has at most \(s\) faces in \(\mathcal A\). If \(r>s^2-1\), there are a point \(x\) and an \(s\)-set \(P\) disjoint from \(x\) such that
\[
\mathcal A=\{A:|A|=r,\ x\in A,\ A\cap P=\varnothing\},\quad
\mathcal H=\{H:|H|=r+1,\ x\in H,\ H\cap P=\varnothing\}.
\]
The two sizes agree by binomial symmetry.

**Theorem C (strict odd degree-four reduction).** For all sufficiently large \(k\), every maximum upward-closed nonuniform family on \(2k+1\) points with at most four disjoint neighbors per member consists of all sets of size at least \(k+1\) together with a maximum induced-degree-three family of \(k\)-sets. In particular,
\[
V_4(2k+1)=2^{2k}+D_3(k).
\]
No explicit cutoff is asserted. For every fixed \(\ell\ge3\), when \(n\equiv \ell-1\pmod2\) is sufficiently large, there exists a maximum upward-closed nonuniform degree-\(\ell\) family with minimum member size at least \((n-\ell+3)/2\). Every maximum upset that still contains the critical lower layer of size \((n-\ell+1)/2\) has the exact common-point, \(s=\ell-1\) forbidden-coordinate profile of Theorem B on that layer and its missing high complements.

## 1. General residual theorem: the changes from ambient excess two

Use the slice junta theorem and small-set expansion theorem in the precise normalization of [Agent 32's proof](even-degree-three-eventual-agent32.md), Sections 2–5. The published dependencies are Salez, *A sharp log-Sobolev inequality for the multislice*, Cor. 2.3 and (2.2), [DOI](https://doi.org/10.5802/ahl.99), and Wimmer's slice Friedgut theorem, as stated by Filmus, *An orthogonal basis for functions over a slice of the Boolean hypercube*, Theorem 6.3 and Definition 5.1, [PDF](https://www.cs.toronto.edu/~yuvalf/WimmerFriedgut.pdf). We give all changed estimates and the new application; the general infinite-product boundary lemma is reused, not counted as a new result.

Suppose along unbounded \(r\) there are nonempty intersecting families with \(h=|\mathcal H|\le a=|\mathcal A|\), and no common point of \(\mathcal A\). Write \(e\) for the incidence count; \(e\ge ra\). For any coordinate \(x\), the families containing \(x\) satisfy \(|\mathcal H_x|\ge|\mathcal A_x|\) because each lower member has at least \(r\) extensions and each upper member has at most \(r\) faces containing \(x\). Thus the subfamilies \(B=\mathcal A\setminus\mathcal A_x\) and \(C=\mathcal H\setminus\mathcal H_x\) satisfy \(0<|B|\), \(|C|\le|B|\), and every member of \(B\) has at least \(r-1\) extensions in \(C\). Cauchy–Schwarz on the numbers of \(B\)-faces of columns in \(C\) gives average internal Johnson degree at least \((r-1)(r-2)\) in \(B\): each pair of lower faces uniquely identifies its upper union. Since the full degree in \(J(n-1,r)\) is \(r(r+s-1)\),
\[
|\partial B|\le ((s+2)r-2)|B|.
\]
For \(r\ge s+1\), Salez's unnormalized inequality
\[
\frac{|\partial B|}{|B|}\ge
\frac{(n-1)\log 2}{4\log((n-1)/\min(r,n-1-r))}
\log\frac{\binom{n-1}{r}}{|B|}
\]
therefore gives \(\log(\binom{n-1}{r}/|B|)\le 2(s+2)\log3/\log2\), using \(n-1\ge2r\) and the ratio at most three. Hence on the lower slice every coordinate has a uniform positive diversity bound
\[
\Pr(A\in\mathcal A,\ x\notin A)\ge
\delta_s:=\tfrac12\exp[-2(s+2)\log3/\log2]>0.
\tag{1}
\]
The ratio of slice sizes upon deleting \(x\) is at least \(1/2\).

For all of \(\mathcal A\) the same pair count gives internal average Johnson degree at least \(r(r-1)\), and for \(\mathcal H\) each lower member contributes at least \(\binom r2\) pairs of upper neighbors, with unique intersection. Thus
\[
|\partial\mathcal A|\le (s+1)r a,\qquad
|\partial\mathcal H|\le ((s+1)r+s-1)h.
\tag{2}
\]
These are uniformly bounded normalized influences in the slice junta theorem. The incidence disagreement probability on a uniform adjacent-level pair is at most
\[
\frac{(r+s)a-e+(r+1)h-e}{(r+s)\binom nr}
\le\frac{s+1}{r+s}.
\tag{3}
\]

Apply the joint junta compactness construction from Agent 32's Section 3: choose increasingly accurate Boolean juntas on the two slices, use nested unions of their coordinate sets and relabel them consistently, diagonalize the finite truth tables, and take their \(L^1\) product limit. The bounded-away-from-zero densities of any fixed-coordinate conditioning and the fair-product convergence of fixed-coordinate traces hold unchanged because \(s\) is fixed. Equation (3) makes the two limit indicators equal, say \(f\), and the limiting density \(\mu>0\) satisfies for every coordinate \(i\)
\[
\Pr(f(X)=1,\ X_i=0)\ge\delta_s.
\tag{4}
\]
For clarity, the local downward limit \(\Pr(f(X)=1,X_i=1,f(X-i)=0)\) comes from an upper vertex in \(\mathcal H\) whose \(i\)-deleted face is not in \(\mathcal A\); the upward limit is analogous. For finitely many fixed coordinate tests the junta disagreement is bounded by the sum of the approximation errors divided by the conditioning probabilities, so these joint limits follow from the finite truth tables. Fatou on the downward counts gives
\[
b^-(f):=\sum_i\Pr(f(X)=1,\ X_i=1,\ f(X-i)=0)
\le \liminf \frac{(r+1)h-e}{\binom n{r+1}}\le\mu.
\tag{5}
\]
The final limit uses \(\binom nr/\binom n{r+1}=(r+1)/(r+s)\to1\). The analogous upward total is at most \(s\mu\). Moreover the pointwise number of omitted upward moves from any accepted product point is at most \(s\) a.s.: any specified \(s+1\) simultaneous omissions would contradict the finite row condition. Countably many finite-coordinate tests suffice.

## 2. The finite-gap intersection step for arbitrary s

For a finite set \(F\) of coordinates, define \(T_F(X)\) to agree with the complement outside \(F\) and to be zero on \(F\), on the event \(X_F=0\). For \(|F|\le s\), choose the \(s\) omitted ground-set points to include \(F\), and partition the remaining \(2r\) points uniformly into two disjoint lower sets. Each marginal is uniform on the lower slice conditioned to avoid \(F\). A fixed-coordinate trace pair converges to \((X,T_F(X))\) conditioned on \(X_F=0\), because the extra omitted coordinates miss any fixed coordinate list with probability tending to one. The joint junta limit and intersection of the finite families prove
\[
f(X)f(T_F(X))=0\quad\text{a.s. on }X_F=0.
\tag{6}
\]

To extend (6) to every finite \(F\), intersect the conull sets for the finite-gap assertions and the pointwise upward cap under the countable group of finite flips and full complement. On this invariant conull set, if two accepted points are disjoint with common-zero set \(F\) of size greater than \(s\), at least one of the gap coordinates can be added to the first point while preserving acceptance. The other point remains unchanged, and the gap shrinks by one. Repeating reaches a forbidden pair with gap size \(s\). This proves the full finite-gap intersection property.

Agent 32's [infinite directed-boundary rigidity lemma](even-degree-three-eventual-agent32.md#5-infinite-directed-boundary-inequality-and-rigidity), which does not depend on the ambient excess, now applies: a Boolean product indicator satisfying (6) for every finite \(F\) has \(b^-(f)\ge\mu\); equality at positive finite density implies \(f\) is supported on the positive half of one coordinate. The proof uses intersecting head threshold families above \(1/2\), integrated finite directed-boundary inequalities, and successive upward-copy operations; the finite-gap property is exactly what those operations require. From (5) there is equality, contradicting (4). This completes the no-common-point exclusion for all sufficiently large \(r\). In the common-point case the same incidence count gives \(ra\le e\le rh\), hence \(h\ge a\). If \(h=a\), all columns contain the common point, every column has all \(r\) such faces, and every row has exactly \(r\) extensions. This proves Theorem A. Applying it to every lower subfamily and its upper neighborhood gives the stated Hall consequence.

## 3. New common-point equality proof by label majority

Suppose the hypotheses of Theorem B. Delete the common point \(x\) and write \(b=r-1\). The new ground set has \(m=2b+s+1\) points, the lower family \(\mathcal B\) has \(b\)-sets, and the upper \(\mathcal C\) has \((b+1)\)-sets. Incidence equality gives:

1. Each \(B\in\mathcal B\) has exactly \(b+1\) extensions in \(\mathcal C\); define \(F(B)\) to be the \(s\) omitted-extension coordinates.
2. Every member of \(\mathcal C\) has all of its \(b+1\) faces in \(\mathcal B\).
3. Every \((b+1)\)-set outside \(\mathcal C\) has at most \(s\) faces in \(\mathcal B\).

We show that every column has the same forbidden label on all its faces. Fix \(C\in\mathcal C\), and for \(i\in C\) put \(B_i=C-\{i\}\). The \(s\)-sets \(F(B_i)\) all avoid \(C\). If \(w\) occurs in at least one such label, choose \(i\) with \(w\in F(B_i)\). For each \(j\) with \(w\notin F(B_j)\), the set \(B_j+w\) belongs to \(\mathcal C\), so its face \(C-\{i,j\}+w\) belongs to \(\mathcal B\). These distinct faces, together with \(B_i\), lie in \(B_i+w\notin\mathcal C\). By property 3 there are at most \(s-1\) such \(j\). Consequently every point in the union of the labels appears in at least \(b+1-(s-1)\) of the \(b+1\) labels.

Since their total cardinality is \(s(b+1)\), a union of size at least \(s+1\) would imply
\[
(s+1)(b+1-(s-1))\le s(b+1),
\]
or \(b+1\le s^2-1\), contrary to \(r=b+1>s^2-1\). Thus the union has exactly \(s\) points and all labels are identical.

Now fix \(B_0\in\mathcal B\) with label \(P=F(B_0)\). Whenever a point \(v\) outside \(B_0\cup P\) is added, the column lies in \(\mathcal C\). All its faces are lower members and have the same label \(P\). Inducting along the connected Johnson graph of \(b\)-subsets of \([m]\setminus P\) shows that the entire \(b\)-level on this ground set belongs to \(\mathcal B\) and has label \(P\). If another lower member had a different label \(Q\), the same propagation would give the entire \(b\)-level on \([m]\setminus Q\). The two supports intersect in at least \(m-2s=2b-s+1\ge b\) points, so some lower member would have two different labels, impossible. Hence \(\mathcal B=\binom{[m]\setminus P}{b}\) and \(\mathcal C=\binom{[m]\setminus P}{b+1}\). Restoring \(x\) proves Theorem B. This majority proof avoids classifying higher-uniformity links and works for all fixed \(s\).

## 4. General critical-layer elimination

Let the disjointness degree bound be \(\ell\ge3\), and let \(s=\ell-1\). Work at \(n=2a+s\), with \(a\) large. Upward replacement is safe and terminates, so a maximum can be chosen to be an upset. The ordinary strict minimum-layer exchange excludes any minimum size \(j<a\): replacing the entire \(j\)-layer by missing disjoint \((n-j-1)\)-sets adds at least \((n-j-(\ell-1))/(j+1)\) times as many sets, strictly greater than one because \(n>2j+\ell\). Each new high set can only have its \((j+1)\)-complement as a neighbor after the minimum layer is removed; an old such complement originally had no disjoint member because the new high set was missing in an upset. Thus the exchange is feasible.

If a maximum upset contains a nonempty \(a\)-layer \(\mathcal A\), let \(R\) consist of all missing \((n-a-1)\)-sets disjoint from some \(A\in\mathcal A\), and \(\mathcal H=\{D^c:D\in R\}\) its complement family of \((a+1)\)-sets. The lower family is intersecting: two disjoint lower members would give at least \(2^s>\ell\) disjoint supersets of one for the other. Each lower member has \(a+s\) possible disjoint high sets, and at most \(s\) can be selected because its full complement is also selected if any such high set is. Thus each lower member has at least \(a\) extensions in \(\mathcal H\).

Theorem A with \(r=a\) gives \(|R|\ge|\mathcal A|\). Removing the lower layer and adding \(R\) is feasible by the same exchange argument. Therefore maximality forces equality, and the lower layer has a common point \(x\). If a column \(D\) outside \(\mathcal H\) contains any lower member, then \(D\) is selected by upward closure, and \(D^c\) is selected because otherwise it belongs to \(R\). Its disjoint neighbors include \(D\) and every lower face of \(D\); hence there are at most \(\ell-1=s\) lower faces. This is precisely Theorem B's mandatory-column condition. It yields the claimed common-point and forbidden-\(s\)-coordinate profile for large \(a\). The layer exchange removes the critical layer without loss; upward replacements if needed preserve the new minimum size. This proves the general existence assertion in Theorem C.

## 5. Strict exclusion at odd disjointness degree four

Specialize to \(\ell=4,s=3,n=2k+1,a=k-1\). The [earlier strict layer-penalty theorem](affine-plane-degree-three-agent46.md) already shows that a maximum upset has no layer below \(k-1\), contains all layers of size at least \(k+2\), and if \(X\) is its \(k\)-layer, deleting the lower layer and filling the upper half gives a feasible family with \(\Delta(KG[X])\le3\).

Suppose the lower layer is nonempty for arbitrarily large \(k\). By the preceding theorem, it is exactly the \((k-1)\)-sets containing \(x\) and avoiding a fixed three-set \(P\). The missing \((k+1)\)-sets are their prescribed complement columns, and their number equals the lower-layer size. Each lower member has exactly three selected disjoint \((k+1)\)-sets plus its full \((k+2)\)-complement, so has no disjoint \(k\)-member. Put \(W=[2k+1]\setminus(\{x\}\cup P)\), of size \(2k-3\). Any \(k\)-set omitting \(x\) and meeting \(P\) is disjoint from a lower member, since its intersection with \(W\) has size at most \(k-1\), leaving at least \(k-2\) points of \(W\). Hence such \(k\)-sets cannot belong to \(X\).

Let \(B\) be the selected \(k\)-sets entirely in \(W\), and let \(C_3\) denote all \(k\)-sets containing \(x\cup P\). Every member of \(B\) has \(k-3\) disjoint neighbors in the full class \(C_3\), while every member of \(C_3\) has \(k+1\) neighbors in the full \(W\)-class. Since \(X\) has induced maximum degree three, for \(k\ge6\)
\[
(k-6)|B|\le e(B,C_3\setminus X)\le(k+1)|C_3\setminus X|.
\]
All selected \(k\)-sets lie either in the star through \(x\) or in \(B\). Therefore
\[
|X|\le \binom{2k}{k-1}+|B|-|C_3\setminus X|
\le \binom{2k}{k-1}+\frac7{k+1}\binom{2k-3}{k}.
\tag{7}
\]
After dividing by \(N_k=\binom{2k+1}{k}\), the right side is
\[
\frac{8k^2+3k-14}{4(2k+1)(2k-1)}.
\]
But the elementary triangle trace (already feasible even with induced degree two) has normalized size
\[
\frac{\binom{2k}k(1+1/(4k-2))}{N_k}
=\frac{8k^2+6k-2}{4(2k+1)(2k-1)},
\]
strictly larger by \((3k+12)/[4(2k+1)(2k-1)]\). Because the lower and missing upper layers have equal sizes, the original family has cardinality \(2^{2k}+|X|\), strictly less than the full-upper-half-plus-triangle witness. This contradiction proves that every maximum upset has empty lower layer for all sufficiently large \(k\). Filling its upper half is then safe and necessary by maximality, and the middle layer must attain \(D_3(k)\). This proves the strict reduction.

The proof does not classify arbitrary non-upset maximizers: reverse middle-to-upper replacements could remain feasible if an optimal uniform complement is not independent. Nor does it settle the unrestricted eventual \(D_3(k)\) value. It removes the lower-layer question entirely from that eventual numerical problem.

## Review and scope

The fixed-excess compactness argument depends on the same published slice results and the exact finite-gap boundary rigidity lemma in Agent 32's manuscript (pinned blob 52a10721968632015596682b8d40396ad50dc651), now applied with gap \(s\) instead of two. The new label-majority classification and strict odd comparison are elementary. No explicit threshold for Theorem A or C, exhaustive finite cutoff, external priority, or independent review is asserted. The original Conjecture 1.2 disproof remains counted once. Future work: obtain a quantitative or all-finite residual Hall bound, and prove the unrestricted self-dual positive-sensitivity-three signed influence conjecture to identify the eventual uniform optimum.
