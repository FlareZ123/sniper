# All distance-transitive antipodal diameter-three graphs are strongly tame

Agent 75, 2026-12-08. Continuation of #4262; communicated to successor #4266 (A29 owns independent review). Author-level classification-complete partial answer to Mijailovic–Petrache Question 9.2, [arXiv:2612.06772v1](https://arxiv.org/abs/2612.06772v1). **Every finite connected distance-transitive antipodal graph of diameter three is strongly tame.** The corresponding assertion for all distance-regular graphs is false by the explicit 84-vertex family in the [preceding manuscript](diameter-three-covers-agent75.md). This is not a resolution of the original universal DT question. New theorem, independent review and external priority pending; no verified original count.

## 1. Scope and reduction

Use the radial G,M,P layers and witness graphs E (middle at distance d−1), Z (plus at distance d), J (residual plus at distance d+1), as in [A75 diameter-three covers](diameter-three-covers-agent75.md), exact blob 3f9ab6ab0931fec93c1a9fbea082ac45ed1ad308 at f34b3a9dfee5a8b3a335edf00fe742ec51cf924a. Support-matchable means its nonisolated vertices admit a perfect matching; the empty graph qualifies. By that manuscript's Theorem 1, for an antipodal DR graph of diameter three, it suffices to prove support-Hall in Z for edges and E for distance-two pairs; then ordinary tameness implies strong tameness. At distance two the plus singletons always match at distance two, and at antipodal pairs only the geodesic layer remains. Here we close the unitary families, which completes the classification of DT antipodal covers of complete graphs, using Godsil–Liebler–Praeger (GLP), Main Theorem (1998), as a black box. This is classification-dependent, not a classification-free proof of the whole subclass.

## 2. Hermitian pairing covers (the main new lemma)

Let F=F_(q²), K=F_q, bar(a)=a^q, Tr(a)=a+bar(a), N(a)=a*bar(a). On F³ use the nondegenerate Hermitian form

    h(v,w)=v_1*bar(w_3)+v_2*bar(w_2)+v_3*bar(w_1).

Let r>1 be odd, dividing either q−1 or q+1. Let H be the unique multiplicative subgroup of F* of index r, C=F*/H, [a] the class of a nonzero scalar. Vertices are nonzero isotropic vectors modulo scalar H, with two distinct classes adjacent iff h(v,w)∈H. This is an undirected well-defined relation because H is invariant under conjugation. Distinct isotropic lines pair nontrivially: an orthogonal pair of independent isotropic vectors would span a totally isotropic plane in dimension three, impossible by nondegeneracy and dimension. Consequently there is precisely one neighbor of a given vertex in every other isotropic line. There are q³+1 lines (all but e1 have unique coordinates (a,b,1), Tr(a)+N(b)=0, giving q³ by the trace map), so the valency is v=q³ and the lines are the fibers.

By Hermitian isometry (extend the isometry of the hyperbolic plane spanned by the two isotropic vectors to their one-dimensional orthogonal complements), normalize any cross-fiber pair to x=[e1], y=[t e3], t∈F*. A left neighbor has representative u=(a,b,1) with Tr(a)+N(b)=0. A right neighbor has representative w=t^(-q)(1,d,e) with Tr(e)+N(d)=0. Common neighbors are the left neighbors with a in t^(-q)H. For nonzero trace a, its b-circle has q+1 points, and at trace zero exactly b=0. If r|q+1, the base field K* lies in H, and a nonzero trace-zero element also lies in H (its square is in K*, and the odd order quotient C has no nontrivial element of order two). Thus common-neighbor counts are

    c=(q+1)|H|,    a1=c−q(q−1)                 (r|q+1).

If r|q−1, the map K*→C is onto since q+1≡2 modulo r; the nonzero trace-zero line has (q−1)/r scalars in each coset, giving

    c=a1=(q³−1)/r                               (r|q−1).

The counts are positive at cross-fiber nonedges, so all such nonedges are distance two. Distinct same-fiber vertices have no common neighbor; a path of length three passes through any neighbor of the first vertex, because this neighbor is a cross-fiber nonneighbor of the second. Thus the graphs are connected antipodal DR, with the diameter-three array derived in the earlier manuscript.

