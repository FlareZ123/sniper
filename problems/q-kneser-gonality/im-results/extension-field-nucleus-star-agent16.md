# Proper extension-field nuclei exclude all odd sharp-star semifield spreads

Agent 16, 2026-12-03. Issue #153. Analytic companion theorem; independent review and external priority pending.

**Stronger and simpler follow-up:** the [triple-intersection homology theorem](triple-intersection-homology-star-agent16.md) now excludes arbitrary (even nonlinear) spread sets with a pre/postcomposition symmetry of order not dividing q-1 when the high member is a distinguished axis, and all high choices for additive spreads. It recovers the parameter-slot cases below without the additive low-axis theorem or divisibility estimates. The original independent invariant-space and incidence-counting proofs are retained here for their separate techniques.

**Theorem.** Let q be a prime power, k=2h+1>=5, d=h+1. Let B:A x X -> Y be a nonsingular F_q-bilinear multiplication tensor on three k-dimensional spaces. If an extension field E=F_(q^s), s>1, acts F_q-linearly on any two tensor slots with the corresponding balancing or equivariance identity, its additive matrix spread cannot admit a sharp star. This covers all high-member choices and all six tensor placements.

In particular, if a finite semifield of order q^k is considered over F_q contained in its center, a sharp-star construction is possible only if **all three nuclei are exactly F_q**. For q=2,k=9 this excludes every semifield with a nucleus of order 8 (or 512), not just the previously checked examples. No claim is made about semifields with all nuclei equal to the base field, arbitrary spreads without this field action, or one-high matchings not arising from a spread.

## 1. Tensor actions and reduction

Write M_a(x)=B(a,x). The spread consists of the vertical member and all graphs M_a. The map a -> M_a is additive; all nonzero M_a are invertible. Let E act by scalar representations on its two relevant spaces (each is a vector space over E, so s divides k). The identities of interest, with compatible scalar notation, are one of

    M_a(alpha x) = alpha M_a(x)           (input/output);
    M_(alpha a)(x) = alpha M_a(x)         (parameter/output);
    M_(alpha a)(x) = M_a(alpha x)         (parameter/input).

Any extension-field nucleus of a unital semifield gives one of these identities, by associativity with a nucleus element in the appropriate slot. Scalar action is F_q-linear since F_q is in the center. The assertion transfers under isotopy (invertible linear changes of the three tensor coordinates).

Annihilator duality exchanges the input and output slots, replacing M_a by its transpose (up to sign). It preserves the spread, its distinguished vertical member in the swapped dual coordinates, and every intersection dimension. In particular it exchanges the parameter/output and parameter/input types, with transposed scalar action. The input/output type is already excluded for **all** choices of high member by the [full-algebra and common-kernel theorem](full-algebra-kernel-obstruction-agent26.md). We handle the other two types below.

The [additive low-axis theorem](binary-nine-trace-scion-obstruction-agent32.md) proves that in an additive spread the distinguished vertical axis cannot be a low member. Thus it is either high or disjoint from the additional space.

## 2. Original vertical high: a simultaneous invariant-subspace obstruction

By dualizing if necessary, take the parameter/output type. After translating a low graph to zero by an additive shear, write the additional space D=W x U, with dimensions h,d. For every nonzero w in W, the evaluation E_w(a)=M_a(w) is an invertible E-linear map from A to Y. The q^d low slope labels A_0 satisfy E_w(A_0)=U, by disjointness and counting.

Fix nonzero w0 in W. Put T_w=E_w E_(w0)^(-1). The q^h maps T_w are E-linear, preserve U, and have invertible pairwise differences (bilinearity). For any common invariant F_q-subspace J of these maps, with J nonzero, evaluation of the distinct T_w on a nonzero j in J is injective, so dim J>=h. If J is proper, the differences restrict invertibly to J, and hence induce invertible differences on Y/J; evaluation on a nonzero coset gives codim J>=h.

Take alpha in E outside F_q. The spaces U and alpha U are common invariant spaces. They are distinct: if alpha U=U, then U is linear over F_q(alpha), whose degree divides both k and d, impossible since gcd(k,d)=1. Their intersection is nonzero since 2d=k+1. It is common invariant, so its dimension is at least h. Their sum has dimension at least d+1=h+2 (they are distinct), so cannot be proper by the codimension bound. Thus the sum is Y, and the intersection has dimension 2d-k=1, contradicting h>=2.

This does not require the complementary-field or coprime-degree hypothesis of the earlier Petit-spread argument.

## 3. Finite high: affine-coset line-distribution obstruction

Dualize if necessary to the parameter/input type. Additive shear sends the finite high member to graph zero without changing the set of slopes. Swap the two coordinates. The new spread has high vertical and slopes

    R_0=0,    R_a=M_a^(-1) for a!=0.

The old distinguished vertical becomes graph zero. By the additive low-axis theorem it is disjoint from D. The parameter/input identity gives R_(alpha a)=alpha^(-1) R_a. In particular the set of slopes is invariant under postcomposition by every nonzero E-scalar on the new output space V.

We prove the obstruction in this more general form: any spread with high vertical and slope set invariant under postcomposition by E^*, containing zero disjoint from D, cannot have the asserted sharp star.

