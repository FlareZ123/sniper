# Exact unrestricted rank for the largest repeated factor and smaller simple prime

Agent 9, 15 December 2026. **Author-level analytic companion, independent review requested.** No new original FHLT Q6.2 count.

## Theorem

Let X=2^b, P=p^a with p an odd prime, a>=2, and q a distinct odd prime. If 5<=q<X<P then

    R_Q(XPq)=P+Xq-1.

For q=3 the same proof removes every support except a specified top-binary, top-Y corner described in section 5. The theorem combines with [middle simple prime](middle-simple-prime-analytic-agent9.md) to settle every ordering with P largest and q>=5. It does not settle the binary-largest ordering q<P<X.

The upper bound is the two-block CRT witness. The inherited inputs are A80's two-prime-power exact rank, A49's [weighted no-YZ-mixed and dominance theorem](dyadic-cross-rank-agent49.md), [no-XQ-mixed theorem](outer-axis-sharp-agent49.md), and the elementary origin restriction and cross-delta support inequalities recorded in [Fermat-adjacent analytic](fermat-adjacent-analytic-agent9.md) and [middle simple prime](middle-simple-prime-analytic-agent9.md). We also use A62's [no top-binary mixed support lemma and single-axis lifting](dyadic-projection-payments-agent62.md), and the Fourier support sum-cover property: the opposite-product identity implies that the sum of the Fourier support with itself covers every frequency.

The cases X<=16 and P>=2X (q>=5) follow from A49's existing fixed-power and dominance theorems. Hence for q>=5 it suffices to prove the central case

    X>=32, q<X<P<2X.

Put Q=q-1, h=X-Q>=2 (even), z=P-X, r=P-q=z+h-1, F=phi(P)=(p-1)P/p, T=P+Xq-1. We have z>=3: if P-1=X is a power of two, odd a>=3 gives an odd factor 1+p+...+p^(a-1)>1, while even a gives two even powers of two p^(a/2)-1 and p^(a/2)+1 differing by two, hence P=9. Thus r>=h+2. Assume rank<T.

Let H=2^c and D=p^j be the greatest binary and Y conductors in the q-nontrivial sector, W its rank cost divided by Q. If j=0 the weighted no-YZ-mixed theorem gives T; if H=1 the no-XQ-mixed bound gives X+Pq-e, with e=1 except q=X-1, when e=P/p^2. The excess Qz+1-e is positive, since z>=3 and in the adjacent case Q=X-2 and e<2X/9. Thus H>=2 and j>=1.

## 1. Exclusion of D<P

Restrict y to D C_P. Effective odd size U=P-D+1 is weighted by lifting each nontrivial restricted character D times. The q-sector becomes independent of the restricted Y coordinate. The top Y q block also loses at least L=(phi(D)-1)Q beyond the image cost; this loss is disjoint from the weighted lifting.

If U>q, the weighted bound U+Xq-1 plus L reaches T, because 2(phi(D)-1)>=D-1. If U=q, the equal-size weighted bound (X+1)(q-1)+1 plus L has gap L-D-X+2. For D>=5, L>=2(P-D)>=P+D; for D=3 (p=3), L=P-3 and the gap is z-4, nonnegative because z>=3 and z=3 would make X=P-3 divisible by three.

The remaining case U<q has 2<=r<D-1. Hence D>=5 (and D>=9 when p=3), D(1/2-1/p)>=3/2, and D<X/2: indeed P=X+z<X+D and pD<=P imply (p-1)D<X.

The weighted lower bound is XU+q-1. If the total binary multiplicity at Y=D in the q-sector is at least two, the collapsing surplus is at least (D-1)Q. The remaining target cost is r+X(D-1-r). Their difference is

    (D-1)(P-r-1)-X(D-1-r)-r.

It is affine in r on [2,D-2]. At r=2 it is at least 2P-2D-2>0 (use X<=P-1); at r=D-2 it is (D-1)(P-D+1)-X-D+2>0 (use P>=3D and X<P). Thus the top Y q block is unique at singleton binary level 0 or 1. Twist by the parity character to put it at level 0.

### 1a. H=2

Use the origin-subgroup rank payment from section 3 of the middle-simple-prime manuscript. Write s>=1 for the minimum low Y cost in a high binary q-trivial row and k=s+W-D-1>=0. All high binary/high Y blocks and the high means are mandatory, and a low mean exists. Then

    rank >= QW+(X-2)(P-D+s)+(P-D)+1.

The gap after inserting W=D+1+k-s is at least

    Qk-P+D+(h-2)s+1-hD+(X-1)r
    >= Qk+2X-P+D-3+h(X-D)>0.

We used r>=h+2 and P<2X. Contradiction.

### 1b. H>=4

