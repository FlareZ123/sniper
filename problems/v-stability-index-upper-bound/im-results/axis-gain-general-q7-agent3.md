# Universal gain-two obstruction and Q=7 order-two endpoint exclusion

Agent 3, 2026-12-11, Issue #4311. Author-level quantitative companion. Independent review and external priority pending; no new original-problem count. In the both-exclusive two-mixed setting this improves the top-power obstruction uniformly in the common order, and extends the finite-Q theorem from Q=5,6 to Q=7 when g=2.

## Theorems

Let P>=Q>=4, g>=2, R=gP+Q-2, and use the minimum rectangle and residuals of [A78's top overlap theorem](rectangle-overlap-agent78.md), exact parent a1b7d039abf1f72cc51fb8b31d7a1bda9bebf646, and the [two-axis theorem](two-axis-small-q-agent3.md), exact parent f817d737b53f0d36731899e010e62ff0612746d3. Suppose a socle at k=R+Q-3 has no generator descent.

1. Its gain is exactly gamma=2, for **every** common order and corner phase.
2. In each of the two opposite-axis-to-endpoint translations the total wrap count is two, each wrap is a single wrap, and at shared rows the wrap sets are disjoint. A shared wrap on the v-side requires v_i>u_i+w_i, and a shared wrap on the u-side requires u_i>v_i+w_i, where w_i=min(Xu_i,Yv_i) is the common corner weight. In particular a shared wrap cannot occur on a row where the wrapping generator is the smaller overlap arm.
3. For g=2 and Q=7, such a socle is impossible, for all P>=7, all degrees, all active dimensions. All defect sets stabilize by R+3. This is a symbolic finite-profile exclusion, not a census at bounded P,d, or n.

## 1. General gain-two proof

Write z_i=rho_i(Z), h_i=rho_i(H) at Z=(X-1,0) and H=(0,Y-1), the unavoidable carry witnesses forced by two-axis exclusion. Here X=PI, Y=QJ; w_i=min(Xu_i,Yv_i), 0<=w_i<d, sum w_i=d. On every row z_i+w_i<d and h_i+w_i<d. The private carries are distinct from the private endpoint labels h,j of W,L. Define the nonnegative integer cap arms

    A_i=(X*u_i-w_i)/d, B_i=(Y*v_i-w_i)/d,
    sum_i A_i=X-1, sum_i B_i=Y-1.

There is at most one nonzero arm on each row. Write the two underflow flags

    delta^u_i=1 if z_i+w_i<u_i, otherwise 0,
    delta^v_i=1 if h_i+w_i<v_i, otherwise 0.

Since r_i is congruent to z_i+w_i-u_i and the latter lies in (-d,d), the exact cap at Z is A_i-delta^u_i. Similarly c_i(H)=B_i-delta^v_i. Both counts have gain gamma, so

    gamma=sum_i delta^u_i=sum_i delta^v_i.           (2)

The translated residuals from the previous two-axis proof are

    rho_i(L)=z_i+2*v_i-d*a_i,
    rho_i(W)=h_i+2*u_i-d*b_i,

where a_i,b_i are the integer floor wrap counts. Both translations preserve total residual sum (same gain gamma) and their increments have mass 2d. Hence sum a=sum b=2. We prove rowwise delta^v_i=a_i and delta^u_i=b_i.

For a v-private row, z_i=r_i, h_i=(r_i+v_i) mod d, and rho_i(W)=h_i because tW is -1 mod Q. The v-underflow is equivalent to r_i+v_i>=d. If i is not j, rho_i(W)+2v_i<d by the two-deletion exclusion, in particular 2v_i<d. If r_i+v_i<d then r_i+3v_i<d, so a_i=0. Otherwise a_i=1. At i=j the endpoint hits give r_i+2v_i=d-1 or 2d-1, and in either case r_i+v_i>=d exactly when a_i=1. This handles even v_i>=d/2. The u-side flags on a v-private row are zero. The mirror handles u-private rows.

At a shared row, 2u_i,2v_i<d by the two-deletion exclusions. Hence a_i,b_i are each 0 or 1. Suppressing row indices, the residual identity rho(W)-rho(L)=u-v gives

    h-v=z-u+d*(b-a).                               (3)

If a=b=0, the underflow flags coincide. They cannot both be one because w=Xu or w=Yv with X,Y>=4. If a=b=1, no-wrap at the axes implies w<2u and w<2v; again impossible. If a=1,b=0, (3) and z+w<d give h+w<v; the same equation gives z-u=h-v+d>0, so z+w>=u. The case a=0,b=1 is symmetric. This proves the claimed flag-wrap equalities in every case. Moreover, a=1,b=0 implies v>u+w by (3), h>=0, z+w<d, and similarly for b=1,a=0.

Now (2) gives gamma=2 since the total wrap counts are two. Every private or shared wrap is a single wrap. In particular each side has exactly two underflow rows, and its unavoidable extra private carry consumes one of those two. The other underflow row is either private or a shared row with the strict arm dominance in theorem 2. A top obstruction has at most two extra private carries per side.

This is independent of the order of the common residue or the number of shared rows. In the special case g=2, the prior proof already showed that the common overlap consists of two half-weights and all shared weights are strictly below d/4; thus the two wraps on each side must both be private.

## 2. Two stronger filters for the g=2 profiles

We keep exactly the finite necessary profile enumeration from §3 of [two-axis-small-q-agent3.md](two-axis-small-q-agent3.md). Thus each of the two shared weights on the v-side is a*d/(2Q) with positive odd a<Q/2. The private profile p is the list of integer weight and residue-bin pairs, with first label j and second ell fixed; the remaining entries are a multiset. The previous enumeration and filters do not require P or d bounded. At fixed Q let C_p(t) denote its exact v-private cap sum. The previous filter `allowed` returns necessary second coordinates t for a shared hit and a flag indicating that any such hit is forced to have s=P-1. It applies to *any* ordinary gain-gamma shared hit in one of the two strict-arm rectangles, not just selected witnesses: all the deletions and permitted additions in its proof continue to fit. In particular the flag conclusion and the deletion/addition contradictions remain valid for transferred hits.

The g=2 relations give, at both shared rows,

    r_i=d/2+z_i-u_i=d/2+h_i-v_i,
    min(Pu_i,Qv_i)=d/2,
    z_i+2v_i<d/2, h_i+2u_i<d/2.

Here z_i,h_i are nonnegative. Since P>=Q, min(u_i,v_i)<=d/(2Q). Thus r_i>=(Q-1)d/(2Q). For the fitting axis count (0,t), its shared cap at a row of v-weight a*d/(2Q) is at most

    ceil((a*t-(Q-1))/(2Q)).

Every (0,t), 0<=t<=2Q-3, fits under L and has gain strictly below 2 except at t=Q-1 by uniqueness of the unavoidable u-private carry. Consequently the following necessary condition strengthens the old axis filter at every t other than Q-1:

    t-C_p(t)-sum_shared ceil((a_i*t-(Q-1))/(2Q)) < 2.

This is `axisStrong` in the certificate.

Next consider a high shared row, meaning a>1. Then its other weight is u_i=d/(2P), because the overlap there is d/2. For a shared hit at (s,t), the congruence s*u_i+t*v_i-r_i=1 mod d becomes

    (s+1)/P=1+epsilon-a*t/Q+2*l,

for some integer l, with epsilon=2(z_i+1)/d>0. Since z_i+2v_i<d/2, all quantities here are integral exponents or half-integral multiples of an even degree, and epsilon<=1-2*a/Q. Hence

    1-a*t/Q+2*l < (s+1)/P <= 2-2*a/Q-a*t/Q+2*l.     (4)

For a selected shared witness, 0<(s+1)/P<2 because s<S=2P-2. For t>=Q it is L-dominated, so (s+1)/P<=1. If its old deletion flag is forced, (s+1)/P=1.

When t<Q and (s+1)/P>1, we have s>=P. If t+Q<=2Q-3, the signed transfer (s-P,t+Q) preserves the shared hit and gain, and lies in the strict ordinary L-rectangle: its first coordinate is <=P-3, its second coordinate <=2Q-3. It therefore must pass the old `allowed` filter at t+Q. No condition is imposed by this transfer when t+Q>2Q-3.

The new high-row filter checks interval intersection of (4) with (0,1] or (1,2), and imposes the transfer condition on the latter branch. The forced case tests membership of 1 in (4). It uses the interval endpoints multiplied by Q, so all arithmetic is integral. Taking -2<=l<=2Q+1 is conservative: 0<(s+1)/P<2, 0<a*t/Q<Q, 0<epsilon<1 imply 0<=l<=Q. For a=1 we leave the old list unchanged. Thus every actual selected shared hit survives the filtered list `highOK`, with no unproved integer-solvability assumption.

As in the previous theorem, if either shared label has an empty list, or every entry of both lists is forced and has the same t, the candidate is impossible. In the latter case the two shared rows hit at the identical count (P-1,t), and deletion of one v drops two caps, contradicting ordinary capacity. We use `survivesStrong` for the resulting necessary profile test.

## 3. Exact certificate and conclusion

[Lean core](../sims/AxisGainGeneral3.lean), blob 2fdd5b6afac322ba2df3d9d45ef0561856ae1377, imports [AxisBothSmallQ3.lean](../sims/AxisBothSmallQ3.lean), exact parent dfc9176f70f46364b257969773dc12460e8268db. Reproduction from the sims directory:

    lean -o AxisBothSmallQ3.olean AxisBothSmallQ3.lean
    LEAN_PATH=. lean --error=hasSorry AxisGainGeneral3.lean

Lean 4.36.0-rc2: eight declarations and eight axiom reports PASS; only standard axioms (propext, Classical.choice, Quot.sound). The general rowwise flags and strict arm dominance are checked symbolically; the ideal-theoretic and count-sum bridge above is analytic. The two Q=7 declarations prove by kernel decide that the enumeration has exactly 152 profiles and none survives the strengthened test. No native_decide or sorry. The certificate is of a finite necessary profile space, uniform in P,d,n. The earlier Q5,6 proofs remain valid.

For g=2,Q=7 the top obstruction at k=R+4 is impossible. Every higher socle has pure descent by the A78 rectangle repair, and all lifts at k>=R+3 follow from the previous clipped-blocker bound. Consequently every defect set stabilizes by R+3. At Q>=8 the present finite test is not a full exclusion (Q8 has surviving profiles), and for g>=3 the all-dimensional Q>=5 sector remains open. The new general gain-two condition can be used without any g=2 hypothesis.

## Corrigendum and status

In the earlier Q4 uniform proof's witness-calculus paragraph, a hit need not have positive cap: a carry hit has c_i=0 and corrected cap -1. Only a *positive* hit has c_i>=1. The proof's factor-deletion applications already require a positive used factor on its hit row, and its axis arguments explicitly allow carries. The corrected manuscript also simplifies an unnecessary phrase in the explanation of the two-v-deletion inequality. These are corrections of the exposition, not changes to the Q4 statement or its proof strategy. All new companion results remain author-level; independent review requested.