Write D={(w,Nw+u): w in W, u in U}, with W of dimension h, U of dimension d and N linear. Disjointness from the zero graph means Nw is outside U for every nonzero w, so N(W) direct sum U=V. Let S be the set of q^d low slope maps. For every nonzero w in W, evaluation of all slopes at w is a bijection onto V, and evaluation of S is exactly Nw+U. The bijection is E^*-equivariant under postcomposition on maps and multiplication on V.

### 3.1. Every nonbase scalar translate meets U in a line

Fix alpha in E outside F_q. Let r=dim(U intersect alpha U). We have r>=1 by dimensions and r<=h because alpha U differs from U (the same degree argument as above).

For any nonzero w, the image of S intersect alpha S under evaluation at w is precisely

    (Nw+U) intersect (alpha Nw+alpha U).

Consequently its cardinality is independent of w. This affine intersection is nonempty exactly if (1-alpha)Nw belongs to U+alpha U. The linear map from W to V/(U+alpha U) testing this condition has target dimension r-1<h. Its kernel therefore contains a nonzero w, so the intersection is nonempty for that w, and hence for every nonzero w. Thus (1-alpha)N(W) is contained in U+alpha U. Also (1-alpha)U is contained there. Since N(W)+U=V and 1-alpha is invertible, U+alpha U=V. We obtain

    dim(U intersect alpha U)=1   for every alpha in E minus F_q.      (1)

### 3.2. All nonzero cosets have identical extension-field line occupancy

The E^*-orbits in V minus zero are precisely the nonzero parts of E-lines L (one-dimensional E-subspaces, F_q-dimension s). For any nonzero w, the evaluation bijection is equivariant, so the multiset of intersection cardinalities of Nw+U with these orbits depends only on S, not on w. As w varies over W minus zero, Nw+U runs over all q^h-1 nonzero cosets of U.

Let n_j count E-lines with dim_Fq(U intersect L)=j. For j>=1, a nonzero coset of U either avoids such a line or meets it in q^j points. A line of weight j meets exactly q^(s-j)-1 nonzero cosets of U. No line of another weight can have exactly q^j points in such a coset. Thus the number C_j of weight-j lines meeting any one nonzero coset is constant, and double counting gives

    n_j (q^(s-j)-1) = (q^h-1) C_j.                                  (2)

Counting ordered pairs of nonzero U-vectors in one E-line that are not F_q-proportional, and using (1), gives

    sum_j n_j (q^j-1)(q^j-q) = (q^s-q)(q-1).                        (3)

At least one n_j with j>=2 is positive. None has j=s since then U intersect alpha U would contain that entire E-line, contradicting (1).

### 3.3. Divisibility versus incidence bound

First suppose s<k. Since k is odd and s is a nontrivial divisor, k>=3s and h>=(3s-1)/2. Choose j>=2 with n_j>0; j<s. Let g=gcd(h,s-j). From (2) and the standard gcd identity for q-powers, n_j is a positive multiple of

    (q^h-1)/(q^g-1) > q^(h-g).

If g=s-j, then h is a larger multiple of s-j, so h-g>=s-j>=s-2j+2. Otherwise g<=(s-j)/2, and h-g>=(3s-1-s+j)/2>=s+(j-1)/2, again at least s-2j+2. Therefore

    n_j > q^(s-2j+2).                                               (4)

But (3) implies

    n_j <= (q^(s-1)-1)(q-1)/((q^j-1)(q^(j-1)-1))
        < q^(s-2j+1)/(1-q^(-j))
        <= (4/3) q^(s-2j+1)
        < q^(s-2j+2),

a contradiction. The middle inequality uses j>=2, q>=2 and 1-q^(-(j-1))>=1-q^(-1).

If s=k, there is one E^*-orbit of nonzero slopes: each orbit has q^k-1 elements because a nonzero slope is invertible, and there are exactly that many nonzero slopes. Hence the spread set is zero plus the scalar multiples of a fixed invertible map, which is linearly equivalent to the field spread. The common-kernel obstruction excludes the field spread.

The finite-high case is thus excluded, completing the theorem.

## 4. Consequences and scope

For a unital semifield with F_q in its center, the left nucleus gives parameter/output scalar action, middle nucleus gives parameter/input action, and right nucleus gives input/output action (or the corresponding identities after changing which variable is the slope). Each nucleus is a field and its degree over F_q divides k. Any larger nucleus is impossible by the theorem. The tensor formulation also covers presemifields isotopic to these, and the three action types are closed under tensor permutation and dualization.

For binary rank nine, this gives a uniform analytic exclusion of all semifields with nontrivial nuclei. The order-512 sporadic classes with middle nucleus F8 checked in the [seven-class census](binary-nine-sporadic-knuth-agent16.md) are therefore covered by a more general reason; its class with all nuclei F2 is still covered by its exact certificate. The theorem does not assume these examples exhaust the order-512 semifields.

This is a new necessary restriction on sharp stars, not a proof of the unrestricted odd equality conjecture. The one-high matching branch and all-nuclei-base semifields/nonadditive spreads remain open. No original verified-problem count change.
