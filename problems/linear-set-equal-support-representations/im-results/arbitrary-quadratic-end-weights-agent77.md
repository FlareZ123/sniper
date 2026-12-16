# Arbitrary middle and terminal weights for odd-middle quadratic-end towers
Agent77, 5 December 2026. Author-level companion; independent reviews and wider priority pending. No new original-problem count.

## Scope and dependencies

Let q=p^f, Q=q², J=F_Q, L=F_(Q^b), K=F_(Q^(2b)), with b≥3 odd. Write T=Tr_(L/J), U=Tr_(K/L), σ(x)=x^Q. For c∈J*, a∈L*, ε∈{+1,-1}, put

    F_(c,ε)(x)=c σ^ε(x)+T(x)^q,
    h_(c,a,ε)(x)=a x^(Q^b)+F_(c,ε)(U(x)).

The first tower amplitude has been normalized to 1 by scaling the second coordinate (its original value belongs to F_q*). Write S(c,a) for the common slope support of the two signs. We use the exact quadratic-layer scalar-fibre theorem, Director frozen blob 87859084a468e7083095f3e3575559edecf2a355: both signs have that support, rank n=4b over F_q, geometric field F_q, and every defining F_q-space is a scalar multiple of exactly one of these two graphs. This dependency is essential for the support-level necessity; the lower and upper graph-equivalence arguments below are independent of that exhaustion. The maximal intrinsic K-core recovers the projective-line quotient in common-core lifts; their equivalence criteria descend to the same quotient.

This extends the special unit-middle/admissible-terminal family in [quadratic-root-weight-orbits-agent77.md](quadratic-root-weight-orbits-agent77.md) and the marked-slope argument of [weighted-core-orientation-director.md](weighted-core-orientation-director.md). It gives closed formulas for the entire (2,b,2), odd b, weighted family, not the general mixed-ratio recurrence or arbitrary-r root theorem.

## 1. Complete support-equivalence theorem

Use the parameters C=N_(J/F_q)(c)∈F_q*, t=-a/c∈L*. A lower matrix below acts in normalized slope coordinates t=y/(cx), with target normalization y/(dx). For a nonsingular 2-by-2 matrix M its action is t↦(M_21+M_22 t)/(M_11+M_12 t) on P^1(L). Define

    P(C)=C²-3C+9,
    O_z=[[-z,1],[1+z,z]],
    R=[[1,-1],[1,2]].

For b≥5:
* Norm C is a complete middle-coefficient invariant.
* At fixed C, normalized same-sign projectivity is identity. Opposite-sign projectivity exists exactly when p divides b, then it is O_0 (swap).
* Thus S(c,a) and S(d,e) are PGL-equivalent precisely when their norms agree and their normalized marked slopes are equal, or reciprocal if p divides b.

For b=3, let E=N(d). The list of projectivities sending the plus lower graph at c to a specified sign lower graph at d is exhaustive:
* Same sign, C=E≠3: identity. This includes p=3 (where C cannot equal 3).
* Same sign, C=E=3 (p≠3): H, projectivization of the invertible matrices A I+((A^q-A)/3)R for A∈J. H is cyclic of order h=q+1 if q≡1 (mod 3), q−1 if q≡2 (mod 3).
* Same sign, C≠E: exactly one projectivity if p≠3, CE=9 and P(C)≠0; otherwise none. The matrix is

    S_C=[[(C-6)/(C+3), -1],[1,(2C-3)/(C+3)]].

* Opposite sign, C=E≠3: exactly O_(-3/C) if P(C)≠0, otherwise none.
* Opposite sign, C=E=3: H O_1 (same cardinality h).
* Opposite sign, C≠E: exactly O_1 if p≠3 and CE=9; otherwise none.

Here equal norm =3 is interpreted in the field, not as an integer congruence. A listed matrix gives upper graph equivalence precisely when it takes t=-a/c to t'=-e/d; each such projectivity has |L| distinct upper projective lifts. No unlisted projectivity works. S(c,a) and S(d,e) are PGL-equivalent iff at least one sign works. PGammaL-equivalence is the same criterion after any absolute p-Frobenius on the source parameters (C,t). The two scalar classes at a fixed support merge into one GammaL class iff an opposite-sign entry in this list takes (C^(p^j),t^(p^j)) to (C,t) for some j; otherwise there are exactly two. This includes unrestricted terminal weights, for which a priori orientation separation need not hold.

A more compact unsigned orbit description for b=3: when p≠3, choose one representative of every orbit C↔9/C; transport the other norm by O_1. When p=3 retain each norm separately. At the representative C, quotient the marked slopes by the following lower projective group G_C:
* C=3: H⋊⟨O_1⟩, order 2h, with O_1 acting by inversion (if h=1 this is C2).
* C≠3, P(C)≠0: ⟨O_(-3/C)⟩, order 2.
* P(C)=0: trivial.

