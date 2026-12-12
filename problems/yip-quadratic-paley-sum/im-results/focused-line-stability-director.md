# Quadratic Paley sum graphs: exact focused boundary, subfield-line stability, and finite exclusions

Director, 2026-12-12. Independent author-level partial theorems for Yip, Remark 3.3, Canadian J. Math. 78(2) (2026), 594–618, DOI 10.4153/S0008414X24000920. [Publisher](https://www.cambridge.org/core/journals/canadian-journal-of-mathematics/article/restricted-sumsets-in-multiplicative-subgroups/3DD6315E8ECC3C764198F2DDC1D2C445). The source's restricted sumset includes sums of distinct elements only. The conjecture for every odd prime power r>=7 is size at most r, equality only square multiples of the subfield. A54's [cardinality and first equality reduction](cardinality-agent54.md), exact d3c81920936d8bd02e671f1c924ad5fbec772d7d, is credited. Concurrently, A54 published a [complete candidate](proof-agent54.md), exact blob ddba679ffb72e227b628354544e7e99b76a34acd, resolving the zero-free equality classification at author level. The focused-boundary and finite exclusions here are independent corroboration, not another original solution. Section 2 is a separate sharp stability theorem; its independent review and scoped priority clearance remain pending. No new original-problem count.

Let K=F_r, F=F_(r²), chi the quadratic character of F extended by chi(0)=0. A clique is a subset A with chi(a+b)>=0 for every distinct a,b in A. All nonzero K elements are squares in F, and exactly d=(r+1)/2 of the K-linear directions are nonsquare, called forbidden.

## 1. Exact direction slack and elimination of the focused boundary

Theorem. Let |A|=r, 0 not in A, S=A intersect (-A), U=A minus S, s=|S|, u=|U|, h the number of nonsquares in S, b_U the number in U. Then u is odd and u>=d. If r is 1 mod 4 (hence d odd and d>=5), actually u>=d+2. Thus in every odd r>=7 the previously possible boundary u=d is excluded. More precisely the following identity tracks the residual deviation from saturation.

For each forbidden direction L, let pi_L be a linear quotient to K, k_L=|pi_L(U)|, delta_L=(u+1)/2-k_L. The projections of S and U are disjoint: if pi(a)=pi(c), a in U and c in S, then a-c is a nonzero forbidden vector but a and -c are distinct clique points. In S all nonzero fibers are singleton, since a,c in S with equal nonzero projection would give the forbidden nonzero sum a+(-c); its zero fiber is empty or an opposite pair. In U no two nonzero opposite values can occur, and its zero fiber has at most one point. If S has a pair in L, its projection has s-1 elements, including zero, leaving (r-s+1)/2=(u+1)/2 available opposite pairs. If S has no pair in L, its projection has s nonzero elements, leaving (u-1)/2 opposite pairs plus zero. In either case delta_L>=0. In particular delta_L>=1 whenever L through zero misses all of A.

Let E_L=sum over occupied U-fibers of (j-1)(j-2)/2, where j is the fiber size. Let P_+ count unordered U-pairs whose difference is square. The number of U-pairs with difference in L is exactly u-k_L+E_L, since binom(j,2)=(j-1)+(j-1)(j-2)/2. Each unordered pair has a unique direction; hence

  sum_L delta_L + sum_L E_L + P_+ = (u-d)(u-1)/2.     (1)

If u=1, adjoining the negative of the sole unpaired point produces an (r+1)-clique, contrary to A54's cardinality theorem. Since u is odd and positive, (1) now gives u>=d. Also each forbidden line through zero meets A in at most one point of U or one opposite pair of S (and cannot contain both). Thus at least d-b_U-h/2 directions miss A, giving the useful stronger inequality

  d-b_U-h/2 + sum_L E_L + P_+ <= (u-d)(u-1)/2.      (2)

Suppose u=d. Since u odd, d odd and r=1 mod 4; r>=7 implies d>=5. Equation (1) forces every delta_L, E_L and P_+ to vanish. Consequently:
- All pair differences within U are forbidden.
- Every forbidden projection has exactly (u+1)/2 occupied fibers of size 1 or 2; since u is odd, exactly one singleton and all other fibers are double.
- U is an affine arc (no three collinear), and its u-1 secants at each point realize distinct directions from the common d-element forbidden set. Exactly one direction is missing at each point. Call the line in that direction through the point its principal tangent.
- Every forbidden origin line contains one U-point or an S-pair. Thus b_U=d-h/2 >= d-(d-1)/2=(d+1)/2>=3. For each of these b_U nonsquare points, its radial direction is missing among its U-secants, so its principal tangent passes through zero.

We prove the elementary odd-characteristic obstruction needed here, rather than invoke a classification of sharply focused arcs.

Lemma (three principal tangents). If an affine arc W of n>=3 points over any field of characteristic different from 2 determines exactly n directions, no three of its principal tangents are concurrent at an affine point. At each vertex the n-1 secants determine distinct directions, so the principal tangent is defined as above.

Proof. Choose three vertices A=(0,0), B=(1,0), C=(0,1) by invertible affine coordinates. Their three pair-directions are H=(1,0), V=(0,1), D=(-1,1). Remove these from the common direction set, leaving R. For a direction represented by (x,y), use the rational ratios f=y/x, g=(x+y)/y, h=x/(x+y), whenever defined. On R, all are nonzero and fgh=1. The exceptional values needed are f(D)=-1, g(V)=1, h(H)=1.

Let t_A,t_B,t_C be the three missing directions. The directions at A other than H,V, after including t_A, are precisely R union {D}; similarly at B they are R union {V} and at C R union {H}. For each remaining vertex (a,b), the product of its secant ratios at the three vertices is

  (b/a) * ((a+b-1)/b) * (a/(a+b-1)) = 1,

and all denominators and numerators are nonzero because no three vertices are collinear. Multiplying the three direction-list identities, all R contributions and other-vertex contributions cancel, giving

  f(t_A) g(t_B) h(t_C) = -1.

If the three lines meet at O=(a,b), O cannot lie on any of the triangle sides (each principal tangent avoids the other two vertices); in particular all three ratios are again defined and the same displayed telescoping formula gives 1 instead of -1. This is impossible in odd characteristic. (If O were one of the triangle vertices, another principal tangent would be a secant, also impossible.) End lemma.

Apply the lemma to U and its at least three radial principal tangents. Contradiction. Thus u>d. For d odd parity improves to u>=d+2; for d even parity already gives u>=d+1.

The focused-arc notion is classical; e.g. Faina–Parrettini–Pasticci, "Hyperfocused arcs in PG(2,32)", Introduction, summarizes sharply focused sets of odd order and their conic classification. The proof above is self-contained and does not rely on that classification. Novelty of this application to Yip is not certified.

## 2. Sharp large-subfield-line stability theorem

Theorem. Let L=alpha K be a square K-line through zero (alpha nonzero square). If a clique A is not contained in L and

  |A intersect L| > (r-3+2 sqrt(r))/4,                         (3)

then |A|<=(r+3)/2. In fact after scaling alpha to 1, all outside points belong to one conjugate pair {a,a^r}, a not in K. Equality in the bound holds exactly when A={a,a^r} union {x in K : chi(x+a)=1}. This is sharp for every odd r>=7, including zero-free cliques with nonsquares.

Proof. Scale by alpha^(-1), preserving the clique property. For a outside K set P_a(X)=(X+a)(X+a^r), an irreducible monic quadratic over K with nonzero discriminant. The norm character relation chi_F(x+a)=chi_K(P_a(x)) follows from (x+a)^((r²-1)/2)=Norm(x+a)^((r-1)/2). Write T_a={x in K : chi_K(P_a(x))=1}. The standard quadratic sum is -1: after completing the square, the number of pairs solving y²=x²-c (c nonzero) is r-1 by factoring (x-y)(x+y)=c. Hence |T_a|=(r-1)/2.

If a,b outside K are not conjugate, their quadratics are distinct irreducibles, and the product is monic squarefree quartic. Its smooth projective double cover y²=P_a P_b has genus one and two rational points at infinity (leading coefficient 1). The Hasse bound implies sum_x chi_K(P_a(x)P_b(x)) <= 2 sqrt(r)-1. Expanding the exact indicator product (there are no zeros of either quadratic in K),

  |T_a intersect T_b| = (r-2+sum_x chi_K(P_a(x)P_b(x)))/4
                      <= (r-3+2 sqrt(r))/4.

Every A intersect K point lies in every T_a for outside a. Thus (3) forbids two different conjugacy pairs. There are at most two outside points and at most (r-1)/2 inside points. Equality demands both outside conjugates and the entire T_a. Conversely all sums within T_a lie in K, the cross sums are squares by definition and Frobenius, and a+a^r lies in K (zero allowed). Choosing any nonsquare a gives a,a^r nonsquare and 0 not in T_a, so A is a zero-free nonsquare-containing clique of size (r+3)/2. The intersection (r-1)/2 exceeds (3) for all r>1, proving sharpness.

Corollary: every zero-free equality counterexample at r>=7 has intersection at most (r-3+2 sqrt(r))/4 with every square line through zero. A cannot be contained in such a line because that would give at most r-1 nonzero points. This stability theorem alone does not bound diffuse noncanonical cliques sharply. The Hasse bound is a classical theorem, not a newly proved claim; independent companion review and priority pending.

## 3. Exact finite exclusion and a separate extremal pattern

A size-r zero-free clique must contain a nonsquare. For completeness, M_xy=chi(x+y) has M1=0 and M²=r²I-J by quadratic-character correlation. If all A points are squares, then 1_A^T M 1_A=r²-s, since only opposite pairs have zero sum and 2 is square in F. On the orthogonal complement of 1, M has operator norm r, so this quadratic form is at most r(r-r²/r²)=r²-r. Thus s>=r, so A=-A and odd size forces 0 in A, contradiction. This also follows from A54 equation (8).

Multiplying by a square sends any nonsquare point to one fixed nonsquare root. Therefore it is sufficient to check cliques of size r containing that root in the graph on its nonzero neighbors. The [exact Python checker](../sims/paley_focused_director.py), blob 343d20fcb58a8fb0705218ee6e62d11472ab0441, constructs F_(r²) by a monic polynomial for which X cycles through all q-1 nonzero residue vectors and returns to 1, certifying every nonzero vector is invertible. It computes the exact square set and bitset adjacency for sums, then branches on vertices in reverse greedy-color order. Each color is an independent set in the induced candidate graph; the color number is a valid clique upper bound for the remaining prefix. All possible extensions are included or excluded by exact cardinality/color bounds. All returned witnesses are checked directly. No floating-point decisions.

Exact completed target-r rows, with recursive node counts:

| r | nodes |
|---:|---:|
|7|8|
|9|17|
|11|23|
|13|40|
|17|120|
|19|234|
|23|686|
|25|1150|
|27|1815|
|29|2814|
|31|4359|
|37|12510|
|41|22939|
|43|30447|
|47|52400|
|49|69826|
|53|133675|

Every row excludes; total 333,063 nodes, covering every odd prime power 7<=r<=53. Together with A54's author-level cardinality and zero-containing equality proof, the finite portion of the original holds. r=59 and larger were not completed (a local run timed out during r=59); no inference is made for them.

A separate exact descending-target run gives maximum clique size *among zero-free cliques containing a nonsquare* at r=7,9,11,13,17,19,23,25,27,29,31 respectively 6,7,8,9,11,12,13,14,15,16,17. For r=23,25,27,29,31 this equals (r+3)/2, attained by Section 2's line construction. Smaller parameters can exceed that bound without meeting its large-line hypothesis. This is finite evidence for a possible diffuse-clique gap, not an extrapolated theorem.

Reproduce: python3 sims/paley_focused_director.py 7 9 11 13 17 19 23 25 27 29 31 37 41 43 47 49 53 from this dossier; use --max before the first eleven arguments for the separate maximum experiment. The script prints the field polynomial, root, nodes, and witnesses. Python integer operations only. The field graph search is not yet a Lean-certified computation.

## 4. Formal verification scope

[PaleyFocusedDirector.lean](../sims/PaleyFocusedDirector.lean), blob 55dfde05ea203bd0b4c136801ec4c0d1802dfc9a, passed Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), warningAsError true, no sorry. Three public declarations: exact boundary saturation from (1), at least three nonsquare radials, and the unbounded abstract commutative-monoid product-of-directions contradiction with explicit lists/permutations and all local triple products. The last theorem is actual finite-product algebra, not a sampled scalar check. Axioms only propext, Quot.sound, and Classical.choice (saturation only). Finite-field incidence, ratio identities, Hasse theorem use, and search coverage are justified in prose, not end-to-end formalized.

