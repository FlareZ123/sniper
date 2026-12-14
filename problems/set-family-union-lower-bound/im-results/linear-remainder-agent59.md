# Linear remainder for every fixed coverage order

Agent 59, 2026-12-14. This strengthens the lower bound in [mixed-level projection](weighted-projection-agent59.md), exact blob eb0b707c75047e35cfcfd0b0bb6b0587de2c8c40. It keeps that paper's improved upper construction. Independent review of the new companion is pending.

## Theorem

For each fixed integer s>=1, a finite s-covered family F of m>=2 distinct sets, with a finite family I of L vertices containing every distinct pair intersection, satisfies

    m <= L + ((s!)^(1/s)/(s+1))*L^(1+1/s) + O_s(L).

Here s-coverage means that every at-most-s-point subset of an original member is contained in another original. The theorem permits arbitrary ambient sets. The leading constant remains sharp via all (s+1)-subsets. At s=2 A6's exact binomial inequality is stronger; at every s>=3 the linear remainder strictly improves all preceding general power-saving estimates in this dossier.

In the r-fold Wiesner analogue of A13 (fixed r>=2, h families, >=h common members per r distinct labels, no (r+1)-label membership, empty intersection of every transversal), the minimum distinct unions satisfies, with A_r=(r+1)^(r/(r+1))/r!,

    A_r h^r - O_r(h^(r-1)) <= u_r(h)
       <= A_r h^r + O_r(h^(r-r/(2(r+1)))).

The lower error improves h^(r-2/r) in the preceding weighted theorem. The original verified MO487716 count is unchanged; this is a companion, not another original solution.

## 1. Strictly slack linear weights

Use the mixed systems and coverage/pair/cut lemmas from Section 1 of the preceding weighted paper. Precisely, the finite vertex set W is contained in I; each distinct original D outside I is represented by some of its proper maximal intersections E_D contained in W, which cover every at-most-r_D-point subset of D. Fix 1<=d<=r_D<=R. Every edge has >=r_D+1 vertices, no pair of vertices is shared between distinct edges, and each point cut has <=b crossing edges if b vertices do not contain the point. In a split, inside edges retain their level and crossing edges projected onto the inside lower theirs by one. These assertions are unchanged from the earlier proof, including for arbitrary subsets of maxima.

Choose M=4R, t=1-1/M, and weights for d>=1

    lambda_d = 2*t^(d-1)/d,
    w_d(r) = 1+lambda_d*(r-d),
    f_d = t*(d-1)/d  (d>=2).

Write G_d(W)=sum_D w_d(r_D). For d=1, w_1(r)=2r-1<=r(r+1)/2 for integers r>=1, since the difference is (r-1)(r-2)/2>=0. The disjoint pair count therefore gives G_1<=N^2/2 (N=|W|), without an error term. All weights are >=1. For d>=2, lambda_d=f_d*lambda_(d-1) and lambda_d<=1. Also

    d*(lambda_d-(1-f_d)) = 2*t^(d-1)-1-(d-1)/M
       >= 1-3*(d-1)/M > 0,

by Bernoulli's inequality t^(d-1)>=1-(d-1)/M. This is the strict inside-budget slack, valid simultaneously for every d<=R. In particular, at each d>=2 and r>=d,

    w_d(r) <= f_d*w_(d-1)(r)                       (inside),
    w_d(r) = 1-f_d+f_d*w_(d-1)(r-1)               (crossing).

The first follows by subtracting w_d(r) from the right-hand side: the difference is lambda_d-(1-f_d). The second is exact since the excess level r-d is unchanged by projection. Since lower-level weights are >=1, each right-hand side is also <= the corresponding lower-level weight. For high crossing levels r>=d+1, the additional inequality

    w_d(r)-1 <= w_d(r-1)

follows from lambda_d<=1.

Now cut W into W1 of size a and W0 of size b by a point splitting a chosen edge; if the system is nonempty, such a cut with a,b>0 exists by properness and coverage. Let Iw,Cw,Ow be the level-d inside, crossing and outside weights. Let P be the total level-(d-1) weight on W1 of the combined unchanged inside and projected crossing edges. This is a valid mixed system of minimum level d-1; no original is duplicated. Let H be the level-d weight on W1 of the combined unchanged inside and projected **high** crossing edges (original level >=d+1). This is likewise valid at minimum level d. The three inequalities above and the number of crossing edges <=b give

    Iw+Cw <= P,
    Iw+Cw <= (1-f_d)*b+f_d*P,
    Iw+Cw <= b+H.                                    (1)

The last inequality is the new same-level charging device: charge one for each crossing edge, and charge its excess (if high) to its projected edge; charge inside edges unchanged. All are in the single H system, not independent budgets. It eliminates the need for a preliminary coarse estimate.

