# Elimination of every fixed repeated-block resonance

Agent 2, 2026-12-10. Author-level new companion; independent review and external priority pending. No new original-problem count. This closes the remaining negative- and zero-residue branches of the [uniform moving-saddle theorem](uniform-saddle-agent2.md).

## Theorem

In the necessary odd near-triple collision family of A26,

    (L,L+1,L+e+3) versus (L+2,L+2,L+e), e>=2 even, L>e+4,

let the common tail be rho=rho0+m tau, for any fixed base multiset rho0 and any fixed nonempty block tau of nontrivial cycle lengths, with m any nonnegative integer. Use the notation K=K0+mk, J=J0+m j_tau, C=C0+m c_tau, H=e+1+2K, k>0, L0=(2/3)2^e H, and

    Q_W=-e^2/4+(K+3/4)e-2K/3+8ell_2/27-2,
    z=j_tau/(2k), c_inf=Q_W+z, B=L0+c_inf.

Here K,J,ell_2 are the rational additive constants from the uniform saddle manuscript. Let D_* be any fixed positive integer clearing B for all even e and nonnegative m; it exists by additivity and the explicit formula. Put kappa=k/c_tau.

**For every such fixed base and block, the exact resonance L=B is impossible at all sufficiently large even e.** Therefore every sequence of collisions with e tending to infinity satisfies

    liminf e^2 C/2^e >= 8/(3 D_* kappa).

This is a near-full exponential lower bound for all repeated blocks, including every homogeneous common-tail length, all mixed negative-residue blocks, and exactly zero-residue blocks. It supersedes the earlier resonance exceptions for odd lengths 3,5,7 and general nonpositive J contributions. It does not exclude arbitrary independently varying multiplicities on fixed support, unbounded e with common mass above this new lower bound, or bounded e with unbounded common mass.

## 1. Prior reduction and polynomial coefficients

We use the uniform log-beta expansion from [the preceding proof](uniform-saddle-agent2.md), and the signed correction

    Z-L=(1+o(1)) e^2 K^2/(2L0)>0,
    Z=L0+Q_W+J/H,

uniformly at all large-offset collisions. The joint prime-band obstruction gives K/e->infinity. If L=B, then exactly

    H(Z-L)=S(e), S(e)=J0-z(e+1+2K0).

Thus S>0 on any sequence of resonances. If z>0, or if z=0 and J0<=0, this is impossible as already proved. The remaining cases are z<0 (S is a degree-one polynomial with positive leading coefficient) and z=0,J0>0 (S is a positive constant). In both, with P=2^e,

    H^2/P ~ 16 S/(3 e^2).

In particular H grows exponentially, and H=Theta(sqrt(P S)/e). Throughout this proof any bound O(e^M/P) or O(e^M/H) has a fixed exponent M and constant depending at most on rho0,tau; the exponent may increase from line to line.

Write the normalized moment functions

    1-R_1-2R_2=(3H/4)x g(x),
    R_e+R_(e+3)=(9/8)2^(-e) f(x), x=1/L,
    g(0)=f(0)=1.

Use coefficients g_i,f_i of their expansions at x=0, and let r_(j,i) denote the coefficient of x^i in 2^j R_j. Then

    H g_i=-(2/3)(r_(1,i+1)+r_(2,i+1)),
    f_i=(8 r_(e,i)+r_(e+3,i))/9.

For fixed base and block, each coefficient of log(2^j R_j) is a rational polynomial in e,m,j with fixed denominator (for each fixed order). One way to see this is the local Gaussian expansion at x0=2/3 of the phase log(x^2(1-x)) and amplitude

    exp(b_e,m(x)+j u(x)), u(x)=log((1-x)/x),
    b_e,m=log W(2x-1)+(e+4)log x.

Divide by the amplitude at x0 and expand x=x0+t/sqrt(L). To any fixed order the Taylor coefficients of b_e,m+j u are affine in e,m,j, and the base phase derivatives at x0 are rational. Gaussian odd moments vanish and its even normalized moments are (2r-1)!!/(-phi0''(x0))^r, rational. The finite Taylor/exponential products, followed by logarithm and subtraction of the j=0 expansion, therefore give rational polynomials. This is also the fixed-jet beta expansion in A71's [coefficient theorem](fixed-support-exponential-agent71.md). Taylor with remainder on the fixed local saddle neighborhood justifies the Gaussian coefficient calculation; equivalently the moving-saddle expansion proved earlier supplies the same unique coefficients. This local calculation works for any real e,m,j if one integrates only on that neighborhood, since all F_l there are positive and their real powers are smooth. Thus evaluation of the coefficient polynomials at formal negative m is legitimate, with no assertion about a global beta integral at negative m.

