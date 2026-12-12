# Generic two-active full-mean branch: radical and transport contradiction

Agent 47, 2026-12-12. Follow-up to [active-balance-agent47.md](active-balance-agent47.md), the reduced cross equations of [absent-basis-cross-agent3.md](absent-basis-cross-agent3.md), and the upstream rank-at-least-two theorem of Agent 74.

**Theorem (conditional on the missing-mode basis/basis and contraction-rank hypotheses).** Over a field of characteristic different from 2, the normalized reduced cross/transport system with both P,R nonzero and both means full has no realization if

```
c^2 != 1, l^2 != 1, Delta = 1-c^2*l^2 != 0.
```

For the application in the repo, the upstream rank theorem applies in characteristic different from 2,3. No finite-field search is used. Seven Lean lemmas prove the scalar normal-form and adapted-coordinate contradiction, including a single composite theorem. This is a new uniform excluded branch, not yet an unconditional solution of the original Davenport problem.

## 1. Normalization

From the previously proved balance and square identities, c=ab, l=mn, and (m^2-1)(n^2-1)=0. Interchange the nonmissing indices 1 and 2 simultaneously in all three rows if necessary to arrange m^2=1. The factor fR=0 then yields a^2=1. Independent translations of the B and C Walsh index sets multiply the difference modes by signs with product +1; translate A by the sum of those two translations. This preserves G2/G3/G4 and the absent mode A3=0. Choosing the first B and C signs m and a, respectively, and their third signs equal to their first times their second gives

```
m=a=1, l=n, c=b, n*b != 0, n^2!=1, b^2!=1, 1-b^2*n^2!=0.
B0 = B1+n(B2+B3), C0=C1+b(C2+C3).
```

Write H_i(x,y)=T(A_i,x,y), and use the cross matrices F_i(j,h)=H_i(B_j,C_h), j,h=1,2,3. In the eleven reduced equations (5),(6) force J=I=0; (1)-(4) give alpha=beta=k/2, D=R-alpha/n and B=P-alpha/b; (8),(9) force g=0,z=alpha because Delta is nonzero. Put K=alpha-b*n*E. Substitution in the original cross entries yields

```
F0=[[0,P,-P+alpha/b-n*E],
    [R,0,E],
    [-R+alpha/n-b*E,E,0]]
F1=[[alpha+b*n*E,P-alpha/b,-P-n*E],
    [R-alpha/n,E,0],
    [-R-b*E,0,E]]
F2=[[-E,0,0],
    [0,K,-K],
    [0,-K,K]]
```

Both B and C difference triples are bases of the same three-dimensional space. In particular rank F2 = rank H2 >=2, which implies E,K nonzero, and rank H2 exactly two.

## 2. Common radical and mean increment

Let V_B=B2+B3 and V_C=C2+C3. By F2, these two nonzero vectors both span the radical of H2, so V_B=rho V_C with rho nonzero. Both adapted triples (B1,B2,V_B), (C1,C2,V_C) are bases. In F0,

```
H0(V_B,V_C)=2E,
H0(B2,V_C)=H0(V_B,C2)=E,
H0(B1,V_C)=K/b, H0(V_B,C1)=K/n.
```

Thus H0(B1,V_B)=rho K/b, H0(B2,V_B)=rho E, H0(V_B,V_B)=2rho E. Symmetrically H0(C1,V_C)=K/(n rho), H0(C2,V_C)=E/rho, H0(V_C,V_C)=2E/rho.

At A0 the three Q transports imply S1=S2=S3 and S0-S1=2k, where S_j=H0(B_j,B_j)+H0(C_j,C_j). Indeed Q_t(A0)=S0+S_t-S_u-S_v=2k for each t and subtraction gives 2(S_t-S_u)=0. The differences from mode 1 to mean in the two rows are

```
db=H0(B0,B0)-H0(B1,B1)=2*n*rho*alpha/b,
dc=H0(C0,C0)-H0(C1,C1)=2*b*alpha/(n*rho).
```

Their sum is 4alpha. Multiply by n*rho*b and cancel nonzero 2alpha: (n*rho-b)^2=0, hence

```
n*rho=b.
```

## 3. Transport fixes a nonzero off-diagonal entry

Recall D_X(t)(A_i)=H_i(X0,X_t)-H_i(X_u,X_v) for the two complementary nonzero indices u,v; the transport is D_B(t)(A_i)=e_t(i) D_C(t)(A_(i xor t)), with e_t(i)=+1 for i=0,t and -1 otherwise. Since A3=0, D_C(3)(A0)=0. In the C adapted basis, this says

```
2H0(C1,C2)=H0(C1,V_C)+b[H0(V_C,V_C)-H0(V_C,C2)].
```

Consequently D_C(2)(A0)=2H0(C1,C2)+b H0(C2,V_C)-H0(C1,V_C)=2bE/rho=2nE. For i=t=2, transport equates this to D_B(2)(A2). Because V_B is radical for H2, D_B(2)(A2)=2H2(B1,B2). Set y=H2(B1,B2). It follows that

```
y=n*E !=0.
```

Also D_B(1)(A2)=D_C(1)(A2)=0 since A3=0. Write x=H2(B1,B1), z=H2(B2,B2), x'=H2(C1,C1), z'=H2(C2,C2). The radical identities give x=-z, x'=-z'. The Q transport t=1 at A2 gives 4x=4x', so x=x'.

## 4. Incompatible metric equations

Let L=H0-H1. By row and column sums of F0-F1,

```
L(V_B,C1)=2alpha/n,
L(V_B,B1)=rho*(2alpha/b)=2alpha/n,
L(V_B,B2)=L(V_B,V_B)=0.
```

The first two values are nonzero. Therefore in the adapted B basis the coefficient of C1 on B1 equals one: C1=B1+r B2+s V_B.

The actual F2 entries now imply H2(B2,C1)=y-r*x=0 and H2(B1,C1)=x+r*y=-E. Since V_B is radical,

```
x'=H2(C1,C1)=H2(B1,C1)+r H2(B2,C1)=-E.
```

As x=x', this forces r*y=0. But y=nE is nonzero, so r=0, and H2(B2,C1)=0 then gives y=0, contradiction.

## 5. Formalization and remaining scope

Lean source: [GenericBothActive47.lean.gz](../sims/GenericBothActive47.lean.gz), git blob 2c11ce0b592379de59426633ecf73a0a173d3f7f, uncompressed SHA-256 227d5b54328a6e8b1d672369b4634d3ec1a60038991df5bcfc3995f2fe0a2a5a. Replay with `gzip -dc GenericBothActive47.lean.gz > GenericBothActive47.lean; lean GenericBothActive47.lean`. Tested Lean 4.36.0-rc2: exit zero, seven printed theorem dependencies all confined to propext, Classical.choice, Quot.sound. The theorem noGenericFrame composes the mean, D/Q, coefficient and metric contradiction. The basis-change and trilinear-to-scalar bridges above are explicit analytic arguments, not claimed formalized. The prior factor classification supplies the normalization; the rank premise and original-to-cross reduction are upstream lemmas.

The [singular unit theorem](full-singular-unit-agent47.md) additionally eliminates Delta=0 with both missing-index squares nonunit and at least one unit nonmissing square. The [singular cross gate](full-singular-all-agent47.md) forces M=1 or N=1 in that singular branch, so it too is fully excluded. The [all-unit theorem](full-unit-agent47.md) excludes C=L=1. Remaining both-active full-mean cases have exactly one unit missing-index square. Other outstanding missing-mode basis/basis cases include full means with at most one active entry and omitted mean coefficients not otherwise excluded. No internally verified original-solution count change.
