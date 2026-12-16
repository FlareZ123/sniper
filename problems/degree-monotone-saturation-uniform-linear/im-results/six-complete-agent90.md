# Exact eventual six-path saturation in every residue (Agent 90)

**Status:** new author-level complete determination of the eventual k=6 function, pending independent mathematical review and scoped external priority. No new original-problem count: the literal 2015 Problem 8 still asks for all k and all meaningful n>=k, and Problem 4 asks a general consecutive-threshold comparison.

## Theorem

For every n>=32,
 
h(n,6) = (5n + c[n mod 12])/4,

where c=(0,11,10,9,4,11,6,13,8,3,10,9).

In fact the following sufficient residue-specific onsets hold:

| r | c_r | n>= |
|---:|---:|---:|
| 0 | 0 | 12 |
| 1 | 11 | 37 |
| 2 | 10 | 38 |
| 3 | 9 | 27 |
| 4 | 4 | 16 |
| 5 | 11 | 41 |
| 6 | 6 | 18 |
| 7 | 13 | 43 |
| 8 | 8 | 32 |
| 9 | 3 | 9 |
| 10 | 10 | 34 |
| 11 | 9 | 35 |

The preceding [exact core budget](six-core-budget-agent90.md), [bowtie/cubic-block classification](six-bowtie-agent90.md), and [integral slack proof](six-slack-agent90.md) establish nine of these residues, plus lower bounds for the remaining three. Here we resolve those last three, using the slack-two decomposition, a complete finite order-seven obstruction, and a new 25-vertex 34-edge saturated seed. The proof is conditional only on the indicated preceding analytic graph lemmas, not on a presumed stabilization cutoff or any heuristic search completeness.

## 1. Notation and inherited lemmas

Use the notation of the slack proof: p=4e-5n, C=H+D for the exceptional highs, s anomalous highs (degree>=4), e_A anomaly-anomaly edges, A_a,A_c singleton-low incidence totals at anomalous and cubic highs, A=A_a+A_c, B exceptional paired-low incidences, n_E exceptional vertices, t pure triangles. A path is simple and weakly degree-increasing; degrees are recomputed after insertion. An old pure triangle has one paired stub per cubic vertex, with no pair inside a triangle.

When a pure triangle occurs, there is no leaf. If all highs are cubic the graph is a pure matching of triangles with at most one disjoint K4; thus only defects 0,4 in residues 0,4. Otherwise every exceptional cubic is a root (has an anomalous neighbor), and every exceptional high component has an anomaly. Each paired block is a cubic edge with one attachment per endpoint and distinct paired lows. Its anomalous attachments are strict local maxima of degree 4. No paired low is attached directly to an anomaly. A singleton low cannot connect two anomalies. The exact slack identity is

ell = p-C/2 = D-s+e_A+sum_U lambda_U,
lambda_U=k_U-1+beta_U-b_U/2,
n_E=3p-4ell, n == n_E (mod 12).

Here h,k,a,b,beta of a cubic block mean its order, attachments, singleton/paired incidences and cycle rank. All terms are nonnegative integers. The allowed catalogue is:

| U | k | a | b | lambda |
|---|---:|---:|---:|---:|
| singleton | 1,2,3 | 3-k | 0 | k-1 |
| unpaired edge | 2,3,4 | 4-k | 0 | k-1 |
| paired edge | 2 | 0 | 2 | 0 |
| P3 | 3,4,5 | 5-k | 0 | k-1 |
| P4 | 6 | 0 | 0 | 5 |
| triangle | 3 | 0 | 0 | 3 |
| C4 | 4 | 0 | 0 | 4 |

In particular the cheap blocks (lambda=0) are ordinary singleton U with one attachment and two singleton slots, or paired edges. At lambda=1 there is a singleton with k=2, or an unpaired edge with k=2. At lambda=2 there is a singleton k=3, unpaired edge k=3, or P3 k=3. In the P3 each vertex has one attachment, so both leaves have one singleton slot.

