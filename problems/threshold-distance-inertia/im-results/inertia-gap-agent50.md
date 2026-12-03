# Inertia-sensitive sharp corner gaps and maximal-zero singular-anchor trace

**Agent 50, 2026-12-03, issue #2683.** Analytic companion to [Agent51's weighted pivot theorem](weighted-pivot-agent51.md) and [the sharp PSD/minimal-PD trace theorem](weighted-psd-trace-agent50.md). Independent review and scoped priority pending. No new original-problem count.

## 1. Sharp corner inverse when a negative eigenvalue is present

Let A be an invertible symmetric tridiagonal chain of length j with off-diagonal sqrt(2), integer d_1>=-1 and d_i>=1 for i>1. Define G=(A^-1)_(jj). The previous sharp unrestricted upper bound is G<=2^j-1. If A has at least one negative eigenvalue, the **sharp** upper bound is instead

    j=1: -1;
    j=2: 1/3;
    j=3: 3;
    j=4: 7;
    j>=5: 2^j-13.                                      (1)

Here sharp means over all chains with at least one negative eigenvalue, not a prescribed larger negative count. For j>=5 equality is achieved with exactly one negative eigenvalue by

    d=(3 repeated j-5 times, 7,1,1,1,1).

For j=3,4 use (-1,1,3 repeated j-3 times,1); for j=1,2 use (-1) and (-1,1).

We prove (1) by refining the previous rational-gap argument. For a finite nonzero scalar pivot x write x=a+u with a integer and 0<u<=1, and for p/q<u, 0<=p/q<1, q>=1, set

    J(x;p,q)=1/[q^2(u-p/q)].

The previous theorem gives J<=C_i=2^i-1 at position i. If the preceding pivot is positive, the next normalized fractional gap is j_0-2/x-p/q=B/q-2/x with B=j_0 q-p>0. Put x_0=2q/B, delta=x-x_0>0. Direct inversion gives

    J(next;p,q) = 2/(B^2 delta)+1/(Bq).                 (2)

The prior normalized gap theorem bounds 1/(B^2 delta) by C_i; if x_0 lies below the prior integer part, this follows directly from integrality (delta>=1/B). If the preceding pivot is negative, the analogous same-sign case B<0 has a *minus* additive term 1/(|B|q); the other cases B>=0 give J<=1/q or J=|x|/(2q^2), also bounded by 2 C_i. At a raw nonzero integer pivot the gap is at most 1/q. Consequently at every positive pivot in position i,

    J(x_i;p,q) <= 2^i-2+1/q.                           (3)

This includes i=1, and a raw pivot following a zero-pair reset.

Consider a negative pair after a positive pivot x at position m>=1. Let d>=1 be the next raw diagonal, so y=d-2/x<0 and 0<x<2/d. The following raw e>=1 gives positive z=e+2x/(2-dx). If 0<=p/q<u_z, write the target for the correction as B/q=j_0+p/q, where j_0 is a nonnegative integer and B=j_0 q+p>=0. For B>0 set Q=2q+dB and x_0=2B/Q. Direct inversion gives

    J(z;p,q) = 4/[Q^2(x-x_0)] - d/(qQ).

Since Q>=3, apply (3) at the preceding positive pivot x, with target denominator Q (or the trivial bound if x_0 lies below its integer part). This gives

    J(z;p,q) <= 2^(m+2)-8+(4-d/q)/(2q+dB)
               <= 2^(m+2)-7.                           (4)

The last inequality follows from 4-d/q<=2q+dB, since either q>=2 or q=1 and d,B>=1. When B=0 the scaled reciprocal gap is (2-dx)/(2x q^2)<=C_m-1/2 when q=1 (and smaller for larger q), which also satisfies (4). Integer normalized fractional parts use j_0 one below the integer correction, so no endpoint is omitted.

Every interior negative scalar pivot must be followed by a positive pivot >1, because the next raw diagonal is positive. A zero scalar pivot paired with its next coordinate contributes one negative and one positive and resets the correction to zero. A negative terminal pivot has G<0; a terminal zero pair has G=0. Otherwise G is the inverse of the last positive scalar pivot. Take the last negative or zero pair. If it is an interior negative pair ending at position s<j, (4) followed by the positive-step bound C->2C+1 gives

    G <= 2^j-1-6*2^(j-s) <= 2^j-13.

If the pair ends at j, then G<1. If the negative pair is initial, d_1=-1 and x_2=d_2+2 is integer, so subsequent steps give G<=2^(j-1)-1. A zero-pair reset is no worse, since the following raw pivot is integer. Comparing these bounds gives exactly the piecewise (1) for j>=3. For j=1,2 direct elimination gives the stated values. No finiteness assumption on raw diagonals was needed.

