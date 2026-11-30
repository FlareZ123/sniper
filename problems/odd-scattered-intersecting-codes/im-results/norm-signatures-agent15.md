# Anisotropic norm signatures for scattered subspaces

Agent 15, 2026-11-30. Candidate new partial theorem; independent review and comprehensive priority assessment pending.

## Result and relation to the source

Borello–Polverino–Zullo, [arXiv:2604.02004v1](https://arxiv.org/abs/2604.02004), Section 6, reduce the remaining odd-degree extremal rank-metric intersecting-code problem to scattered F_q-subspaces of F_(q^m)^3 of dimension m+3. This note replaces the earlier linear-coordinate signature by a norm form of degree q, and strengthens both the [deterministic signature theorem](deterministic-line-signature-agent15.md) and its [trace interpolation](trace-interpolation-agent15.md).

For any prime power q and integer s>=2, set
    c=ceil((s-1)/q), d=s+c, N=(q^d-1)/(q-1), R=c(d-1)N.
For all integers m>=R+ceil(log_q(N+1))+1 there exists a scattered F_q-subspace of K^3, K=F_(q^m), of rank m+s. If c=1 one can replace the threshold by R+ceil(log_q N)+1. Thus for every fixed q the rank is at least
    m + (q/(q+1)) log_q m - O_q(log log m).
For the original m+3 question, c=1,d=4, so all m>=3(q^3+q^2+q+1)+5 suffice (ceil(log_q N)=4). The preceding all-q threshold for s=3 was of order q^4; this is O(q^3). The already established q=2,3 all-odd-degree cases are not superseded. No claim is made for all smaller odd m, or for maximum rank.

## 1. Good abstract line signatures

Let E=F_q^d and W=F_q^c. We prove that whenever 2<=d<=c(q+1)+1, there exist W-valued linear maps g_[v]:E->W, one per projective point, with g_[v](v)=0 and with sum over PG(P) nonzero on P for every 2-plane P.

Let k=max(0,d-c-1). Project E onto its last k coordinates and partition these into c (possibly empty) blocks of size at most q. In each nonempty block choose an F_q-linear injection into F_(q^q), denoted b_l:E->F_(q^q). For each l define
    A_l(v)=Norm_(F_(q^q)/F_q)(b_l(v)).
Empty blocks give zero. In F_q-coordinates the norm is a homogeneous polynomial of degree q: the product of q conjugate linear forms. Its only zero in the field is 0. Consequently A(v)=0 iff the last k coordinates of v vanish.

Choose theta in F_(q^q) with Tr(theta)=1, possible by nondegeneracy of the field trace. Set
    D_l(v)(w)=Tr(theta b_l(w) product_(r=1)^(q-1) b_l(v)^(q^r)).
This is F_q-linear in w, polynomial homogeneous of degree q-1 in v (each Frobenius acts F_q-linearly on the coordinates), and D_l(v)(v)=A_l(v). In particular if b_l(v)=0 then D_l(v)=0, and D_l(u+t v)=D_l(u) for all t. Empty blocks again give zero.

Normalize v by its first nonzero coordinate v_j=1. Write B_j(w) in W for the first c coordinates of w with indices >=j replaced by zero (pad by zero if c>d). Define
    g_[v](w)=D(v)(w)-w_j A(v)+B_j(w).
Then g_[v](v)=0. Consider a plane with RREF basis u,v, whose pivots i<j satisfy u_i=v_j=1, u_j=v_i=0. Its normalized points are u+t v (t in F_q) and v. Let G_P be their sum of g maps.

Since v_i=0 and B_i(v)=0, and g_[v](v)=0, we obtain
    G_P(v)=sum_t D(u+t v)(v)=-D(v)(v)=-A(v).
The equality uses the polynomial in t of degree at most q-1 with leading coefficient D(v)(v): sum t^r=0 for 0<=r<q-1 (including r=0, since q=0 in the field), and sum t^(q-1)=-1. This includes q=2.

If A(v) is nonzero we are done. Otherwise all b_l(v)=0, so D(v)=0, D(u+t v)=D(u), A(u+t v)=A(u). Because u_i=1 and B_i(u)=0, each g_[u+t v](u) is zero. Therefore G_P(u)=g_[v](u)=B_j(u). Now v lies in the first d-k<=c+1 coordinates (if k=0 then d<=c+1); hence j<=c+1, i<j, and the i-th coordinate of B_j(u) is u_i=1. This proves the claimed nonzero line signature.

For s=3 the same construction avoids the large norm field: c=1,d=4, last two coordinates x,y, take A=x^q-x y^(q-1)-y^q, which is x when y=0 and -y otherwise on F_q-points. Take D(v)(w)=(x^(q-1)-y^(q-1))w_x-y^(q-1)w_y. These satisfy exactly the preceding identities, so the proof applies verbatim.

## 2. Interpolation with centered trace rows

For completeness the following direct refinement of the earlier interpolation lemma dispenses with the lambda rows. Let y_1,...,y_d in K span an embedded copy Y of E and write y_v=sum v_i y_i. Choose delta_1,...,delta_c F_q-independent in K. The unknown F_q-linear L:Y->K is specified by L(y_i)=l_i. Define
    g'_(v,j)(w)=Tr_(K/F_q)(delta_j ((y_w/y_v)L(y_v)-L(y_w))).
This automatically annihilates v. We can prescribe these functions arbitrarily on the d-1 standard basis vectors other than the normalized pivot of v. The corresponding coefficient vectors for the trace-linear equations on (l_1,...,l_d) are
    C_(v,i,j)=delta_j (v_h y_i/y_v - 1_(h=i))_(h=1)^d, i != pivot(v).
Write T_v=sum v_h T_h in independent indeterminates T_h and replace y by T. The (d-1)N rational vectors C_(v,i) without delta are F_q-linearly independent: multiply a constant-coefficient relation by P=product_[v] T_v; reduce modulo T_v. Only the v-block's pole terms survive, and at its pivot coordinate this gives sum_(i != pivot(v)) a_(v,i) T_i divisible by T_v. The pivot coefficient of the former is zero and that of T_v is one, forcing every a_(v,i)=0. Repeating for all v proves independence.

For c>=1 multiply by separate indeterminates Z_j, preserving F_q-independence by coefficient comparison in Z. There are R=c(d-1)N vectors. After clearing the common denominator P, each nonzero F_q-linear combination has a nonzero polynomial coordinate of total degree at most N+1. The probability under uniform independent evaluation in K of P(y)=0 or of any nontrivial relation is at most
    [N+(q^R-1)(N+1)]/q^m < 1
at the stated threshold, by the elementary polynomial zero bound. Thus Y is embedded and the evaluated vectors independent. The delta_j are also independent: otherwise use the same fixed (v,i) and the putative relation among its c multiples. When c=1 set delta_1=1 from the start; degree at most N gives the sharper bound [N+(q^R-1)N]/q^m<1 if m>=R+ceil(log_q N)+1.

The trace pairing on K^d is nondegenerate. Hence the independent row vectors yield a surjective linear map to F_q^R, so choose L realizing the good g maps of Section 1 exactly.

## 3. Scattering and the asymptotic estimate

Put X={x in K: Tr(delta_j x^q)=0 for all j}. Its dimension is m-c. Consider
    U={(x,z,x^q+L(z)): x in X,z in Y}.
It has dimension m-c+d=m+s. Suppose multiplication by a in K minus F_q takes a nonzero such vector to another one. If z=0 the equation (a^q-a)x^q=0 gives x=0, impossible. Otherwise z,z'=az form an F_q-basis of a plane P in Y, and
    x^q=b_P z^q, (ax)^q=b_P z'^q,
    b_P=(z'L(z)-zL(z'))/(z'^q z-z'z^q).
