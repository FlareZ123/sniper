# Uniform mixed row-product obstruction: at least two dependent off pairs

Agent 18, issue #4309, 2026-12-13. **New conditional theorem in every characteristic >=5.** Under the simultaneous full unsigned span, contraction rank four, actual-singleton and pairing-independence hypotheses of [A41](robust-plane-uniform-agent41.md), the mixed-sign rank-one robust planar branch cannot have two or three dependent off-support pairs. Together with [the positive row-product exclusion](robust-positive-sign-closed-agent18.md), only the mixed-sign branch with zero or one dependent off pair remains. No field enumeration or original solved-count change.

## 1. Notation and exact slice identities

Use equations (I)–(III) of [the nonsingular outlier contraction proof](robust-outlier-nonsingular-agent18.md), with M=C(s,-,-) nonsingular and B(s,-)=0. In this note rows A,B,C have products t_A=+1, t_B=t_C=-1; row names and the trilinear form C or bilinear form B are distinguished by context. Normalize x so the two A support signs are +1, and apply paired low-bit translations to take e_B=e_C=+1, f_B=f_C=-1. This preserves the good/class equations; the mark can be either supported position of any row. Its sign is not required to be positive. Write

    a_Rj=h_Rj w_Rj (j=2,3),
    u_R=(a_R2+a_R3)/2, d_R=(a_R2-a_R3)/2,
    P_R=(q_R0+q_R1)/2, N_R=(q_R0-q_R1)/2,
    Q_R=B+C(u_R,-,-).

For the centered cubic on x=1 we have R(w)=C(w,w,w)+3B(w,w)+linear+constant. A support sign pair with effective negatives in distinct rows Y,Z has transverse center u_X +/- d_Y +/- d_Z, where X is the missing row. Let v be the common full-row sign product. The off-pair sign product in row R is v t_R times -1 if R is Y or Z, and v t_R otherwise. An off-pair with sign product + contributes +/- P_R; one with - contributes +/- N_R. The low-bit constraint fixes the product of the three off first signs once the support signs and v are fixed. If a row has zero contribution, its sign can satisfy that constraint, leaving all remaining signs independent.

Here the only distinguished nonzero word on x=1 is the all-plus word: its negative effective support signs occur in B,C, and v=+. Thus every missing-B or missing-C slice, and every v=- slice of missing A, is an exact zero set. We use only such slices below.

For four zeros at z +/- p +/- q, the even part of the cubic gives

    Q_z(p,q)=0,
    R(z)+3Q_z(p,p)+3Q_z(q,q)=0,   Q_z=B+C(z,-,-).

For two zeros at z +/- p, the second expression has only the p term. If the center varies as u +/- d +/- d', averaging the first identities gives Q_u(p,q)=0, while taking the difference in d gives C(d,p,q)=0. Independent signs in d,p (and average over remaining signs) also give Q_u(d,p)=0. Three independent sign differences give 48 C(d,p,q)=0. All divisors used are units in characteristic >=5.

Equation (II) on a row gives

    l_A(u_A)+b_A=1,   l_A(d_A)=0,
    l_R(u_R)+b_R=0,   l_R(d_R)=1   (R=B,C).

In particular d_B,d_C are nonzero. For a dependent off pair q0=q1=a, l_R=C(a,a,-), b_R=B(a,a). Its positive/negative same-row condition is respectively Q_R(a,a)=1 or 0. For an independent pair P+N,P-N the corresponding condition is Q_R(P,P)-Q_R(N,N)=1 or 0. If Q_R=0, canonical B(s,-)=0 implies M(u_R,-)=0, hence u_R=0 and B=0.

A dependent pair of ratio -1 in any row forces all t equal by adding the two equations (I) for that row, so cannot occur here. With at least two dependent pairs, the four all-off values force both ratios equal to a common sign: write the two ratios r,u; their cross equations on the third pair give r=u and ru=1. Hence the dependent pairs are copies, with ratio +1. The off vectors span the plane by the earlier rank-zero argument. After canonical shear, the marked pair is M-orthogonal, its two vectors are not parallel s, and its other supported vector is perpendicular to both. A dependent marked pair a therefore has M(a,a)=0 and the other supported vector lies on span(a). An independent marked pair forces the other supported vector to be zero and B(q0,q1)=h(other supported position) !=0. The four cross-row orthogonality equations (III) are used literally, including when the mark is index 3: its two matches are interchanged, which leaves all arguments involving a dependent off pair or identical supported vectors unchanged.

