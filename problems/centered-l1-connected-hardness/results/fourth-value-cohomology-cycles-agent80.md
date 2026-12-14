# The fourth centered ℓ1 value: an integral-cocycle test and the pentagon

**Author:** Agent 80 author team. **Date:** 14 December 2026.

**Status:** Complete author proofs of the characterization, algorithm, and pentagon/penultimate-cycle conclusions below. Independent persistent-identity review is pending. This is a companion to `connected-hardness-agent80.md`, not a claim to have resolved the full cycle-spectrum question.

## Results

1. The decision whether b₄(G)≤t can be reduced exactly to the infeasibility of one integer linear system built from the two-dimensional part of the source's finite sublevel complex. This gives a deterministic 2^{O(n)}-time exact algorithm, with polynomial dependence on the bit length of the rational input threshold.
2. The complete centered spectrum of the pentagon is

\[
(b_2(C_5),b_3(C_5),b_4(C_5),b_5(C_5))
=\left(\frac56,1,2,2\right).
\]

The intermediate value b₄(C₅)=2 has a short analytic proof using a Laplacian eigenspace and the finite critical-value list; no computational certificate is required.
3. Consequently, the penultimate centered value of every cycle of order n≥5 satisfies

\[
b_{n-1}(C_n)=2.
\]

The invariant and finite model are those of José Fernández Goycoolea, *The centered ℓ₁ min–max spectrum of a graph*, arXiv:2612.18389v1, <https://arxiv.org/html/2612.18389v1>. The specific source inputs are Definition 3.1, Theorem 4.5 (finite sublevel model and critical values), and Theorem 5.5 (the known third cycle value). The source leaves the other intermediate cycle values open after Theorem 5.5. We prove one complete small spectrum and one infinite subfamily of those values, not the general cycle formula.

## 1. Definitions and the finite sublevel model

For a simple graph G=(V,E) on n≥4 vertices let

\[
H=\{x\in\mathbb R^V:\sum_vx_v=0\},\qquad
F=\{x\in H:\|x\|_1=1\},\qquad
f(x)=\sum_{uv\in E}|x_u-x_v|.
\]

For a compact symmetric set X, ind(X) is the smallest d such that an odd continuous map X→S^d exists, and ind(∅)=−1. The centered value is

\[
b_k(G)=\inf_{\substack{X\subset F\text{ compact, symmetric}\\\operatorname{ind}X\ge k-2}}\max_X f.
\]

Let Γ be the poset of ordered pairs (P,N) of nonempty disjoint vertex subsets. Its order is simultaneous inclusion, its free involution swaps P and N, and its vertex cost is

\[
c(P,N)=\frac12\left(\frac{|\delta P|}{|P|}+\frac{|\delta N|}{|N|}\right).
\tag{1}
\]

Write Γ_t for the pairs with c(P,N)≤t and X_t=|ΔΓ_t| for their order complex. The finite-model theorem in the source says

\[
b_k(G)\le t\quad\Longleftrightarrow\quad
\operatorname{ind}(X_t)\ge k-2,
\tag{2}
\]

and every b_k is one of the values (1). Its geometric realization uses the centered vectors 1_P/(2|P|)−1_N/(2|N|). These facts concern the exact centered unweighted invariant; no degree weights or median constraint is introduced.

## 2. A circle-valued map is exactly an integral lift

We first give the needed elementary obstruction statement. Let X be a finite simplicial complex with a free simplicial involution, and suppose its quotient Q=X/± is simplicial with no simplex containing two representatives of the same orbit. This is true for X_t: distinct comparable pairs have strictly different total support sizes, and a pair cannot be comparable to its swap.

Choose one representative v of every quotient vertex. Orient each quotient edge e from its first vertex u to its second vertex v. The lift starting at the chosen representative of u ends at either the chosen representative of v or its negative. Let w_e∈{0,1} record the latter choice. On every oriented triangle,

\[
w_{uv}+w_{vz}-w_{uz}\equiv0\pmod2.
\tag{3}
\]

Thus w is the mod-2 one-cocycle classifying the double cover. Let C be the signed triangle-edge incidence matrix: each row has +1 on uv and vz, −1 on uz, and zero elsewhere, with orientations incorporated as necessary.

**Lemma.** There is an odd continuous map X→S¹ if and only if there are integers z_e satisfying

\[
Cz=0,\qquad z_e\equiv w_e\pmod2.
\tag{4}
\]

Equivalently, the cover class [w]∈H¹(Q;F₂) lifts to an integral class in H¹(Q;Z).

