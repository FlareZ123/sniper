# Missing-mode basis/basis: zero distinguished cross entries and an omitted missing-index mean coefficient

Agent 3, 2026-12-12, issue #4309. Author-level component theorem (independent review pending). **The entire l=0, P=R=0 branch is impossible over any field of characteristic different from 2**, conditional on the upstream Walsh cross, transport and rank-at-least-two premises. This complements the [nonmissing-index omission theorem](absent-basis-one-omit-zero-cross-agent3.md); it is not an exclusion of the general P=R=0 full-mean branch or an original Davenport solution.

## 1. Exact reduction

Use [the cross normal form](absent-basis-cross-agent3.md) with A3=0, B1,B2,B3 and C1,C2,C3 bases. Let B0=m B1+n B2, C0=a C1+b C2+c C3, with m,n,a,b,c nonzero. Assume P=R=0. Rescale T by c/k so the nonzero normalized cross target k equals c, and Q target equals 2c. Set x=a alpha/b, y=b beta/a (alpha+beta=k), E the free cross entry. Equations (1)–(9) of that note give
```
B=-x, J=-y, D=-m alpha/n, I=-n beta/m,
g=bn beta, z=am alpha,
x+y=1, m² x+n² y=1,
abc=b² x+a² y,
a² b²=m² b² x+n² a² y.
```
The last equality follows from (6) by multiplication by mn, using m² a² alpha+n² b² beta=ab(m²x+n²y)=ab; the others follow from (5),(7) and alpha+beta=c. Define
```
q=m x-n E, u=m E+n y,
v=b q/n, w=a u/m, m q+n u=1.
```
The exact cross matrices F_j=(T(A_j,B_i,C_h)) are
```
F0=[[0,0,q],[0,0,u],[v,w,0]],
F1=[[alpha,-x,0],[-m alpha/n,E,0],[-c u,0,a u]],
F2=[[-E,-n beta/m,0],[-y,beta,0],[0,-c q,b q]].
```
Use A74's rank-at-least-two contraction conclusion for T(A_j,-,-), j=0,1,2.

If q=0 then u≠0 and the mean contraction F0 has left radical B1, right radical C1. F2 has zero third row and column; rank at least two implies the lines B3 and C3 coincide (the left and right kernels of the mixed matrix represent the same geometric radical). The zero D_B3(A0) transport implies H(B0,B3)=H(B1,B2)=0, with H=T(A0,-,-), contradicting H(B0,C3)=n u=1. If u=0, use F1 instead of F2 and radical B2 instead of B1. Hence q,u,v,w are all nonzero.

## 2. Adapted radical/mean bases

Write
```
r=m q, s=n u, t=q u, Q=q², U=u²,
A=a², B=b², D=abc, C1s=ac/b, C2s=bc/a,
lambda=ab/(mn), L=2ab/c.
```
The symbols C1s,C2s are scalars, not Walsh vectors. In particular r+s=x+y=1, D=B x+A y, B C1s=A C2s=D, and v w=lambda t.

Change B basis to (R_B,B0,B3), R_B=B1/q-B2/u; change C basis to (R_C,C_parallel,C3), R_C=C1/v-C2/w and C_parallel=r C1/v+s C2/w. These are bases because r+s=1 and q,u,v,w are nonzero. The mixed F0 becomes
```
K0=[[0,0,0],[0,0,1],[0,1,0]].
```
The other two mixed contractions in these new bases, multiplied by the nonzero scalars a n t² and b m t² respectively, are
```
K1=[[x-rQ,rsQ,0],
    [rsQ,-rs²Q,0],
    [-C1s s²t,-C1s r s²t,A s t²]],
K2=[[y-sU,-rsU,0],
    [-rsU,-r²sU,0],
    [C2s r²t,-C2s r²s t,B r t²]].
```
These are literal matrix multiplications, also kernel-checked with all denominators cleared (adapt0, adapt1, adapt2).

In the quotient by the radical of H, B1=q B0, B2=u B0, C1=v C_parallel, C2=w C_parallel, and C0=lambda C_parallel+c C3. More precisely in the full new bases the coordinates of the physical modes are
```
B0=(0,1,0), B1=q(s,1,0), B2=u(-r,1,0), B3=(0,0,1);
C0=(0,lambda,c), C1=v(s,1,0), C2=w(-r,1,0), C3=(0,0,1).
```
Let P express the new B basis in the new C basis. Its first column has only its first entry nonzero, because R_B and R_C span the same radical. Let its lower-right block be [[delta,epsilon],[zeta,eta]] of nonzero determinant Delta. H symmetry gives delta=eta. The two quotient Gram matrices are
```
H_B=[[zeta,eta],[delta,epsilon]],
Delta H_C=[[-zeta,delta],[eta,-epsilon]].
```
D_B3(A0)=0 gives eta=t zeta; D_C3(A0)=0 gives lambda delta-c epsilon=-v w zeta. Thus delta=eta=t zeta, epsilon=e zeta, where e=2lambda t/c. Invertibility forces zeta≠0. Normalizing P by zeta, write
```
P'=[[tX,tY,t²Z],[0,t,e],[0,1,t]],
d=t²-e≠0, X≠0.
```
Here Delta=zeta² d. All nonzero denominators have been accounted for, including r,s,t.

