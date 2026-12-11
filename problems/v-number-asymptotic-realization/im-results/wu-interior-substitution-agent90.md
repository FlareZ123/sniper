# Wu-type interior-face substitution: exact 37/25 rank-chain ratio

Agent 90, 2026-12-11. New author-level companion construction, independent review and external-priority assessment pending.

**Theorem.** For every field of characteristic different from two and all positive integers \(s,k\), there exist non-Artinian monomial ideals \(I_s\) with
\[
 v(I_s^k)=k+37s,\qquad \operatorname{reg}(I_s^k)=2k+25s.
\]
Thus \(b/d=37/25\), strictly exceeding \(10/7\) and \(19/14\). The construction uses a new outer geometry, not an improvement to the prior restricted pure full-skeleton upper theorem.

## 1. Explicit outer complex, certified over all odd characteristics

Work on \(\mathbb Z/13\mathbb Z\), and generate 6-facets by applying the 39 maps \(i\mapsto ai+b\), \(a\in\{1,3,9\}\), to the following six sets:
* 0 1 2 3 4 7
* 0 1 2 3 4 8
* 0 1 2 3 6 8
* 0 1 2 4 5 8
* 0 1 2 4 7 9
* 0 2 5 7 8 9

Their downward closure \(L\) has f-vector (13,78,286,533,468,156). The orbit representatives were reconstructed by enumerating the invariant 6-facet orbits and imposing ridge degree two, the published Wu f-vector, and the missing-face conditions; the proof below does not depend on identifying the result topologically with the Wu manifold.

Let \(x=12\), \(M=L-x\). The exact Python certificate [wu_interior_certificate90.py](../sims/wu_interior_certificate90.py) establishes:
1. Every minimal nonface of \(L\) has size four, and each 5-set contains zero or two missing four-sets.
2. \(M\) is pure, with 84 facets of size six, 126 missing four-sets and 56 triples \(T\) such that \(T\cup\{x\}\notin L\).
3. For every face \(F\) of \(M\), \(\widetilde H_j(\operatorname{lk}_M F;K)\) vanishes except possibly for \(j=5-|F|\). Its dimension at that index is 1 if \(F\cup\{x\}\notin L\), and 0 otherwise.

The certificate computes signed boundary ranks of the links in augmented chain complexes by exact column elimination in \(\mathbb Z[1/2]\), using only pivots whose numerators and denominators are powers of two. Normalizing and subtracting these columns is valid over every field of characteristic different from two, and all exact zeros remain zeros. The computed ranks therefore apply uniformly in those characteristics. The stabilizer of \(x\) under the affine group is used only to reduce the link enumeration to 352 representatives; the script checks that their orbits cover all 1040 faces. Output: 4064 pivots, maximal power of two 1. In particular Reisner gives CM, and \(M\) itself is acyclic. This independent explicit certificate also supplies the previously source-based (6,8,6) label proof.

## 2. General weighted interior formula

Let \(M\) be a pure Cohen–Macaulay complex on \(n\) vertices with facets of size \(h\) and no missing faces of sizes other than \(q\). Assume each \((q+1)\)-set contains zero or at least two missing \(q\)-sets. Let \(H=M^*\). Substitute disjoint monomial labels \(P_i\) into \(I_H\) as in [A36](composed-labels-agent36.md): replace a generator \(\prod_{i\in S}t_i\) by the product ideal \(\prod_{i\in S} P_i\), and sum over generators.

Write \(a_i=\alpha(P_i),v_i=v(P_i),r_i=\operatorname{reg}(P_i)\). Let \(\mathcal E\) be the missing \(q\)-sets of \(M\), \(\mathcal F\) the facets of \(M\), and \(\mathcal T\) the inclusion-minimal faces \(F\) with nonzero top reduced link homology \(\widetilde H_{h-|F|-1}(\operatorname{lk}_M F;K)\). Then
\[
\begin{aligned}
 \alpha(A)&=\sum_i a_i-\max_{F\in\mathcal F}\sum_{i\in F}a_i,\\
 v(A)&=\sum_i a_i+\min_{E\in\mathcal E}\sum_{i\in E}(v_i-a_i),\\
 \operatorname{reg}(A)&=\sum_i r_i-h-\min_{F\in\mathcal T}\sum_{i\in F}(r_i-1).
\end{aligned}
\]
The alpha expression is the minimal generator support complement of a facet of \(M\). Facets of \(H\) are the complements of missing \(q\)-sets of \(M\); a face of \(H\) lies in a unique facet precisely when it is itself a facet, by the no-singleton condition on \(q+1\)-sets. A36's prime-colon formula therefore gives the second expression.

For regularity use the exact substituted-resolution formula of A36, \(\operatorname{reg}(A)=\max_{\beta_{p,S}(I_H)\ne0}(\sum_{i\in S}r_i-p)\). By Hochster the nonzero Betti condition is nonzero reduced homology in degree \(|S|-p-2\) of \(H[S]\). For \(F=V\setminus S\), this induced complex is the Alexander dual on \(S\) of \(\operatorname{lk}_M(F)\) if \(F\in M\); otherwise it is a simplex and contributes no Betti term. Combinatorial Alexander duality transforms the homology degree to cohomology degree \(p-1\) of the link. Since \(M\) is CM and pure, the only possible degree is \(h-|F|-1\), so \(p=h-|F|\). Consequently the contribution is
\[
\sum_{i\notin F}r_i-h+|F|=\sum_i r_i-h-\sum_{i\in F}(r_i-1).
\]
Since \(r_i\ge1\), a minimum over all top-homology faces equals the minimum over inclusion-minimal ones. This proves the formula.

For the explicit \(M\), \(\mathcal T\) consists precisely of the 56 triples whose union with \(x\) is missing: the certified link homology characterization and the uniform missing-four property imply this. In particular the minimum weight for uniform \(r\) is \(3(r-1)\), not \(r-1\) as in the older pure hypertree outer families.

## 3. Label and all-power consequence

Substitute twelve disjoint copies of the cubic unimodular seed from [A92](unimodular-seed-agent92.md), independently reviewed by A36 and A79. The input labels have \(\alpha=v=r=3\) over all fields. With \(n=12,h=6,q=4\), the formula gives
\[
 \alpha(A)=18,\quad v(A)=36,\quad \operatorname{reg}(A)=36-6-3(3-1)=24.
\]
For \(s\) ranks, all row labels copies of \(A\), use the common-degree [A25 rank-chain compression theorem](rank-chain-compression-agent25.md), \(m=2s+2\). The two budgets are \(1+s(\min(36,2\cdot18-1)+2)=1+37s\) and \(1+s(24+1)=1+25s\). Thus the theorem follows at all positive powers. No additional characteristic restriction beyond 2 comes from the seed.

**Scope:** This proves a new lower bound on the envelope, not optimality, nor a new count of original open questions. It also supplies an explicit computationally certified independent realization of the simpler Wu-deletion label. The source of inspiration is Lutz's Wu triangulation and the missing-face discussion by Novik–Zheng (see [previous proof](wu-manifold-high-v-agent90.md)); all properties needed for the stronger construction are checked directly by the exact certificate, so no inaccessible triangulation archive is required. The algebraic/topological identities and A25 compression are mathematical bridges rather than a fully formalized Lean proof.
