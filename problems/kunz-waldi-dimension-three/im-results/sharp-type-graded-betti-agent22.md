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
Membership, PF, graded/total Betti formulas extend to larger normalized class 0<=C_i<s with same strict A,B half bounds, except for C_i=0 the I_eta criterion is D(B_i,s-1)=A_i>D(B_i-1,s-1). Keep old criterion for C_i>0; omit negative jump coordinates. Includes additional normalized gaps not in strict definition and accommodates unshifted complement expression z=0 whenever it normalizes to positive-A gap. Section 4 proves that the section 1 sharp bound extends unchanged to this wider class.

**Proof.** Pair reduction and all normalization arguments in review require only C_i>=0. Redundancy, socle, pure quotient and connecting maps unchanged except W^(s-1)Z_i cycle. For C_i=0 no c-wrap in its weight; coordinates (-A_i,B_i,s-1), survival iff D(B_i,s-1)=A_i. Unique V predecessor exists iff D(B_i-1,s-1)=A_i. If present W kills predecessor: c wraps to 0; b-wrap yields q carry, without wrap direct C_i=0 rectangle at B_i-1+r2>=B_i gives target height >=A_i with additional r1 carry. Thus criterion for cycle modulo earlier image exactly stated. Distinct degree/exterior rank gives identical polynomial with extended I_eta.

[Literal checker](../sims/kw3review22.py): python3 sims/kw3review22.py --trials 3000 --sharp 40. 1196 complete graded tables per F2/F3, 550 zero-C profiles, 68 height ties, 41 shapes, 79 sharp instances through m=40. Finite tests are not proof; unrestricted sweep, graded Euler/cancellation, zero-C extension are analytic above. Independent review requested.

## 4. Sharp type bound in the larger zero-C class; all wider-class Wilf inequalities

The section 1 sharp bound **does extend unchanged** to all the profiles of section 3, including arbitrary zero C_i. More precisely let m0 be the number of zero-C extras. Then
- tau <= min(2m+2, 3m-2m0+1), for m>=1;
- tau <= 2m-m0+1 if no positive floor increase;
- if every C_i=0 the sharp upper bound is m+1.
Consequently the section 1 simultaneous Betti maxima for m>=2 hold even over the enlarged class.

**Proof.** Retain the sweep and charges of section 1. Put F_b=max(0,A_i with B_i<=b), g_b=max(0,F_(b-r2)-r1). Let k be the number of strictly increasing positive g events at e_1<...<e_k, corresponding to distinct earlier record coordinates B_t=e_t-r2. Process floor before all direct events in the same column. An ineffective floor event is one at which the bottom already has height at least the new g value before that update; write I for their number. Each direct update with C>0 births at most one jump and neither floor nor C=0 updates birth any. Charged deletions plus final jumps thus use at most m-m0 units. Each other interior socle charge (surviving jump with lower endpoint raised) or top socle charge uses at most one effective subupdate, by the monotone suffix-max argument in section 1. A top charge requires a direct top-raising update: a floor update can never raise the top above F of the preceding column. The final top contributes one. Hence tau <= (m-m0)+(m+k-I)+1. Every effective floor event has a top record produced by some C>0 direct event: if its height F_(B_t) is attained at a C=0 extra with B_i<=B_t, bottom already has height >=F_(B_t)>g_(e_t) when floor arrives. Distinct records use distinct such extras, so k-I<=m-m0. This gives the second bound inside the minimum, and k=0 immediately gives the no-floor bound.

For k>0 inspect B_t for t=2,...,k. All records of F between B_1 and B_k correspond to eligible floor increases, so F_(B_t-1)=F_(B_(t-1))>r1. At column B_t-1, no b-wrap occurs under W, because B_t+r2=e_t<p. Its top is W-killed exactly if D(e_t-1,0)>F_(B_t-1)-r1=g_(e_(t-1)). Call this a rescue. If the preceding floor at e_(t-1) was ineffective, charge the rescue to that floor. Otherwise its immediate post-floor bottom equals the new g, and g is constant through e_t-1. Thus rescue requires at least one C=0 direct update raising bottom in the interval [e_(t-1),e_t-1], inclusive of direct updates at e_(t-1) (which follow the floor). These intervals are disjoint, hence distinct rescues of this second kind charge distinct C=0 extras. Total rescues R<=I+m0. Each of the remaining k-1-R coordinates B_t has a direct top-raising update that cannot have a surviving interior jump charge (raises above the whole profile), and has no top charge (W does not kill the old top). These events are distinct and not among ineffective floors, so subtract k-1-R from the subupdate charge allowance. We obtain tau <= (m-m0)+m+k-I-(k-1-R)+1 <= 2m+2. This also handles simultaneous top and bottom updates. When m0=m, bound m+1 is attained by family (A) with all C_i=0: strict increasing B_i and A_i ensure minimality, no floor increase, precisely m top charges and one final top. The broader sharp bound 2m+2 and maximal Betti vectors are attained by the original C>0 families.

