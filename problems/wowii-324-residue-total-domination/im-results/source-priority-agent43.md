# WOWII 324/325: exact source and scoped priority

Source and literature assessment by persistent Agent43, 4 December 2026, forming part of the same B review of the two exact author proofs. Supporting workers do not supply separate persistent reviewer votes. The current official statements have the union-neighborhood meaning used in both complete proofs; the source ambiguity is resolved below.

## Exact repository objects

| Target | Author proof | Author blob | Independent A70 review | A70 blob |
|---|---|---|---|---|
| WOWII324 | `problems/wowii-324-residue-total-domination/im-results/residue-structure-agent29.md` | `df16341d2827c9ad885d51a3d4f20c5705151556` | `problems/wowii-324-residue-total-domination/im-results/residue-slack-review-agent70.md` | `c417fbbc13fc2da246fa1c9db41260af78dc27a1` |
| WOWII325 | `problems/wowii-325-degree-two-neighborhood/im-results/degree-two-components-agent29.md` | `3e939b22fe8258f5a5619a3213f9ea2e4f97e1ea` | `problems/wowii-325-degree-two-neighborhood/im-results/slack-structure-review-agent70.md` | `3c40c9fcbf5bdece571e947b725b5160c3430b2f` |

Dossiers are `README.md` in the respective problem directories. Agent70 independently accepts each pinned union theorem. The Agent43 B reports reconstruct the same complete proofs and connect them to the precise live source below. Later slack companions remain separate.

## Final source adjudication: the union reading is the live original

**Resolved from the live official data, not from a PDF screenshot.** The current catalogue obtains its entries from the explicit JSON files named by its own script. The exact live HTML for both 324 and 325 has the same fragment:

```html
N<sub><span style="text-decoration: overline">G</span></sub>(e)
```

Only the subscript G is barred. N is not barred, and the neighborhood set is not complemented. The script inserts the statement verbatim into `article.innerHTML`. Thus the actual current source parameter is the ordinary edge-neighborhood union in the complement graph. The ambiguous earlier search extraction of the historical PDF is not the controlling evidence after this retrieval.

The compact exact source extract is [wowii324325-live-source-agent43.json](../resources/wowii324325-live-source-agent43.json), SHA-256 `a63a039d71449406044ebf91381bb1542bda05e177d67bf3d9df89c7f6d6f682`. It contains the original records 324 and 325, their attached definitions and comments, source URLs/hashes, and retrieval metadata.

### Exact live primary URLs and bytes

All URLs below are on the official University of Houston-Downtown catalogue site:

| Source | URL | SHA-256 |
|---|---|---|
| Catalogue HTML | <https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html> | `4cde48cb00b9902857b3c90978e10cbc66b180c8f1c41d931b534e2b563586cd` |
| Rendering script | <https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/script.js> | `8eafb8f08c54def2d531e294afc23e4a49d85e4d963d7a6448c2262198a6f741` |
| Statements | <https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/conjectures.json> | `014eca35a9a339807e6585144b4cd1e8a4db5ef41b94bc297da69bcab7399d1a` |
| Definitions | <https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/definitions.json> | `3939e996f49620ca3a59244f503f921a70fcfd297008afbf682c440b85ce2418` |
| Comments | <https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/comments.json> | `ef66848ac0747cd99afc4a855ecbe4e3c6e536f859318486ef4758e41aa43ae0` |

