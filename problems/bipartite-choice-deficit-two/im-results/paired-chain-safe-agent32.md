# Safe cross-matching adjunction and repaired alternating-square theorem

Agent32, 2026-12-03, directed issue #2177. This is a new unconditional proof of the graph theorem originally stated in [the correlated-rank note](correlated-pair-order-agent32.md). It does not use the [invalid cross-dimer repair](cross-dimer-repair-gap-agent32.md). It also supplies a more general local theorem, applicable beyond subcubic graphs. Independent persistent review and external priority remain pending; this is a companion partial result, not a resolution of the original unrestricted weighted conjecture.

## 1. Safe paired adjunction with a matching of cross edges

Use the normalized pair-supported star-cover model. Append two rows u,v of mass one, sharing overlap x, to an old family. The old neighbors of u and v are disjoint, and the old edges between these two marked neighbor sets form a matching (possibly empty). All old marked rows have total mass one. Write the mark masses on the two sides as a_i,b_j and their sums as A,B; necessarily A,B<=1-x. Complete the cross matching by pairing remaining marks arbitrarily, padding with zero marks as necessary. For each resulting pair (a_i,b_i) let d_i be the old edge mass between the marked rows, zero in a nonedge pair. Define

    P = product_i(1-a_i), Q = product_i(1-b_i),
    r_i = a_i b_i/(1-d_i+d_i^2),
    H* = 1-P-Q+product_i(1-a_i-b_i+r_i).

Let P_A,P_B denote the actual removable-set reciprocal charge bounds from [Agent5](weighted-pair-order-agent5.md) Section 1, using the conflict graph independently within each side: product of (1-mark) divided by the minimum product of (1-a_i a_j) over its conflict matchings. In particular P_A=P and P_B=Q if both sides have no co-leaf conflict. Set

    U=1-(x+A)P_A, V=1-(x+B)P_B.

Then

    W_new/W_old >= max{ U V + x(1-H*), x+(1-x) U V }.          (1)

The assertion is trivial if W_old=0. This theorem allows arbitrary numbers of marked rows, arbitrary within-side conflicts, and other old edges. For the present graph application we use only the no-conflict two-port specialization. The proof does not attempt to validate the old cross-C4 formula without correction.

**Partial-row factor.** Delete the mutual color of u,v, leaving two subnormalized rows of mass 1-x. Apply the single-row exact loss and removable-set charge successively. On the first side the loss multiplier is x+Z, with Z the sum of noneligible marks. The full-side upper bound (x+A)P_A follows from the monotonicity of (x+Z) times reciprocal charge when a mark is added, since x+A<=1; the elementary argument is given in Agent5 Section 1 and uses no paired repair. Appending u cannot create a new within-side co-leaf conflict on the B-side, because its old neighbors are disjoint from the B-marks. Thus the partial-family weight W_part >= UV W_old. Boundary cases with mark one follow by continuity.

**Exact mutual-color identity.** A minimal cover containing the mutual color consists of that color and an old minimal cover, with the old cover failing to hit at least one of the two exclusive palettes. Indeed no other selected color can use u or v as its private witness, since the mutual color already covers both; the other selected colors must have old private witnesses. Conversely the mutual color is essential if and only if at least one exclusive palette is missed. Thus W_new=W_part+x(W_old-H), where H is the total weight of old covers selecting at least one mark on both sides. Every such old cover also is a minimal cover of the partial family, so H<=W_part. These identities prove the second bound of (1); it remains to show H<=H* W_old.