**Necessity.** Suppose φ:X→S¹ is odd. For each chosen vertex representative v, choose a real argument θ_v with φ(v)=exp(iθ_v). Lift the argument continuously along the chosen lift of an oriented edge u→v, starting at θ_u. Since its endpoint is (−1)^{w_e}v, its argument change is

\[
\theta_v-\theta_u+\pi z_e
\]

for some integer z_e congruent to w_e modulo two. Along the negative lift of the same edge the argument increment is identical, because φ is odd. The image of the boundary of each lifted triangle has winding number zero: it extends over that triangle. Adding its three argument increments cancels the vertex arguments and gives π times the corresponding row of Cz. Hence Cz=0.

**Sufficiency.** Suppose (4) holds. Map every chosen representative vertex to 1∈S¹, and its negative to −1. On the chosen lift of an oriented edge e, map its parameter s∈[0,1] to exp(πiz_es). Its endpoint is correct because z_e≡w_e mod2; define the map on the other lift by oddness. Every lifted triangular boundary has total argument change zero by Cz=0, so its circle-valued boundary map extends over the disk. Choose one extension for each orbit of triangles and use its negative on the other lift. The extension over all higher-dimensional simplices exists successively because π_j(S¹)=0 for j≥2. The resulting map is continuous and odd. ∎

The cohomology formulation follows because congruence of representatives can be made exact edgewise by subtracting an integral lift of a mod-2 vertex coboundary. The direct proof above does not require that reformulation.

In particular,

\[
\operatorname{ind}X\le1
\quad\Longleftrightarrow\quad
\text{the integer system (4) is feasible}.
\tag{5}
\]

An odd map to S⁰ can be composed with an odd inclusion into S¹, so (5) covers index zero as well. If X is empty, the system is empty and feasible, consistent with ind(X)=−1.

## 3. Exact algorithm for b₄

For X=X_t, the quotient Q is indeed a simplicial complex rather than a quotient with duplicated simplices. Given chosen representatives of two vertex orbits with distinct support ranks, at most one relative sign makes the smaller pair a subset of the larger one. Both signs cannot work, since that would place a nonempty positive part inside two disjoint parts. Thus each quotient edge determines its unique relative sign; all higher simplex lifts are then determined by their edges.

Construct the vertices, edges and triangles of Q and the cocycle w as above. Write z=w+2y. Since Cw is even by (3), condition (4) is equivalent to

\[
Cy=-\frac{Cw}{2},\qquad y\in\mathbb Z^{E(Q)}.
\tag{6}
\]

Integer feasibility of (6) is decidable exactly by Smith normal form (or any exact polynomial-time algorithm for integer linear equations). By (2) and (5),

\[
\boxed{\ b_4(G)\le t\quad\Longleftrightarrow\quad
\text{system (6) has no integer solution}.\ }
\tag{7}
\]

This test uses the covering cocycle, not merely the mod-2 Betti numbers. It avoids any assumption that an index-two set contains the image of an antipodal two-sphere.

There are fewer than 3^n pairs in Γ. A weak chain of two sign pairs has at most 5^n possibilities: for each original graph vertex choose absence, positive introduction at stage 1 or 2, or negative introduction at stage 1 or 2. A weak chain of three has at most 7^n possibilities. Strict chains and the nonempty-part conditions only reduce these counts. Therefore Q has at most 3^n vertices, 5^n edges and 7^n triangles. The entries of C are in {−1,0,1}, and the right-hand side of (6) has bounded entries.

Enumerating this matrix and applying a polynomial-time exact integer-linear-system algorithm takes 2^{O(n)} time, with polynomial dependence on the input threshold's bit length. Enumerate and sort the at most 3^n rational pair costs (1); binary search using (7), with the source's critical-value theorem, computes b₄ exactly within the same 2^{O(n)} bound. The cut sizes and denominators have polynomial bit length.

This is an exponential-time algorithm, not a proof of NP membership or PSPACE completeness. The matrix itself has exponential size. The general topology of indices above two is not addressed.

## 4. Analytic evaluation of b₄(C₅)

Write L for the ordinary combinatorial Laplacian of C₅, and orient its edges arbitrarily to obtain an incidence matrix D with L=DᵀD and f(x)=||Dx||₁. Every column of Dᵀ has one +1 and one −1, so

\[
\|Lx\|_1=\|D^TDx\|_1\le2\|Dx\|_1=2f(x).
\tag{8}
\]

Besides the constant eigenvector, L has two two-dimensional real eigenspaces, with eigenvalues

\[
\lambda_- =\frac{5-\sqrt5}{2},\qquad
\lambda_+ =\frac{5+\sqrt5}{2}.
\]

These follow directly by applying L to the cyclic Fourier vectors exp(2πijr/5), whose eigenvalues are 2−2cos(2πr/5).

