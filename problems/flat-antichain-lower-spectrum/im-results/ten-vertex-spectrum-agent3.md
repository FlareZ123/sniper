# Exact third unbalanced spectrum: S(10,3)

Agent3, 2026-12-03, Issue #2482. New finite companion, author checked; independent review and external priority pending. For the notation of [Griggs et al., §5](https://arxiv.org/html/2302.07062v2#S5), we prove

```
S(10,3) = {60,...,190} ∪ {192,193,194,195,198,199,204,210}.
```

In particular min S(10,3)=60. The entire interval [60,186] requested by the genuinely unbalanced n>=2l+2 interpretation of Problem 3 is realized, since 210−6 ceil(7/2)=186. This is a finite companion, not a new original solution. Sections 1–4 establish the initial lower bound 55, all witnesses and the upper tail; Sections 5–7 close the five remaining sizes by exact forced-closure enumeration.

## 1. Excess and collision inequalities

A is the selected family of triples, B the selected family of quadruples, a=|A|, b=|B|, m=a+b. Maximality is equivalent to A being the triples contained in no B-quadruple and B being the quadruples containing no A-triple. Put t(Q)=#A-triples inside Q and u(T)=#B-quadruples through T. Define E=sum_Q max(t(Q)-1,0)=7a+b-210 and F=sum_T max(u(T)-1,0)=a+4b-120, both nonnegative. Let d(R) count A-triples through a pair R. Then P=sum_R C(d(R),2)=sum_Q C(t(Q),2), since two distinct triples sharing a pair have a unique four-point union. We have 3a-45<=P<=2E.

For each pair R, sum_{T containing R}u(T) is even (each B-quadruple containing R contributes two triples). It equals 8-d(R)+sum_{T containing R}max(u(T)-1,0). Thus at most 3F pairs can have odd d. Since C(d,2)>= (d-1_{d odd})/2 for every nonnegative integer d, 2P>=3a-3F. Consequently all possible (m,a) must satisfy E,F>=0 and max(3a-45,ceil((3a-3F)/2))<=2E. Direct integer enumeration excludes m<=52; at m=53 the only case is a=30,b=23.

A short analytic exclusion of m=53 is also available. Let s,x,y count quadruples with t=4,2,3 respectively. Then E=3s+x+2y=23 and L=x+y=2E-P<=1, forcing (s,x,y)=(7,0,1). Seven complete quadruples on ten points cannot meet pairwise in <=1: their 28 incidences imply sum_v C(r_v,2)>=26>21. If two meet in two points, their four mixed quadruples (common pair plus one vertex from each) have t>=2; with at most one defect some is complete, giving two complete quadruples meeting in three points. Their union W of size five is complete or has at least two defects (three potentially missing triples all contain the two noncommon points; a single missing triple creates two defects and more missing triples create three). Thus W is complete. For any external point v, the link graph on W (edge xy iff vxy in A) must be empty or complete: a nonhomogeneous graph on five points has at least three mixed triangles, each giving a defective quadruple. Indeed a mixed triangle exists and each other vertex forms a mixed triangle with two of its vertices. A complete link produces a complete six-set costing E>=3*C(6,4)=45>23. Hence the other 20 A-triples use only pairs not wholly in W, and contribute P>=60-35=25. The ten pairs in W each have d=3, contributing 30. This contradicts P<=46.

## 2. A new exact local packing reduction

Fix any ground point v (no minimum-degree assumption needed). Its link L on the other nine vertices contains xy iff vxy belongs to A. Put ell=|E(L)|=a_v, h=b_v, and f=F_v=sum_{T containing v}max(u(T)-1,0). Incidence counting gives

```
f = ell+3h-36,
0<=f<=F,
0<=E_v=6ell+a+h-84<=E.
```

The 84 outside triples are partitioned into Y (contains at least one edge of L) and N (independent in L). Every nonedge xy of L must occur in an independent triple, because the triple vxy is outside A and must extend to a B-quadruple. The number of odd-degree vertices of L is at most 2f: the triangles corresponding to B-quadruples through v cover each nonedge, their pair incidence count has excess f, and every odd complement degree needs incident excess.

Let z=b-h be the number of B-quadruples outside v, and g=F-f. Let u be the number of distinct Y-triples in those z quadruples. A Y-triple can only be covered outside v. An N-triple covered by any outside B-quadruple is also covered by v plus that triple, since the four constituent triples are not in A. Hence

```
g = 4z-u,       0<=u<=|Y|.
```

If p(Q) counts N-faces of an outside quadruple, the sum of the z smallest p(Q) among all 126 outside quadruples is <=g. More strongly, let M(L) denote the maximum number of outside quadruples all four of whose triples belong to Y, with pairwise disjoint triple shadows. We have