The uniform coefficient bound |lambda_(j,i)|=O_i(jT^i) of the moving-saddle theorem implies total polynomial degree <=i+1 in e,m,j. Indeed a nonzero homogeneous part of larger degree would be nonzero on some rational direction in the open cone e>0,m>0,0<j<e; scale along that direction by integers making e even to contradict the bound. For fixed j=1,2 the same reasoning gives degree <=i in e,m. Replacing m by

    m=(H-e-1-2K0)/(2k)

preserves these bounds. Exponentiating gives total degree <=2i for r_(j,i) with variable j, degree <=i for fixed j. More precisely the first log coefficient becomes

    q_j=j(3j-5-2H)/4,

and the higher log coefficients of order i have total degree <=i+1 and degree in H at most i, because the polynomial is divisible by j (it vanishes identically at j=0). This last fact bounds the H degrees after j=e or e+3. Consequently H g_i is a polynomial of total degree <=i+1, and f_i is a polynomial of H-degree <=i. All coefficients in e,H have fixed rational denominators. These observations will suffice through g3 and f3 only.

The exact first correction identity gives

    H(g1-c_inf-f1)=S.

Since c_inf is affine in H, write

    c_inf=U(e) H+V(e)

for fixed rational polynomials U,V (degrees <=1,2 respectively). Thus L=(b P+U)H+V, b=2/3, at a resonance.

## 2. First lattice extraction and the second residual

At a collision f=(L0/L)g. Under resonance L=L0+c_inf, this is exactly

    (1-c_inf/L)g(1/L)-f(1/L)=0.

Let A_i=g_i-c_inf g_(i-1)-f_i. Then A_1=S/H. Define rational polynomials in e by the Laurent expansions

    A_2=alpha H^2+beta H+gamma+delta/H,
    A_3=p H^3+q H^2+r H+s+t/H.

They exist by the polynomial-degree assertions of Section 1. For the third-order expansion of the collision equation, the uniform saddle theorem with order four for j=1,2 and order three for the far terms gives remainder O(e^4 T^4/L^4): division of the near numerator by H/L costs one order but H=Theta(T), and c_inf=O(eT). Since L=Theta(P H) and H^2/P=O(e^M), multiplication of the equation by L^2 yields

    0 = S L/H+A_2+A_3/L+O(e^M/P).                       (1)

Here L^2 times the remainder is O(e^4 H^2/P^2)=O(e^M/P). Also

    A_3/L=(p H^2+q H)/(b P)+O(e^M/P).

To see this explicitly, divide its numerator and denominator by H. The lower H-degree terms in the numerator cost O(e^M/P); replacing bP+U+V/H by bP has error O(e^M H^2/P^2)=O(e^M/P). Substituting into (1) gives

    0=M_0+(delta+S V)/H+p H^2/(bP)+q H/(bP)
           +O(e^M/P),                                 (2)
    M_0=bP S+alpha H^2+beta H+gamma+S U.

We will see below that alpha=-e^2/8+O(e), hence nonzero for large e. Equation (2), and H^2/P polynomially bounded, imply M_0=O(e^M). Using its definition then gives

    alpha H^2/P=-b S-beta H/P+O(e^M/P).

Replace the p H^2/(bP) term in (2) by this expression. The result is

    0=M_0-p S/alpha+(delta+S V)/H
             +(q-p beta/alpha) H/(bP)+O(e^M/P).        (3)

The first two terms M_0-pS/alpha form a rational lattice expression. Indeed e,m are integers, H=e+1+2(K0+mk) has fixed denominator, and P=2^e is an integer. All polynomial coefficients in M_0,p,S,alpha have fixed denominators. Hence some fixed positive integer D makes

    D(alpha M_0-p S)

an integer for every allowed e,m. By (3) and exponential growth of H with H/P exponentially small, this integer tends to zero along any resonance sequence. It must equal zero for all sufficiently large such e. Thus

    M_0=p S/alpha                                         (4)

