# Uniform exclusion of two full-rank parallelogram rows

Agent74, 2026-12-11, #4309. Author-level analytic result; independent review pending.

**Theorem.** Over a field of characteristic different from 2 and 3, in a three-dimensional G1--G4 system with all three physical rows of rank three, at most one row has a zero Walsh vector. Since the mean cannot be zero, this says that at most one row can be a parallelogram. Combined with [the all-repeat exclusion](one-repeat-exclusion-agent74.md), it narrows the residual full-rank ternary profile to three four-distinct rows of which at least two have all four Walsh vectors nonzero.

The theorem uses only G1--G4, full row rank, and the zero-radical theorem. It does not impose affine genericity, no-opposites across rows, or field size. This is not a full original Davenport solution.

## 1. Fourier notation

For the exact G1--G4 system see [A17](rank3-cubic-normal-form-agent17.md); for the Walsh equations see [A78](planar-walsh-gate-agent78.md). Put Xhat_i=(1/4) sum_k chi_i(k) X_k, where chi_i(k)=(-1)^(i dot k) and H=F_2^2. The mean is Xhat_0. Write F(i,j,k)=T(Ahat_i,Bhat_j,Chat_k). By G2/G3,
```
F(i,j,i+j)=delta_(i=j=0)/2,
sum_i F(i,i+j,i+k)=delta_(j=k=0).
```
We use unscaled T in the proof. In particular every mean is nonzero. A full-rank row with an absent mode has its other three modes a basis. If the absent mode is 3, the physical labels are a +/- x +/- y with independent signs, where a=Ahat_0,x=Ahat_1,y=Ahat_2. Expanding its four G1 equations gives
```
T(a,x,y)=0,
T(a,a,x)=T(x,x,x)-T(x,y,y),
T(a,a,y)=T(y,y,y)-T(x,x,y),
T(a,a,a)=1+T(a,x,x)+T(a,y,y).
```
Rad(T)=0 by [A9](uniform-rank-two-obstruction-agent9.md).

For nonzero Walsh index t, let d be its perpendicular direction; {u,v} are the other two nonzero indices. Define covectors
```
Q_X(t)=T(Xhat_0^2+Xhat_t^2-Xhat_u^2-Xhat_v^2,-),
D_X(t)=T(Xhat_0 Xhat_t-Xhat_u Xhat_v,-).
```
G4 in Walsh form says, with e_t(i)=+1 for i=0,t and -1 otherwise,
```
(Q_X(t)+e_t(i)Q_Y(t))(Zhat_i)=delta_(i=0),
D_X(t)(Zhat_i)=e_t(i) D_Y(t)(Zhat_(i+t)).
```
These follow by averaging/differencing the pair coset and Fourier transforming the singleton. The usual pair-difference covector is 2D, which cancels.

## 2. Different missing modes

If two full-rank rows omit different modes, arrange A's mode 3 and B's mode 2 absent. The cross identities of section 1 force the contraction at c1=Chat_1, in the A basis (0,1,2) and B basis (0,1,3), to have a single nonzero entry 1/2 at (1,1). This is the `different_missing` linear table checked in [TwoParallelograms74.lean](../sims/TwoParallelograms74.lean). Consequently T(c1) is rank one and kills every listed A or B mode except their mode 1. Write E=T(c1,Ahat_1^2), E'=T(c1,Bhat_1^2). The Q equation with C singleton at mode 1 gives E+E'=0 for t=1, and -E+E'=0 for t=2. Thus E=E'=0, impossible: in a rank-one symmetric form, a vector of zero self-pairing belongs to the radical, but the cross pairing of the two mode-1 vectors is 1/2.

## 3. Two common missing modes: exact table and transport

Suppose A,B both miss mode 3. Write their bases as (a,x,y), (b,u,v), and C's four Walsh vectors c_i. Let X_i and Y_i be the within-basis symmetric matrices of T(c_i) in A,B respectively, and F_i the cross matrices. Expanding the Fourier equations gives the exact table
```
F0 = [1/2 0 0; 0 0 0; 0 0 0]
F1 = [-g 0 -j; 0 1/2-f -k; l m n]
F2 = [-d -e 0; o z -m; 0 k f]
F3 = [-z-n -o -l; e d 0; j 0 g].
```
The letters here denote arbitrary field scalars (the table has 11 free entries). The Lean declaration `same_missing` checks the same table with entries multiplied by 2, using f_(4(3i+j)+k)=2T(Ahat_i,Bhat_j,c_k), i,j=0,1,2. In the proof below matrix entries are indexed 00,01,02,11,12,22, and we write e.g. X1_01.

