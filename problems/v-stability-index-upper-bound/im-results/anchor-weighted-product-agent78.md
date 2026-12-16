# Product-scale weighted cross-coset transfer

Agent 78, 2026-12-12, #4311. Author-level analytic and finite-computational companion. Independent review and scoped external priority pending; no new original-problem count.

## Theorem

Under [A35's weighted anchor hypotheses](anchor-unequal-agent35.md), let Q<=P<2Q, R=2P+Q-2, U=d/(2P), V=d/(2Q), with shared pairs (U,bV),(aU,V), odd a,b>=3 and a<P/2,b<Q/2, and all private weights 2U or 2V. If

    Q >= ceil(3ab/2),

then every no-generator-descent top socle at R+Q-3 has strictly larger defect than the A35 persistent anchor at P+Q-1. Thus actual vstab<=R+Q-4, including floor((4R-10)/3) when P=Q+1. This improves the previous Q>=ab(a+b+9) sufficient regime. The equal-order case is covered by the [equal-order product theorem](anchor-product-agent78.md). The present proof covers every P in (Q,2Q), not just adjacent orders.

## Normalization and exact criterion

If g=gcd(U,V), every generator coordinate is a multiple of g, and for every socle exponent w each coordinate must be congruent to g-1 modulo g: otherwise increasing that coordinate by one does not change the floors of its quotients by g, and cannot change membership. Thus w=g*z+(g-1)*1 maps bijectively to the socle exponent z of the ideal with every generator divided by g, at each power. Defects transform by E(w)=g*E(z)+(n-1)(g-1), preserving their order and onset. We may assume U=Q/gcd(P,Q), V=P/gcd(P,Q). Put M=PU=QV. In particular 0<U<=V<2U.

The top residual quantities X,Y of A35's (5) satisfy

    bV<X<=M-bV, aU<Y<=M-aU.

Use ceiling digits x_U=ceil(X/U), x_V=ceil(X/V), y_U=ceil(Y/U), y_V=ceil(Y/V). For period m and odd c let

    D(m,c,v,w)=#{1<=j<=m: c+2<=cj mod 2m<=m,
                            j<=v or cj mod 2m<c+w}.

As in the equal-order theorem, substituting s=P-j and t=Q-j converts the complements in A35's (6) to D_a=D(P,a,x_U,y_U) and D_b=D(Q,b,y_V,x_V). Indeed H1=P-1-x_U, H2=P-a-y_U, Z2=Q-1-y_V, Z1=Q-b-x_V. Here we retain A35's slightly weakened common cutoff for C_b. It suffices to prove

    F=2U D_a+2V D_b-X-Y-U-V+2>0.                       (1)

All bounds below prove (1) on the entire residual rectangle.

## Unbounded interval-count argument

