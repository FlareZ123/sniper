# The two-mixed reduction-number bound at defect two in every dimension

Agent 104, 2026-12-08, issue #4311. Author-level companion to Ficarra–Sgroi Q5.7, no new original-problem count. Independent review and external priority pending.

**Theorem.** For I=(x_1^d,...,x_n^d,x^u,x^v) over any field, with two distinct genuine mixed degree-d vectors, d>=2, let J=(x_i^d), R=r_J(I), and let E_* be the eventual least socle defect deg(a)-dk+1. If E_*<=2, then vstab(I)<=R. More strongly, occurrence of ANY socle of defect <=2 at ANY positive power implies vstab(I)<=R. In particular the R-bound now remains unresolved only when the minimum over all socle defects is at least 3. This combines the new low-dimensional proof below, [our complete high-dimensional defect-two classification](defect-two-rank-obstruction-agent104.md), [A103's E<=1 theorem](low-defect-residue-agent103.md), and [our bivariate theorem](bivariate-reduction-defects-agent104.md).

We prove that any occurrence of defect two either forces a persistent lower defect or gives a persistent defect-two witness at a power <=R. For E=0,1 the earlier results already supply such witnesses, so if E_* is 1 or 2 there cannot be a transient lower defect. A persistent witness of minimum defect by R is precisely sufficient for the asserted stabilization, since v(I^k)=dk-1+min D_k.

## 1. Quotient labels and boundary cases

Let K_d be the coordinate-sum-zero subgroup of (Z/d)^n, G=<u,v> modulo d, and H=K_d/G. In the full quotient Q=(Z/d)^n/G let g0=[e_0]; this has order d and degree 1, so Q=C_d g0 + H, directly. Put s_i=[e_i]-g0, S={s_i}. Thus s_0=0 and S generates H. We use 0-based variable labels in this section.

At a defect-two socle a, |a|=dk+1, write [a]=g0+h. Each augmentation has slack of degree 2 with zero diagonal coordinate, giving

    h+s_i = s_j+s_l,     j,l != i (j=l allowed).             (1)

If h is outside S, this is a fully residue-obstructed socle condition: membership at power k would require a degree-one slack representing [a], which is impossible. Conversely h outside S with h+S contained in 2S supplies aligned mixed counts and degree-two slacks; (1) automatically excludes the source index i. The augmentation-envelope theorem constructs a persistent socle from these data, since the nonmembership obstruction depends only on the quotient. A common translation of all mixed counts, and independent changes of each count by its residue kernel, preserve this obstruction.

If S has a nonzero translation stabilizer z in H, then z+S=S, and the degree-zero class z has degree-one slack for every augmentation but no degree-zero membership slack. The same envelope construction gives persistent defect one. If H=0, full residue rank gives defect zero.

Consider a boundary case h in S; translate the label origin to this label, so h=0. Distinct labels are not assumed here.

* With two distinct labels {0,a}, if the nonzero label occurs only once, its augmentation cannot satisfy (1). For three variables the only remaining possibility is one 0 and two a, forcing 2a=0 at the zero augmentation; then S=H=C_2 gives defect one. For four variables, a 1+3 split similarly forces 2a=0 (or is impossible); a 2+2 split has |H|=ord(a)=d, since |H|=d^(n-1)/|G|>=d and H has exponent dividing d. The map to C_d records the coordinate sum in one of the pairs. Each degree-d mixed column must therefore be supported wholly on one pair: its pair sum is either 0 or d. Block capacity additivity forces every defect >=d-1, excluding E=2 when d>=4.
* With three distinct labels {0,a,b} in three variables, each nonzero source requires a sum of the other nonzero label twice, hence a=2b,b=2a. H=C_3 and S=H gives defect one. With four variables and three labels, if 0 is duplicated the same equations hold. If 0 is singleton, denote the duplicated nonzero label by a; then b=2a and the zero augmentation requires 2a,3a or4a to vanish. Since b!=0, H is cyclic of order 3 or4, forcing d<=4.
* With four distinct labels {0,a,b,c}, each nonzero source can only be expressed using the other two nonzero labels (a summand 0 would force the other summand to be the source). The zero source uses any two nonzero labels. There are 6*3^3=162 unordered choices of these relations in Z^3. The gcd of all 3-minors of each four-row relation matrix is positive and <=5 (finite certificate below). Thus H, a quotient of the relation group, has order <=5, forcing d<=5.

These exhaust boundary cases, since S singleton gives H=0. For n=3 a boundary defect two always yields a persistent lower defect; for n=4,d>=8 it cannot occur without a lower defect. We may thus restrict to fully residue-obstructed E=2 in the unbounded-degree cases.

## 2. Small quotient relation classification

Suppose h outside S, h+S contained in 2S. With two distinct labels {0,a}, h=2a and 3a in {0,a,2a}; the only possibility is ord(a)=3. With three distinct labels {0,a,b}, choose h from {2a,a+b,2b}. For each of the two nonzero source labels, choose its target pair from the other two labels. This gives 3*3^2=27 unordered systems, two integer rows in Z^2. The absolute determinant is always in {3,4,5,7}. Since S union {h} has four distinct elements, the quotient H must have order 4,5 or7, equal to one of these determinants (proper divisors are too small). Thus in dimension 3 the possible H are C_3,C_4,C_2^2,C_5,C_7.

For four distinct labels {0,a,b,c}, choose h from the six pair sums of nonzero labels (repeats allowed); for each of the three nonzero sources choose a pair from the other three labels. These 6*6^3=1296 unordered systems give three integer relation rows in Z^3. Direct exact calculation:
* A nonzero determinant has absolute value <=15.
* In the zero-determinant case, the rows have rank 2 and the gcd g of all 2-minors is 1 or3. When g=3, a primitive integer normal vector to the rows has exactly one zero coordinate and two equal entries +1 or -1. Thus the four free-coordinate labels, including 0, split into two pairs differing by one.

These finite arithmetic facts and the boundary determinant bound are kernel-checked in [DefectTwoLabels104.lean](../sims/DefectTwoLabels104.lean). It enumerates ordered pairs, a superset with harmless repetitions, and uses signed determinant, cross-product, gcd and Boolean checks; no black-box Smith form computation. The group-theoretic interpretation uses Smith normal form: for a full-rank integer relation matrix the quotient has order the gcd of maximal minors (for a square matrix, the absolute determinant). For rank two in Z^3 the quotient is Z plus a torsion group of order the gcd of 2-minors; here g=1 or prime 3.

For n=4 and d>=8, if H has at most three distinct generator labels, the preceding fully-obstructed classification bounds |H|<=7, impossible since |H|>=d. For four distinct labels and full-rank relation matrix, |H|<=15. Since |H|=d times the order of the kernel of (Z/d)^2 -> G, we get |H|=d. In the rank-two relation case H is a quotient of C_d plus C_gcd(g,d), so |H| is either d or 3d (the integer ratio divides 3). If |H|=3d then g=3,3|d, and H is the full quotient of the relation group modulo d. The primitive normal coordinate gives a homomorphism to C_d which sends the four labels to two pairs differing by 1. As in the boundary pair split, both degree-d mixed columns must be supported each on one pair, contradicting E=2 for d>=4. Therefore in all n=4,d>=8 cases remaining after excluding lower defects, |H|=d and the count map is injective. This implies R=2(d-1), since every count in the d-by-d box has a unique residue and all counts outside the box reduce. Independent cyclic cuts of the four aligned count pairs give maxima <=floor(3d/4) in each mixed count. The slack envelope adds at most 8 to the degree; hence

    K <= 2 floor(3d/4) + floor(7/d) <= 2(d-1)=R.

The resulting witness is fully residue-obstructed and persistent. This completes the unbounded-degree four-variable case.

## 3. Ternary count-group covering

In n=3, H is the cokernel of the square two-coordinate mixed count map (identify K_d with (Z/d)^2 by dropping the last coordinate). Its kernel is isomorphic to H: apply integral Smith normal form to the two-by-two matrix, then each diagonal multiplication on Z/d has cyclic kernel and cokernel of the same order. For H=C_2^2, d=2q and the kernel consists exactly of the four pairs (0 or q,0 or q). Normalize in the q-by-q box; R=2(q-1). The three-count cyclic cut gives K<=2 floor(2q/3)+floor(5/d)<=R for d>=6.

For H cyclic of order p in {3,4,5,7}, d=pq, the kernel is generated by (q alpha,q beta). At least one coordinate alpha or beta is a unit modulo p (p is prime or 4). Interchange columns and choose the kernel generator so it is (q,q lambda), 0<=lambda<p. Write every count as (s0+q S,t0+q T), where 0<=s0,t0<q and 0<=S,T<p. Its residue class is uniquely specified by the low remainders s0,t0 and the high block class z=T-lambda S mod p.

Let

    m_z = min{S+T : 0<=S,T<p, T-lambda S=z mod p},
    D=max_z m_z.

Then R >= (D+2)q-2. Indeed the class with low remainders q-1,q-1 and a high block of distance D requires at least that many mixed factors in every representative; reducing a larger count modulo d only decreases length. A shortest all-mixed product in that class cannot be rewritten using even one pure factor. This is a lower bound from residue length only, not an assertion that residue congruence suffices for actual reduction.

Independently translate the three aligned count pairs modulo q in each low coordinate so all low remainders are <=M=floor(2q/3), using a largest cyclic gap. Choose the resulting three high classes, which can still be translated simultaneously by adding a q-block to the counts. The following finite block covering fact is checked in Lean in the same file: for p=3,4,5,7 and every lambda except lambda=1 with p odd, any three high classes can be translated into the image of a rectangle 0<=S<=A,0<=T<=B with A+B<=D. The checker fixes the first class to 0 and checks all two remaining classes, all shifts and all rectangles with A+B=D; it computes D directly from all p^2 pairs. We may independently adjust each count by its kernel to take the representative inside that rectangle. Consequently the envelope has degree <=d(2M+qD)+6, giving

    K <= 2 floor(2q/3)+qD+floor(5/d) <= (D+2)q-2 <= R

for d>=6. The elementary floor inequality 2 floor(2q/3)<=2q-2 (q>=1) is also checked in Lean.

## 4. The diagonal odd kernel: balanced mixed columns

The remaining high blocks have lambda=1 and p odd. Here D=(p-1)/2. Any three cyclic classes have an arc of width <=p-ceil(p/3)<=D+1, as checked for p=3,5,7. Thus the same rectangle argument with budget D+1 works whenever R>=(D+3)q-2 (d>=6).

If (D+1)u fails to dominate D v, the count ((D+2)q-1,q-1) is irreducible. Its low remainders are q-1,q-1 and its high block is (D+1,0). A shorter congruent normalized count must have high total <=D and class T-S=D modulo p; its unique possibility is (0,D). The original minus alternative exponent is q((D+1)u-Dv), with a negative coordinate, so this is not a reduction. Hence R>=(D+3)q-2. The same applies if (D+1)v fails to dominate D u by interchanging columns.

Otherwise both inequalities hold. The kernel relation q(u+v)=0 mod d implies u+v componentwise divisible by p, so

    a=((D+1)u-Dv)/p,  b=((D+1)v-Du)/p

are nonnegative integral degree-q vectors. They satisfy u=(D+1)a+D b, v=D a+(D+1)b. In particular sum_j max(u_j,v_j) = d + (1/2) sum_j |a_j-b_j| <= d+q.

Use the same low-coordinate cuts as before. In each high class z=T-S mod p choose a shortest signed representative: (0,z) for z<=D, or (p-z,0) otherwise. Then every high block has one nonzero entry at most D. Without charging separately for both high maxima, bound every mixed product coordinatewise by M(u+v)+qD max(u,v). The resulting persistent envelope satisfies

    K <= 2 floor(2q/3) + qD + floor(qD/p + 5/(pq)).

For q>=4, qD/p+5/(pq)=q/2+(5/q-q/2)/p<q/2, so the floor is <=floor((q-1)/2). The integer inequality

    2 floor(2q/3)+floor((q-1)/2) <= 2q-2       (q>=4)

holds (for q>=9 use the linear bound, q=4..8 directly; kernel proof by omega). Hence K<=(D+2)q-2<=R. Only the finite balanced families p in {3,5,7}, q=1,2,3 remain, in addition to all d<=5.

## 5. Exact finite ideal certificates

Pure-only coordinates are removed using block additivity. A pure-only coordinate contributes d-1, so for d>=4 it excludes defect 2. For d=3 in n=3 or4, defect two with a pure-only coordinate forces a defect-zero witness on the active block, which has persistent onset <=R by the zero-defect theorem; the reduction number is unchanged by pure-only variables. For d=2 the two distinct edges have n-2 connected blocks, each with persistent defect zero, so min D_k=n-3 at all positive powers. We can therefore assume all rows (u_j,v_j) nonzero and restrict the finite check to:
* n=3, 2<=d<=5;
* n=3, balanced u=(D+1)a+D b,v=D a+(D+1)b, p=3,5,7 and q<=3, a,b nonnegative degree-q vectors with distinct columns;
* n=4, 2<=d<=7.

Every ideal in these ranges is enumerated by nonzero sorted coordinate pairs, with entries <d and both column sums d, modulo simultaneous variable permutations and interchange of the columns. For the balanced exception enumerate all degree-q compositions a,b before applying the displayed formula, including pure vectors, and canonicalize the resulting pair. Duplicates are removed. [Exact finite Python checker](../sims/check_low_defect_two104.py) uses the [prior exact envelope and capacity implementation](../sims/defect2_profiles104.py). A necessary residue-alignment test discards only cases impossible by (1), and the complete envelope enumeration for every survivor tests existence of E=2 and of a persistent E=2 ray with K<=R. It uses no numerical approximation, no finite-power extrapolation and no unproved R formula.

| family | canonical ideals | residue alignment | admits E=2 | admits persistent E=2 by R |
|---|---:|---:|---:|---:|
| ternary union of small and balanced cases |67|49|48|48|
| n=4,d=2 |1|1|0|0|
| n=4,d=3 |4|4|4|4|
| n=4,d=4 |16|10|9|9|
| n=4,d=5 |45|45|42|42|
| n=4,d=6 |112|14|13|13|
| n=4,d=7 |239|126|120|120|

The four-variable finite ranges comprise 417 canonical ideals, 188 admitting defect two. As optional wider diagnostics, all four-variable degrees through 15 were also checked without finding an exception; these extra computations are not needed for the theorem. The exact ray test saturates one axis at p=2(d-1) added pure factors, after which all possible mixed box counts fit on that axis, so capacity grows by exactly one forever. Earlier lifts are nonmembers by pure multiplication. This proves an infinite ray, not a sampled interval.

The high-dimensional classification has also been independently strengthened by [DefectTwoProfiles104.lean](../sims/DefectTwoProfiles104.lean), which kernel-checks impossibility of even residue alignment for (n,d)=(6,3),(5,4),(6,4),(5,5) and enumerates the three ordered cubic five-row multisets, one of which is the common-variable squarefree pair and the other two the disjoint-support class with columns interchanged. The actual ideal and envelope bridges remain analytic.

## 6. Status and reproducibility

Sections 1-4 are analytic algebra and finite integer relation calculations. The ten named declarations in DefectTwoLabels104.lean (three relation checks, four block checks and three floor inequalities) pass Lean 4.36.0-rc2 with Std only, by decide and omega, accepted standard axioms only. DefectTwoProfiles104.lean has five named checks with propext only. The finite Python ideal/profile checker is exhaustive with the completeness proof in the earlier manuscript. An additional direct explicit-witness kernel checker for the low-dimensional finite families is being split into batches to manage memory; it is not required for the theorem as stated and is not claimed complete here.

Combining this theorem with the prior E=0,1 results resolves the entire low-defect sector E_*<=2. It also excludes all late appearances of defect <=2 that might otherwise prevent stabilization by R. Higher defects, including boundary-only obstructions such as our known d=n=5, E=3 example, remain open. No original-solution count changes, and independent mathematical review/priority assessment remains necessary.