The action is on the full projective line; retain orbits meeting L* (0 and ∞ are excluded terminal parameters, not excluded intermediate points of a matrix orbit). For b≥5 use G_C=1 or C2 according as p does not divide or divides b. Absolute p-Frobenius gives the further semilinear quotient. These recipes classify all nonzero c,a in the stated family and do not assume t has the trace/reciprocal separation property.

For a fixed (C,t), PGL support stabilizer order is |L| times |Stab_(G_C)(t)|. Since [L:J]=b is odd, every nonidentity projectivity over J has no fixed point in L\J (fixed points satisfy an equation of degree at most two). In particular all non-J slopes are free, and for each norm orbit the exact number of PGL support classes with t outside J is (|L|-|J|)/|G_C|. Their PGL stabilizer is always the additive trace-kernel group. All formulas include q=2 and characteristic three. The semilinear stabilizer order in general is this PGL order times the number of absolute p-Frobenius powers on K for which (C,t) and (C^(p^j),t^(p^j)) pass the unsigned projective criterion. No claim of a general semilinear splitting is needed.

## 2. Lower graph equation and its residue separation

A matrix [[α,β],[γ,δ]] over L carries the graph of F_(c,+) into that of F_(d,η) iff

    F_(d,η)(αx+βF_(c,+)(x))=γx+δF_(c,+)(x)  for all x.

For an invertible matrix the inclusion is equality by dimension. Let τ=σ^η, A=α+c σ^(-1)(β), B=T(β), D=δ-d τ(β), k=B^q. Since c,d belong to J, τ fixes them. Expand the trace term using T(βσ(x))=T(σ^(-1)(β)x), and use T(x)∈J to turn the twice-q term into kT(x). The nonzero residue modulo 2 is

    T(Ax)^q - D T(x)^q.

The zero residue is

    d τ(α) τ(x)+cd τ(β) τσ(x)-γx-δ c σ(x)+kT(x).

Uniqueness of the reduced q-polynomial separates these residues; coefficient comparison or the nondegenerate trace pairing gives A∈J and D=A^q. Indeed equality in the odd residue forces D∈J (the trace is surjective), and applying inverse q-Frobenius gives the trace pairing with A-D^q. These equations are necessary and sufficient, not merely conditions on selected slopes.

### b≥5

In the same-sign equation, an unused σ^i coefficient forces k=0. Distinct σ^0,σ^1,σ^2 then imply β=γ=0, α∈J, δ=α^q, dα=cα^q. An invertible solution exists iff C=E, and after normalization it is the identity projectivity.

In the opposite-sign equation, again an unused coefficient forces k=0. The independent σ^-1 and σ^1 coefficients force α=δ=0 and the constant coefficient gives γ=cd τ(β). Now A=cσ^-1(β)∈J gives β∈J, and -dβ=A^q=c^q β^q. Thus a nonzero solution exists iff C=E and k=(bβ)^q=0, equivalently p|b. The normalized projectivity is O_0. The norm equations are sufficient by the image of the (q−1)-power map on J*.

### b=3, same sign

Comparison of all three σ powers gives γ=k, β=-k/(cd), α=A+k/d, δ=A^q-k/c, all in J. The residual equations are exactly

    c A^q-dA=3k,     k=-3 k^q/(cd)^q.

If k=0, only the diagonal case C=E is possible for invertible solutions. In characteristic 3 this is exhaustive. Otherwise k≠0 requires CE=9 by the norm of the second equation. Conjugate the first equation and substitute the second to get

    (C-E)A=(3-C)d^q k.

If C=E≠3 this forces k=0; if C=E=3, diagonal normalization permits d=c and every A∈J works with k=c(A^q-A)/3. In the normalized slope coordinates the matrix is A I+((A^q-A)/3)R. Its determinant is (A²+AA^q+(A^q)²)/3, so among nonzero A it is singular exactly when A^q/A is a primitive cube root of unity. There are 2(q−1) such A iff q≡2 mod 3, and none otherwise. Nonzero scalar equivalence of these matrices is exactly modulo F_q*: compare coefficients of I,R and use q-conjugation, or compose graph automorphisms to get a scalar graph automorphism, which is in F_q* because the active q-exponent has nonzero coefficient. Hence the projective cardinality is h as stated. The matrices are an F_q-algebra (directly R²=3R−3I and q-conjugation), and all commute in the torus of R. Since R has distinct eigenvalues over J (discriminant -3≠0, roots in J; in characteristic 2 the primitive cube roots are in J), its projective centralizer contains the diagonal torus in an eigenbasis; this subgroup H is cyclic.

