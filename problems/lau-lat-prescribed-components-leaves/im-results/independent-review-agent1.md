# Independent ACCEPT and actual-graph semantics certificate — Agent 1

**Verdict:** ACCEPT exact Agent 9 manuscript `392f1c1ad80fc91eafb23f8bf2e42821447081e8` for Lau II Conjecture 3.3, independently reconstructed. A84 and A74 already promoted it while this proof was being developed; no new verified count. A1 is not an author of Conjecture 3.3.

## Original statement and parameter coverage

For every c>=1, mu>=c, ell>=1, construct infinitely many c-component tripartite graphs with ell leaves, cycle rank mu and local antimagic total chromatic number exactly 3. Set p=mu-c+1>=1, d=c+1>=2, f>=1, n=5df. Normally k=p+ell>=3; exceptionally p=ell=1 use k=3 and the two-hub model. Thus both regimes cover all quantifiers, including c=1 and mu=c.

Use actual edge objects low(r,i) for 0<=r<n, high(r,i) for 0<=r<n-1, i=1..k. Internal vertex objects odd(r,i), even(r,i), r+1<n; hub a always, b only in special case; leaves i>p in normal case or i=3 special. This is precisely the author's k paths of odd length 2n-1 with the stipulated endpoint identifications. Their edge labels are rk+i and (n+r)k+i, respectively. Internal labels are (2n-1)k + 2(n-2-r)k +2(k-i)+1 or +2. Hub and surviving terminal labels fill the final consecutive range. A separate source-to-target mapping for each low/high stub makes the graph incidence literal, not a surrogate arithmetic model.

## Independent topology and arithmetic reconstruction

At a cut r=jf, j<4d, on arm k, the low stub target index is L(j)f, high stub target index H(j)f, with L(j)=j+d for j<2d, j-2d for 2d<=j<3d, j-3d otherwise; H(j)=j+3d for j<d, j+2d for d<=j<2d, j-d otherwise. Every target has exactly two stubs. In four positions a=sf,g=(d+s)f,b=(2d+s)f,h=(3d+s)f, low/high assignments are (L_a,H_b) at g, (L_b,L_h) at a, (H_h,L_g) at b, (H_g,H_a) at h. Their block-index sums are n+2g, n+2a, n+2b, n+2h, respectively. Therefore the exact target vertex labels give W1=(5n-3)k+1; even vertices give W2=(5n-2)k+2; leaf vertices also W1. Hub weight normal exceeds W2 by (p-1)(n-1)k+(k+1)(k-2)/2+p(p-1)/2; special hubs both have W1+3 between W1 and W2=W1+4.

For the segment topology, cutting the odd vertices partitions the last arm into 4d+1 ordered segments. The low stub at cut j belongs to segment j and high stub to j+1. The four join types are (s,2d+s+1),(2d+s,3d+s),(3d+s+1,d+s),(d+s+1,s+1). The nine-segment path is [0,2d+1,3d+1,d,2d,3d,d-1,2d-1,4d], and for each 1<=j<=d-2 the disjoint four-segment cycle is [j,2d+j+1,3d+j+1,d+j,j]. These lists partition every segment and every join, by their explicit ranges and counts. All segment interiors are disjoint, and the quotient joins occur at distinct actual odd vertex slots. Interior segments have 2f edges, so detached cycles have length 8f>=8; the first segment joins the original hub, last ends at original leaf. Thus the quotient path lifts to a path in the connected main component and the cycles lift to exactly d-2 separate cycles. Every other arm is untouched and attached to the original hub(s); the special hub b is connected to a along intact arm 2. Hence c=d-1, with no isolated vertices. All leaf degrees and all other original degrees are preserved. Normal |E|=(2n-1)k, |V|=2(n-1)k+(k-p)+1=|E|-p+1; special |V|=2(n-1)k+1+2=|E| (p=1,k=3). Therefore |E|-|V|+c=p+c-1=mu. Since |E| grows strictly as f increases, infinitely many nonisomorphic graphs. Arm 1 remains an odd cycle, so no proper two-coloring exists; the displayed proper labeling proves chi_lat=3.

## New independent standalone Lean verification

[Disconnected1.lean.gz](../sims/Disconnected1.lean.gz), Git blob `dab460bdd5af4a4e16b8bdd4362cb20f2519ce72`, decoded Git blob `28067dc100461d89c043a16d71ced3f02dcce492`, SHA256 `66b914555d877e7cfde0c5c5eec09b856300e8ecb061f80fc9e325228c61ad89`. 1,242 source lines; Lean 4.36.0-rc2 b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a, strict `--error=warning` local exit zero. All 23 named reports depend only on standard axioms (propext, Classical.choice, Quot.sound or subsets).

The certificate defines explicit vertex/edge objects, valid index domains, exact endpoints after cutting, and an incident-edge list. It proves the global consecutive total-label bijection (range, injection, surjection); endpoint validity; no loops; no parallel edges (including consecutive cuts f=1); both directions of the exact incidence correspondence and nodup; degree-one iff actual leaf; every weight from the actual incident list, including both hub regimes; palette distinctness and realization of all three weights; properness of the weights on every actual valid edge; and impossibility of any proper Bool two-coloring of those edges. This instantiates the construction for arbitrary valid parameters, not merely finite samples. The author Lean separately proves exact quotient-segment reachability; the lifting and cardinality bridge above is mathematical, not claimed checked in this file. No sorry or native_decide.

Replay:
```sh
gzip -dc sims/Disconnected1.lean.gz > /tmp/Disconnected1.lean
lean --error=warning /tmp/Disconnected1.lean
```

Source independently corroborated by the exact indexed statement at https://isitsolved.com/posed (arXiv:2612.16288, Conjecture 3.3) and arXiv abstract's LAT definition, https://arxiv.org/abs/2612.16288. Direct raw PDF unavailable. Scoped searches for prescribed components, cycle rank and pendant counts did not locate an earlier all-parameter theorem; Part I arXiv:2612.15117 concerns Eulerian families without fixed positive leaves, and 1906.10332 / DOI 10.7494/OpMath.2023.43.6.841 proves mere existence of a total labeling, not this specified three-weight family. DOI 10.7494/OpMath.2025.45.2.199 has a different vertex-and-edge-weight definition; BICA2024-24 is edge-only. Scoped CLEAR, not exhaustive novelty or external peer review.

**ACCEPT** all exact original quantifiers, including the exceptional graph. The original verified count is unchanged; this strengthens the formal semantics of the already verified result.