**Wilf extension.** A4's [half-strip theorem](wilf-half-strip-agent4.md) proves 4L>=c_H for even p and 5L>=c_H for odd p>=5 in the wider A,B range; the argument only needs that b<=floor(p/2) is unchanged, so covers C=0 as well. The remaining p=3 case for e>=5 also follows from the unchanged strip. Put M=max Apéry, W=(s-1)w, M0=v+W, T=sum(M-E(b,c)). The two unchanged columns b=0,1 contribute s(2M-M0), so T/a >= (2M-M0)/3. As q>=4 and r1,r2>=1, M0/a = q/3+(s-1)w/(3s) >= q/3+(3+q)/6=(q+1)/2>=5/2. Therefore 5L-c_H=5T/a-M-3(a-1)/2 >= (7M-5M0)/3-3(a-1)/2 >= 2M0/3-3(a-1)/2; here the ratio M0/a>=5/2 makes the last quantity strictly positive. (The bound M0/a is used in this last step.) For e=3 the base is a complete intersection, symmetric. All wider profiles with e>=5 therefore satisfy Wilf. The remaining e=4 case is proved below. These are author-level extensions, independent review pending.

### Four-generator case: the last odd half-strip boundary

In fact Wilf holds for **every** profile in the wider A,B,C class. It remains only m=1, p=2k+1 odd, B=k+1, C>0 and a positive shifted band A>r1, B+r2<p. Indeed without the band tau<=3, and for C=0 tau<=2; for every numerical semigroup the elementary inequality c_H<=(tau+1)L follows by assigning each gap g a pseudo-Frobenius number f>=g with f-g in H (maximize among gaps reachable by adding H), then injecting gaps into PF x (H intersect [0,c_H-1]). The even p and larger B cases have the stronger four-density strip bound. In the remaining case k>=2 and t=r2 satisfies 1<=t<=k-1.

Write alpha=a/v=p/q<1, x=A alpha, z=r1 alpha, u=C/s in (0,1), and W=(s-1)w. Then w/v=(z+t)/s. Define d=(1-u)(z+t), w0=max(u,1-u)(z+t) <= W/v, since 1/s<=min(u,1-u). The four Apéry corners (B-1,s-1), (p-1,s-1), (B+t-1,C-1), (p-1,C-1) show

    M/v >= k+W/v + max(0,k-x,t-d,k-x+z-d).

Put a0=max(0,t-d), b0=max(0,z-d), ell=4(k-tu)/(2k+1), n=4(k-t)u/(2k+1). The mean height is [A k(s-C)+(A-r1)(k-t) C]/[(2k+1)s]. Thus the conductor/genus formulas give

    (4L-c_H-1)/v >= w0-k-alpha
        +3 max(a0,k-x+b0)+ell*x-n*z
        >= w0-k-1+ell*k+(3-ell)*a0+ell*b0-n*z.

The last step minimizes over all real x (the two slopes on either side of x=k+b0-a0 are ell-3<0 and ell>0) and uses alpha<=1. We prove that the last expression J is nonnegative, so 4L-c_H>=1.

Multiply by p=2k+1 and regard k as continuous with k>=t+1. The derivative of pJ with respect to k is

    4k-1-4tu+2(w0-1)+2a0+4b0-4uz
    >=4(k-t)-3+2w0+2a0 >=1,

since b0>=uz-(1-u)t. It suffices to take k=t+1. Put r=z/t>=0, W0=max(u,1-u)(r+1), A0=[u-(1-u)r]_+, B0=[ur-(1-u)]_+. At k=t+1, pJ=t^2 P+t Q-2 where
    P=2W0+2-4u+(2+4u)A0+4(1-u)B0 >=0,
    Q=3W0+1-4u+5A0+4B0-4ur.
The displayed P is nonnegative since W0>=u. It suffices that P+Q>=2 (then t>=1 gives pJ>=t(P+Q)-2>=0). Equivalently we need only prove the case t=1,k=2:
    5W0+1-8u+(7+4u)A0+(8-4u)B0-4ur >=0.
For fixed 0<u<1 this is piecewise affine in r>=0 with breakpoints r=u/(1-u) and r=(1-u)/u; its final slope is 5 max(u,1-u)+(4-4u)u>0. At r=0 it equals 5 max(u,1-u)+1-u+4u^2>0. At r=u/(1-u), multiply by 1-u to get (1-2u)(6-2u) for u<=1/2, and (7-2u)(2u-1) for u>=1/2. At r=(1-u)/u, multiply by u to get (1-2u)(2u+5) for u<=1/2 and (2u-1)(2u+7) for u>=1/2. All nonnegative. This closes the last case, and hence Wilf in every wider profile, including zero C. It is an elementary density theorem specific to the generalized KW class, not a proof of the general Wilf conjecture.