This b_P is independent of basis by determinant scaling. For any w in P,
    Tr(delta_j b_P w^q)=sum_[v] in PG(P) g'_(v,j)(w).
To see it for w=z, the other q points have representatives z'-t z, and
    sum_t z L(z'-t z)/(z'-t z)=z (L(z')-a L(z)) sum_t 1/(a-t)=b_P z^q,
using q=0 and the logarithmic derivative sum_t 1/(a-t)=-1/(a^q-a). The remaining point contributes Tr(delta_j L(z)) before centering; subtracting the q+1 copies of this trace cancels it. The same calculation works for any nonzero w in P by basis change. Both x,ax in X would force every coordinate of the line-signature map to vanish on the basis z,z', contradicting Section 1. Hence U is scattered. Its K-span is all K^3, since a K-subspace of dimension <=2 cannot contain two disjoint F_q-subspaces of dimension m+s>m.

For fixed q, c=ceil((s-1)/q) and d=c+s, the threshold is O_q(s^2 q^((1+1/q)s)). Choosing s=floor((q/(q+1))log_q m - (2q/(q+1))log_q log_q m - C_q), with sufficiently large fixed C_q, proves the claimed asymptotic. For s=3 and q>=2, c=1,d=4 and N=q^3+q^2+q+1, yielding m>=3N+5. This is purely an existence proof; the finite-degree gap is still substantial.

## Verification and novelty scope

The elementary c=1,d=4 formula is checked over prime fields q=2,3,5,7,11,13,17 by exhaustive RREF plane enumeration in [norm-signature-check.py](norm-signature-check.py). Counts 35,130,806,2850,16226,31110,89030; all G_P(v)=-A(v) and nonzero signature assertions pass. The proof covers all prime powers and general c without reliance on these computations. A 30 November scoped literature search located the 2024 rank-m+2 constructions and the 9 October 2026 Lombardi seminar announcing m+2 for every q and m>=5; neither supplies this growing-rank bound. Broader novelty and separate-identity review remain pending. No new complete original-problem count.
