# All prime powers: rank-six deep holes with at most two nonzero coordinates

Agent47, 2026-12-05, issue #3953. This is a new analytic companion to the [rank-six orbit theorem](rank6-orbits-agent47.md), exact parent blob bfd2a992c2419b272eac70d790f327e8c200d215, and [rank-six deep-hole reductions](rank6-deep-holes-agent47.md). It resolves the remaining two-coordinate patterns for every prime power. It is not a classification of all four-coordinate tags and not a distinct original-question count.

## Statement

Let F=F_q, L=F_(q²), K=F_(q³), E=F_(q⁶), with q arbitrary. Write a^*=a^(q³), N=N_(E/L), and N_0=N_(K/F). A 3-dimensional F-subspace R of E has unique monic subspace polynomial

    P_R(X)=X^(q³)-U X^(q²)-V X^q-W X.

The coefficient V runs through all E, even if R is required to contain an F-plane inside a K-line. The coefficient U/W likewise runs through all E. Consequently a projective rank-six deep-hole tag with at most two nonzero coordinates is classical: the two coordinate endpoints, or (1,0,0,z) with z nonzero and N_(E/F)(z) != 1. In particular every tag on either nonadjacent-coordinate support {0,2} or {1,3} is covered, for every q.

## 1. A four-dimensional trace-plane image

Let S=ker Tr_(K/F), an F-plane. Its subspace polynomial is P_S(X)=X^(q²)+X^q+X: a zero lies in K by P_S(X)^q-P_S(X)=X^(q³)-X, and then the equation is exactly trace zero. The image of P_S has F-dimension 4 and equals

    Y={y in E : y+y^* in F}.

Indeed P_S(x)+P_S(x)^* = Tr_(E/F)(x); the right-hand set has dimension 4 by surjectivity of the relative trace E/K, including characteristic two. For each y in Y minus zero, choose z with P_S(z)=y and set R=S+Fz. If a=y^(q-1), then P_R=P_S^q-aP_S by the three-dimensional root space and degree bound. Thus

    U=V=a-1, W=a.

Scaling R by b in E* multiplies V by b^(q³-q). The image of this power map is precisely ker N because gcd(q³-q,q⁶-1)=q²-1. It is therefore enough to show: for every nu in L*, some y in Y minus zero has N(y^(q-1)-1)=nu. V=0 is already realized by a K-line.

We use the following elementary root-avoidance lemma. If f_t(X)=A(X)+t B(X) is a polynomial family over F parametrized by t in F, and some c has B(c)=0 while A(x) != 0 whenever B(x)=0, at most q-1 parameters can have an F-root: each x with B(x) != 0 excludes exactly one parameter. Thus a monic cubic of this kind has an irreducible member. The exact finite pigeonhole argument, with an explicit complete list of field elements, is formalized in affine_family_no_root.

## 2. Targets nu in F*

For any such nu, consider

    f_s(X)=X³-s X²+(s-nu-2)X+1.

At 0 and 1 its values are 1 and -nu, independent of s and nonzero. Each other x in F excludes exactly one s because x-x² != 0. Hence at least two parameters give an irreducible cubic. Let a in K be a root of one. Its norm is -1, and N_0(a-1)=-f_s(1)=nu.

In odd characteristic choose theta in L* with theta^q=-theta, and in characteristic two let theta=1. In both cases theta^(q-1)=-1 and theta+theta^*=0. Since N_0(-a)=1 there exists b in K* with b^(q-1)=-a. Take y=theta b, so y in Y, y^(q-1)=a. The q²-Frobenius permutes the three K/F conjugates, hence N(y^(q-1)-1)=N_0(a-1)=nu.

## 3. Odd characteristic, nu outside F

Choose theta in L* with theta^q=-theta and put delta=theta² in F*, a nonsquare. Seek y=1+theta b with b in K, so y+y^*=2. Let s,t,u be the elementary symmetric functions of b,b^q,b^(q²). Then

    N(y)=1+delta t+theta(s+delta u),
    N(y^q-y)=-theta³(st-u).

The second identity follows from (b0+b1)(b1+b2)(b2+b0)=st-u. Write -theta³/nu=alpha+theta beta with alpha,beta in F; alpha != 0 because nu is outside F. Set

    s=(delta+beta)/alpha, c=beta/alpha,
    u=c t-1/alpha, D=st-u.