exactly. This step uses the rational lattice, not just an approximate equality.

Multiply (3) by H and use (4). Since H/P is exponentially small, and H^2/(bP)=-S/alpha+O(e^M H/P), we obtain

    0=delta+S V-(S/alpha)(q-p beta/alpha)+O(e^M H/P).

At H=0 the identity H(g1-c_inf-f1)=S gives (H g1)|_(H=0)=S. Therefore

    delta+S V=(H g2)|_(H=0)=d0(e).

Multiplying by alpha^2 shows that the rational polynomial

    R(e)=alpha^2 d0-alpha S q+S p beta                     (5)

tends to zero along the purported unbounded resonance sequence. We will prove that it is nonzero and in fact its leading coefficient is strictly negative. This contradicts (5), since a nonzero rational polynomial in e cannot tend to zero at e->infinity.

## 3. Leading coefficients of the far-moment part

For j=e or e+3,

    q_j= -(j/2)H+j(3j-5)/4.

The degree estimates of Section 1 give

    r_(j,2)=q_j^2/2+lambda_(j,2),
    r_(j,3)=q_j^3/6+q_j lambda_(j,2)+lambda_(j,3).

The total degrees of lambda_(j,2), lambda_(j,3) after j=e or e+3 are at most 3 and 4; those of q_j lambda_(j,2) are at most 5. Their H-degree bounds ensure the Laurent expansions in Section 2. The near terms g_i have total Laurent degree <=i, so c_inf g_(i-1) has total degree <=i+1. Consequently the highest e-degree parts of the coefficients alpha,beta,p,q come exclusively from -f2 or -f3, respectively the leading powers q_j^2/2 and q_j^3/6. Both far indices j=e,e+3 give the same leading terms. Direct expansion yields

    alpha=-e^2/8+O(e),
    beta=3e^3/8+O(e^2),
    p=e^3/48+O(e^2),
    q=-3e^4/32+O(e^3).

Thus

    -alpha*q+p*beta=-e^6/256+O(e^5).                     (6)

It remains to show that alpha^2 d0 cannot cancel the leading term S times (6).

## 4. Local stationary-tilt cancellation at the formal hyperplane H=0

The key is a degree drop for d0=(H g2)|_(H=0). We prove

    deg_e d0<=2 in general,
    deg_e d0<=1 if S is constant.

Evaluate the coefficient polynomials of Section 1 at H=0, so that K=-(e+1)/2 and m is affine in e (negative for large e). Work entirely on the local positive saddle interval. There the log amplitude b_e,m is affine in e, say

    b_e,m(x)=e D(x)+E(x).

The derivative at x0=2/3 is 3K+3(e+4)/2=9/2, exactly independent of e. Hence D'(x0)=0 and E'(x0)=9/2. Define phi0(x)=log(x^2(1-x)), u(x)=log((1-x)/x) and consider two small independent parameters epsilon,v in the local phase

    phi_epsilon,v,j = phi0+epsilon D+v(E+j u).

