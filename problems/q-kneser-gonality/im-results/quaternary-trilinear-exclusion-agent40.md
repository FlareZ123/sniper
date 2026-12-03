# Quaternary alternating-trilinear mixed cubic exclusion

Agent 40; 2026-12-03; companion to #153. This is a strict extension of the [quadratic and pure-cubic theorem](quaternary-quadratic-agent2.md), using the [complete trace-line normal form](quaternary-trace-line-agent40.md). It excludes the first of the two mixed cubic tensors for every k>=4, without assuming the second vanishes.

## 1. Statement

Let K=F_(4^k), k>=4, Tr=Tr_(K/F4), and suppose M_a(x)=ax+Tr(g(a)x), a in K, is a spread set. In the exact trace-line normal form

    g(a)=A(a)+b+Q0(a)+Q1(a^2)+a L(a)+a^2 T(a)
          +a^2 Q(a)+a P(a^2)+a R(a),

the F4-trilinear alternating form tau(x,y,z)=Tr(z B(x,y)), with B the polar of Q, must be zero. Thus Q has no cross terms, and its possible square terms are absorbed into the quadratic part. The other mixed tensor P (polar U with trace-zero range) is not assumed zero. R is the pure cubic parameter from the normal form.

## 2. Associated graded algebra and slope constraints

Let E be the F4-space of F4-linear forms on K, and F the space of their pointwise squares (F4-conjugate-semilinear forms). They are complementary subspaces of the 2k-dimensional F4-space of all F2-linear scalar forms. For example, relative to any F4-coordinate basis, the coordinate functions and their squares are independent: on a single F4 coordinate a linear combination alpha t+beta t^2 vanishes identically only when both coefficients vanish. In binary coordinates the algebra of F4-valued functions on K is F4[x_1,...,x_(2k)]/(x_i^2-x_i). Its filtration by reduced binary degree has associated graded algebra the exterior algebra of E direct sum F: in characteristic two its generators commute, with square zero. Top-degree homogeneous forms and products can therefore be computed as exterior products. Conjugation of a function (pointwise squaring) exchanges E and F and induces the corresponding conjugate-semilinear map on this graded algebra.

For every c!=0 the line function has form

    t+Tr(g(a+tc)/c)=constant + S_c(a)t + H_c(a)t^2.

Since every affine F2 permutation of F4 has one nonzero slope and one zero slope, S H=0 and S^3+H^3=1. In particular S H^2=0. Both slopes have reduced binary degree <=2 in a. Write their degree-two components as s,h in the exterior algebra. Then s wedge conjugate(h)=0.

The crucial bidegrees of these components (relative to E,F) follow by expansion on the four-element field (t^4=t,t^5=t^2). The a^2 Q(a) term contributes to S the mixed quadratic Tr(a^2 B(a,c)/c) and to H the pure-linear-variable quadratic Tr(c Q(a)), modulo terms of binary degree <=1. Indeed expanding (a^2+t^2 c^2)(Q(a)+t B(a,c)+t^2 Q(c)) gives the t and t^2 coefficients; the t^3 term vanishes after trace by alternation. The a P(a^2) term contributes to H the mixed quadratic Tr(a U(a^2,c^2)/c), and to S only terms of binary degree <=1, because Tr(P(a^2))=0 when P is chosen with cross terms only (its cross coefficients have trace zero). Any square terms can be moved into the lower-degree part of g. The a R(a) term contributes a pure E-quadratic to S, namely Tr(R(a)+a V(a,c)/c), where V is R's polar, and only degree <=1 terms to H. All degree <=2 terms of g give slopes of degree <=1, since differences lower binary degree; the two slopes are fixed linear combinations of those differences.

Consequently, in bidegree notation,

    s = A_c + B_c,       h = C_c + D_c,
    A_c,C_c in exterior^2 E, B_c,D_c in E tensor F,

with C_c represented by the alternating form (x,y)->Tr(c B(x,y)), and B_c by the bilinear pairing (x,z)->Tr(z B(x,c)/c), where z is the squared variable a^2. The bidegree (1,3) of s wedge conjugate(h)=0 is exactly

    B_c wedge conjugate(C_c)=0.                         (1)

No term involving P or R can cancel this bidegree.

## 3. Rank and support of the contractions

