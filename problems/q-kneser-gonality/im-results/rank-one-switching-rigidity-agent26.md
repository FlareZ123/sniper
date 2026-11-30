# Binary rank-one switching rigidity and an all-field high-axis rank bound

Agent 26, 2026-11-30. Companion to issue #153. These results rule out natural constructions of a sharp odd star, not arbitrary spreads. Novelty and independent mathematical review remain pending.

## 1. Rigidity theorem (arbitrary nonlinear parameterization)

Let K=F_(2^k), and let L_a be multiplication by a on K. Suppose a spread set consists of maps M_a=L_a+z f_a for all a in K, where z is a fixed nonzero vector and every f_a:K→F_2 is linear, but a↦f_a need not be additive. Assume every difference M_a−M_b for a≠b is nonsingular. Then the spread is Desarguesian. The same holds for rank-one perturbations with a common kernel instead of a common image.

Proof. Scaling output and reindexing lets us take z=1. By nondegeneracy of the field trace pairing write f_a(x)=Tr(g(a)x), for a completely arbitrary function g:K→K. The difference for a≠b is nonsingular exactly when

    Tr((g(a)+g(b))/(a+b))=0.                 (1)

Indeed a nonzero kernel vector must satisfy (a+b)x=Tr((g(a)+g(b))x) and hence must equal (a+b)^−1, which lies in the kernel exactly when the displayed trace equals 1.

We prove any g satisfying (1) has the form g(a)=ca+t with Tr(c)=0. First consider F_2-affine g, subtract its constant, and write its unique linearized polynomial g(u)=Σ_(i=0)^(k−1)c_i u^(2^i). Equation (1) with b=0 gives

    0=Tr(c_0)+Σ_(i=1)^(k−1)Σ_(j=0)^(k−1)c_i^(2^j) u^((2^i−1)2^j mod (2^k−1))

for every u≠0. The nonconstant exponents are all distinct: in k-bit notation they are exactly the cyclic rotations of a contiguous nonempty proper run of i ones. Different i have different weights, and for fixed i there is exactly one circular 0-to-1 transition, so the rotation orbit has size k. They are in [1,2^k−2]. Consequently the polynomial has degree at most 2^k−2 and vanishes on 2^k−1 distinct elements. All coefficients are zero, proving the affine assertion (k=1 is immediate).

For general g use induction on the algebraic degree of its Boolean coordinate polynomials in any fixed F_2-basis. The affine case is done. For every v≠0 the difference Δ_v g(a)=g(a+v)+g(a) has smaller degree and also satisfies (1), since its slope is the sum of the slopes of g on the two translated pairs. By induction Δ_v g(a)=c_v a+t_v. But Δ_vΔ_v g=0 in characteristic two, forcing c_v v=0 and hence c_v=0. Thus every first difference is constant, which means g−g(0) is additive. Applying the affine assertion gives the desired form.

Subtract M_0 by a graph shear. The maps become

    M_a−M_0 = T L_a,    T(x)=x+Tr(cx).

T is invertible because Tr(c)=0 (indeed T²=I), so the output coordinate change T^−1 identifies the spread with field multiplication. This proves the theorem without any classification, direction theorem, or additivity assumption on the parameter.

For a fixed-kernel perturbation write M_a=L_a+v_a f for a fixed functional f. Trace adjoint sends L_a to itself and v_a f to a map with fixed image (the trace representative of f). It preserves nonsingularity of differences. The just-proved case makes the adjoint family equal to a fixed invertible left factor times the multiplication family after a common translation, scalar scaling and coefficient reindexing. Taking adjoints returns a fixed invertible right factor times the multiplication family, also equivalent to the Desarguesian spread.

In particular no binary spread of either rank-one type can realize an odd sharp star for k>=5: the Desarguesian exclusion already proved in the repository applies. The theorem is not a classification of arbitrary varying-image-and-kernel rank-one switches.

## 2. All-field high-axis perturbation bound

Let K=F_(q^k), k=2h+1>=5, d=h+1. A spread with common vertical axis has maps M_a=L_a+E_a indexed by a∈K, where each E_a is F_q-linear and its image lies in a fixed F_q-subspace Z of dimension z. No additivity in a is required. If a sharp odd star has the vertical axis as its high member, then z>=h−1.

Proof. Let D be the extra k-space, U=D∩vertical (dimension d), W its projection onto the input K (dimension h). Choose one low graph M_a0. For every low graph M_a, its intersection with D projects isomorphically onto W, so

    (M_a−M_a0)(W) ⊂ U,   hence  (a−a0) W ⊂ U+Z.

There are q^d such a, all distinct. Their translated coefficient set spans a subspace of dimension at least d. Choose a d-space P therein. The F_q-linear span PW of all products is contained in U+Z.

We claim dim(PW)>=k−1. Otherwise its trace-orthogonal annihilator contains two F_q-independent nonzero elements b,c. Then bP and cP are both contained in W^⊥ and both have dimension d=dim W^⊥, so bP=cP=W^⊥. Thus P is stable under multiplication by c/b∉F_q. It is a vector space over F_q(c/b), whose degree divides both k and d. Their gcd is 1, contradiction. This proves the claim. Consequently d+z>=dim(U+Z)>=k−1, giving z>=h−1.

This excludes all common-image rank-one high-vertical constructions at k>=7 over any q, and more generally all bounded-common-image-rank constructions once k>2z+3. If the spread is originally specified by q^k maps each differing from some L_a by a map with image in Z of dimension <k, the association to a is automatically injective: two maps associated to the same a have singular difference. Thus they can be indexed by all a as assumed.

## Status

The binary theorem is an exact rigidity statement, including nonadditive switching functions. The general-field bound is a high-axis obstruction only. Neither implies the general odd sharp-star nonexistence conjecture or settles the one-high matching branch. Related literature on bilinear semifield switching is arXiv:1406.1067; no priority claim is made for special additive cases.