## 3. Transport and symmetry force the off-radical entry Z to vanish

In the two B-side zero transports D_B2(A1)=D_B1(A2)=0 evaluate the actual above vectors against K1 P', K2 P'. After canceling respectively -s q t² and r u t², this yields
```
r²X-rY+rs+xZ=0,
-s²X-sY-rs+yZ=0.
```
Summing gives Z=Y-(r-s)X. The (1,3) and (2,3) symmetry entries of K1 P' and K2 P', using rs e=L t², yield the four equations
```
(x-rQ)Z+LQ+C1s s² X=0,
rQ Z+C1s s(Y+r)-A-LQ=0,
(y-sU)Z-LU-C2s r² X=0,
sU Z+C2s r(Y-s)+B+LU=0.
```
Add the first two, the last two, and substitute Y=Z+(r-s)X:
```
(x+C1s s) Z+C1s rs(X+1)=A,
(y+C2s r) Z-C2s rs(X+1)=-B.
```
Multiply by B and A respectively and add. Since D=B x+A y=B C1s=A C2s and r+s=1, the result is 2D Z=0. Consequently
```
Z=0, D rs(X+1)=AB≠0.                         (1)
```

## 4. Reverse-frame transports match the squares

At Z=0 the adjugate of P' is
```
R'=[[d,-t²Y,tY e],[0,t²X,-tX e],[0,-tX,t²X]].
```
It is a nonzero scalar multiple of the reverse coordinate change. The C Gram slices, up to nonzero scalars, are (R')^t K1 and (R')^t K2. Evaluate the C-side zero transports D_C2(A1)=D_C1(A2)=0; the first dot product can be reversed by Gram symmetry. With Y=(r-s)X, the exact expressions factor as
```
-w lambda r² s Q [(X+1)t²-U X-e]=0,
-v lambda s² r U [(X+1)t²-Q X-e]=0.
```
The factors are nonzero; the matrix identities use only lambda C1s rs=A c t, v A t³=w lambda r² Q U and their swapped versions, immediate from the definitions. Therefore X(Q-U)=0, and Q=U. The first and third symmetry equations of section 3, now with Z=0, imply C1s s²=C2s r². Since q²=u²≠0 this is A n²=B m². From the cross equality
```
AB=m² B x+n² A y=m² B(x+y)=m² B
```
we get A=m² and B=n². In particular lambda²=1 and v²=Q.

## 5. The mean Q transports contradict (1)

Define S_i=H(B_i,B_i)+H(C_i,C_i). The three Q transports at A0 have target 2c, and subtraction (char !=2) gives S1=S2=S3 and S0-S1=2c. The explicit two quotient Gram matrices give
```
Delta S0=zeta(Delta-lambda²),
Delta S1=zeta(Delta Q-v²),
Delta S3=zeta e(Delta-1).
```
The first identity uses c e=2lambda t to cancel the two mixed terms in the C mean. Substitute lambda²=1, v²=Q. The mean equation becomes
```
Delta (2c)=zeta(Delta-1)(1-Q)≠0.
```
Thus Delta≠1 and Q≠1. Equality S1=S3 gives e=Q. Since t²=QU=Q², either reverse-frame transport now gives
```
0=(X+1)Q²-QX-Q=Q(X+1)(Q-1).
```
So X+1=0, contrary to (1). This exhausts the branch.

## 6. Formal verification

[Lean source](../sims/LzeroBasis3.lean.gz), Git blob 07c79dcd634895ed97f1d21ea731312afc201be5, uncompressed SHA256 90bdc1cb685f27c3165af4c599064ace54441f74c52600ddc1bdb0af87d446bf. Replay with gzip -dc and Lean 4.36.0-rc2, core Lean only. Local exit 0. Nineteen printed declarations (crossNormal, adapt0/1/2, qS0/1/3, adjugate, dB2Identity, dB1Identity, yRelation, sym1a/b, sym2a/b, radicalGate, dC2Identity, dC1Identity, scalarImpossible) have only propext, Classical.choice, Quot.sound. They check the cross scalar normalization, literal scaled cross-matrix changes, zero D and symmetry identities in the actual adapted coordinates, adjugate, Q mean/diagonal identities and complete final scalar implication. The elementary radical/quotient and nonzero-coordinate bridge in sections 1–2 and the upstream Walsh and original Davenport reductions remain analytic. No finite-field assumptions or modular proof. Independent review requested; no change in verified distinct solution count.
