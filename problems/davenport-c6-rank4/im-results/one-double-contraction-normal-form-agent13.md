# Uniform contraction normal form in the one-double common-line stratum

Agent 13, 2026-12-15. Author-level new component theorem for Issue #5262 and the odd-prime continuation. No complete-original count change.

## Statement

Let F be a field of characteristic different from 2. Let V have dimension four, T a symmetric trilinear form with injective contraction, and suppose the normalized G1–G4 system of the preceding one-double notes holds. In the full-union rank-three/rank-three case, write the three rows after the established parallel-difference theorem as

    A=(a,a,b,b), B=(u+v,u-v,w,w), C=(s+lambda v,s-lambda v,t,t),

where v is nonzero and lambda is nonzero. Assume A+B=A+C=V. Put H_v=T(v,-,-), beta=T(v,b,b), delta=T(v,v,v).

Then H_v has rank one or two and annihilates a,w,t. Moreover:

1. w,t,v are independent. If delta=0, H_v has rank one, beta!=0, and T(v,v,-)=0.
2. If beta!=0, (w,t,b,v) is a basis and H_v has diagonal matrix diag(0,0,beta,delta) in this basis.
3. If beta=0, delta!=0 and H_v is a pure rank-one contraction: with U=ker(T(v,v,-)), V=U direct sum Fv and T=T_U+delta z^3 in cubic notation.

If additionally char(F)!=3 and the full centered odd moment interpolation Q(x)=T(x,x,x)+L(x) holds, then

    (1-lambda^2) delta=0,
    L(v)=-3 beta-4 delta.

In the basis in (2), let x lie in U=span(w,t,b), let x_b be its b-coordinate, and write an arbitrary vector as x+zv. Then

    Q(x+zv)=Q(x)+3 beta (x_b^2-1) z + delta (z^3-4z).

In the pure case (3) the same equation holds with beta=0 and x in U. Thus the dependence on the common difference coordinate is exactly a two-parameter universal polynomial, not an arbitrary degree-three lift polynomial.

The proof below excludes an entire contraction type over every odd characteristic and reduces the other types to explicit signed norms. It does not assert that every actual fiber of a hypothetical atom is parallel to v; that separate rank-free puncture obligation is unchanged.

## 1. Immediate contraction identities

Write P=T(a,b,-), K=T(w,t,-), L_B=T(u,w,-), L_C=T(s,t,-). Equations (1)–(6) of [the uniform rank-three relation note](one-double-analytic-relations-agent13.md), with the second differences zero and the first differences parallel, imply

    H_v(w)=H_v(t)=0,
    H_v(a,u)=H_v(a,s)=H_v(a,v)=H_v(b,v)=0,
    H_v(a,b)=0, H_v(a,a)=H_v(t,t)=0,
    H_v(u,u)-delta=H_v(b,b)=H_v(s,s)-lambda^2 delta.

Here H_v(a,a)=0 follows by taking a difference of the two singleton signs in group zero of B in the d=1 G4 equation whose A pair is a,a and C pair t,t. Since A+B spans V, the displayed zero values imply H_v(a)=0.

The mean cross identities give K(a)=1,K(b)=0; P(a)=P(b)=1 and P(v)=K(v)=0. Further,

    T(b,w,t)=0, T(b,w,w)+T(b,t,t)=1,
    T(b,b,w)=1-K(t), T(b,b,t)=1-K(w).

No w or t is a multiple of v, since K(a)=1. If t=cw+dv then c!=0, and T(b,w,t)=0 forces T(b,w,w)=0. Since H_v(w)=0 and H_v(b,v)=0, it also forces T(b,t,t)=0, contradicting their sum. Thus W=span(w,t) has dimension two and v is outside W. The injective contraction assumption excludes H_v=0, and its kernel contains W, so the rank is one or two.

## 2. A scalar obstruction on a two-dimensional repeated-mean plane

We give a reusable intermediate argument. Suppose a and b0 form a basis of W, with b-b0 in Fv. Assume the mean relations and the G4 identities below involving W and u,s hold with b0 substituted for b, and that the images of u,s in V/Fv are exterior to W. Since H_v kills W, the restrictions H_z|W are well-defined linear functions of the image of z in V/Fv.

Write

    w=i a+j b0, t=m a+n b0.

The identities in section 1 give

    T(b0,w,a)=i+j, T(b0,t,a)=m+n,
    T(b0,w,b0)=1-m, T(b0,t,b0)=1-i.

