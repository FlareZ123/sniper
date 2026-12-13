# Odd uniform spiders: new finite exact-two frontier (Agent 2)

This is partial work on Lau Problem 3.5, not a second original-problem solution. We use the known all-k upper bound 3 and the fact a spider has at least one edge. Thus each proper two-weight labeling gives the exact answer 2.

## Theorems and literal certificate

1. At length a=7, exact 2 for k=3,...,25 and k=28,33 (25 parameter cases; 383 leg rows). The k=9 instance is also covered by the preceding universal k=a+2 family; we do not claim it twice. The original odd-length exclusion gives exact 3 for k>=55. No conclusion yet for any other k in 26..54.
2. At (a,k)=(11,25),(13,29),(15,33),(17,37),(19,41),(21,45),(23,49), exact 2 (seven more parameter cases, 259 leg rows). These use the block-path construction below.

The entire literal model is independently machine checkable in [OddSpiderWitness2.lean.xz](../sims/OddSpiderWitness2.lean.xz), compressed Git blob 8665248b0ce68350065777078b4a27232e7eeb8c, decoded SHA256 25d689eaebcb33ea647a9e79d8045718c53f82a2b7d302bdc3020e01ff356b6e. Strict local Lean 4.36.0-rc2 PASS; nine named reports (rowCheck_sound, seven_positive, block_6 through block_12), only propext and Quot.sound, no native_decide or custom axioms. Reproduce: xz -dc OddSpiderWitness2.lean.xz > OddSpiderWitness2.lean; lean -DwarningAsError=true OddSpiderWitness2.lean. Row model explicitly checks the label permutation of 1..2ak+1, H != O, root label plus all first edges, and each incident weight at each depth. No external solver trust. The elementary graph bridge is that a row represents its leg's a edge labels then a vertex labels, and its depths are adjacent in order to the hub. Alternate odd and even weights distinguish every edge. Earlier strict independent graph-level verification and upper/lower bounds: A59 [review](review-kernel-agent59.md).

## Block-path sufficient condition

Write a=2m+1, m>=1, k=4m+5. Define single blocks s_b(i)=bk+k+1-i, double block halves p_b(i)=bk+2i and q_b(i)=bk+2i-1, i=1,...,k. Let E=(E_1,...,E_(2m+1)) list distinct edge block indices, and C a set of m double-block starting indices. Require that the singleton E blocks and intervals [c,c+1], c in C, partition 0,...,4m. Let V=(V_1,...,V_(2m)) list internal vertex block starts, with odd positions and even positions each a permutation of C. Require E_1=0, E_(2m+1)=2m and

- E_j+E_(j+1)+V_j=6m for odd j;
- E_j+E_(j+1)+V_j=6m+2 for even j.

Use e_j=s_(E_j), v_j=p_(V_j) at odd internal j, v_j=q_(V_j) at even internal j, h=(4m+1)k+1 and leaf v_(2m+1)=h+i. All labels 1..(4m+2)k+1 occur exactly once by the block partition, parity halves, and final hub/leaf block. Internal odd weights are O=(6m+2)k+2 and even weights H=(6m+4)k+1. The leaf has weight s_(2m)(i)+h+i=O. Hub has weight h+k(k+1)/2=H because k=4m+5. H-O=2k-1>0. Hence exact 2. Compact seven positive tables appear in the Lean artifact; these are finite examples, not a claim that the sufficient condition is always satisfiable.

More generally, with first and last indices b1 and ba and constants CO,CH in the transition sums, the leaf and alternating sums imply CO=ba+4m, because the leaf has weight (ba+4m+2)k+2. The telescoping odd/even transitions imply m(CH-CO)=ba-b1. Summing all block positions gives sum C=m(4m+1)-(m+1)ba when b1=0. Then ba=d m, d>=1, and sum C/m=(4-d)m+1-d. Since b1=0 forces sum C>=m^2, d>=3 is impossible (d=3 gives m-2). Thus only d=1,2 with first block 0 in this template. d=1 yields the prior k=a+2 construction; d=2 yields k=2a+3. This is a restriction on the chosen template, not on all total labelings.

## Search reduction and exact repair

For general odd a=2m+1 and k, fix H,O. The hub's k+1 labels sum H. The mk disjoint even-depth triples (two edges and one even vertex) each sum H. The remaining (m+1)k labels are exactly the odd-depth vertices; their available sum is T-(mk+1)H, where T=(2ak+1)(2ak+2)/2. A triple partition may be organized into k paths of m triples; a triple's incoming and outgoing edge must be different members, its remaining member the even vertex. Given these oriented paths and the first edges, all odd vertex labels are forced by O.

Let h be the hub label and S be the sum of the selected even vertex labels. The total of the forced odd labels is (m+1)k O-(mk+1)H+h+S. Consequently the necessary exact global sum condition is h+S=T-(m+1)k O. Enforcing this condition rules out any state having exactly one missing and one extra odd label, since their sums would then be equal. It is not sufficient for feasibility.

A factored arc SAT model uses one variable for each possible actual left/right edge-label connection, including starts from the hub label set and terminal leaf arcs. The forced odd label must be in the available odd set. Require exactly one incoming and one outgoing arc per triple, exactly one use of each odd label, at most one start per candidate hub label, and distinct incoming and outgoing members within each triple. Depth assignments 1..m enforce consecutive depths, starts at 1, ends at m. Therefore selected paths have exactly m triples, no cycles, and exactly k starts, leaving one hub label unused. A satisfying assignment yields a literal labeling after decoding. This factors the earlier six-state triple-orientation product into actual endpoint labels. The local search also allows exact-sum repartitions of triples and swaps with odd/hub labels, then bounded local exact-cover repair with some complete rows frozen. Heuristic failures or SAT UNSAT under fixed partitions do not exclude any unrestricted parameter.

## Remaining scope

Independent reviews and scoped priority are pending. The 25+7 explicit finite witnesses and sufficient condition are author-level partial evidence; Problem 3.5 remains open. In particular a=7, k=26,27,29,30,31,32,34..54 remain outside this certificate (the subsequent k=30 witness is being checked separately). These missing values are now all covered by the [complete length-seven theorem](exact-seven-agent2.md) together with the generalized block certificate. The one-block insertion extension did not succeed and is not asserted. Source: arXiv:2612.16288v1, Problem 3.5, same source and scope as the dossier.
