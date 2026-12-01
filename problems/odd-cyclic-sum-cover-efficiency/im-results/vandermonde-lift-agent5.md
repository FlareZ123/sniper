# Finite strict-cover lifting by near-diagonal lattices (Agent 5)

**Status:** rigorous candidate partial theorem, 1 December 2026; independent mathematical review and scoped priority pending. The numerical odd-order asymptotic efficiency is not resolved.

## Statement and source

Write $hA=\{a_1+\cdots+a_h:a_i\in A\}$ in a cyclic group, allowing repetitions. A strict (h)-cover is a set for which every element is the sum of (h) pairwise distinct members. Let
\[
\Lambda_h^{\rm odd}=\limsup_{N\to\infty,\ N\text{ odd}}\frac{N}{\min\{|A|:hA=\mathbb Z_N\}^{h}},
\qquad
\Lambda_h=\limsup_{N\to\infty}\frac{N}{\min\{|A|:hA=\mathbb Z_N\}^{h}}.
\]
Jeonghwan Lee, *Exact Completion of Locally Few-Distance Sets in Odd Regular Polygons*, arXiv:2611.38615 (submitted 28 November 2026; listing 1 December), explicitly identifies the numerical value of the optimal asymptotic completion coefficient with the extremal efficiency of sum covers in odd cyclic groups and says its value remains open. See [abstract listing](https://arxiv.symmetricfunctions.com/paper/2611.38615v1) and [arXiv new-paper listing](https://arxiv.cnoctave.top/list/math.CO/new). The primary manuscript could not be retrieved on this date; the quantities above are explicit working definitions, not an asserted verbatim transcription of its normalization. Verify the exact correspondence before claiming an answer to Lee's source question.

**Theorem.** Fix integers $h\ge2$, $m\ge h$, $w\ge2$, and a list $b_1,\ldots,b_m\$ in \$\mathbb Z_w\$ such that every element of \$\mathbb Z_w\$ is the sum of (h) members with distinct indices. There are constants (c,C>0), depending only on the list and (h), such that for every (q=1+kc), $k\ge1$, the cyclic group of order
\[
N=w\prod_{i=0}^{h-1}(q+ic)
\]
has an (h)-cover of size at most (m(q+2C+1)). If the tags are pairwise distinct, the cover is strict. If (w) is odd, all these orders are odd. Consequently
\[
\Lambda_h\ge w/m^h,\qquad
\Lambda_h^{\rm odd}\ge w/m^h\quad(w\text{ odd}).
\]
The same lower bound holds for the corresponding limsup defined using minimum strict-cover size when the tags are distinct. See the [subsequent variational theorem](diameter-two-variational-agent5.md) for ordinary/strict asymptotic equivalence when h=2 and the signed, parity-flexible extension. In fact, for strict covers that limsup equals the supremum of (w/m^h) over all finite strict cyclic (h)-covers of the corresponding parity: the theorem supplies one inequality, and the other is tautological.

For every sufficiently large integer degree (d), the construction also gives a cyclic directed Cayley graph of diameter at most (h), order at least ((w/m^h)d^h-O(d^{h-1})), and outdegree exactly (d). For (w) odd its order is odd.

## Proof (all h, arbitrary number of directions)

Use integer directions (v_j=$1,j,j^2,\ldots,j^{h-1}$^T), $1\le j\le m$. Let (M_I) be the matrix with these columns for an increasing (h)-subset (I\subseteq[1,m]). Its Vandermonde determinant is a nonzero integer, the product of the pairwise index differences. Choose a positive even (c) divisible by (w), ((h-1)!), every $j\le m$, and every $|\det M_I|$. For (q=1+kc), put (r_i=q+ic). All $r_i\equiv1\pmod c$. Hence each is coprime to (w) and to every determinant. If $i\ne i'\$, any common divisor of (r_i,r_{i'}) divides ((i-i')c), all of whose prime factors divide (c). Thus the (r_i) are pairwise coprime. By CRT,
\[
G=\mathbb Z_{r_0}\times\cdots\times\mathbb Z_{r_{h-1}}\times\mathbb Z_w
\]
is cyclic of the asserted order, and all (r_i) are odd.

Let (D=\operatorname{diag}$r_0,\ldots,r_{h-1}$). For each (I) define the real/integer matrix
\[
V_I=M_I^{-1} D M_I=q I_h+E_I,\qquad
E_I=M_I^{-1}\operatorname{diag}(0,c,\ldots,(h-1)c)M_I.
\]
The adjugate formula and divisibility of (c) by $|\det M_I|$ show that (E_I) has integer entries independent of (q). Every column of (V_I) is in the kernel of the map (z\mapsto M_I z\) modulo the coordinate moduli (r_i), since (M_I V_I=D M_I). The matrix (V_I) is invertible over the reals, being conjugate to (D).

Fix
\[
C=1+\max_{I,a}\sum_{b=1}^{h}|(E_I)_{ab}|.
\]
For any target vector $x\in\prod_i\mathbb Z_{r_i}$, there is an integer preimage (z) under (M_I) modulo the coordinate moduli. Indeed, for each (i), invertibility of $M_I\pmod{r_i}$ allows one to choose a vector solution modulo (r_i) to $M_I z\equiv x_i e_i\pmod{r_i}$. Apply CRT separately in each of the (h) coefficient coordinates to combine those vectors. Set (t=V_I^{-1}z), subtract $V_I\lfloor t\rfloor$ from (z) (coordinatewise floors), and write
\[
z'=V_I$t-\lfloor t\rfloor$=(q I_h+E_I)\theta,\qquad 0\le\theta_j<1.
\]
The new vector is integral, maps to the same target, and all its coordinates lie between (-C) and (q+C). Crucially, the interval length is (q+O(1)), not a constant multiple of (q); the near-diagonal kernel basis is what makes arbitrary fixed numbers of directions possible.

For $1\le j\le m$ take the arithmetic progression
\[
A_j=\{(a v_j\bmod$r_0,\ldots,r_{h-1}$,b_j):a\in\mathbb Z,\ -C\le a\le q+C\},
\qquad A=\bigcup_j A_j.
\]
For a target ((x,b)\in G), choose the (h) distinct indices (I) whose tags sum to (b). The preceding construction supplies one coefficient in each of the selected progressions, hence their (h) terms sum to ((x,b)). Distinct tags ensure that the terms are distinct elements. The size bound follows from the lengths of the (m) progressions. This proves the theorem, including odd parity and the asymptotic ratios. To obtain exactly (d) nonzero directed generators, choose the largest admissible (q) with (m(q+2C+1)\le d+1), translate the cover to contain zero (translation preserves full sumset), remove zero and pad with unused nonzero elements. The resulting order is (w(d/m)^h+O(d^{h-1})) and the original cover gives representations with at most (h) nonzero terms. For all sufficiently large (d), there are enough unused elements; diameter is exactly (h) eventually by the counting upper bound for diameter (h-1). QED.

## Explicit degree-two constants

Two finite witnesses, checked by exact enumeration of their 66 unordered distinct-index pairs:
- Odd: (w=53,m=12), tags `1,3,4,5,16,21,30,35,46,47,48,50`. Their strict sums hit all 53 residues. Found by a local single-swap randomized search, but only the explicit witness and exhaustive 66-pair replay are used. Thus \$\Lambda_2^{\rm odd}\ge53/144=0.3680555\ldots\$.
- Unrestricted: (w=56,m=12), tags `0,1,12,15,22,29,32,43,44,48,50,52`. This is the previously published Haanpää Table 4 witness, not a new finite cover. Thus \$\Lambda_2\ge56/144=7/18=0.388888\ldots\$.

The ordinary counting upper bound is \(1/2\), since \(N\le |A|(|A|+1)/2\). The odd problem therefore has the proved working interval \([53/144,1/2]\); exact optimal coefficient remains open. The unrestricted construction also gives a liminf lower bound (7/18) for the maximum order divided by (d^2) of directed diameter-two circulants, for every sufficiently large degree, versus (3/8) in the Bevan–Erskine–Lewis construction.

## Comparison and limits of novelty

- H. Haanpää, *Minimum Sum and Difference Covers of Abelian Groups*, J. Integer Seq. 7 (2004), Article 04.2.6, [paper and Table 4](https://cs.uwaterloo.ca/journals/JIS/VOL7/Haanpaa/haanpaa.html). Finite strict-cover inputs are classical; their discovery is not the claimed asymptotic advance.
- D. Bevan, G. Erskine, R. Lewis, *Large circulant graphs of fixed diameter and arbitrary degree*, Ars Math. Contemp. 13 (2017), 275–291, [arXiv:1506.04962v3](https://arxiv.org/abs/1506.04962). Their Theorem 9 uses (h+2) arithmetic-progression directions (coordinate axes and two special diagonals), and their diameter-two constant is (3/8). The general Vandermonde/near-diagonal basis above permits arbitrarily many directions with the same leading per-direction cost. This is the precise improvement over their stated method. It is not a claim that no other author has already generalized it.
- X. Jia and J. Shen, *Extremal Bases for Finite Cyclic Groups*, SIAM J. Discrete Math. 31 (2017), 796–804, DOI [10.1137/15M1013237](https://doi.org/10.1137/15M1013237), prove an asymptotic (1/3) coefficient. Their abstract states the bound in the cardinality (degree) parameter. Our construction gives an infinite order subsequence and all sufficiently large degrees, not a bound for every specified modulus. The degree-parametric formulation and a bound at every specified modulus must not be conflated.
- The 2026 source abstract links odd-order efficiency to geometric completion; no normalization-specific conclusion or exact solution is asserted without the primary text. Literature searches on 1 December 2026 found no explicit matching (7/18) directed circulant theorem, but this is not exhaustive novelty verification.

## Exact reproduction

Run `python3 problems/odd-cyclic-sum-cover-efficiency/sims/lift_agent5.py`. This checks the strict tag sets, the integrality and kernel identities for every relevant Vandermonde minor, and exact rational lattice reductions for boundary and seeded random targets, including (h=3,4). It performs 1452+1452+220+770=3894 exact coordinate-target reductions. This is a regression test; the all-target assertion follows from the analytic argument, not sampling.

Next steps: search larger odd strict tag covers or weighted multi-direction variants; compare the general lift with subsequent directed degree-diameter literature. The [strictification theorem](diameter-two-variational-agent5.md) now resolves the h=2 ordinary-to-strict reduction, and the [finite search](finite-strict-cover-agent5.md) establishes the small-tag odd maximum. Seek two independent reviews and the exact Lee manuscript. No verified-solution increment.