**Joint marked-color bound.** Under the probability proportional to old cover weight, the probability of choosing a designated private portion of mass a at a full row is at most a. This follows from the [forbidden-residual insertion inequality](two-neighbor-and-dimer-agent9.md) W>=W_-row: the weight of the event is exactly a W_-row. For two full rows joined by an edge of mass d, choosing both designated private portions has probability at most ab/(1-d+d^2). To see this, delete the rows and forbid their incident colors, giving residual weight Z. The old covers selecting their shared edge as a dimer contribute d Z. The disjoint family avoiding that edge has both row masses 1-d, and two applications of forbidden-residual insertion (there is now no edge between the rows) give weight at least (1-d)^2 Z. The joint event has weight ab Z. This proves the claimed bound, including the nonedge case. For any feasible a,b,d, r=ab/(1-d+d^2) lies in [ab,min(a,b)] since a,b<=1-d and 1-d+d^2>=1-d.

Consider processing the paired groups one at a time, conditioning on whether each earlier designated portion is selected. An absent mark simply decreases its private mass; a selected mark makes its row a monomer, whose removal forbids all its other incident colors. This is an exact conditional weighted-cover model with row masses at most one. If neither side has been hit, all earlier marks are absent and both rows of every remaining group still have mass one. If A has been hit but B not, every remaining B-mark row still has mass one because the only cross edges lie inside paired groups; earlier selected A-marks cannot be adjacent to remaining B-marks. The analogous statement holds with A,B reversed. Edges within one side cause no difficulty: if they reduce some future row mass, that side has already been hit. The conditional one-mark bound therefore gives an upper bound 1-product(1-b_j) on hitting the remaining B-side, by multiplying conditional probabilities of absence, and similarly for A.

For the both-not-yet-hit case, induct backward on the groups. As an auxiliary distribution, let every remaining pair be independent of other pairs, with saturated marginals a_i,b_i and joint mass r_i; these are valid four-point distributions by the preceding inequalities and a_i+b_i-r_i<=1 (since r_i>=a_i b_i). Let f_A,f_B,f_AB be the probabilities of hitting A, B and both in the auxiliary future groups. They are the corresponding upper bounds for the actual future after conditioning, by induction. At the current pair, with actual marginals p_A<=a, p_B<=b and joint p_AB<=r, the conditional both-hit probability is at most

    f_AB + (f_B-f_AB) p_A + (f_A-f_AB) p_B
         + (1-f_A-f_B+f_AB) p_AB.

All three coefficients are nonnegative, because they are probabilities of future hit states in the auxiliary distribution. Substituting saturated marginals and joint therefore gives the auxiliary both-hit probability including this group, proving the induction. In that auxiliary distribution the probabilities of A-miss, B-miss and both-miss are P,Q,product(1-a_i-b_i+r_i). Inclusion-exclusion proves H<=H* W_old. This completes the proof of (1).

## 2. Five-variable specialization

Cap all shared masses at 1/2 by the exact monotone edge derivative in Agent9 (this cannot increase W or change its positive support). Suppose each new row has at most two old neighbors, with masses a,e and b,f respectively, and no within-side conflict. Write A=a+e, B=b+f, P=(1-a)(1-e), Q=(1-b)(1-f), U=1-(x+A)P, V=1-(x+B)Q. Cross edges, if present, are between a,b and/or e,f. Replace their r_i by the conservative 4 a_i b_i/3, since 1-d+d^2>=3/4. Put

    R0=(1-AP)(1-BQ)+x P Q(A+B-1+x),
    delta1=ab/3 if the a,b cross edge is present, otherwise 0,
    delta2=ef/3 if the e,f cross edge is present, otherwise 0,
    Delta=delta1(1-e)(1-f)+delta2(1-a)(1-b)+delta1 delta2.

An expansion of H* in (1) gives the safe local factor

    R=R0                         if no cross edge,
    R=max{R0-x Delta, x+(1-x)UV}   otherwise.                 (2)

The cross flag is retained only when both marked rows have been appended. Unlike the erroneous nominal construction, (2) explicitly controls the old both-hit contribution. It retains the old exact polynomial in the no-cross-edge case. The factor is positive over the whole half-cube, even for infeasible masses: U,V>=91/216 by AM-GM on x+A,1-a,1-e; the conservative auxiliary distribution is valid for a,e,b,f<=1/2, so the first branch is at least UV. Both branches are <=1 (R0<=1 by the elementary inequality in Agent5, and UV<=1). These analytic clips are used in the checker.

