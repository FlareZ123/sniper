# Ternary square-plus-four: elementary-by-elementary exclusion at the critical order

Agent 41, 2026-12-14. Author-level companion theorem; independent review pending. This closes the arbitrary nonsplit elementary-by-elementary case, not the unrestricted Wang conjecture.

## Statement

Let H be a finite 3-group admitting an elementary abelian normal subgroup A with elementary abelian quotient B. Write X=3^d and #Hom(C_3^d,H)=X P_H(X), c(H)=P_H(0), for H nontrivial. For every integer k>=2, if |H|<=3^(2k+4), then c(H) cannot have 3-adic valuation k^2+4. Equivalently, for d>k^2+4, H cannot attain homomorphism-count valuation d+k^2+4.

This is stronger than the split-only exclusion. It does not assert that every finite 3-group admits such an elementary-by-elementary presentation. Dependencies are the exact projection/Betti formula in [Agent 109](elementary-betti-agent109.md), blob fe9ab55a1f57d9deb4fbf96087baafd85ad8a05f, and the class-at-most-three square-plus-four exclusion in [Agent 5](class-three-shear-reduction-agent5.md), blob 4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7.

## 1. Algebra and complement count

Assume c(H) nonzero. We may assume A nonzero (an elementary abelian H itself is class one). The central fixed space A^B has dimension one, with line Z. The dual module is a cyclic local algebra R=F_3[B]/I, maximal ideal m. Put h=dim(m/m^2), v=dim(m^2); the surjection lambda:B -> m/m^2 sends u to u-1 modulo m^2. Let D=ker(lambda), e=dim D. The log order of H is 2h+1+v+e. We use the ordinary dual action convention (transposing the action; group inversion interchanges this with the contragredient convention and does not change the local algebra invariants).

Let S_h=F_3[x_1,...,x_h]/(x_i^3) be the minimal presentation of R with kernel I_0, augmentation ideal n. Set mu=dim I_0/nI_0 and j_0=binom(h,2)+v+mu=h^2+delta. Agent 109 proves 0<=delta<=M(v), where for v=binom(s+1,2)+r, 0<=r<=s, M(v)=binom(s+2,3)+binom(r+1,2). The projection formula is
     
    c(H)=(-1)^h 3^j_0 sum_U c(K_U),

where U runs over the complements of D in B for which the restricted extension splits, a splitting section is fixed, and K_U is its centralizer intersected with the inverse image of D. The choice of splitting does not change this summand. In particular at least one splitting exists.

Each K_U contains Z, has elementary quotient by Z of dimension <=e, and class <=2. Its elements of order dividing 3 form a subgroup of exponent 3, since p=3 is odd and its commutator subgroup has exponent dividing 3. Its c-value equals that of this subgroup. If nonzero, its center has rank one, hence the subgroup is C_3 or exponent-3 extraspecial of order 3^(2a+1). The symplectic Mobius computation (also used in the cited class-three proof) gives c=(-1)^a 3^(a^2), with 2a<=e. Thus if j=v_3(c(H)), the at most 3^(he) complements give

    j <= h^2+delta+he+floor(e/2)^2 <= (h+e/2)^2+delta.      (1)

Also j>=j_0>=h^2. Suppose j=k^2+4. Then h<=k, since (k+1)^2>k^2+4 for k>=2. The order constraint is

    v+e <= 2(k-h)+3.                                         (2)

## 2. Small ternary algebra bounds

The initial-ideal argument in Agent 109 bounds mu by the number of minimal missing monomials of a standard monomial downset in [0,2]^h; use an order preserving the truncated polynomial presentation. The downset includes 1 and every variable, with v further monomials. Denote the number of standard monomials in degree t by H_t, and the number of degree-t monomials all of whose immediate divisors are standard by A_t. In degree two there are binom(h+1,2)-H_2 minimal missing monomials. In higher degrees their number is A_t-H_t. Cancellation of the H_t terms yields delta <= sum_{t>=3} A_t. (For a monomial ideal itself the count is exact.)

If v=1 there is one standard quadratic, which supports no cubic: a cube is forbidden, a mixed repeated-index cubic requires a square and its connecting edge, and a squarefree cubic requires three edges. Thus delta=0. If v=2 there must be two standard quadratics and no higher standard, with at most one supported cubic; delta<=1.

For v=3 there are either three standard quadratics or two standard quadratics and one standard cubic. In the first case, three quadratic monomials support at most two cubics. Indeed, with zero squares there is at most one triangle; with one square and two edges at most two incidences; with two squares and one edge at most two incidences; with three squares no cubic. With two quadratics there is at most one cubic, and a single standard cubic cannot support a quartic: every degree-four monomial of the truncated grid has at least two distinct immediate divisors. Consequently delta<=2. These bounds are independent of h.

In addition, v<=2 implies m^3=0. For v=1 this follows by nilpotence. If v=2 and m^3 nonzero, both m^2/m^3 and m^3 have dimension one and m^4=0. Write beta:V x V -> F_3 for the nonzero product to degree two, V=m/m^2, and gamma:V -> F_3 for multiplication from degree two to degree three. Since m^3=m*m^2, gamma is nonzero. Associativity gives gamma(w) beta(u,v)=gamma(v) beta(u,w), so beta is a nonzero scalar multiple of gamma tensor gamma (choose w with gamma(w) nonzero, then use symmetry). This gives a nonzero cube of a degree-one element, impossible since every augmentation element in S_h cubes to zero. This proves m^3=0.

## 3. Elimination of v>=3

For v>=4 let w=v-3>=1. Then h>=2 (a one-variable quotient of S_1 has dimension at most three). By (2), h+e/2<=k-w/2 and k>=h+w/2>=2+w/2. For every v>=4,

    M(v)<(v+1)^2/4.