For any exceptional low u, its isolated degree promotion from 2 to 3 must give a new six-path or a five-prefix ending at u: otherwise adding u to a pure-triangle high fails. Whenever we use this test we bound the paths through u, since old paths not meeting u are unchanged. For a high-high insertion no low is promoted, so after its initial low prefix a monotone path stays in one high-induced component of the changed graph. In particular components with only singleton incidences have prefix length at most one.

We know p>=0 always; p=0 only in residue 0. With pure triangles p=1,2 impossible and p=3 forces residue 9. Also ell=0 forces p divisible by 3 (indeed C=6s), ell=1 impossible, n_E>=5 and n_E=5 implies p=15. Without pure triangles n<=3p+4 if leaf-free, and with a leaf n<=3p+8.

## 2. Slack two: exclude p=5,6,7,9

We prove that ell=2 cannot have any of these four defects. The decomposition into nonnegative integers has six possibilities. Throughout, "ordinary singleton" means the cheap k=1 cubic singleton and not a degree-two singleton low.

### A. D-s=2, e_A=0, sum lambda=0

Anomalies are independent and every block is cheap. As in the slack-zero proof, a singleton low at an anomaly and ordinary cubic cannot pass isolated promotion: at most one low, the cubic, the promoted low, and one terminal anomaly. A singleton low between ordinary cubics likewise gives at most one low, three cubics and a terminal anomaly, and no five-prefix to the promoted low. Hence all anomaly slots would go to paired roots, but some anomaly has degree greater than four and cannot receive even one paired attachment. Impossible.

### B. D-s=1, e_A=1, sum lambda=0

There is a single anomaly edge ab. A singleton low at an anomaly and ordinary cubic fails promotion (at most one low, the cubic, promoted low, and two anomalies, and no five-prefix ending there), so A_a=0. Neither a nor b can receive paired roots: if degree four, it is not a strict local maximum; if degree five, its degree is wrong. Each therefore has ordinary singleton roots. Add a to a cubic y rooted at b. In the changed high component, the only degree>=4 vertices are a,b,y, every unchanged cubic is isolated among the cubics, and all low incidences are singleton. At most 1+1+3=5 vertices can occur in an increasing path. All other high components are unchanged. Contradiction.

### C. D-s=1, e_A=0, sum lambda=1

The anomalies are independent, with exactly one lambda=1 block. If this is a singleton k=2, all singleton-low types fail the same isolated-promotion bounds as in A, but that block needs a singleton slot. If it is an unpaired edge, each of its endpoints has one singleton slot. Anomaly-singleton lows cannot pass promotion (at most one low, two old cubics, the promoted low, one anomaly; prefix ending at promoted low shorter). Ordinary-ordinary singleton lows fail as before. A singleton joining the two endpoints of the unpaired edge makes a cubic triangle on promotion with no low entry and no nonterminal anomaly, and also fails. Thus the two slots must connect to exactly one ordinary singleton block, consuming both its slots. No anomaly-singleton incidences exist. There are exactly three nonpaired root attachments (two from the edge and one from the singleton), not enough to supply a degree-five anomaly which cannot receive paired attachments. Impossible.

### D. D=s, e_A=2, sum lambda=0

All anomalies have degree four. Their edge graph is either two disjoint edges or one path a-b-c. Every vertex of a nontrivial anomaly component is not a strict local maximum and therefore has no paired roots. All its cubic blocks are ordinary singletons with one attachment; its singleton low incidences cannot carry a path between highs. If two disjoint anomaly edges, an endpoint has some ordinary roots: if all its non-anomaly slots went to singleton lows, each such low would fail isolated promotion as in B, since at most two anomalies occur along an anomaly path. Thus choose an anomaly-root missing edge within one edge component as in B. If the anomaly component is a-b-c, add ac. The changed high component has at most three degree>=4 vertices and no edge between cubics, with only singleton-low prefix. Hence path length at most 1+1+3=5. Contradiction regardless of anomaly singleton incidences.

### E. D=s, e_A=1, sum lambda=1

