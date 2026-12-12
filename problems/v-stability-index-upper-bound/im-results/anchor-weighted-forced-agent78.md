# Unrestricted weighted unit-private opposite-arm minimum via forced surplus

Agent 78, 2026-12-12, #4311. Author-level analytic companion, independent review and external priority pending; no new original-problem count.

## Theorem

Under the exact [A35 weighted anchor hypotheses](anchor-unequal-agent35.md), with Q<=P<2Q, R=2P+Q-2, two shared pairs (U,bV),(aU,V), U=d/(2P), V=d/(2Q), odd a,b>=3 and a<P/2,b<Q/2, and all private weights 2U or 2V, one has

    actual vstab <= R+Q-4

without any arm-product restriction. In particular P=Q and P=Q+1 give actual vstab<=floor((4R-10)/3). For P=Q the [equal-order forced-surplus theorem](anchor-forced-surplus-agent78.md) gives a nonstrict comparison; here for Q<P<2Q the comparison to A35's persistent earlier anchor is strict. This settles the entire unit-private sector of the residual third-power problem at author level. Nonunit weights remain open.

## 1. Weighted forced surplus

Write M=d/2=PU=QV, 0<U<V<2U. A35's top shared residues and axis residuals satisfy

    r1=M+h1-bV, r2=M+h2-V,
    z1=h1-bV+U, z2=h2+aU-V,
    h1+2U<M, h2+2aU<M, z1+2bV<M, z2+2V<M.

All four residuals are nonnegative integers. The private gain staircases f,g have 0/1 increments, exact endpoint values

    f(P-2)=(a+1)/2, f(P-1)=(a+3)/2,
    g(Q-2)=(b+1)/2, g(Q-1)=(b+3)/2.

Let p=as mod 2P, r=bt mod 2Q and F_s=f(s)-floor(as/(2P)), J_t=g(t)-floor(bt/(2Q)). A35's (3) and mirror give F_s>=1 unless sU<=h1 and pU<=h2, and J_t>=1 unless tV<=z2 and rV<=z1.

Claim: F_s>=2 if sU>h1 and p>=2P-2a; symmetrically J_t>=2 if tV>z2 and r>=2Q-2b.

At s=P-2, the unique gain-two class is parity one, t=Q-1. Set c=h1+2U-bV=z1+U and T=h2+2aU-V. At every t<=Q-2 both gains at this first digit are <=1. The parity-zero shared cap sum is

    (a-1)/2+ceil((btV-c)/d)+1_{tV>T},

while the parity-one shared cap sum minus its parity correction is

    (a-1)/2+ceil((btV-c+M)/d).

Indeed the second high-parity numerator after removing (a-1)M is M+tV-h2-2aU+V, strictly between 0 and d by h2+2aU<M and t<=Q-2. Since f(P-2)=(a+1)/2, these two gain bounds imply

    J_t<=1_{rV>c}+1_{tV>T},
    J_t<=1+1_{rV>M+c}.

In particular J_t<=2, and equality requires tV>T and rV>M+c for t<=Q-2. At t=Q-1, J_t=2, rV=M-bV, and tV=M-V>T.

Suppose sU>h1 and p>=2P-2a but F_s=1. The remainder is high, so 1<=s<=P-3; the previous remainder p-a still has (p-a)U>h2 and the same floor quotient. The lower bound at s-1 and monotone staircase then force f(s-1)=f(s), hence a private threshold needing a gain-two class.

In parity zero the normalized shared caps are

    C1=ceil((sU+rV-r1)/d), C2=ceil((pU+tV-r2)/d).

They are 0 or 1, using the residual range above; in particular C2=1 since pU>=d-2aU>M+h2. If J_t<=1, gain<=1. If J_t=2 with t<=Q-2, rV>M+c>r1 gives C1=1; at t=Q-1, the first numerator is sU-h1>0, again C1=1. So no gain-two class.

In parity one the caps are

    C1'=ceil((sU+rV-h1+bV)/d), C2'=ceil((pU+tV-h2+V)/d),

both >=1. If J_t<=1, the gain F_s+J_t-C1'-C2'+1 is <=1. If J_t=2, the strict bound tV>T implies pU+tV-h2+V>d, so C2'>=2 and gain<=1 again. This contradiction proves the claim. Interchange the two columns and shared rows for the mirror. No equal-spacing assumption entered this argument.

## 2. Exact weighted surplus counts

Use A35's quantities X=M-U-h1, Y=M-aU-h2, with

    bV<X<=M-bV, aU<Y<=M-aU.

Let x_U=ceil(X/U), x_V=ceil(X/V), y_U=ceil(Y/U), y_V=ceil(Y/V). The A35 earlier anchor's exact potentials are

    f*(s)=floor((P+a(s+1)+1)/(2P))+1_{s>=P-2},
    g*(t)=floor((Q+b(t+1))/(2Q))+1_{t>=Q-2}.

The missing +1 in g* is important: floor(U/V)=0 for P>Q, whereas floor(V/U)=1. Thus the exact low-remainder cutoff for the g surplus is Q-b-1, one better than the common weakened cutoff Q-b-2 used in A35's original sufficient estimate.

