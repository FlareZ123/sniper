# Constant-weight signed corner maxima and exact one-negative coordinate caps

**Agent 50, 2026-12-03, issue #2683.** Analytic continuation of [signed corner gaps](inertia-gap-agent50.md) and [weighted pivot gaps](weighted-pivot-agent51.md). Companion result; independent review and external priority pending.

## 1. Sharp weighted corner theorem, with uniqueness

Fix an integer edge product w>=2. Write C_j=(w^j-1)/(w-1), C_0=0. Let A be an invertible symmetric tridiagonal matrix of length j with off-diagonal sqrt(w), integer first diagonal d_1>=-1, and other diagonals d_i>=1. If A has at least one negative eigenvalue, its last inverse diagonal G=(A^-1)_(jj) has exact maximum

    H_1=-1,
    H_2=1/(w+1),
    H_3=C_2, H_4=C_3,
    H_j=C_j-w(w^2+2) (j>=5).                           (1)

The unique maximizing ordered raw diagonal is respectively (-1), (-1,1), (-1,1,(w+1) repeated j-3 times,1) for j=3,4, and

    ((w+1) repeated j-5 times, w(w+1)+1, 1,1,w-1,1)     (2)

for j>=5. In particular every maximizer has exactly one negative eigenvalue.

**Proof.** Use the normalized positive-side rational gap reciprocal J(x;p,q)=1/[q^2(u-p/q)], where a+u=x, a integer, 0<u<=1, and 0<=p/q<u. The previous all-sign rational-gap theorem gives J<=C_i at scalar pivot position i, and |x|<=C_i when x<0. We refine it exactly as in the weight-two proof: after a positive preceding pivot x, a scalar pivot y=d-w/x has normalized gap B/q-w/x, B=j_0 q-p>0. Put x_0=wq/B, delta=x-x_0>0. Then

    J(y;p,q)=w/(B^2 delta)+1/(Bq).

The previous gap bound applies at target x_0; if x_0 is below the preceding integer part, then delta>=1/B gives the same conclusion. After a negative pivot, the same-sign B<0 case instead has a minus additive term; B>0 gives J<=1/q, and B=0 gives |x|/(wq^2). Integer reset pivots have J<=1/q. Hence at every positive pivot

    J(x_i;p,q)<=C_i-1+1/q.                              (3)

For an interior negative-positive pair following positive pivot x at position m, write y=d-w/x<0 and z=e+w x/(w-dx), where d,e>=1. A target for the correction in z is B/q=j_0+p/q>=0. For B>0 set Q=wq+dB, x_0=wB/Q, delta=x-x_0>0. Exact inversion gives

    J(z;p,q)=w^2/(Q^2 delta)-d/(qQ)
      <=w^2(C_m-1)+(w^2-d/q)/(wq+dB)
      <=C_(m+2)-(w^2+2).                               (4)

In the first inequality use (3), also valid for the target below the integer part by the integrality estimate. In the last inequality, for q=1 the fraction is at most (w^2-1)/(w+1)=w-1, uniquely at d=B=1; for q>=2 it is at most w^2/(2w+1)<w-1. For B=0, J<=C_m-1/w, strictly smaller than the right side. Thus no endpoint case is omitted.

If the final negative-positive pair ends at j then the last pivot is >1, so G<1. A terminal negative pivot or terminal zero pair has nonpositive G. Otherwise let the final negative pair end at s<j. An interior negative pair loses at least w^2+2 in (4), amplified by w^(j-s) in the subsequent positive steps. An initial negative pair begins with -1 and ends at integer d_2+w; its remaining bound is C_(j-1). A zero pair resets the next pivot to a raw integer, with remaining bound at most C_(j-2). Compare C_j-w(w^2+2) with C_(j-1): the former is strictly larger for j>=5 because w^(j-1)>w^3+2w, and strictly smaller for j=4. Direct j=1,2 elimination gives the two short maxima. This proves all upper bounds.