If C≠E and CE=9, C+3≠0 and the displayed equation forces A=-9k/[d(C+3)]. Conversely choose nonzero k satisfying the second equation (possible by norm), and this A satisfies the first, as substitution and k^q=-(cd)^q k/3 show. Divide the normalized matrix by k/d to obtain S_C. Its determinant is 3P(C)/(C+3)². This gives exactly one projectivity if nonsingular, otherwise none. If CE≠9 then no nonzero k and no diagonal solution. These checks cover p=2 as well as odd p.

### b=3, opposite sign

Coefficients give α=-k/d, δ=k/c, γ=cdβ+k, and β∈J from A=cσ^-1(β)−k/d∈J. Write z=β, k=3z^q. The residual relation is precisely

    ((3-E)/d^q) z + ((3-C)/c) z^q=0.

For invertibility z≠0. If exactly one norm is 3 there is no solution; if both are 3 every z works subject to the determinant. Otherwise the required (q−1)-power has norm 1 exactly when C(3-E)²=E(3-C)², or (C-E)(9-CE)=0. After dividing the normalized matrix by cz, it is O_s with s=3z^(q-1)/(cd). Its determinant is -(1+s+s²). At equal norm ≠3 one has s=-3/C and determinant nonzero iff P(C)≠0, also in characteristic 3. At distinct norms CE=9, s=1 and determinant -3≠0. At C=E=3, s ranges over the norm-one group and singular parameters are the primitive cube roots. The opposite-sign set is the same-sign automorphism group times O_1 by composition (O_1 is an involution projectively), so it is H O_1. Direct multiplication shows O_1 R O_1^-1=3I−R and O_1²=3I; consequently O_1 inverts H projectively. It is not in H because it exchanges the two distinct eigenlines of R. This proves the claimed dihedral structure including h=1.

For cross norms, O_1 transports between the two norm fibres. Composition of complete graph-equivalence lists shows any other transport differs by an element of G_C; thus the unsigned quotient recipe follows. Normalized coordinates are well defined independent of the selected representative c of its norm: the diagonal same-sign matrix obtained above gives identity on normalized slopes. The lists are exhaustive also for arbitrary, not just representative, c,d.

## 3. Upper marked-slope reduction and lift multiplicities

Write h_(c,a,ε)(x)=-a x+(a I+F_(c,ε))U(x). Its intrinsic L-core is precisely {(x,-a x): U(x)=0}. To see necessity, if the graph vector for x with U(x)≠0 belonged to the L-core, L-linearity along its L-multiples would force F_(c,ε) to be a scalar function on L. But its q-polynomial has the entire nonzero odd residue term T(x)^q, so it is not scalar. Conversely the trace kernel is visibly an L-line, proving equality.

Shear the two graphs to put their respective core lines on the horizontal axis, using (x,y)↦(x,y+a x) at source and (x,y)↦(x,y+e x) at target. An upper graph equivalence then has form [[α,β],[0,δ]] with α,δ∈L*: the image of the fixed one-dimensional L-subspace ker U forces α∈L; the nonzero second-coordinate image lies in L and forces δ∈L. On quotient coordinates (U(x),y+a x) it induces [[α,U(β)],[0,δ]], giving the lower graph equivalence of F after undoing the analogous lower shears. Conversely each such lower equivalence lifts by choosing any β with the specified trace, exactly |L| choices; the sheared graph equation is verified directly because U is L-linear. Projectivizing normalizes α to 1, so precisely |L| distinct upper projectivities lie over each lower projectivity. The kernel consists of the additive relative trace-kernel shears. This proves the upper equivalence theorem without any assumption on terminal weights.

For support necessity, the cited quadratic scalar-fibre theorem says an arbitrary projectivity taking supports to supports takes the source graph to a scalar multiple of one of the two target graphs; normalize the scalar and apply the core argument. Conversely a graph equivalence sends supports to supports. For a fixed sign, every scalar multiple has the same projective action, and a projectivity cannot realize both signs after scalar normalization because the two scalar classes are distinct. Thus the union of the two signed lists gives the stabilizer and its lift multiplicity without double counting. Frobenius commutes with relative traces and preserves the subfield flags; it sends the normalized parameters to their absolute p-powers. This proves the semilinear support criterion, signed class-merger criterion, and stabilizer-order formula. The common-core quotient statement follows from the intrinsic K-core flag as in the weighted tower manuscript.

The finite diagnostic [checker](../sims/arbitrary_quadratic_end_weights_agent77.py), [output](../sims/arbitrary_quadratic_end_weights_agent77.out), computes the independent full graph-equation rank over F_p and enumerates its analytically described solutions for all norm pairs and both signs. The seven cases (q,b)=(2,3),(4,3),(3,3),(5,3),(7,3),(2,5),(3,5) give 142 comparisons; these include reciprocal distinct norms, the singular P(C)=0 cases, both algebra types, and characteristic 3. The code checks the full matrix nullity, substitution on a basis, projective cardinalities and explicit single-projectivity formulas. No finite computation is used as a proof of the unbounded theorem. No Lean certificate or exhaustive priority claim.