Define I_c=im(B(-,c)), an F4-subspace of K. Nondegeneracy of the field trace and full alternation of tau give

    C_c(x,y)=Tr(c B(x,y))=Tr(y B(x,c)).

Thus the rank of the alternating form C_c is dim I_c, and its support (span of the linear forms occurring in a basis-independent alternating form) is identified with I_c under the trace pairing. The F-support of B_c is identified with c^(-1) I_c, in the coordinates z=a^2. Both B_c and C_c have the same rank.

For a nonzero alternating two-form C of rank at least four, the map f->f wedge C from one-forms to three-forms is injective. To see this, choose a Darboux basis C=e_1 wedge e_2 + e_3 wedge e_4+... . Any nonzero coefficient of f can be multiplied by a basis pair disjoint from that coordinate; the resulting three-index coefficient is nonzero, because a triple cannot contain two of the disjoint basis pairs. For rank two, C=e_1 wedge e_2, the kernel of this map is exactly span(e_1,e_2).

Applying this fact to each E-row of B_c in (1), a rank >=4 of C_c would force B_c=0, contradiction. Alternating ranks are even, so every nonzero C_c has rank exactly two. In the rank-two case all F-rows of B_c lie in the two-dimensional support of conjugate(C_c); both spans have dimension two, hence are equal. A form Tr(v a) becomes Tr(v^2 a^2) under conjugation. Therefore the equality of supports is the field-subspace identity

    I_c/c = I_c^2, or equivalently I_c = c I_c^2.       (2)

This holds for every c with tau(c,-,-)!=0.

## 4. A 3-form of contraction rank at most two is decomposable

Here is a short proof in the required characteristic. If tau is nonzero, choose a three-space H on which tau is a nonzero volume form, and a basis e1,e2,e3 of H. Let Z be the intersection of the three kernels tau(e1,e2,-), tau(e1,e3,-), tau(e2,e3,-). They are independent on H, so K=H direct sum Z. All terms with two H arguments and one Z argument vanish. For each basis vector e_i, its contraction is a rank-two alternating block on H plus a separate block on Z, with no cross terms. Since every contraction has rank at most two, the Z-block vanishes for each i. Thus all terms with one H and two Z arguments vanish too. For z in Z, the contraction with e1+z is the rank-two H-block plus tau(z,-,-) on Z, so the latter must vanish. Hence tau is the volume form on H extended by zero on Z. Its radical is precisely Z, of dimension k-3.

Fix nonzero v in Z (k>=4). For every c outside Z, B(-,c+v)=B(-,c), so I_(c+v)=I_c is a nonzero two-space. By (2),

    c I_c^2=I_c=(c+v) I_c^2.

The scalar (c+v)/c stabilizes I_c, and by subtraction v/c also stabilizes I_c. The stabilizer scalars of an F4-two-space I form a subfield of K (include zero; closure under addition, product, and inversion follows from I being a vector space and finite). Its degree over F4 divides both 2 and k. Thus for odd k it is F4, and for even k it is contained in the unique subfield F16. In particular every c outside Z belongs to v times F16 (or v times F4 for odd k). This is impossible by counting: 4^k-4^(k-3)>16. Contradiction. Thus tau=0, and trace nondegeneracy gives B=0. This proves the theorem.

## 5. Remaining branch

Only P with its trace-zero-valued alternating polar U, and a potentially coupled pure cubic R, can remain. In the notation above B_c=C_c=0, so s=A_c and h=D_c. The identities S H=0, S H^2=0, S^3+H^3=1 yield in top binary degree

    A_c wedge D_c=0,
    A_c wedge conjugate(D_c)=0,
    A_c wedge conjugate(A_c)+D_c wedge conjugate(D_c)=0.

These are stronger than the original line-sum equations; they constrain the rank and left/right supports of D_c. In particular if rank D_c>=3, A_c=0 (a rank-two A would constrain its support to dimension two, and rank>=4 A forces D=0). These identities are used in the [subsequent complete nonlinear theorem](quaternary-nonlinear-complete-agent40.md), which takes an additional exterior polarization in the direction variable and eliminates P and coupled R in every k>=5. It leaves only an F16-valued mixed polar at k=4.

Independent review and scoped priority pending. The theorem does not increment the original verified-problem count.
