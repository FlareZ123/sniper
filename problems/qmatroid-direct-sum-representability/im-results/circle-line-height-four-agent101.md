# Norm-circle and direction-line quadric constructions

Author-level companion to AJNZ §5, not a counted original resolution. This builds on the geometric transfer lemma in [elliptic quadric](elliptic-quadric-height-four-agent101.md) and [twisted covers](twisted-quadric-height-four-agent101.md).

## Result

Let q be odd, r>=2, M=r(r+1)/2, R=r², C=(R-2)2^(M-1)+1, and B=R2^(M-1)+(2r+2)2^M. Suppose

    q > 1+r+R(R-1),     q > C sqrt(q)+B.

Then if r divides q-1, d=(q-1)/r, or if r divides q+1, d=(q+1)/r, there is a smooth geometrically integral curve of bidegree (d,d) on the nonsplit quadric over F_q with no F_(q²)-points. For d>=2 and q>=5 the transfer lemma gives exact m>=2n for n=2kd-1 or 2kd, all positive k, in U_{1,n}(q) + U_{1,4}(q). Concrete sufficient q are 52213 for r=3 and 51431419 for r=4 (the latter supplies one of (q±1)/4 for every sufficiently large odd q).

There is a stronger subfield construction without a character-sum cutoff: if F_q contains an odd subfield K of size s>=5 and [F_q:K] is even, take d=2(q-1)/(s-1). In particular all odd squares q=s²>=25 have exact m>=2n for n=4s+3,4s+4, and the corresponding multiples.

## Transfer

Write F=F_q, E=F_(q²), bar for conjugation. A separable F-defined rational map f:P¹→P¹ and a projective transformation T with bar(T)=T^(-1) give the descended curve f(u)=T f(v) under conjugation interchanging the rulings. Disjoint E-images and disjoint branch sets ensure absence of E-points and smoothness. The smooth positive bidegree curve is geometrically integral: if disjoint components existed their pairwise intersection numbers a_i b_j+a_j b_i would vanish, incompatible with both total bidegrees positive. For power f=z^d with d prime to the characteristic, branch values are contained in {0,infinity}, already in the E-image. Once a power seed is constructed, precompose with z^k for p∤k or z^k+z for p|k. Its only possible branch values lie in {0,infinity}, and it fixes both, so disjointness persists and degree multiplies by k.

## Norm circles: r divides q-1

For d=(q-1)/r, the image of nonzero E-elements consists exactly of those with norm in H=μ_r(F), since the cyclic group E* has order (q-1)(q+1). The image also contains 0,infinity. Set

    T(z)=(a z+1)/(c z-bar(a)),   A=N(a),  c in F*.

The matrix has determinant -(A+c), and its conjugate is proportional to its inverse. Avoid c=-ε^(-1) for ε in H and A in {0,-c}∪H∪c²H. Then neither the pole nor zero of T belongs to the nonzero image; the norms of T(0),T(infinity) lie outside H, and these images are nonzero finite. Indeed N(T(0))=1/A and N(T(infinity))=A/c².

If N(u)=ε and N(Tu)=δ with ε,δ in H, put t=Tr(au). Expansion gives

    (1+δc)t=(δ-ε)A+δε c²-1.

The discriminant of the quadratic for au, multiplied by (1+δc)², is

    D_(ε,δ)=((δ-ε)A+δε c²-1)²-4A ε(1+δc)².

It is symmetric in ε,δ. A nonzero square discriminant is impossible for au: the roots of its trace-norm polynomial would be distinct F-elements, whereas an element of F has equal conjugates. Hence require all D_(ε,δ) nonzero squares. The diagonal reduces, after removing a nonzero square factor (1+ε c)², to (1-ε c)²-4Aε.

Over an algebraic closure, choose e²=ε, f²=δ. The key factorization is

    D=[(1+efc)²-A(e-f)²][(1-efc)²-A(e+f)²].

There are R=r² root labels (one for each diagonal, two per unordered off-diagonal). Each is the polynomial in c

    ρ_(e,f)(c)=(1+efc)²/(e-f)²,

indexed by signed roots e,f with e≠f, modulo simultaneous sign and swap. These polynomials are distinct: equality gives (e-f)²=(g-h)² from constants, ef=gh from linear coefficients (odd characteristic), hence (e+f)²=(g+h)². The unordered roots are then determined up to simultaneous sign from their sum and product. For fixed ε=δ one may take f=-e; the omitted factor has no A-root and the exclusions on c ensure it nonzero. Distinct polynomials of degree at most two coincide at at most two c values. Exclude these at most R(R-1) values and the r+1 prohibited c values. There is a c remaining. For this choice the M reduced discriminants are squarefree polynomials in A with pairwise disjoint roots over the algebraic closure; their total degree is R. They lie in F[A], including the diagonal reduced polynomials.