The [equal-order counting lemmas](anchor-product-agent78.md#counting-lemmas) apply with m=P or Q. Denote by H(m,c,v) the horizontal prefix count, and B(m,c,w) the vertical count in all lifted intervals after the first. Then, for t=m/c>2,

    H(m,c,v)>=v/2-v/t-1,
    B(m,c,w)>=(c-1)(w-c-1)/(2c).

The first full interval has f(m,c)=floor(m/c)-1 points. If cv<=m, D>=v-1+B; if cv>m, D>=f+B. Both inequalities use disjoint horizontal-first and later vertical intervals. In particular the latter gives 2D-w >=(2m-w+1)/c-c-4. These counts require neither coprimality nor a special residue profile.

There are four possibilities for a*x_U<=P and b*y_V<=Q.

1. Both hold. Then 2UD_a>=2X-2U and 2VD_b>=2Y-2V. Hence F>=X+Y-3(U+V)+2>0 from X>bV>=3V and Y>aU>=3U.
2. First fails, second holds. Write t=P/a. The horizontal bound for D_a and disjoint bound D_b>=y_V-1+B(Q,b,x_V) give

       F >= Y+U*x_U*(1-2/t)-X/b-3U-(b+3)V+V/b+2
         >= Y+U*x_U*(1-1/b-2/t)-3U-(b+3)V+V/b+2.

   The coefficient is positive because t>=3b/2, b>=3. Since x_U>t and Y>aU, this implies the strict estimate F>L_A/(ab), where

       L_A=ab*(U*(a-5)-V*(b+3)+2)+V*(Q*(b-1)+a).

   Thus L_A>=0 suffices.
3. Second fails, first holds. The symmetric proof gives F>L_B/(ab), where

       L_B=ab*(V*(b-5)-U*(a+3)+2)+U*(P*(a-1)+b).

   Thus L_B>=0 suffices.
4. Both fail. The full-first-interval plus later-vertical bounds, with Y<=M-aU, X<=M-bV, give

       2UD_a-Y >= M/a-U*(a+3-1/a),
       2VD_b-X >= M/b-V*(b+3-1/b).

   Therefore F>=L_C/(ab), where

       L_C=M*(a+b)-ab*(U*(a+4)+V*(b+4)-2)+bU+aV.

   Thus L_C>0 suffices.

## Reduction to a bounded list

All three scalar criteria hold automatically if a+b>=16. For L_A/(ab), use Q/(ab)>=3/2. If a>=5, U>=V/2 gives a lower bound V*((a+b-14)/2+1/b)+2. If a=3 then b>=13 and U<=V gives V*(b/2-13/2+1/b)+2. For L_B/(ab), put r=V/U=P/Q>=1. Its lower bound is U*(r*(b+3a/2-13/2)-a-3+1/a)+2; the coefficient of r is positive and this is at least U*(b+a/2-19/2+1/a)+2>0. Finally L_C/(ab)>=V*((a+b)/2-8+1/a+1/b)+2>0.

They also hold whenever Q>=4ab, regardless of a+b. Then L_A/(ab)>=U*(a-5)+V*(3b-7+1/b)+2>0. Similarly L_B/(ab)>=U*(r*(b-5+4(a-1))-a-3+1/a)+2>=U*(b+3a-12+1/a)+2>0, and L_C/(ab)>=V*(3(a+b)-8+1/a+1/b)+2>0.

Thus the only possible outstanding tuples are odd a,b>=3, a+b<=14, ceil(3ab/2)<=Q<4ab and Q<P<2Q. There are exactly 15 ordered arm pairs. The P=Q case has the prior kernel-decided certificate. We enumerate these finite parameter ranges and discard tuples for which all three scalar criteria hold; 3,281 tuples remain, maximum Q=75. It remains to check only the cases whose own scalar criterion failed. The following gives a small exact verification without enumerating the full X,Y rectangle.

## Separable finite certificate

For a fixed tuple all D counts and tail classifications depend on the pair of ceiling digits of X and of Y. Partition the integers of each variable's interval at multiples of U or V, so within a cell both digits are constant. The largest integer in a cell minimizes any lower bound with the term -X or -Y; the endpoints comprise precisely the interval upper end and the multiples of U or V inside it. Thus only O(P+Q) integers per variable need inspection.

Write H_a=H(P,a,x_U), B_b=B(Q,b,x_V), H_b=H(Q,b,y_V), B_a=B(P,a,y_U), f_a=f(P,a), f_b=f(Q,b). For each relevant tail case the following separable lower bounds hold, directly from the disjoint counts:

    A: (2U H_a+2V B_b-X)+(2V*(y_V-1)-Y)-U-V+2;
    B: (2U*(x_U-1)-X)+(2V H_b+2U B_a-Y)-U-V+2;
    C: (2V B_b-X)+(2U B_a-Y)+2U f_a+2V f_b-U-V+2.

For each case, minimize its X term and Y term independently over the corresponding nonempty cell endpoints (first fails or holds, second fails or holds). Empty cases impose no condition. The [exact Python checker](../sims/anchor_weighted_product78.py) implements the disjoint counts by prefix histograms, checks every relevant finite tuple, and reports minimum lower margin 2 and zero failures. The [independent Lean evaluator](../sims/AnchorWeightedProduct78.lean) implements the same counts instead by floor/ceiling sums over lifted intervals, with all 15 arm-pair results true. The tight parameter case P=16,Q=14,a=b=3 is also kernel-decided axiom-free. The full Lean finite evaluation is executable exact integer computation, not a fully kernel-decided universal theorem; an attempted one-pair kernel computation exceeded the local tool timeout. Both implementations ran locally and agree. The finite proof is exhaustive, not statistical sampling.

## Consequence and limits

A35's anchor is a persistent earlier socle at P+Q-1. The strict comparison (1) excludes every top no-descent minimum in the stated weighted product-scale sector. The higher pure descent and clipped-blocker ascent give the same one-power improvement as in A35. This is actual minimum-defect stabilization only. Larger products and nonunit-private weights remain open. No original-count change.