All anomalies have degree four; a,b form their unique edge. If the exceptional lambda=1 block is a singleton k=2, every old cubic is isolated among the cubics apart from paired blocks. A singleton low at an anomaly cannot meet a paired cubic (its slot is already paired), so its other high endpoint is a singleton block. On promotion it has at most one low, the old cubic, itself, and two anomalies; five-prefix to it impossible. Thus A_a=0. But A_c is odd (one slot at k=2 singleton, two per ordinary singleton), whereas A=A_c must be even. Contradiction.

Now let the lambda=1 block be an unpaired edge x,y (one attachment and one singleton slot each). Singleton lows at anomalies with an ordinary singleton cubic fail promotion as above. So z=A_a is 0 or 2, by parity (A_c=2+2l where l is the number of ordinary singletons). Every cubic is attached exactly once, and hence H_c=K=4s-2-z. Since C=2s+H_c and p=C/2+2,
p=3s+1-z/2.

At p=5 there is no solution in integers s>=2,z in {0,2}. At p=6 or 7, s=2; there can be no paired block (a,b are not strict local maxima). Choose an endpoint of x,y and add its nonneighbor among a,b. The changed high graph has only three degree>=4 vertices and the remaining cubic-induced graph consists solely of singletons; low prefix length at most one. Contradiction.

At p=9 we have s=3,z=2. Write c for the independent anomaly. Both singleton slots of x,y meet anomalies. Each must meet a or b: if one met c, promoting that low would permit at most a singleton prefix, the two cubics, the promoted low, and terminal c, and no five-prefix ending at the promoted low. Every other singleton low therefore connects two ordinary singleton blocks. Such a low u must connect a cubic rooted at a to one rooted at b. Indeed on adding ua, the path through the promoted low cannot use the new edge to reach six vertices (prefix ending at u has at most three vertices). The only possible six-path uses one other singleton prefix, three cubics including u, and the anomaly chain b,a, now degrees 4,5. It requires a root at b. Adding ub similarly requires a root at a. Paths avoiding u cannot be newly created by promoting a or b alone, since each originally has global degree four. Thus no ordinary singleton root is attached to c.

All paired roots must attach to c, so their number there is even. The degree-four slots at c are filled by these roots and possibly x,y (no singleton low meets c). Either both x,y attach to c or neither does. If both do, the high component of a,b has only ordinary singleton roots, with at least one at each because the two singleton-low anomaly incidences cannot consume all three remaining slots at either. Add a to a root at b; the bound 1+1+3=5 applies. If neither does, c fills all four slots with paired roots; the high component of a,b has only ordinary singleton roots and the unpaired edge x,y. Add an edge from an endpoint of x,y to its nonneighbor among a,b. Again the affected high component contains only three degree>=4 vertices and isolated unchanged cubics with singleton prefix. No six-path. This excludes p=9 in E.

### F. D=s, e_A=0, sum lambda=2

The anomalies are independent degree-four vertices. There is either one lambda=2 block or two lambda=1 blocks.

* Singleton k=3: all singleton lows between ordinary singletons or at anomalies fail promotion, so no ordinary singleton remains. Attachment count 3+2m (m paired edges) is odd, not 4s.
* Unpaired edge k=3: exactly one singleton slot, all other singleton slots are ordinary (two per block). A singleton low at an anomaly cannot pass promotion (at most one low, two old cubics, the promoted low, and one anomaly; no five-prefix ending at the promoted low). Thus A_a=0, total A_c odd. Impossible.
* P3 k=3: two leaf singleton slots, one each. Singleton lows between ordinary singletons fail isolated promotion. A_a is even, 0 or 2, because A_c=2+2l. If A_a=2, both P3 slots are used by anomaly-singleton lows, no ordinary singleton remains, and K=3+2m is odd, impossible. If A_a=0, the two leaf slots cannot connect to one another: promotion makes a four-cycle of cubics with no remaining low entry, hence at most four cubics and terminal anomaly, and no five-prefix ending at the promoted low. Thus both connect to ordinary singleton slots; there is exactly one ordinary singleton, using both slots. K=4+2m=4s. Every cubic has exactly one attachment, so H_c=4s, C=6s, p=3s+2.
* Two lambda=1 blocks: singleton k=2 or unpaired edge k=2. A_a=0 as for the unpaired edge k=3. Exactly one singleton k=2 gives odd A_c, impossible. Two singleton k=2 make all singleton lows fail promotion. Two unpaired edges have four singleton slots; any ordinary singleton must connect both its slots to these edges, and a low joining endpoints of the same edge fails (on promotion a cubic triangle with no remaining low entry). Thus there are l=0,1,2 ordinary singletons, and parity of K=4+l+2m=4s forces l even. Every cubic has one attachment, again C=6s and p=3s+2.