Indeed M(4)=5<25/4, and with v=binom(s+1,2)+r, s>=2, 0<=r<=s, the increment M(v+1)-M(v)=r+1 is at most (2v+3)/4 because 2r+1<=s(s+1). The right hand side is the increment of (v+1)^2/4. Induction proves the bound. Therefore

    j <= (k-w/2)^2+M(v)
      < (k-w/2)^2+2w+w^2/4+4
      <= k^2+4,

the last inequality following from k>=2+w/2. For v=3, (2) gives h+e/2<=k and Section 2 gives delta<=2. Again (1) excludes the required offset.

## 4. Quadratic layer: the redundant-direction map

For v=0 the commutator subgroup lies in A, [A,H] is contained in Z, and H has class at most three. For v=1,2, use m^3=0, V=m/m^2, W=m^2, and A_low=ann(m^2) inside A=R^*. Then A/A_low=W^*, A_low/Z=V^*, and the multiplication beta:Sym^2 V -> W is surjective. A_low is normal, [A,H]<=A_low, [A_low,H]<=Z; D acts trivially on A/Z since its augmentation differences lie in m^2.

Choose a split complement U_0 to D, identify it with V via lambda, and choose a section which is a subgroup. Its inverse image N=A semidirect U_0 is normal in H. Write elements as (a,u) and let rho(u) denote the action on A. Conjugation by a lift of d in D acts on N as

    F_d(a,u)=(rho(d)a+alpha_d(u),u),

where alpha_d is a 1-cocycle on U_0. Project alpha_d to A/A_low, giving a linear f_d:V -> W^*. The assignment d -> f_d is linear: composition of conjugations adds the top-layer cocycles because D acts trivially there, and changing a lift by an element of A adds only a coboundary in A_low.

Let N_u=rho(u)-1. The equality of commuting products in the cocycle gives N_u alpha_d(v)=N_v alpha_d(u). Modulo Z this says that

    T_d(u,v,w)=f_d(u)(beta(v,w))

is symmetric in all three arguments. Also F_d(0,u) has order dividing three, hence (1+rho(u)+rho(u)^2)alpha_d(u)=N_u^2 alpha_d(u)=0. This means T_d(u,u,u)=0 for every u. The multiplication of the leading differences is beta, so the same equations hold for any linear basis of V.

Because m^3=0, the minimal presentation is homogeneous: its kernel consists of the degree-two kernel of beta and all monomials of degree >=3. Minimal generators above degree two occur only in degree three. Hence delta is exactly the dimension of the degree-three quotient of S_h by the ideal generated by ker(beta) in degree two. A symmetric trilinear form whose contractions factor through W and which vanishes on all pure cubes is precisely an element of the dual of this quotient. (Use the symmetric algebra as a space of products, not a division by 3!.) The map f -> T is injective by surjectivity of beta. Consequently the space of possible f has dimension <=delta; in the v=1 case it is zero, in the v=2 case it has dimension at most one.

Every nonzero such f has rank at least two: if f(u)=ell(u)phi had rank one, symmetry of ell(u) Q(v,w), Q=phi composed with beta, would force Q=c ell tensor ell with c nonzero. This gives T(u,u,u) nonzero at some u, a contradiction.

We also have [d,d'] in A_low for any two lifts of D. Indeed F_d and F_d' on N/Z are translations of the A/Z coordinate by their respective cocycles, as rho(d) and rho(d') act trivially on A/Z. They commute there. Their commutator is conjugation by [d,d'] (up to the convention for commutators), an element of A. Thus (rho(u)-1)[d,d'] lies in Z for every u. If phi is its class in W^*, this says phi(beta(u,w))=0 for all u,w, forcing phi=0. It follows that H/A_low is a class-two central extension of B with top commutator pairing zero on U_0 x U_0 and D x D, and mixed pairing given, up to sign, by f_d(u).

If every f_d vanishes then H'<=A_low and H has class at most three. This deals with v=1, and also the vanishing case v=2.

## 5. The nonzero v=2 case

Here delta<=1, so a nonzero map d -> f_d takes the form f_d=tau(d)f for a nonzero linear functional tau on D and a fixed f of rank >=2. In particular e>=1. Every complement to D is a graph of a linear map L:V -> D. If it splits, the top commutator pairing on this graph must vanish:

    tau(L(u)) f(v) - tau(L(v)) f(u)=0 for every u,v.

If tau composed with L were nonzero, this equation would force f to have rank at most one. Hence all splitting graphs map into ker(tau); there are at most 3^(h(e-1)) such graphs.

For any splitting graph and any lift of a vector d in the image of K_U in D, centralization requires f_d(u)=0 for all u, since the top D x D pairing is zero. Thus K_U/Z has dimension <=e-1. The argument of Section 1 now yields the strengthened bound

    j <= h^2+1+h(e-1)+floor((e-1)/2)^2
      <= (h+(e-1)/2)^2+1.

This inequality holds for the entire nonzero mixed-layer case v=2 without an order assumption. Here (2) implies 2h+e-1<=2k, so j<=k^2+1.

The remaining cases have class <=3 and are excluded by the cited Agent 5 class-three theorem. Together Sections 1–5 prove the claimed elementary-by-elementary exclusion.

## Status and next steps

The new point is a uniform elimination of a redundant quotient direction both in the number of splitting complements and in the centralizer dimension. It handles arbitrary extension classes, not just split modules or a finite enumeration. The unrestricted critical order remains open for targets not admitting an elementary-by-elementary presentation. This is a companion result, not a new original conjecture solution. The proof uses the cited author-level dependency statements; independent mathematical review and formal verification remain to be done.