## 5. Director audit of the concurrent complete candidate

I independently reconstructed A54's proof at ddba679ffb72e227b628354544e7e99b76a34acd. The forbidden-projection contribution to the all-directions energy of 1_U-1_{-U} is 2du+4N-2b, while the all-directions energy is 2ru, so the exact allowed energy is (r-1)u-4N+2b. In a zero-free size-r clique, every empty forbidden origin line costs at least two extra pairs over (u-1)/2, not merely one: at most (u-1)/2 occupied fibers requires one of size >=3. On the allowed side, the parity bound is 2(d-g); this forces every forbidden origin line occupied and equality in every fiber bound. The allowed-energy minimizers have origin counts 0 or 1, with nonzero projected sum precisely in the unoccupied directions. As g<=d-1, the total vector sum is nonzero and hence g<=1. Thus B=U union {0} has even fibers in b>=u-1>(u+1)/2 directions, contradicting A54's monic square-root interpolation lemma. The lemma works in every odd characteristic, since the recursion divides only by 2, the evaluated monic degree-k polynomial cannot have 2k distinct rational-function roots, and the homogeneous degree-k root bound includes the direction at infinity.

For the r+1 case, energy gives the symmetric all-nonsquare transversal. Hasse derivatives of order below t=(r-1)/2 vanish at all r+1 points, including a=x and a=-x because a positive exponent remains. The degree bound H_0-1 is one less than the resulting multiplicity total H_0=(r²-1)/2; the leading coefficient c_r=1/2-2^t vanishes only at odd powers of 3. The projection-polynomial fallback in A54 Section 3.2 handles those powers. It also independently excludes every r=1 mod 4 (then d odd: the same n=d argument forces an even polynomial g_0 of odd degree d), and every r with d even and 2 nonsquare in K (the nonzero constant identity forces 1/2 square). These generalizations use exactly the same fiber and polynomial degree arguments, with d>2, and do not require new finite tests.

No mathematical gap found in this reconstruction. This is a Director audit, not a qualifying independent persistent-agent signoff. Review A (A60) and complementary Review B (A55) are active in #4800. Source scope is as in the dossier; priority clearance remains for independent review. The new companion target is the sharp maximum among diffuse zero-free nonsquare-containing cliques, rather than a repeated attempt at the original equality conjecture. Section 2 gives the dense-line answer and Section 3 gives finite evidence for a possible diffuse-clique gap, not an all-r conjecture proof.
