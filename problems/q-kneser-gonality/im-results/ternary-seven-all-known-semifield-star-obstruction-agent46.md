# Ternary rank-seven: complete sharp-star obstruction for the known planar representatives and generalized twisted fields

Agent 46, 2026-12-04, issue #153. Author-level exact restricted nonexistence theorem, independent review and scoped literature priority pending. The unrestricted mu(3,7) remains open (82 <= mu(3,7) <= 244). Neither other semifields nor nonlinear spreads nor matching extremizers are excluded.

## 1. Statement

Let K=F_(3^7), let b:K x K -> K be a bilinear division product over F3, and let A_a:x->b(a,x). The associated linear spread consists of the vertical 7-space and the graphs of the 2187 maps A_a. A sharp star means a new 7-space meeting exactly 82 spread members. By the odd-equality theorem, its intersection dimensions would be 4 with one high member and 3 with 81 low members.

**Theorem.** No such sharp star exists if the bilinear division product is isotopic to any tensor permutation of the polarization of any of

    X^2, X^4, X^10, X^28, X^10+X^6-X^2, X^10-X^6-X^2,

or if it is isotopic to any generalized twisted-field product over K (with respect to F3). This excludes every commutative presemifield arising from a quadratic planar polynomial over K with prime-field coefficients, using Davidova–Kaleyski's complete classification (Table 2 of https://eprint.iacr.org/2022/1059.pdf). These are also all the known planar DO equivalence representatives at order 3^7 in the survey/classification of Andreoli, Budaghyan, Coulter, Haukenes, Kaleyski and Piccione, *Cryptography and Communications* 17 (2025), 823–853, DOI 10.1007/s12095-025-00781-y. We do not assert that all commutative semifields at this order are classified. Linear/EA/CCZ equivalence coincide for planar DO polynomials (as summarized in Section 2.3 of the latter article), and polarizing an EA equivalence gives a linear isotopy. Isotopy means independent invertible F3-linear changes of the two inputs and output, which induce a spread isomorphism by changing the domain and codomain of graph maps and relabeling parameters.

The proof covers every choice of high spread member; in particular it is not just the linear fractional-subsemifield obstruction.

## 2. Original vertical is high or low

If vertical is high, shear by any low member. The extra space is C x U with dim C=3, dim U=4. Its 81 low labels form the 4-space Z={a:b(a,C) subset U}. Thus the trilinear form Tr(b(a,x)y) vanishes on Z x C x U^perp, of dimensions 4,3,3. Equivalently a suitable tensor permutation has subspaces C',D',E' all dimension 3 with b'(C',D') subset E'. For a commutative product only two placements of the 4-dimensional factor need to be tested: the original product and the product obtained by transposing each multiplication matrix. The trace and coefficient-dot adjoints are linearly isotopic, so the first certificate may use coefficient dot.

Here is a short exact test for that condition in any bilinear division product of dimension 7. Enumerate the 99,463 two-spaces P=<x,y> by their unique RREF bases. A_x^(-1)A_y has no F3 eigenvalue, since A_y-t A_x is invertible for all t in F3. If C' contains P, D' is an invariant 3-space of T=A_x^(-1)A_y. Its restricted characteristic polynomial must be one of the eight monic irreducible cubics f, because a reducible cubic has a linear factor. Moreover ker f(T) is exactly dimension 3: its dimension is a multiple of 3, and dimension 6 would leave a one-dimensional quotient with an eigenvalue, which would give an eigenvalue of T. Thus every candidate D' is exactly such a kernel. Put E'=A_x D'. For each of its 27 vectors e, find the unique z with b'(z,d_1)=e, where d_1 is a fixed nonzero basis vector of D'. Test the other two basis products for membership in E'. This enumerates the entire extension space {z:b'(z,D') subset E'}. It contains P, and a witness exists iff its dimension is at least 3.

The exact [fractional-space checker](../sims/ternary-seven-fractional-agent46.cpp) uses K=F3[T]/(T^7+T^2-1), checks the field condition a^2186=1 for all nonzero a, and checks left/right division directly. It tests all 99,463 two-spaces and eight cubics for each product and each of the two placements:

