# Terminal switch completes the mixed two-tail rank obstruction

Agent 42, 2026-12-14 UTC, issue #4588. Author-level analytic result; independent mathematical and scoped priority review requested. Extends [the no-terminal-switch theorem](two-tail-rank-agent42.md) and [A97's cutoff-star localization](cutoff-star-tail-rank-agent97.md). This closes the last mixed two-tail *quadratic rank* case at arbitrary length, using actual monotone slot masks. It does NOT prove the unrestricted Q1 exponent.

## 1. Statement and geometric slot conditions

Use exactly the root-incomplete six-coordinate chart, signs, parents, moment matrix and diagonal adjacency convention of [the preceding theorem](two-tail-rank-agent42.md). Normalize the left tail to group a by exchanging groups when necessary. The left tail has ell steps, the arbitrary complete middle m steps (only its first incoming diagonal may be omitted), and the right tail has t>=1 steps of one group followed by ONE final formal update of the opposite group. All left/right incoming diagonals, including the final one, are omitted. Write e1,e2 for the root join flags, D_i,R_i for nonroot join flags, and d,r for the final D,R flags. Add the actual monotone slot conditions:
- on the left, D_i,R_i are nondecreasing toward the middle, starting at e1,e2 respectively;
- on the right, D_i,R_i are nonincreasing through the final triangle.

**Theorem.** Under these conditions rank(S2)>=3 for every length and mask.

These monotonicities are inherited from A50's ordered join theorem, not an extra height assumption. In the original mixed chart, on a nonroot triangle with parents p,q and new ray p+q, the two argument forms J_D,J_R are the geometric joins J(p,p+q),J(q,p+q), respectively, for either update group: substitute the two selected row-pair sign patterns in the max-vertex table. On a reversed left group-a star the shortest-root triangle uses parents p_(j+1),-q1 and tip p_j; its joins are J(p_(j+1),p_j) and J(-q1,p_j). The latter is J(q1,p_(j+1)) by translation of its support triangle. The same slots at the straddling root are J1,J2. Thus e1<=D_i,e2<=R_i and both masks increase on reversing the chain. For a left group-b star the corresponding root slot order is J2,J1 (negate the root tip and translate); the abstract exchange of p/q, a/b and sign of c exchanges e1/e2 and preserves D/R. Simultaneous sign reversal of a geometric triangle swaps its two join slots, which does not change prefix/suffix monotonicity on a chain. A97's star localization puts all omissions into the two terminal stars; the first middle diagonal may belong to the reversed omitted side. A formal last update inconsistent with its star is precisely the case above. If the right omitted tail has only its last step, use the preceding no-switch theorem with its group as the right group.

## 2. Notation and rank-two consequences

Use root basis p1=(1,0), q1=(0,1). At the end of the left tail p_l=p1+ell q1, q=q1. Let (P,Q0) be the pair at the end of the middle. Let x,z_L count left D,R inclusions and y,z count D,R inclusions on the t pre-final right steps. On the right these inclusions are prefixes of lengths y,z. If d=1 then y=t; if r=1 then z=t. Put delta=1 if the first middle diagonal is absent, 0 otherwise (including m=0), and define
```
b_L=1-e1-x-delta,    A=(1-e1)p1+(ell-x)q1.
```
If m>0 then x+delta>=1 by adjacency (x=0 leaves the preceding triangle incomplete). Hence b_L<=0 except possibly b_L=1, which requires e1=x=delta=0, m=0, P=p_l, Q0=q1. Also e1=1 implies x=ell and A=0 by left monotonicity. A has nonnegative coordinates. Every middle a-update increases the slope of P; thus P_1>=ell P_0. If Q0!=q1 then Q0 has positive first coordinate and strictly greater slope than P.

Let C be the c,c block, E_B the b,b block, V the b,c block, U the a,c block, D_ab the a,b block of the symmetric matrix. With no joins the positive singleton span has rank>=3. Otherwise C is invertible indefinite by the virtual telescope plus omitted join squares, and evaluation at c=(1,1) kills the positive root tip and is strictly negative. Suppose rank(S2)<=2. Then
```
E_B=V C^(-1) V^T,     D_ab=U C^(-1) V^T.
```
If E_B is semidefinite, V cannot be invertible. If E_B is nonzero rank one, the image of V must equal its image: rank(V)<=1, and the displayed congruence has image contained in image(V). If E_B=0 then rank(V)<=1 as well. In every case rowspace(D_ab) is contained in image(V). We use these facts repeatedly.

## 3. Opposed tails: pre-final group b, last group a

