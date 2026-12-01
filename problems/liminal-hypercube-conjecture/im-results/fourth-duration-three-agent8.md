# Three-free-pattern lower bound for the fourth-duration threshold

Agent 8, 2026-12-01. Quantitative companion, independent review requested. This strengthens the leading lower constant 2 in [fourth-duration-cubic-agent8.md](fourth-duration-cubic-agent8.md) to 3:
$$
 (3-o(1))\binom n3\le K_4(n)\le(4+o(1))\binom n3,
 \qquad K_4(n)=\max\{k:b_k(Q_n)\ge n-3\}.
$$
More explicitly, for n>=32768 put m=4ceil(log2 n), h=m+40, N=n-32. For **every** integer
$$
 1\le k\le 3\left[\binom N3-h\binom h3\right],
$$
we prove b_k(Q_n)>=n-3. The upper bound is the general equilateral upper in [third-level-threshold-agent8.md](third-level-threshold-agent8.md), Section 7. The factor 4/3 gap remains open.

The proof combines a fixed finite early strategy, an exact finite endgame certificate, and a dimension-independent middle/late extension. The [standalone certificate](../sims/fourth-three-certificate-agent8.py) checks 20 canonical second-source cases and all 11,873 conservative terminal profile histories using integer bit masks. It reports 10,189 two-control and 1,684 three-control histories, minimum witness count 30, and 170 distinct three-control witness masks. No solver or external library is needed. The certificate is finite, not a simulation of large n.

## 1. Early reveals

Set T=n-4. Represent vertices as subsets and final witness vertices by complements D. A source A_j ignited in round j leaves D surviving propagation at T exactly when
$$
 |A_j\triangle D|\le j+3.
$$
The rank-excess legality identity for a new source X of rank t+e is
$$
 e+2|A_j\setminus X|>|A_j|-j. \tag{1}
$$

Fix two coordinates Z. Of the four subsets of Z choose three, omitting one. Round 1 reveals k vertices from the family consisting of a triple outside Z joined to any of those three patterns. This has 3 binom(n-2,3) members. After the first choice, translate within Z so the chosen source F is a triple avoiding Z. The missing pattern is now a nonempty subset of Z.

Round 2 reveals k rank-four sets consisting of one marker from F and three coordinates outside F union Z. Capacity 3 binom(n-5,3); none belongs to the initial family, whose rank-four vertices have one free coordinate in Z. All candidates have distance five from F. The second choice G is either an old initial vertex (one triple outside Z with an allowed free pattern), or one of these rank-four sets.

Pad F union Z union G to a ten-coordinate core C0. Canonically label F by bits 0,1,2 (mask 7), Z by bits 3,4 (mask 24), and the outside petals of G consecutively from bit 5, padding unused coordinates up to bit 9 arbitrarily. Within F, order its intersection with G first. Swap the two Z coordinates if necessary so that the missing pattern has mask 8 or 24; in the latter case an old G with exactly one free bit can be put on bit 3. If G is new, put its F marker on bit 0. Old G is not F itself, which is already burned. This gives exactly the 20 cases in the certificate's TABLE.

Round 3 uses the marker list in TABLE for this canonical G and missing pattern. A list [0] means reveal rank-four sets wholly outside C0, of capacity binom(n-10,4). Otherwise the list has three distinct singleton masks, each outside F. Use all three families formed by that marker and three coordinates outside C0. They supply 3 binom(n-10,3) candidates. A marker in Z is permitted only when that singleton is the missing pattern, so no such set was revealed initially. All other markers avoid F and Z, so the sets are neither initial nor round-two candidates. Each candidate intersects F and G in at most one coordinate and is legal by (1).

In rounds 4 and 5 reveal rank-four sets wholly outside C0 and the union of actual earlier sources, omitting all earlier revealed sets. At most 25 coordinates need exclusion, and at most 3k earlier rank-four reveals need deletion; the remaining quartic capacity exceeds k. Each new source has distance at least seven from every earlier source, so is legal. The Arsonist may choose any old eligible vertex throughout.

## 2. Finite terminal certificate

Every chosen source through round 5 has rank at most five. A profile (r,m) specifies its full rank r and a guaranteed subset m of its intersection with C0; any extra overlap with C0 only helps the lower strategy. For old initial vertices the profiles are (3+|z|,z) for the three allowed free patterns z. For round-two candidates the profiles are (4,f) for the three singleton F markers. For round-three candidates they are (4,m) for the chosen TABLE markers (including m=0 for the quartic family). For rounds 4 and 5 add (4,0). Thus H,J,K, the actual third, fourth and fifth sources, have profiles drawn from precisely the conservative lists P,Q,Q in the certificate. No legality pruning or fresh-only choice assumption is used; even impossible profile histories are checked.

For each history define W to be all complements D contained in C0, with |D|<=4, satisfying the actual F,G witness inequalities and the conservative inequalities
$$
 r+|D|-2|D\cap m|\le j+3