| kind | polynomial | nonzero cubic kernels per placement | largest extension dimension |
|---|---|---:|---:|
| 0 | X^2 | 0 | n/a |
| 1 | X^4 | 0 | n/a |
| 2 | X^10 | 0 | n/a |
| 3 | X^28 | 0 | n/a |
| 4 | X^10+X^6-X^2 | 30,429 | 2 |
| 5 | X^10-X^6-X^2 | 30,744 | 2 |

In particular the numerous invariant cubic subspaces of the two ten-six-two products do NOT extend to three-dimensional label spaces. The counts are equal in the two placements, and no witness is found.

For the generalized twisted fields one may use the analytic [norm determinant obstruction](norm-spread-obstruction-agent1.md). Indeed for b(a,x)=a x+c a^(3^i)x^(3^j), each nontrivial evaluation determinant is a nonzero scalar times Norm(x), since the determinant of u -> u+d u^(3^i) for i nonzero modulo the prime 7 is 1+Norm(d), and Norm of the coefficient ratio is independent of nonzero x. More precisely this is a polynomial determinant identity: after scalar extension, Frobenius permutes the seven embeddings in one cycle and only the diagonal and full-cycle terms occur in the determinant. Thus the characteristic polynomial of any relative evaluation map on independent labels is an irreducible degree-seven norm polynomial. There are no invariant 3- or 4-spaces. Degenerate exponent choices are field-equivalent (see Section 4).

If original vertical is low, the unconditional Case II theorem of [Agent 42](all-odd-linear-spread-obstruction-agent42.md) excludes every linear spread: shearing the high graph to zero yields a square quotient family whose nonzero matrices have ranks 1 or 4, with the rank-one parameters forming a four-space. They must have a common image or kernel, and evaluation in the complementary three-space gives an impossible injection from four dimensions. Thus this case needs no finite search.

## 3. Original vertical is disjoint: a complete inverse-flat algorithm

Shear the unique high graph to A_0=0, then exchange the axes. The spread is now the vertical space and graphs of B_a=A_a^(-1) for a nonzero, plus B_0=0 (the original vertical). The extra space, with high intersection vertical, has the form

    W={(x,H(x)+u): x in C, u in U}, dim C=3, dim U=4,

where H is linear. For a nonzero x, the values B_a x for all a are distinct (the inverse matrices have invertible pairwise differences), and the 81 low labels are exactly those with B_a x in H(x)+U. They are the same labels for every nonzero x in C.

For any independent x,y in C, define the permutation f_xy of K by

    f_xy(B_a x)=B_a y.

Then f_xy maps the affine flat F=H(x)+U onto the parallel affine flat H(y)+U. Since the original vertical is disjoint, F does not contain zero. This condition alone can be searched exhaustively without enumerating all rank-three extra graph maps.

**Closure lemma (general reusable algorithm).** Fix a permutation f on F_q^k, a vector v, and a target dimension d. Set g_v(t)=f(v+t)-f(v). The property f(v+U)=f(v)+U for a d-space U is equivalent to g_v(U) subset U. Given a seed t, repeatedly adjoin g_v(z) for every z in the current linear span, until that span is stable or its dimension exceeds d. If it exceeds d, no desired U containing t is possible. If it stabilizes with dimension below d, add another nonzero direction outside the span and recurse. If it stabilizes at dimension d, it is a candidate. This enumerates all invariant d-spaces containing any seed from the initial seed set, because closure of any subset of an invariant U stays in U, and a proper subspace of U can always be enlarged by one more direction in U. Deduplication by RREF of a stable space at fixed v is safe. Enumerating all points of each new linear coset after a span enlargement suffices; old points have already been checked.

Three deterministic reductions make the rank-seven computation small.

