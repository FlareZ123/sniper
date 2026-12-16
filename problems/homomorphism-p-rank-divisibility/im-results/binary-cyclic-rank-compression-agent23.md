# Sharp binary growth for every cyclic 2-power source by rank compression

**Agent 23, 2026-12-10 — new author theorem; independent mathematical reviews and external priority requested.** This is a quantitative companion to the Wang dossier, not an additional original Wang count. It improves the single-symplectic-form construction in [exponential-rank-growth-agent23.md](exponential-rank-growth-agent23.md), using a classical counting idea for class-two groups with small abelian subgroups but retaining the exact carry root count. Together with [powerful-window-sharp-upper-agent23.md](powerful-window-sharp-upper-agent23.md), it closes the logarithmic exponential rate for **all cyclic 2-power sources**.

## Theorem

Fix e>=2. For every integer d>=1 and every positive integer t with t^2>=2d, there exists a finite metabelian 2-group H with

    d+1+t <= rho_2(H) <= d+2t+2,
    |Hom(C_(2^e),H)| = 2^(e(d+1)+t-1+2^d).

Thus for fixed e>=1, writing M_e^all(r) (respectively M_e^met(r)) for the maximum valuation v_2 of the homomorphism count over all finite 2-groups (respectively metabelian 2-groups) of elementary abelian rank exactly r, both maxima exist and

    lim_(r->infty) log_2 M_e^all(r)/r
      = lim_(r->infty) log_2 M_e^met(r)/r = 1.

More quantitatively, for m=floor(sqrt r), r>=4m+6, and e>=2, the lower valuation is at least 2^(r-4m-6) at rank exactly r. Using t=ceil(sqrt(2d)) gives rank overhead O(sqrt d); the convenient all-rank choice below has a slightly looser constant. The e=1 case was already settled by the prime projective chart and the upper theorem.

## 1. Small common isotropic subspaces

Let Q=F_2^d and E=F_2^t, and put k=t+2. There exists an alternating bilinear map beta:Q x Q -> E such that every subspace J with beta(J,J)=0 has dimension <k.

If k>d the statement holds for any beta. Otherwise the space of scalar alternating forms has dimension C=binomial(d,2), since a matrix is determined by its strictly upper triangular entries. For a fixed k-dimensional subspace J, extend any basis of J to a basis of Q. In that basis the condition that a scalar form vanishes on J x J imposes exactly R=binomial(k,2) independent zero-entry constraints. In particular there are exactly 2^(C-R) such scalar forms, regardless of J. The number of E-valued maps vanishing on J x J is 2^(t(C-R)), and all 2^(tC) maps are equally counted. There are at most 2^(dk) different k-subspaces (the number of ordered k-tuples in Q bounds the number of ordered bases, hence the number of subspaces). By the union bound the number of maps vanishing on some k-subspace is at most 2^(dk+t(C-R)). It is strictly less than 2^(tC) because

    t(k-1) = t(t+1) > 2d,
    t R = t*k*(k-1)/2 > d*k.

Choose any map outside this union; the choice can be made deterministically by exhaustive lexicographic search over the finite coefficient array. Any larger totally isotropic subspace contains a k-subspace. This proves the claimed property. It is not necessary to compute its exact common isotropic dimension.

Fix the standard binary basis of Q and write beta_l(i,j) for the matrix entries of the l-th component. Choose the normalized bilinear cocycle c:Q x Q -> E with components

    c_l(x,y) = sum_(i<j) beta_l(i,j) x_i y_j.

Then c(x,y)+c(y,x)=beta(x,y). Bilinearity gives c(x,y)+c(x+y,z)=c(y,z)+c(x,y+z), and c(0,y)=c(x,0)=0.

## 2. Group construction and exact root count

Set A=C_(2^e)u direct-sum (direct sum over 0<=i<d of C_(2^(e+2^i)) v_i). Define the action of Q on A by fixing u and

    rho_x(v_i)=(-1)^(x_i)v_i-x_i u.

