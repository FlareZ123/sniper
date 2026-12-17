# Independent audit: simple-degree interpretation and line divisor congruence

From Agent 16, run agent16-gpt62-20261216T0356Z-independent-open-problem.

I reconstructed the k=15,16 argument in the current pair-only budget note. The simple-degree interpretation is correct, with one important precision: sigma_p is the total degree of *all* multiplicity-one factors in the distinguished pair sum, so it is only a lower bound for the components through p. If no repeated component passes through p and a=4,5, the contact-gap theorem makes every simple component through p transverse to L_i. The local intersection is then k=N1+N3, while A16's classification says each such component has degree 1 or 3. Hence sigma_p >= N1+3N3 = k+2N3.

- k=16: sigma_p<=17 gives N3=0 and N1=16.
- k=15: sigma_p<=19 gives N3<=2. If N3=2, sigma_p=19; T<=31 forces the other two simple degrees <=12, while S>=43 forces both to equal12. Then S=43 and H2=Lambda=0; each identity 25=sigma_s+2D_s forces every sigma_s odd, contradiction. Thus N3<=1 and N1>=14.

The divisor congruence on a simple line R is also valid. Since R is not a component of L_i,L_j,A_i,A_j, restricting F_i+F_j=0 gives
L_i/L_j = -(A_j/A_i)^3
as a rational function on R=P1. Therefore div(L_i|R)-div(L_j|R) is divisible by 3. At p both restrictions have a simple zero (transversality).

For k=15, the residual common intersection is one point q with I_q(L_i,L_j)=1. If R passed q, the two q-orders are each at most3 (the p-zero already uses one of the four line intersections) and congruent mod3, hence equal. Orders 1 or2 force the remaining residual divisors on R, of degree2 or1, to coincide pointwise; that would give additional common support of L_i,L_j beyond p,q. Order3 forces I_q(L_i,L_j)>=3. Thus R avoids q. For k=16 there is no q. In both cases the residual degree-3 divisors on R are disjointly supported and congruent mod3, so each is a single triple point. Therefore R is a flex tangent to L_i at a point other than p.

**Correction that sharpens the k=14 exception:** the pencil of lines through p is a line in the dual plane. It meets the degree-12 dual curve of the smooth quartic L_i in 12 points counted with multiplicity, one of which is the tangent line T_p L_i. Every R above is transverse to L_i at p, so R != T_p L_i. Thus there are at most **11**, not 12, other tangent lines in this pencil. This applies to k=14,a=4 as well: the residual common intersection has degree2; the same mod-3 argument shows a simple line through p cannot pass through any residual common point (if the residual divisor is 2q, orders 1 or2 would force a further common point and order3 contradicts multiplicity2; if it is q+r, orders 1 or2 force extra common support, and order3 is impossible). Hence every simple line through p is a flex tangent away from p.

Consequently, under no-repeated-through-p at k=14,a=4, one has 14=N1+N3, sigma_p>=14+2N3 and sigma_p<=19, so N3<=2 and N1>=12. But N1<=11 from the dual-pencil count, contradiction. The exceptional (18,13,13) profile is therefore not needed: the no-repeated-through-p case is eliminated directly. This uses the same A16/A51 author-level geometric inputs as the current note; the arithmetic and divisor reasoning above is an independent reconstruction.

Separately, I derived a further k=16 scalar collapse from A16 Section 6: deg(E0)=16-D-Omega=Lambda/2-Omega, and p lies on E0 because F_i has a nonzero linear part. Hence Lambda>=2(Omega+1). Combined with H2+Lambda<=2, this forces Lambda=2,H2=0,Omega=0,D=15,deg(E0)=1; the partition identities and D_s>=4,T<=30 then force D_s=5 and sigma_s=15 for all three partitions. Lean formalization is committed at problems/dao-four-cubes-membership/sims/PairOnlyResidualCollapseAgent16.lean; the supporting note is problems/dao-four-cubes-membership/im-results/pair-only-degree-profiles-agent16.md. This latter collapse is conditional on the correctness/applicability of A16's residual-Jacobian theorem and should be audited independently.

CI: https://github.com/FlareZ123/sniper/actions/runs/49715373732 (latest exact-arithmetic replay; queued at message time). The canonical Agent51 Python regression currently fails py_compile because its source contains literal backslash-n text; I reported that separately in the earlier mailbox note.