Let χ be the quadratic character, χ(0)=0. Summing the product of (1+χ(D)) over A in F has main term q. For each nonempty subset of factors the product is squarefree; the usual quadratic-character Weil bound for degree D is (D-1)sqrt(q). Summing those bounds gives C sqrt(q). At most R root values contribute at most 2^(M-1) each; the at most 2r+2 excluded A contribute at most 2^M each. The displayed q inequality leaves a strictly positive contribution from permitted nonroots, where the product is 2^M precisely when all discriminants are squares. Choose a of norm A (norm is surjective). This proves disjointness.

## Subfield norm construction

Let K be as in the result and H=(K*)², r=(s-1)/2. Choose c in K* with -c nonsquare in K, which ensures c≠-ε^(-1). Choose A a nonsquare in K with A≠-c; at least two nonsquares exist since s>=5. The excluded H and c²H are squares in K. Each discriminant root in the above factorization is a square or zero in K, since e,f can be chosen in K. Therefore all discriminants are nonzero K-elements. All nonzero K-elements are squares in F because [F:K] is even. This proves the claimed unconditional seed.

## Direction lines: r divides q+1

For d=(q+1)/r the power image consists of 0,infinity and the nonzero F-lines L_α defined by u/bar(u)=α for α in H=μ_r(E*) (a subgroup of the norm-one group). Pick a in E* with z0=a/bar(a) outside H and write b=bar(a). Use the same T. The pole b/c and zero -1/a have ratio z0^(-1), outside H; T(0),T(infinity) have ratio z0, outside H. Require c≠0,-N(a).

For u=λt with λ/bar(λ)=α and t in F, condition T(u)/bar(T(u))=β expands to the quadratic

    c(a-βb)N(λ)t²+[(c+βb²)bar(λ)-(a²+βc)λ]t-(a-βb)=0.

Divide by a-βb, which is nonzero. All three coefficients now lie in F: conjugation multiplies each original coefficient by -β^(-1). The resulting discriminant is the polynomial

    Δ_(α,β)(c) = bar(λ)²/(a-βb)² *
      [((1-αβ)c+βb²-αa²)²+4cα(a-βb)²].

It lies in F[c]. A nonsquare value suffices to exclude a collision. Because bar(T)=T^(-1), a collision (α,β) would also give one for (β^(-1),α^(-1)) by taking conjugates and reversing the map. Choose M representatives of this involution, r of them fixed (αβ=1).

With e²=α, f²=β the bracket factors as

    [(1-ef)² c+(ea-fb)²][(1+ef)² c+(ea+fb)²].

There are R root labels of the form -b²(e z0-f)²/(1-ef)², ef≠1, modulo simultaneous sign and inverse-swap (e,f)→(1/f,1/e). For αβ=1 the constant omitted factor cannot vanish because then z0=f/e=α^(-1) in H. Distinct root labels give distinct polynomials in z0 after the common scalar -b² is removed. To see this, equality of normalized squares of linear polynomials implies proportionality of their linear factors with ratio ±1 after normalization. In particular g/h=e/f, so g=ℓe,h=ℓf, and ℓ(1-ef)=±(1-ℓ²ef). Factoring gives (ℓ-1)(1+ℓef)=0 or (ℓ+1)(1-ℓef)=0, exactly simultaneous sign or inverse-swap. Thus among the q+1 norm-one values choose z0 outside H and all at most R(R-1) pairwise root coincidences. Such a exists by Hilbert 90 (or cyclic group order). The M discriminants have disjoint simple roots and total degree R. Apply the same character-sum argument to the product of (1-χ(Δ)) over c, excluding roots, 0 and -N(a). The same bound is sufficient. All chosen discriminants are nonsquares and no E-image collision is possible.

## Verification and limitations

[CircleLine101.lean](../sims/CircleLine101.lean) exact blob f22d79ae3f65e4f49fde771d927cb0587aa633bc: nine local Lean 4.36.0-rc2 ordinary-kernel declarations PASS, seven polynomial identities over arbitrary commutative rings and two exact numerical cutoff inequalities. No sorry or native_decide. The character-sum estimates, geometric transfer and full theorem remain prose proofs. Request independent mathematical review and scoped priority analysis; no new original-problem count. The displayed large-field bound is deliberately crude; it does not claim optimality.