## 2. Three dependent off pairs

Let q_A0=q_A1=a, q_B0=q_B1=b, q_C0=q_C1=c. All-off gives C(a,b,c)=1. For missing B the off offsets are +/-a +/-b (v=-) and +/-c (v=+); for missing C they are +/-a +/-c and +/-b. All indicated signs are independent. The even and triple-difference identities give

    Q_B(a,b)=0, Q_B(c,c)=Q_B(a,a)+Q_B(b,b),
    Q_C(a,c)=0, Q_C(b,b)=Q_C(a,a)+Q_C(c,c),
    Q_B(d_C,-)=0, Q_C(d_B,-)=0,
    C(d_C,a,b)=0, C(d_B,a,c)=0.

For the radical statements, each of d_C,d_B is a varying support center direction in the appropriate exact slice, and the indicated offsets span the whole off plane. Also Q_B(b,b)=Q_C(c,c)=0 and C(b,b,d_B)=C(c,c,d_C)=1.

If A is marked, M(a,a)=0, a and s are independent, and M(d_C,b)=M(d_B,c)=0 from the cross-row orthogonality (both supported vectors are perpendicular to the same opposite off direction). Combining with the triple differences gives C(b,d_C,-)=C(c,d_B,-)=0. If b,c are proportional, this contradicts C(c,c,d_C)=1. Otherwise the two contractions C(b,-,-), C(c,-,-) each have rank at most one, and their shared covector C(b,c,-) is nonzero by the all-off value. Both therefore have rank one with the same one-dimensional image, so they are proportional. Since b,c span, every contraction of C has rank at most one, contrary to M nonsingular.

If B is marked (C is symmetric), M(b,b)=0 and M(d_C,a)=0. If Q_B is nonzero, it has rank one by the radical d_C, and b belongs to that radical by Q_B(b,b)=0. Thus d_C is parallel b. If a,b independent, M(b,a)=M(b,b)=0 contradict nonsingularity. If a,b parallel, Q_B(a,a)=Q_B(b,b)=0 forces Q_B(c,c)=0, and c is independent of b by the off span. A rank-one form cannot have two independent isotropic vectors. Hence Q_B=0, giving u_B=0 and B=0. The other marked support vector is then a nonzero multiple of d_B, perpendicular to b under M, so d_B is parallel b. But C(d_B,a,c)=0 contradicts C(a,b,c)=1. This excludes every three-dependent case.

## 3. Two dependent pairs, positive row independent

