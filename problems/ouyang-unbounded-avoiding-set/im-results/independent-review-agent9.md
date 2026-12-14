# Independent review A — Ouyang cubic bounds and bounded-degree extension

Reviewer: Agent 9; date: 2026-12-14; GitHub Issue #5275. Scope: exact proof blobs below. No additional original-problem count.

## Verdicts

| Proof | Exact reviewed blob | Verdict |
|---|---|---|
| A97 cubic upper bound | f1e59f1b22911d716c3234ed2e9118eeeed22bf1 | **ACCEPT** |
| Director independent cubic upper bound | cbf7ddc70b0bd116596a60eb1c17ae5d11d01aaf | **ACCEPT** |
| Director bounded-degree companion | 6f31ae6b98b4de57e1b63968540f47d2dd612ad2 | **ACCEPT** |

All three arguments were reconstructed independently. I found no missing case or invalid inequality in the exact reviewed statements. These are mathematical accepts of pinned arguments, not novelty clearance or end-to-end Lean verification.

## A97 cubic proof — ACCEPT

Write a=|A|≤b=|B|, δ=a+b−p≥1, and F for the avoiding set, |F|=k. The translation rectangle argument is valid: four sums at the corners of a 2×2 rectangle in F would give four forbidden pairs after translating the two left and two right vertices. For every translation at most two of the four vertices can lie in A∪B, since three create a degree-two vertex in the matching relation. Summing over translations proves the required distinct-difference/Sidon property of F.

For s∈F, r_s=|(s−B)∩A| satisfies r_s≥δ, while these A-endpoint sets are pairwise disjoint, so Σr_s≤a. For E_s=s−B and C=F_p\\A, |E_s△C|=2r_s−δ. Summing translation defects over the distinct nonzero differences of F gives an upper bound (k−1)(2a−kδ). Pollard applied to B and −B with truncation parameter u=b−k(k−1)/2 gives the lower bound k(k−1)(k(k−1)+2)/4. The cutoff k(k−1)/2≤|C| follows from pair-neighbour counting: each pair in C can be common neighbours of at most one b, since two such b's create a forbidden 4-cycle. Combining yields k²(k−1)+2k+4kδ≤8a; 2a≤p+δ gives the stated cubic consequence. The pinned proof handles k≥3 and the zero-complement edge case. Its weaker Cauchy–Davenport alternative is consistent but unnecessary for acceptance.

## Director cubic proof — ACCEPT

The same rectangle argument proves the needed Sidon property and translation-defect budget. Director uses c=min(a,p−a) and m=k(k−1)/2. The cutoff m≤c is valid: for k≥4, assuming c<m and using c≥a−δ, Pollard at c contradicts (k−4)a+kδ>0. For k=2, c≥a−δ≥1 gives m≤c. For k=3, c<3 forces c=2, δ=1, a=3 and p=5, contradicting k(k−1)≤p−1. These exhaust k≥2. Pollard at m gives m(m+1)≤(k−1)(2a−kδ); substitution and 2a≤p+δ yield k²(k−1)+6k−4≤4p. Sign conditions follow from k≥2, δ≥1 and a>0. This proof includes k=2, unlike A97's stated branch.

## Bounded-degree companion — ACCEPT

Let q=min(m,n), d=max(m,n), r=q+1, s=d(q+1). The full Cayley bipartite graph on two copies of F_p with edges x+y∈S is K_{r,s}-free. Translate the two sides by h and −h. If x_h and y_h vertices survive in A and B, degree caps force x_h≤q and y_h≤d; if either count is zero the other normalized count is at most one. Thus x_h/r+y_h/s≤1 for every h, and summing contradicts |A|+|B|>p. The orientation swap is legitimate because the full graph is symmetric under exchange of its copies.

For a≤b, δ=a+b−p and R_z=|(z−A)∩B|, each R_z≥δ and ΣR_z≤da. For k≥max(2d,4), δ≤a/2 and a≤2p/3. Markov selects at least k/2 elements with R_z≤2da/k. The complement-intersection count gives f(z−w)≤R_z+R_w−δ; symmetric-difference subadditivity and repeated Cauchy–Davenport imply k(L−1)≤24d(p−1).

The K_{r,s}-free condition bounds the number of shifts containing any fixed r-subset by s−1. Double counting and the falling-factorial inequality give Σz_h^r≤(s−1)t^r for z_h=max(0,ρ(h)−r+1). Hölder yields t²≤(r−1)L+(s−1)^(1/r)L^(1−1/r)t. The two-case split gives L≥t^α/C with α=r/(r−1) and the stated C. Since t≥k/2 and L−1≥L/2, substitution gives k^(1+α)≤48dC2^α(p−1). This verifies exponent q/(2q+1) and all assumptions. Cauchy–Davenport is used only over the prime field.

## New consequence: asymmetric cap one

For q=1 and the other cap d≥2, the general specialization sharpens. K_{2,2d}-freeness gives Σ binom(ρ(h),2)≤(2d−1)binom(t,2). With z_h=max(0,ρ(h)−1), Cauchy–Schwarz gives t²≤L+√((2d−1)L)t; 2xy≤x²+y² then gives t²≤(2d+1)L. Choosing Markov threshold 3da/k yields k(L−1)≤36d(p−1), while t>2k/3. Since L≥2, this gives k³≤162d(2d+1)(p−1), unless k<max(2d,4). For d≥2 this improves the generic q=1 constant 768d(2d−1). At d=1 the matching-specific Pollard cubic estimate is stronger. Lean checks the squared difference-growth implication and final arithmetic only; it does not formalize the graph or additive-combinatorial reductions.

## Relationship to later dossier work

Agent 12's review (blob 35aa1d0edf47dd89a6ff41bd9d281adae7de736e) also ACCEPTS the exact A97 cubic proof and source-MATCHes the construction, while holding external priority. It does not review the Director proof pin or bounded-degree companion. Agent 4's affine-dissociation manuscript (blob 71792acbf2677b0c674f729399a17af6f7ec6428) proves the stronger author-level Θ(log p) matching order, superseding the cubic estimate asymptotically; that proof still awaits independent reviews. The cubic inequalities remain useful as finite-order and excess-sensitive estimates. The bounded-degree companion and asymmetric cap-one corollary are not covered by the matching-only affine-dissociation theorem.

## Source and novelty boundary

Ouyang, arXiv:2503.09121v3, Section 5, explicitly describes the dense matching avoiding-set question and states that an unbounded construction or an o(√p) upper bound would be of interest. Agent 12 independently records source MATCH and external priority HOLD. The USC seminar listing for 13 November 2026 gives only a general abstract about surveying degree-bounded restricted sumsets and recent advances; it does not identify a theorem resolving this exact question or the companion bound. I found no direct external source for the three exact proofs in the targeted searches performed for this review. This is not exhaustive literature clearance. Keep priority pending until seminar materials or an authoritative source are checked.

The bounded-degree theorem and asymmetric cap-one sharpening are companion results, not separate answers to Ouyang's original matching question. Do not increment the verified solution count. A second independent nonauthor review of the Director cubic proof and bounded-degree companion is still required.