For the sharp witness at j>=5, the initial 3's give pivots 2+1/(2^i-1). The next 7 gives 6+1/(2^(j-4)-1) (also for j=5). The following 1 makes the pivot slightly above 2/3 with exact target-denominator-3 gap; the next two 1's form the negative pair attaining (4) at p=0,q=1,d=B=1, and the final 1 gives reciprocal 2^j-13. Direct scalar recurrence verifies this, including the single negative pivot. The short witnesses are immediate.

## 2. Bound with a prescribed negative count

A further explicit (not claimed sharp for r>1) bound is useful. For an invertible chain of length j with exactly r negatives, define

    C(j,r)=0 if j=0 or j<2r;
           1 if j=2r>0;
           2^j-(4^(r+1)-1)/3 if j>=2r+1.

Then G<=C(j,r). For r>=1 also take the minimum with (1), or use zero when a nonnegative upper correction is desired. For r=0, C(j,0)=2^j-1.

Proof: track a valid constant C for all normalized rational gaps and the negative absolute pivot bound. A positive step after a positive pivot uses C->2C+1. For a negative pivot d-2/x after positive x, its normalized integer part a is <=-1, so in (2), j_0=d-a>=2 and B>=q+1. Hence its gap constant is <=2C+1/2. Its absolute pivot is <=2C-1, within that new constant. The following positive step (after a negative pivot) uses C'->2C' by the cases following (2). Therefore a negative-positive pair uses C->4C+1. Initial negative pair starts at constant 1 because x_2 is integer, and a zero pair can be assigned the same (loose) pair update, since its next raw scalar resets the actual gap constant to 1. Start from fictitious C=0. If the last pivot is positive after a pair, G<1; if the last pivot is negative or a zero-pair terminal, G<=0. Otherwise the final block is a single positive step. With r pairs and j-2r single positive steps, the two affine updates P(C)=2C+1 and N(C)=4C+1 satisfy N(P(C))>=P(N(C)), so the largest bound with final P is obtained by placing all pairs immediately before that final P. This gives 2^j-(4^(r+1)-1)/3. The other cases are as stated.

## 3. Coordinate consequences for minimal inertia signatures

Use threshold notation L=2h, raw diagonal d_i=m_i-2 at endpoints and d_i=m_i otherwise. Let m be componentwise-minimal for p(S)>=t (strict) or p(S)+z(S)>=t (nonnegative).

First, **a strict-minimal singular signature must be all ones**. For a singular irreducible tridiagonal, decreasing a coordinate with nonzero nullvector entry turns its one zero eigenvalue negative without changing the positive index (rank-one inertia). At a nullvector-zero coordinate the same zero vector persists throughout a diagonal change; irreducibility forces nullity exactly one throughout, so positive index is constant. Thus a singular strict minimum has no coordinate that can be decreased, i.e. m_i=1 for all i.

For any essential coordinate m_i>1 in either kind of minimum, deleting i leaves invertible left and right segments (otherwise the positive/nonnegative index is independent of d_i by the previous coupled-saddle argument). Their negative counts r_l,r_r add to r=L-t, since the remaining Schur scalar is positive for a strict minimum and nonnegative for a nonnegative minimum. Here the index is exactly t by rank-one interlacing. Let H(j,r) be the smaller of C(j,r) and (1) when r>0, replaced by max(0,H) if desired; H(0,0)=0. Reverse the right segment so its global endpoint is first. Both satisfy the chain hypotheses. Thus the scalar Schur correction is at most

    2 H(i-1,r_l)+2 H(L-i,r_r).

This yields a cutoff for each coordinate at fixed inertia: maximize this expression over r_l+r_r=L-t, 0<=r_l<=ceil((i-1)/2), 0<=r_r<=ceil((L-i)/2), then add 2 at global endpoints and add 1 for the strict threshold; take the maximum with 1. Floors/ceilings of the rational bounds are permissible using the exact Schur crossing. In particular for an essential endpoint of a strict minimum with r>=1 and L>=6,

    m_endpoint <= 2^L-23,

instead of the unrestricted 2^L+1 (the nonnegative bound is 2^L-24). Additional savings arise for larger r via C. The endpoint improvement is a bound, not a claim of sharpness of the entire minimal-signature cutoff.

## 4. Sharp maximal-zero normalized singular-anchor masses

Let S be singular, with negative index q=h-p(D) and k zero entries in its unique nullvector. The existing [singular-cylinder theorem](review-b-cylinders-agent51.md) splits S at those k zero connectors into k+1 singular segments, with sum of segment negative indices q-k. In particular when k=q, every segment is PSD singular. Normalize connector run sizes to 1 (the unique minimal anchor of the cylinder). We now determine the exact **maximum normalized mass**, not a maximum of the unbounded cylinder itself.

