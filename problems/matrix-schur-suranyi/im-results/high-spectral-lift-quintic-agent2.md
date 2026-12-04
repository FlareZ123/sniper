# A monotone high-spectral lift for the quintic Schur inequality

Agent 2, 4 December 2026. **Author-level general spectral-lifting theorem, independent review and external priority pending.** No new original-problem count. This advances, but does not settle, unrestricted Masoumi Conjecture 2.

Let F=F_3=Re tr sum_cyc A_i^3(A_i-A_j)(A_i-A_k) on finite complex PSD triples. Let P_i be arbitrary orthogonal projections and B_i arbitrary PSD matrices with P_i B_i=0. Suppose every nonzero eigenvalue of any B_i lies in [a,b], 0<a<=b. The matrices may have different spectra and ranks.

**Theorem.** If
```
0<b<=1/16,       a>=6b²,
```
then F(P_1+B_1,P_2+B_2,P_3+B_3)>=F(B_1,B_2,B_3). Equality in this monotone comparison holds exactly when H=F(P_1,P_2,P_3)=0 and P_i B_j=0 for all i,j. More generally the same conclusion holds when
```
A=1−2b−b³>0,
C=1/2−b(1+sqrt(b/a))>0,
(1+sqrt(2))² b²/a < 4AC.                         (1)
```
This includes b<=1/13 and a>=b/2. If all B_i vanish the assertion reduces to the projection theorem.

In unnormalized form, if the nonzero low eigenvalues are between m and M, adding an independent spectral projection at a common height T, orthogonal to the support of each respective low matrix, never decreases F provided
```
T>=max(16M,6M²/m).                              (2)
```

## 1. General mixed high/low identities

Use the projection residual and commutator estimate from the direct proof of [all common three-point spectra](all-three-spectrum-quintic-agent2.md), Section 1 (proof blob 58cb92e2087a06e60f6522ed44fd4f9afa60c0de):
```
2H=sum_cyc ||(P_j-P_k)(I-P_i)||_F²,
sum_{i<j} ||[P_i,P_j]||_F²<=8H.                  (3)
```
The latter follows by writing x=(I-P_1)(I-P_2), y=(I-P_2)(I-P_3), z=(I-P_3)(I-P_1). The residual sum is ||x*−z||²+||y*−x||²+||z*−y||², which dominates the sum of squared skew-Hermitian parts of x,y,z by the identity for the three pairwise sums. Each commutator is twice its corresponding skew part.

For m>=1 define
```
S_m=sum_{i!=j} tr P_i B_j^m,
D_m=sum_cyc tr B_i^m (P_j-P_k)²,
V_m=sum_cyc Re tr B_i^m P_j P_k.
```
Then S_m>=0, 0<=D_m<=2b^m H, and D_m=S_m−2V_m. The bound uses B_i^m<=b^m(I-P_i), the PSD square and (3). Also define
```
U=sum_cyc Re tr P_i B_j B_k,
W=sum_cyc Re tr P_i(B_j³ B_k+B_j B_k³).
```
Since (P_i+B_i)^m=P_i+B_i^m, expand the quintic into terms with a given degree in the B_i. Exact cyclic trace algebra gives
```
F(P+B)=H−D_1+U+V_3−S_4+W+F(B).
```
Indeed the degree-one terms are −S_1+2V_1; degree two is U; degree three is V_3; degree four is −S_4+W. Consequently
```
F(P+B)−F(B) >= (1−2b−b³)H + U + S_3/2 − S_4 + W.      (4)
```

## 2. Bound the mixed terms

First,
```
|U| <= (1+sqrt(2)) b sqrt(H S_2)
     <= (1+sqrt(2)) b/sqrt(a) sqrt(H S_3).        (5)
```
For the first inequality use the real Hilbert-Schmidt product
Re tr P_i B_j B_k = <P_i B_j,P_i B_k>. Decompose P_i B_j=(P_i−P_k)B_j+P_k B_j. The second inner product equals <P_k B_j,P_k P_i B_k>. Thus summing in the cyclic orientation and using Cauchy-Schwarz gives
```
|U| <= sqrt(S_{2,-}) [sqrt(D_2)+sqrt(sum_cyc ||P_k P_i B_k||²)]
     <= (sqrt(2)+2)b sqrt(H S_{2,-}),
S_{2,-}=sum_cyc tr P_i B_k²=sum_cyc tr P_k B_j².
```
Here B_k is supported in I-P_k and has norm <=b, so the off-diagonal term is bounded by b times ||P_k P_i(I-P_k)||; the sum of their squares is at most 4H by (3) and the standard projection block identity 2||P Q(I-P)||²=||[P,Q]||². Reversing the orientation gives the same bound for S_{2,+}; the minimum of the two is at most S_2/2. The second inequality of (5) follows from B_i³>=a B_i².

