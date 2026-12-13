# Uniform mixed row-product obstruction: all off pairs independent

Agent 18, issue #4309, 2026-12-13. **New conditional theorem in every characteristic >=5.** Under the simultaneous robust-plane, full unsigned span, rank-four, actual-singleton and pairing-independence hypotheses of [A41](robust-plane-uniform-agent41.md), the last rank-one stable-swap branch (mixed row products and three independent off pairs) is impossible. Together with [nonsingular contraction](robust-outlier-nonsingular-agent18.md), [positive-sign closure](robust-positive-sign-closed-agent18.md), [at least two dependent](robust-mixed-dependent-agent18.md), and [one dependent](robust-mixed-one-dependent-agent18.md), this **uniformly closes the conditional robust planar line-plus-outlier branch for all primes p>=5**. No field enumeration, no claim of the original C10^4 value or discharged all-transversal gates.

## 1. Notation and exact five-sign equations

Use (I)–(III) of the nonsingular contraction proof, the effective-support coordinates and centered zero slices in the mixed-dependent proof, and (1)–(3) of the one-dependent proof. Normalize t_A=+1,t_B=t_C=-1; all e_R=+1, f_A=+1,f_B=f_C=-1. Thus the sole distinguished nonzero word on x=1 is all-plus, in the missing-A v=+ slice. All missing-B, missing-C and missing-A v=- slices are exact zeros. Here v denotes the common full-row parity; to avoid conflict with vectors we denote this parity by kappa_0 below.

For the centered cubic on x=1, R(w)=C(w,w,w)+3 B(w,w)+linear+constant, define Q_R=B+C(u_R,-,-). In a cross-row slice missing row X, the five vectors are the two support differences d_Y,d_Z and the three off contributions P_R or N_R selected by the full-row parity. Write the five independent sign variables formally as sigma_i; the actual allowed patterns satisfy product sigma_i=kappa_0. Indeed the low-bit condition gives product of the three off first signs equal to kappa_0 times the product of the two supported effective index-2 signs (all f_R have product +1). The expansion of R(u_X+sum sigma_i z_i) has squarefree sign-degree at most three. Its pair coefficient is 6 Q_X(z_i,z_j), and its complementary triple coefficient is 6 C(z_k,z_l,z_m). Characters on this 16-element parity group are indexed by complementary subsets. Hence on each exact zero slice,

    Q_X(z_i,z_j)+kappa_0 C(z_k,z_l,z_m)=0          (4)

for every pair, with the other three indices its complement. This holds even for zero or repeated vectors. If one vector is zero, its sign can also satisfy the parity constraint while all other signs are free.