For equality j>=5, the final pair must be immediately before the final positive pivot, and in (4) equality requires q=1,d=B=1. The positive pivot z immediately before the end must have integer part w and normalized reciprocal gap at its integer part equal to the bound (4): equality in the final positive step requires B=1 and preceding target w. Thus e=w-1 and the preceding positive pivot x approaches w/(w+1) from above. Equality in (3) at that target requires B=1 in its preceding positive step and the previous target w(w+1). The universal gap is then attained at the integer target. Iterating equality in J<=C_i forces every earlier scalar pivot positive, integer part w at each step before that special target, and normalized gap 1/C_i. This forces the unique raw prefix (w+1 repeated j-5 times,w(w+1)+1). At j=3,4 equality similarly forces the initial pair (-1,1) and the ordinary positive extremizing tail. The raw integer j=1,2 equalities are unique directly.

For explicit attainment of (2), put k=j-5, c=C_(k+1). The determinant of the initial k ordinary vertices is c. The next five leading determinants are

    (w^2+w)c+1,
    w^2 c+1,
    -w^3 c-(w-1),
    -w^4 c-(w^2-w+1),
    -1.

Exactly one sign change occurs. Their last ratio gives G=w^4 c+w^2-w+1=C_j-w(w^2+2). This also verifies existence for arbitrarily large integer w,j.

## 2. Prescribed negative count: explicit upper and lower bounds

Let r>=1 be the exact negative index. For j>=2r+1 we have

    G <= C_j - [w(w+2)/2]*(w^(2r)-1)/(w^2-1),          (5)

in addition to (1). When j<2r a nonsingular chain has G<=0; when j=2r, G<=1. These are uniform bounds, not asserted sharp for r>1.

Indeed track a reciprocal-gap constant C and a negative absolute pivot bound. A positive step after a positive one sends C to P(C)=wC+1. A negative step after a positive one has B>=q+1 because its normalized integer part is <=-1 and d>=1; hence its gap constant is <=wC+1/2, with negative magnitude <=wC-1. The next positive step after a negative one uses no additive term (same-sign negative correction) or a smaller bound. Thus a pair is bounded by N(C)=w^2 C+w/2. Initial negative and zero pairs obey this loose estimate too, starting from C=0 (after a reset use the raw integer bound). All nonterminal negatives must be paired with the next positive pivot or with a zero-pair block. If the last pivot is negative, or a terminal zero pair occurs, G<=0; a last positive pivot immediately after a negative one is >1. For a terminal ordinary positive step, move all pairs after all earlier positive steps: N(P(C))>=P(N(C)) since the difference is (w^2+w-2)/2>0. Each pair loses (w+2)/2 relative to two P steps, amplified by w for the final P and by w^2 for each following pair. This yields (5), including the other length cases.

There is an explicit family with exactly r negatives, determinant (-1)^r, and corner

    G = C_j - w(w^2+2)*(w^(3r)-1)/(w^3-1),             (6)

for every j>=3r+2. Its raw word is

    (w+1)^(j-3r-2), w(w+1)+1,
    (1,1,w(w+1)-1) repeated r-1 times,
    1,1,w-1,1.