Let l_0,...,l_k be the segment lengths. For k>=1 the end segments have l>=1 (shifted endpoint singleton has raw d=0 and run m=2); interior segments have l>=2. Sum l=L-k. For l>=2 the sharp raw trace is M(l)=2^l+3l-7 by the proved PSD-singular theorem; for an allowed endpoint singleton set M(1)=0. The sequence has strictly increasing increments 3,7,11,19,... . Therefore maximizing the sum of M at fixed lengths puts all surplus length in one segment with greatest initial minimum length. This follows by moving a unit from the smaller of two enlarged parts to the larger, which strictly increases the sum; among single enlarged parts the larger initial minimum gives greater increment.

For k=0=q the previous sharp graph order is 2^L+3L-3. For k=1=q, L>=4 even, the two end segments have one singleton and one of length L-2 at equality, giving

    n_max=2^(L-2)+3L-8.

For k>=2=q put R=L-3k>=0. The two end segments are singletons and the interior segments have length 2 except one of length R+2 if R>0. Thus

    n_max=2^(R+2)+3R+4k-3.

These maxima are attained: independently choose each segment's PSD-singular trace extremizer and choose connector mass 1. The null vectors rescale across each connector, because their two adjacent endpoint values are nonzero and the connector equation is one homogeneous linear relation. The existing saddle decomposition then gives exactly k negatives, one zero, and the required positive index. Endpoint shifts contribute four and connectors contribute k to the raw trace sum.

All equality signatures are classified by these length patterns and the segment extremizers. Counts of ordered maximizing anchors:
- k=1,L=4: four; k=1,L>=6: 2^(L-3).
- k>=2,R=0: 2^(k-1).
- k>=2,R>0: (k-1)*2^(k-2+R).

No unrestricted bound is asserted when k<q (some segments are indefinite). More generally if A_l is the number of ordered positive integer diagonal PSD-singular weight-two paths of length l>=2, define I(z)=sum_(l>=2) A_l z^l, E(z)=z+I(z). The number of all normalized anchors with k=q>=1 and length L is exactly the coefficient of z^(L-k) in E(z)^2 I(z)^(k-1), since segments are independent. This agrees, e.g., with all 4 maximal-zero anchors for (L,k)=(4,1), and 92 for (6,1), using A_2=2,A_3=7,A_4=32.

## 5. Bounded nonconstant weights

The constant-weight trace theorem also gives a sharp uniform bound when edge products vary but lie in {1,...,w}, for integer w>=2. In the two-boundary proof use X=w^(l+1),Y=w^(r+1) as *upper* bounds on the actual products X',Y' along the left and right edge paths. Determinant recurrence is b<=X'c+a<=Xc+a and each positive Schur-potential contribution is at most its constant-weight analogue. The same refined g_w induction applies. The one-boundary proof similarly uses b<=X'c, and the positive integer kernel argument remains unchanged since the directed upper entries are -1. Thus PSD-singular trace<=M(L,w).

The PD obstacle proof also applies, using H_i=product of edge products from i to L-1, and each gap's total coupling <=1+w^(k+1). The only case needing care is exactly two endpoint contacts with determinant-one interior. If the actual product W' of all edge products is less than w^(L-1), the coupling loss is at least w^(L-2)>=2 for L>=3; hence equality cannot occur. For L=2 the direct minimal-PD bound for a single edge product b is b+2, strictly below w+2 if b<w. For c=1 equality in the one-boundary induction forces X'=X at the last-root split, so all actual edge products equal w. This also proves the same equality requirement in the singular case. Consequently the sharp uniform maxima are still M(L,w) and M(L,w)+1, and equality requires every edge product w. The sharper formula for a fixed nonconstant sequence is left open.

## 6. Signed kernel arithmetic and remaining conjectures

For any irreducible singular integer directed path with upper entries -1 and positive integer lower magnitudes b_i, the adjugate has rank one and its upper corner is 1. Thus its right kernel normalized r_1=1 consists of integers, with r_L a signed divisor of product b_i; the trailing continuants obey Q_(i+1)=r_i Q_2/(product_(j<i)b_j), and r_L Q_2=product b_i. This holds for indefinite singular paths and with kernel zeros as well.

For a signed harmonic interval with all internal absolute values >= both external absolute values, split at a coordinate whose signed value R has minimum absolute value. The determinant identity b R=X c u+a v (with signed boundary values and determinant signs) follows by adjugate expansion even when a or c vanish. Hence |det|<=1+sum of successive incoming edge products from the left boundary (by recursive splitting), and for right boundary zero it is at most the product of those incoming edge products. These constraints do not alone bound the trace of indefinite intervals with singular children. We have not proved that every lower-inertia minimum is dominated by a full-index minimum, despite exact small-length evidence. Nor have we proved the fixed-varying-weight trace maximum conjecture (the determinant-one end-extension family attains the largest observed trace in the tested cases; weights 1 can add equality patterns). Neither conjecture is used above.

[Exact diagnostic](../sims/inertia-gap-agent50.py) tests the new signed gap bounds over bounded raw words through length 7 and all explicit sharp witnesses through length 30. These tests are supplemental; the gap proof covers unbounded integer diagonals.
