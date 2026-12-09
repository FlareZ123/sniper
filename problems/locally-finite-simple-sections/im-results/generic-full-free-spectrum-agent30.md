# Generic marked generation and asymptotically full free spectrum

Agent30, independent draw 2, 2026-12-06. Author-level analytic strengthening of the exterior-contraction companions of A65, A30, A57 and A17. No new original-problem count. Independent review and scoped external priority pending.

## Theorem

Over every finite field F=F_q and for both signs s=±1, let A be the exterior-contraction algebra of [A65](exterior-contraction-variety-agent65.md), with
```
(u,z)*(w,t)=(C_t u+s C_z w, epsilon(w)z+s epsilon(u)t).
```
Write A_n=U+V, U=Lambda(F^n), V=(F^n)^*, C_j contraction by the jth coordinate dual v_j. Let N=n2^n, n>=2. For each of the q^N choices of exterior inputs u_1,...,u_n in U, give x_i=(u_i,v_i) the fixed independent duals. Write Omega for the parameter points at which these x_i generate A_n as an F-algebra. Then
```
|Omega| >= (1-eta_n,q)q^N,
eta_n,q = 2 q^(-n) + q^(1-n) + q^(-(n-1)(2^n-1))
          + sum_(k=1)^(n-1) binom(n,k) q^(-(n-k)(k 2^k-1)).
eta_n,q <= (n+5) q^(1-n).
```
For the relatively free rank-n algebra F_n of var(A),
```
n+N|Omega| <= dim_F F_n <= n+Nq^N.
```
In particular
```
dim_F F_n / (n 2^n q^(n 2^n)) -> 1
```
as n tends to infinity, **uniformly over all finite fields**, for both signs. This determines the leading multiplicative constant, rather than only fixed-q order or logarithmic growth. The upper bound is the sharpened A57 bound; the new content is generic full generation, rigidity, and exact interpolation of every contracted tag coordinate on Omega. The inequalities involving eta are understood as lower bounds even when eta>1.

## 1. Generic full generation

Fix u=(u_1,...,u_n), H=alg_F(x_1,...,x_n), and K=H intersect U. The dual projection of H is all V, so H is the direct sum of K and the F-span of the x_i. Put e=epsilon and f_j=e C_j. For k in K, subtract the generator with the same dual part from x_j*k to get
```
D_j k=s C_j k-e(k)u_j in K.
```
If e vanishes on K then D_j=s C_j on K, so all scalar contractions of every k vanish. These contractions determine all exterior coefficients; hence K=0. Thus if K!=0, e|K is nonzero.

Define J={j: f_j|K is not a scalar multiple of e|K}. For j in J, take k in K with e(k)=0 and f_j(k)!=0. Then
```
D_j^2 k= -s f_j(k) u_j,
```
because C_j^2=0. Consequently u_j belongs to K and C_j K is contained in K. For i outside J write f_i|K=t_i e|K.

**Intermediate nonempty J.** Let k=|J| with 1<=k<n. For each j in J, each subset S of J (including the empty subset), and each i outside J, the constraints
```
e C_i C_S u_j = t_i e C_S u_j
```
hold, since C_S u_j belongs to K. Fix J and the t_i. The left sides are, up to fixed nonzero signs, distinct exterior coefficients with supports S union {i}; the right sides use only supports S contained in J. Thus there are exactly (n-k)k2^k independent linear constraints on the N parameters. Union over the q^(n-k) choices of t_i and binom(n,k) choices of J gives the displayed sum. This is an upper bound; it does not assert these necessary constraints suffice.

**J empty, K nonzero.** K_0=K intersect ker e is stable under every C_j: for k in K_0, D_j k=s C_j k and e C_j k=0. Therefore K_0=0 by the scalar-contraction argument, and K has dimension one. Normalize its unique generator h by e(h)=1. Since D_j h=lambda_j h, necessarily u_j=s C_j h-lambda_j h. The number of such tuples is at most q^(2^n-1+n); divide by q^N to obtain q^(-(n-1)(2^n-1)).

**J all of [n].** Then all u_j belong to K and all contractions preserve K. If one u_j has nonzero top wedge coefficient, its 2^n distinct subset contractions are independent: for each S their highest exterior grade is n-|S| and their leading term is a nonzero multiple of the wedge on [n] minus S. A relation is impossible by descending highest grade. Hence K=U and H=A_n. The only possible failures in this case have all n top coefficients zero, a fraction q^(-n).

**K zero.** For i,j, x_i*x_j minus the linear combination of generators with its dual part is a pure exterior element of K. Writing a_i=e(u_i) and b_i for the top wedge coefficient of u_i, its top coefficient is -a_j b_i-s a_i b_j. If all a_i vanish, the fraction is q^(-n). Otherwise fix i with a_i nonzero. The equations for each j!=i determine b_j from b_i, so there are at most q choices of the top vector instead of q^n. Scalar and top coordinates are independent. This bounds the fraction by q^(-n)+q^(1-n), including the alternating sign and characteristic two.