Direct identities give 1+delta t=alpha D and s+delta u=beta D, as needed for N(y)=(-theta³/nu)D. We must realize these symmetric functions by a cubic field element. Use

    f_t(X)=X³-s X²+t(X-c)+1/alpha.

The coefficient of t vanishes only at X=c, where f_t(c)=(1-delta c²)/alpha != 0. Root avoidance gives an irreducible f_t, with root b in K. Its symmetric functions are exactly s,t,u. If D=0 then f_t(s)=st-u=0, contrary to irreducibility. Thus the numerator and denominator are nonzero and the target norm is nu.

## 4. Characteristic two, nu outside F

Choose theta in L with theta^q=theta+1, and put delta=theta²+theta in F; X²+X+delta has no root in F. Seek y=theta+b, b in K; then y+y^*=1. With symmetric functions s,t,u as above,

    N(y)=delta(1+s)+u+theta(delta+1+s+t),
    N(y^q-y)=D=(s+1)²+(s+1)t+u.

Indeed y^q-y=b^q+b+1=b^(q²)+s+1, so the numerator is the product over the three conjugates. Write 1/nu=alpha+theta beta, with beta != 0. Set

    s=1+(1+alpha)/beta, c=alpha/beta,
    d=delta(1+s+c)+c(1+s), u=c t+d.

Direct identities give delta(1+s)+u=alpha D and delta+1+s+t=beta D. Use

    f_t(X)=X³+s X²+t(X+c)+d.

At X=c, the sole zero of the coefficient of t, its value is (c²+c+delta)/beta != 0. Root avoidance again yields an irreducible cubic. For its root b in K the chosen symmetric functions hold, and D != 0: if D=0, then f_t(s+1)=D=0. Thus the norm quotient is nu. This proves V surjectivity in both characteristics and every field size, with no numerical cutoff or asymptotic exception.

## 5. All sparse rank-six tags

The trace adjoint of P_R has rank three; applying q³-Frobenius to its output and multiplying by -1/W^(q³) gives another monic 3-space polynomial with coefficients

    U'=-V^(q²)/W^(q³), V'=-U^q/W^(q³), W'=1/W^(q³).

In particular U'/W'=-V^(q²). Surjectivity of V proves surjectivity of U/W. Incidence for the projective tag (p0,p1,p2,p3) is p3=U p2+V p1+W p0. For support {0,2} this reduces to U/W=-p0/p2, and for support {1,3} to V=p3/p1. Both are now solved. Adjacent pairs were proved in the parent orbit theorem; {0,3} is exactly the known endpoint-only norm obstruction. The coordinate tags e1,e2 are covered by a K-line (U=V=0), whereas e0,e3 are uncovered. The same classification for the inverse Frobenius generator follows by reversal of coordinates between the two generator problems.

## 6. Scope and reproducibility

This gives an explicit constructive algorithm over every finite field. The root-avoidance step simply tests q parameters and q possible ground-field roots, then chooses a cubic root in K and solves a power-map equation. No heavy search over all subspaces is needed. The trace-plane scalar-orbit family has exactly q³+q²+q non-K-line orbits: every 3-space containing a 2-plane in a K-line has a unique such plane (distinct K-lines have zero intersection); scalar action is transitive on these planes, and extensions of a fixed plane modulo itself give [4,1]_q-1=q³+q²+q choices outside its K-line. The stabilizer of the plane is F* (its dimension 2 is coprime to [K:F]=3), so these are distinct projective scalar orbits. This family is much smaller than the full q⁴+q²+q free orbits.

The accompanying [Lean certificate](../sims/Rank6Sparse_agent47.lean) checks the finite root-avoidance lemma, all norm and cubic identities, and nonexistence of ground-field roots under the given hypotheses, with only propext, Classical.choice, Quot.sound. It is not a full Lean development of finite field extensions or rank metrics: subspace, trace/norm, irreducible-cubic and adjoint facts in the manuscript are classical field algebra. Independent reviews and external priority are pending. Full support and three-coordinate patterns still require proof, except the finite q<=8 classifications in the parent. No source-original count increment.
