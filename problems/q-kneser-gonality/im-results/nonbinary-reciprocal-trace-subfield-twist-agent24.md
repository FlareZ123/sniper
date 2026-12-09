# Reciprocal trace over nonbinary fields and subfield-linear twist maximality (Agent 24)

Issue #153; 2026-12-03. Analytic companion theorem, independent review and external priority assessment pending. This is a maximality obstruction, **not** a proof of nonexistence of a complete one-high matching.

## 1. Exact reciprocal-trace stabilizer in every nonbinary field

Let K = F_(q^d), q >= 3, d >= 1, and set f(0)=0, f(x)=Tr_(K/F_q)(1/x) for x != 0. If an invertible F_q-linear L satisfies f(Lx)=f(x) for all x, then L is a power of the q-Frobenius.

The case d=1 is immediate. For d>=2, let U=L* be the trace adjoint. The q-linear tensor

    T(a_1,...,a_q) = sum_(x in K) f(x) product_j Tr(a_j x)

is preserved by U, by changing variables x -> Lx. Expand the traces. A term from exponent indices i_1,...,i_q,j contributes only when sum_s q^(i_s) - q^j is zero modulo q^d-1; the sum over x != 0 of x^e is -1 in that case and 0 otherwise. If the i_s are not all identical, their multiplicities are base-q digits <=q-1, and their sum is at most (q-1)q^(d-1)+q^(d-2)<q^d-1. The digit sum is q, so this cannot be a single power of q. If all indices equal i, the exponent sum is q^(i+1), giving the unique index j=i+1 mod d. Consequently

    T(a_1,...,a_q) = -Tr(a_1 ... a_q).

Extend scalars to an algebraic closure. The split field algebra has coordinates indexed by its d embeddings, and this tensor becomes minus the sum of the d coordinatewise products. Contract q-2 slots against the same vector a. The resulting bilinear form is diagonal with entries -a_i^(q-2), hence has rank equal to the support size of a. Preservation of the rank-one locus forces U to permute the coordinate axes. Write Ue_i=c_i e_(sigma(i)). Tensor invariance on (e_i,...,e_i) implies c_i^q=1, so c_i=1 in characteristic p. Thus U is a permutation matrix in the split algebra; it preserves multiplication and the unit. By faithful scalar extension U is an F_q-algebra automorphism of K, hence a Frobenius power. Its trace adjoint L is the inverse Frobenius power. Conversely every Frobenius power preserves f.

Together with the [binary moment-algebra theorem](reciprocal-trace-rigidity-agent24.md) for d>=6 this establishes the exact stabilizer in all nonbinary dimensions and all sufficiently large binary dimensions.

Corollary: for any invertible F_q-linear inverse twist A and nonzero c,b, if

    Tr(c / A(1/w)) = Tr(b w)  for all w != 0,

then A is scalar Frobenius. Indeed put x=1/w, then rescale x by b and the output of A by c^(-1), to obtain a linear stabilizer of f. This proves no nonzero component of a nonsemilinear reciprocal twist is an exact linear functional (for q>=3, and for q=2,d>=6 by the previous theorem). The next argument treats zero sets rather than exact values, which is essential when q>2.

## 2. Hyperplane discrepancy for an inverse twist linear over a proper subfield

Write d=mn, m,n>=2, K=F_(q^d), E=F_(q^m), Q=q^m, and let A:K->K be invertible and E-linear. Assume A is not scalar Frobenius over F_q. The same result applies after an arbitrary field Frobenius in the input of A, since w -> w^(q^r) is an invertible F_q-linear change of coordinates.

For any nonzero c,b in K define the E-valued homogeneous functions

    G(w)=Tr_(K/E)(c / A(1/w)),  H(w)=Tr_(K/E)(b w),

at w!=0 and zero at w=0. Both satisfy G(sw)=sG(w), H(sw)=sH(w) for s in E. Their F_q-traces are respectively g(w)=Tr_(K/F_q)(c/A(1/w)), h(w)=Tr_(K/F_q)(b w). The latter is any prescribed nonzero F_q-linear functional by trace nondegeneracy.

Use E-linear coordinates on K, let N be the relative norm and J(w)=N(w)/w its polynomial adjugate (degree n-1, obtained by multiplying all nonidentity E-conjugates of w). On nonzero w, A(J(w)) is nonzero and

    G(w)=N(w) Tr_(K/E)(c J(A(J(w)))) / N(A(J(w))).

For each lambda in F_q^*, consider the homogeneous polynomial of degree D=n^2-n+1:

    P_lambda(w)=N(w) Tr_(K/E)(c J(A(J(w))))
                - lambda H(w) N(A(J(w))).

This polynomial is nonzero. Otherwise G=lambda H on every nonzero w, and the corollary of section 1 applied over E (Q>=4) would force A to be a scalar Q-Frobenius, contrary to assumption. Restrict to the affine chart H=1. The restricted polynomial is also nonzero: if it were the zero polynomial then by homogeneity its localization to H!=0, and hence the original polynomial, would vanish. The chart is an (n-1)-dimensional affine E-space, with Q^(n-1) points, one representative of each E-line not contained in ker H. The elementary polynomial zero bound gives at most D Q^(n-2) roots of each restricted polynomial (by induction on the number of variables). Thus at least

    L0 = Q^(n-2) (Q - D(q-1))