For example K(t)=m and K(w)=i because K(a)=1,K(b0)=0. Applying T(b0,w,-) and T(b0,t,-) to t and w, and using the sum of their diagonal values, gives the same three scalar equations as in [the parallel-difference proof](one-double-parallel-differences-agent13.md):

    im+(1-i)j+i n=0,
    im+m j+(1-m)n=0,
    i^2+m^2+j+n+(i-m)(j-n)=1.

Their difference is (1-i-m)(j-n)=0. If j=n, substitution gives j=n=-im and (i-m)^2=1. Otherwise i+m=1, j+n=0, and j=im/(2i-1). The latter denominator cannot vanish: the undivided equation is (2i-1)j=im, and i=m=1/2 would give im!=0. Exchanging B and C as needed, there are two families:

    I:  m=i-1, j=n=-i(i-1);
    II: m=1-i, j=i(1-i)/(2i-1), n=-j.

Since w,t are a basis of W, their determinant is nonzero; in either family i,m,j,n are nonzero.

The d=1 G4 equations with singleton mean u and A pair a,a, C pair t,t, and symmetrically for s, give

    H_u(a,a)=1-n, H_s(a,a)=1-j.

Indeed H_u(t,t)=n follows from H_u(a,t)=0 and H_u(b0,t)=1. Likewise H_s(w,w)=j. The cross mean constraints give H_s(a,w)=0,H_s(b0,w)=1. Consequently the three entries (aa,ab0,b0b0) of H_u|W and H_s|W are

    U0=1-n, U1=-m U0/n, U2=(1-m U1)/n;
    S0=1-j, S1=-i S0/j, S2=(1-i S1)/j.

Cross-direction G4 gives

    P(u)+L_C(w)=1, P(s)+L_B(t)=1.

Thus the following two expressions vanish:

    E_U=U1+S0 im+S1(in+jm)+S2 jn-1,
    E_S=S1+U0 im+U1(in+jm)+U2 jn-1.

Direct substitution of the two scalar families gives the rational identities

    family I:
      E_U=-(i-1)(i^2-i+1)/i,
      E_S=-(i-2)(i^2-i+1)/(i-1);
    family II:
      E_U=-(i-1)(i^2-3i+1)/(i(2i-1)),
      E_S=i(i^2+i-1)/((i-1)(2i-1)).

These identities can also be checked by multiplying through their displayed nonzero denominators. In family II the equations i^2-3i+1=i^2+i-1=0 force 4i-2=0, contradicting 2i-1!=0.

In family I, E_U=0 forces i^2-i+1=0. It follows that im=-1 and j=n=1, so H_u|W=H_s|W=(0,0,1). Moreover, using T(a,w,t)=1 and the two G1 values T(a,a,b0)=T(a,b0,b0)=1 gives

    T(a,a,a)=2i-1.

The restrictions H_a|W, H_b0|W, H_u|W have coordinate vectors

    (2i-1,1,1), (1,1,T(b0,b0,b0)), (0,0,1).

Their determinant is 2(i-1)!=0. Hence the map z mod Fv -> H_z|W is injective on the three-dimensional quotient, and s-u lies in Fv.

In both applications below this last conclusion implies

    T(a,u,u)=T(a,u,s)=1, T(b0,u,u)=T(b,u,s)=0.

Then G1 B gives 1=T(w,u,u)=i, contradicting i-1!=0. This finishes the scalar obstruction.

## 3. Exclude rank-two isotropic difference, establish the diagonal cases

Suppose first rank(H_v)=2, delta=0. Its radical is exactly W and a lies in W. In the nondegenerate binary form induced on V/W, the nonzero image of v is isotropic. Its orthogonal space is its own line. Since H_v(b,v)=0, b lies in W+Fv; write b=b0+k v. Therefore beta=0 and the norm equations give H_v(u,u)=H_v(s,s)=0. Full A+B and A+C imply u,s are outside W+Fv. A nondegenerate isotropic binary symmetric form in odd characteristic has exactly two isotropic lines (write its matrix in an isotropic basis), so both images lie on the other line. In particular H_v(u,s)=0 and s lies in W+Fu. On U'=span(W,u), H_v is identically zero.

Since P and K kill v and their values on a,b are independent, a,b0 form a basis of W. All identities used in section 2 are valid with b replaced by b0: those containing a,w,t are unchanged because these vectors are killed by H_v, and T(b,u,s) is unchanged because H_v(u,s)=0. The restrictions on W, including T(b,b,w/t), are also unchanged. The scalar obstruction gives s-u in Fv. Since both u and s lie in U', which does not contain v, s=u, and H_v(u,u)=0 ensures T(b0,u,u)=T(b,u,s)=0. This is the final contradiction of section 2. Thus rank two cannot occur when delta=0.