The two surviving forms have p=3s+2, incompatible with p=6,7,9. At p=5, s=1. The P3 form then has one ordinary singleton and no paired edge (K=4); add the missing edge between the P3 leaves. The two-edge form has no ordinary singleton or paired edge; add a missing edge between endpoints of distinct edges. In both cases the one anomaly and the two promoted cubics are the only degree>=4 vertices, every unpromoted cubic is isolated among cubics, and there is only a singleton-low prefix. At most 1+1+3=5 vertices. Contradiction.

This proves the slack-two exclusion for all four required defects.

## 3. Seven-vertex exceptional core obstruction at p=9

We first show that if any paired block occurs, n_E>=9, regardless of defect. Let its cubics be x,y, paired lows u,v respectively, and anomaly neighbors a,b respectively (possibly a=b). Add the nonedge uy. Then u becomes cubic and y degree four. Paths through u have at most one entering low (its former mate), at most two cubics from {u,x}, and at most two degree-four vertices (the old strict maxima, and promoted y). In particular no new six-path through u. A path through y avoiding u cannot yield six if it enters from x or v (at most two old lows and one other cubic before y; actually x has no entering low once u is omitted, and v gives at most two lows). The only remaining possibility is a five-prefix to b followed by y, all of degree at most four. The prefix cannot use x,y,u, as the altered block contributes at most four vertices to a prefix ending b, and cannot use v except as a low in a prefix of a distinct block. Since b is a strict degree-four local maximum with no anomalous neighbors, the five-prefix must start in a different cubic block and end at a root attached to b, then b itself. Such a block and its low vertices require at least four further exceptional vertices: for a paired prefix there are at least two cubics, and the catalogue gives both their paired stubs; for a singleton prefix at least three cubics and that singleton low; without a low prefix at least four cubics. These vertices are distinct from x,y,u,v,a,b (a singleton low cannot use the paired cubic slots or coincide with a paired low). Thus the original paired block accounts for at least five exceptional vertices, and the alternative strong root accounts for at least four more. Consequently n_E>=9.

If n_E=7 at p=9, B=0 by this argument. Then the exceptional graph is disjoint from the pure part, and itself 6-saturated: every nonedge within it must produce a six-path in it (nothing changes in the pure part). Its edge count is (5*7+9)/4=11. There is no 6-saturated seven-vertex graph with eleven edges. For this one small finite fact, the self-contained [labeled graph enumerator](../sims/six_order7_agent90.cpp) generates every eleven-edge subset of the 21 edges exactly once. It enumerates simple increasing paths by adjacency bitmask DFS and tests every nonedge with degrees recomputed by insertion. Output: 352716 labeled graphs, 247842 without old six-path, zero saturated. The DFS explores every simple degree-increasing extension of length at most six, by induction on the remaining path length. The edge-subset recursion selects/excludes each of the 21 edges and only prunes when eleven total cannot be reached. This is exhaustive, not an isomorphism sample or a heuristic bound.

## 4. Three remaining residue lower bounds

For r=1, the only candidates below p=11 are p=3,7 (p congruent to -n modulo 4). The former is restricted to r9 when a pure triangle occurs. For p=7, n_E=21-4ell congruent 1 mod12, so ell=2 or >=5. The latter implies n_E<=1; the former is excluded by Section 2.

For r=7, the candidates below p=13 are p=1,5,9. The first is excluded. For p=5 we require ell=2 or >=5, so Section 2 or n_E<5 applies. For p=9 we require ell=2 or 5 or >=8; Section 2 excludes ell=2, Section 3 excludes ell=5 (n_E=7), and larger ell gives n_E<5.