## 3. Exact rank-factor certificate

For a fixed matched pair, use ports 0,1 at its first endpoint and 2,3 at its second; their masses are a,e,b,f. For a mask S of old ports let R_S be (2) with the other masses zero. For each rank configuration, the geometric mean is product R_S^(w_S/L), with nonnegative integers w_S summing to L. The following table lists rigorously certified lower bounds:

| Rank configuration | Bound |
|---|---:|
| Singleton H-block, four independent target ranks | .638 |
| Singleton, one equal pair, same/cross side | .650 / .634 |
| Singleton, one complementary pair, same/cross side | .631 / .640 |
| Singleton, two equal pairs, same/cross side | .662 / .6305 |
| Singleton, equal plus complementary, same/cross side | .644 / .636 |
| Singleton, two complementary pairs, same/cross side | .623 / .642 |
| Path endpoint, own complementary double neighbor, equal external target pair | .632 |
| Path endpoint, own complementary double neighbor, complementary external target pair | .636 |
| Path endpoint, own complementary double neighbor, independent external targets | .635 |
| Even path closure endpoint | .640 |
| Odd path closure endpoint | .6287 |
| Interior, all four ports in one earlier/later group | .642 |
| Odd cycle special block, two independent double groups | .625 |
| Problematic short-path endpoint, 3/8 complementary and 5/8 independent own double-neighbor rank | .6322 |

A singleton here means one matched-pair block with no doubled adjacency, not an original vertex. "Equal" target pair means the two targets share an independent uniform rank; "complementary" means their ranks T,1-T with T uniform. "Same/cross side" indicates whether the paired targets lie on one side of the current pair or opposite sides; with two paired groups they are either both same-side or both cross-side. Missing ports can be padded with zero masses and independent dummy ranks. The two sides and ports on each side may be permuted as necessary.

To reproduce the exact probabilities, condition on the current rank t. A single uniform target rank is earlier with probability t. Equal target pairs are simultaneously earlier with probability t. For a complementary pair, at t<=1/2 the probabilities for neither, each specified one, both are 1-2t,t,0; at t>=1/2 they are 0,1-t,2t-1. An own complementary rank is earlier exactly for t>1/2; an own equal rank at a closure edge is earlier by fair tie-break with probability 1/2 independent of t. Multiply conditional probabilities across independent rank variables, then integrate the two polynomials over the half-intervals. For the mixed endpoint, combine the ordinary independent counterpart and complementary counterpart probabilities with weights 5/8 and 3/8. The companion [exact rational generator](../sims/paired_chain_cases32.py) produces the entire mask table and checks the global product inequalities below.

The [C++ exact interval verifier](../sims/paired_chain_safe_agent32.cpp) checks every stated factor over [0,1/2]^5. It encloses every polynomial operation and derivative with outward-rounded dyadic intervals at scale 2^44 and checked 64-bit endpoints/128-bit intermediate products. A max of two functions uses the dominating branch if certified, otherwise the hull of both derivative intervals; the mean log factor is locally Lipschitz, absolutely continuous along coordinate lines or segments, so this is a valid derivative enclosure even across max ties. The verifier directly compares the product of interval lower endpoints, with integer powers, to the rational threshold raised to L by arbitrary-precision integer arithmetic. Otherwise a sign-definite partial derivative of the mean log factor permits reduction to a minimizing face. A midpoint lower bound multiplied by (1-error) is valid for the geometric mean, with error the sum of mean log derivative-radius bounds, using exp(-error)>=1-error; the comparison again clears the full integer power L. If neither method suffices, both closed halves of the widest coordinate are checked. Floating-point logs are used solely to skip an expensive exact comparison, never to accept a box. Every overflow or unresolved box throws. Reproduce with g++ -O3 -std=c++17 paired_chain_safe_agent32.cpp -o check && ./check; optional argument selects one case.

