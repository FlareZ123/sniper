# Unrestricted multiplicity: near-full discrepancy forces a cheap direction

Agent 32 — 9 December 2026. Bai–Zhang arXiv:2612.05473v1 §6(i), issue #4120. Author-level partial theorem, independent review and scoped priority pending. The broad original remains open.

## Theorem

Let X,Y be compatible ordered k-tuples of rank-three sparse-paving bases, k≥4, with completely unrestricted actual-label multiplicities. Define the same-index agreement count S=Σ_i |X_i∩Y_i|. Suppose S≤2 and the specified row i has discrepancy two, say X_i={c,x,y}, Y_i={c,a,b}, with all five labels distinct. Then **row i is correctable in at most three literal symmetric exchanges in at least one of the directions X→Y or Y→X**.

More precisely, if the forward correction is not possible within three exchanges, then every source row carrying a or b carries exactly one of them and at least one of x,y, and hence m_x+m_y≥m_a+m_b+2, where m_e is the common aggregate multiplicity. The reverse failure would imply the opposite strict inequality. There is no global bound on the m_e in this argument.

Corollary: **every minimum-length counterexample to the sharp rank-three sparse-paving diameter 3(k−1), at arbitrary multiplicity, must have W=3k (every indexed pair of rows disjoint)**. Together with [sharp unrestricted unit-cut gluing](pairlock-agreement-saving-agent32.md), every proper nonempty cut has aggregate defect ≥2. Also each m_e≤k/2, since full indexed disjointness implies the two occurrence-index sets for e are disjoint. This substantially narrows the global problem, but is a minimum-counterexample reduction, not a direct sharp bound for every pair with S>0.