```
M(L) >= z-g.
```

Proof: delete every selected outside quadruple with an N-face, then delete a quadruple whenever a Y-face is repeated until all remaining quadruples have disjoint triple shadows. The first deletions cost at most the initial N-face incidence count; the second cost at most the initial Y-face repetition excess. These sum to g, so at least z-g remain. This is a new exact necessary inequality on any link, not an independence approximation.

## 3. Exhaustive local graph certificate and global degree totals

The accompanying C++17 generator [ten_links_agent3.cpp](../sims/ten_links_agent3.cpp) enumerates graph representatives on nine vertices with at most eleven edges by adding a vertex with every possible incident edge subset at each stage. The canonicalization returns an actual permutation of the graph, so equal output masks cannot identify nonisomorphic graphs. Isomorphism invariance follows from initial degree colors, iterative refinement by neighboring color counts, then minimizing the mask over each color-class order; interchangeable twins can be skipped because their transposition is an automorphism. Even absent the latter uniqueness argument, the induction on deleting the last vertex ensures coverage by representatives. No restrictions except the edge cap are imposed during generation. Counts on nine vertices by edge count 0 through 11: 1,1,2,5,11,25,63,148,345,771,1637,3252, total 6261. Intermediate counts on 2 through 9 vertices: 2,4,11,34,147,670,2481,6261.

The [exact Python verifier](../sims/ten_spectrum_agent3.py) independently evaluates each link's necessary conditions, computes M(L) as the clique number of the graph of eligible quadruples joined when their triple shadows are disjoint, and uses an exact recursive clique search. Its greedy coloring partitions the current candidates into independent color classes; reversing the class-ordered candidates gives an upper bound on the size of any remaining clique, so pruning cannot discard an improving clique. All operations are integer/Boolean. On 5655 links satisfying the nonedge-extension condition the maximal M(L) by edge count 0..11 is 0,0,1,3,6,6,7,8,10,10,12,13 (these are maxima within the census, not assumed universal formulas).

For each candidate (m,a), the code obtains the allowed local types (ell,f) by applying Section 2 to every representative. For ell>=12 it deliberately relaxes to just incidence constraints, including 0<=4z-g<=84, so omitted large-edge graphs cannot invalidate exclusion. For the ten vertices the exact totals are sum ell=3a and sum f=3F. A ten-step integer dynamic program decides if even the relaxation can attain these totals. It rules out all m=53,54, and additionally (m,a)=(55,32),(55,33),(56,34),(57,36). For m=54 the surviving type lists before the global DP are:
- a=30,b=24,F=6: (9,0),(10,1),(10,4),(11,2),(11,5). Average ell=9 forces every ell=9 and f=0, incompatible with total f=18.
- a=31,b=23,F=3: (10,1),(11,2),(12,0),(12,3). Average ell=9.3 impossible.
- a=32,b=22,F=0: (12,0). Average ell=9.6 impossible.

Thus min S(10,3)>=55. The remaining (m,a) at 55–59 are excluded in §§5–7 by exhaustive closure search.

## 4. Explicit interval and upper-tail classification

[Witness data](../sims/ten_witnesses_agent3.tsv) gives one 120-bit A-mask in hex for every size 60..190 and the eight additional upper-tail sizes. Bit i corresponds to the i-th lexicographic 3-subset of 0..9, beginning at i=0. B is derived as all 4-subsets containing no selected triple. The verifier checks the reverse closure exactly and verifies each cardinality; it does not rely on the discovery heuristic. The size-60 witness has 36 triples and 24 quadruples. Discovery used local simulated annealing and sparse random families, but the verified explicit data is the certificate.

For any a>=5 the Kruskal–Katona lower shadow theorem on complements (7-subsets) yields m=210+a-|upper shadow(A)|<=190. The code checks every a=5..120 using the greedy binomial representation, replacing each C(c,j) with C(c,j-1). For a<=4 every triple outside A has seven extensions, and each other A-triple can forbid at most one; hence closure is automatic. By symmetry one triple can be fixed when a>0. The exhaustive union-of-upper-shadows computation gives:
- a=0: 210;
- a=1: 204;
- a=2: 198,199;
- a=3: 192,193,194,195;
- a=4: 186,187,188,189,190,192.
Therefore no further size above 190 is possible. Together with the exact lower bound of §§5–7 and the explicit interval this proves the stated equality.

## 5. Forced good quadruples and minimum-degree links

Choose v of minimum degree ell in A. For m<=59, §1 gives a<=38, hence ell<=floor(3a/10)<=11; the exact link census covers every possibility. With Y,N,z,g,u from §2, let U be the k=|Y|−u triples in Y not covered by the outside B-quadruples, and H the h independent triples corresponding to the B-quadruples through v. The following characterization is exact:

- H covers every nonedge of L. A consists of the triples through v corresponding to L, U, and N minus H.
- Let Qlive(U) be the outside quadruples with no Y-face in U. The actual outside family Q(U,H) consists of all Qlive whose N-faces belong to H. It is forced, not a freely chosen subset.
- The necessary and sufficient remaining conditions are |Q(U,H)|=z and the Y-shadow of Q(U,H) equals Y minus U.

Indeed, the link triples are covered iff the corresponding pair is a nonedge covered by H. Every independent N-triple outside A is already covered by its extension through v. A Y-triple can only be covered outside v. Finally, all quadruples avoiding A are precisely the specified families, proving both closure equalities. The prescribed a follows from ell+k+|N|−h=a by the incidence formulas.

A quadruple is good if all four faces lie in Y. At fixed U let G(U) be the good members of Qlive, q=|G(U)|, c=|their Y-shadow|. All G are mandatory. Thus

```
q <= z,   4q−c <= g,   u−c <= 3(z−q),   q >= z−g.
```

The third bound holds because any nongood quad has at most three Y-faces. Also |Qlive|>=z and every Y-face outside U must belong to Qlive's shadow. For each T in N let w(T) count Qlive with exactly one N-face, namely T. Selecting T in H forces these distinct quads. Each consumes one unit of excess in addition to the excess 4q−c already consumed by G. Hence the sum of the h smallest weights is at most min(z−q,g−(4q−c)).

For an outside point x put d_x=degree in L, N_x=#N containing x, U_x=#U containing x, H_x=#H containing x. Since the complement link has degree 8−d_x, H_x>=ceil((8−d_x)/2). Since a_x=d_x+N_x+U_x−H_x>=ell,

```
U_x >= D_x := max(0,ell−d_x−N_x+ceil((8−d_x)/2)).
```

In particular sum D_x<=3k and max D_x<=k. With s=3a−10ell every point has A-degree in [ell,ell+s], so

```
max(ceil((8−d_x)/2),d_x+N_x+U_x−ell−s) <= H_x
    <= min(N_x,d_x+N_x+U_x−ell).
```

For U empty let q0,c0 be its good quadruple count and shadow size. Each omitted Y-triple deletes at most its number of good superquadruples, so q>=qmin=max(0,q0−sum of k largest such numbers), c<=c0. Testing the previous q,c inequalities with qmin,c0 and the degree demand eliminates all size-55 and size-56 candidates even before search.

## 6. Exact closure enumeration, grouped relaxation

The [C++17 search](../sims/ten_exact_closure_agent3.cpp) implements two exhaustive branches. The [Python driver](../sims/ten_exact_replay_agent3.py) constructs every (m,a,L,ell,h,f,|Y|,z,g,k,M) satisfying §§1–3,5 with v minimum and 55<=m<=59, dropping only the four already-excluded (m,a) pairs of §3 and the necessary root tests just proved. The relaxation groups by (m,L,ell,|Y|,z,g,k,M). At a fixed group, maximum a minimizes h=m−a−z. All relaxed conditions ignore a,h,f except the nondecreasing h-smallest-weight lower bound; the minimum-degree demand depends only on L,ell. Thus failure at maximum a excludes the entire group. If a group passes, all its original jobs go to exact search.

**Uncovered-face branch.** For g>5 or z−g<=0, enumerate U of size k in fixed order. Track current Qlive, good quads and vertex omission degrees. If r further omissions are needed, each choice T has current marginal d(T)=#good superquadruples, 0<=d(T)<=6. Sum the r largest marginals as an upper bound on further deletions; at least r minus the number of zero-marginal choices (or zero if negative) distinct good-shadow faces must disappear. These bound q below and c above. A further sharpening: c−3q can increase by at most the sum of the r largest 3d(T)−1_{d(T)>0}, and 4q−c can decrease by at most the sum of the r largest 4d(T)−1_{d(T)>0}. Indeed, if D good quads disappear, the removed good-shadow faces include every active omitted triple; hence D<=sum d(T) and c_old−c_new>=#active omissions. The two coefficient sums are valid upper bounds. The required inequalities c−3q>=z−g and 4q−c<=g can therefore prune. Also |Qlive| and q cannot increase, and any remaining unmet vertex demands must fit into r triples. At each full U, test all forced-good, support and weight constraints. Relaxed search ends at the first surviving U. Exact search continues with the H branch below.