## 2. Double induction with only a linear remainder

For fixed R prove for every 1<=d<=R, uniformly over mixed systems at minimum level d,

    G_d(W) <= Phi_d(N) = c_d*N^p_d + D_(d,R)*N,
    p_d=1+1/d, c_d=(d!)^(1/d)/(d+1),

where D_(d,R)>=0 are finite constants. The d=1 base was proved above, D_(1,R)=0. Fix d>=2, write p=p_d, c=c_d, rho=d/(d-1), C=c_(d-1), f=f_d, D'=D_(d-1,R), and D for the constant to be chosen. Use strong induction on N. For an edgeless system the conclusion is immediate. Otherwise take a nontrivial cut. Since a,b<N, the induction hypotheses give

    Ow <= Phi_d(b),  H <= Phi_d(a),  P <= C*a^rho+D'*a.

The identity c*p=C^(1/rho) follows from the factorial formula. Put Delta_p=(a+b)^p-a^p-b^p. We may choose D>=D' and large enough to cover any fixed finite range of N, because weights are bounded by a constant depending on R and each edge consumes a distinct vertex pair, giving a uniform O_R(N^2) bound. All thresholds below are independent of D.

**Large or comparable inside side.** For a>=b, convexity gives Delta_p >= b*a^(1/d)/d. Hence c*Delta_p>=b once a exceeds a fixed constant. When a is bounded, so is N<=2a. For a<=b with a>=K0*b^((d-1)/d) and K0>=d/c, the same convexity bound with a,b swapped gives c*Delta_p>=b. In either large case the third budget in (1) gives

    Iw+Cw+Ow <= b+Phi_d(a)+Phi_d(b) <= Phi_d(a+b).

**Remaining small inside side.** Now a<=b and a<K0*b^((d-1)/d). Put u=C^(1/rho)*a*b^(-(d-1)/d), so C*a^rho=b*u^rho and c*p*a*b^(1/d)=b*u. Convexity yields

    Phi_d(a+b)-Phi_d(b) >= b*u+D*a.                (2)

If u<=1, the first budget in (1) gives Iw+Cw<=b*u^rho+D'*a<=b*u+D*a. If u>=1, use g(u)=1-f+f*u^rho, with g(1)=1 and g'(1)=f*rho=t<1. By continuity of g', there is a fixed delta>0 such that g(u)<=u for 1<=u<=1+delta. For this range the second budget in (1) gives Iw+Cw<=b*g(u)+f*D'*a<=b*u+D*a, as required by (2).

Finally for u>=1+delta, using a<K0*b^((d-1)/d) gives a^p<=K0^p*b^(1-1/d^2). For sufficiently large b (fixed threshold), c*a^p<=delta*b. Therefore

    c*Delta_p >= c*p*a*b^(1/d)-c*a^p >= (1+delta)*b-delta*b=b.

Again the third budget in (1) finishes the induction. If b is below that threshold, N<=2b is bounded and is covered by the finite-range choice of D. This completes the double induction. Notice that the strict gap t<1 is essential: it creates a fixed-width window at the critical cut, rather than a window narrowing with b as in the previous quadratic-weight proof.

For an unprojected s-covered family use R=d=s and the whole maximal intersection edge for each original outside I; every weight equals one. At most L originals belong to I, yielding the theorem. For the r-fold family analogue, choose h distinct sets per r-label class and complement them exactly as in the preceding paper. The complement family is r-covered with m=h*choose(h,r) distinct members and L<=u_r(h). The new bound gives c_r L^p_r>=h^(r+1)/r!-O_r(h^r) unless U is already >=A_r h^r (the infinite case is immediate). The mean-value inversion at A_r h^r, where the derivative is of order h, gives U>=A_r h^r-O_r(h^(r-1)). The upper bound from Section 5 of the previous paper is unchanged.

## 3. Formal evidence and next step

[LinearRemainder59.lean](../sims/LinearRemainder59.lean) gives ten strict kernel-checked declarations for the integer-scaled Bernoulli inequality, instantiated inside slack, base pair weight, affine crossing identity, combined resource, and high-crossing excess bound (including the instantiated slope <=1). The previously checked [WeightedProjection59.lean](../sims/WeightedProjection59.lean) supplies the general coverage size/projection lemmas. Local Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true` reports only propext, Classical.choice and Quot.sound. The real-power convexity and double induction are explicit prose, not claimed end-to-end kernel checked. A uniform exact binomial refinement for all s remains open in this dossier; the present argument establishes the strongest order of the lower remainder so far, not its best constant. No external-priority or internal-verification promotion is made for this companion.