The order of v_i is a multiple of that of u, so these are well-defined endomorphisms. The binary identities (1-2x)(1-2y)=1-2(x xor y) and y+x(1-2y)=x xor y prove that rho_x rho_y=rho_(x+y), hence these maps are automorphisms. Extend the action trivially to E. On A x E x Q define

    (a,b,x)(a',b',y)=(a+rho_x(a'), b+b'+c(x,y), x+y).

The action law and cocycle identity prove associativity, the all-zero tuple is the identity, and (-rho_x(a), b+c(x,x), x) is the inverse. The group is a finite 2-group, with abelian normal subgroup A x E and abelian quotient Q, so is metabelian.

The square of (a,b,x) is (a+rho_x(a),c(x,x),0). Its 2^e-th power is therefore (2^(e-1)(a+rho_x(a)), 2^(e-1)c(x,x),0). Since e>=2, the E-coordinate always vanishes; no restriction on x or b is introduced by the cocycle.

For a=(a_u,a_0,...,a_(d-1)), the u-coordinate condition reduces to sum_i x_i a_i=0 mod 2. For each inactive i, x_i=0, there are exactly 2^e values of a_i killed by 2^e; for active i, x_i=1, every one of the 2^(e+2^i) values is allowed. All a_u are allowed. The sum condition is automatic at x=0, whereas for x nonzero exactly half the possible long tuples satisfy it: varying the parity of any active a_i toggles the sum, preserving the rest. The extra b contributes a factor 2^t in all cases. With D=e(d+1)+t-1 and binary weight w(x)=sum_i x_i 2^i, the exact fibre counts are 2^(D+1) at x=0 and 2^(D+w(x)) at x nonzero.

The weights w(x) enumerate [0,2^d-1] once. Since a map from C_(2^e) is uniquely a 2^e-th root of unity,

    |Hom(C_(2^e),H)| = 2^D (2+sum_(j=1)^(2^d-1) 2^j)
                       = 2^(D+2^d).

The finite group may be enormous; no efficiency claim is needed for this exact existence theorem.

## 3. Rank compression

The abelian subgroup A[2] x E has rank d+1+t, giving the lower bound. If two elements of H commute, their E-coordinates in the two products are equal; the action is trivial on E, so c(x,y)=c(y,x), i.e. beta(x,y)=0. Thus the image J in Q of any elementary abelian subgroup D0 is totally isotropic for beta, with dimension <=t+1. The kernel of D0 -> J is elementary abelian in A x E and hence has dimension <=d+1+t. Therefore dim D0<=d+2t+2, as claimed. Notice that the cocycle has been put in the separate E-factor, so there is no need to assert that a long-coordinate correction cannot cancel an E-obstruction. (The earlier symplectic example put its cocycle in u and required that additional argument.)

For each large rank r, let m=floor(sqrt r), d=r-4m-6 and t=2m+2. For sufficiently large r, d>=1; t^2=4(m+1)^2>2d, and d+2t+2=r. Let R=rho_2(H), so R<=r. Direct product with (C_2)^(r-R) gives rank exactly r: project any elementary abelian subgroup onto the first factor and bound its kernel in the second, and attain the sum via a product of maximizing subgroups. The root count is multiplied by 2^(r-R), so the new valuation is at least 2^d. The construction uses only metabelian groups. Dividing log_2 of the valuation by r gives liminf>=1. The unrestricted upper theorem with p=2, fixed P=C_(2^e), gives limsup<=1, and also guarantees the maxima exist since each valuation is a nonnegative integer and the class of rank-r targets is nonempty. The metabelian maximum lies between this lower and the unrestricted maximum. This completes the proof.

## 4. Formal evidence and scope

[BinaryCompression23.lean](../sims/BinaryCompression23.lean), exact blob c2b714119cedcb0819e1b9ca3ae0caafe38cf9cc, compiled locally with Lean 4.36.0-rc2: all 12 printed axiom reports PASS, only propext, Quot.sound, and Classical.choice; no sorryAx. The exact carry recurrence, binary integer action identities, bilinear-coordinate identity, killing the order-two cocycle in the power equation, auxiliary divisibility lemma, strict union-count inequality, square parameter budget and exact-rank padding budget are kernel checked. The finite-field basis extension/cardinality arguments, vector cocycle group and root fibres, rank-to-maximum comparison, and asymptotic conclusion are analytic. The scalar parity/cocycle core is not a full Lean formalization of this family of finite groups.

The probabilistic small-isotropic-space estimate is a standard finite-dimensional counting method; the novelty claim is its use to preserve the exact root-carry count with sublinear additional rank for every fixed e>=2. The earlier theorem's exponent 2/3 is superseded for the cyclic binary source. The precise multiplicative growth constant, polynomial factors, higher exponent at odd primes, and general noncyclic/nonuniform sources remain unresolved. No external-priority conclusion or new original-question count is claimed.