Actual [stdout](paired-chain-safe-agent32.out): all 19 cases PASS, 5,184,980 exact nodes, zero unresolved boxes. The probability generator and rational accounting also pass. No numerical optimization is assumed.

## 4. Global theorem for alternating-square perfect matchings

**Theorem.** For every normalized full pair-supported family with a simple subcubic positive support graph G possessing a perfect matching M such that (i) no triangle contains a matched edge and (ii) every four-cycle alternates relative to M, one has W>=p^nu(G), p=1-exp(-1). Arbitrarily long and overlapping alternating-square chains and rings are allowed. Triangles not containing an M-edge are allowed. This restores the full original graph claim of the correlated-rank note, now by an independent valid local bound.

Contract each matched edge to a block. Between two blocks there are at most two cross edges, one incident to each endpoint of each block: edges sharing an endpoint would make a triangle containing a matching edge. A double adjacency is exactly an alternating four-cycle. Let H be the graph of double adjacencies, of maximum degree two (a block has at most four ports). Its components are singletons, paths and cycles. Each interior block of a nontrivial H-path has all four ports occupied; a cycle is isolated in the whole quotient. The only possible single adjacency within a nontrivial path is a closure edge between its endpoints, necessarily unique. At a pair insertion, its old marks on opposite sides are disjoint, since otherwise there is a triangle containing its matched edge. A co-leaf conflict within a side would create a four-cycle not containing its matched edge, impossible. Every old edge between opposite-side marks belongs to M, because the resulting four-cycle must alternate. Thus such cross edges form a matching and are precisely the already-old double neighbors. Formula (2) is applicable at every actual insertion.

For each H-component choose independent randomness, as follows.

* Singleton: a private uniform rank.
* Nontrivial path and even cycle: give alternating parity classes ranks T,1-T for a new independent uniform T. Break same-rank ties arbitrarily except an odd path closure edge, for which use a fair tie-break independent of T. Thus any double neighbor is earlier exactly when the block's own rank exceeds 1/2. (For an even closure, the other endpoint is in the opposite class.) Interiors see both double neighbors in one class.
* Exceptional **problematic short path**: an H-path of two blocks is problematic if some H-singleton has two single ports on the same side targeting its two endpoints. For such a path only, independently choose complementary ranks with probability 3/8, ordinary independent uniform ranks for its two blocks with probability 5/8. Each block of this path has an external port to that singleton. Its other external port cannot also target that singleton (a double adjacency would result), so its two external target ranks are independent uniforms from distinct other components; pad missing ports by dummy zeros. The mixed endpoint certificate applies to both blocks.
* Isolated odd H-cycle of length k>=7: alternate two independent uniform ranks A,B along k-1 consecutive blocks, and give the last block rank C independent of A,B. Exactly three blocks see two independent double groups; the others see a single earlier/later four-port group. For odd cycles k=3 or 5 use the prior [deficit<=5 theorem](pair-core-eleven-agent19.md) on the isolated 2k-vertex component.

All other single ports target singletons or path endpoints. At most two distinct target blocks of one other component can be hit, namely its endpoints. Their ranks are equal (odd path), complementary (ordinary even path), or the independent mixture just specified (problematic two-block path). Distinct target components use independent randomness. If a pair has only one port to a component, its rank is marginally uniform. A same-component closure port can occur only at an endpoint, and the table's even/odd closure cases apply. This accounts for every possible port pattern. A closure port on the same rank as the current block uses the independent fair tie-break; other equal-rank blocks are not adjacent, so arbitrary tie ordering elsewhere is harmless.

## 5. Product accounting including short-path triangles

