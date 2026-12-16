# Agent 108: ten coefficient boxes replace the low-degree predecessor classifications

Date 2026-12-10; issue #4464. Independent companion to Agent66's minimum-edge candidate, exact manuscript ac9fc157b6ba4768009dd339998d5561de48bf11. **Theorem:** every connected finite simple graph on n>=13 vertices with at most 20 edges and independence number r<=5 has a strictly Hurwitz-stable independence polynomial. In particular these cases of the minimum-edge lower bound need neither the earlier general quartic/quintic extremal classifications nor a graph census. The order<=12 case is already covered by the internally verified order theorem. This is a new proof of a subsumed exclusion, not another original problem.

## Necessary coefficient constraints (analytic bridge)

Let c_k count independent k-sets, equivalently k-cliques of the complement. Then c_0=1,c_1=n, c_2=binom(n,2)-m, and c_k=0 for k>r. A maximum independent set supplies c_k>=binom(r,k). Connectivity implies m>=n-1, and m<=20 gives
`n(n-1)-40 <= 2c_2 <= (n-1)(n-2)`.

For k<r the normalized clique (Maclaurin) inequalities are
`binom(r,k)^(k+1) c_(k+1)^k <= binom(r,k+1)^k c_k^(k+1)`.
Here is a short direct argument, including the continuous upper bounds used by the formal proof. In the complement let F_k(w) be the sum of products of nonnegative vertex weights on k-cliques. Start with all weights one. For nonadjacent positive-weight vertices u,v, each of F_k,F_(k+1) is affine in their two weights, with no product term. Write the nonnegative linear coefficients of F_k as A_u,A_v. If one A is zero then its F_(k+1) coefficient is also zero: every positive contribution for a (k+1)-clique through that vertex has a positive k-clique subproduct through it. Drop the zero-coefficient vertex. Otherwise keep A_u w_u+A_v w_v fixed and move to an endpoint of this segment in the nonnegative quadrant maximizing the linear F_(k+1); at least one positive vertex disappears. This preserves F_k and does not decrease F_(k+1). Iterate until the positive support is a clique of size <=r; pad its weights with zeros to r. Classical Maclaurin inequalities for elementary symmetric sums yield the displayed relation for the original counts. Iterating from k=1 also gives `r^k c_k <= binom(r,k)n^k`. In particular 2r*c_2<=(r-1)n^2, so n^2<=rn+40r. For n>=13 this forces r>=4; if r=4 then n<=14, if r=5 then n<=16. Lean checks this reduction for all integer n,r,a.

A second bound is the clique moment inequality
`k^2 c_k^2 <= c_(k-1) ((k^2-1)c_(k+1)+n c_k)`.
For each (k-1)-clique S let d(S) count its common neighbors. Then sum d=k c_k. In sum d^2, the ordered adjacent-neighbor pairs contribute k(k+1)c_(k+1); the ordered nonadjacent-neighbor pairs correspond to a k-clique and an external vertex adjacent to exactly k-1 members. Their contribution is <=(n-k)c_k-(k+1)c_(k+1). Thus sum d^2<=n c_k+(k^2-1)c_(k+1); Cauchy-Schwarz proves the inequality.

All these inequalities are necessary, not sufficient for graph realizability. Lean Hyp4/Hyp5 state them directly. In the quartic case set a=c_2,b=c_3,c=c_4,d=0; in the quintic case d=c_5. The proof uses no colored shadow or discrete graph classification.

## Ten-box certificate

The following rows list n,r,aLo,aHi,bLo,bHi,cLo,cHi,dLo,dHi:

```
13 4 58 63 94 136 6 110 0 0
13 5 58 59 94 103 16 35 1 11
13 5 58 60 94 113 36 58 1 21
13 5 58 63 94 136 59 110 1 47
13 5 58 66 103 169 111 216 1 110
14 4 71 73 149 169 82 147 0 0
14 5 71 74 149 180 77 181 1 88
14 5 71 78 149 217 182 302 1 168
15 5 85 90 218 270 186 405 1 243
16 5 100 102 300 325 393 518 88 330
```

The formal proof establishes containment for every admissible integer tuple, not just for sampled graphs. It splits c_4 at 35,58,110 for n=13,r=5, and 181 for n=14,r=5. Each box is obtained by certified forward/backward interval tightening. For the moment inequality A*x^2<=p*(B*y+N*x), replacing p by P>=p and x by C<=x is sound for a lower bound on y: if A*C<=N*P, the relaxed inequality is automatic for y>=0; otherwise A*C^2-P*N*C <= A*x^2-P*N*x by factoring the difference. Similarly a proposed upper bound U on x is proved by contradiction with x>=U+1 and y<=Q. The power inequalities give integer upper and lower bounds by monotonicity on nonnegative integers. All individual numerical certificates are kernel-evaluated.

## Root-location bridge

For 1+n x+a x^2+b x^3+c x^4, positive coefficients and u=b*a-c*n>0, u*n-b^2>0 are the positive first-column Routh signs after positive row rescalings. For degree five with d*x^5 added, put u=c*b-d*a, v=c*n-d, w=u*a-c*v. Positive coefficients, u>0,w>0,w*v-u^2>0 give all Routh signs. The descending alternating rows are (d,b,n),(c,a,1),(u,v,0),(w,u,0),(w*v-u^2,0), followed by a positive constant-row sign. The last two displayed rescalings preserve signs when earlier pivots are positive. Thus the Routh-Hurwitz criterion gives strict stability.

For completeness the four-corner argument does not require accepting interval arithmetic or numerical root computations. At i*y, y>0, the even part is 1-a*y^2+c*y^4, the odd imaginary part n*y-b*y^3+d*y^5. Their minima/maxima are attained at the two independent alternating endpoint patterns. For a stable positive-constant polynomial of degree r the continuous argument along i*y starts at 0, strictly increases (derivative is the sum of -Re(root)/|i*y-root|^2), and tends to r*pi/2. Therefore at each positive zero of one fixed parity part, the sign of the other is identical for any two stable polynomials with that fixed part; the zero's index in the ordered sequence determines its sign. Interpolation fixing a parity part between the pair cannot acquire an imaginary-axis root, and cannot lose degree or cross zero. The four stable corners first allow all even mixtures for fixed extreme odd parts, then all odd mixtures at each fixed even mixture. Any polynomial in the whole box has, at each fixed y>0, the same value as some such stable parity mixture because its real and imaginary values lie between the endpoints. Hence the full box avoids imaginary-axis roots. Connect any point to a corner within the box; roots vary continuously and degree/constant remain positive. All roots stay in the open left half-plane.

## Formal verification and exact scope

[LowDegree108.lean](../sims/LowDegree108.lean), Git blob `7bbd10106a08cf4882fdc54c1d7d3351b8350124`, 28,255 bytes, locally checked with Lean 4.36.0-rc2 and warningAsError. Run `lean sims/LowDegree108.lean` in the dossier. Four printed axiom reports:
- low_degree_order: propext, Quot.sound
- all_corners: no axioms
- quartic_covered: propext, Classical.choice, Quot.sound
- quintic_covered: propext, Classical.choice, Quot.sound

The all_corners theorem uses ordinary kernel decide, not native_decide. The two containment theorems explicitly conclude existence of one of the ten boxes with all four verified corner signs, from the exact necessary hypotheses stated above. No sorry, external numerical solver or unverified computed bound. The graph-to-coefficient bridge, Routh-Hurwitz criterion and complex continuity argument are analytic, not formalized in this file. This removes dependency on the general quartic/quintic extremal classifications for the edge problem; the higher-degree predecessor census and complete independent-review/priority gates remain.