We repeatedly use this elementary consequence: if two of the five vectors are b,r b with r^2!=1 (including r=0), then for the remaining three vectors z,z',z'' we have

    Q_X(b,z)=Q_X(b,z')=Q_X(b,z'')=0,
    C(b,z,z')=C(b,z,z'')=C(b,z',z'')=0.            (5)

This follows by comparing (4) for a pair containing b with the pair containing r b instead. If all three off pairs are independent then the marked independent pair forces B nonzero, regardless of the location/sign of the mark. Since Q_X=0 would give M(u_X,-)=Q_X(s,-)=0 by canonical B(s,-)=0, thus u_X=0 and B=0, each Q_X is nonzero. Moreover in a negative row its same-row equation is

    Q_X(P_X,P_X)=Q_X(N_X,N_X).                    (6)

Consequently Q_X cannot have either P_X or N_X in its radical: (6) and independence would force the form zero.

## 2. Swap reduction and equal-magnitude shared opposite directions

Put Lambda_R=t_R L_R. Equation (I) on independent off pairs becomes

    Lambda_R-t_Z Lambda_X=(1-t_Z)eta_X-l_Z J_X,

where eta_X(P_X)=1, eta_X(N_X)=0, and J_X acts as +1 on P_X and -1 on N_X. In particular

    Lambda_C-Lambda_B=-l_A J_B,
    l_A(J_B+J_C)=0,
    Omega_AB:=Lambda_A+Lambda_B
       =2eta_A-l_C J_A=2eta_B-l_C J_B,
    Omega_AC:=Lambda_A+Lambda_C
       =2eta_A-l_B J_A=2eta_C-l_B J_C.             (7)

If l_A=0, these give l_B=l_C, impossible by the same-row/mixed supported equations (3) in the preceding proof: b_A=1, b_B=-1+b_C, b_C=-1+b_B. Thus l_A!=0. As in the positive-sign swap proof, J_B+J_C singular means a shared oppositely signed eigenline. Interchanging B,C if necessary, write

    P_B=b, N_B=v, P_C=c, N_C=r b,
    P_A=a, N_A=w, r!=0.

Both b,v and c,b are bases. If r^2!=1, apply (5) to b,r b in missing B parity -, with remaining a,d_A,d_C, and missing C parity +, with remaining w,d_A,d_B. By (6), the respective remaining triples cannot span the plane; otherwise b is in the radical of Q_B or Q_C. Since a,w independent and d_B,d_C nonzero, this implies d_A=0, d_C parallel a, d_B parallel w. Equation (5) then gives C(b,a,a)=C(b,w,w)=0. The sign of d_A can satisfy parity freely, so the exact full grids also give by triple differences C(d_C,b,r b)=C(d_B,b,r b)=0, hence C(b,b,-)=0. Thus the contraction C(b,-,-) has b in its radical and is zero on the two independent isotropic vectors a,w. A nonzero rank-one form has just one isotropic line, so C(b,-,-)=0. But then M(b,-)=0, impossible. We have proved

    r^2=1.                                       (8)

If J_C=-J_B, also P_C=eps N_B with eps^2=1 by the same argument with rows interchanged. Then l_C=-l_B and b_C=-b_B; the positive-row mixed average (l_B+l_C)(u_A)=1-b_B-b_C is impossible. So J_B+J_C is nonzero, with image and kernel the shared line b. Thus l_A(b)=0 and ker l_A=span(b), c not parallel v. In particular

    d_A=delta b, Lambda_C-Lambda_B=l_A.           (9)

We partition according to the minus line span(w) of the positive row.

## 3. Minus line of A distinct from both other minus lines

If w is parallel neither v nor b, the covector Omega_AB agrees with l_C on the independent w,v, hence equals l_C. Similarly Omega_AC=l_B. Evaluating (7) on the plus vectors gives l_C(a)=l_C(b)=1 and l_B(a)=l_B(c)=1. Comparing the two Omegas gives l_B-l_C=l_A, so l_A(a)=0 and a=b (because l_C(a)=l_C(b)=1). Also l_B(b)=1, and the negative C supported equations give 2l_A(d_C)=0 and l_C(d_C)=1, hence d_C=b.

In missing B parity + the five vectors are delta b,b,w,v,c. If delta^2!=1, (5) and the span of w,v force b into the radical of Q_B, impossible by (6). Thus delta^2=1. In missing B parity - the vectors are delta b,b,b,b,r b (support d_A,d_C, then off P_A,P_B,N_C). The pair of d_C and P_B in (4) gives

    Q_B(b,b)=delta r C(b,b,b).

In missing B parity + the pair d_C,v gives Q_B(b,v)=-delta C(b,w,c)=delta r C(b,b,v) by the all-off equation C(w,b,c)+r C(b,b,v)=0. Thus Q_B(b,-)=delta r C(b,b,-) on the basis b,v. The pair d_C,c in the same slice gives Q_B(b,c)=-delta C(b,w,v). Combining yields r C(b,b,c)+C(b,w,v)=0. Since r^2=1 this contradicts C(b,b,c)+r C(b,w,v)=1 from the all-off polarization.

## 4. Minus line of A equals minus line of B

Write w=kappa v, kappa!=0. Since w,b independent, Omega_AC=l_B, with l_B(a)=l_B(c)=1. By (9), Omega_AB=l_B-l_A. Its agreement with l_C on v, and its values on plus vectors in (7), give

    D:=l_B-l_A-l_C, D(v)=0,
    l_B(b)+l_C(b)=2,
    l_C(a)-l_A(a)=1.                              (10)

The all-off polarization is

    C(a,b,c)+kappa r C(b,v,v)=1,
    kappa C(v,b,c)+r C(a,b,v)=0,
    C(a,v,c)+kappa r C(v,b,b)=0,
    r C(a,b,b)+kappa C(v,v,c)=0.                  (11)

### 4a. kappa^2!=1

In missing B parity + the proportional off vectors kappa v,v have remaining vectors d_A,d_C,c. By (5) and (6) these cannot span, so d_A=0 because d_A lies on b and c not parallel b. Also d_C is a nonzero multiple of c. The full remaining sign grid gives C(d_C,v,v)=0 and C(d_C,v,c)=0, so C(v,c,-)=0 since v,c independent. Therefore C is diagonal in basis v,c, with both pure coefficients nonzero (otherwise M cannot be nonsingular). The second and fourth equations (11) then give C(a,b,v)=C(a,b,b)=0, i.e. C(a,b,-)=0. But b has two nonzero coordinates in basis v,c, so the diagonal nonzero coefficients force a=0, impossible.

We may now take kappa^2=1, and set sigma=kappa r=+/-1.

### 4b. D=0

Here l_B=l_A+l_C, l_B(b)=l_C(b)=1, so the negative C supported equations give d_C=b. The pair delta b,b in missing B parity + has remaining kappa v,v,c; if delta^2!=1 their span forces b into the radical of Q_B. Thus delta^2=1. In missing B parity -, the pair d_C,P_B gives Q_B(b,b)=delta r C(a,b,b) and the pair d_C,P_A gives Q_B(b,a)=delta r C(b,b,b). In missing B parity +, the pair d_C,N_B gives

    Q_B(b,v)=-delta kappa C(b,v,c)=delta r C(a,b,v)

by (11). Hence Q_B(b,-)=delta r C(a,b,-) on b,v. Evaluating at a gives C(a,a,b)=C(b,b,b). But l_A(b)=0 implies C(a,a,b)=C(v,v,b), contradicting l_B(b)=C(b,b,b)-C(v,v,b)=1.

### 4c. D!=0

The negative B supported equations give D(d_B)=0, so d_B=gamma v with gamma!=0. Put

    X=C(b,b,b), Y=C(b,b,v), Z=C(b,v,v), W=C(v,v,v).

In missing C parity + the five vectors are delta b,gamma v,kappa v,b,r b. If delta^2!=1, compare the proportional pair delta b,b using (5). The remaining gamma v,kappa v,r b give Y=Z=0. Then C is diagonal in basis b,v with both pure coefficients nonzero, contradicting l_A(b)=0 since a has nonzero b-coordinate and N_A=+/-v. Thus delta^2=1.

If gamma^2!=1, compare gamma v,kappa v in the same slice to get Y=0, and in missing A parity - (the five vectors gamma v,d_C,kappa v,v,r b) to get Z=0, the same contradiction. Thus gamma^2=1 as well. Rescale the basis v by gamma so d_B=v, N_B=gamma v, N_A=kappa gamma v; formulas (10),(11) with kappa^2=r^2=1 retain the same sigma, and the cubic coefficients henceforth refer to this rescaled basis. In particular l_B(v)=1. Let tau=l_B(b)=X-Z; by D!=0 and (10), tau!=1, and W=Y-1.

The pair equations (4) in missing C parity + give, for a sign eps=delta gamma kappa r,

    Q_C = -eps [[Z,Y],[Y,X]]                      (12)

in the basis b,v: the pair P_B,N_C gives its b-square entry, the pair d_B,N_A gives its v-square entry, and the pair P_B,d_B its mixed entry. Put a=x b+y v, c=z b+t v with x,z,t!=0 (c is not parallel either b or v). From (10), l_B(a)=l_B(c)=1. Also

    C(b,a,a)=Z, C(b,c,c)=Z+2,
    C(b,a,c)=1-sigma Z, C(v,a,c)=-sigma Y,
    C(v,a,a)+C(v,c,c)=2Y.                          (13)

The first equality uses l_A(b)=0, the second l_B(b)+l_C(b)=2, the middle two (11), and the last D(v)=0. By (6) and (12), Q_C(c,c)=Q_C(b,b), i.e. Z z^2+2Y z t+X t^2=Z. Subtract from C(b,c,c)=Z+2 to obtain

    tau(z^2-t^2)=2, so tau!=0.                    (14)

Now let g=a+sigma c, h=a-sigma c. Equations (11),(13) give

    l_B(g)=1+sigma,
    C(b,g,g)=2+2sigma, C(b,g,h)=-2,
    C(v,g,g)=0, C(b,v,g)=0.                       (15)

In particular g!=0.

If g is parallel b, (15) and tau!=0 force sigma=+1, g=(2/tau)b, Y=0, X=tau^2, h_b=-1/tau. From l_B(a)=l_B(c)=1 we get

    a=(1/(2tau))b+(1/2)v,
    c=(3/(2tau))b-(1/2)v.

The equality C(b,a,a)=Z gives Z=1/3. Then C(v,a,c)=0 (since Y=0,W=-1) gives Z/(2tau)+1/4=0, so tau=-2/3. But (14) gives tau^2+8tau-9=0. Substituting tau=-2/3 forces 125=0, i.e. p=5, and there tau=1, contrary to D!=0.

If g is parallel v, (15) and l_B(v)=1 force sigma=+1 and g=2v. Then C(b,v,g)=0 gives Z=0, contradicting C(b,g,g)=4.

Otherwise g is parallel neither b nor v. The last two equations of (15) and independence of b,g give C(v,g,-)=0. Thus C is diagonal in basis g,v with both pure coefficients nonzero. Express b=b_g g+beta v with b_g,beta!=0. Then C(b,g,g)=2+2sigma forces sigma=+1, and l_B(g)=2, C(b,g,g)=4 give

    b_g=1/2, C(g,g,g)=8.

Write a=A g+B_0 v, c=(1-A)g-B_0 v. The norm difference C(b,c,c)-C(b,a,a)=2 gives 4(1-2A)=2, hence A=1/4, and l_B(a)=1 gives B_0=1/2. Also l_B(v)=1 says (beta^2-1) C(v,v,v)=1. Now the fourth equation (11), divided by r and expressed with the rescaled v, says C(a,b,b)+sigma C(v,v,c)=0. Its left side in the diagonal basis is

    1/2 + beta^2 C(v,v,v)/2 - C(v,v,v)/2 = 1,

contradiction. This completes the equal-minus-line A,B case.

## 5. Minus line of A equals minus line of C

Write w=kappa b. Since w,v independent, Omega_AB=l_C, with l_C(a)=l_C(b)=1. By (9), Omega_AC=l_C+l_A; its value on b gives l_B(b)=1. Since l_A!=0 with kernel b, there is lambda such that

    l_B=l_C+lambda l_A.

The negative supported difference equations imply

    (lambda-1) l_A(d_B)=0,
    (lambda+1) l_A(d_C)=0.                        (16)

As before r^2=1.

If kappa^2!=1, in missing C parity + compare the proportional off vectors kappa b,b; the remaining d_A,d_B,r b must not span (or b is radical of Q_C), so d_B is parallel b, hence d_B=b by l_B(b)=1. Equation (5) also gives C(b,d_B,r b)=0, i.e. C(b,b,b)=0. In missing A parity - compare kappa b,r b; the remaining d_B=b,d_C,v give C(b,b,v)=0. Thus C(b,b,-)=0. Its contraction N=C(b,-,-) has rank one with kernel b, since l_B(b)=1 implies C(b,v,v)=-1. But the second all-off equation is kappa C(b,b,c)+r C(a,v,b)=0, hence C(a,v,b)=0. As v outside the radical, a is parallel b, contradicting independence of P_A=a,N_A=kappa b.

Thus kappa^2=1. Put sigma=kappa r. In basis b,v let X=C(b,b,b),Y=C(b,b,v),Z=C(b,v,v), and N=C(b,-,-). The all-off polarization and l_A(b)=0,l_B(b)=l_C(b)=1 give

    N(a,c)=1-sigma Y,
    N(b,c)+sigma N(a,v)=0,
    C(a,v,c)=-sigma X,
    N(b,a)+sigma N(v,c)=0,
    N(a,a)=X.                                    (17)

### 5a. lambda!=1

Then (16) gives d_B=b. In missing C parity -, the five vectors are delta b,b,a,v,c. If delta^2!=1, (5) and the span of a,v,c force b into the radical of Q_C, impossible. Hence delta^2=1. Missing C parity + has all five vectors on b, namely delta b,b,kappa b,b,r b. Pair d_B,P_B gives Q_C(b,b)=-delta sigma X. In missing C parity - the pairs d_B,P_A and d_B,N_B give

    Q_C(b,a)=delta N(v,c)=-delta sigma N(b,a),
    Q_C(b,v)=delta N(a,c).

Since a,b independent, the first identity and the b-square entry imply Q_C(b,-)=-delta sigma N(b,-). At v this gives N(a,c)=-sigma Y, contradicting (17).

### 5b. lambda=1

Then d_C=b by (16) and l_C(b)=1. Missing B parity + has vectors delta b,b,kappa b,v,c. If delta^2!=1, (5) forces b into the radical of Q_B, impossible. Thus delta^2=1. In missing B parity -, vectors delta b,b,a,b,r b, the pairs d_C,P_B and d_C,P_A give

    Q_B(b,b)=delta r N(b,a), Q_B(b,a)=delta r X.

In missing B parity +, pair d_C,N_B gives Q_B(b,v)=-delta kappa N(b,c)=delta r N(a,v). Thus Q_B(b,-)=delta r N(a,-) on b,v. But the pair d_C,P_C in that slice gives Q_B(b,c)=-delta kappa Y. Therefore N(a,c)=-sigma Y, again contradicting (17). All cases are exhausted.

## 6. Consequence

The mixed-sign all-independent branch is impossible uniformly for p>=5. In combination with the cited preceding proofs (including A41's uniform rank-two stable-swap exclusion), no deletion-robust planar line-plus-one-outlier fiber can occur under the simultaneous actual-transversal rank-four, full unsigned-span and pairing-independence hypotheses. This proof uses finite sign-character identities over fields of characteristic >=5, exact cubic class equations, linear algebra, and the nonsingular-outlier theorem; it has no field cutoff or unverified numerical extrapolation. Independent review of the prose and inherited hypotheses requested. The original C10^4 question and the removal of the all-transversal gates are not settled by this result, and no new original solved-count increment is claimed.