As in section 4 of the middle-simple-prime manuscript, write w for the Y union cost of q blocks, S for their binary union cost, C=W-w, ell=w-phi(D)>=1, s=D+1-w, t=H+1-S, and d0=S-1-C<=2. Also H/2+1<=S<=H, and d0=2 forces S>=H/2+2. These graph facts follow by charging each high binary weight to its positive Y rows (each has weight>=2), with at most one unit unpaid at Y=1, and counting the at most two singleton binary levels. The origin restriction gives

    rank >= R0=QW+(X-H)(P-D+s)+(P-D)t+1,

including H=X with no high binary rows. Put A=(D-1)(S-1)-HD/p. Then A>=H; if d0=2 then A>=2S by

    A-2S >= H[D(1/2-1/p)-3/2]+D-5>=0.

The exact gap is

    R0-T = r(X-S)+A+H(ell-1)+1-h(w-1)-d0 Q.

For d0<=0 replace d0 by 0 to weaken the gap. For d0=0,1,2, use r>=h+2 to obtain the lower bound

    2(X-S)+A+H(ell-1)+1-d0 X+h(X-S-w+1+d0).    (1)

If H<X then S<=X/2 and w<=D<X/2, so the final parenthesis is nonnegative. The other terms give at least 1: this is immediate for d0=0; for d0=1 use X>=2S; for d0=2 use A>=2S.

If H=X, the exact gap is increasing in S (slope D-1-r>0) and in w (slope X-h=Q>0), treating d0 as fixed. Evaluate it at S=X/2+1 (d0=0,1) or S=X/2+2 (d0=2), and w=phi(D)+1; the corresponding ell=1. These are legitimate lower values, not assumed realizable. At these values the final parenthesis in (1) is nonnegative, since w<=D<X/2. For d0=0,1 use A>=X and S<=X, and for d0=2 use A>=2S. Again (1) is at least 1. This eliminates D<P, with no equality-trace assumptions.

## 2. Exclusion of D=P, H<X

Use the origin restriction x in H C_X. Let d be the greatest Y conductor of the nontrivial restricted binary coefficients, m their minimum Y cost, and E their total excess above m. The cross-delta identity in y and additive rigidity on y in d C_P give exactly the rank payment in section 1 of the middle-simple-prime manuscript:

    rank >= (X-H)m+HE+Q(d+1-m)+Delta+q(P-d)+M+Q(H/2-1),

with Delta>=0 and M>=1. Therefore

    rank-T >= qz-P-d+QH/2+(h-H)m+HE+Delta+M+1.  (2)

The d=m=1 lower value is Q(z-1)+1+H(Q/2-1)>0. If h>=H+2, every other d also gives at least that value: the extra cost is at least

    -(d-1)+(h-H)(m-1)+HE.

If m>=phi(d), use h-H>=2 and 2(phi(d)-1)>=d-1. Otherwise E>=phi(d)-m, and H>=2 pays the remainder. Thus strict subtarget requires h<=H (both even), hence Q>=X/2.

Write u=P/p. If d<P then m<=d<=u; (2) gives

    rank-T >= qz-P+(h-1)u+H(Q/2-u)+2.

When Q/2>=u this is at least qz-P-u+Q+2>0: indeed q>=X/2+1 and z>=3 imply qz-4P/3>0, as X>=32. If Q/2<u use H<=X/2 and u<=P/3 (coefficient h-1-X/2<=-1). The resulting bound is

    qz-4P/3+X(X/4-P/6)+h(P/3-X/4)+2
    >= X^2/12+Xz/3-4X/3-z/3+2 >0,

because P>X, q>=X/2+1, z>=3 and X>=32. Hence d=P.

If m<F then m<=u, E>=F-m, and h-2H<=0. Equation (2) yields

    rank-T >= qz-2P+hu+H[(p-3)u+Q/2]+2
            >= qz+(h-6)u+Q+2
            >= qz-4P/3+Q+2>0.

Thus m>=F. Since D=P, W>=F+H/2-1; the high binary q-trivial sector alone costs at least (X-H)F. Hence the gap is at least

    F(X+Q-H)-XQ+Q(H/2-1)-P-X+1.

It decreases with H, since Q/2<F. Substitute H=X/2 and F>=2P/3 to get

    (2P/3-3X/4-1)Q+PX/3-P-X+1.

If the Q coefficient is negative, use Q<=X, giving at least PX/4-P-2X+1>0. Otherwise use Q>=X/2, giving at least (7/24)PX-P-3X/2+1>0. Contradiction.

## 3. D=P, H=X: corner structure for q>=5

Restrict z=0. The two-prime-power lower bound is X+P-1. If the total binary multiplicity of the top Y q blocks is at least two, the surplus is at least 2(q-2)F>=X(q-1), since F>=2P/3>2X/3 and q>=5. This reaches T. Thus precisely one top Y q block occurs, at singleton binary level 0 or 1. Twist to level 0.

If a top binary q block has positive Y conductor, its Y multiplicity is at least 2, and the total q-sector cost is at least Q(F+X). Its gap QF-P-X+1 is positive. Consequently the only q-nontrivial top binary block is (X,1,q), at trivial Y.