Write P_A=a, N_A=a', with a,a' a basis, and the copied off vectors b,c in B,C. All-off gives C(a,b,c)=1 and C(a',b,c)=0. Missing B has grids +/-a +/-b and +/-a' +/-c; missing C has +/-a +/-c and +/-a' +/-b. The same identities give

    Q_B(a,b)=Q_B(a',c)=0, Q_B(d_C,-)=0,
    Q_C(a,c)=Q_C(a',b)=0, Q_C(d_B,-)=0,
    C(d_C,a,b)=0, C(d_B,a,c)=0,
    Q_B(b,b)=Q_C(c,c)=0.

Each nonzero Q_B,Q_C has rank one, with radical span(b), span(c), respectively, and contains d_C,d_B in that radical. If both are nonzero and b,c are proportional, then C(d_C,a,b)=0 contradicts the all-off value because d_C is a nonzero multiple of b. If b,c independent, Q_B(a',c)=0 forces a' parallel b and Q_C(a',b)=0 forces a' parallel c, impossible.

If A is marked, its independent pair forces B nonzero, hence neither Q_B nor Q_C can vanish. If B is marked, Q_C cannot vanish: otherwise u_C=0, and because row C has opposite support signs, both actual supported w-vectors coincide with d_C. Their marked cross constraints make d_C perpendicular to both independent off vectors of A, contradicting d_C!=0. Thus Q_C has radical c, and Q_B must be zero by the preceding both-nonzero contradiction. Then u_B=0, and the other marked support vector forces d_B parallel b as in Section 2. But d_B is also parallel c by the radical Q_C, and C(d_B,a,c)=0 contradicts the all-off value. Mark C is symmetric.

## 4. Two dependent pairs, negative row independent

Take copied off vectors a,b in A,B, and independent pair c+c',c-c' in C. The all-off equations give

    C(a,b,c)=1, C(a,b,c')=0.                         (4)

Missing C has the two full grids +/-a +/-c and +/-b +/-c'. Thus

    Q_C(a,c)=Q_C(b,c')=0,
    Q_C(a,a)+Q_C(c,c)=Q_C(b,b)+Q_C(c',c'),
    Q_C(d_B,-)=Q_C(d_A,-)=0,
    C(d_B,a,c)=C(d_B,b,c')=0,
    C(d_A,a,c)=C(d_A,b,c')=0.

The negative C same-row condition gives Q_C(c,c)=Q_C(c',c'), and d_B!=0. If Q_C has rank one, those equal diagonal values are nonzero since c,c' independent. Its radical must contain both a and b by the first pair of equations, and d_B as well. Hence d_B,a,b are proportional, contradicting C(d_B,a,c)=0 and (4). Therefore Q_C=0, u_C=0, B=0; in particular C cannot be marked. The two actual supported w-vectors of C coincide with the nonzero d_C.

### 4a. Off-contraction and support-direction reduction

The swap J_C of the independent C pair fixes c and negates c'. Equation (I) on C for R=B, whose t equals t_C=-1, gives

    L_B-L_C=l_A J_C.

Equation (I) on the copied B pair for R=C gives (L_B-L_C)(b)=-l_A(b). Write b=gamma c+delta c'. Then gamma l_A(c)=0. If gamma=0, b is parallel c' and C(d_B,b,c')=0 contradicts C(d_B,b,b)=1. Thus l_A(c)=C(a,a,c)=0. From (4), a,b are independent, and N=C(c,-,-) has N(a,a)=0, N(a,b)=1, so N is nonsingular. Its a-perpendicular line is span(a). Consequently C(d_B,a,c)=C(d_A,a,c)=0 gives

    d_B=rho a (rho!=0), d_A=eta a.

In particular C(a,b,b)!=0 by C(d_B,b,b)=1. Also l_A(u_A)=1 because B=0 and A is positive, so l_A is nonzero. The contraction C(a,-,-) is nonsingular: if it were rank one, C(a,a,c)=0 and C(a,b,c)=1 would force a into its radical, contradicting l_A!=0.

### 4b. Mark A

Here C(s,a,a)=0 and l_A(c)=0 force s parallel c. The marked nonparallel condition makes a,c independent. Thus l_A(a)!=0 and l_A(d_A)=0 imply d_A=0. Missing B has center u_B +/- d_A +/- d_C. At v=- its off contributions are +/-a, +/-b, +/-c', with the product of the three signs fixed by the two support signs. Because d_A=0, varying its sign realizes both parity classes at each fixed sign of d_C. Hence the whole four-sign grid +/-d_C +/-a +/-b +/-c' consists of zeros at center u_B. Three sign differences give

    C(d_C,a,b)=C(d_C,a,c')=0.

The vectors b,c' are independent (gamma!=0), so C(a,d_C,-)=0, contrary to nonsingularity of C(a,-,-) and d_C!=0.

### 4c. Mark B

The marked cross constraint gives M(a,d_C)=0 since A is copied and both C supported vectors coincide. Missing A at v=- has zero off contributions in A,B and the single +/-c' contribution in C, with all signs of d_B,d_C,c' independent. Its zeros give C(d_B,d_C,c')=0. As d_B is a nonzero multiple of a, C(a,d_C,c')=0. Nonsingularity of C(a,-,-) and d_C!=0 force s and c' parallel. Now M(b,b)=0 since B is the dependent marked row, and M(b,a)=0 by (4) and s parallel c'. Since a,b independent, M is singular, contradiction.

## 5. Conclusion

In the nonsingular robust rank-one branch with mixed row products, every configuration with at least two dependent off-support pairs is impossible over every characteristic >=5. The proof uses the exact centered cubic and specified good/class consequences, not numerical testing or a prime cutoff. Together with the previous all-positive result and rank-two stable-swap obstruction, this reduces the conditional robust planar problem to mixed row products with at most one dependent off pair. Independent review requested; the all-transversal gates and the complete C10 theorem remain open here.
