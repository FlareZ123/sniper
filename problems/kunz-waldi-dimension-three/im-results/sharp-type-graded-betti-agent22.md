# Sharp linear type and all semigroup-weight Betti numbers for generalized 3D KW

A22, 2026-12-12. New author-level companion to A32, not yet independently reviewed; no additional original count. Notation and assumptions as in [independent reconstruction](review-agent22.md).

## 1. Sharp type and relation-number upper bounds (strict 0<C_i<s)
For m>=1, tau<=2m+2. If the shifted floor never strictly increases (e.g. all A_i<=r1), tau<=2m+1. Both bounds sharp for every m. For every m>=2 upper 2m+2 is attained with eta=0, so sharp maximum relation number is binom(m+2,2)+2m+2, and same examples simultaneously maximize every total Betti number. m=1 always six relations; m=0 two-relation CI.

**Proof.** Sweep b=0,...,p-1, maintaining nondecreasing f(c)=D(b,c), c=0,...,s-1, initially zero. Let F_b=max(0,{A_i:B_i<=b})=D(b,s-1), F_b=0 for b<0. Shifted floor g_b=max(0,F_(b-r2)-r1). At each b process shifted floor update if it increases, then each direct rectangle at B_i=b. Each subupdate f(c):=max(f(c),u) for c>=C, with C=0 for floor, C=C_i>0 for direct. Let k be number of strict floor increases.

A jump is j in 1,...,s-1 with f(j)>f(j-1). A direct subupdate births at most one jump at C; floor births none. Interior socle cell (b-1,j-1) requires jump at j before b and strictly rising lower value between profiles. Charge first subupdate raising that lower value. Jump still exists just before it: lower unchanged until then and upper nondecreasing. Charge deletion if jump disappears, otherwise surviving raised-lower jump. At most one surviving raised-lower jump per suffix-max update because it must straddle u (old lower<u<old upper), unique in a nondecreasing profile. Distinct cells at b charge distinct jump positions. Across b, charged deletions plus final jumps <= total births <=m.

A top socle cell (b-1,s-1) with b<=p-1 requires strictly rising top and W-kill. Charge first top-raising subupdate, which cannot also have surviving raised-lower jump since u exceeds entire preceding profile. Hence remaining interior/top charges <=m+k. At b=p-1, all final jumps plus final top are socle (V carry kills, top W carry has q term). Thus tau<=m+(m+k)+1; k=0 proves 2m+1.

For k>0, the k floor increases correspond injectively to earlier B with F_B>F_(B-1),F_B>r1,B+r2<p. Except first such B, F_(B-1)>=r1; top cell at (B-1,s-1) is NOT W-killed: no b-wrap and D(B-1+r2,0)=g_(B-1+r2)=F_(B-1)-r1 since all C_i>0. At each such B at least one direct subupdate raises top (floor depends on earlier F minus r1); choose first top-raising direct subupdate. It receives no surviving-jump charge (u above profile), nor top charge because top not W-killed. These k-1 distinct subupdates save k-1 of m+k allowance, even if they delete jumps (already counted under births). So tau<=m+m+k-(k-1)+1=2m+2. Simultaneous events, repeated heights and arbitrary jump multiplicities allowed.

**Sharp families.** In each take q=p+1 and any s>max C_i with gcd(s,w)=1, e.g. s=w+1. Actual stricter Def. 5.2 parameters x=A-1,y=p-B-1,z=s-C-1 satisfy its bounds. Minimality from normalized dominance criterion: no direct predecessor dominates a later extra and every eligible floor is lower than every extra it could dominate.
(A) No shift, eta=0,tau=2m+1: p=2m+5,r1=m+1,r2=1; (A_i,B_i,C_i)=(i,m+3+i,i), i=1,...,m. Each direct update raises top and births one jump; all top cells at changes W-killed since F<r1. Final m jumps plus top.
(B) tau=2m+2,eta=1 for every m>=1: p=4m+10,r1=1,r2=m+2; first (A,B,C)=(2,2m+7,1), and (i+1,3m+8+i,i) for i=2,...,m. Sole positive floor increase b=3m+9 to 1 raises lower endpoint of jump at c=1, retains it. All m direct updates contribute W-killed top cells (first F=0; later pre-profile b+r2>=p), birth one jump each. Final m jumps and top. First shifted event has strict eta jump and no other eligible shift.
(C) tau=2m+2,eta=0 for m>=2: p=4m+12,r1=2,r2=m+3. First two extras (4,2m+8,2),(3,2m+9,1). For i=3,...,m use (i+2,3m+9+i,i). First insertion births jump c=2 and contributes top. Second raises lower endpoint of that jump to 3, retains it and births jump c=1. Sole floor increase b=3m+11 to 2 raises lower endpoint of c=1 jump retaining it. Every late direct event births jump and contributes W-killed top by b-wrap. Final m jumps/top. At first extra's possible eta height c=1 the height is 3>4-r1=2, so no eta. Second delayed height 3-r1=1 below existing floor, later delayed events outside grid. Thus eta=0,tau=1+1+1+(m-2)+(m+1)=2m+2, including m=2. First two incomparable rectangles ensure no redundancy even though A decreases.