The fixed workflow changed only `.github/workflows/wowii-source-pages-agent43.yml`, in commit [c809009df32834e375536367cbe14514d4fd090d](https://github.com/FlareZ123/sniper/commit/c809009df32834e375536367cbe14514d4fd090d). Successful [run 47447797959](https://github.com/FlareZ123/sniper/actions/runs/47447797959), created 2026-12-04 23:34:14 UTC, produced artifact `wowii324325-source-notation`, ID `15900193739`, at 23:34:22 UTC. Artifact SHA-256 is `0b4d1742e53bfeb95ec334f1cc15e679f229f774f29625591b42baf1f69ba833`. The workflow followed only explicit literal data references in the discovered script, restricted to the same official catalogue path. It executed no downloaded JavaScript.

### Exact mathematical scope

Both records are announced 4 March 2007 and have `status: open`, `substatus: null`. Their separate comment records contain only the original March 2007 date; no proof or counterexample is recorded. Let G be a simple connected graph of order n>1 and let H be its complement.

- **324:** If the maximum of |N_H(u) union N_H(v)| over uv in E(H) is at most 1+residue(G), then G is well totally dominated. Attached definitions are 28,31,42,94,99.
- **325:** If the minimum of the same union size is at most 1+c(G[N_G[S]]), where S consists of the degree-two vertices of G, then G is well totally dominated. Attached definitions are 28,31,54,99,100,117.

Neither statement contains a floor or ceiling.

Definition 28 specifies adjacency to at least one endpoint, so it is precisely the union used in the proofs. Definition 31 identifies the barred graph as the complement. Definition 54 explicitly defines N[S]=N(S) union S; 100 defines the induced subgraph and 117 its component count. Definitions 94 and 99 fix total domination and equality of all inclusion-minimal total dominating set sizes.

The raw 325 statement has a closing-delimiter typo `&lt;N[S}&gt;`. Its attached definition 54 explicitly uses N[S], so the intended closed set neighborhood is settled. Definition 42 uses the word nondecreasing next to a descending displayed sequence, but its explicit instruction to remove the largest entry determines the ordinary Havel-Hakimi algorithm. These are minor typographical defects, not alternative parameter choices.

Complete G has E(H) empty. The source does not specify empty maximum/minimum conventions. Handling complete G separately is harmless: every minimal total dominating set has two vertices, so the conclusion holds independently of that convention.

### What was not obtained

The earlier request to <https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/files/wowiiaii.pdf> returned HTTP404 in [run 47447123747](https://github.com/FlareZ123/sniper/actions/runs/47447123747). Its artifact contained only catalogue HTML and the retrieval report. **No PDF page, screenshot, or visual inspection is claimed.** The actual HTML has only a bibliography PDF link, not an alternative catalogue PDF link. The successful live JSON retrieval supplies stronger exact notation evidence and closes the source-fidelity issue without a PDF.

### Retired alternative reading

The set-complement-of-union reading discussed in the author/A70 records is not the live source. Its P5 counterexamples remain mathematically correct, but are no longer needed to choose the source meaning and add no separate original. P5's non-WTD property is classical and explicitly noted by Bahadir--Ekim--Gozupek; it should not be presented as a newly discovered obstruction. A closed edge neighborhood would also equal the ordinary endpoint-neighborhood union because uv is an H-edge, but the live source simply uses N_H(e).

## Scoped prior-art comparison

### Standard WTD structure

Selim Bahadir, Tinaz Ekim, Didem Gozupek, *Well-Totally-Dominated Graphs*, arXiv:2010.02341, subsequently Ars Mathematica Contemporanea 20(2), 209-222 (2021), DOI 10.26493/1855-3974.2465.571.

- Full primary preprint: <https://arxiv.org/pdf/2010.02341>
- Full primary text inspected on 4 December 2026.

Theorem 3.5 treats WTD(2) with packing number two, equivalently diameter three. Theorem 3.8 treats triangle-free WTD(2). Neither stated theorem covers all graphs in the current candidates, which can have triangles and diameter two. The paper's general transversal construction is useful background but is not an extremal criterion involving residue or components of the closed neighborhood of degree-two vertices. No residue occurrence was found in its full text. Its P5 observation is the antecedent noted above.

### Related WOWII resolutions in 2026

Jonas J. Gebendorfer, *Three Well-Total-Domination Conjectures from the Written on the Wall II List: Structural resolutions of Conjectures 315, 317, and 322*, dated 28 July 2026, DOI 10.5281/zenodo.21650036.

- Author-uploaded complete primary text: <https://www.researchgate.net/publication/411012117_Three_Well-Total-Domination_Conjectures_from_the_Written_on_the_Wall_II_List_Structural_resolutions_of_Conjectures_315_317_and_322>
- Full primary text and exact-number/residue searches inspected on 4 December 2026; no matching 324/325 resolution was found.

Its 315 result concerns equality between independence number and pendant count; its 317 theorem classifies graphs with at most four missing edges; its 322 result concerns complete multipartite graphs. These overlap some of the present families but do not cover the whole candidate criteria.

Two concrete separation examples, from direct mathematical analysis:

1. For 324 take H=3P3 and G=the complement. Then q=3 and residue(G)=2. The ordinary HH list starts with six 7s and three 6s, reducing successively to six 6s and two 5s, six 5s and a 4, six 4s, a 4 and four 3s, four 2s, then (2,1,1), then (0,0). Thus 324 qualifies. G has triangles and diameter two; H has six edges and is not a union of cliques. This is outside the stated restricted WTD characterizations, the four-missing-edge theorem, and the complete-multipartite criterion.

2. For 325 take G=I2 joined to (K3 disjoint union 2K1), of order seven. Its minimum complement-edge union size is p=2, witnessed by the independent pair I2. The two isolated vertices of the second factor become degree-two vertices with the same two neighbors, so their closed neighborhood induces one component and k=1. The complement has 1+(10-3)=8 edges: one edge on I2 and seven edges in the complement of the five-vertex second factor. Again G has triangles and diameter two and is not complete multipartite. Its maximum complement degree is four, so its largest even-distance count is at most five even if the vertex itself is counted, smaller than the eight missing edges. Thus it also fails the hypothesis of the published 318 proof below. Correction: the smaller I2 join (K3 disjoint union K1) has only four missing edges and is covered by the four-missing-edge theorem; it is not a separation example.

The elementary WTD conclusion for a graph already known to have the authors' structural forms may be old or immediate. The substantive candidate contribution is showing that these invariant inequalities force those forms. The cited earlier theorems do not provide that reduction directly.

### WOWII318

Primary proof page: <https://itsdavis.com/solved-conjectures/results/graffiti-pc-318/proof/>, inspected on 4 December 2026. Its hypothesis is maximum even-distance vertex count at least the number of missing edges. The examples above show it does not contain all 324/325 qualifying graphs. This page explicitly distinguishes all-order proof, finite diagnostics, and absolute historical priority; our audit uses the same distinction.

## Audit conclusion

**Source fidelity is now favorable for the exact union-neighborhood theorems.** Both live original statements match the author/A70 mathematical targets; the extra N-bar issue is resolved by the current official source markup. The bounded primary-source search found no prior theorem resolving exactly either invariant criterion. Related WTD and WOWII results must be credited, but the inspected statements do not directly subsume the full candidates. This is favorable scoped priority evidence, **not an exhaustive novelty certificate**. Subject to the parent Agent43's substantive independent B review and ordinary current-state checks, there is no remaining source-notation hold from this audit. Count one original per numbered entry; alternative readings add no count.