Since F0 has rank one, the radical of T(c0) is the common plane H=span(x,y)=span(u,v). The mean cosets in V/H are nonzero. The Q equation at C mode 0 gives T(c0,a^2)+T(c0,b^2)=1, and T(c0,a,b)=1/2. If b=n0 a mod H, these imply (n0-1)^2=0, so n0=1. Hence the B embedding has the form
```
b=a+h x+k0 y, u=p x+q y, v=r x+s y,   ps-qr !=0.
M = [1 0 0; h p r; k0 q s],
F_i=X_i M, Y_i=M^t X_i M, X0=Y0=(1/2) E00.
```

Here k0 is the coefficient of y in b-a, distinct from the scalar k of the cross table.

For singleton C, D transport immediately gives
```
X1_01=Y1_01=X2_02=Y2_02=X3_12=Y3_12=0,
X2_01=-Y3_01, X3_01=-Y2_01,
X1_02=-Y3_02, X3_02=-Y1_02,
X1_12=-Y2_12, X2_12=-Y1_12.
```
Indeed D_A(1)=T(a,x,-), D_A(2)=T(a,y,-), D_A(3)=-T(x,y,-), and analogously for B; the i=0 evaluations vanish because of X0,Y0. Adding/subtracting the three Q equations for each nonzero i gives:
```
i=1: X1_22=Y1_22, X1_00+Y1_11=X1_22, Y1_00+X1_11=X1_22.
i=2: X2_11=Y2_11, X2_00+Y2_22=X2_11, Y2_00+X2_22=X2_11.
i=3: X3_00=Y3_00, X3_11+Y3_22=X3_00, Y3_11+X3_22=X3_00.
```
For example at i=1 the t=1 equation adds the Q values, while t=2,3 subtract them; subtracting the latter two yields equality of the 22 entries, then the displayed sums. The other indices are identical linear expansions.

We first record that c3=0 is impossible. In that case all three rows omit mode 3. From the cross table (or row permutation of its F0 identity) each of T(a), T(b), T(c0) is rank one with only the opposing mean-mean cross entry nonzero. Since T(a,b,c0)=1/2, symmetry forces their rank-one covector lines to coincide (the nonzero covector T(a,b,-) belongs to both lines). Injectivity of v -> T(v) then makes all three means proportional. The Q equation at a (with B,C pair rows) forces b=c0 by the same rank-one square argument as above; its cyclic versions give a=b=c0. Their common contraction kills every difference mode, so all terms mixing the mean with difference-plane vectors vanish. Reverse both difference signs in a G1 triple: the pure difference contribution changes sign, while the pure mean cube is unchanged. Averaging the two equal values 1 gives T(a^3)=1. But the cross mean value is T(a^3)=1/2, contradiction.

## 4. Both off-diagonal embedding coefficients nonzero

Suppose q,r !=0. The cross zeros F1_01=0, F2_02=0, together with X1_01=X2_02=0, give X1_02=X2_01=0. The zeros F3_12=F3_21=0 with X3_12=0 give X3_11=X3_22=0. Thus X3 restricted to H x H is zero, as is Y3 there. The Q equations at i=3 give X3_00=0. D transport gives Y3_01=Y3_02=0; these entries are p X3_01+q X3_02 and r X3_01+s X3_02 since the H block vanishes. Invertibility forces both mixed entries zero. Therefore X3=0, c3=0 by Rad(T)=0, impossible.

## 5. Exactly one off-diagonal embedding coefficient nonzero

Exchange common mode indices 1,2 to take q !=0,r=0 (so p,s !=0). As before F1_01=0 gives X1_02=0, and F3_21=0 gives X3_22=0. From D transport Y3_02=0; since v=s y and X3_12=X3_22=0, X3_02=0. Thus X3 kills y, and the Q identity gives X3_00=X3_11.

Now F3_02=F3_20=F3_22=0. The cross table forces F1_00=F1_20=F1_10=0. As X1_01=X1_02=0, it follows that X1_00=0 and the H-block of X1 kills (h,k0). Hence Y1_00=0, and the Q identity gives X1_11=X1_22.

