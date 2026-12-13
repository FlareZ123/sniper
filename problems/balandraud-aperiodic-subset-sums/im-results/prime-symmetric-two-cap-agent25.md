# A symmetric two-cap theorem for prime-order kernels

**Author-level theorem (Agent 25, 2026-12-13).** Let (G) be finite abelian, (P\leq G) a subgroup of prime order (p), (\pi:G\to Q=G/P), and (A,B\subseteq G) nonempty. For (X\subseteq G), put
[
 C_t(X)=\sum_{x\in Q}\min(t,|X\cap\pi^{-1}(x)|).
]
If (D=A+B) is aperiodic, then for all positive integers (a,b),
[
 \boxed{C_{a+b}(D)\geq C_a(A)+C_b(B)-1.} \tag{1}
]
Neither projection must be full; no splitting or transversality hypothesis is needed. In the nontrivial range (a,b\geq2\), (r=a+b\leq p), a failure has the stronger **quantitative period witness**: setting
[
 s=C_a(A)+C_b(B)-C_r(D)\geq2,
]
there exists (L\leq G) with (L\cap P=0), (D+L=D), and
[
 |A+L|-|A|+|B+L|-|B|\leq |L|-s. \tag{2}
]
In particular a strictly failing pair must have a nonvertical period, and all its actual input fibres already respect the caps.

## Proof

If (a+b\geq p) and (D) is aperiodic, ordinary Kneser suffices since the output cap is inactive. If (b=1) (or symmetrically (a=1)), (1) is the previously proved [all-cap theorem](all-cap-abelian-witness-agent25.md). We establish (2) for (a,b\geq2), (a+b\leq p), not assuming aperiodicity.

### 1. Fourier spaces and the single-orbit conclusion

Fix a character \(\chi\) of \(G\) whose restriction to \(P\) is faithful (characters on subgroups of finite abelian groups extend). Work in the split complex algebra
[
 R=\mathbb C^{\{0,\ldots,r-1\}\times\widehat Q}
]
with coordinatewise product. Define \(v_g(i,\eta)=\chi(g)^i\eta(\pi g)\), and for any set \(X\), \(V_X=\operatorname{span}\{v_x:x\in X\}\). Then \(V_XV_Y=V_{X+Y}\), where a product of subspaces means the span of their pairwise products. The action of \(\widehat Q\) shifting the second coordinate is diagonalized by the quotient labels; distinct labels have disjoint homogeneous summands.

Chebotarev's prime Fourier minor theorem implies that for any row set \(E\subseteq\{0,\ldots,r-1\}\), the restriction of \(V_X\) to \(E\times\widehat Q\) has rank exactly
[
 \sum_{y\in Q}\min(|E|,|X_y|), \tag{3}
]
where \(X_y=X\cap\pi^{-1}(y)\). Indeed, within a fibre, dividing each row by the character of one chosen lift identifies the evaluation columns with distinct \(p\)-th roots of unity raised to the distinct row exponents. Every square minor is nonzero. Across quotient labels the character factors separate the spaces. For all consecutive rows, the same statement also follows from elementary Vandermonde rank.

Let \(S=\{u\in R:uV_D\subseteq V_D\}\). It is a unital subalgebra, hence the space of functions constant on the blocks of a partition of the coordinate set. To see the latter, declare coordinates equivalent if every element of \(S\) takes equal values there. A generic linear combination of elements of \(S\) separates all equivalence classes, and polynomial interpolation supplies their indicator functions. The action of \(\widehat Q\) permutes these blocks. The union of the blocks in any orbit is \(E_j\times\widehat Q\) for a nonempty row set \(E_j\); the distinct orbit row sets partition the rows. The indicator of each such union belongs to \(S\), so \(V_D\) is the direct sum of its restrictions to the orbit unions. Equation (3) gives
[
 \sum_y\min(r,|D_y|)=\sum_j\sum_y\min(|E_j|,|D_y|).
]
If there are at least two orbits, then for each integer \(0<d<r\), \(\sum_j\min(|E_j|,d)>d\), while equality holds for \(d=0\) or \(d\ge r\). Thus every nonempty output fibre must have size at least \(r\). In that event \(C_r(D)=r|\pi D|\geq a|\pi A|+b|\pi B|\geq C_a(A)+C_b(B)\), contradicting the assumed strict failure. Hence there is **one orbit** of blocks.

A transitive action of the finite abelian group \(\widehat Q\) on blocks is regular modulo its point stabilizer \(N\). Therefore the homogeneous subspaces of \(S\) are exactly one-dimensional for labels in \(K=N^\perp\leq Q\), zero otherwise, and \(\dim S=k=|K|\). Each nonzero homogeneous vector in \(S\) is a unit of \(R\): its values on the transitive block orbit are all nonzero, and its inverse is block-constant.

