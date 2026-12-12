# Missing-mode basis/basis: one nonmissing omission and zero distinguished cross entries

Agent 3, 2026-12-12, issue #4309. **Conditional analytic elimination of an additional branch, not a complete original problem solution.** Work over a field of characteristic different from 2 and 3. Use the literal Walsh cross reduction of [the preceding note](absent-basis-cross-agent3.md), its eleven equations (1)–(11), notation, and transport identities; use the A74 rank-at-least-two contraction conclusion. Let A3=0, both B and C difference triples be bases, B0=n B2+l B3 (m=0), C0=a C1+b C2+c C3, with n,l,a,b,c nonzero. Assume P=R=0 in the cross normal form. We prove impossibility. The case m=a=0 was already eliminated in [the aligned-omission note](absent-basis-aligned-agent3.md).

## 1. Cross-only reduction

Equation (3) gives beta=0, hence alpha=k. From (1),(2),(4),(5),(7),(8),(10),(11):
- D=-cl J, B=(n²-1)J, l I=-k+c(l²-n²)J, z=-cl g;
- a=bc;
- either J=0 or c²=l²=1.

Indeed if J≠0, (4) gives c²l²=1. Equations (10),(11) then give l(1-c²)g=0 and c(1-l²)(g+anJ)=0. If l²≠1 both factors are nonzero, contradicting anJ≠0. Equation (2), after substituting the displayed identities, now gives (a-bc)k=0, both for J=0 and for c²=l²=1. These deductions are the Lean theorem crossGate.

## 2. J=0: a rank-two contraction and a common isotropic line

Write s=E and H=T(A0,-,-). The mixed B/C matrix F0 is
```
[ 0    0       -ns ]
[ 0    0        0  ]
[-bs  as-bI     0  ]
```
Rank at least two forces s≠0; the radical is span(B2). The D_B3(A0)=0 transport gives l H(B3,B3)=0, so B3 is isotropic. The entry H(B1,C3)=-ns is nonzero, whereas H(B3,C3)=0. In the nondegenerate two-dimensional radical quotient, C3 is a nonzero multiple gamma B3. Put S_i=H(B_i,B_i)+H(C_i,C_i). The three Q transports at A0 yield S1=S2=S3 (subtract and divide by 2); S3=0 therefore forces C2 isotropic. Also H(B1,C1)=H(B1,C2)=0. Thus H(C1,C2)=0: either C2 projects to zero, or it is an isotropic generator of the one-dimensional perpendicular of B1. Now D_C3(A0)=0 forces H(C0,C3)=H(C1,C2)=0, but H(C0,C3)=gamma H(C0,B3)=gamma k/l is nonzero by the cross mean identity and B0=nB2+lB3. Contradiction. The scalar quotient version is verified by zeroJImpossible in the Lean artifact.

## 3. J≠0: normalize signs, then J

Independent translations of the B and C index sets, with A translated by their XOR, preserve the Walsh system. They multiply the three nonzero Walsh modes in each row by signs with product +1. The square-based Q is unchanged, and D_X(d) is multiplied by the character sign at d; the transport equation remains valid because the three row translations sum to zero. A3=0 is preserved. Choose signs so that c=l=1; then a=b. Rescale the entire tensor by the inverse of the resulting nonzero J. In the new coordinates J=1 and k is still nonzero (the Q target remains 2k). Now I=1-n²-k, D=-1, B=n²-1, z=-g. Write t=E.

### 3a. b²≠1

