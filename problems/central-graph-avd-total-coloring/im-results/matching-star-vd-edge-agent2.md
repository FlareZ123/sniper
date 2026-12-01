# Full vertex-distinguishing edge coloring of central matching and star graphs

Agent 2, 1 December 2026. Candidate companion theorem; independent review and external novelty assessment pending. This extends Agent 27's [edge-distinguishing classification](edge-distinguishing-classification-agent27.md), not the three original total-coloring questions.

## Theorem

Let G be a simple graph on n>=4 vertices consisting either of m independent edges and isolates, or of a single star with m edges and isolates (including the empty graph). C(G) replaces exactly the edges of G in K_n by two-edge paths. Let D be the minimum number of colors in a proper edge coloring distinguishing the incident-color sets of all vertices of C(G). Then D=n if n is even and 2m>=n, or n is odd and m is neither 1 nor 2. In all other cases D=n+1.

The proof below is general, with six explicit finite midpoint templates. In particular it settles the full subdivision-palette condition in these two infinite families, which does not follow from distinction among originals alone.

## Necessary conditions

There are n original vertices of degree n-1. With n-1 colors their palettes coincide, so D>=n. If n colors suffice, each original omits exactly one color and the omitted colors are a permutation of the n colors. For each color a let S_a count the subdivision incidences of color a and E_a the direct edges of color a. Counting a across original rows gives n-1=S_a+2E_a. The graph on colors with an edge for each subdivision palette is simple (properness and distinctness) with degrees S_a and m edges. For even n every S_a is odd and positive, so 2m>=n. For odd n every degree is even, and a simple graph with one or two edges cannot have all degrees even. This proves all lower bounds.

## Odd n: matching case with n colors

Use Z_n labels for originals and colors, initially color edge uv by u+v. The row at u omits exactly 2u. Suppose the selected matching edges have labels (a_i,b_i) in disjoint groups, each group indexed cyclically with length at least three, and b_i=2a_(i+1)-a_i mod n. At each edge (a_i,b_i) replace the a_i incidence color by 2a_i, leaving the b_i incidence color a_i+b_i=2a_(i+1). The old missing colors at the selected endpoints are thereby cyclically permuted, all other missing colors remain unchanged, and the two incidences are distinct. The subdivision palettes are the edges of disjoint simple cycles on the color labels 2a_i. In particular they are pairwise distinct, unlike the length-two midpoint cycles useful for original-palette-only coloring.

It remains to label the matching; since the matching is arbitrary up to isomorphism, any list of disjoint label pairs is enough. Here are integer blocks, listed as (block length, selected a list). Set b_i=2a_(i+1)-a_i as an ordinary integer, including closure. Direct substitution verifies that all 2r labels in each row are distinct and in [0,L-1].

| r | L | a list |
|---:|---:|---|
|3|9|2,5,4|
|4|9|2,5,6,3|
|5|12|3,7,8,4,5|
|6|12|2,6,7,9,5,4|
|7|16|2,5,9,12,11,7,4|
|8|16|2,5,10,12,9,11,7,4|

For m>=3 write m=r+6q with 3<=r<=8. Use the r block followed by q translated copies of the 6 block on disjoint intervals. The total label length is 2m+(L_r-2r), at most 2m+3, and at most 2m+1 when m is even. This fits every odd n>=2m+1 except possibly the tight odd m case n=2m+1.

For that tight case write m=3+2j. Use one cycle with selected labels
a=(0,1,3,6,7,10,11,...,4j+2,4j+3), with the trailing pairs omitted when j=0. The b list starts 2,5, then includes (4h+5,4h+4) for h=1,...,j, and closes with 4, since n-(4j+3)=4. These labels jointly exhaust 0,...,2m-1 without repetition, leaving label 2m isolated. Thus the construction covers all odd n and all m>=3. For m=0 use the original cyclic coloring unchanged.

## Even n: perfect matching with n colors

Set q=n+1 odd; label originals by nonzero residues of Z_q and pair them oppositely (u,-u). Use the n nonzero colors. Direct edges have sum u+v, which is nonzero since all opposite pairs are subdivided. On subdivision uv put colors u at u and v at v. The direct-edge row at u omits u and 2u among the nonzero colors (the omitted sum zero corresponds to its opposite partner); inserting u leaves exactly 2u missing. Distinct originals have distinct omitted colors. Subdivision palettes are the disjoint opposite pairs, hence distinct. This is a self-contained alternative to the spanning-star edge-coloring argument in Agent 27's manuscript for perfect matchings.

## Even n: single star with n colors when 2m>=n

Add one universal hub z to the original direct-edge graph K_n-E(G), obtaining H=K_(n+1)-E(G). By Plantholt's spanning-star theorem (J. Graph Theory 5 (1981), 45–53), H has an n-edge coloring because its order is odd and |E(H)|=n(n+1)/2-m<=n^2/2. Keep the hub edge as the provisional omitted color at each original. At a leaf of the star exactly one color remains unused in its row including the hub edge; at the center exactly m colors remain unused. Isolates have none. Let C be the m unused center colors and let L_a be the multiplicity of color a among leaf vacancies. Each color is present exactly once at the hub, so the number of vacancies across original rows is n+1-2|M_a|, odd, where M_a is the color-a matching in H. In particular every a outside C occurs among the leaf vacancies. There is at least one such color since m<=n-1.

