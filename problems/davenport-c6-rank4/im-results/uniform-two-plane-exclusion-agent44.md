# Field-uniform exclusion of two non-double physical plane rows

Agent 44, 2026-12-10, #4309. Author proof; independent review pending. This removes every zero-double physical profile with two rows of rank two in dimension at most four, uniformly in the characteristic. The proof uses a tiny kernel-checked Boolean support table, not a census of field-valued amplitudes or ambient embeddings. No exact Davenport value is counted.

## 1. Statement and notation

Let K be a field of characteristic different from 2 and 3, V a K-vector space of dimension at most four, and T a symmetric trilinear form. Impose G1--G4 as in [uniform triple repeat](uniform-triple-repeat-agent44.md). Suppose A and B have physical span at most two and are not double rows (two distinct values each repeated twice). Then no such configuration exists, regardless of the rank or repetition pattern of C.

Consequently any zero-double family-B compression at every prime p>=5 must have at least **two** physical rows of rank at least three. In particular A79's abstract rank-(2,2,3) survivors need no ambient embedding or pair-domain scan, and the same applies to the (2,2,4) profile. This is stronger than the earlier [three-plane rigidity](uniform-three-planes-agent44.md) for zero-double tuples. It does not exclude rank-(2,3,3) or rank-(3,3,3), and it does not change the conditional p=5 original proof's independent review requirements.

Write Xhat_i=(1/4) sum_k chi_i(k) X_k, with chi_i(k)=(-1)^(i dot k) on H=F_2^2, indices 0,1,2,3 added by XOR. G2 and G3 give the Walsh identities (W) in the preceding three-plane proof: F(i,j,k)=T(Ahat_i,Bhat_j,Chat_k) satisfies F000=1/2, vanishes on i+j+k=0 except 000, and has simultaneous-shift orbit sums 1 for equal indices and 0 otherwise.

There is an active nonzero index, relabelled 1, with F111!=0. The mode-0,mode-1 pairs in both A and B are independent by the mixed zero equations and F000,F111!=0. Work in these separate local frames. Put

    Ahat_0=(1,0), Ahat_1=(0,1), Ahat_2=(a,b), Ahat_3=(c,d);
    Bhat_0=(1,0), Bhat_1=(0,1), Bhat_2=(e,f), Bhat_3=(g,h).

The letters a,b,c,d,e,f,g,h in sections 1--3 denote scalar coordinates, not physical vectors. Neither row has both extra modes zero, or it would be double. Let M_i be the 2-by-2 matrix of 2T(-,-,Chat_i) in these local frames, and list its entries row-major as x_(4i),...,x_(4i+3). Then (W) is precisely the following 32 equations, where F'(i,j,k)=Ahat_i^t M_k Bhat_j:

    F'(i,j,i+j)=delta_(i=j=0);
    sum_i F'(i,i+j,i+k)=2 delta_(j=k=0).

In particular x0=1, x3=x5=x6=0, x7=t!=0.

G1 also implies every physical label is nonzero and no two distinct physical labels within one row are proportional: evaluate the two labels with the other two positions, obtaining 1 in both cases.

## 2. Necessarily an absent extra mode

The homogeneous systems on M2 and M3 obtained from the first line of (W) each have determinant, up to sign,

    D=a*d*f*g-b*c*e*h.

For instance the equations on M2 are e*x8+f*x9=0, g*x10+h*x11=0, a*x8+b*x10=0, c*x9+d*x11=0. For M3 exchange B2,B3 in these and exchange the roles of the rows of the two left-contraction conditions. The determinant formula or direct elimination gives M2=M3=0 when D!=0. The orbit equations then give M0=diag(1,0), M1=diag(0,1), followed by d=-a, h=-e, g=-f, c=-b. The four zero-sum equations with both A and B extra yield a*e=b*f=b*e=a*f=0. Therefore one row has both extra modes zero, contrary to the hypothesis. Thus D=0.