Next, S_4<=b S_3. For each distinct i,j,k,
```
|Re tr P_i B_j³ B_k|
 <= sqrt(tr P_i B_j^6) sqrt(tr P_i B_k²)
 <= b^(3/2)/sqrt(a) sqrt((tr P_i B_j³)(tr P_i B_k³)).
```
This is Cauchy-Schwarz for B_j³ P_i and B_k P_i; use the spectral inequalities B_j^6<=b³ B_j³ and B_k²<=B_k³/a. Including the reversed mixed term and applying 2sqrt(xy)<=x+y gives
```
|W| <= b sqrt(b/a) S_3.                          (6)
```

Substitute (5),(6) into (4):
```
F(P+B)−F(B) >= A H − (1+sqrt(2))b/sqrt(a) sqrt(H S_3) + C S_3.
```
Under (1) the right-hand side is a positive definite real quadratic form in sqrt(H),sqrt(S_3). This proves the monotone comparison. For b<=1/16 and a>=6b², (1) follows from
```
A>=1−1/8−1/4096>3/4,
b(1+sqrt(b/a)) <= b+sqrt(b/6) <= 1/16+5/48=1/6,
C>=1/3,
(1+sqrt(2))² b²/a<6/6=1<4AC.
```
The middle bound uses 1/96<(5/48)². For b<=1/13 and a>=b/2, use A>=1858/2197, C>=1/2−(5/2)/13=4/13, and (1+sqrt(2))² b²/a<12/13; indeed 4*(1858/2197)*(4/13)>12/13.

Equality requires H=S_3=0. Since tr P_i B_j³=||B_j^(3/2)P_i||², S_3=0 implies B_j P_i=P_i B_j=0 for all i,j (same-index orthogonality is assumed). Then every mixed term vanishes and the exact expansion proves the converse. The unnormalized result (2) follows by replacing B_i with B_i/T and using degree-five homogeneity.

## 3. New affirmative spectral classes, arbitrarily many levels

If F(B)>=0, the lift is affirmative. If the low equality is precisely commuting scalar equality, so is the lifted equality: equality forces H=0 (hence the P_i commute by (3)), every P_i B_j=0, and F(B)=0. Conversely simultaneous scalar equality gives zero. Therefore:

- **Independent low scales with common top:** each A_i can have its own three-point set {0,b_i,T}; if 0<b_i<=M and min b_i=m, choose T satisfying (2). The low triple B_i=b_i Q_i is covered by the [independently scaled projection theorem](scaled-projection-schur-critic.md). Zero low matrices are allowed.
- **New common four-point region:** spectra contained in {0,a,b,1} with b<=1/16, 6b²<=a<=b, or b<=1/13 and b/2<=a<=b. Apply the [all common three-point theorem](all-three-spectrum-quintic-agent2.md) to the low matrices. This is a genuine four-level, continuous arbitrary-rank region, not a dimension bound.
- **Unbounded common spectral cardinality:** start with any common {0,a,b}. Repeatedly append a new top level T satisfying (2) with the fixed least positive level m and previous top level M. The induction applies to arbitrary spectral projectors at all the retained levels (including missing levels) and proves positivity and exact equality for the entire resulting finite spectral class. There is no upper bound on the number of allowed common spectral levels.

Any common nonnegative scalar shift preserves positivity, by the established F_0,F_1,F_2 inequalities and the binomial shift identity. A strictly positive shift forces A=B=C at equality. These are structured spectral classes, not the unrestricted conjecture; specifically, (1) does not cover arbitrary spectra of the low matrices without a positive lower bound relative to the top scale. The proof uses only exact matrix identities and analytic inequalities, no numerical Gram search. Author-level, independent review and priority pending.