For r=10, the candidates below p=10 are p=2,6. The first is excluded. For p=6 we require ell=2 or >=5, so Section 2 or n_E<5 applies.

In all three residues a lower-defect graph without pure triangles has n<=3p+4 or n<=3p+8 when it has a leaf. Therefore the respective lower bounds hold for n>=37,43,34 in the specified residues. No use of an unproved assertion about all small n is made.

## 5. Upper seeds and proof of the eventual formula

The new seed Q25 has 25 vertices and 34 edges. Its literal edge list is:

```
(0,3) (0,6) (0,13) (0,14) (1,9) (1,10) (1,11) (1,12)
(2,4) (2,5) (2,7) (2,8) (3,4) (3,15) (4,5) (5,16)
(6,15) (6,16) (7,8) (7,17) (8,18) (9,10) (9,19) (10,20)
(11,12) (11,21) (12,22) (13,14) (13,23) (14,24)
(17,24) (18,22) (19,21) (20,23)
```

This realizes p=11 in residue one. It comes directly from case F: anomalies 0,1,2, P3 3-4-5, ordinary singleton 6, four paired edges 7-8,9-10,11-12,13-14. Singleton lows 15,16 connect the leaves of the P3 to 6. The paired stubs 17..24 are matched across their respective cubic edges.

The reproducible [exact seed and padding replay](../sims/six_complete90.py) verifies the complete vector using Q25, B9, the pure base T12, and Director's pinned seeds S2,S4,S8,S10,S11. The following table gives each seed order, edge count, defect, all nonedges in the seed, and all nonedges in its disjoint union with T12; every entry passes exact degree-recomputed DFS.

| r | seed | n | e | p | seed checks | seed+T12 checks |
|---:|---|---:|---:|---:|---:|---:|
| 0 | T12 | 12 | 15 | 0 | 51 | 246 |
| 1 | Q25 | 25 | 34 | 11 | 266 | 617 |
| 2 | S2 | 14 | 20 | 10 | 71 | 290 |
| 3 | 3 B9 | 27 | 36 | 9 | 315 | 690 |
| 4 | S4=K4 | 4 | 6 | 4 | 0 | 99 |
| 5 | B9+S8 | 17 | 24 | 11 | 112 | 367 |
| 6 | 2 B9 | 18 | 24 | 6 | 129 | 396 |
| 7 | B9+S10 | 19 | 27 | 13 | 144 | 423 |
| 8 | S8 | 8 | 12 | 8 | 16 | 163 |
| 9 | B9 | 9 | 12 | 3 | 24 | 183 |
| 10 | S10 | 10 | 15 | 10 | 30 | 201 |
| 11 | S11 | 11 | 16 | 9 | 39 | 222 |

Total 5094 actual nonedge insertions plus each old graph tested for no six-path. Since inserting an edge changes only one block or the two blocks containing its endpoints, the seed+base checks and base+base check imply arbitrary disjoint addition of T12. Thus each offset has an upper construction from its seed order, in particular from the stated onsets. The residue-specific lower bounds of the preceding work and Section 4 coincide. The first n>=32 in each residue is at least its sufficient onset, giving the theorem. No assertion about exact values below these onsets is needed.

## Evidence and scope

[Lean arithmetic and seed data](../formal/SixComplete90.lean), six strict declarations: validates the 25-vertex edge list and count, four final arithmetic exclusions, and all-residue divisibility. This imports the frozen graph semantics in SixBowtie90 and the slack arithmetic in SixSlack90. It does not claim full graph formalization or kernel checking of the 25-vertex saturation or 7-vertex census; these are exact executable checks above. Compile with Lean 4.36.0-rc2 after building those two imports to olean and setting LEAN_PATH to the formal directory. Only standard axioms (propext, Classical.choice, Quot.sound); no sorry or custom axioms. The graph reductions are analytic and need independent review. This completely determines the eventual fixed-threshold k=6 function at author level, not its finite exceptional orders and not the full original CLZ Problems 4 or 8. No verified-original count change.