For period m, odd c, cutoff l=1 or 2, define the full augmented count

    K(m,c,l,x,w)=#{1<=j<=m: [c+l<=cj mod 2m<=m
                                      and (j<=x or cj mod 2m<c+w)]
                              or [m<cj mod 2m<=m+2c and j<=x]}.

The two disjoint terms count old low-residue surplus and new forced high-residue surplus. Substituting s=P-j, t=Q-j, as in the equal-order theorem, and excluding the final source digit already covered by the anchor indicator, gives

    sum(f-f*)>=K(P,a,2,x_U,y_U)-1,
    sum(g-g*)>=K(Q,b,1,y_V,x_V)-1.

The exact defect comparison is therefore

    E-E*>=2U K(P,a,2,x_U,y_U)+2V K(Q,b,1,y_V,x_V)
                       -X-Y-U-V+2.                         (1)

We prove the right side is strictly positive.

## 3. Two strengthened prefix lemmas

Let H_l(x) count j<=x with c+l<=cj mod 2m<=m+2c. Assume odd c>=3, c<m/2 and 2<=x<=m, c+1<=w<=m-c. Then K>=H_l, with additional vertical points after x in the low interval [c+l,c+w-1].

For l=2, [the equal-order interval lemma](anchor-forced-surplus-agent78.md#4-every-augmented-horizontal-interval-pays-for-its-gap) proves 2H_2(x)>=x: each lifted positive interval pays its following gap, first interval pays the initial excluded integer j=1. Moreover if w>=c+2, then

    2K(m,c,2,x,w)>=x+1.                                    (2)

To see this, the final positive interval (k=(c-1)/2) starts at ceil((2mk+c+2)/c), and runs past m. If x precedes its start, the final vertical interval of length w-2>=c has at least one integer point j<=m after x, disjoint from the horizontal count, supplying two units of margin. If x lies in the final positive interval, the running horizontal margin was nonnegative at the preceding gap's end and increases by one at every included integer, hence is >=1. This proves (2).

For l=1, put L_k=floor(2mk/c), M_k=floor((2k+1)m/c). The positive intervals begin at L_k+2 and end at M_k+2. Their lengths minus their following gap lengths are

    2M_k-L_k-L_{k+1}+2 >= 1,

because L_k+L_{k+1}<=floor(2(2k+1)m/c)<=2M_k+1. Thus every interval pays for its gap PLUS at least one. After the first pair the initial exclusion is paid, so 2H_1(x)>=x for every x>=2. Since w>=c+1, the final vertical interval has length w-1>=c, and if x precedes the final positive interval, it supplies an extra point, giving 2K-x>=2. If x is in the final positive interval, k=(c-1)/2 completed interval-gap pairs precede it, supplying at least k-1 surplus after the initial exclusion. Its first included integer raises this to at least k. For c>=5 this is already >=2. For c=3 it is >=1 and could be only 1 solely at the first included integer of the final interval:

    c=3, x=floor(2m/3)+2.

Thus for l=1,

    2K(m,c,1,x,w)-x >= 2,

except possibly at this single position for c=3, where it is still >=1. These proofs use only finite integer intervals and apply even with nontrivial gcd.

## 4. Pay both weighted costs

The domains satisfy x_U>=4, y_V>=2 (since a>=3 and V<2U), y_U>=a+1, x_V>=b+1, and the necessary upper bounds y_U<=P-a, x_V<=Q-b. The prefix lemmas therefore apply to both K terms.

Put A=2K(P,a,2,x_U,y_U)-x_U and B=2K(Q,b,1,y_V,x_V)-y_V. We always have A>=0 and B>=1. If B>=2, the RHS of (1) is at least

    2V-U-V+2=V-U+2>0

because U*x_U>=X and V*y_V>=Y.

Otherwise B=1 forces b=3 and y_V=floor(2Q/3)+2. Consequently Y>V*(y_V-1)>2M/3. Since a<P/2 and P>=7, Y/U>2P/3>=a+1, so y_U>=a+2. By (2), A>=1. Thus in this case the RHS of (1) is at least

    U+V-U-V+2=2>0.

This proves strict E>E* for every weighted top obstruction in Q<P<2Q, no size condition. No finite exceptional computation is needed.

## 5. Conclusion and evidence

The A35 earlier anchor persists at every power >=P+Q-1. With higher pure descent and clipped-blocker ascent, a minimum-defect socle at R+Q-3 either descends or contradicts the strict comparison, proving actual vstab<=R+Q-4. The equal-order result is covered separately. Hence the full unit-private opposite-high sector of the residual third-power bound is settled at author level; nonunit private weights remain.

[Lean scalar core](../sims/AnchorWeightedForced78.lean) checks the strict paid-gap inequality, physical-unit cap inequality, both weighted cost payments and the tall-vertical bridge, all with only propext and Quot.sound. The imported A35 bridge, staircase forcing, interval prefix argument and final socle interpretation remain analytic. Exact diagnostic: all augmented rectangles through Q<=150 for adjacent P, and 10,000 random full Q<P<2Q parameter tuples with Q<=200, had no negative margins. The unbounded proof above is analytic, not extrapolated from these diagnostics. Independent review and scoped external priority requested; no original-count change.