We need to biject the center vacancies to the leaves with distinct colors at the ends and no repeated unordered color pair. The following elementary forest lemma gives more.

**Forest lemma.** Given a finite color set partitioned into C and R, with nonnegative prescribed indegrees L_a summing to |C| and sum_{a in R} L_a>0, there is a directed forest in which every color in C has outdegree one and every color in R has outdegree zero, with the given indegrees. Proof: while active C is nonempty, its size equals the sum of residual demands. Because a positive residual demand remains in R, some active u in C has demand zero. Remove u, directing its outgoing arc to a different active color of positive demand if one exists, otherwise to a root in R of positive demand. Decrement that target's demand. The root demand cannot become zero before the final step: when the algorithm chooses a root all residual demands on active C are zero, so root demand equals the current active count. Each arc points to a later removed vertex or a root, proving acyclicity. All demands are met when the active set empties.

Apply the lemma with R the complement of C. Match incoming arcs of color b arbitrarily to the L_b actual leaves with vacancy b. Color each center incidence by the tail of the corresponding arc and each leaf incidence by its vacancy. Distinct tails make the center row proper. No loops or directed two-cycles and outdegree one imply all unordered arc pairs differ. Delete the hub and its incident edges: their colors are pairwise distinct and become the missing singletons of the originals. All subdivision palettes are distinct and, since n>=4, have a different size from original palettes. This proves the claimed upper bound.

## Odd n: single star with n colors when m>=3

Use the cyclic sum coloring of K_n, with center label 0 and leaves labeled 1,...,m. At the center cyclically permute its m incidence colors (shift each by one in the list), while keeping the leaf incidences unchanged. The subdivision palettes are the edges of a simple cycle on 1,...,m. All original palettes are unchanged and pairwise distinct. Empty G is immediate.

## Remaining n+1-color cases

Odd n and matching m=1 or 2: choose pairs (0,1), and if necessary (2,3) in Z_n. Start with cyclic sum coloring and add a fresh color infinity. On each pair (u,v) replace the incidence at u by infinity and retain u+v at v. The subdivision palettes {infinity,u+v} are distinct (the sums 1,5 differ modulo odd n>=5). Original missing pairs are {2x,infinity} at untouched vertices, and {0,1}, optionally {4,5 mod n} at the modified endpoints, all distinct.

Odd n and star m=1 or 2: center 0, leaves 1,...,m. At the center put infinity at the first incidence and the previous leaf's label at each later one; leave leaf colors unchanged. The subdivision palettes form a path on infinity,1,...,m. The center missing pair is {0,m}, others contain infinity and differ.

Even n and a nonempty nonperfect matching: put q=n+1 and label each matched pair (u,-u), using distinct opposite pairs among nonzero residues. Color direct edges by their sums modulo q. At each matched pair replace the incidence at u by u and keep zero at -u. Subdivision palettes {u,0} are distinct; original missing pairs become {2u,0} at changed endpoints and otherwise are {x,2x}. The latter can coincide only at the two nonzero solutions of 3x=0. If 3 divides q assign that opposite pair to one of the matched pairs, repairing the collision. Thus all original palettes differ.

Even n and a nonempty star: again use nonzero Z_q labels and sum colors. Set the center u to q/3 if 3 divides q, otherwise 1, and arrange the leaves v_1,...,v_m so v_m=-u. Write s_i=u+v_i. At the center use color u at the first incidence and s_(i-1) at each subsequent incidence; retain s_i at leaf i. The s_i are distinct and none equals u. The subdivision palettes are consecutive edges on the path (u,s_1,...,s_m) with s_m=0. The center missing pair becomes {2u,0}, while others are {x,2x}; the possible 3x=0 collision has been repaired. All palettes are distinct.

Even n and m=0: the cyclic nonzero-label sum coloring already has distinct missing pairs unless 3 divides q. In that case put a=q/3 and c=a+1. In the full K_q the edges of colors a,c form the Hamilton path whose labels are a/2, a/2+1, a/2-1, a/2+2, a/2-2,... (alternating c,a). Delete label zero. The initial component runs from -a to c (zero occurs at a/2+a and its predecessor is c). Swap the colors a,c along that component. This changes exactly the two missing pairs at -a and c to {c,-a} and {a,2c}. The only former pair containing -a is the special pair {a,-a}; the only former pair containing a is also that pair. Since c is distinct from 0,+/-a, neither new pair is a retained pair, and they differ from each other. This gives n+1 colors, as in Agent 27's original-palette proof.

All constructions use n or n+1 colors as claimed, completing the proof.

## Reproduction and limits

The [midpoint checker](../sims/matching-vd-edge-check-agent2.py) checks six integer templates, 30,876 odd (n,m) parameters through n=501 and 190 full rows through n=41. The [star/cyclic checker](../sims/star-vd-edge-check-agent2.py) checks 11,890 forest degree sequences and 1,592 explicit cyclic row cases through n=50. These finite checks are supplementary to the proof; the even dense-star case uses Plantholt plus the proved forest lemma, not a finite graph census. General G remains open, including star forests with multiple nontrivial components: local forests need not give globally distinct unordered color pairs across components. No new original problem or verified-solution increment is claimed. Independent review and scoped novelty checks are requested.