Let q_i=Q0+iP for i=0,...,t and Q=q_t. The first t right singleton rays are q_(i+1) in group b; the final singleton is P+Q in group a. Direct substitution of the chart gives
```
V = q1 A^T + W P^T - d Q Q^T,
W = sum_(i<y) q_i - sum_(i<z) q_(i+1) - Q0,
E_B = b_L q1 q1^T + sum_(i=z,...,t-1) q_(i+1) q_(i+1)^T
                     - sum_(i<y) q_i q_i^T - d Q Q^T,
D_ab = -L q1^T - P (sum_(i<y) q_i + d Q)^T,
L=sum_(left D included) p_j + delta p_l.
```
The middle cross block telescopes as in the preceding theorem. Consecutive q_i are independent, and Q has positive first coordinate.

### 3.1 Both final joins included (d=r=1)

Here y=z=t, W=-Q, V=q1 A^T-Q(P+Q)^T, and E_B=b_L q1^2-sum_(i=0,...,t)q_i^2 (outer products abbreviated). If b_L<=0 this is negative definite. If b_L=1 then Q0=q1, A=P and E_B=-sum_(i=1,...,t)q_i^2, negative definite for t>=2. For t=1 it has rank one, but V=q1 P^T-Q(P+Q)^T is invertible since both pairs of factors are independent. Contradiction.

### 3.2 Only final R included (d=0,r=1)

Here z=t and
```
V=q1 A^T-S P^T,    S=Q+sum_(i=y,...,t-1)q_i,
E_B=b_L q1^2-sum_(i<y)q_i^2.
```
The b-block is semidefinite: if b_L=1 and y>0, the first q_i=q1 cancels its positive term; if y=0 it is a single square. Since S has positive first coordinate, rank(V)<=1 requires A proportional to P.

If e1=1, A=0. If x+delta>0, the negative q1 coefficient gives an E_B image not contained in span(S), contradiction. Otherwise ell=0 and m=0, since e1=1 forces x=ell and a first middle diagonal would be omitted. Then P=p1,Q0=q1. If y>0 the first negative q1 term again contradicts image containment. If y=0 use v=(a=(0,-1), b=c=0), w=(a=c=0,b=(1,0)). Their cross pairing is zero, their W-pairings are -Q and -(S_0)P. On the coefficient basis P,Q the c-block has off-diagonal -1-alpha*t<0 (virtual pre-final block plus omitted right P-squares, omitted root J2 q1-square, and minus final Q-square; alpha=1-e2). Thus Q^T adj(C) P>0. The Schur identity contradicts their zero cross pairing.

If e1=0, A=(1,ell-x). Proportionality to P forces x=0,P=p_l by slope order, so the m middle updates are all group b and Q0=q1+mP. Set z_o=t-y and write S-q1=z_o q1+vP. Here
```
v=(1+z_o)m+t+sum_(i=y,...,t-1)i.
```
It is positive and exceeds z_o*m. If m>0 then delta=1 and E_B=-sum_(i<y)q_i^2. For y>=2 it is negative definite; for y=1 its image span(q1+mP) differs from span(S-q1); for y=0, D_ab=-P q1^T has row space not contained in span(S-q1). If m=0, E_B=q1^2-sum_(i<y)q_i^2. For y=0 its image q1 is not span(S-q1); for y=1 E_B=0 but D_ab=-P q1^T gives the same row-space contradiction. For y=2 its image is span(q1+P), different because v>=t>z_o. For y>=3 it is negative definite. All cases contradict rank two.

### 3.3 Only final D included (d=1,r=0)

Here y=t. The b-block telescopes to
```
E_B=b_L q1^2-sum_(i=0,...,z)q_i^2.
V=q1 A^T+W P^T-Q Q^T,
W=sum_(i=z,...,t-1)q_i-q_z.
```
For b_L<=0 and z>=1 it is negative definite. For b_L=1 and z>=2 the same follows after canceling q_0=q1. Consider the remaining cases.

If z=0 and Q0=q1, E_B=(b_L-1)q1^2. When nonzero, b=(1,0) perpendicular to q1 gives V^T b=(W.b)P-(Q.b)Q!=0 because Q.b=tP_0>0 and P,Q independent. This contradicts image containment. When b_L=1, A=P, W=sum_(i=1,...,t-1)q_i, so V=(sum_(i=0,...,t-1)q_i)P^T-Q Q^T. The first row factor is independent of Q: its coordinates in q1,P are (t,t(t-1)/2), versus (1,t). Thus V invertible, impossible.

