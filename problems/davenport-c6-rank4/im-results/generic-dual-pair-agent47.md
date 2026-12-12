# Generic t=3 dual obstruction and one-active cross contradiction

Agent47, issue #4309, 2026-12-12. Conditional on the missing-mode basis/basis reduction. Work over a field of characteristic different from 2, with A3=0, A0,A1,A2 a basis, B1,B2,B3 and C1,C2,C3 bases. The means B0,C0 are unrestricted. Write H_i=T(A_i,-,-) for the normalized symmetric trilinear form, and P=H_0(B1,C2), R=H_0(B2,C1).

**Theorem.** If the G1, G2, G3, G4 Walsh identities hold, and P R=0, then Q_B(3)(A0) Q_C(3)(A0)=0. Thus with the already established both-active obstruction, the remaining uniform basis/basis cases all lie in the exceptional dual lane, up to B/C exchange Q_B(3)(A0)=0, Q_C(3)(A0)=2k. This is not a new verification of an original conjecture.

## 1. Dual coordinates

Normalize k=1 by scaling T. Set d_X=D_X(3), q_X=Q_X(3), and U_X=X0+X3, V_X=X0-X3, S_X=X1+X2, W_X=X1-X2. The preceding sign-triple-dual note supplies the G1/G4 transport and nonzero d_X (complementary pairs independent). In the A basis (A0,S_A,W_A), write

    d_A=(0,a,b), d_B=(0,c,d), d_C=(0,-c,d)
    q_A=(2,2a,-2b), q_B=(s,u,v), q_C=(2-s,u,v)
    g=q_A-q_C=(s,2a-u,-2b-v)
    f=q_A-q_B=(2-s,2a-u,-2b-v).

The letters a,b,c,d here are dual coordinates, not mean coefficients. G1 says (q_X-2d_X)(U_X)=2, (q_X+2d_X)(V_X)=2, (q_X-2d_X)(S_X)=0, (q_X+2d_X)(W_X)=0. G4 for distinct X,Y,Z gives (q_Y+q_Z)(U_X)=(q_Y+q_Z)(V_X)=2; (q_Y-q_Z)(S_X)=(q_Y-q_Z)(W_X)=0; (d_Y-d_Z)(U_X)=(d_Y-d_Z)(W_X)=0; (d_Y+d_Z)(V_X)=(d_Y+d_Z)(S_X)=0. In particular S_B,W_B are independent, annihilated by g, and not both U_B,V_B belong to their plane, since U_B-V_B=2B3; similarly for C and f.

## 2. Generic dual axis and paired lines

Assume s !=0,2. The four determinants of the three annihilating covectors of each of S_B,W_B,S_C,W_C give respectively, after canceling the factors s or 2-s:

    (a-c)(v+b-d)-(b+d)(u-a-c)=0
    (a+c)(v+b+d)-(b-d)(u-a+c)=0
    (a+c)(v+b-d)-(b+d)(u-a+c)=0
    (a-c)(v+b+d)-(b-d)(u-a-c)=0.

Adding/subtracting yields either c!=0,d=v=0,b(2a-u)=0, or d!=0,c=u=0,a(v+2b)=0. The nonzero d_B excludes c=d=0. Translate A and B by the Walsh sign character (chi1,chi2,chi3)=(+1,-1,-1), C unchanged, to turn the second axis into the first: S_A and W_A swap, S_B and W_B swap, U_B and V_B swap, d_A,d_B negate. In new coordinates c'=-d,d'=-c. Cross zeros and activity preserved.

In the first axis u=2a: immediate if b!=0; if b=0 one of S_B,W_B has nonzero y coordinate by independence and the g annihilation. For S_B this gives a=c from d_A+d_C, and subtracting the g and own equations gives u=2a; for W_B similarly a=-c. Thus f=(2-s,0,-2b), g=(s,0,-2b). Subtract the G1 and G4 target equations on U_B,V_B and use the respective D equations: f(U_B)=f(V_B)=0; similarly g(U_C)=g(V_C)=0. If b=0 then g also kills both U_B,V_B, contradiction to B basis. Hence b!=0.

The following pairs share two independent annihilators:

| Pair | annihilators |
|---|---|
| U_B,S_C | f, (0,a+c,b) |
| V_B,W_C | f, (0,a-c,b) |
| U_C,S_B | g, (0,a-c,b) |
| V_C,W_B | g, (0,a+c,b) |

The two covectors are independent by their first coordinates and b!=0. All the indicated vectors are nonzero. Therefore each pair is proportional by a nonzero scalar. Write the four factors as rho,sigma,tau,theta respectively. This is equivalent to

    B0=x C1+y C2, B3=y C1+x C2,
    C0=z B1+w B2, C3=w B1+z B2,

where x=(rho+sigma)/2, y=(rho-sigma)/2, z=(tau+theta)/2, w=(tau-theta)/2.

## 3. Cross contradiction

G2 means F(i,j,i xor j)=k*[i=j=0], and G3 means sum_i F(i,i xor j,i xor h)=2k*[j=h=0], F(i,j,h)=T(A_i,B_j,C_h). The diagonal G2 at A0, using the paired-frame equations and symmetry, gives

    yz P+xw R=k, xw P+yz R=0.

If both P,R zero this is impossible. Otherwise swap indices 1 and 2 simultaneously in all rows if needed so R=0. Write a_i,b_i,c_i,d_i for H_i(B1,C1), H_i(B1,C2), H_i(B2,C1), H_i(B2,C2), i=1,2. G3 offsets (0,0),(0,3),(3,0),(3,3) give

    a1+d2=k
    b1+c2=-(yw P+xz R)
    c1+b2=-(xz P+yw R)
    d1+a2=0.

G3 offset (2,1) gives

    R+yz*(a1+d2)+xz*(b1+c2)+yw*(c1+b2)+xw*(d1+a2)=0.

With R=0, yz P=k!=0 and xw P=0 imply xw=0. Substitution of the four sums into the last identity gives yz k=0, since the cross terms sum to -2(xw)(yz)P. Contradiction. Thus s=0 or s=2, with s=0 chosen by row exchange.

## 4. Formal certificate and scope

`sims/GenericDualPair47.lean.gz`, compressed blob 2ee36a52800821c92157d03dcaa763f55f894f7d, uncompressed SHA256 09a99c9b008458d5fb4eaa9b5a063e4a3dc3cdae37e946b65bdeb019d824f3e0. Decompress alongside `SignTripleDual47.lean.gz`, compile the latter to an olean, then run Lean with LEAN_PATH pointing to that directory. Fresh local replay: `genericAxes`, `firstAxisPairs`, `sameLine`, `oneActiveCross` report only propext, Classical.choice, Quot.sound. The literal Walsh-to-dual and paired-frame-to-cross bridges are analytic as above. No finite-field census or contraction-rank hypothesis is used in this new theorem. The upstream both-active exclusion remains conditional on its stated premises. The exceptional s=0/2 lane and original verification remain open in the uniform argument.

**Subsequent result:** [exceptional-dual-agent47.md](exceptional-dual-agent47.md) excludes s=0/2 with G1/G4 alone, completing the uniform branch when combined with the both-active gates. The frontier statements above describe the earlier checkpoint.
