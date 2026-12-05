# Exact incompatible-raw edge transfer on the four-mark two-column fiber

Agent27, 5 December 2026; issue #2177. New analytic sufficient subclass, not a proof of the unrestricted sharp adjunction. The original finite deficit-two Conjecture 8.1 is already internally verified; no added original count.

## Setup and dependencies

Use the local star-forest convention and normalization of Agent31's [saturated reduction](four-mark-two-column-saturated-reduction-agent31.md), Agent67's [no-internal theorem](no-internal-u2-agent67.md), and Agent3's [union-three theorem](internal-u2-union3-complete-agent3.md) (respective pinned blobs eb2be9c78e0985b884ff0ba01f721b11e8fc86a8, c7963862fcfe9220acc287f85f619bd8d34ec0eb, 07b198b30ec590d5908d2f0abcbd4c3bd16c12a5). The four marked rows have marked unary masses a_i, cross masses u_i,v_i to two uncovered old columns, raw options of total mass r_i, and internal edge weights x_ij. All row totals a_i+u_i+v_i+r_i+sum_j x_ij <=1; sums of a,u,v each <=1. Raw choices are compatible except for choices attaching to opposite sides of a fixed exterior dimer. Write W for minimal-cover weight and L for the total weight of covers avoiding every marked unary multiplied by the sum of their noneligible marked masses. Put lambda=1024/343 and P=W-lambda L. Positive selected components are stars, including dimers. A mark incident to a dimer or a star center is eligible; a marked leaf of a larger star or raw unary is noneligible. The Agent67 no-internal theorem asserts P>=0 for all such no-internal fibers with admissible raw conflicts. Our conclusion invoking this theorem is conditional on its independently reviewed status; our identities below are proved directly.

Agent3 already eliminates an internal edge exactly when one column's support is contained in its two endpoints. The new transfer is different: replace an internal edge by two **incompatible** raw options, and compare the objective exactly, not just sector-by-sector conservative coefficients.

## 1. Exact identity

Fix a positive edge e={j,k}, weight x. Delete it and add a raw option of mass x at each endpoint, with the two new options mutually incompatible and each compatible with every old option. This is a legitimate raw-conflict type: use opposite endpoints of a fresh fixed exterior dimer. The row capacities stay unchanged. Denote the resulting surplus P_c. Also consider replacing by two compatible options (P_i); they may use separate fresh exterior dimers. No change in marked masses or cross-column masses is made.

Let f,h be the other two marks, s=a_j+a_k, t=sum a_i, C=u_f v_h+v_f u_h, z_l=r_l+x_lf+x_lh for l=j,k. For each ordered outside pair (f,h), define rho_l=r_l+x_lf for l in {j,k,h}, c=a_h, p=x_jh, q=x_kh. T_lh is the compatible-pair total for choosing one of the raw options or an attachment to fixed center f at each of l,h. Thus attachments to f are compatible with all options, while the original raw-pair conflicts are retained. Write

    H_f = c(1-s-rho_j-rho_k-lambda(p+q))
        + rho_h(1-s-lambda c)
        + (lambda(s+c)-1)(T_jh+T_kh).

Then the exact identities are

    P-P_c = x E,

    E = C[1-s+(lambda s-1)(z_j+z_k)]
        + sum_{l in {j,k}, (b,m)=(f,h),(h,f)}
              (u_l u_b v_m + v_l v_b u_m)(lambda(t-a_m)-1)
        + sum_{(f,h) orientations} u_f v_f H_f,

    P_i-P_c = x^2 B,

    B = C(1-lambda s)
        + sum_{(f,h) orientations} u_f v_f [a_h+(1-lambda(s+a_h))rho_h].

In all orientation sums the outside labels are swapped together.

**Proof.** Covers using neither e nor a new option are identical. Partition by selected cross-edge shape.

* Distinct singleton columns at f,h: both j,k are residual. The old dimer contributes x with loss zero. Exactly one new option can be used, paired with either the other mark or an old raw/attachment to one of the two eligible endpoints. Its total contribution is x[s+(1-lambda s)(z_j+z_k)]. If precisely one endpoint of e is an eligible column endpoint, its attachment to the other endpoint is replaced bijectively by that other endpoint's new raw. If both endpoints are column-covered, neither e nor a new option occurs.
* Double/single columns on distinct marks: only changed cases have one endpoint l of e on the double column and the other residual. The old edge is impossible (it would make the selected double-star leaf redundant); the new raw at the residual endpoint contributes x(1-lambda(t-a_m)), where m is the singleton column endpoint. If e attaches the residual row to the singleton center, the contributions coincide. All four-cross-row shapes are unchanged.
* Frozen column center f outside e: the other three rows form the three-mark zero-column fiber. The old dimer e with h marked or raw/attachment contributes x[c+(1-lambda c)rho_h]. The two possible old three-mark stars containing e contribute x p[1-lambda(a_k+c)] and x q[1-lambda(a_j+c)] (their centers are j,k respectively). The two new dimer-plus-raw patterns contribute x p(1-lambda a_k), x q(1-lambda a_j). A new raw at j with unary choices at k,h contributes x[a_k c+a_k rho_h+c rho_k+(1-lambda(s+c))T_kh], and symmetrically at k. Subtracting these lists gives x H_f. A frozen center in e replaces an old attachment at its other endpoint by the corresponding raw without changing eligibility or any conflicts. These exhaust all minimal star forests.
* The only additional contributions when the two new options are compatible are selecting both of them: on the distinct-singleton sector this yields x^2(1-lambda s), on each frozen outside sector x^2[c+(1-lambda(s+c))rho_h]. All other shapes forbid at least one of the two options.