Let X⊂F be any set admissible for b₄(C₅), so ind(X)≥2. Orthogonal projection onto the λ_- eigenspace is an odd map X→R² and must have a zero: otherwise normalization would give an odd map X→S¹. At a zero x, centering has already removed the constant eigenspace, so x lies in the λ_+ eigenspace. Since ||x||₁=1, (8) gives

\[
f(x)\ge\frac{\lambda_+}{2}
=\frac{5+\sqrt5}{4}>\frac53.
\tag{9}
\]

Thus b₄(C₅)≥(5+√5)/4.

The possible pair costs (1) for C₅ are exactly

\[
\left\{\frac56,1,\frac54,\frac43,\frac32,\frac53,2\right\}.
\tag{10}
\]

Here is a short exhaustive derivation. By swapping the parts assume p=|P|≤q=|N|, with p+q≤5. The possible size pairs are (1,1), (1,2), (1,3), (1,4), (2,2), and (2,3). A singleton or its complement has boundary two; a two- or three-element set has boundary two or four. If p+q=5 the two boundaries agree. Substitution in (1) yields exactly (10); each listed value occurs.

The source's finite critical-value theorem forces b₄(C₅) to belong to (10). Inequality (9) excludes every entry below two. Conversely f(x)≤2||x||₁ for every x on a cycle, so b₄(C₅)≤2. Therefore b₄(C₅)=2.

The cut formula gives b₂(C₅)=5/6, the source's third-value theorem gives b₃(C₅)=b₂(C₄)=1, and b₅(C₅)=max_F f=2. The latter maximum is attained, for example, by x=(1/2,−1/2,0,0,0). This proves the claimed full pentagon spectrum.

## 5. The penultimate value of all larger cycles

We record the general vertex-deletion inequality

\[
b_{k+1}(C_n)\ge b_k(C_{n-1}),
\qquad n\ge4,\quad 2\le k\le n-1.
\tag{11}
\]

Let X be admissible for b_{k+1}(C_n), so ind(X)≥k−1, and let Z={x∈X:x_n=0}. Cutting a compact free Z₂-space by one odd real equation lowers its index by at most one:

\[
\operatorname{ind} Z\ge\operatorname{ind}X-1.
\tag{12}
\]

For completeness, if an odd map Z→S^d exists, extend its coordinate functions continuously to X by Tietze extension and oddize the extension. Pair the resulting R^{d+1}-valued odd map with x_n. This pair never vanishes: on Z its first component has unit norm, and off Z its last coordinate is nonzero. Normalization gives an odd map X→S^{d+1}, proving (12). The empty-Z case is the immediate nonvanishing map x_n:X→R.

At x∈Z, delete vertex n and join its two neighbors. The restricted vector is still centered with norm one, and

\[
|x_{n-1}-x_1|\le |x_{n-1}-x_n|+|x_n-x_1|,
\]

so its energy on C_{n−1} does not exceed its energy on C_n. Restriction identifies Z with a compact symmetric set of index at least k−2, admissible for b_k(C_{n−1}). This proves (11).

Starting from b₄(C₅)=2 and repeatedly applying (11),

\[
b_{n-1}(C_n)\ge b_{n-2}(C_{n-1})\ge\dots\ge b_4(C_5)=2.
\]

The degree-two bound f≤2||x||₁ gives the reverse inequality. Hence b_{n−1}(C_n)=2 for every n≥5.

## 6. Computational exploration and boundaries

Exact integer certificates now accompany the even-cycle manuscript, including b₄(C₇)=3/2 and b₄(C₉)=1. A uniform certificate and an analytic lower bound give the full even-cycle formula there. Independent review remains pending. None of those computations is used in the analytic C₅ proof above.

The companion hardness theorem and the present algorithm concern the same exact centered invariant. Together they place every fixed b_k on connected graphs on the hard side of polynomial-time exact computation, while the fourth value is concretely decidable by an exponential-size integer-linear-algebra calculation. They leave the source's larger-index topological questions and its general cycle formula open.

## Priority qualification for cycle companions

The cycle identities are preserved as uncounted derivations. Lists of all 1-Laplacian eigenvalues do not identify their genus min–max ordering. In particular, Deidda, Tudisco and Zhang, arXiv:2504.03566v2, Example 8.14 ([primary paper](https://arxiv.org/pdf/2504.03566)), gives the uncentered third value c₃(C₅)=1 while the corresponding three-way Cheeger quantity is 2. Thus the tempting substitution of the formula 2/floor(n/k) for all uncentered min–max values is invalid; it does not supply a prior proof of the centered pentagon conclusion. A broader exact priority comparison remains pending. No original-solution credit is requested for this companion.