If all eight scalar coordinates are nonzero, write A2=a(1,r), A3=c(1,s), B2=e(1,q*r), B3=g(1,q*s) using D=0. Both A2^t M0 B2 and A3^t M0 B3 vanish. With M0=[[1,x1],[x2,0]], these read 1+r(q*x1+x2)=1+s(q*x1+x2)=0, forcing r=s. The two A extra vectors are proportional and so are the two B extra vectors. The first-line equations of (W) now make M2 and M3 annihilate the B extra line on the right, and the A extra line on the left. The orbit sums with (j,k)=(1,0),(1,1) force x1=x2=0, contradicting A2^t M0 B2=0. Hence at least one of the eight coordinates is zero, and because D=0 both of its monomials vanish individually.

The remaining support-only implication is certified by [TwoPlaneSupport44.lean](../sims/TwoPlaneSupport44.lean). The four extra vectors cannot all be nonzero. Here is the full finite bridge: encode a vector's two-coordinate support by a two-bit integer 0..3, and a row's two extra supports by the two base-4 digits of an integer 0..15. If both vectors are nonzero the row is one of 5,6,7,9,10,11,13,14,15. The matrix masks are in {1,3,5,7} for M0, {8,9} for M1, and 0..15 for each other slice. For each of the 16 first-line equations and 16 orbit equations, count the number of nonzero monomials on the left, plus one if the prescribed right side is nonzero. A count of exactly one is impossible over a field of odd characteristic. The code defines these counts directly by the two-coordinate products and XOR shifts, filters the 81 ordered row-support pairs by both determinant monomials vanishing, then checks that no compatible four matrix masks remain. All nine row cases and the combined statement reduce in the Lean kernel by decide. This is a necessary support test; no assumption that a support solution would be realizable is used.

Exchange A,B and simultaneously exchange indices 2,3 if necessary. We may assume Ahat_2=0, so a=b=0 and (c,d)!=0.

## 3. Complete projected Walsh classification

We give the scalar elimination so the classification is independent of the prime. From (W) with a=b=0, the following consequences follow by combining orbit equations with the zero-sum equations on M2,M3:

    (1-c^2)*x4=0, (1-c^2)*x1=0,
    d*c+(d^2-1)*x2=0, (1-d^2)*t=1.

For explicit reproduction the paired equations giving the four conclusions are

    x4+c*(g*x8+h*x9)=0, c*x4+g*x8+h*x9=0;
    x1+c*(e*x12+f*x13)=0, c*x1+e*x12+f*x13=0;
    x2+d*(e*x10+f*x11)=0, c+d*x2+e*x10+f*x11=0;
    t+d*(g*x14+h*x15)=1, d*t+g*x14+h*x15=0.

The last identity gives d^2!=1. If c=+/-1, a physical A pair with fixed chi3=-1/c has first coordinate zero and second coordinates +1+d*chi3 and -1+d*chi3, distinct and nonzero. G1 prohibits such proportional labels. Hence c^2!=1 and x1=x4=0. The zero-sum equation A3^t M1 B2=0 yields d*f*t=0; the (j,k)=(3,0) orbit gives g+f*t=0. If d!=0 then f=g=0. If d=0 then c!=0, and A3^t M0 B3=0 gives g=0, hence f=0.

Thus Bhat_2=(e,0), Bhat_3=(0,h). At least one of e,h is nonzero. The remaining equations we need are

    d*t+h*x15=0, c*x13+d*x15+e+h*t=0,
    d*h*t+x15+x8=0, c*e+d*e*x2+x10+x13=0,
    x11+x12=0, x14+x9=0,
    e*x8=h*x13=e*x14=h*x11=0,
    c*x12+d*x14=c*x9+d*x11=0,
    x2+d*e*x10=0, c+d*x2+e*x10=0.

If d!=0 then h!=0. We get x13=x11=x12=x14=x9=0. If e!=0, then x8=0, so x15=-d*h*t and h^2=1. The second displayed equation, with (1-d^2)t=1, gives e=-h. But the B labels at chi2=h then have first coordinate 0 and second coordinates +/-2, an impossible opposite pair. Hence e=0. The last two equations give x2=c=0. The (j,k)=(3,1) orbit gives x10=0. Finally d^2=h^2, k=h/d=+/-1, x15=-k*t, x8=k. This is **Type II**:

    Ahat_2=Bhat_2=0, Ahat_3=alpha*Ahat_1, Bhat_3=beta*Bhat_1,
    beta=k*alpha, alpha!=0, alpha^2!=1, t=1/(1-alpha^2);
    M0=diag(1,0), M1=diag(0,t), M2=k*M0, M3=-k*M1.