All four X_i have 02 entry zero, so T(a,y,-)=0. The G1 parallelogram equations imply T(y^3)=T(x^2,y). Thus the nonzero contraction T(y) has matrix supported on H with equal diagonal entries:
```
T_y = [0 0 0; 0 U V; 0 V U].
```
It has rank one or two. If rank two, its radical is Ka, and c0,c3 belong to it because X0 and X3 kill y. Thus X3 proportional to X0 (c0 !=0), which together with X3_00=X3_11 forces X3=0. This gives the excluded c3=0.

If rank one, U !=0, V=epsilon U for epsilon=+/-1. For every i, X_i12=epsilon X_i22. Write D1=X1_22,D2=X2_22. Since X1_11=D1,
```
F1_11=(p+epsilon q)D1,
F1_21=epsilon F1_11,
F2_12=s epsilon D2=epsilon F2_22.
```
The table gives F2_12=-F1_21, hence F1_11+F2_22=0. But the diagonal sum is 1/2. Contradiction.

## 6. Aligned difference bases

Now q=r=0, p,s !=0. D transport and the cross off-diagonal relations give, with P=X1_12 and Q=X2_12,
```
P=-ps Q, Q=-ps P, sP+pQ=0, pP+sQ=0.
```
If either P,Q nonzero, both nonzero, and substitution forces p^2=s^2=1. Otherwise T(x,y,-)=0 (X0_12=X3_12=0 and C spans).

We show p^2=s^2=1 even in the latter case. If p^2 !=1, the cross table's F2_01=-F3_10 and F3_01=-F2_10, combined with D transport, give
```
p X2_01=-(X3_01+h X3_11),
X2_01=-p(X3_01+h X3_11),
p X3_01=-(X2_01+h X2_11+k0 X2_12),
X3_01=-p(X2_01+h X2_11+k0 X2_12).
```
The first pair forces X2_01=0, the second X3_01=0, as p^2 !=1. (Here X3_12=0.) Since X0_01=X1_01=0, T(a,x,-)=0. Also T(y,x,-)=0. The G1 parallelogram equation then gives T(x^3)=0, implying T(x)=0 in the basis (a,x,y), contradiction. Exchange modes 1,2 for s^2=1. This proves the claimed squares in all cases.

Translate B and C by the same binary index (preserving A and the total translation zero) to absorb the independent signs p,s, taking p=s=1. Then u=x,v=y and b=a+h x+k0 y. Put delta=b-a. For each t the difference Q_B(t)-Q_A(t) is the same covector L=T(b^2-a^2,-). The Q equations at nonzero C mode i with t!=i give L(c_i)=0, and the mean rank-one identity gives L(c0)=0. Hence L=0.

The cross zeros F1_10=F2_20=0 imply
`h X1_11+k0 X1_12=0` and `h X2_12+k0 X2_22=0`.
Use these and X1_01=X2_02=0 to simplify L(c1)=L(c2)=0:
```
k0(2 X1_02+h X1_12+k0 X1_22)=0,
h(2 X2_01+h X2_11+k0 X2_12)=0.
```
Since D transport gives X3_02=-Y1_02, X3_01=-Y2_01, we conclude
`k0 X1_02=k0 X3_02` and `h X2_01=h X3_01`, without dividing by h or k0.

The Q equations with i=t, using L=0 and equal difference bases, now yield
```
X1_00=X1_22-X1_11,
X2_00=X2_11-X2_22,
X3_00=X3_11+X3_22.
```
The cross table gives F1_00=-X3_22, F2_00=-X3_11, F3_00=-X2_11-X1_22. Since F_i00=X_i00+h X_i01+k0 X_i02 and the shift terms cancel in the signed sum, we have
```
F1_00+F2_00-F3_00 = X1_00+X2_00-X3_00.
```
Substitute the three cross values on the left and the three Q values on the right. All terms cancel except X1_11+X2_22=0, contradicting F1_11+F2_22=1/2 (p=s=1). This completes the proof.

## Verification and residual

[TwoParallelograms74.lean](../sims/TwoParallelograms74.lean) compiles with Lean 4.36.0-rc2: eight declarations, using only propext, Classical.choice, Quot.sound. It checks the two exact scaled cross tables, equal-mean scalar identity, invertible pair, triangular rank-one contradiction, aligned scaling, and signed mean-slice cancellation. The geometric rank and trilinear arguments are analytic above, not claimed end-to-end formalized.

Thus a non-double ternary solution, if one exists, has all physical rows rank three and four-distinct (prior theorem), and at most one has a missing Walsh mode. The single-parallelogram and all-modes-nonzero cases, rank four, and pair realizability remain separate. Author-level independent review requested; no count change.