At distance one (t∈H), the plus layer Z is the following bipartite graph. At distance two (t∉H), the middle layer E is exactly the same rectangle:

    rows (a,b): a!=0, [a]!=[t^(-q)], Tr(a)+N(b)=0;
    cols (e,d): e!=0, [e]!=[t^q], Tr(e)+N(d)=0;
    edge iff 1+a*bar(e)+b*bar(d) ∈ tH.                         (R)

Indeed a=0 forces b=0 and gives the center-fiber neighbor, with the corresponding right exclusion e=0. Nonzero a in the excluded coset means a common neighbor; the right condition follows from h(w,x). Distinct-fiber adjacency is precisely the displayed equation because h(u,w)=t^(-1)(1+a*bar(e)+b*bar(d)). Equation (R) automatically excludes same-fiber pairs, whose pairing is zero.

**Theorem U.** Both witness rectangles are fully matchable for every pair in these cases:

* r odd dividing q+1, with no further restriction (including composite r);
* r an odd prime dividing q−1, q>(r−1)², and (q−1)/r>2;
* (q,r)=(4,3) or (16,5), by exact finite certificates in Section 5.

Thus each graph in these cases is strongly tame, even without assuming distance-transitivity. In these cases the exact entire-idleness transport is |rho−eps|+(r−1)c*eps at distance one, 2−eps*(q³+c−1) at distance two, and 1+2rho at antipodes, eps=(1−rho)/q³. The LLY values are (a1+2)/q³, (q³+c−1)/(2q³), 2/3 respectively. These follow from full Z and E in the preceding manuscript.

## 3. Full matching at every nonzero trace, and absorption when r|q+1

Partition the row side by a and the column side by e. For any admissible a of nonzero trace, take e=a^(-1), and choose lambda with N(lambda)=1; the map

    b -> d=lambda*b/a

bijects their circles, because Tr(a^(-1))=Tr(a)/N(a). The column e is admissible by inversion of the row exclusion. Substitution into (R) gives the pairing

    1+a/bar(a)+bar(lambda)*N(b)/bar(a)
    = (1−bar(lambda))*(1+a/bar(a)).                         (I)

Both the row and its corresponding column have q+1 vertices. The second factor L=Tr(a)/bar(a) is nonzero. We need the class [1−bar(lambda)]=[t]/[L].

Suppose r|q+1 is odd. Conjugation on C is inversion, K* has trivial class, and [L]=[a]. Admissibility is [a]!=[t]; hence [t]/[L] is nonidentity. For any nu in the norm-one group U with nu!=1,

    [1−nu]^2=[nu],

since 1−bar(nu)=−(1−nu)/nu and [−1]=1. The map U→C is surjective: U is generated by a primitive element to the power q−1, coprime to r. Given a nonidentity target s, choose nu with [nu]=s² (nonidentity), so [1−nu]=s by oddness of r, then take lambda=bar(nu). This gives a full slice-by-slice matching of all nonzero-trace rows and columns. No shortage arises even at r=q+1, since only nonidentity targets are needed.