If d=0 then c!=0, t=1, x2=0, e*x10=-c so e!=0. The displayed equations give x8=x14=x9=x12=x11=x15=0. If h!=0, then x13=0, e=-h and x10=-c*e, so e^2=1; this is the same forbidden opposite B pair. Hence h=0. We get x10=-c/e, x13=-e/c, and c*e-c/e-e/c=0. This is **Type I**:

    Ahat_2=Bhat_3=0, Ahat_3=c*Ahat_0, Bhat_2=e*Bhat_0,
    c*e!=0, (c^2-1)*(e^2-1)=1;
    M0=diag(1,0), M1=diag(0,1),
    M2=[[0,0],[-c/e,0]], M3=[[0,-e/c],[0,0]].

These two cases exhaust the projected Walsh equations for two non-double plane rows, subject to G1's nonproportionality restriction. Type I requires C span at least four; Type II gives cross-contraction rank two. Both will be excluded using symmetry and G4, not a finite field scan.

## 4. Fourier form of G4

For nonzero low-index direction j, write P_X(j,s) as in G4, and set Q_X(j)=(P_X(j,0)+P_X(j,1))/2 and R_X(j)=(P_X(j,0)-P_X(j,1))/2. They are covectors on V. Let ell be the nonzero Walsh index perpendicular to j (ell=2,1,3 for j=1,2,3 respectively). Adding and subtracting G4, then Fourier transforming the singleton index, gives for distinct X,Y,Z

    Q_X(j)(Yhat_i)+chi_i(j)*Q_Z(j)(Yhat_i)=delta_(i=0);
    R_X(j)(Yhat_i)=chi_i(j)*R_Z(j)(Yhat_(i+ell)).       (R)

We now write the physical Walsh bases as a=Ahat_0, u=Ahat_1, b=Bhat_0, w=Bhat_1 (so a,b are vectors from now on). The notation aa, au, etc. in covector formulas means T(a,a,-), T(a,u,-), etc.

## 5. Exclude Type I

The physical A labels are (1+c*chi3)a+chi1*u. Here c!=0 and c^2!=1. The four triples in G1 show

    T(a,a,a)=1/(2*(1-c^2)), T(a,a,u)=T(u,u,u)=0,
    T(a,u,u)=-1/2.

Indeed put x_+=1+c, x_-=1-c. Two labels have first coordinate x_+ and opposite second coordinates, the other two similarly x_-. Subtracting the triple values with either pair fixed gives T(u,u,u)=x_+^2 T(a,a,u)=x_-^2 T(a,a,u), hence both zero. The remaining two equations are x_-(x_+^2 T(a,a,a)-T(a,u,u))=1 and x_+(x_-^2 T(a,a,a)-T(a,u,u))=1; solving gives the claimed values.

The pair-coset differences, by direct substitution of physical labels, are

    R_A(1)=-2*c*au, R_A(2)=2*au, R_A(3)=2*c*aa;
    R_B(1)=2*e*bb,  R_B(2)=2*bw, R_B(3)=-2*e*bw.

For a singleton row with Walsh modes Yhat_0=y, Yhat_1=z, Yhat_m=0, Yhat_n=k0*y, where {m,n}={2,3} and k0!=0, (R) forces both covectors there to annihilate y,z whenever ell=m or ell=1. For ell=m the shift pairs 0 with m and 1 with n, first forcing both covectors to vanish on y and then on z. For ell=1 the pairs m,n and 0,1 give the same conclusion.

Apply this to singleton A, ell=2,1, and singleton B, ell=3,1. Thus

    T(b,b,A)=T(b,w,A)=0;
    T(a,a,B)=T(a,u,B)=0,

where A,B here denote their entire planes. By symmetry E=T(a,b,-) vanishes on W=span(a,u,b,w), yet E(Chat_0)=1/2. Hence dim W<=3 and the two planes intersect nontrivially. On A the covectors aa,au are independent by the G1 values above, but they both annihilate B. This contradicts a nonzero intersection. Type I is impossible.

## 6. Exclude Type II