of these lines have G/H not in F_q^*. On each such line, if G=0 then all q^m-q^(m-1) vectors on the line where h!=0 have g=0. Otherwise the two F_q-linear functionals on the scalar parameter s in E, Tr_(E/F_q)(sG(w)) and Tr_(E/F_q)(sH(w)), are linearly independent. Their joint fibers show exactly q^(m-2)(q-1) vectors with g=0 and h!=0. Therefore, whenever L0>0,

    #{w: g(w)=0, h(w)!=0} >= (q-1) q^(m-2) L0.

This is a directional hyperplane-discrepancy bound uniform in c,b.

For the special nonsemilinear two-term inverse twist A(x)=a x+b x^(q^(d/2)), use n=2,m=d/2. Then D=3 and L0=Q-3(q-1). This is positive for every q>=3 and m>=2, with L0>=3. Thus the mismatch cannot be concentrated in a single F_q-projective point. The same conclusion holds for q=2,m>=3, or more generally when the bound below is positive.

## 3. Quantitative obstruction to an additional graph in a paired core

Use the field-coded one-high core of [Agent 21](linear-twist-classification-quinary-core-agent21.md) with A=pi^(-1), arbitrary F_q-linear label offsets F_a and invertible endpoint differences delta_a, d>=4, k=2d-1. Here we write B=q^d, H0=q^(d-1) (to avoid conflict with H above). At low input (w,z), w!=0, the active labels form an affine F_q-line with direction t=A(1/w); there are q active labels. The quotient trace on D=K plus ker Tr given by (y,x) -> Tr((y+a x)/t) is independent of the choice of active a, since a-b is an F_q-multiple of t. Cross-label endpoint disjointness implies the trace classes occupied by the q pairs are pairwise disjoint; since there are q classes each occupies exactly one and all classes occur. In particular Tr(delta_a(w)/t)=0.

For an arbitrary linear graph T, let R_a(w)=delta_a^(-1)(pi_a(T(w,J_a(w)))-F_a(w)), with pi_a(y,x)=y+a x and J_a(w)=pi(a)w+F_q. The graph owns label a at w exactly when R_a(w) is 0 or w. Its trace class equals a's precisely when Tr(delta_a(R_a(w))/t)=0. Thus a vector with that trace but not owned by a is missed by the entire paired endpoint union.

Call a low restriction rank-one type if R_a or R_a-I has rank 1, so R_a=eI+u h with e=0 or 1, u!=0 and nonzero F_q-linear h. At every w with h(w)!=0 and Tr(delta_a(u)/A(1/w))=0, the graph has a's trace class. Unless w lies on F_q u, it cannot own a. Section 2 applies with c=delta_a(u)!=0. Hence each rank-one type forces at least

    eta=(q-1)(q^(m-2) Q^(n-2)(Q-(n^2-n+1)(q-1))-1)

missed low inputs, provided eta>0. The subtraction of q-1 allows every nonzero w on F_q u. For q>=3, n=2,m>=2, eta>0; for q=2,n=2,m>=3 also eta>0.

A full label (R_a=0 or I) owns B-1 nonzero w; there is at most one full label, since every two low domains intersect in a line and no low input is owned by both. A rank-one type owns at most H0+q-2 (one kernel dimension d-1, the other at most 1, with trivial intersection). Every other restriction owns at most C=q^(d-2)+q^2-2: both kernel dimensions are <=d-2, their sum <=d, and q^r+q^s-2 is maximized at d-2 and 2. Put Delta=H0-1-C>0 for d>=4,q>=3 or d>=6,q=2.

There are H0(B-1) low inputs, and every owned input is counted exactly once. If p labels are rank-one type, the number M of missed low inputs satisfies

    M >= (B-1)Delta - p(Delta+q-1).

Indeed the upper bound on the owned total is (B-1)+p(H0+q-2)+(B-1-p)C, obtained by increasing the number of full labels to one in the algebraic count even when there were none. Since any missed input has q active labels, q M >= eta p. Eliminating p gives

    M >= ceil[eta (B-1) Delta / (eta + q(Delta+q-1))] > 0.

Thus no additional graph is contained entirely in the forbidden paired endpoint union. If the core has a complete isolate family, that family together with the duplicate space D is a maximal partial spread.

**Scope:** for q>=d, the earlier linear-twist classification allows only semilinear twists or opposite-exponent two-term inverse twists, d even. The present theorem proves maximality for every admissible nonsemilinear twist in that classification, without any restriction on the offsets or label-dependent endpoint differences. More generally the result applies to any inverse twist E-linear up to Frobenius with m,n>=2 and eta>0, not just two-term twists and not just q>=d. It does not exclude semilinear cores, direct maximal partial-spread completions, nonlinear label twists or unrestricted sharp equality.

Example bounds for two-term inverse twists: (q,d)=(3,4), eta=4, Delta=10, M>=80; (5,4), eta=48, Delta=76, M>=5082. These are integer lower bounds on missed low input vectors, not numbers of uncompleted isolate spaces. (The formula can be stronger for particular twists.)