If delta=0 and rank(H_v)=1, write H_v=c ell tensor ell with c!=0. If beta=0 then ell(b)=0, and the norm equations imply ell(u)=ell(s)=0. With a,w,t,v already in the radical, this contradicts full A+B. Thus beta!=0; W+Fv is the three-dimensional radical, b is outside it, and T(v,v,-)=0.

If rank(H_v)=2 and delta!=0, a lies in W. If b belonged to W+Fv, H_v(b,v)=0 would force b in W. The section 2 argument applies with b0=b: the images of u,s are exterior to W by the full-union hypotheses, and all used identities are literal. Its conclusion s-u in Fv now gives T(a,u,s)=T(a,u,u) and T(b,u,s)=T(b,u,u), since a and b lie in the radical. Contradiction. Hence b is outside W+Fv. The matrix in the basis (w,t,b,v) has diagonal (0,0,beta,delta) because H_v(b,v)=0; rank two forces beta!=0.

Finally if rank(H_v)=1 and delta!=0, H_v(v,b)=0 implies H_v(b)=0, so beta=0. Let U=ker H_v=ker T(v,v,-); V=U direct sum Fv. All tensor entries with one argument v and another argument in U vanish, so T is exactly a direct pure-cubic split. This proves all asserted top-form alternatives.

## 4. Centered moment normal form

For completeness the characteristic at least five moment normalization uses the same singleton character calculation as [the initial bridge](alternative-initial-bridge-agent13.md). The coefficient of the weight-one character at an individual label y is

    f(y)=L(y)/2 + (3/8) sum_h T(y,y_h,y_h) - T(y,y,y)/4.

The two labels u+v,u-v have equal nonzero prescribed singleton coefficients, and likewise s+lambda v,s-lambda v. Subtract their f-values, divide by the nonzero signed difference factor, and get

    L(v)+(3/4) sum_h H_v(y_h,y_h)-(3/2) H_v(u,u)-delta/2=0,
    L(v)+(3/4) sum_h H_v(y_h,y_h)-(3/2) H_v(s,s)-lambda^2 delta/2=0.

Subtract and use H_v(u,u)=beta+delta and H_v(s,s)=beta+lambda^2 delta. The result is 4(1-lambda^2)delta=0. Hence lambda^2=1 when delta!=0. Also the sum of all twelve H_v(y_h,y_h) equals 6 beta+4(1+lambda^2)delta, by the repeated-row structure. Substitution gives L(v)=-3 beta-4 delta (with no assumption on lambda in the delta=0 case).

The claimed equation for Q follows from expanding its cubic, using T(v,v,x)=0 and T(v,x,x)=beta x_b^2 on the indicated complementary hyperplane. This also establishes the two exact signed norm equations

    beta(u_b^2-1)+delta(u_v^2-1)=0,
    beta(s_b^2-1)+delta(s_v^2-lambda^2)=0

when beta!=0.

Two useful consequences:

* **Isotropic rank one.** T(v,v,-)=0. Replacing the two nonconstant pairs by their means gives the six-label all-double tuple (a,a,b,b,u,u,w,w,s,s,t,t), which satisfies the same full centered moment interpolation with the same T,L. For degree-three characters this is exactly G1–G4 with the second-difference terms zero (the first-difference terms average away). For singleton characters the sum of pair contractions in f is unchanged, and the average of f(u+v),f(u-v) is f(u), because T(v,v,-)=0; the same holds at s. These exhaust all possibly nonzero odd characters of the degree-three expansion. This is an interpolation statement about mean labels, not a claim that the mean labels are actual positions.

* **Nonisotropic pure rank one.** In U direct sum Fv, a,b,w,t lie in U and the norm equations imply u_v^2=1,s_v^2=lambda^2=1. One label in each nonconstant pair has residual coordinate zero, the other +/-2. Every centered singleton-mask residual is therefore 0 or +/-2, where the residual polynomial delta(z^3-4z) vanishes. The projected six means satisfy the full ternary all-double centered moments with Q restricted to U, even though the original T has injective contraction rank four.

The uniform top-form reduction and the moment normal form are independent of all finite-field scans. They replace the isotropic rank-two test and isolate exactly the two residual terms still needing analysis for an odd-prime actual-position obstruction.