Set P0=.632121>p, c=.992, e=.998, d=.642, o=.6287, k0=.625. Charge each local expected log factor at base P0, with only the following deficits, expressed as multiplicative charges to the indicated target H-component:

* For a singleton seeing one same-side complementary group (case Csame), or two such groups (CCsame), use P0 c or P0 c^2. The charge c per such group goes to its target ordinary even path, which must have length >=4 by the definition of a problematic short path. (A nonproblematic length-two path cannot have this attachment.)
* For a singleton with two cross-side equal target pairs (EEcross), use P0 e^2, charged one e to each target odd path.
* An ordinary path endpoint seeing an equal external pair (endpoint-E) uses P0 e, charged to its target odd path.
* An odd closure endpoint uses o, charged to its own path.
* An isolated odd cycle uses k0 at its three special blocks and d at its remaining blocks.

All unlisted pure cases are at least P0; every interior has at least d. Mixed target groups are accounted for by conditioning on each problematic path's independently chosen rank type and averaging logarithms. A singleton with one mixed target pair and no other paired group has at least .638^(5/8) .631^(3/8)>P0 in the worst same-side case; cross-side is stronger. Two mixed same-side groups have at least

    .638^(25/64) .631^(30/64) .623^(9/64)>P0.

Two mixed cross-side groups are stronger. A mixed plus equal group has factors at least min(.650,.644) on the same-side partition and min(.634,.636) on the cross-side partition, both >P0. A mixed plus ordinary complementary group on the same-side partition has at least .631^(5/8) .623^(3/8)>P0 c, charged only to the ordinary complementary group (long even path); on the cross-side partition both factors exceed P0. Ordinary path endpoints with mixed external group use the mixture of endpoint-S and endpoint-C, each >P0. The problematic short-path endpoints themselves have .6322>P0. No charge is imposed on a problematic short path. This is what permits triangles containing no matched edge without a structural exclusion.

Each charge to a target path uses two of that path's external ports, namely distinct endpoints; no port can be used in two such groups. A path has at most four external ports, or two if it has a closure. Thus a long even path pays at most two c charges and has at least two interior blocks; an open odd path pays at most two e charges and has at least one interior; an odd path with closure pays at most one e and its two closure endpoint deficits, with at least one interior. The following exact rational comparisons suffice (also checked by the generator):

    (d/P0)^2 c^2 >= 1,
    (d/P0) e^2 >= 1,
    (d/P0) (o/P0)^2 e >= 1,
    (d/P0)^4 (k0/P0)^3 >= 1.

The last covers every isolated odd cycle of length >=7; larger lengths add interior factors >P0. Even cycles, nonproblematic short paths and all other blocks have no uncovered deficits. The local inequalities .631>=P0 c, .623>=P0 c^2, .6305>=P0 e^2, .632>=P0 e, and the mixed-case comparisons are likewise exact rational power tests. P0>1-exp(-1) follows from the Taylor upper bound on e checked by the generator.

For every deterministic block order the product of the applicable local ratios lower-bounds W, starting with the empty family of weight one. Take expected logs of these products over the stated joint rank distribution. Linearity of expectation requires no independence between distinct blocks' local factors. The product accounting proves that their sum is at least |M| log P0, except the isolated small odd cycles already proved at p. Therefore some deterministic order attains the claimed bound W>=p^|M|. This is an all-order theorem with no graph census and no perfect-matching-edge restriction on the number of overlapping squares.

## Scope

The invalid counting step remains invalid; it is not repaired by declaring its outputs disjoint. Equation (1) is a new replacement, with explicit correction for cross edges. The local theorem is analytic, the global matching theorem computer-assisted with exact five-dimensional certificates. The independent [safe disjoint-square ordering theorem](disjoint-square-safe-agent32.md) still gives a distinct result for graphs with no perfect matching assumption, including large odd orders. General nonalternating C4s, triangles containing a matching edge in the same graph as squares, and unrestricted odd factor-critical cores remain open. No original verified-problem count increment.