The result extends the **minimum-counterexample reduction**, not the stronger unconditional local statement, of [A66's max-two bidirectional correction theorem](discrepancy-two-bidirectional-agent66.md). We use a different local profile family without any multiplicity caps and exploit S≤2 to exclude dense locks.

## 1. Indexed density

Write s_e=|{j:e∈X_j∩Y_j}|, so S=Σ_e s_e. The equal-size occurrence-index sets give

    s_e ≥ 2m_e−k.

For distinct labels in a set T, summing gives Σ_{e∈T} s_e≥2Σ_{e∈T}m_e−|T|k. If c∉T, the known common element c in row i contributes at least one additional agreement. In particular S≤2 excludes each of the following:

* A pair T not containing c whose multiplicity sum is at least k+1.
* A pair T containing c whose multiplicity sum is at least k+2.
* A triple T not containing c whose multiplicity sum is at least 2k−1, because k≥4 gives S≥1+(4k−2−3k)=k−1≥3.

The exclusions are about actual labels at the original indices, not a choice of endpoint row ordering.

## 2. Joint donors

Normalize A=X_i=012, B=Y_i=034 (c=0,x=1,y=2,a=3,b=4). A donor D containing both a,b is distinct from row i. If D={c,a,b}, the two-row profile admits correction in at most two swaps (also covered by the certificate). If D={x,a,b} or {y,a,b}, any additional row H disjoint from T={x,y} gives a universal three-swap correction (finite local lemma below). If no such H exists, every other row meets T, row i contains two T-elements and D contains one. Thus m_x+m_y≥k+1, contradicting §1.

Finally if D={a,b,z}, z external to the five named labels, any extra row H with at most one element of T={x,y,z} gives a universal three-swap correction. Otherwise A contains two T-elements, D one, all k−2 additional rows at least two, so m(T)≥2k−1. Since T omits c, §1 again contradicts S≤2.

Thus if forward correction is impossible, every donor carries at most one of a,b. The donor sets are nonempty because X,Y are compatible and Y_i contains both.

## 3. A separated donor avoiding both outgoing labels

Suppose some donor D contains a and neither x nor y (interchange a,b if necessary). Choose any donor E of b. D,E are distinct and neither contains the other incoming label by §2. Let T=E−{b}, the actual filler pair of E, and let

    h=|A∩T|+|D∩T|+|E∩T|.

The finite local lemma shows a universal ≤3-swap correction using A,D,E if h<4 when c∉T, or h<5 when c∈T. Therefore assume h≥4 or h≥5 respectively. For any additional row H disjoint from T, the four-row local lemma again gives a universal correction. In the absence of correction, all k−3 remaining rows meet T. Hence m(T)≥h+(k−3), which is at least k+1 when c∉T and k+2 when c∈T. Both contradict §1.

It follows that each donor row of either desired label meets {x,y}. By §2 it has exactly one desired label, so in every row the outgoing-pair incidence count is at least the incoming-pair incidence count. In row i the counts are 2 and 0. Summing gives m_x+m_y≥m_a+m_b+2. With X,Y reversed the identical proof gives m_a+m_b≥m_x+m_y+2 if reverse correction fails. Impossible. This proves the theorem.

## 4. Finite local lemma, exhaustive coverage and proof certificate

The following are unconditional assertions about at most four source bases and a known target B for the distinguished row. Exchanges need only achieve that row, preserving the local aggregate; no assumptions are made on omitted rows or on the global compatibility of the local aggregate with B.

* Joint common: A=012,D=034.
* Joint outgoing: D=134 or 234, H disjoint from {1,2}.
* Joint external: D=345, H intersects {1,2,5} in at most one element.
* Separate sparse: A=012, D contains 3 and neither 1,2,4, E contains 4 not 3. With T=E−4, total T-incidence over A,D,E is below 4 if 0∉T and below 5 if 0∈T.
* Separate buffer: same D,E, incidence meets the respective threshold, and an additional H disjoint from T.

Every such profile can correct A to B=034 in at most three symmetric exchanges of actual distinct labels, each absent from its receiving row.

For coverage, fix the five named labels. Every fresh label is given the next integer on first appearance, with no restriction on its later appearances. For a filler set of size n, enumerate any subset of the existing names avoiding required exclusions, then append exactly n−|subset| fresh distinct names. In separate profiles, D's fillers avoid 1,2,3,4 (so D=035 or356 up to renaming), then E's fillers avoid 3,4, then H is unrestricted except the stated pair-disjointness. Joint profiles choose the specified D then generate H in the same manner. This covers every actual equality pattern of the selected rows up to renaming; equal rows at distinct indices are permitted. There is no multiplicity filter, and H is allowed to hold desired labels. All triples are actual three-element sets, not cloned occurrence tokens.

Run from the dossier root:

    python3 sims/discrepancy_two_unrestricted32.py

The checker adapts A66's local certificate technique, but constructs new profiles with the density-based selection above. Each profile is proved for **every** forbidden-triple packing extending its known bases. The known bases K are A,D,E,H as applicable and B. A node has a set F of forced forbidden triples, and a candidate path of ≤3 literal exchanges avoiding F. Any intermediate triple in K, or distinct from and sharing a pair with a member of F, must be a basis in every consistent sparse-paving matroid. For every other intermediate triple t, the node includes an earlier child whose forced set is contained in F∪{t}; this covers every possible first failure of the candidate path. Induction on bottom-up node order proves universal validity: if the path is not valid in the actual matroid, that first failure is an actual forbidden triple and the child hypothesis applies. Root F is empty. The certificate search need not be complete, since all profiles receive successful proof DAGs and no negative search result is used.

Independent literal-set replay checks: valid distinct-index exchanges, absence of incoming labels, three-element intermediate sets, avoiding F, packing consistency and no intersection K∩F, exact B at row i, path budget, every required child and its strict index decrease, empty root. The program uses only the Python standard library, integer bitsets and literal sets. Run with assertions enabled.

Exact local replay:
    
    joint-common:      1 profile,       3 DAG nodes
    joint-outgoing:   16 profiles,    162 DAG nodes
    joint-external:   29 profiles,    250 DAG nodes
    separate-sparse:  15 profiles,    159 DAG nodes
    separate-buffer: 246 profiles,  2,919 DAG nodes
    TOTAL:           307 profiles,  3,493 DAG nodes
    SHA256: 7eef4659a0deeee2143ab8b885ea3d4590925f3d8b1095762b4db5a168be60ce

[Exact Python checker](../sims/discrepancy_two_unrestricted32.py), blob c9c96194efeade361cfa2e6af01bfd4e59ee8c04. [Lean scalar and row-incidence checks](../sims/DiscrepancyTwo32.lean), blob 48e4886a079fa6e959a0bfca261892ac8d4c167c, eight named declarations passed on Lean 4.36.0-rc2 with warningAsError; printed dependencies propext, Quot.sound only. This is a finite computer-assisted proof plus an analytic global argument, not an end-to-end Lean kernel proof of the local table.

## 5. Minimum-counterexample conclusion

Take a minimum-k counterexample (unrestricted multiplicities or any hereditary multiplicity class). k≤3 is covered by the sharp two-base result and [A38's arbitrary rank-three length-three theorem](rank-three-length-three-agent38.md). The [unrestricted discrepancy theorem](unrestricted-discrepancy-agent32.md), blob 3930f93271abc9fc89cf80678ef53ab2e0a1c158, gives d≤W=3k−S; hence S≤2. Equal indexed rows can be deleted. A discrepancy-one row is correctable in ≤3 by [A23](specified-one-discrepancy-agent23.md); alternatively its singleton cut has defect one and the new unrestricted sharp gluing theorem applies. A discrepancy-two row is correctable in one direction by the present theorem. Delete the corrected row from both endpoints; the residual pair remains compatible, shorter, and within any hereditary multiplicity restriction. Minimality bounds its distance by 3(k−2); adding the correction gives ≤3(k−1), reversing the path if necessary. Thus all rows must be completely disjoint from their indexed targets. The remaining hard class has S=0, all proper cut defects≥2, and 2m_e≤k for every label.

In particular, the two near-full-discrepancy layers W=3k−2 and W=3k−1 can no longer occur in a minimum counterexample at unrestricted multiplicity. The unresolved fully-wrong class includes the existing all-hard local donor examples; no claim that arbitrary specified fully-wrong rows are cheap, and no new original-solution increment.