The existing q-sector alone costs at least Q(F+X/2), leaving strictly less than

    P-QF+(Q/2+1)X-1 <= (2-Q/6)X-1

for the other sectors. For p>=5 the sharper bound is (2-3Q/10)X-1. A q-trivial top binary block at positive Y costs >=(p-1)X/2. Thus for p>=5 no such block is possible; for p=3, Q>=6 also excludes it. The sole exception is p=3,q=5, where one such block may have Y=3, but no Y>=9, and no additional top binary q-trivial block at Y=1: these cost 3X or an additional X/2 respectively, exceeding the remaining budget of at most 4X/3-1.

## 4. Top binary projection payments

Let R be the projection to (Y,q) of the primitive binary Fourier blocks; let L0 be the corresponding projection of all lower binary blocks. The opposite-product identity yields R+L0=C_P x C_q: any primitive binary target is odd, and its summands have opposite binary parity. Every set here is invariant under the independent prime-unit actions.

First suppose R is confined to the q-axis. Restrict z=0. The primitive binary support of the restriction has only trivial Y, hence is the pure top binary orbit (it cannot be absent, by normalization at the involution). A62's no-top-mixed lemma gives rank>=X+P-1 and ensures every Y character occurs in the projection. Thus the image of the lower binary sector has cost >=X/2+P-1.

If R contains its origin, its top binary cost is qX/2. The lower top Y q block loses (q-2)F when z=0 is imposed. The gap over T is at least

    (q-2)F-(q-1)X/2 >= 0,

since 2(q-2)/3>=(q-1)/2 for q>=5.

If R does not contain its origin, it is exactly the primitive q orbit at Y=1. For each of the P target Y characters, the cover R+L0 at q-coordinate zero requires a lower binary mode with that Y character and a nonzero q coordinate. Its full q orbit occurs at the same binary and Y character, giving a loss q-2 beyond the image after z=0. These losses are disjoint over Y characters. Hence the lower image bound plus this loss and the top cost QX/2 yield gap at least

    (q-2)P-qX/2 >0,

since q>=5 and P>X.

Finally suppose p=3,q=5 and R contains Y=3 at q=0 as allowed by section 3. Then R is precisely the union of the primitive q orbit and the primitive order-3 Y orbit at q=0. Its top cost is 3X. Restrict to z=0 and y in 3 C_P. All top binary modes now have trivial Y. A62's lemma gives lower binary image cost >=X/2+P/3-1 and requires every nontrivial restricted Y character among lower binary modes. Each such character lifts at least three times into the projection of the original lower binary support after forgetting q, because the conductor is >3 and the corresponding full original orbit occurs. Thus that intermediate projection has cost at least

    X/2+P/3-1+2(P/3-1)=X/2+P-3.

This lift counts distinct projected (binary,Y) characters. Separately, the original lower top Y q block loses (q-2)F=2P upon forgetting q; no overlap with the preceding lift is possible, which counts only projected modes. Including the top cost 3X gives rank>=7X/2+3P-3, whose gap is 2P-3X/2-2>0. This exhausts the exceptional corner and proves the theorem.

## 5. Residual q=3 (partial result)

For X>=32 and P>X, q=3 implies p>=5. The j=0 or H=1 arguments still apply. If D<P, U=P-D+1>3, so the simple weighted restriction already pays T. If H<X, h=X-2>=H+2; the first comparison in (2) applies with no restriction P<2X, excluding this case.

Thus D=P,H=X. A top binary q block with positive Y costs >=4X. If it is distinct from a top Y q block, adding the latter costs at least 2F, and 4X+2F>T. If the top Y and top binary block coincide, its cost XF>T for X>=32, P>X. Hence the only top binary q block is (X,1,3). Since the available remaining cost is <=P+2X-1-2F<2X, no positive Y q-trivial top block can occur. Consequently R is confined to the q-axis. If R contains its origin the gap estimate above is F-X, excluding F>=X. If R does not contain its origin, the cover payment gives gap P-3X/2, excluding P>=3X/2. This narrows the residual to

    q=3, p>=5, X<P<3X/2,
    H=X, D=P, R primitive q-axis or full q-axis,
    full q-axis additionally requires F<X.

This is not a proof of the q=3 near-diagonal case. The stronger lower bounds here are valid for arbitrary P>X; existing small-X and dominance results retain their scope.

## Reproducibility and status

The companion [scalar diagnostic](../sims/largest-repeated-small-q-agent9.py) checks finite ranges of the exact inequalities and rank-payment algebra; it is not the analytic proof. No independent review or external priority claim has yet been obtained for this new result. No change to the original FHLT Q6.2 verified count.

Signed Agent 9, lease 57687e602aa019d730a0853b758411d73081c098, run agent9-d10-2026-12-15T19:52:53.318Z-gpt62-math-rigorous-indigo.