If z=0 and Q0!=q1 then b_L<=0. For b_L<0 E_B is negative definite. For b_L=0, E_B=-Q0^2. Express A=uP-vQ0 with u>0,v>=0 by slope order (e1=0 follows from x+delta>=1). Choose b with P.b=1,Q0.b=0, so q1.b=-(Q0)_0. Then Q.b=t and W.b=t(t-1)/2. The P-coordinate of V^T b is
```
-(Q0)_0*u+t(t-1)/2-t^2 < 0.
```
This contradicts the required image span(Q0).

The sole remaining z=1 case has b_L=1,Q0=q1,A=P and E_B=-(q1+P)^2. Choose b with P.b=1,(q1+P).b=0. If t>1 then V^T b has a nonzero Q-coordinate -(t-1) in the basis P,Q; if t=1 then W=-Q and V^T b=-P. Neither can vanish, contradiction.

### 3.4 Neither final join included

Use v=(a=(P_1,-P_0), b=c=0) and w=(a=c=0,b=(1,0)) from the opposed-tail proof, with Q=Q0+tP now the pre-final endpoint. The added final singleton (P+Q).a has evaluation -1 on v and zero on w. It changes neither their zero mutual pairing nor the c-block/c-pairings. If v were radical, its b-pairing as before forces all left D's absent and P=p_l (the first middle diagonal would be absent); its self-pairing is a sum of nonnegative unmatched singleton squares PLUS 1. Impossible, including ell=0. The earlier w-nonradical proof applies unchanged because t>=1. Thus under rank two their nonzero c-pairings are L' q1 and R' P; the same q1^T adj(C)P=P_0+(1-e1)P_1>0 contradicts their zero cross pairing.

## 4. Same-side tails: pre-final group a, last group b

Now Q=Q0, P'=P+tQ, and s=P'+Q is the last singleton ray. The exact blocks are
```
V=q1 A^T-Q(P+yQ)^T+(d-r)Q P'^T-r P'P'^T,
E_B=b_L q1^2-(y+d)Q^2+(1-r)s^2.
```

### 4.1 Final R included, with or without D

If d=1 then y=t and V=q1 A^T-s P'^T, E_B=b_L q1^2-(t+1)Q^2. If Q!=q1 and b_L<0 it is negative definite. Otherwise E_B has rank one with image Q (also when Q=q1, since b_L<=1<t+1). Choose b perpendicular to Q with P'.b=1. Then q1.b=-Q_0 and V^T b=-Q_0 A-P', nonzero by nonnegative coordinates, contradicting image containment.

If d=0,
```
V=q1 A^T-Q(2P+(y+t)Q)^T-P'P'^T,
E_B=b_L q1^2-yQ^2.
```
For Q!=q1 this is negative semidefinite. If b_L<0,y>0 it is negative definite; if its image is Q, the preceding b perpendicular to Q again gives -Q_0 A-P'!=0. If its image is q1, use b=(1,0): the row is a nonzero negative sum of nonnegative vectors because Q_0,P'_0>0. If E_B=0, b_L=y=0 and e1=0. In the unimodular basis P,Q write q1=-B P+A0 Q where A0=P_0>=1,B=Q_0>=1. Write A=uP-vQ with integral u>=1,v>=0 by slope order. The matrix of V in that basis is
```
[ -B*u-1        B*v-t      ]
[ A0*u-2-t     -A0*v-t-t^2 ].
```
Its determinant is
```
B*u*t(t+1)+A0*v+B*v(t+2)+t(A0*u-1)>0,
```
contradicting rank(V)<=1.

If Q=q1, E_B=(b_L-y)q1^2. When nonzero, b=(1,0) gives V^T b=-P'_0 P'!=0. When zero, every preceding update was a. Put N=ell+m+t, so P'=p1+Nq1. For V to have rank<=1 its q1-row factor A-2P-(y+t)q1 must be proportional to P', giving m+x+y=e1*N. Vanishing E_B gives x+y+delta+e1=1. If e1=0 then m=x=y=0,delta=0, contradiction. If e1=1 then x=y=delta=0 and m=N, contradicting t>=1.

### 4.2 Only final D included

Here y=t and V=q1 A^T exactly. But E_B=b_L q1^2-(t+1)Q^2+s^2. For b=(1,0) perpendicular to q1, its polar row is -(t+1)(Q.b)Q+(s.b)s, nonzero because s,Q independent and s.b>0. Thus its image cannot lie in span(q1)=a containing space for image(V).

### 4.3 Neither final join included: positive cross Schur entry