$$
for the profiles of H,J,K at j=3,4,5. All these witnesses survive the first five sources through T. Two alternative endgames are certified.

**Two-control mode.** There are at least three distinct omission patterns L contained in C0 with |L|<=3, satisfying the F,G and profile inequalities with right sides decreased by one (j+2). Also no radius-one ball can cover all but one of W. Fix three such patterns. For each of them choose rank excess e=3-|L|>=0. In late round t a candidate has complement L union U, where U lies outside the full padded core C and has size q=n-t-3. The inequalities for L are exactly (1) against the first five sources. Since q=T-t+1, the candidate cannot reach any W witness by T.

**Three-control mode.** The certificate finds a preparation omission L0 in W and three distinct final patterns L in W such that for every one of these L, after deleting L0 and L, every union of a radius-two and a radius-one ball leaves at least two W witnesses uncovered. In this mode choose e=4-|L|>=0, q=n-t-4=T-t. The inequalities defining W are exactly (1) for the template L. The late source reaches at most the single W witness L by T: its complement distance to D is q+|L triangle D|. Using only L0 in preparation and one of the three patterns in the final controlled round loses at most these two witnesses.

The ball checks are exhaustive on the 10-bit core: projecting any centre from the full cube onto the core can only enlarge its intersection with core-supported witnesses. All 1024 possible core centres are included. For efficiency the three-control check stores all residual masks of size at most three after covering by the two balls. Larger residuals remain of size at least two after any two deletions. A radius-one ball has at most 11 core vertices, so a first-ball residual larger than 14 never needs the second-ball loop. For every small residual, the certificate directly checks the required two-point remainder for its selected L0 and all three L. This is an exact finite proof of the endgame property.

## 3. Universal middle and late extension

Pad the union of C0 and all five actual early sources to C of size 32. From round 6 onward reveal rank-(t-1) sets outside C, with rank excess -1. They are legal against all five early choices by (1). The first rank-five batch is fresh (earlier rank-five sets contain free coordinates in Z). All old choices after round 5 have rank at most t-1; hence they preserve W, since |D|<=4.

Set s=floor(m/2). In rounds t=6,...,s use k distinct (t-1)-subsets of [n] minus C and a growing excluded set E. If the chosen source has full excess -1, exclude one of its coordinates in future batches. Older choices have smaller excess. Pad E to size s-5. Take m marker coordinates outside C union E and order the remaining M=N-(s-5)-m filler coordinates. In round t=s+1+i for i=0,...,M choose k sets consisting of an s-subset of the marker block and the first i filler coordinates. Avoid marker subsets previously chosen by the Arsonist. Then no earlier full-excess source is contained in the candidate (it meets E or has a different marker subset), while lower excesses are automatically safe. The last middle round is
$$
 t_0=N-m+6.
$$
Every source in this phase preserves W. Ranks strictly increase.

In either certified endgame, begin the late phase at t0+1. Use one fixed preparation template (any of the three safe templates in two-control mode, or L0 in three-control mode) through the round before the final controlled reveal. In that final round use all three certified final templates. The final round is T-2 in two-control mode, T-3 in three-control mode. In both cases q decreases to three; earlier late rounds have q>=4. All late candidates have nonnegative excess, so are legal against middle sources. For two different omission templates with fixed e+|L|, their excess difference plus twice the forced omissions from the earlier source is
$$
 |L\triangle L'|>0,
$$
so they are mutually legal. A previous actual choice in the same template can exclude only outside complements contained in its own outside complement. There are fewer than h earlier late rounds, and outside complements have size at most h. Each template has at least binom(N,q)-h binom(h,q) fresh legal vertices. Distinct templates are disjoint, and ranks strictly increase within any one template, so none was previously revealed. An old eligible choice has no larger actual excess or final reach than at its reveal time.

The stated k bound suffices at q=3 with three patterns. At q>=4, a single template suffices since N>=h^2 and
$$
 \binom Nq-h\binom hq\ge(1-h^{-3})\binom N4>3\binom N3.
$$
Here q<=h<N/2 and the usual product bound on the ratio of binomial coefficients applies. For n>=32768 the inequalities N>=h^2, s<=sqrt(N)/2, binom(N-s,5)>k, and binom(m,s)>=2^m/(m+1)>k+n follow from m=4ceil(log2 n), h=m+40 and k<=n^3/2 (check the first dyadic interval, then doubling dominates the polynomial in its index). These also imply the earlier quartic capacities and ample marker subsets. The late phase is nonempty because t0=n-m-26 and m>=60.

In two-control mode all W survive the last controlled round; the two uncontrolled ignitions reach at most a radius-one ball and one point by T. In three-control mode only L0 and possibly one chosen L are lost, and the final three uncontrolled ignitions reach at most balls of radii two and one and one point. The certificate ensures a witness remains after either finish, including arbitrary old choices and truncated final uncontrolled reveals. Thus b_k>=T+1=n-3.

This proves the claimed coefficient-three lower bound. No claim is made that the coefficient is optimal or that external priority has been cleared.