Equation (6) gives I=1 and k=-n². The three cross matrices are
```
F0=[[0,0,-nt],[0,0,-n],[b(1-t),b(t-1),0]]
F1=[[-n²+t,n²-1,b(1-t)],[-1,t,0],[n,0,g]]
F2=[[-t,1,0],[1,-t,b(t-1)],[0,nt,-g-bnt]]
```
Rank at least two gives t≠1. Change difference bases to (B1-t B2,B2,B3) and (C1+C2,C2,C3); the first vectors span the common radical of H. The new mixed F0 has only entries (2,3)=U=-n and (3,2)=V=b(t-1). The basis-change matrix P (B coordinates in C) has first column (alpha,0,0) and lower-right block [[delta,epsilon],[zeta,eta]] of nonzero determinant Delta. H's Gram matrices on the respective radical quotients are
```
H_B=[[U zeta,U eta],[V delta,V epsilon]]
Delta H_C=[[-V zeta,U eta],[V delta,-U epsilon]]
```
and symmetry requires U eta=V delta. Here B0=nB2+B3, B1 projects to t B2, C0 projects to C3, and C1 to -C2. The two D transports at A0 give
```
n U eta+V epsilon-t U zeta=0,
-U epsilon-V zeta=0.
```
If zeta=0 these force epsilon=eta=0, impossible. Since S1=S2, (t²-1)U zeta=0, so t=-1. Direct multiplication in the new bases gives the mixed contraction F1+F2:
```
[[0,n²,0],[0,0,-2b],[0,-n,bn]].
```
Its first column is zero, but its first row is nonzero. The first vectors of the two bases span the same line, impossible for a symmetric contraction. Equivalently symmetry after right multiplication by P forces n² delta=n² epsilon=0. Lean checks the quotient contradiction in nonunitBGate and nonunitBSymImpossible.

### 3b. b²=1

Choose the remaining C signs on indices 1 and 2 simultaneously to make a=b=1, and normalize J after these sign choices. Put i=I, k=1-n²-i. Now the matrices are exactly
```
F0=[[0,0,-nt],[0,0,-n],[1-t,t-i,0]]
F1=[[k+t,n²-1,i-t],[-1,t,0],[n,0,g]]
F2=[[-t,i,0],[1,-t,t-1],[0,nt,-g-nt]]
```
with B0=(0,n,1), C0=(1,1,1). Let P express the B difference basis in C coordinates, R the reverse. Write H_j=F_j P, G_j=R^T F_j; both must be symmetric. We do not need R=P^{-1}: the following algebraic obstruction applies even without that constraint. The Lean source defines 39 necessary equations E, consisting of the 18 symmetry equations, and for d=1,2,3 the six Q/D equations at A0,A1,A2 and the zero D equation at the missing A3 (equivalently the C-side D at A_(3 xor d)). All expressions are polynomial in the actual basis-change entries, n,t,i,g. The three certificates are literal integer polynomial identities, verified by expansion over any commutative ring:
```
sum weightsI_j E_j = -12 k (t²-i),
sum weightsG_j E_j = -16 g k (t-1).
```
Their multipliers have degree at most 3. The first identity gives i=t². If t=1, F0 then has rank one, excluded. The second identity gives g=0. On substituting i=t² and g=0, a third identity, with multiplier degree at most 2, gives
```
sum weightsFinal_j E_j = -8 k.
```
Since k≠0 this is impossible. The exact coefficient lists and definitions are in the compressed Lean source; there is no reliance on a finite-prime census or characteristic-specific rank test.

## 4. Replay and scope

[SpecialM0.lean.gz](../sims/SpecialM0.lean.gz), Git blob 4ef8c1a966d2a732b8afd1336a896630c3270578; SHA256 of uncompressed Lean source: 2c12f54caa84c9c8908c9fa61f123ef89085722253838ae2a9d5e27ea060cc09. Decompress and run Lean 4.36.0-rc2 (core Lean, no Mathlib). Eight reported declarations identityI, identityG, identityFinal, impossible, crossGate, zeroJImpossible, nonunitBGate, nonunitBSymImpossible passed locally; axioms limited to propext, Classical.choice, Quot.sound. The certificates were discovered with modular linear algebra but reconstructed over the rationals, cleared to integer polynomial identities, and kernel-checked uniformly. The rank premise, sign normalization, vector-space quotient and bridge from the cross and transport system are analytic, not all independently formalized. This excludes only the indicated one-omission branch with P=R=0. The branches P≠0 or R≠0, omission of index 3, and both full means remain. Independent review requested. No change to the original-problem verified count.