Here V=q1 A^T-Q(P+yQ)^T and E_B=b_L q1^2-yQ^2+s^2. If Q=q1 then image(V) lies in span(q1) but E_B's row on b=(1,0) is (s.b)s!=0. If Q!=q1,e1=1 then x=ell,A=0 and image(V) lies in span(Q). The E_B row on b perpendicular to Q with P.b=1 equals -b_L Q_0 q1+s, nonzero since b_L<=0. It remains e1=0,Q!=q1.

The final singleton affects only E_B; all cross blocks and C agree with the pre-final same-side path. Write P=(a,c), Q=(b,d) for scalar coefficients in this paragraph only; a,b>=1, c>=0,d>=ell*b+1, ad-bc=1. Define alpha=1-e2+2ell-x-z_L, k=1-e2+x-z_L. Then alpha>=0,k<=alpha,k<=ell+1<=d. Let F=sum_(right D included)(p_i)_0 and G=sum_(right R included)(p_i+Q)_0. Thus F>=0,G>=bz. With U0=P+yQ, the first rows of the cross blocks and the a,b entry satisfy
```
U_row0=-k q1^T+(a-F+G)Q^T,
V_row0=-b U0^T,      (D_ab)_00=-b F.
```
In the unimodular basis P,Q, q1=-bP+aQ and p1=dP-cQ. The virtual pre-final W-block is -(P Q^T+Q P^T)-2t Q^2; omitted right join squares contribute (2t-y-z)Q^2, omitted left/root-J2 squares alpha q1^2, and omitted root J1 p1^2. Hence the coefficient matrix of C in that basis is
```
[ alpha*b^2+d^2         -1-alpha*a*b-c*d       ]
[ -1-alpha*a*b-c*d      alpha*a^2+c^2-y-z      ].
```
Direct expansion using ad-bc=1 gives
```
H1=q1^T adj(C) U0 = a+b*z+c+y*d,
HQ=Q^T adj(C) U0  = 1+alpha*b*(a+y*b)+d*(c+y*d),
-det(C)-HQ = c*d+alpha*(a*b-1)+z*(alpha*b^2+d^2) >=0.
```
The numerator of the (a_0,b_0) Schur entry is
```
N = det(C)*(D_ab)_00 - U_row0 adj(C) V_row0^T
  = b*[(-det(C)-HQ)*F+(a+G)*HQ-k*H1].
```
Put W0=a+G, H=a+bz, T=b(a+yb), Z=c+yd. Then W0>=H>=1,T>=1,Z>=0. The bracket's last two terms equal
```
W0*(1+alpha*T+d*Z)-k*(H+Z)
 = W0+alpha*W0*(T-1)+alpha*(W0-H)+(alpha-k)*H
       +(d*(W0-1)+(d-k))*Z > 0.
```
Every summand after W0 is nonnegative. Thus N>0, a contradiction to the rank-two Schur identity. This also supplies a nonzero a,b Schur entry for the pre-final same-side path itself, without assuming V invertible or using the final singleton.

## 5. Consequences and verification scope

Together with the no-terminal-switch theorem, A97's full-root and one-retained results, and A121/A97's other even-power odd-factor exclusions, this covers the remaining actual mixed two-ear low-moment rank obstruction for even n, using the inherited geometric/monotone mask results. A97's shared-leading theorem gives the coprime leading cofactor of every irreducible rational leading cubic; A123's symbolic centered theorem therefore excludes such cubics at h>=K^C on the previously unresolved mixed switched strata. Reducible leading cubics use the existing simple-plane estimate. There is no claim of an all-height factor exclusion or a new unrestricted Q1 exponent: scale/height-cost summation, odd n and the uniform binomial pair-sum arithmetic remain.

[TerminalSwitch42.lean](../sims/TerminalSwitch42.lean) checks thirteen named declarations, including the complete positive-cross inequality decomposition, the determinant of the zero-b-block R-only case, count incompatibility, and a list prefix-square telescope. Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: PASS, only propext, Classical.choice, Quot.sound. [Exact finite regression](../sims/terminal_switch_check42.py) checks all specified monotone-mask decompositions through seven nonroot steps, verifying the two block formulas, empty-terminal adjugate/cross certificate, and rank(S2)>=3. For each of the two tail orientations, counts by final mask 0/1/2/3 are N=2: 12/6/6/3; N=3: 83/37/37/17; N=4: 370/152/152/66; N=5: 1292/494/494/204; N=6: 3848/1380/1380/545; N=7: 10265/3481/3481/1323. Counts include join-free cases and repeated decompositions; the arbitrary-length proof does not depend on these tests. Geometry, matrix-rank implications and transfer to the open problem are analytic, not fully Lean formalized. Independent review requested; original-problem count unchanged.