Now A_i=a+chi1(i)*(1+alpha*chi2(i))*u and B_i=b+chi1(i)*(1+beta*chi2(i))*w, beta=k*alpha, k=+/-1. The four second-coordinate values of A are distinct (alpha!=0, alpha^2!=1), sum to zero, and have constant first coordinate 1. For each omitted value z, the G1 triple expression is a cubic polynomial in z: its coefficients, in descending degrees, are -T(u,u,u), T(a,u,u), -T(a,a,u)-e2*T(u,u,u), T(a,a,a)+e2*T(a,u,u), where e2 is the sum of all pair products of the four second coordinates. This follows by elementary symmetric expansion (the total third elementary symmetric sum is zero). The polynomial is identically 1 because it has four distinct evaluation points. Thus T|A is the pure cube with aaa=1 and every entry containing u zero. Likewise T|B is the pure cube with bbb=1.

For either row X with physical basis (v,z) and extra amplitude gamma, direct pair expansion gives

    Q_X(1)=vv-(1+gamma^2)*zz, R_X(1)=-2*gamma*zz;
    Q_X(2)=vv+(1-gamma^2)*zz, R_X(2)=2*vz;
    Q_X(3)=vv+(gamma^2-1)*zz, R_X(3)=2*gamma*vz.

Here v,z are arbitrary placeholders for a,u or b,w. Use (R) with singleton A and j=1. Since Ahat_2=0, R_B(1)(a)=0. The i=1,3 equations give R_B(1)(u)=-alpha*R_C(1)(u), alpha*R_B(1)(u)=-R_C(1)(u). As alpha^2!=1, R_B(1)(u)=0. With j=2 and i=3, R_B(2)(alpha*u)=0. Swapping A,B gives the analogous statements. Combining these with the pure-cube restrictions proves that the three covectors uu,ww,uw all annihilate W=span(a,u,b,w). But lambda=uw is nonzero since lambda(Chat_1)=t/2 by M1. Hence dim W<=3.

If dim W=2, the two pure-cube restrictions on the same plane have identical radicals, so w is proportional to u. The cross matrices give T(a,w,C)=T(u,b,C)=0 and T(u,w,Chat_1)!=0. Consequently b is proportional to a: write b=s*a+r*u in the common plane and use T(u,b,Chat_1)=T(u,a,Chat_1)=0, T(u,u,Chat_1)!=0. Since lambda(Chat_2)=0 and w is proportional to u, uu and ww vanish there. The Q equations for singleton C, i=2 and j=1,2, give aa(Chat_2)+bb(Chat_2)=aa(Chat_2)-bb(Chat_2)=0. Thus T(a,b,Chat_2)=0, contradicting M2. So W has dimension exactly three and V dimension four.

Write uu=rho*lambda, ww=sigma*lambda since all three covectors annihilate W. The R equation for singleton C, j=1, i=1, is alpha*rho*lambda(Chat_1)=-beta*sigma*lambda(Chat_3). From M3=-k*M1, beta=k*alpha, it gives rho=sigma.

In the following equations a covector is represented by its four evaluations on Chat_0,...,Chat_3. Put E=ab, P=aa, Q=bb, U=au, V'=bw. The cross matrices give

    E=(1/2,0,k/2,0), lambda=(0,t/2,0,-k*t/2),
    T(a,w,C)=T(u,b,C)=0.

The Q equations of section 4 with singleton C give

    P=(s,-rho/2,0,-k*rho/2), Q=(1-s,-rho/2,0,-k*rho/2)

for some s. Explicitly at i=0 the sum P0+Q0=1; at i=2 the sum and difference vanish; at i=1 the j=1 equation gives equality, j=2 gives the sum -2(1-alpha^2)rho*lambda(Chat_1)=-rho; at i=3 use j=1,3 similarly. The R equations with j=2,3 give U_i=chi_i(2)V'_(i+1)=k*chi_i(3)V'_(i+3). Hence

    V'=(v0,v1,-k*v0,k*v1), U=(v1,v0,-k*v1,k*v0).

In particular U,V' lie in the two-dimensional subspace spanned by (1,0,-k,0),(0,1,0,k), complementary to span(E,lambda).

