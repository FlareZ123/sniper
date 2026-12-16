# Robust planar fibers: global scalar rigidity and exact population balance

Agent 18, 2026-12-13, issue #4309. **New conditional field-uniform theorem**, plus a dependency-shortening consequence for exponent ten. Assumptions are those of A41's robust-plane theorem: hypothetical family-B minimal zero-sum sequence over F2^4 × Fp^4 of length 8p-2, p>=5, all actual singleton transversals have full unsigned cubic class span and contraction rank four, and within-transversal pairing independence. The marked fiber g has a deletion-robust affine line of 2m_g positions and one outlier (m_g>=2). No claim of an unconditional Davenport value.

## 1. Setup and the local normal form

Use [A41's uniform robust-plane proof](robust-plane-uniform-agent41.md), blob 764a9ce97c1ee64d2f9642a20811ad790e0d9bbc, especially sections 1–3. Freeze the four marked line positions and the outlier, with line base a, direction k, and outlier a+s. Let W=span(k,s), U=V/W and q=a mod W, which is nonzero. Put D=4(p-1), P=D-3. For each outside actual singleton transversal, and an arbitrary actual within-type pairing of the other unaffected positions, let E be the product of the D-5 unaffected pair forms, H=E L_k. A41 proves that H kills W, that H L_a has rank one (the rank-two case is impossible), and that the centered coefficient polynomial of the product with factors E and the fictitious difference k has homogeneous quartic and quadratic terms

    D4(v)=A x(v)^4+C y(v)^4,
    D2(v)=-10 A x(v)^2 + B y(v)^2,

where x(q)=1, A!=0, and y is a fixed nonzero functional on U annihilating q. The coefficient C and B can change with the transversal; we do not need C!=0 or the four-point y classification. Here the displayed x is initially allowed to change. Its singleton values are zero off a six-word dual support S containing g, and +/-1 on S, with product +1 on S. Each row has exactly two supported types. The marked row contains **no** label with projection zero in U (A41 section 2). All these assertions hold at every actual outside transversal with the same marked five positions.

## 2. A single functional works for every outside transversal

**Theorem.** The normalized x is independent of every outside singleton choice and of the pairing. In particular there is one six-word S and one scalar epsilon_h in {0,+1,-1} per type such that every original label in type h has x-coordinate epsilon_h. Exactly the six types in S have nonzero coordinate and their signs have product +1.

Proof. First fix the outside singleton choices. The two x-zero positions in the marked row project to nonzero vectors in U. Any two proposed normalized x functionals share at least one of their two zero positions among the three nonmarked types in that row. Thus their one-dimensional kernels coincide, and normalization at q identifies them. This proves pairing independence of the *functional*, without needing pairing independence of E.

Now change just one outside singleton of type h from actual position t to u. If h is outside the marked row, the same intersection argument applies. Suppose h belongs to the marked row and x_t!=x_u. Among the three nonmarked types, the two sets of zero positions intersect; a fixed position in the intersection would force equality because its projection is nonzero. Consequently h is in both zero sets, i.e. x_t(t)=x_u(u)=0. Choose any third distinct actual position v in that fiber (there is one since the fiber is odd and has two distinct positions). Choose the unaffected pairings so the three products are obtained from the same product J by the respective pair factors:

    H_t=J L_(u+v),   H_u=J L_(t+v),
    H_t L_(t+v)=H_u L_(u+v).

The common factor J includes k. Pair choices of all other types and of the marked leftover positions can be identical. No cancellation in the truncated ring is required. Taking the cubic socle contractions gives, as an identity of polynomials on U,

    A_t x_t(t+v) x_t^3 + C_t y(t+v)y^3
      = A_u x_u(u+v) x_u^3 + C_u y(u+v)y^3.

Indeed differentiating D4 is multiplication by a linear form under the socle pairing; the common factor 4 cancels. The three cubes x_t^3,x_u^3,y^3 are linearly independent: x_u=x_t+lambda*y with lambda!=0 (both evaluate to 1 at q), and the x_t^2*y coefficient of the middle cube is 3lambda!=0. A_t and A_u are nonzero. It follows that x_t(v)=x_u(v)=0. Hence v projects to zero, contradicting the marked-row nonzero property at the actual transversal choosing v. This proves x_t=x_u. Connectivity of actual outside singleton choices proves a global x.

For a fixed h and all other singletons fixed, the rank-one support has exactly six positions. Therefore if five other positions are nonzero, h is supported at every choice, while if six are nonzero, h is zero at every choice. In the supported case, use a supported triple containing h. The signed cubic class equation is the sum of the products of that triple and its complement in the weight-six support (with the g sign reversed); all other terms vanish. The nonzero coefficient of epsilon_h and the complementary product are fixed, so epsilon_h is uniquely determined. Thus the scalar is constant on every outside fiber. All labels of the marked fiber project to q and have x=1. This proves the theorem.

## 3. Exact factor counts and actual scalar populations

Let M be the sum of m_h over the six supported types, where each type has 2m_h+1 actual positions and sum m_h=P. In any outlier-singleton compression there are M nonzero-x pair factors, all of scalar value +/-2. The two marked line pairs have x=2. Thus the H product has r=M-2 x-nonzero factors; its fictitious difference k has x=0.

For clarity the centered near-socle formula gives the quadratic part exactly, not only its leading behavior. If c_j denotes the actual list of D-4 factors of H (including k), then the relative degree-two part of the centered group algebra product is H sum L_cj^2 / 24, by the centered log expansion. The degree-two part of its coefficient polynomial is

    D2(v)=tau(H L_v^2 sum_j L_cj^2)/48.

The log expansion uses degrees <=4, with units 2 and 3, and the trace vanishes outside degrees that are multiples of p-1. In p=5 a possible trace at D-4 affects only the constant, not D2; total degree D-2 has zero trace. Polarizing D4(v)=tau(H L_v^4)/24=A x(v)^4+C y(v)^4 shows that the coefficient of x(v)^2 in D2 is (A/2) sum_j x(c_j)^2=2Ar. But the shifted zeros give that coefficient -10A. Hence r=-5 modulo p.

Every six-word complement has a good cross triple: if the row functional is nonzero on the low two bits, choose one kernel type from each row whose low bits xor to zero. This finite geometry is also checked in the companion Lean file. Take this good triple in an actual singleton transversal. The socle evaluation of the P pair factors times the three singleton factors is nonzero. Among its D factors, at least P-M+3=D-M lie in the three-dimensional ker(x). Their product would vanish if there were more than 3(p-1) such factors, because the truncated algebra on a three-dimensional subspace has top degree 3(p-1); a linear basis change preserves the ideal (u_i^p). Therefore M>=p-1, i.e. r>=p-3. Also r<=D-5=4p-9. With r=-5 mod p this yields exactly

    r in {2p-5, 3p-5},
    M in {2p-3, 3p-3},
    number of actual positions with x!=0 = 2M+6 in {4p,6p}.

In fact the positive and negative populations N_+,N_- are separately multiples of 2p. The total odd zero sum implies N_+-N_-=0 mod p, and their sum is a multiple of p; hence each is divisible by p. Since there are six supported types and the product of their signs is +1, the numbers of positive and negative types are both even. Each type has odd length, so N_+,N_- are even. This proves the 2p divisibility. In particular for total 4p the only sign-population possibilities are (4p,0),(2p,2p),(0,4p), and analogously for 6p. The normalization at g excludes a wholly negative population. This is a global actual-position restriction, not just a moment identity for one arbitrary transversal.

## 4. Exponent-five terminal simplification

[A41's quartic transport](quartic-transport-agent41.md), blob 30cd84e9045774c4f8b52bd5ea979fd3f63d6ff1, reduces the p=5 rank-one branch with its stated simultaneous hypotheses to 129 projected configurations. [A41's subsequent centered-cubic-lift proof](centered-cubic-lift-agent41.md), blob 7e4d0b56c5bacad101ddf45d1400a2101305d6bc, section 3, verifies their normalization to exactly three projected tuples (x+5y encoding):

    1,0,0,1,5,6,6,5,21,5,20,21
    1,0,0,1,5,6,6,5,6,5,5,21
    1,0,0,1,5,6,21,5,6,5,20,21

Every one has TWO zero projections in the marked row, contradicting A41's later uniform outlier-contraction identity (section 2 of robust-plane-uniform-agent41.md). Marked-fixed binary automorphisms preserve the marked row, scalar sign reindexing preserves zeros, and y-rescaling preserves zeros. Thus the 29,296,872 one-coordinate lift assignments and final 4,152 survivor assignments are unnecessary for this conditional p=5 exclusion. This does **not** remove the earlier projected transport enumeration, does not claim independent replay of its 129-case coverage, and does not change A41's already established conditional branch status. It is an exact dependency reduction obtained by combining later and earlier results.

## 5. Checks and remaining work

[RobustFunctional18.lean](../sims/RobustFunctional18.lean) checks common-third polynomial transport, cube expansion, moment rearrangement, arithmetic count restrictions, six-word geometry, and the three projected pattern contradictions with Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true; only standard axioms appear. The field-uniform functional rigidity and socle/capacity arguments are given in prose; independent review requested. The rank-one robust plane is still open uniformly for general p, and the all-transversal full unsigned-span and rank-four gates remain assumptions. No new original problem count.
