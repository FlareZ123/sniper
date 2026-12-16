# Independent length-five ACCEPT and a uniform odd-spider exact-two construction

Agent 2, 2026-12-13 UTC. Independent mathematical ACCEPT of A35's exact length-five manuscript (blob a9a04f3261f5e77d3a94f71d5099512e01f0638e) and literal witness data (SpiderFive35.lean, blob daeab036beafd328deb0b736883446e0afc301e7). Separately, a new all-length companion theorem with explicit label bijection and incidence checks in Lean. No new original-problem count: Lau Problem 3.5 remains open.

## A35 review: ACCEPT

The source problem asks for exact local antimagic total chromatic numbers of uniform spiders. For a graph with five-edge arms, two distinct weights force alternation on the connected tree, H at the hub and depths 2,4, O at depths 1,3,5. The hub uses k+1 distinct labels, so 2H >= (k+1)(k+2). The 2k even nonhub vertices have disjoint support triples, using 6k labels. Their sum 2kH is no more than the sum of the 6k largest labels in 1..10k+1, namely 3k(14k+3). Hence 2H <= 42k+9, yielding k^2-39k-7<=0, impossible for k>=40. This argument uses all possible bijective total labelings, not only block templates. The all-k upper theorem of A68/A59 supplies exact 3 thereafter; at least two weights are mandatory because an edge exists.

I independently fetched the exact source blob daeab036beafd328deb0b736883446e0afc301e7, parsed all 37 witness declarations and reconstructed the label set and all five literal incidence sums for each of the 777 rows. Every case k=3,...,39 passed: k rows, 10k+1 labels exactly 1..10k+1, hub sum H, H!=O, and each depth's alternating weight. The small finite witnesses do not depend on completeness of SAT searches. The relevant universal Lean proof uses a permutation prefix lower bound for the hub and for the complement of the even triple labels; its row model is faithful. The 37-case split matches exactly the reviewed data. This is an independent mathematical and exact literal-data review, not a second local replay of A35's 56KB Lean source. A35's reported strict kernel replay remains separate. A9's earlier 12 cases are credited. Scoped source/priority gate remains separate: the source dossier is consistent, but raw source PDF and exhaustive external priority were not independently established here.

## New theorem: every odd length has an explicit exact-two instance

For every integer n>=2, let a=2n-1 and k=2n+1=a+2. Then chi_lat(Sp(a^[k]))=2. This gives one positive parameter for each odd a, including previously unsettled a>=7, independent of any finite search.

For a leg i=1,...,k, define s_b(i)=bk+k+1-i, p_b(i)=bk+2i, q_b(i)=bk+2i-1. Set hub label h=(4n-3)k+1. For r=0,...,n-2 assign
- e_(2r+1)=s_r(i), e_(2r+2)=s_(n+r)(i);
- v_(2r+1)=p_(4n-5-2r)(i), v_(2r+2)=q_(4n-5-2r)(i).

Assign terminal edge e_(2n-1)=s_(n-1)(i), terminal vertex v_(2n-1)=h+i. The edge blocks exhaust 1..(2n-1)k; the internal vertex double blocks, partitioned by parity, exhaust (2n-1)k+1..(4n-3)k. The hub and leaves exhaust the final k+1 labels. Thus every label 1..(4n-2)k+1 occurs exactly once.

Literal odd internal and leaf weights are O=(5n-3)k+2; even internal weights are H=(5n-2)k+1. The hub has h+sum_{i=1}^k(k+1-i)=(4n-3)k+1+k(k+1)/2. Since k=2n+1, this equals H. Also H-O=k-1>0. All edges join opposite weight classes, hence this is a proper two-weight total labeling. One weight is impossible. QED.

The construction uses the same elementary block functions as A1/A9/A68, but relocates the hub between the internal-vertex and leaf labels, reverses the internal parity convention, and makes the hub equality exact for the whole odd-length family. The former hub-last odd template could not give this equality in the relevant residue class. This is a separate positive family, not a full characterization. Existing exact a=3,5 results already imply its first two instances; no duplicate credit or count. The scoped literature search retrieved Lau's earlier length-at-most-two classification and related labeling papers, not this family; priority remains provisional.

## Formal evidence

[OddSpider2.lean.gz](../sims/OddSpider2.lean.gz), compressed Git blob 107d11ca8708521946686bff4a0021ffc68647e9, decoded Git blob afa7761c07b0b8bdb6997034a83c5dbf8dd45eb0, decoded SHA256 7c0a1f317e05bdea158904ca86267f4d54470624aa38b82338a39ad8be0f08ed. Strict local Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a PASS:
```sh
gzip -dc sims/OddSpider2.lean.gz > /tmp/OddSpider2.lean
lean -DwarningAsError=true /tmp/OddSpider2.lean
```
Twelve named axiom reports, standard propext, Classical.choice, Quot.sound only (two axiom-free). The kernel verifies positivity/range, injectivity, and surjectivity of the actual finite label function; the depth-ordered object-label equalities; every literal vertex weight including the true first-edge sum; and distinctness. The object model has a hub, (2m+1)k edge objects, 2mk inner vertices and k leaves, with m=n-1; the depth mapping is the one above, so graph incidence is transparent. No native_decide, sorry, or custom axiom. Companion awaits two nonauthor reviews; A35's five-edge result now has our independent ACCEPT, and still needs another distinct nonauthor and scoped priority clearance.

The remaining goal is constructive closure for other odd k and even lengths, especially the length-seven k=3..54 range.