Take a nonzero linear relation x*a+y*u+z*b+q*w=0 (there is one since dim W=3). Contract it with u and w, and evaluate on the C Walsh modes. We get

    x*U+(rho*y+q)*lambda=0,
    z*V'+(y+rho*q)*lambda=0.

The complementary subspaces give x*U=z*V'=0 and rho*y+q=y+rho*q=0. If U!=0 then V'!=0, so x=z=0, and w is proportional to u. But V'=T(b,w,C)=0 by the cross off-diagonal zero T(b,u,C)=0, contradiction. Thus U=V'=0. Contract the relation with a and b instead, obtaining x*P+z*E=0 and x*E+z*Q=0. Their index-2 entries force x=z=0. The relation then gives rho^2=1 and w=rho*u. In particular a,b,u form a basis of W.

The covectors T(a,u,-),T(b,u,-) annihilate span(C) since U=V'=0 and w=rho*u. On W their only possibly nonzero values are T(a,u,b)=T(b,u,a)=m. The C span has dimension at least three, since its evaluation vectors E,lambda,P+Q are independent (look at index 2 then index 0). If m!=0 the two covectors are independent by evaluating on a,b, which is impossible for covectors annihilating a three-space in dimension four. Thus m=0. Both covectors vanish on W and C, whose sum is V because lambda(Chat_1)!=0. Therefore

    T(a,u,-)=T(b,u,-)=0 globally.

Use G4 with singleton A and the other pair rows B,C. For every j, Q_B(j) restricted to A is the constant evaluation T(b,b,a) on the four labels, since ww annihilates W and T(b,b,u)=0. Hence Q_C(j) likewise has constant evaluation on the A labels and Q_C(j)(u)=0. All R_B(j) vanish on A (ww annihilates W, bw vanishes globally); the R identity implies R_C(j)(u)=0. It follows for every pair of distinct C positions that

    T(C_i,C_j,u)=0.

Consider the two physical C labels with chi2(i)=k. On them E(C_i)=1, lambda(C_i)=0, P(C_i)=s-rho*chi1(i), Q(C_i)=1-s-rho*chi1(i). Thus they are in W. Each other C label has lambda(C_j)=t*chi1(j)!=0 and E(C_j)=0, P(C_j)=s, Q(C_j)=1-s. Write either of the first two labels as x*a+y*b+z*u in W. Pairing it with an outside C label under T(u,-,-) gives z*rho*lambda(C_j)=0, so z=0. The two first labels lie in H0=span(a,b), and they are independent because E equals 1 on both while P differs by 2*rho!=0. They span H0.

On H0, and then on W since all three covectors annihilate u, we now have P-Q=(2*s-1)*E. But the sum of the other two C labels lies in W (their lambda values are opposite), has E=0, and has P-Q=2(2*s-1). Hence s=1/2. Thus P=Q on H0. As T(a,a,a)=T(b,b,b)=1, symmetry then implies T(a,a,b)=T(a,b,b)=1 and therefore P=E on H0. This contradicts the differing P values at the first two C labels with equal E. Type II is impossible. QED.

## 7. Certificate and status

[TwoPlaneSupport44.lean](../sims/TwoPlaneSupport44.lean) kernel-checks the small finite support table via ordinary decide (only propext). [TwoPlaneScalars44.lean](../sims/TwoPlaneScalars44.lean) checks five arbitrary-field scalar implications including the homogeneous-slice determinant elimination and the two residual amplitude conditions, with only propext, Classical.choice and Quot.sound. Both run with Lean 4.36.0-rc2; no sorry, native_decide or field-valued enumeration. The tensor, support-to-field, and Fourier arguments above remain ordinary mathematical proof, not an end-to-end formalization.

Exploratory field-valued projection counts (not required in the proof) were six unordered compatible normalized A/B pairs at p=5 and sixteen at p=7, all with unique M. The six and twelve respectively of Type II have alpha,beta nonzero, beta=+/-alpha and alpha^2!=1; the extra four at p=7 are Type I with squared amplitudes 2. This was the route to the uniform elimination.

This author-level theorem requires independent review. It replaces the ambient search for zero-double two-plane profiles, not the remaining one-plane or three higher-rank profiles or the p=5 pair-realizability proof. No novelty or original-problem count change is asserted.