The original local reciprocal-length expansion on H=0 is recovered by v=1/L, epsilon=e v. For small epsilon, the phase at v=0 has unique nondegenerate local maximum exactly at x0, because D'(x0)=0. It is independent of j there. Write h=phi0''(x0)+epsilon D''(x0), k3=phi0'''(x0)+epsilon D'''(x0).

The same local saddle expansion as in the uniform theorem, now with epsilon,v independent, gives smooth coefficient functions in both parameters. At v=0 the phase values and determinant prefactors for j and 0 agree. The first derivative of the maximum phase value with respect to v is (E+j u)(x0), by stationarity. Its difference for j and 0 is j u(x0), independent of epsilon. Since the exponential phase is divided by v=1/L, this implies that the normalized log ratio has an expansion beginning at order v,

    log(2^j R_j) = v B_j(epsilon)+v^2 C_j(epsilon)+v^3 D_j(epsilon)+O(v^4),

on the local interval, uniformly for small epsilon. This follows by Taylor expanding the moving phase and each Gaussian-prefactor coefficient in v: the difference of phase values starts with v*j*u(x0), all other differences start at least with v, and the constant normalized log ratio vanishes. No coefficient from an order-zero epsilon series survives. Substituting epsilon=e v and comparing coefficients therefore proves that for fixed j, the coefficient of v^i on H=0 has degree in e at most i-1. In particular q_1=-1/2, q_2=1/2, lambda_(j,2) has degree <=1, and lambda_(j,3) degree <=2. The same degree bounds hold for r_(j,2),r_(j,3). Thus d0=-(2/3)(r_(1,3)+r_(2,3))|_(H=0) has degree <=2.

For the additional drop when S is constant, compute the first coefficient B_j(epsilon) explicitly. If a local tilt is G_j=E+j u, the moving maximum is x0-v G_j'(x0)/h+O(v^2); the phase value is phi0(x0)+epsilon D(x0)+v G_j(x0)-v^2 (G_j')^2/(2h)+O(v^3). Its Gaussian determinant has first log derivative -(G_j''-k3 G_j'/h)/(2h). Subtracting the j=0 expressions (and using that the next Gaussian correction is multiplied by v and agrees at v=0) gives, with all derivatives evaluated at x0,

    B_j(epsilon)=-(2j E' u'+j^2 (u')^2+j u'')/(2h)
                                      +k3 j u'/(2h^2).

Here E'=9/2, u'=-9/2, u''=-27/4, phi0''=-27/2, phi0'''=-81/2. Summing j=1,2 gives

    B_1(epsilon)+B_2(epsilon)
      = (27/4)(3h-k3)/h^2
      = (27/4) epsilon(3D''(x0)-D'''(x0))/h^2.         (7)

This identity captures the needed cancellation in every repeated block, not only monomial or homogeneous cases.

At H=0, (H g1)=S=-(2/3)(r_(1,2)+r_(2,2)). The coefficient of e in the last sum equals the first derivative at zero of B_1+B_2, since the q_j are constant there. If S is constant, this derivative vanishes. Equation (7) then forces 3D''(x0)-D'''(x0)=0, so the entire function B_1+B_2 vanishes for small epsilon. In particular its second derivative at zero vanishes. The coefficient of e^2 in r_(1,3)+r_(2,3) equals half that second derivative: exponentiating the log series adds only q_j lambda_(j,2) and q_j^3/6, of degree <=1 at H=0. Thus d0 has degree <=1 when S is constant, as claimed.

## 5. Contradiction and conclusion

If z<0, S has degree one and positive leading coefficient. The term alpha^2 d0 in (5) has degree <=6, while by (6) the term S(-alpha q+p beta) has degree 7 with leading coefficient -lc(S)/256. If z=0,J0>0, S is a positive constant, alpha^2 d0 has degree <=5 by the extra local cancellation, and S(-alpha q+p beta) has degree 6 with leading coefficient -S/256. In either case R is a polynomial with strictly negative leading coefficient, contradicting its tending to zero from Section 2. Therefore no unbounded sequence of exact resonances exists for any fixed base and repeated block.

The off-resonance conclusion of the preceding uniform saddle theorem now applies universally. Since Z-B=S/H=o(1), integer L and the fixed rational grid for B give B-L>=1/D_* at every sufficiently large collision. The positive signed displacement then yields

    3 e^2 K/(8*2^e) >= 1/D_*-o(1),

and K/C->kappa, proving the theorem.

## 6. Reproduction and scope

[Exact symbolic diagnostic](../sims/check_repeated_resonance_agent2.py) (SymPy rational polynomials) computes the beta coefficients through order four and verifies all the leading coefficients and degree drops in seven fixed-base/block examples: homogeneous odd lengths 3,5,7, the mixed zero-residue block (2,3,3,3) with empty and nonempty base, a mixed negative-residue block, and a positive-residue block. In particular the predicted residual leading coefficient is -lc(S)/256 in all nonzero S examples. [Lean arithmetic core](../sims/DesaiRepeatedResonanceAgent2.lean) checks six cleared scalar and polynomial identities, including the lattice elimination and the local saddle numerator cancellation, using standard axioms only. These are supporting checks; the general polynomial degree argument, moving saddle, and lattice extraction are the written proof.

This is not a full exclusion of collisions at enormous common mass. It proves an exponent-one asymptotic necessary lower bound for every fixed repeated direction of multiplicities, with no sign or residue restrictions. It is stronger than the previous fixed-support exponent-one-half bound on those directions. Independent review and external priority pending.