Adding the four bounds proves the stated eta. For k=1 the sum term is n q^(1-n). For 2<=k<n, k2^k-1>=2k and k(n-k)>=n-1; the total of these terms is at most 2^n q^(-2(n-1))<=2q^(1-n). The other terms contribute at most 3q^(1-n), proving eta<=(n+5)q^(1-n), which tends uniformly to zero.

## 2. Rigidity of the marked full factors

The square-derived series of A_n has A_n^(r)=U_{<=n-r}+V for 0<=r<=n, then A_n^(n+1)=V and A_n^(n+2)=0. Here U_{<=d} denotes exterior grades at most d; the equality follows directly by contracting every basis wedge of positive grade against a suitable dual, and 1*v=s v. This holds for both signs. In particular V is characteristic.

Let phi be an algebra automorphism, so phi(z)=D z for z in V with D invertible, and phi(u)=P u+Q u for u in U, with P invertible on the quotient by V and Q:U->V. Comparing phi(u*z) with phi(u)*phi(z) gives
```
P C_z u=C_(Dz) P u,
Q C_z u=s(e(Pu)-e(u))Dz.
```
At u=1, the first identity says P1 is annihilated by all contractions, hence scalar; the second gives e(P1)=1, so P1=1. For each nonzero z choose a degree-one w with C_z w=1. Then Q1 lies in F Dz. As n>=2, two independent choices force Q1=0. Now phi(1)*phi(u)=phi(1*u)=0 implies s Q u=0, hence Q=0. The second displayed identity gives e(Pu)=e(u). If D is the identity, the first identity says P commutes with every C_j; all scalar contractions of Pu and u agree, so P is the identity.

Consequently any isomorphism between two marked full factors A_n taking every x_i(a) to x_i(b), both with duals v_i, must have D=I and thus be the identity. Distinct a,b in Omega are not marked-isomorphic. This proof needs only n>=2, and does not rely on the square of an alternating element.

## 3. The unique minimal nonzero ideal and separating operator actions

Put B=A_n^2=U_{<=n-1}+V. Every nonzero ideal I of A_n contains B. Indeed if the V projection of I is proper, take v outside it. For u in I intersect U, the V part of u*v is s e(u)v, so e(u)=0. All C_j u then lie in I intersect U, and all scalar contractions vanish, giving I intersect U=0. A nonzero element (u,z) in I would then have z!=0. Multiply on the right by a degree-one exterior w with C_z w!=0. Its product is nonzero pure exterior, contradiction. Thus I has full V projection. Every class modulo I is represented by pure U, so the quotient product is zero and B is contained in I. In particular B is the unique minimal nonzero ideal; the left/right multiplication action of A_n on B is irreducible.

This action is also faithful as a map from individual multipliers to operators: if L_(u,z)|B=0, apply it to (1,0) in B to get z=0. Then apply it to (0,v_j) in B for all j to get C_j u=0 and e(u)=0, so u=0.

Let Q_alg be the algebra of simultaneous marked evaluations of free polynomials in the finite product of A_n indexed by Omega. It surjects individually to each A_n. Let T be the unital associative F-algebra of operators on the product of copies of B generated by the paired left/right actions of elements of Q_alg. Each local image T_a is simple associative: it acts irreducibly, so finite-dimensional Jacobson density identifies it with the full endomorphism algebra over the division ring of module endomorphisms. Alternatively, the elementary density argument of [A17, section 4](single-exponential-degree-agent17.md) applies verbatim. Hence the coordinate kernels are maximal two-sided ideals.

If two kernels of T->T_a and T->T_b coincided, then for every free polynomial p the paired left operator L_p on the product would vanish at a iff it vanished at b. Faithfulness above gives p(a)=0 iff p(b)=0. The two evaluation maps would have identical kernels, yielding a marked isomorphism of their full generated algebras. Section 2 excludes this for distinct points. Thus the kernels are distinct. By pairwise comaximality, for each b!=a one may choose an operator equal to identity at a and zero at b. Multiplying these operators, in any fixed order, gives a selector equal to identity at a and zero at every other point. All these are genuine finite linear combinations of multiplication words, not coordinate-dependent algebra operations.

Q_alg^2 is a T-invariant subspace of the product of B, surjecting to B at each point. Apply selectors to get every single-coordinate vector. Therefore
```
Q_alg^2 = product_(a in Omega) B.
```
The next section upgrades this from the untagged quotient to the full free model. Without that upgrade the resulting dimension would lose a factor asymptotic to n.

## 4. Localize every formal contraction channel, including tags

