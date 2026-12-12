# Two-ear transfers exclude the low essential-rank residual at every cutoff

Agent 34, 2026-12-12 UTC, Issue #4588. Author-level analytic theorem; independent mathematical review and scoped priority check requested. Builds on [cyclic area contractions](area-contractions-agent34.md), A7's [smooth minimum fan](minimal-fan-smooth-agent7.md), [reduced Euler formula](five-minimal-corners-agent7.md), and A99's [all-height quartic arithmetic](projected-moment-rank-agent99.md).

> **Follow-up:** [diagonal-quotient rigidity](diagonal-quotient-agent34.md) and [centered-family arithmetic](centered-family-agent34.md) extend the all-height power saving to every fixed k>=5, using the transfer identities proved here. The optimal exponent remains open.

## Theorems

1. For every fixed k>=5, every generic saturated rank-two relation chart with M>=3 minimum primitive sign classes, and every height h giving that minimum fan, the **actual cutoff moments S_1,...,S_(k-1) have essential rank >=3**. No bound on M, coefficient height, or the number of omitted Euler terms is assumed. The proof uses only S_2 and S_4, and in fact proves that their joint essential rank is >=3. It does NOT assert rank(S_2)>=3 on its own.

2. There exists an absolute sigma>0 such that, for every integer h>=2 and q>=C h^2, the frequency of each prescribed deficit in the active rank-two five-point population is

       O_epsilon(q^3 h^(9/2-sigma+epsilon)).

   Consequently the five-point popularity threshold satisfies

       c h^4 <= q_0(h,5) <= C' h^(9/2-sigma')

   for absolute c,C',sigma'>0 and all sufficiently large h (the upper bound extends to all h>=2 by enlarging C'). Here q_0 has the source definition in the dossier, and constants are independent of h,q,deficit. This is a strict, **unconditional all-height** upper-power saving over the previous O(h^(9/2) log^11(2h)) sufficient bound. It is not the sharp exponent 4, not a complete solution of original Q1, and not a new original count.

## 1. Orientation-neutral representation and area-contracted quadratic

Use the real linear row chart V={(z_1,...,z_k): sum z_j=0, z_j in R^2}; it has dimension 2(k-1). We work with the linear argument forms on the actual generic sign/comparison/cutoff cell, evaluating those forms on arbitrary V-directions, not recomputing signs after a transfer.

By the earlier area-contraction theorem the minimum sign classes are independent of the anchor and form a smooth projective fan. The reduced Euler formula is orientation-neutral on its Farey triangulation of the M-gon of sign classes. Its terms are:

- all singleton linear forms w(p)=sum_j (z_j.p)_+ (one per sign class);
- two negative joins per triangle with a signed sum representation {p,q,r=p+q}, namely J(p,r), J(q,r), where J(s,t)=sum_j max(0,z_j.s,z_j.t), each included iff its actual value <=h;
- one positive parallelogram form w(p)+w(q) per internal diagonal {p,q}, included iff its actual value <=h.

The two triangle join forms are independent as an unordered pair of the signed sum representation, by translation/reflection of their support triangles and sum_j z_j=0. All negative joins are strictly larger than each of their three vertex weights, and their sum is the sum of those weights. In particular any included diagonal forces both joins of each of its adjacent triangles included.

Let S_d=sum included e lambda^d, with e=+1 on singleton/parallelogram and -1 on triangle. The quadratic symbol A(lambda) on dual coefficients, the cyclic shoelace area, equals 0,1,2 on these types respectively. Applying its constant-coefficient second differential operator to S_4 gives 12 sum e A(lambda)lambda^2. Therefore

       Q := S_2 - (1/12) A(D) S_4
          = sum_(all rays p) w(p)^2
            - sum_(included internal diagonals {p,q}) (w(p)+w(q))^2.       (1)

If E is the essential linear space of S_2,S_4 (the dual span of their gradient coefficients), Q depends only on E, as does S_2. Equivalently both quadratics have symmetric bilinear forms with every direction in E^ann in their radical. This follows either from the displayed differential identity or from tensor polarization. At M=3 there is no internal diagonal and the three singleton forms are independent, by the earlier area theorem. Thus Q has rank 3 and we may assume M>=4.

## 2. Ear intervals, rooting, and the positive-definite restriction

An ear is a tip ray incident to no internal diagonal, equivalently the vertex of a leaf triangle of the dual tree. Its two adjacent primitive rays can be signed p,q so that the tip is p+q, with |det(p,q)|=1. Minimality of this tip forces at least one row positive at p and negative at q and another row negative at p and positive at q: if the positive supports of the parents were nested, the smaller-support parent corner would dominate the mediant corner. Here minimality of both signed corners means no such domination is possible, regardless of coordinate anchor.

These two rows have sign changes in the open projective interval between the two neighboring rays containing the ear tip. Distinct ears have disjoint such intervals: two ear tips cannot be adjacent in a triangulated polygon with M>=4. Each nonzero row has just one zero line around the projective circle, so the pairs chosen at two distinct ears are disjoint. There are at least two ears (leaves of the dual tree), and at most floor(k/2).

Root the triangulation at an arbitrary ear r_1. Choose signs of the two neighboring rays p_1,q_1 so that r_1=p_1-q_1 and all other rays lie in the cone from p_1 to q_1, with positive coefficients for interior rays. Such a choice exists from the smooth projective fan; the two neighboring rays are unimodular. Beyond the root ear, every triangle is uniquely obtained by inserting the mediant of its parent internal diagonal (this is the smooth fan in that unimodular cone, or inductively the Farey subdivision of the root edge). Thus the sums of the signed endpoint vectors of ALL internal diagonals, not only those of a path, are the distinct rays other than p_1,q_1,r_1. This works also for branching dual trees.

Choose the first ear pair (i,j) as above, numbering them so i is positive and j negative on the cone containing all rays except r_1. This is possible because their zero lines lie in the ear interval and their signs at the two signed parents p_1,-q_1 are opposite changes. Put U={delta z_i=x, delta z_j=-x, all other changes zero}. For every ray p other than r_1, the singleton form restricts to p.x in this cone. The tip singleton restricts to 0 or +/-r_1.x according as the two rows have the same or opposite sign at r_1. Hence using the distinct mediant correspondence, (1) gives

       Q|_U(x)=(p_1.x)^2+(q_1.x)^2+eta (r_1.x)^2
                  +sum_(omitted internal diagonals {p,q}) ((p+q).x)^2,     (2)

where eta=0 or 1. This is positive definite since p_1,q_1 are independent. If dim E<=2, it follows that dim E=2, restriction of E to U is an isomorphism onto U*, and Q has rank exactly two with a positive-definite induced form on V/E^ann. In particular Q(w)=0 implies w in E^ann.

## 3. Two-ear path and the balanced pair-sum plane

If no negative join is included, no internal diagonal is included, so S_2 is a sum of all singleton squares with rank at least 3. Otherwise pick a triangle with an included negative join. In a finite tree with at least two vertices every vertex lies on a path between two leaves: if it is a leaf choose another leaf, and otherwise follow two distinct incident branches to leaves. Root at the first of these ear tips r_1 and let r_2 be the other. The unique dual path through the chosen triangle has internal diagonals (p_t,q_t), t=1,...,N, in the root cone. The path is a nested chain of mediant insertions: at each interior step one endpoint is replaced by p_t+q_t, and the final ear is r_2=p_N+q_N. This is immediate from the rooted triangulation; off-path branches do not affect the chain.

Choose the second ear pair (u,v), disjoint from (i,j), ordered so u is positive and v negative on p_N, while u is negative and v positive on q_N. On EVERY path diagonal the same respective signs hold on p_t and q_t: the two zero lines lie in the final ear interval, which is strictly inside all the ancestor cones. At r_1=p_1-q_1 the second pair has u positive and v negative. At all non-first-ear rays i is positive and j negative. More generally on every ray except its own ear tip either pair has opposite signs, irrespective of how a ray is signed. Define the two-dimensional balanced pair-sum transfer plane

       W={delta z_i=delta z_j=x, delta z_u=delta z_v=-x, others zero}.

For each non-tip singleton form (other than the two selected tips), exactly one row in each pair is positive, so its restriction to W is zero. At each selected tip the OTHER pair has opposite signs. Its own pair may have the same signs at that tip (call this a straddling ear for the chosen pair), or opposite signs. If nonstraddling, its singleton vanishes on W; if straddling, it restricts to +/-r_s.x. Thus all internal-diagonal forms vanish on W (no ear tip is an internal-diagonal endpoint), and

       Q|_W(x)=epsilon_1 (r_1.x)^2+epsilon_2 (r_2.x)^2,                 (3)

with epsilon_s=1 for straddling and 0 otherwise.

The critical observation is that each of the two negative triangle join forms of ANY triangle on the selected dual path restricts to +/-p.x or +/-q.x on W for some internal-diagonal endpoint p or q of that triangle. In particular its restriction is nonzero and is not proportional to either selected ear ray.

Here is the complete sign calculation. For a non-first-ear path triangle use r=p+q where p,q are its incoming diagonal. Then i>0,j<0 in all three ray evaluations; the contribution of the first pair to each join on W is r.x. At p the second pair has (+,-), at q it has (-,+). For its signs at r the possible sum of maximizing coefficient vectors for its two rows, and the resulting join restrictions (as coefficient vectors on W), are:

       signs at r | B maxima J(p,r), J(q,r) | W coefficient J(p,r), J(q,r)
       (+,-)      | p, r+q                  | q, -q
       (-,+)      | p+r, q                  | -p, p
       (+,+)      | p+r, r+q                | -p, -q
       (-,-)      | p, q                    | q, p

For instance in the first case u takes p in J(p,r) because u(q)<0, v takes zero; in J(q,r) u takes r while v takes q because v(p)<0. The other cases follow from the same strictly signed inequalities. The first pair always takes r and 0. For the root ear apply exactly this table with signed parents p_1,-q_1 and tip r_1, interchanging the roles of the pairs and reversing the sign of W: the second pair is fixed (+,-), and the first pair crosses. The table therefore applies to both ear triangles and every interior path triangle. The resulting p,q are endpoints of internal diagonals, hence distinct sign classes from BOTH ear tips. The generic conditions ensure no ties. Orientation neutrality means these are exactly the actual negative joins, unordered; the coefficient calculation is valid even if only one of them is included by the cutoff.

## 4. Contradiction to dim E<=2 in all three cases

Assume dim E<=2, so the consequences of (2) hold.

If at most one ear straddles, choose x so that every tip singleton vanishes on W: if no ear straddles take any x not perpendicular to the chosen included path join; if exactly one straddles take a nonzero x perpendicular to its tip ray. In the latter case the included path join is nonzero on x by the nonparallelity just proved. Let w be the resulting vector in W. By (3), Q(w)=0, hence w annihilates E. But all positive terms of S_2 vanish on w (all singleton and diagonal forms), while at least one included negative join does not. Therefore

       S_2(w)=-sum_(included negative joins) lambda(w)^2<0,

contradicting w in E^ann. The other negative joins, even off the selected path, can only help this strict inequality.

If both ears straddle, their singleton forms f_1=w(r_1), f_2=w(r_2) restrict to independent forms on W, since r_1,r_2 are distinct primitive sign classes. Polarizing (1) in a W-direction w gives

       B_Q(w,z)=f_1(w) f_1(z)+f_2(w) f_2(z)

because every other term annihilates W. The linear forms B_Q(w,.) belong to E. Vary w in W to obtain separately f_1,f_2 in E, since their W restrictions are independent. They span E if dim E<=2. However straddling at r_1 means that both rows i,j have the same sign at r_1, so f_1 annihilates U. Thus restriction of E to U has dimension at most one, in contradiction to the positive-definite two-dimensional restriction (2).

This finishes the theorem for every k>=5, for arbitrary omitted terms and any dual tree. No continuity of cutoffs, no classification of support patterns, and no numerical test enters the proof. Only S_2,S_4 are used.

## 5. All-height five-point counting consequence

For k=5 set n=4,m=8. By the theorem every generic active rank-two cell with at least three minimum classes satisfies the hypothesis of A99's [quartic all-height counting theorem](projected-moment-rank-agent99.md), Sections 2 and 6. Every possible rational parabolic factor therefore contributes O_epsilon(K^C h^(m-2+epsilon)) integer zeros in an O(h) chart box for h>=K^C (absolute C sufficiently large, moment coefficient height K). There is no exceptional set of h. The low-rank exactly-double S_2=aL^2 residual of A37's [triple and zero-transverse completion](triple-and-zero-transverse-agent37.md) cannot arise with essential rank <=2.

For clarity, the large-U part of A99/A7's terminal-ray enumeration has reduced length U>=h^(1-delta), coefficient height K<=h^(7 delta) for large h, and at most O(h^(2delta)) potential terms. Choose a fixed delta>0 with 7C delta<=1/3 and delta<=1/87, decreasing it if needed to absorb absolute constants in K. Then every nonlinear factor costs O_epsilon(h^(2n-2+1/3+epsilon)) integer bases; the large-U per-cardinality exponent, including chart enumeration and relation-plane weights, is at most 2n-4+1/3+(2n+2t+2)delta with t=2. The small-U estimate is 2n-7/2-delta(n-7/2). At n=4 these are 13/3+14delta and 9/2-delta/2 respectively, and the first is <= the second by delta<=1/87. Linear factors retain the established arrangement bound. This is precisely A99's Section 6 counting consequence, now with no generic >=3-minimum population omitted.

The <=2-minimum and nongeneric strata have the previously established sharper estimates, by A7's [minimum fan count](five-minimal-corners-agent7.md) and A23's [rectangular algebraic levels](rectangular-algebraic-levels-agent23.md). Thus the rank-two count is O_epsilon(q^3 h^(9/2-delta/2+epsilon)) for q>=C h^2. Rank three has frequency O(q^2 h^8) when q>=C h^3 by A28's [arbitrary-rank hinge theorem](arbitrary-rank-hinges-agent28.md). The uniform listed-frequency lower bound is c q^4 in the range of interest, as established in the previous popularity arguments. Choose for example sigma'=min(delta/8,1/8), epsilon=delta/8. At q>=C' h^(9/2-sigma'), the rank-two contribution is O(q^4 h^(-delta/4)), and the rank-three contribution is O(q^4 h^(-1+2sigma')). Their sum is eventually strictly smaller than the least listed frequency. All rank-zero/one cardinalities are listed. Hence every listed size is more popular than every unlisted size, uniformly for all q above the threshold, proving the upper bound. The lower bound c h^4 is A90's [two-full-weight obstruction](two-full-weight-obstruction-agent90.md).

These counting steps invoke the existing author-level theorems, not a new proof of their analytic machinery. The explicit absolute exponent is not optimized because C in the bounded-height arithmetic is not optimized. The sharp exponent 4 and corresponding problem for all k>=6 remain open. The new general-k rank theorem may assist higher-degree factor arithmetic, but by itself does not control higher-degree parabolic factors.

## 6. Reproduction and limits

[ear_transfer34.py](../sims/ear_transfer34.py) uses the upstream support_span99.py sampler and area_moments34.py; exact integer/rational tests with seed 341212, 1000 generic >=3-minimum profiles for each k=5,6,7,8. It checks every distinct ear pair and every eligible choice of two rows per ear, including the actual W restrictions of all singleton/parallelogram forms, both triangle joins along the entire dual path (included or omitted), nonparallelity to either tip, positive definiteness on U, and straddling identities. Totals: 4,000 profiles, 137 branching dual trees, 11,397 ear-pair choices, 58,142 path-join checks; 2,007 zero-, 5,299 one-, and 4,091 two-straddling choices. Maximum fan length 11. All passed. These are diagnostics, not the proof.

[EarTransfer34.lean](../sims/EarTransfer34.lean) checks five named scalar declarations under Lean 4.36.0-rc2 with --error=hasSorry (sign table, straddle identity, perpendicular witness, rank-one determinant, independent square determinant); PASS with standard axioms only. The full analytic geometry and arithmetic bounds are not kernel formalized. Independent review requested, particularly rooting/ear signs for arbitrary fans and the actual cutoff versus virtual moment distinction.
