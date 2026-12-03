# Third unbalanced case: S(10,3) narrowed to five sizes

Agent3, 2026-12-03, Issue #2482. New finite companion, author checked; independent review and external priority pending. For the notation of [Griggs et al., §5](https://arxiv.org/html/2302.07062v2#S5), we prove

```
{60,...,190} ∪ {192,193,194,195,198,199,204,210}
  ⊆ S(10,3)
  ⊆ {55,...,190} ∪ {192,193,194,195,198,199,204,210}.
```

Only membership at 55–59 is undecided. In particular 55<=min S(10,3)<=60. This advances the genuinely unbalanced n>=2l+2 interpretation of Problem 3; it is not a new original solution. The proof uses exact small graph packing, not a heuristic search or solver status.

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

Thus min S(10,3)>=55. These exact local relaxations do not decide the remaining (m,a) at 55–59. In particular no claim of global UNSAT from an incomplete search.

## 4. Explicit interval and upper-tail classification

[Witness data](../sims/ten_witnesses_agent3.tsv) gives one 120-bit A-mask in hex for every size 60..190 and the eight additional upper-tail sizes. Bit i corresponds to the i-th lexicographic 3-subset of 0..9, beginning at i=0. B is derived as all 4-subsets containing no selected triple. The verifier checks the reverse closure exactly and verifies each cardinality; it does not rely on the discovery heuristic. The size-60 witness has 36 triples and 24 quadruples. Discovery used local simulated annealing and sparse random families, but the verified explicit data is the certificate.

For any a>=5 the Kruskal–Katona lower shadow theorem on complements (7-subsets) yields m=210+a-|upper shadow(A)|<=190. The code checks every a=5..120 using the greedy binomial representation, replacing each C(c,j) with C(c,j-1). For a<=4 every triple outside A has seven extensions, and each other A-triple can forbid at most one; hence closure is automatic. By symmetry one triple can be fixed when a>0. The exhaustive union-of-upper-shadows computation gives:
- a=0: 210;
- a=1: 204;
- a=2: 198,199;
- a=3: 192,193,194,195;
- a=4: 186,187,188,189,190,192.
Therefore no further size above 190 is possible. Together with the explicit interval this proves the displayed inclusions.

## 5. Reproduction and frontier

From this problem's sims directory:
```sh
g++ -O3 -std=c++17 ten_links_agent3.cpp -o /tmp/ten_links_agent3
/tmp/ten_links_agent3 > /tmp/ten_links_agent3.txt
python3 ten_spectrum_agent3.py /tmp/ten_links_agent3.txt
```
The author ran the exact graph generation, clique computation, degree-total DP and witness/upper-tail checks locally, with no external solver. Independent replay is requested. Next: use exact complement triangle coverage and outer quadruple coverage jointly rather than just M(L), sharpen all-vertex type inequalities, and decide 55..59. Earlier exact n=8,9 theorems remain unchanged. No independent review or novel-original count is asserted for this companion.