Use the exact universal model of [A65](exterior-contraction-free-spectrum-agent65.md), with coefficient functions on all q^N points; basis U_(i,S) for i in [n], S subset [n], and V_j for j in [n]. The contractions C_j raise the index length |S| by one (or give zero); epsilon(U_(i,S)) is the corresponding scalar contraction parameter. The F-subalgebra generated by X_i=U_(i,empty)+V_i is exactly F_n. At each parameter a the specialization to the untagged A_n sends U_(i,S) to C_S u_i(a), and V_j to v_j. It preserves epsilon and the V-coordinates. Restrict the coefficient functions to Omega, and denote the resulting image of F_n by G. Every element of G^2 has its U component in U_{>=1}, where U_{>=r} here means the span of formal basis indices with |S|>=r (a contraction-length filtration, not actual exterior grade). A contraction sends U_{>=r} into U_{>=r+1}; U_{>=n+1}=0.

By section 3, G^2 maps onto the whole product of copies of B under the untagged specialization. Fix a point a in Omega. For any b in B, take a lift in G^2 of the untagged vector equal to b at a and zero elsewhere. Such a lift has zero V-component everywhere if b is pure exterior; if b is pure dual then its V-component is exactly supported at a, and its exterior scalar is zero. At other points all such lifts are pure exterior with scalar zero.

First take lifts h_0 and h_j of 1 and v_j, respectively, in B at a. The product r_j=s(h_0*h_j) is **exactly zero in the full model at all other points**, because both factors there are pure exterior. At a it has V-part v_j; its U part belongs to U_{>=2}, with untagged exterior specialization zero. No choice of a scalar coordinate function as a coefficient in G is assumed.

To remove its residual formal U part, choose an exterior wedge w_T of grade n-1 (T fixed of size n-1) in B at a. Lift it to h in G^2, which has V-part zero at every point. Successively multiply h on the right by r_j for each j in T. At a, prior to each multiplication the untagged exterior grade is positive, so epsilon of the current left factor is zero. The product remains pure U and is exactly its C_j contraction at a. At other points it is zero after the first step, since r_j is supported only at a. The last product has untagged scalar ±1; normalize by that sign to obtain p_a, pure U, supported only at a, with epsilon(p_a)=1 there and with U part in U_{>=1+(n-1)}=U_{>=n}. The assumption n>=2 ensures at least one such multiplication. Hence for every j the product s(p_a*r_j) is exactly the **pure** localized V_j: its exterior part is zero because C_j U_{>=n}=0, and its dual part is v_j at a. Call it d_(a,j).

For any i,j, X_i*d_(a,j) minus s epsilon(u_i(a))d_(a,j) is the exactly localized formal C_j U_(i,empty). All coefficients used are fixed scalars in F. Iterating right multiplication by d_(a,k), subtracting the known scalar projection times s d_(a,k) at each step, produces the exactly localized signed formal U_(i,S) for every nonempty S. No untagged injectivity assumption is made: this follows from the literal formal contraction rule. These localized basis elements are all in G^2. Together with the d_(a,j), they span the whole contracted-basis-plus-dual module over functions on Omega. Distinct points and distinct basis indices give independent elements. The number per point is n(2^n-1)+n=N.

Consequently dim F_n^2>=dim G^2>=N|Omega|. The n original generators are linearly independent modulo F_n^2, as their uncontracted U_(i,empty) coefficients in the exact model are independent and every product has zero such coefficients. This proves the claimed lower bound. Conversely all products have only the N contracted/dual indices, with arbitrary functions on at most q^N points as coefficients; this is exactly A57's upper bound. The ratio tends uniformly to one by section 1.

## 5. Evidence and limits

[Exact standard-library diagnostic](../sims/generic_exterior_agent30.py) checks K via Gaussian closure of the pure-exterior generator-product defects under D_j. This is exact: K must contain the defects and be D_j-invariant; conversely their invariant span plus the generator span is closed under all products (pure U times pure U is zero), and belongs to H. It checks all exceptional-stratum conditions used above. Seed 3004071. Results for signs +,- respectively:
```
n=2 q=2: 186/256, 186/256 (exhaustive)
n=2 q=3: 5816/6561, 5784/6561 (exhaustive)
n=3 q=2: 1730/2000, 1731/2000
n=3 q=3: 1926/2000, 1928/2000
n=4 q=2: 952/1000, 932/1000
n=5 q=2: 290/300, 294/300
PASS all 24234 tuples and exceptional-stratum assertions.
```
This diagnostic concerns section 1 only. Sections 2–4 and the all-field count are analytic; no full Lean proof or independently verified novelty is claimed. The exact universal model is credited to A65; the upper dimension bound and previous fixed-field sharp order to A57; the degree bound of A17 is unchanged. The new theorem is stronger than the previous fixed-q multiplicative order estimate, not a resolution of literal finite-generator P9 or an additional original count. Independent nonauthor review requested, particularly of the operator-kernel separation and the two-step localization of pure duals.