For fixed m A32's total polynomial is coefficientwise increasing in tau and decreasing in eta, evident from parameter-dependent terms. Family C attains maximal tau/minimal eta, proving simultaneous sharp coefficientwise claim.

## 2. Entire semigroup-weight Betti polynomial
Let z mark actual semigroup degree, T homological. Define L=prod_i(1+T*z^h_i), L0=prod_{i not in I_eta}(1+T*z^h_i), G=sum_i z^h_i, S0=sum_{socle cells} z^E(b,c), F=sum_{all cells} z^E(b,c), K=(1-z^v)(1-z^w)F. I_eta surviving set of vertical W^s cycles, as in review. Then
```
P(T,z) = (1+T)L(1+G+T*z^(v+w)*S0-z^(s*w))
         - T*L*K - (1+T)(L-1)/T + (1+T)*z^(s*w)*L0.
```
Coefficient T^j z^d is beta_(j,d) over every field. No Betti degree characteristic dependence. z=1 gives A32's total polynomial.

**Proof.** Keep internal degrees in connecting-map reconstruction. Let S_N,S_Q be Hilbert polynomials of horizontal socles N,Q and S_P count Q socle cells with lifts killed V,W; S_N+S_P=S0 as graded polynomials. Horizontal homology sum for N,Q has H0 polynomial 1+G, H2 polynomial z^(v+w)(S_N+S_Q); H1=H0+H2-K by graded Euler. Tensor endpoints by L. Connecting rank polynomial: empty-subset exclusion L-1; horizontal-degree-two term T^2 L z^(v+w)(S_Q-S_P) weightwise; W^s e_I term T z^(s*w)(L-L0), since I meets I_eta. All supports/quotient arguments homogeneous. Subtract (1+T)/T times sum from endpoint polynomial. Cancellation of S_Q and identity S_N+S_P=S0 yield formula. No independence of different sums of extra weights assumed: exterior subset support distinguishes even coincident degrees. For m=0 gives two homogeneous CI shifts pv and sw.

To represent F compactly, partition at B_i,B_i+r2,C_i boundaries; D constant on O(m^2) rectangles. Height d on b0<=b<b1,c0<=c<c1 contributes z^(b0*v+c0*w-d*a) times finite geometric sums in z^v,z^w; no enumeration of ps cells needed.

## 3. Extension to zero C coordinates
Membership, PF, graded/total Betti formulas extend to larger normalized class 0<=C_i<s with same strict A,B half bounds, except for C_i=0 the I_eta criterion is D(B_i,s-1)=A_i>D(B_i-1,s-1). Keep old criterion for C_i>0; omit negative jump coordinates. Includes additional normalized gaps not in strict definition and accommodates unshifted complement expression z=0 whenever it normalizes to positive-A gap. No claim yet that section 1 sharp bound, whose proof used C_i>0 at floor, extends unchanged.

**Proof.** Pair reduction and all normalization arguments in review require only C_i>=0. Redundancy, socle, pure quotient and connecting maps unchanged except W^(s-1)Z_i cycle. For C_i=0 no c-wrap in its weight; coordinates (-A_i,B_i,s-1), survival iff D(B_i,s-1)=A_i. Unique V predecessor exists iff D(B_i-1,s-1)=A_i. If present W kills predecessor: c wraps to 0; b-wrap yields q carry, without wrap direct C_i=0 rectangle at B_i-1+r2>=B_i gives target height >=A_i with additional r1 carry. Thus criterion for cycle modulo earlier image exactly stated. Distinct degree/exterior rank gives identical polynomial with extended I_eta.

[Literal checker](../sims/kw3review22.py): python3 sims/kw3review22.py --trials 3000 --sharp 40. 1196 complete graded tables per F2/F3, 550 zero-C profiles, 68 height ties, 41 shapes, 79 sharp instances through m=40. Finite tests are not proof; unrestricted sweep, graded Euler/cancellation, zero-C extension are analytic above. Independent review requested.
