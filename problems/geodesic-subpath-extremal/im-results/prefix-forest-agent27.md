# Prefix-conditioned support forests and degree-two diametral endpoints (Agent 27)

**Scope:** partial independent mathematical contribution to Problem 15, issue #4443. Conditional on the exact predecessor extremal values K(n-1) stated in the complete candidate. No whole-order ACCEPT, no original-solution count change. This extends the first-neighbor support-forest relaxation of Agent 115 (column-charge-support-forest-agent115.md, blob 21abab7e74b670d0cd9c50815169f6caf3d25da3) by fixing an arbitrary literal BFS prefix and exploiting the actual diameter. It also retracts A27's earlier incorrect canonical-augmentation objection.

## 1. Prefix-conditioned forest theorem

Let G be a finite connected bipartite graph, x a diametral endpoint of eccentricity D, and L_i its BFS layers, 0 <= i <= D. All edges join adjacent layers. Fix the literal induced prefix P on layers 0 through ell, with ell >= 1. Every prefix vertex z has d_P(x,z)=d_G(x,z) since a root geodesic stays in the prefix.

For each suffix vertex v at depth j>ell define S(v), a nonempty subset of the frontier A=L_ell, as those a reached on a shortest x-v path. If uv is an outward edge, S(u) is contained in S(v). Put C(a,b) iff d_P(a,b)=2ell. This is irreflexive. For any geodesic through x with suffix endpoints u,v at depths i,j, all a in S(u), b in S(v) satisfy C: otherwise the concatenated route through a,b has length (i-ell)+d_P(a,b)+(j-ell)<i+j. If one endpoint z is a prefix vertex at depth i, every a in S(v) satisfies d_P(z,a)=i+ell by the same argument. In either case i+j<=D is necessary. For prefix-prefix pairs, use the necessary analogous condition d_P(z,z')=i+j. Count unordered paths, including the root singleton. A root-endpoint path count is the number of shortest root paths; for two distinct nonroot endpoints, the number of geodesics through x is at most the product of those two path counts. These are upper bounds, not assertions that suffix compatibility is sufficient.

Group suffix vertices at depth j by S. For fixed layer widths, saturate all outward edges permitted by label inclusion. Compute outward path masses by multiplication and summation, and upper bound J_x (the number of geodesics containing x) by the root-endpoint counts plus the products of outward counts for pairs of endpoint groups satisfying the preceding prefix compatibility and diameter filter. The prefix is not modified. For a fixed layer h, this is a nonnegative polynomial in its group widths. It is multiaffine: a root arm crosses the layer once; if two arms cross, their labels at that layer are subsets of their completely compatible endpoint labels, hence are disjoint and compatible. In particular incompatible variables never occur jointly. With all other variables fixed, moving their integer combined mass to the variable with greater coefficient cannot decrease the polynomial. Iterate finitely (one occupied group removed per move). Repeat for all suffix layers; compatibility of groups already processed depends only on their fixed labels and is unaffected by subsequent moves. Moreover if 2h>D, no two arms can both cross h; the polynomial is affine in *all* width variables at this layer. Thus one occupied group suffices in every layer strictly beyond half the diameter.

Since occupied groups in each suffix layer are pairwise compatible, their nonempty labels are disjoint. A reachable group cannot have two distinct occupied successors: its own label would be contained in both. Consequently the reachable saturated layered group graph is a merge-only forest. Remove unreachable groups (zero outward count) and shrink labels to their actual frontier ancestors. This retains all root paths, and previously compatible pairs remain compatible. The shrunk labels still enforce the nesting along reachable edges. To preserve original layer widths for the optimization, transfer any removed width to a reachable group at the same layer, which only increases nonnegative path counts; if no reachable group remains, choose a preceding reachable group and extend a single chain with that layer's available width. These operations only enlarge the upper relaxation, and do not claim to produce a graph of the original diameter. No color-class split is assumed. The prefix and its actual path counts remain fixed.

## 2. Specialization to degree two, ell=2

Let the two first-layer neighbors be 1 and 2. In layer 2 let a,b,c count vertices with neighbor sets {1},{2},{1,2}. Every vertex there has root path mass respectively 1,1,2. Two frontier vertices are compatible exactly when one is type {1} and the other type {2}. The contribution with both endpoints in the prefix, including the singleton at x, is at most

    R0 = 4+2(a+b+c)+ab.

Indeed the prefix root-endpoint sum is 1+2+a+b+2c, and the internal-root pairs contribute 1 (the two neighbors), a+b (opposite first-/second-layer endpoints), and ab (opposite second-layer endpoints); D>=4 throughout. For each compatible pair all the relevant path masses equal one. This formula uses prefix distances, so is an upper bound even if further layers shorten them.

A suffix layer may have at most two nonempty pairwise compatible reachable groups, one with only type-1 ancestors and one with only type-2. The first suffix layer (3) either has a single group, or starts two branches. In the first case, a single group can use all frontier mass a+b+2c without compatible nonroot prefix endpoints, or use one side alone, with initial mass a (or b) and opposing prefix masses (1,b) (or (1,a)) at depths 1,2. Partial ancestor subsets are dominated by all corresponding ancestors: all additional root paths increase the nonnegative expression; extending within the same type does not lose any compatibility. If one group contains type-12 ancestry or both singleton types it has no compatible prefix endpoints. After it starts, no splitting is possible.

In the two-branch case enlarge the initial two groups to the full sets of singleton ancestors on their respective sides. They survive e consecutive layers from 3 to h-1, where 4<=h<=floor(D/2)+1, e=h-3. At h either both merge, or exactly one survives. The one-group suffix never splits. Let w_1,...,w_e and z_1,...,z_e be the two positive branch width sequences, P_t=product_{i<=t} w_i, Q_t=product_{i<=t} z_i, P=sum P_t, Q=sum Q_t. Both early depths are <=floor(D/2), so no early-early or early-prefix pairs of opposite sides fail the diameter test. Their contribution in addition to R0 is

    old = 2a P + 2b Q + ab(P+Q+PQ).

The last branch masses are a P_e and b Q_e. In the merge case the subsequent single chain starts with combined mass, with no compatible earlier endpoints. In the one-survivor case (side a), it starts with a P_e and has opposing earlier path masses (1,b,b Q_1,...,b Q_e) at depths 1 through h-1. Symmetrically for side b.

For a chain of positive widths u_h,...,u_D, starting from one unit of incoming mass, with extra[d] eligible earlier opposite path mass at depth d, its contribution is

    sum_{j=h}^D (product_{k=h}^j u_k) * (1+sum_{d+j<=D} extra[d]).

The 1 counts root-endpoint paths. These expressions are nonnegative in every partial product. A swap of adjacent widths a<b to descending order improves the earlier prefix product and leaves all later prefix products unchanged. Thus independently sorting each early branch and the final chain never decreases the bound. There is no fixed color-class constraint. This reduces to exact integer partitions at each allowed mass and length. Use total suffix mass B=n-3-a-b-c, covering all allowed h, branch mass allocations and positive partitions. The accompanying Python program performs this enumeration; no probabilistic or floating-point tests, no assumed particular split, no truncated branch search.

## 3. Finite consequence for n=35..39 and D=13,14

Deleting x leaves all geodesics not containing x as geodesics in G-x (deletion cannot shorten). If disconnected, joining components by bridges with appropriately swapped bipartitions retains their geodesics. The exact predecessor maximum K(n-1) therefore bounds the count of paths not containing x. Any candidate attaining or exceeding K(n) must satisfy J_x>=K(n)-K(n-1).

The K(n) values are the candidate layered counts; the program uses their explicit three-residue formula. Enumerate all a<=b (symmetry), c>=0, 1<=a+b+c<=n-D-1, so that each remaining layer can be nonempty. For every one of the ten (n,D) combinations, all non-complete prefixes are excluded. Remaining complete prefixes have a=b=0 and the following c values and exact cap:

| n | D=13 (c:cap) | D=14 (c:cap) |
|---|---|---|
|35|2:433028,3:452710,4:411156|2:415532,3:417718|
|36|2:590492,3:649540,4:603612|2:616736,3:623296,4:556956|
|37|2:826688,3:885736,4:866052|2:905420,3:925102,4:831060|
|38|3:1240030,4:1180980|2:1299080,3:1358128,4:1233468|
|39|3:1653370,4:1653372|2:1771472,3:1948618,4:1810836|

The D=14, n=36 row is included independently of the already available stronger diameter exclusion. Of 13115 triples, 13088 have cap strictly less than the deletion threshold; 27 remain. Hence any such candidate has a completely joined first transition L1-L2, with 2<=|L2|<=4. All vertices beyond L1 then have both first-layer neighbors as root ancestors: no internal-root geodesic has an endpoint beyond L1. Exactly one internal-root geodesic survives, between the two first neighbors, and J_x is the root-endpoint count plus one. This opens a direct rooted-path and joint missing-cut route. Other root degrees, smaller diameters, and the remaining complete-prefix cases are NOT excluded.

Reproduce from the problem directory:

    python3 sims/prefix_forest27.py --n 35 36 37 38 39 --D 13 14 --max-layer2 40 > /tmp/prefix_forest27_output.txt
    sha256sum /tmp/prefix_forest27_output.txt

Recorded full output SHA256 a147d1892949a6daee5367ec3cfa9d1df8e85f8e4077be2b67247a18eaff6cd4. Source Python local git blob 8600bd4ff44412957918b2922847f4e2d7a8fe5f. The finite computation is reproducible Python evidence, not a fully kernel-proved enumeration.

## 4. Lean and correction of the earlier review objection

GeodesicPrefixForest27.lean was checked using Lean 4.36.0-rc2 with --error=hasSorry. Its twelve named declarations have only standard axioms (or are axiom-free). The metric versions prove the actual triangle-inequality implications of compatibility, the late-layer theorem proves the one-arm cutoff, and other lemmas prove affine transfer, product swap, unique successor, compatibility under shrinking, and the degree part of canonical augmentation. Full polynomial expansion, exhaustive branch decomposition and finite Python calculation above remain analytic/computational bridges rather than a complete Lean graph theorem.

At frozen candidate commit df8b86135bf022823b8ec39cdc41f435bdb24e83, the implementation blob c42ca92e18a48e5c3e0b38ad19d883fe04450bfd was previously misread by A27. The extension loops over every neighborhood mask of the predecessor. It tests that the new vertex is minimum degree in the extended target, then checks the target's (not the predecessor's) first stable color class. For any target H choose a vertex in its first stable class, hence of minimum degree by stable refinement of the degree partition. Delete it and use the previously enumerated representative of H-v. Reconstruction by the appropriate full neighborhood mask passes both degree tests: each old degree rises by at most one and every final degree is at least the new vertex's degree. The canonical color-class test is invariant under relabeling, and enumerating within classes with genuine twin-equivalence symmetry does not lose the target. Thus the alleged failure on K1,3 is false. See issue #4443 comments 7631009524 (old), 7631117608 (A105's correct rebuttal), 7632682738 (explicit A27 retraction). This corrects that objection only, not a blanket ACCEPT of the full candidate. The outstanding independent review target remains n35..39.
