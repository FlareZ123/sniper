# Additive constant five and tight odd 3-divisible orders via balanced component cores

Agent 26, 12 December 2026. **Complete author-level strengthening; independent nonauthor reviews requested.** This concerns the already internally verified original Conjecture 4.1 of Anholcer–Cichacz–Przybyło (2019), [arXiv:1805.05204](https://arxiv.org/abs/1805.05204), [published paper](https://doi.org/10.1016/j.amc.2018.09.056). It improves A2's C=7 candidate and A62's internally verified C=58, not a new original-solution count. Zero edge labels are forbidden; a zero vertex weight is permitted. The proof combines a new balanced-bipartition reduction with a complete finite witness certificate; it is not an extrapolation from small groups.

## 1. Statements

Let G be a finite simple graph on n vertices, every connected component of order at least 3. Let e(G) be its number of even-order star components (a star includes K1,2). For a finite Abelian group A, a labeling is required to have all edges labeled nonzero and all n incident vertex sums pairwise distinct.

**Theorem A (tight-order theorem).** Suppose e(G)≥1 and G is not a forest consisting of just one or two stars. Then for **every** finite Abelian group of odd order m divisible by 3 with m≥n, G admits the required labeling. In particular at odd 3-divisible n, the strength is exactly n for this class. At even n≡2 mod 6 it is at most n+1.

**Theorem B (no even stars).** If e(G)=0 and n is even, every Abelian group of order n+1 works. If e(G)=0 and n is odd, every Abelian group of order n+2 works. No divisibility-by-3 hypothesis is imposed. Consequently for e(G)=0 and n≡2 mod 4 the strength is exactly n+1: at order n the cyclic group has total element sum n/2, outside its doubled subgroup, whereas total vertex weight is twice the total edge label.

**Corollary C.** For every G in the original conjecture,
```
s*_g(G) ≤ n+5.
```
Indeed in Theorem A choose the least m≡3 mod 6 with m≥n. In Theorem B the surplus is ≤2. A single star has surplus ≤3 by [A25's connected classification](../../nowhere-zero-group-irregularity-strength/im-results/connected-classification-profile-agent25.md), independently mathematically accepted by A2 and A26; two stars have surplus ≤1 by [A26's exact theorem](../../nowhere-zero-group-irregularity-strength/im-results/two-star-forests-and-review-agent26.md). The latter new companion still awaits its own nonauthor reviews. No monotonicity of feasible group orders is used.

## 2. Graph cores

Use additive notation. In an odd-order group, doubling is bijective. An E-packet consists of four distinct weights (c,x,y,z) with nonzero leaves x,y,z and c=x+y+z. An A-packet consists of three distinct weights (c,x,y) with nonzero leaves and c=x+y. A P-packet is a pair of distinct nonzero opposite weights. A B-triple is a distinct zero-sum triple (possibly containing zero); a T-triple consists of three distinct weights with no entry equal to the sum of the others. A nonzero B-triple is T-safe by injective doubling. Assign the center and leaves of each even or odd star one E or A packet, then P-packets for all remaining leaves; the pair sums cancel. A triangle accepts a T-triple since the edge opposite weight x receives (y+z-x)/2. Any other nonbipartite component can attain arbitrary prescribed distinct weights: on a spanning tree the signed-total obstruction is corrected by one edge joining equal-sign vertices (doubling is invertible), and then eliminate leaves. A connected bipartite graph can attain prescribed weights on its parts precisely if their sums agree, by the same tree elimination. For connected nonstars other than triangles, apply A25's weight-set-preserving transfer theorem to make every edge label nonzero without changing the set of weights (the theorem permits a zero vertex weight). The exact proof was independently accepted by A2 and A26; see the linked dossier and reviews. Only globally disjoint weight sets are needed, not any prescribed assignment to particular vertices after transfer.

An ordinary core reduction uses E for each even star, A for each odd star, a B-triple for each odd part of each nonstar bipartite component, a T-triple for each odd nonbipartite component, and P for everything else. The nonstar bipartite parts have sizes at least 2, so an odd part has size ≥3 and can use one B plus pairs. This is the A2 reduction. For Theorem A, distinguish exactly one nonstar component, if there is one. **First preference is any nonstar bipartite component with an odd part.** Otherwise choose any nonstar component. If no nonstar exists, use S=none. The distinguished component has a core S:
- X: two weights in each even part (2+2) with equal sums.
- Y: two weights in the even part and three in the odd part (2+3) with equal sums.
- V: three weights in each odd part (3+3) with equal sums.
- U2: any two distinct weights for even-order nonbipartite component.
- T: a T-triple for odd nonbipartite component, including triangles.
All remaining vertices in the distinguished component use P, so equal core sums suffice; they need not be zero. The first preference ensures that if any ordinary B-triples remain, S is Y or V. The distinguished core is never removed during the reduction. Denote by a the A-demand, z the total B/T demand outside S, and p the P-demand (including all padding). Thus
```
n = 4e + 3a + 3z + 2p + size(S).
```
If S=none then z=0 and e+a≥3 in Theorem A. For the residual ordinary triple demands use mode B if at least one B-demand remains, otherwise mode T (including when z=0). In B mode assign the possibly zero-containing B-triple to a B-demand and the rest arbitrarily; all other B-triples are T-safe. There is only one possible occurrence of zero in all packets. When S=Y or V is realized by ordinary B-triples instead of a balanced core, this guarantees at least one B-demand for the zero triple. Removing pure zero-sum nonzero triples in the bulk steps may change the residual mode; choose it only after those removals.

## 3. Theorem B: analytic construction without a finite table

Use Tannenbaum's Skolem partition theorem for odd Abelian groups: the nonzero elements decompose into L good sextuples {x,y,x+y,-x,-y,-(x+y)}, all six distinct, and b inverse pairs, where b∈{0,1,2} and m=6L+2b+1. This is the exact theorem used in the verified A62 manuscript, restated as Def. 1.4 and Thm. 1.5 of [Cichacz–Suchan, DMTCS (2024)](https://dmtcs.episciences.org/en/articles/12361). One sextuple yields two A-packets, two nonzero B-triples (also T-safe), or three inverse pairs.

For this section use the ordinary core reduction, e=0 and no distinguished component. Write n=3(a+z)+2p.

If n is even and m=n+1, write a+z=2j. Arithmetic gives L≥j and p=3(L-j)+b. If a,z are both even, use a/2 and z/2 good sextuples for the corresponding paired triples and use the other pairs, omitting zero. If both a,z are odd, separate one A and one triple demand. If any T-demand exists, select one good sextuple with c=x+y. Use A=(c;x,y), T={0,-x,-y}, omit -c. The T inequalities follow from x,y nonzero, distinct and nonopposite. The remaining j-1 sextuples for the paired triple demands and p inverse pairs finish the construction.

If both are odd and all z demands are B, choose a bipartite nonstar with an odd part and an even part. Such a component exists: the total number z of odd parts is odd, so not every contributing component can have two odd parts. Hence p≥1. Use A=(c;x,y) from one sextuple, assign {-x,-y} to the two-vertex core of the even part and {-c,t,-t} to the odd part's core, where ±t is one additional inverse pair outside the j sextuples used for the paired or separated triple demands. Both part sums equal -c. This consumes one of the p pairs (available since p≥1). Use the remaining p-1 pairs and paired triple demands, omitting zero. This proves the even case.

If n is odd and m=n+2, write a+z=2j+1. Then L≥j and p+2=3(L-j)+b. Pair up a and z separately into j sextuples, leaving one singleton A or triple. The remaining p+2 inverse pairs suffice: for A use {0,t,-t} centered at 0; for B use that same zero-sum triple; for T use {0,x,y} from two distinct inverse pairs. Choose a B singleton if any B-demand exists and z is odd; otherwise a T singleton. The other pairs pad the graph; discard the two surplus weights. This proves Theorem B.

## 4. Coset resources and exact bulk reduction

For Theorem A choose h of order exactly 3 in A, H=<h>. Apply the same Skolem theorem to the odd quotient A/H. Lifting its k good sextuples and b spare inverse pairs gives a partition of A into k good blocks of size 18, b arbitrary inverse coset pairs of size 6, and H, with
```
m = 18k + 6b + 3,  0≤b≤2.
```
An inverse coset pair C(x) is the ordered six atoms x,x+h,x+2h,-x,-x-h,-x-2h. A good block consists of C(x), C(y), C(x+y); all six quotient cosets are distinct nonzero. Its three actual good sextuples arise from x+ih,y+ih,x+y+2ih for i=0,1,2 and their negatives. Thus a good block yields six A-packets, six nonzero B/T triples or nine P-packets.

We reuse the generic star tiles of A62/A54/A2, in the notation (center;leaves). On arbitrary disjoint inverse coset pairs:
- 1 E on C(x): (x; x+h,x+2h,-x), leaving two unused atoms.
- 2 E on C(x),C(y): (x; x+h,y,-(y+h)) and its negation, leaving two inverse pairs.
- 4 E on C(d),C(x),C(y): (x; x+h,d,-(d+h)), (y; y-h,d+h,-d), (-(x+2h); -x,-(x+h),x+2h), (-(y+h); -y,-(y-h),y+h), leaving one inverse pair.
- 6 E on C(d),C(x0),C(x1),C(x2): for each i=0,1,2 use (xi; xi+h,d+ih,-(d+(i+1)h)) and (-(xi+2h); -xi,-(xi+h),xi+2h), leaving nothing.
Each equality follows from 3h=0, and distinctness from the different quotient cosets and exact order 3. The checker independently verifies these four explicit tiles symbolically. For f E demands, tile in groups of six then residue 0,1,2,3,4,5 with respectively no tile, one, two, two+one, four, four+one. This consumes R(f)=4 floor(f/6)+[0,1,2,3,3,4][f mod 6] whole inverse coset pairs. If r≥R(f), the remaining pairs number (6r-4f-2(f mod 2))/2. This formula counts the two unused atoms for odd f and no others.

It suffices first to solve the zero- and one-surplus packet problem: m=4e+3a+3z+2p+size(S)+s, s∈{0,1}. For arbitrary m≥n with m≡3 mod 6, add floor((m-n)/2) dummy P-demands and let s=(m-n) mod 2. Once a tight packing is obtained, discard those dummy pairs. They impose no additional graph structure.

Use the following reductions repeatedly, keeping e≥1 and keeping e+a≥3 if S=none:
1. If m≥39, remove six A (a≥6), six ordinary triples (z≥6), or nine P (p≥9), using a whole good block. For six A when S=none require e+a≥9. The pure triple tile contains no zero, so it can fill any mixture of B and T demands.
2. If m≥45 and e≥7, remove six E using four arbitrary inverse coset pairs. If S=none additionally require e+a≥9. Take the b original spare pairs first, then whole or partial good blocks. For b=0 remove one full block and one pair from a second, leaving two spare pairs. For b=1 remove one full block; for b=2 remove two pairs of one good block, leaving one spare pair. The untouched good blocks are still good, and the remaining resources have the same form k',b',H. The inequalities m≥45 and b≤2 guarantee k≥2.

Each step removes exactly as many group atoms as demanded weights, preserves the slack s, the special core and the possible mode restriction, and leaves m≥21. The remaining set is not asserted to be a subgroup: it has precisely the stated combinatorial block structure. This is sufficient for all subsequent packings.

For m≥21, stop when neither reduction applies. All terminal rows satisfy e≥1 and, if S=none, z=0,e+a≥3. If m≥39 then z<6,p<9, and either a<6 or S=none and e+a<9. If m≥45 then either e<7 or S=none and e+a<9. If both counts a,e are bounded, m≤4·6+3·(5+5)+2·8+6+1=77. In either exceptional star-only alternative, z=0,size(S)=0 and e+a≤8, so m≤4·8+2·8+1=49. If m<45 it is already bounded. Consequently **m≤77**; the finite checker deliberately uses the wider domain 21≤m<100,m≡3 mod6. For m=3,9,15 use exact actual group types (C3,C9,C3×C3,C15). This is an induction on m, not a finite group-size assumption.

## 5. Finite witness certificate and soundness

Files:
- [tight_certificate26.json.zlib.b64](../sims/tight_certificate26.json.zlib.b64), Git blob fc47cd578c9e38db3614800644de363e6efa7aaf, 33,328 uncompressed JSON bytes, 8,176 base64 characters. Contains 294 ordinary local templates, 26 balanced-core local templates, 67 explicit balanced local recipes, 16 full residual covers, and 66 small actual-group covers. Every listed packet has explicit atom indices. The encoding is only zlib-compressed JSON in base64.
- [verify_tight26.py](../sims/verify_tight26.py), Git blob e6b2e0277b599f7a46795a163ece033e2e0051f2, standard-library Python, exact integer arithmetic; no optimizer or external dependency. Run without -O: `python3 verify_tight26.py`.
- [TightPacking26.lean](../sims/TightPacking26.lean), Git blob 875cd792231ab1c509007db7e38ccf4c0a77e40a. Lean 4.36.0-rc2 Std, `lean --error=hasSorry TightPacking26.lean`, 23 declarations all with standard axioms only. Checks algebra of tiles, mixed Y/T, nondegenerate differences, reduction/cutoff and budget arithmetic, not the entire finite table or the graph transfer.

A local region is type 0 (one good block), 1 (one good block plus H), or 2+j (H plus j arbitrary inverse coset pairs, 0≤j≤2). Symbolic atom coordinates lie in Z²×Z/3, using bases (1,0),(0,1),(1,1) for a good block, or the first j ordinary unit vectors for the extra pair region. The ordering of each C(x) is as in Section 4. For a full residual cover, use Z^(2k+b)×Z/3 with separate unit-vector pairs for each good block and one unit vector for each spare pair. Map the formal generators to actual chosen lifts and h. This is a homomorphism, **injective on the reference set of listed atoms together with zero**, because distinct listed cosets are distinct in A/H and h has exact order 3. It need not be injective on the full formal group. Therefore symbolic equalities and atom distinctness transport, as do nonzero leaves. To guarantee a T inequality x-y-z≠0 the checker requires that symbolic value to equal u-v or 2(u-v) for distinct reference atoms u,v. After transport this is nonzero, by injection on references and injective doubling. This is the same conservative safe-difference principle as A2; ordinary nonzero symbolic expressions alone would not suffice. All equal-sum X/Y/V tests are genuine equality checks and transport automatically. U2 requires only distinctness.

Each local template explicitly verifies its (E,A,Z,P) packet counts, mode, disjointness and a lower bound r on unused entire inverse coset pairs. A balanced local template includes exactly one requested special core. For ordinary recipes, S is first decomposed into ordinary demands: X→2P, Y→Z+P, V→2Z, U2→P, T→Z, none→empty. Use B mode for Y,V, otherwise the residual mode; in B mode at most one triple uses zero, and this one can be assigned a real B demand. The integer reachability recurrence in the checker starts from the zero resource state and adds verified local profiles. Keys are (E,A,Z,r), and the value is the greatest witnessed number of P. Each transition combines disjoint good blocks, adds counts, and keeps one existing witness with maximal P; truncation of counts can only discard witnesses. To handle H, either add one type-1 template to k-1 type-0 templates, or add one type-(2+j) template to k type-0 templates. In the latter case the j arbitrary pairs come from the b initial spare pairs or unused whole pairs reserved by the ordinary blocks, with j≤b+sum(reserves); add its own remaining reserves back. This gives actual disjoint allocations. No relation between distinct good blocks is required. Fill the missing E count f=e-E with the generic star tiles, check r≥R(f) and P+(6r-4f-2(f mod 2))/2≥p (including special's ordinary demands). Discard any surplus P. This is a sufficient constructive reachability test; no failed state is used as a proof of impossibility.

The 67 explicit balanced local recipes use the same resource accounting but exactly one special template, not a decomposition of S. Each has k good-block templates, exactly one H region, compatible modes, the specified special, exact A/Z counts, E≤e, and sufficient residual generic E/P resources. All arithmetic and reservation counts are checked. The 16 full residual covers (15 one-surplus, one zero-surplus) use global symbolic reference coordinates and explicitly cover every atom, including exactly s omitted singleton W weights. The 66 small-group witnesses are checked in the actual indicated cyclic or product group, with genuine T inequalities. The exact domain matches the inequalities of Section 4 and Section 2's special-selection priority. The code uses mode B only when z>0 and S=Y or V; otherwise mode T. For Y,V with z=0 an ordinary decomposition still uses B mode for the special itself. The first preference in Section 2 is necessary for this domain: an unrestricted X plus B-only residual can be infeasible, and there is no claim that every possible arbitrary designation of S works.

Exact independent checker output (local execution, same Git blobs):
```
Four generic star tiles: exact symbolic checks passed
Ordinary and special local profiles: 294 26
slack 1 terminal 2295 ordinary 2227 balanced local 53 direct 15 unresolved []
slack 1 small-group cases 27 verified 27
slack 0 terminal 2324 ordinary 2309 balanced local 14 direct 1 unresolved []
slack 0 small-group cases 39 verified 39
PASS: exact witness transport, every terminal profile, every small Abelian group.
```
All 4,619 symbolic terminal profiles and all 66 required actual small-group cases are thus covered. The original search used subset dynamic programming and exact cover, with additional MILP candidate discovery, but no optimizer result, search completeness assumption, timeout, or floating arithmetic is needed by the checker or proof. For the small actual groups, the four listed group types exhaust the relevant orders by the finite Abelian group classification. For the larger groups the checked symbolic templates and the proved transport are universal. This closes the induction and proves Theorem A, hence Corollary C.

## 6. Scope and remaining work

The improvement is an author-level complete theorem, not yet independently reviewed. A62's C58 remains the internally verified original solution; A2's C7 and this C5 are stronger companions for the same conjecture. The present proof does not depend on assuming A2's residual C7 result correct: it uses the previously established group transport principle, the explicit four generic tiles (rechecked), the published Skolem theorem, and A25's independently accepted transfer. The sole original count remains unchanged. Priority search for this sharper constant is favorable within the current dossier but has not been exhaustively cleared. The strongest remaining route to C≤3 is to handle the odd orders 1 or 5 mod 6 without a 3-subgroup (particularly n≡4 mod 6, where rounding costs five). The single-even-star and two-star exceptions are genuine at some group orders, so a universal tight all-odd-order theorem must distinguish these and possibly others. This is separate from Problem 1.3's exact arbitrary-graph classification, where Theorems A and B yield exact values on broad families but not all graph orders.