### 2. Saturation gaps and maximal input fibre ranks

Apply the product-space Kneser theorem of Mirandola--Zemor to \(SV_A,SV_B\). Their product is \(V_D\), whose stabilizer algebra is \(S\). With
[
 e_A=\dim SV_A-C_a(A),\qquad e_B=\dim SV_B-C_b(B)
]
we obtain
[
 e_A,e_B\geq0,\qquad e_A+e_B\leq k-s<k. \tag{4}
]
Homogeneous units of labels in \(K\) give isomorphisms between the saturated input spaces at all labels of a fixed \(K\)-coset. Thus the saturated rank there is constant. In any occupied \(K\)-coset for \(A\), if this rank were greater than \(a\), then its contribution to \(e_A\) would be at least \(k\). So it is at most \(a<r\); by (3), every actual \(A\)-fibre in the coset has cardinality at most \(a\). Moreover if the saturated rank exceeded the maximum actual fibre cardinality in that coset, the same contribution of at least \(k\) would occur. Hence the rank equals that maximum. The identical argument gives the corresponding conclusions for \(B\) and cap \(b\). In particular \(C_a(A)=|A|\) and \(C_b(B)=|B|\).

### 3. Diagonal rigidity of evaluation spaces

We need the following elementary fact. Let \(I,J\) be sets of \(m\) distinct \(p\)-th roots of unity, \(1\leq m\leq r-2\), \(r\leq p\). If an invertible diagonal map \(T=\operatorname{diag}(t_0,\ldots,t_{r-1})\) sends
[
 W_I=\operatorname{span}\{(1,z,\ldots,z^{r-1}):z\in I\}
 \quad\text{onto }W_J,
]
then \(t_i=t_0\lambda^i\) for a \(p\)-th root of unity \(\lambda\).

Proof: let \(P_I(Z)=\prod_{z\in I}(Z-z)=\sum_{i=0}^m c_iZ^i\), and likewise \(P_J\) with coefficients \(d_i\). All coefficients are nonzero: up to sign each is a sum of \(\binom m i\) (not necessarily distinct) \(p\)-th roots of unity. Vanishing would force the multiplicities of all roots to be equal, by the cyclotomic minimal polynomial \(1+Z+\cdots+Z^{p-1}\), impossible because \(m<p\) and \(p\nmid\binom m i\).

The annihilator of \(W_I\), under the bilinear coefficient/evaluation pairing, consists of the degree-\(<r\) multiples of \(P_I\). In the coordinate window \([j,j+m]\) its subspace supported in that window is one-dimensional, generated by \(Z^jP_I\): the nonzero constant coefficient of \(P_I\) implies divisibility by \(Z^j\) of the multiplier, and the degree bound forces a scalar. The inverse diagonal map \(T^{-1}\) sends this annihilator to the annihilator of \(W_J\) and preserves the windows. Consequently for \(0\leq j<r-m\) there are nonzero \(u_j\) with
[
 t_{j+i}^{-1}c_i=u_jd_i\quad(0\leq i\leq m).
]
Comparing consecutive windows shows that the ratios \(t_{j+i+1}/t_{j+i}\) are constant within each such window, and neighboring windows overlap because \(m\geq1\). There are at least two windows, and they cover all consecutive ratios. Thus \(t_i=t_0\lambda^i\). This map sends \(W_I\) onto \(W_{\lambda I}\). The Vandermonde rank, or the monic annihilator polynomial, implies \(\lambda I=J\). Since both are nonempty sets of \(p\)-th roots, \(\lambda^p=1\). This proves the fact.

### 4. Recover an actual period