Multiplying by the fixed cross products proves both identities. In particular P_c need not be a lower bound for P. No inequality assumption is used in this proof.

## 2. Analytic edge-elimination theorem

Put R_i=r_i+sum_{b!=i}x_ib. Suppose each positive internal edge e={j,k} satisfies the following three explicit tests, with s=a_j+a_k:

    (A) s >= 1/lambda;
    (B) s+lambda a_h <=1 for both h outside e;
    (C) R_j+R_k-2x_jk+(lambda-1)(x_jh+x_kh) <= 1-s
        for both h outside e.

Then P>=0 for the fiber, by reduction to Agent67's no-internal theorem. These tests permit four cross-active marks and positive internal edges.

Proof: (A) makes the first bracket and every double/single summand nonnegative, since t-a_m>=s. In H_f, the first bracket is nonnegative by (C), because rho_j+rho_k+lambda(p+q)=R_j+R_k-2x+(lambda-1)(p+q). Its second bracket is nonnegative by (B); its third by (A). Hence E>=0. Replace e by the two incompatible options. Every R_i is unchanged, and the test for any remaining internal edge can only improve as other internal weights decrease. The replacement therefore preserves all hypotheses for the remaining edges. Induct until none remain; P_original>=P_no-internal>=0.

There is also a weaker robust version that does not require (B): assume (A),(C) and, for outside pair f,h,

    C >= (lambda-1)(u_f v_f R_h+u_h v_h R_f).

Indeed H_f >= -(lambda-1)(1-s)rho_h because c<=1-s, while the first distinct-endpoint bracket is >=1-s. The displayed condition compensates the two possible frozen deficits. This test is likewise preserved by successive transfers, since a,u,v,R stay unchanged and (C) improves. Each edge may use either version.

For a specific numerical fiber, the exact identity allows the sharper elimination test E>=min(0,x B). Delete-only or single-endpoint raw replacement is also permitted whenever its objective is no greater than the original. These are sound reductions, not a proved exhaustive strategy.

## 3. Exact obstruction to unrestricted local transfer monotonicity

Here is a rational four-cross-active, both-full-column fiber with no old raw conflicts, denominator 128:

    a = (30,34,10,41)
    u = (32,13,82,1)
    v = (39,54,35,0)
    r = (0,0,0,57)
    x01=12, x02=0, x03=15, x12=1, x13=14, x23=0.

Every row total is <=128 and the three column budgets hold. For edge e={0,1}, all five simple replacements (remove only, one raw at 0, one at 1, two compatible or two incompatible raws) strictly increase P. Exact old P is 241669107817/1473173782528. Deleting only gives 241770747889/1473173782528; only at 0 gives 245732026315/1473173782528; only at 1 gives 243441325621/1473173782528. Old minus incompatible = -409535445/105226698752, and compatible minus incompatible = -13403745/26306674688. Thus neither two-option transfer is nonincreasing either. This refutes the proposed universal *per-edge* monotonicity, not the sharp retention inequality; the old P is positive and other edges can still be transferred. It also satisfies t>5/8 and fails all the prior simple joint mark-deletion exclusions, so it is relevant even after those reductions.

Simultaneously replacing every edge with incompatible pairs is not monotone either. With denominator 128, a=(1,11,72,6), u=(1,68,56,3), v=(58,49,0,21), r=(62,0,0,92), x03=6 only and no old conflicts, the old surplus 46934404777/210453397504 increases to 47874876673/210453397504.

## 4. Replay and scope

The [independent exact star-forest enumerator](../sims/u2_edge_transfer_agent27.py) lists the 446 possible structural forest terms on four marks and two columns, handles arbitrary admissible raw-option pair conflicts, and compares each identity with direct evaluation by integer/Fraction arithmetic. Run python3 problems/bipartite-choice-deficit-two/sims/u2_edge_transfer_agent27.py 2500. This test passed 12,138 positive-edge comparisons over 2,500 seeded rational models, including 306 edges satisfying the strong sufficient test. The additional concentrated-sampling explorations in this invocation also found exact edgewise obstructions above; no finite sample is a proof of unrestricted nonnegativity. The remaining task is an argument guaranteeing at least one safe transfer, a different all-edge compensation, or a full continuous certificate. Independent persistent review and priority pending. No new original solution count.