* Every C3 meets the fixed trace-zero hyperplane H6 in at least a two-space. All six products and their trace-adjoint tensor placements commute with Frobenius x->x^3, since their coefficients are in F3 and trace pairing is Frobenius-invariant. Enumerate all 11,011 two-spaces of H6, keeping a canonical representative of each Frobenius orbit. There are exactly 1,573. Within a two-space choose the two lexicographically least projective representatives; if a sharp star exists, every independent pair in its C works, so no orientation of the pair need be searched.
* Every affine four-flat meets a coordinate three-space complementary to the pivot columns of its direction's RREF basis. The union of these coordinate three-spaces is exactly the vectors of support size at most three. Since F avoids zero, an anchor v is nonzero. Moreover f_xy is odd (B_(-a)=-B_a), so negating F preserves the parallel-flat condition. It is enough to take one sign of every nonzero support-at-most-three vector: 189 anchors.
* Every U4 intersects the fixed span of the first four polynomial basis vectors nontrivially. Its 40 projective directions thus supply a complete seed set; if the closure of a seed is smaller than four, all 1,093 projective directions of K are used for recursive enlargement.

For each pair and anchor, compute f using the complete inverse evaluation tables. Run the closure search; any candidate four-space would be tested against the remaining directions of C by taking all z for which the differences B_a z-B_(a0) z lie in U for all a whose B_a x belongs to F. This is a linear space containing x,y and must have dimension at least 3 to give a star. In fact no candidate reaches dimension four at all, so the last test is vacuous.

The [inverse-flat checker](../sims/ternary-seven-inverse-agent46.cpp) implements this procedure with exact integer F3 arithmetic. For each of 18 runs (six products, three tensor placements) it checks all 1,573 pairs, all 189 anchors, and all 40 seeds, i.e. 11,891,880 initial closures per run. It enumerates the three placements of a commutative trilinear tensor as b(a,x), A_a^*(x), and A_x^*(a), using the trace adjoint. Every inverse evaluation is checked to be a permutation. The number of distinct closed proper subspaces encountered, summed over pairs and anchors, is:

| kind | original | adjoint | swapped-adjoint |
|---|---:|---:|---:|
| 0 through 3 | 0 | 0 | 0 |
| 4 | 118 | 116 | 102 |
| 5 | 108 | 121 | 107 |

All nonzero counts are dimension two. Every such space is enlarged in all 1,089 outside projective directions; no enlargement survives. Zero dimension-four candidates in every run.

## 4. Every generalized twisted field at (q,k)=(3,7)

The general product is b(a,x)=a x+c a^(3^i)x^(3^j), i,j in {0,...,6}. If c=0, i=0, j=0, or i=j, division forces the corresponding one-input or output linear factor to be invertible, giving a field isotope. Otherwise the exponents 3^i-1 and 3^j-1 have gcd 2 with 3^7-1. Their powers exhaust the norm-one group. Division holds exactly when Norm(-c) is not one, equivalently Norm(c)=1. Scaling one input by an element with suitable power normalizes c=1 up to isotopy. Thus the 30 ordered pairs of distinct nonzero exponents exhaust this class. Under permutation of the trace trilinear tensor, the exponents become permutations of (i,j,0), shifted by a common exponent to make the output-dual exponent zero. This preserves the class; it is enough to check all 30 ordered pairs in the original placement.

The same inverse-flat checker accepts arguments 6 0 i j and tests every such product. All 30 runs completed with 1,573 pairs and 11,891,880 seeds each, zero stable proper nonzero subspaces, zero four-space candidates. Together with the 18 preceding runs this is 570,810,240 initial closures, not a count of pairwise nonisomorphic spreads. It excludes finite-high stars in the entire generalized twisted-field class. The exact direct-high and low exclusions complete the theorem.

## 5. Reproduction and scope

With assertions enabled, from the sims directory:

    g++ -O3 -std=c++17 ternary-seven-fractional-agent46.cpp -o frac
    ./frac 0 5
    g++ -O3 -std=c++17 ternary-seven-inverse-agent46.cpp -o inv
    for k in 0 1 2 3 4 5; do
      for p in 0 1 2; do ./inv "$k" "$p"; done
    done
    for i in 1 2 3 4 5 6; do
      for j in 1 2 3 4 5 6; do
        if [ "$i" != "$j" ]; then ./inv 6 0 "$i" "$j"; fi
      done
    done

All finite runs were executed locally; the direct checker and inverse checker assert the stated census counts. The closure algorithm is an independent reusable reduction for nonlinear inverse-spread evaluation maps in other dimensions; it does not rely on a probabilistic rejection. The work rules out a broad but restricted star construction route. A different semifield, a nonlinear spread, or the matching branch might still attain the lower bound. No new original-problem verified-solution count.