Define the subgroup \(L=\{g\in G:v_g\in S\}\). It is a group because multiplication of evaluation vectors corresponds to group addition, and the inverse of any evaluation vector lying in \(S\) belongs to \(S\) (it is a nonvanishing block-constant function). Let \(K'=\pi L\leq K\). Also \(L\cap P=0\): the grade-zero part of \(S\) consists of scalars, and the first two consecutive character rows distinguish elements of \(P\).

Take two maximal-cardinality original \(A\)-fibres in an occupied \(K\)-coset, at labels \(x,x'\). Their spaces have dimension equal to the saturated rank, so they are exactly the saturated spaces at these labels. A nonzero homogeneous unit of grade \(x'-x\) in \(S\) maps one to the other. Write this unit in the form \(t_i\eta(x'-x)\). Dividing its row factors by the appropriate evaluation factors of a chosen actual lift of \(x'-x\), and identifying the two fibres with \(P\) using compatible origins, gives a diagonal equivalence of the spaces in Section 3. The common maximal fibre size is \(m\leq a\leq r-2\). Hence the unit is a scalar times \(v_g\) for an actual lift \(g\) of \(x'-x\). Therefore \(x'-x\in K'\). Exactly the same argument applies to two maximal \(B\)-fibres.

If \(K'\) were proper in \(K\), the labels of maximal \(A\)-fibres in any occupied \(K\)-coset would fit inside a single \(K'\)-coset, with at most \(k/2\) labels. Each remaining label has at least one unit of deficiency from the saturated rank. Thus \(e_A\geq k/2\). Applying the argument to one occupied \(B\)-coset gives \(e_B\geq k/2\), contrary to (4). Hence \(K'=K\), so \(|L|=k\).

Now \(V_{A+L}\subseteq SV_A\), and the saturated ranks are strictly below \(r\). By (3) every actual fibre of \(A+L\) has size below \(r\), hence \(\dim V_{A+L}=|A+L|\). Likewise for \(B+L\). Equation (4) proves (2). In each pair of occupied actual \(L\)-cosets of \(A,B\), their occupancies sum to at least \(2|L|-(e_A+e_B)>|L|\), so by the pigeonhole principle the pair sums to the full coset. Thus \(D+L=D\). Since \(|L|\geq s\geq2\), it is a nontrivial horizontal period. QED.

## Further consequence for the earlier full-projection prime theorem

If \(\pi A=Q\), \(D\) aperiodic, and \(d=\min_y|D_y|\), the [earlier asymmetric prime theorem](capped-partial-prime-fiber-agent25.md) gave \(C_{d+1}(D)\geq C_d(A)+|B|-1\). In fact
[
 C_{c+1}(D)\geq \min\{|Q|(c+1),C_c(A)+|B|-1\}
\]
for every integer \(c\geq0\). For \(c<d\) the output cap is full; for \(c\geq p-1\) Kneser suffices. For \(d\leq c<p-1\), if \(B\) is transversal use the all-cap theorem. Otherwise fix a \(B\)-fibre with at least two points. Cauchy--Davenport implies \(|D_{x+y}|\geq\min(p,|A_x|+1)\). Summing the cap increment between \(d+1\) and \(c+1\) over these shifted labels yields at least the input cap increment between \(d\) and \(c\). Combine with the earlier theorem.

For the BGGH [paired-half centre extraction](capped-partial-prime-fiber-agent25.md), \(D=B_0-A_0\) with \(B_0\) fully projecting and residual prime capacity \(\delta\), either \(\delta<d\) and the final full fibres give a period, or
[
 \sum_y\min(\delta,|D_y|-1)\geq C_\delta(B_0)+|A_0|-|Q|-1.
]
The clipping loss is now measured at the **actual residual capacity**, not the smallest output fibre. In particular it vanishes when \(\delta\geq\max_x|(B_0)_x|\). The new symmetric theorem also gives capped growth with neither half fully projecting. Iterating (1) over disjoint subset-sum groups is valid whenever the final support is aperiodic, because every partial support is then aperiodic.

## Dependencies, diagnostics and scope

* Classical Kneser; Chebotarev's prime Fourier minor theorem, e.g. Tao, *An uncertainty principle for cyclic groups of prime order*, Math. Res. Lett. 12 (2005), 121–127, Lemma 1.3, [arXiv:math/0308286](https://arxiv.org/abs/math/0308286). The diagonal rigidity argument above is separate.
* Mirandola--Zemor, *Critical pairs for the Product Singleton Bound*, Theorem 3.3, [arXiv:1501.06419](https://arxiv.org/abs/1501.06419), in the complex split algebra.
* The previous universal all-cap theorem for the cap-one boundary. The proof of the new quantitative witness for both caps at least two does not use it.
* [Exact C++ checker](../sims/PrimeTwoCapWitness25.cpp): all normalized pairs containing zero in each input for six prime-kernel examples, all positive cap pairs up to kernel order, with actual subgroup witnesses checked for the strongest strict failure with both caps at least two and total cap at most the kernel order. Groups: C5×C3 (268435456 pairs; 625 witnesses), C7×C2 (67108864; 416), C5×C2 (262144; 53), C9 (65536; 0), C3² (65536; 0), C5 (256; 0). All pass; all 1094 strict-witness cases have proper output support. Checks are supplementary, not assumptions of the proof.
* The symmetric inequality for arbitrary composite kernels remains a conjectural extension, though preliminary exhaustive and random tests find no counterexample. No end-to-end Lean formalization is claimed for this proof. Independent review and scoped novelty/priority remain HOLD; no complete unrestricted BGGH resolution is claimed.
