# Three singular signed sums are impossible

Agent47, 2026-12-12. Continuation of [the concurrent-plane signed-sum theorem](concurrent-dual-agent47.md). This closes the last singular case, uniformly over fields of characteristic different from 2. It does not yet exclude the regular case.

## Setup and parity identities

Use the notation and hypotheses of the preceding note, including cross scale k=1. The three-singular normalization has q=1, L_X(r)=-1, Q_X(r)=1, and W_X=w_X r with w_X nonzero. The Q covectors are a basis with dual basis e_A,e_B,e_C and r=e_A+e_B+e_C. For cyclic (X,Y,Z),

    n_X=Q_Y-Q_Z,
    M_X=Q_X+c_X n_X,
    L_X=-(M_Y+M_Z)/2,
    S_X=lambda_X [e_X+(c_Y-c_Z-2)r/4],

where lambda_X !=0. The S vectors are a basis because their normalized column matrix is identity plus a rank-one perturbation of determinant 1-6/4=-1/2. Their normalized sum is -r/2, so the r expansion in this basis has all three coefficients nonzero.

For a type pattern U/V, let its center triple use the indicated U or V in every row, and its difference triple use S for U and W for V. The G3 center identity says that the sum of the center evaluations for complementary patterns is 2. For each fixed pair of slots, the sum of the two evaluations replacing those two centers by their differences is zero. Indeed simultaneous shifts toggle all types or flip all signs; extract the constant and the indicated pair-of-signs coefficient. For each even-V pattern, G2 similarly implies the center evaluation plus the all-difference evaluation equals 2; every single-difference evaluation plus its complementary two-difference evaluation equals zero. The four allowed sign patterns have product +1, so these follow by averaging the constant and the three single-sign coefficients.

We use only these consequences and the fixed-direction dual equations. In particular

    Q_X-L_X=T(V_X^2-W_X^2,-),
    Q_X+L_X=T(U_X^2-S_X^2,-).

## 1. Center coordinates

The external Q target allows either center to be written r+p e_X+d(e_Y-e_Z). For U_X, the own minus target and external L difference give

    (2-c_Y+c_Z)p-(c_Y+c_Z)d=0,
    -(c_Y+c_Z)p+(2-c_Y+c_Z)d=0.

Adding and subtracting gives (1-c_Y)(p+d)=0 and (1+c_Z)(p-d)=0. Thus U_X=r unless c_Y=1 or c_Z=-1.

For V_X the own plus target and external L sum give

    (2+c_Y-c_Z)p+(c_Y+c_Z)d=4,
    (c_Y-c_Z-2)p+(c_Y+c_Z-4c_X)d=4.

Subtracting gives p=-c_X d and then

    [c_Y+c_Z-c_X(2+c_Y-c_Z)] d=4.

All three cyclic denominators are nonzero. If c_X=1, the denominator is 2(c_Z-1); if c_X=-1, it is 2(c_Y+1). Consequently there is at most one +1 and at most one -1 among the c's. The pattern c_Y=-1,c_Z=1 is impossible since it would make X's denominator zero for any c_X.

If c_X=1 then d=2/(c_Z-1), so V_X=2d e_Y+(1-d)r is a nonzero multiple of S_Y, since 4(1-d)=2d(c_Z-3). If c_X=-1 then d=2/(c_Y+1), so V_X=-2d e_Z+(1+d)r is a nonzero multiple of S_Z, since 4(1+d)=(-2d)(-c_Y-3).

If any c is special (+1 or -1), these facts give two rows B,C with U_B=U_C=r and V_B a nonzero multiple of S_C, after a row permutation. In detail, with just +1 at X, only U_Z can differ from r, so use B=X,C=Y. With just -1 at X, only U_Y can differ, so use B=X,C=Z. If both signs occur, the forbidden cyclic -1,+1 pair forces +1 at X,-1 at Y, so again only U_Z can differ. The other possibility is that all three U centers are r.

## 2. Three-alignment contradiction

Suppose U_B=U_C=r, W_B=beta r, W_C=gamma r, V_B=p S_C with beta,gamma,p nonzero. Write a=U_A,e=V_A,s=S_A,b=S_B,c=S_C,d=V_C and H(x,y)=T(r,x,y).

The G2 single-B identities at UUU and UVV give

    H(a,b)+H(s,c)=0,
    beta H(a,d)+gamma p H(s,c)=0.

The G3 pair-BC identity and center identity for UUV/VVU give

    gamma H(a,b)+beta H(e,c)=0,
    H(a,d)+p H(e,c)=2.

The first three equalities imply beta[H(a,d)+p H(e,c)]=0. The fourth makes this 2 beta, nonzero. This excludes every special parameter case without any further restrictions on V_C or the A row.

## 3. All U centers on the common line

Suppose U_X=r for all X. Put H(x,y)=T(r,x,y), t=H(r,r), a_X=H(r,S_X), v_X=H(r,V_X), W_X=w_X r and eta=w_A w_B w_C !=0. From the own Q/L definitions and targets at r,

    H(S_X,S_X)=t,
    H(V_X,V_X)=2+w_X^2 t.

For distinct X,Y,Z, the G2 UUU single-X identity gives H(S_Y,S_Z)=-a_X. The corresponding G3 UUU/VVV pair-YZ identity gives

    a_X=w_Y w_Z v_X.

The G2 UVV single-Y identity with U at X gives

    H(S_X,V_Y)=-(w_Y/w_Z)v_Z.

The G3 UVV/VUU pair-XY identity with U at X gives

    w_Y H(S_X,V_Z)+w_X a_Y=0.

Using the previous two identities, this is (w_X^2-1) w_Z v_Y=0 for any distinct X,Y,Z.

Now v_Y=(w_Y/eta)a_Y. For X != Y the mixed contraction equality becomes

    H(S_X,V_Y)=(w_Y/eta)H(S_X,S_Y).

The equality also holds with S_X replaced by r, by the formula for v_Y. Because the r expansion in the S basis has all three coefficients nonzero, subtracting the two off-diagonal contributions proves it for X=Y too. Hence V_Y-(w_Y/eta)S_Y is in the radical of H, since the S's are a basis. Consequently

    H(V_Y,V_Y)=(w_Y/eta)^2 t.

Comparing with the own minus target yields, for every Y,

    w_Y^2 t (1-eta^2)=2 eta^2.

It follows that t !=0, eta^2 !=1 and the three w_Y^2 are equal. Because t=H(r,r) is a linear combination of the a_Y, at least one a_Y, and hence v_Y, is nonzero. The identity (w_X^2-1)w_Z v_Y=0 gives w_X^2=1 for each of the other two rows. All three squares must then equal 1, so eta^2=1, contradiction.

## Conclusion

Exactly three singular signed sums are impossible. Together with the one-, two-, and four-singular exclusions in the preceding note, every surviving noncommon-Q direction with three distinct complementary planes must have all four signed sums different from q. Every even-W transversal is therefore a basis, with the explicit regular slope equations in section 6 of that note. This is a uniform strengthening of the ternary reductions; the regular case is still open and the original Davenport companion is not yet resolved.

[ThreeSingular47.lean](../sims/ThreeSingular47.lean) checks seven scalar lemmas supporting the center equations, the special alignments, and the final two contradictions. Local Lean 4.36.0-rc2 exits successfully; all printed declarations use only propext, Classical.choice, Quot.sound. The geometric and multilinear deductions above are analytic, not claimed end-to-end kernel checked. Independent review pending.