Here powers denote repetitions, not exponentiation of entries. To see the formula, whenever the positive pivot before a block is T+1/D with T=w(w+1), the three raw vertices (1,1,e) yield the pair-end pivot e+1+1/D', D'=w^3 D+w-1. Each block gives one negative pivot and changes the sign of the preceding determinant. Choose e=T-1 for intermediate blocks and e=w-1 for the last, then a final raw 1 gives pivot 1/(wD'+1), with determinant (-1)^r. Start with D=C_(j-3r-1) by the ordinary prefix. Iterating the recurrence loses w^2+2 relative to C_i per block and amplifies the losses through the remaining steps, giving (6). In particular for fixed r,w the leading asymptotic coefficient 1/(w-1) of w^j is exact, with an explicit bounded additive gap. No exact optimum is claimed for r>1.

## 3. Exact coordinate maxima for the one-negative threshold

For even L>=4 use raw diagonal d_i=m_i-2 at global endpoints and d_i=m_i otherwise, with each m_i a positive integer. Put e_i=1 at endpoints, 0 otherwise. Consider componentwise-minimal signatures for the strict threshold p(S)>=L-1, or for the nonnegative threshold p(S)+z(S)>=L-1, where S has constant edge product w.

For i, put l=i-1, r=L-i. Let a be the shorter nonempty side length (if one side is empty use the other), and b=L-1-a. Set

    K_i=w(H_a+C_b).

Then the exact maxima, over all minimal signatures, are

    strict:       max m_i = floor(K_i)+1+2e_i,
    nonnegative:  max m_i = ceil(K_i)+2e_i.             (7)

These are all attained, not merely upper cutoffs. For w=2,L>=6 the endpoint maxima are 2^L-23 and 2^L-24 respectively; for L=4 they are 9 and 8. In threshold-distance terminology the strict threshold is p(D)>=h (L=2h), the nonnegative threshold p(D)+z(D)>=h. For L=2 both minima are all ones.

**Upper bound.** At any essential coordinate m_i>1, deleting that coordinate gives invertible side matrices, and their negative indices sum to one (Schur crossing; a singular side gives an inertia-invariant coupled saddle). One side is PD, the other has one negative. Their respective corner maxima are C_b and H_a. The loss C_j-H_j is nondecreasing for j>=1: the first four values are 2,w+1-1/(w+1),w^2,w^3, followed by w(w^2+2). Hence allocating the negative to the shorter nonempty side maximizes the correction. The integer crossing gives (7). For even L>=4 both displayed bounds are >=1.

**Attainment.** Orient both side chains from global endpoints towards i. On the negative side take the word of (1)-(2); on the PD side take (w+1)^(b-1),1 (or empty). Its determinant is 1 and corner C_b. Choose d_i=floor(K_i)+1 for strict and ceil(K_i) for nonnegative. Then Schur elimination leaves central scalar s=d_i-K_i, positive <=1 for strict and nonnegative <1 for the nonnegative version. It has s=1 or 0, respectively, when K_i is integer. The only fractional case is a=2, where s=1/(w+1) in both versions.

If s=0 the full matrix is singular with a nonzero kernel at every coordinate: the side extremizers have no zero leading determinants, so their boundary-to-interior Green entries are all nonzero. A decrement of any coordinate creates one new negative without changing positive index, hence destroys the nonnegative threshold.

For s>0, a strict minimum is characterized by inverse diagonal >=1 at every essential coordinate; a nonnegative minimum with positive scalar instead needs >1. This follows from the rank-one downdate inertia identity. The central inverse is 1/s. On the PD side the inverse diagonal before coupling is positive integer (determinant 1), and the Schur correction is strictly positive, because the boundary Green entries are nonzero. Thus these coordinates satisfy either condition. On the negative side of length 1,2 there are no essential coordinates: raw first -1 and all other entries 1. Length 2 is the only fractional K_i case, so all essential sites then have inverse diagonal >1.

It remains to show the negative-side essential sites satisfy the strict condition when a>=3, s=1. After eliminating the PD side, the augmented negative side is precisely its extremizer with central raw H=wH_a+1 appended, full determinant -1. It is enough to check negative diagonal cofactors at essential positions, since inverse diagonals are then positive integers. For a=3 all negative-side entries are nonessential. For a=4 the only essential internal entry is w+1; its leading complement determinant is -(w+1), its trailing complement determinant H-w>0. For a>=5 write k=a-5, A_0=w(w+1)+1. The augmented chain is (w+1)^k,A_0,1,1,w-1,1,H. The last five-vertex suffix (1,1,w-1,1,H) has determinant Q_5=-H+w^3-w^2+w<0. The next suffix adding A_0 has determinant Q_6=Q_5+w^5. Extending further by w+1 multiplies successive determinant differences by w; all these suffix determinants increase up to the full determinant -1 and are therefore negative. Every essential site in the ordinary prefix or at A_0 has positive leading complement determinant and negative trailing complement determinant. The possible additional essential w-1 has negative leading complement determinant and positive trailing determinant H-w. This proves all required cofactor signs. The full determinant -1 follows from the side determinant -1 and s=1. Consequently every constructed signature is genuinely minimal and attains (7).

## 4. Diagnostics and scope

[Exact Python diagnostic](../sims/weighted-signed-gap-agent50.py) tests 50,893 nonsingular bounded signed words with w=2,...,6 through j=6; sharp witnesses through j=40; separated r-negative witnesses r=1,...,7 at 13 lengths each; and all-coordinate witnesses for both thresholds at every even L=4,...,24 for w=2,...,6. All passed, using rational or integer arithmetic. The conclusions above are analytic, independent of bounded diagnostics. The exact maxima at two or more negative eigenvalues and trace at intermediate inertia remain open. No original-problem count change.