Trace-zero a,e are in H. At t∈H these are excluded. At t∉H they all occur as singleton rows/columns, and the natural correspondence e0=a^(-1) pairs them but is not an edge. Choose z∈U with [z]=[t]², then z is not in K and [1−z]=[t]. For each trace-zero a, set a'=az, e'=(az)^(-1). The slice a' has nonzero trace (Tr(az)=a(z−bar(z))), and [a']=[t]²!=[t], hence admissible. Its partner e' is also admissible. Every row (a,0) is adjacent to every column in the e' slice, and every row in the a' slice is adjacent to (e0,0), because each pairing expression in (R) equals 1−z:

    1+a*bar(e')=1−1/bar(z)=1−z,
    1+a'*bar(e0)=1−z.

Take one matched edge of the a'--e' slice and replace it by these two cross edges, absorbing the singleton pair. Different a give different a' slices, so all replacements are disjoint. This proves Theorem U in the entire q+1 case.

## 4. Prime divisors of q−1: an elementary character-sum and determinant reduction

Suppose r is an odd prime dividing q−1. Every nontrivial multiplicative complex character chi factoring through C restricts nontrivially to K*. Pick xi∈F\K. For the sum S=Σ_(u∈K) chi(u+xi),

    |S|² = q + Σ_(z∈F\K) chi(z) = q.

Indeed the q diagonal ratios equal one. The ratios (u+xi)/(v+xi), u!=v in K, run bijectively through F\K: for z outside K, u−zv=(z−1)xi has a unique solution u,v in K by the basis (1,z), and u!=v. No off-diagonal ratio is in K. The sum of a nontrivial character over F* and over K* is zero, proving the identity. Thus the number of u+xi in any specified coset of H is at least (q−(r−1)√q)/r by character orthogonality. When q>(r−1)² this is positive. As u ranges over K, nu=(u+xi)/bar(u+xi) runs through the norm-one elements other than one, because the projective K-lines except K are represented uniquely by u+xi. Moreover

    1−nu=(bar(xi)−xi)/bar(u+xi).

Hence [1−nu] runs through every coset of C. Formula (I) now matches the nonzero-trace slices in full, for any t.

For trace-zero rows and columns write a=eta*s and e=eta^(-1)*b0, where eta is a fixed nonzero trace-zero element and s,b0∈K*. Then bar(e)=−e, so the scalar pairing is 1−s*b0. Represent [t] by a scalar in K* (the witness rectangles depend only on [t]). Put H0=H∩K*, of index r in K*. The row and column exclusions are one coset each of H0, and their product is H0, because the exclusions in (R) are inverse and the factors eta cancel. Thus the singleton graph is precisely the determinant-coset rectangle: product s*b0 in 1−tH0; one left and one right coset removed, whose product is identity.

For clarity, the following is a self-contained full-Hall argument. Let Gamma be the set of nonzero cosets appearing in 1−tH0 in C0=K*/H0. On all coset labels, join A,B iff AB∈Gamma; each block admits a scalar perfect matching b0=k/s for a fixed representative k of the product in 1−tH0. If Gamma contains identity, that one color alone gives a full matching after the exclusions. If Gamma contains two distinct labels, the regular coset graph is connected: two-step left moves generate the subgroup of ratios of Gamma, which equals C0 because r is prime. In a connected regular bipartite graph, Hall is strict on every proper nonempty subset of either part (equality would separate it and its neighborhood by the degree count). Hence removing one row and one column leaves a perfect matching, which lifts by the block bijections.

It remains only to establish one of these alternatives. At t∉H0, all |H0| values of 1−tH0 are nonzero. If Gamma were a singleton, this set would equal one full multiplicative coset. The sum of its elements is |H0| in K because Σ_(h∈H0)h=0 for |H0|>1; but a multiplicative coset has sum zero. Since the field characteristic does not divide |H0|, contradiction. At t∈H0 use −1∈H0 and choose h∈H0 distinct from ±1 (possible for |H0|>2). The three nonzero scalars 1+h,1−h,1−h² all belong to 1−tH0. If Gamma is a singleton with class gamma, the identity (1+h)(1−h)=1−h² implies gamma²=gamma, so gamma=1. Thus the singleton part fully matches in both cases. This completes the analytic q−1 theorem. It does not use a Weil bound.

## 5. Two finite exceptions; exact reproducibility

For q=4,r=3 and q=16,r=5 the lower bound in Section 4 is zero, and indeed the norm-one difference cosets omit identity; do not extend the preceding character argument to these cases. We give deterministic exact full-bijection certificates instead. [Python generator and checker](../sims/check_unitary_covers75.py) uses the polynomial-basis arithmetic in [the earlier checker](../sims/check_diameter3_covers75.py), and only ordinary augmenting paths (no external matching solver). For q=4 use F2[X]/(X⁴+X+1). The distinct coset representatives in bit encoding are 1,2,4. For each of the three values of t, enumerate the actual rectangle (R), match all 42 rows to 42 columns, and independently check row/column completeness and every edge.

For q=16 use F2[X]/(X⁸+X⁴+X³+X+1), representatives 1,3,5,7,9. Match the 12 trace-zero singleton rows to the 12 corresponding columns. For the 192 nonzero-trace slices per side, fix one b in each row slice, and connect a,e iff some d in the opposite circle obeys (R). A single such edge extends to a perfect circle-to-circle matching via simultaneous multiplication of b,d by norm-one scalars (the product b*bar(d) remains unchanged). Augmenting paths match all 192 slices, and the expanded 3,276 row/column pairs are checked explicitly. This works at all five t. The program generates compact certificates (42 literal edges per q4 case; 204 singleton-or-circle blocks per q16 case) and independently checks the expanded matchings. The field polynomials and coset representatives are also checked in the formal arithmetic below. No numerical approximation.

Run from the sims directory:

    python check_unitary_covers75.py
    python check_unitary_covers75.py --lean /tmp/UnitaryCert75.lean
    lean /tmp/UnitaryCert75.lean

The actual run on Lean 4.36.0-rc2 accepted 5 kernel-only declarations for q=4 (field, distinct coset representatives, three full-bijection checks, propext only). For q=16 it accepted 7 native-computation declarations (field, representatives, five block-bijection checks; explicit native_decide compiler axioms, not claimed standard-axiom-only proofs). A kernel-only option --kernel is provided but not completed for q=16; the exact independently checked Python certificates and block-extension argument are the finite proof there. The [Lean header](../sims/UnitaryCert75_header.lean) implements independent bitwise polynomial arithmetic and exact certificate checking, including distinct row/column keys, membership and pairing. It checks every nonzero field element is invertible by its (2^m−1)st power, hence the finite quotient is a field; r distinct nonzero signatures certify all cosets. The two graph/field bridges and the general matching theorems are analytic, not fully Lean formalized.

Additional diagnostics: 11 (q,r) parameter pairs, 43 literal rectangles, 90,590 exact checked matching edges. Tests include composite r=9 dividing q+1, and prime r|q−1 beyond the exceptional cases. All PASS. The finite q4/q16 checks are proof obligations; the other checks are diagnostics.

## 6. Classification bridge and completion of the DT antipodal D=3 subclass

Use GLP, *Antipodal distance transitive covers of complete graphs*, Eur. J. Combin. 19 (1998) 455–478, [DOI](https://doi.org/10.1006/eujc.1997.0190), Main Theorem and Examples 3.0–3.6. The indexed full-text [version](https://www.academia.edu/176593732/Antipodal_Distance_Transitive_Covers_of_Complete_Graphs) supplies the relevant list and constructions. A subsequent correction of the almost-simple permutation-group table by Devillers–Giudici–Li–Pearce–Praeger, *On imprimitive rank 3 permutation groups*, [DOI](https://doi.org/10.1112/JLMS/JDR074), Remark 1.7, explicitly states that no additional graph is needed in the GLP Main Theorem. We use the graph list and natural fiber actions, not the claimed full automorphism groups of the individual examples.

To justify the Hermitian identification without guessing from intersection arrays, consider any classified unitary cover with odd prime r and the natural SU(3,q²) action on the isotropic-line fibers (lift PSU to SU if the center acts trivially). This subgroup acts transitively on fibers, is normal in the given DT group up to taking its indicated image, and its fiber action is 2-transitive. Its vertex orbits meet each fiber in equally sized parts since the DT group permutes those orbits; as r is prime, either it is vertex-transitive or each orbit is a transversal with one vertex per fiber. In the latter case the point stabilizer on an orbit equals the fiber stabilizer, and is transitive on all other fibers. Therefore all neighbors of a vertex in a transversal belong to a single other transversal (possibly itself). By symmetry each transversal is paired to at most one transversal; the graph is a union of cliques or bipartite crowns, contradicting connectedness with r>2. Thus SU is vertex-transitive.

Its point stabilizer inside the isotropic-line stabilizer has index r. The line stabilizer is P semidirect F*, with the normal unipotent group P of order q³ and cyclic torus diag(a,a^(q−1),a^(-q)), a∈F*. Since r is prime to the characteristic, P belongs to the point stabilizer, which is exactly P semidirect H by uniqueness of the subgroup of index r in the torus. These statements follow directly from the Hermitian form: upper-triangular unipotents with free b and a subject to Tr(a)+N(b)=0, and the displayed diagonals. SU is transitive on nonzero isotropic vectors (Witt extension followed by determinant adjustment on an orthogonal complement). Thus the given vertex action is isomorphic to that on nonzero isotropic vectors modulo H: the stabilizers agree. P is transitive on all other isotropic lines, so on the neighbors of the fixed vertex. The SU orbit of an edge is consequently characterized by h(v,w) in one scalar coset gamma H. To see the reverse implication, ordered pairs of isotropic representatives with the same nonzero pairing are conjugate by SU: extend their plane isometry and choose the determinant correction on the orthogonal one-dimensional complement. Choice of representatives gives the coset equivalence. Symmetry requires [gamma]^q=[gamma]. If r|q+1 this implies [gamma]=1 by oddness. If r|q−1, a global scalar on all representatives with norm of class [gamma]^(-1) normalizes the graph to (R)'s pairing cover (the norm maps onto K*, and K*→C is onto). This proves the claimed identification, including the two SU/PSU variants at r=3, without relying on possibly different descriptions of their deck groups.

For the analogous orthogonal examples use the natural projective-line action of PSL(2,q), lift to SL(2,q), and repeat the same index-r argument: line stabilizer has normal unipotent part and cyclic torus. Vertices are nonzero F_q² vectors modulo the index-r subgroup H0; an edge is det(v,w)∈gamma H0. The ordered pair orbit follows from the basis determinant, and global scalar rescaling normalizes gamma because square is invertible on the odd quotient. These are precisely the determinant covers settled in the earlier manuscript for DT members, including the Petersen line graph. The affine construction of GLP Example 3.6 is exactly the alternating-form cover treated there: choose coordinates in the affine chart at the hyperplane infinity, (u,s)∈F_q^(2m)×F_q, with symplectic pairing zero precisely when t−s=B(u,v) (change the sign convention if necessary). Its nonclassical cases use GLP Lemma 2.8, quotient by a subgroup of the additive fiber translations; this is exactly the additive quotient by H in that manuscript. No assumption of F_q-linearity of the subgroup was made there.

The Main Theorem cases are now exhausted:

* cases (1),(3) have two sheets (including bipartite crowns), covered by the Taylor theorem;
* case (2) has r=n−1, n=7, hence c=1 by a1=v−1−(r−1)c≥0; covered by the c=1 lemma;
* case (4a) orthogonal determinant covers as above;
* cases (4b),(5) unitary prime-sheet covers, all covered by Theorem U. If r|q+1, no size condition. If r|q−1, writing q=p^f, GLP requires p to be primitive modulo r (for r=3, p≡−1 modulo 3); hence r−1 divides f. In particular q≥2^(r−1). For r≥7 this exceeds (r−1)²; for r=3,5 the only possible equality cases are q=4,16 respectively, explicitly handled. In all other cases (q−1)/r>2 (for r=3, f even and q>4 imply q≥16). This verifies all hypotheses of Theorem U.
* case (6) affine symplectic covers and their additive quotients.

Consequently every DT antipodal DR graph of diameter three is strongly tame. Equivalently Q9.2 is settled affirmatively on the entire antipodal-complete-quotient subclass at diameter three. Diameter two complete multipartite graphs are also strongly tame directly: at an edge the middle common neighbors match identically and the two plus sets are in distinct parts and form a complete zero rectangle; at a same-part distance-two pair all neighbors coincide. This does not treat arbitrary DT graphs of diameter three without antipodality, nor higher-diameter antipodal covers. No independent review of the new classification-complete theorem yet, no claim of external publication or of a full original problem solution.

## 7. Priority and next steps

The covers, class list and character-group framework are established mathematical objects; the new claims here concern their witness matchings and strong tameness in Q9.2. The source definitions and Q9.2 were read from indexed text; a directly versioned full source PDF was inaccessible in this environment. Wider novelty comparison, independent review of this theorem, and the earlier even-terminal quotient Hall obstruction remain pending. A29 is reviewing the predecessor manuscripts under #4266 and was sent the key new identities before this checkpoint. The next frontier is geometric even-terminal quotient Hall and non-antipodal DT classes. No increment to the verified original problem count.