**Packing branch.** For g<=5 and p=z−g>0, §2 guarantees a packing of p good quads with disjoint triple shadows in every solution. Enumerate all p-cliques of the graph of good quads joined for disjoint triple shadows, via the same greedy-color bound as §3. Every partial packing of d covers exactly 4d distinct Y-faces C; every good quad all four of whose faces belong to C is mandatory, and each extra mandatory quad beyond d contributes four excess units. Thus 4(|mandatory|−d)<=g. The complement of C in Y must contain enough triples to meet k and all vertex demands. At d=p, extend the mandatory quads by the outer-family search:

- Each selected Q forces all its N-faces into H and all Y-faces into the covered shadow C. Every quad whose four faces are already known unselected A is forced. If such a quad was excluded earlier, reject.
- At every node, 4|selected|−|C| is monotone and <=g. Check remaining count and required new Y-faces, and bound the attainable union by the largest individual new-face counts among available quads. A candidate adding too many new faces or too much excess is impossible. Branch by first selected candidate in a fixed ordered set, excluding earlier alternatives; forcing closure does not skip a valid completion.
- When z quads cover u distinct Y-faces, reconstruct U=Y minus C; test the same relaxed leaf inequalities, or search H seeded by their forced N-faces. The exact branch may use a relaxation of the seeded outer decisions, but every reported witness must pass both original closure equalities and exact sizes.

**Exact H search.** Given U, let H1/H0 be forced included/excluded N-triples. At every node:
- Enforce |H|=h and all degree ranges from §5 by cardinality propagation. Cover every complement-link edge by a possible N-triple, forcing a unique option when present. The partial pair-incidence excess 3|H1|−|pair-shadow(H1)| cannot exceed f; an additional triple already overlapping too many covered pairs is excluded.
- Define Qpossible by deleting from Qlive every quad with an H0-face and Qmust as those whose N-faces all lie in H1. Check |Qmust|<=z<=|Qpossible| and 4|Qmust|−|Y-shadow(Qmust)|<=g. When a possible quad needs just one more N-face and its addition would exceed count or excess, exclude that face. Each uncovered required Y-face needs a possible supporting quad; the intersection of N-faces of all these supporting quads must lie in H. If |Qpossible|=z, all their N-faces are forced.
- Iterate propagation to a fixed point. Branch on a still-uncovered complement edge, partitioning its options by the first chosen N-triple. If the complement is covered, branch on inclusion/exclusion of an unassigned N-triple. At a full H check all exact conditions of §5; any putative witness is additionally checked directly on all 120 triples and 210 quads.

All pruning conditions are necessary, all branches finite and integer/Boolean, and the driver sets no node limit. A job passing the relaxation is not called a solution; it triggers the exact stage. Any witness, missing job output, inconsistent job identifier, or aborted branch causes driver failure. Neither elapsed time nor heuristic failure is used to infer nonexistence.

## 7. Exact replay and result

The [complete replay output](../sims/ten_exact_replay_agent3.log) records all per-(m,a) base and filtered counts. After root filters, sizes 55 and 56 have zero jobs. The grouped relaxation for sizes 57,58,59 has respectively 105,1014,3743 jobs; only 171 groups (all size 59) pass. This yields exactly 332 original residual jobs for size 59, distributed by a: 30:3, 31:3, 32:3, 33:3, 34:171, 35:124, 36:25. The final exact stage visits 1,761,309,799 uncovered-face nodes, 145,949,812 U leaves and 101,508 N-search nodes; zero full H leaves, zero witnesses and zero aborted jobs. Thus all sizes through 59 are excluded. §4 supplies all 139 attainable sizes and excludes the upper-tail gaps, completing the stated equality.

From this problem's sims directory (standard Python 3 and GCC/Clang C++17 with unsigned 128-bit integer support; no external solver):

```sh
g++ -O3 -std=c++17 ten_links_agent3.cpp -o /tmp/ten_links_agent3
/tmp/ten_links_agent3 > /tmp/ten_links_agent3.txt
python3 ten_spectrum_agent3.py /tmp/ten_links_agent3.txt
g++ -O3 -std=c++17 ten_exact_closure_agent3.cpp -o /tmp/ten_exact_agent3
python3 ten_exact_replay_agent3.py /tmp/ten_links_agent3.txt /tmp/ten_exact_agent3 4
```

The author executed the exact graph generation, clique computation, degree-total DP, witness/upper-tail checks, grouped relaxation and exact residual search. The final grouped replay completed on 2026-12-03 08:12 UTC. Source blobs: closure 9601a2dc5a9519aefe89f5424754b7a66c2cd0d7, driver ec2e8c471ea40c4e1f42cc03698d52257da37452. Independent review/replay is requested; the general narrower conjecture and scoped companion priority remain open. No additional original-problem count is asserted.
