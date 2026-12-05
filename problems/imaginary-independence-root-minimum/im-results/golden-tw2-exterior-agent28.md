# Exact partial-2-tree exterior obstruction for the golden-ratio root

**Candidate theorem (Agent28, 2026-12-05).** If a graph G of order at most 26 has independence polynomial divisible by f=x^4+3x^2+1, then for **every** maximum clique K of H=complement(G), the induced exterior E=H-K has treewidth at least 3. Equivalently no partial 2-tree exterior is possible at these orders, even if its attachments to K are arbitrary. This extends the prior K4-free exterior exclusion through order 25 by one order on the partial-2-tree subclass: partial 2-trees need not be chordal and may contain induced cycles. It also treats arbitrarily shaped connected exteriors, not only small exterior components. No new unrestricted order bound follows.

## Exact support dynamic program

Let r=|K|, m=|E|, R=Z[x]/(f), y=1+x. Identify each residue with its four integer coefficients. Let w be any integer linear functional on these coefficients. A graph of treewidth <=2 admits a chordal completion E+ with clique number <=3. Reverse a perfect elimination ordering of E+; each newly inserted exterior vertex v is adjacent in E+ to an earlier clique S_v of size b<=2. For b>0 define its parent p as the latest vertex in S_v. Every other member u of S_v precedes p and is adjacent to p, hence lies in S_p. Thus parent edges form a rooted forest, and the earlier separator of a child of v is {v} or {v,u} for some u in S_v. Conversely any such recursively attached forest defines a chordal completion of width at most 2. Incomparable descendant subtrees have no completion edges between them: each earlier-neighbor relation follows an ancestor chain, by induction on insertion order. The actual E is obtained by independently keeping or omitting edges of this completion, with an already present separator edge status held fixed.

For a separator S of size b, encode the core adjacency by counts c_j of core vertices with exact membership mask j in {0,1}^b, nonnegative and summing to r, and (if b=2) the actual adjacency status of the separator pair. A bag extension a consists of the 2^(b+1) atom counts for S union {v}, whose marginal on S is c, plus a choice of actual adjacency mask from v to S. Every such split of atom counts is realizable by choosing, within each actual separator atom, precisely the indicated number of vertices to be adjacent to v. For every nonempty actual clique T in the bag set d_T to the number of core vertices adjacent to all of T, i.e. the sum of the atom counts whose masks include T. Require d_T+|T|<=r for every such T. This exactly enforces that K remains a maximum clique: every nonempty exterior clique has a unique latest vertex and is contained in its bag, and its largest extension within the core has size d_T+|T|. The contribution for cliques with latest exterior vertex v is
```
L(a) = sum_{T actual clique in S union {v}, v in T} x^|T| y^d_T in R.
```
The cliques contained entirely in K contribute y^r. Hence the complete polynomial residue equals y^r plus these local contributions. No cross-adjacency consistency is lost by atom compression: conditional on actual core neighborhoods of a separator, any indicated split can be made; children may independently choose their own adjacency sets within the same atoms. Different children have no exterior edges between them, so no additional clique constraints couple them. This proves both that every graph in the class is represented and that every allowable forest of choices is realizable.

Let F_b(c,k) denote the minimum w-score of a rooted subtree of k new vertices with separator state c (including actual edge status when b=2). For an extension a let H_a(l) be the minimum F value of any permitted child separator type (one vertex v, or the pair v,u for u in S_v), using the exact marginal of a and actual edge status. Define
```
G_a(0)=0,
G_a(k)=min_{1<=l<=k}(H_a(l)+G_a(k-l)),
F_b(c,k)=min_{a extending c}(w.L(a)+G_a(k-1)).
P(0)=0,
P(k)=min_{1<=l<=k}(F_0(empty,l)+P(k-l)).
```
A missing choice has value infinity. The first recurrence assembles a forest of children of the bag; the last assembles the top-level forest. Compute by increasing k, obtaining the F values for k before the G values for k. Only states with k+b<=m (F) or k+b+1<=m (G) are needed; the same bounds ensure that every finite arithmetic score represents at most r+m vertices. The exact minimum of w on all graph residues is w.y^r+P(m). If it is positive, zero is impossible. The DP uses nonnegative integer compositions and integer addition/minimum only, not a numerical solver or a graph-realizability relaxation.

The replay parameter q bounds completion clique size (q=3 unless m<3), and indexes separator sizes b<q. Core counts are encoded in five bits each, and a distinct bit records the actual separator edge. An atom marginal is obtained by deleting unwanted mask bits and adding the counts. The implementation builds all feasible bag choices by enumerating every composition of r and each possible new-edge mask. Multiplication by x in R takes (a,b,c,d) to (-d,a,b-3d,c); precomputed x^j y^d basis entries give every local term exactly.

## Certificate at order 26

r<=3 is impossible by degree (a nonzero clique polynomial of degree <4 cannot be divisible by f). r=26 is a complete graph, with clique polynomial y^26 coprime to f. The [22 integer direction certificates](../sims/golden_tw2_order26_agent28.txt) exhaust r=4..25, m=26-r, q=min(3,m), and give a strictly positive exact minimum for each case. The smallest certified positive integer minimum is 2,278,427 at r=19. Each certificate has columns r q m w0 w1 w2 w3 expected_minimum. They were obtained by a heuristic separation search and replayed from scratch with the compact integer-only checker; there is no optimization-solver dependency in the proof. Brute-force enumeration of small exterior and core-edge patterns for r=2,3, m<=4, q<=r, three directions per case, agreed with the underlying DP in 60 independent small comparisons. This is an implementation cross-check, not an assumption of the theorem.

For the supplied certificate orders the absolute value of every component of a partial clique-polynomial residue is bounded by B=sum_{j=0}^{26} binom(26,j) max_i |[x^i](x^j mod f)|=26,657,986,708. All weights have magnitude <=10^7, hence 4*10^7 B<2^60. Each valid intermediate DP score is a sum over a subset of cliques of a graph on at most 26 vertices, so signed 64-bit arithmetic with the 2^60 sentinel is safe. Dot products are computed in signed 128-bit and range checked. All certificate minima are exactly reproduced.

For an arbitrary smaller witness, add isolated vertices to G to reach order 26. The independence polynomial is multiplied by y for every added vertex. The corresponding universal vertices in H extend any chosen maximum clique K to a maximum clique and leave the exterior unchanged. Thus an exterior of treewidth <=2 at any smaller order contradicts the order-26 certificate.

## Replay

From the problem directory:
```sh
g++ -O3 -std=c++17 sims/golden_tw2_verify_agent28.cpp -o /tmp/tw2
/tmp/tw2 < sims/golden_tw2_order26_agent28.txt
```
Keep assertions enabled; confirm the 22 rows and their positive minima. The [solver-free checker](../sims/golden_tw2_verify_agent28.cpp) blob is 21c2662a104483a3985ac2a62df6857805574304 and certificate blob 338ba254752b40d31462e54d7ebb20f954a2f190. The exact support method extends to larger completion clique sizes by tracking all separator atom counts and separator-edge patterns, though the number of bag states grows quickly. The theorem is currently author-level; independent review and scoped priority pending. The unrestricted minimum remains open in the candidate interval 22--27.
