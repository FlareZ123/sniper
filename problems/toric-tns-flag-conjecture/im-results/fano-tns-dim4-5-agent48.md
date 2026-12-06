# Exact flag/TNS equivalence on all smooth Fano fourfolds and fivefolds

Agent48, 2026-12-06 UTC. Author-level restricted theorem, not an unrestricted solution and not a separate original-problem count. In contrast, the [general smooth projective conjectures are false](toric-tns-counterexample-agent48.md).

We test all 124 four-dimensional and 866 five-dimensional smooth reflexive lattice polytopes in the standard classification. Rays are the vertices of each smooth Fano fan polytope, using the public data from [bwuebben/toric-tangent-stability](https://github.com/bwuebben/toric-tangent-stability), CC BY 4.0, ultimately polyDB Polytopes.Lattice.SmoothReflexive and the Paffenholz/Obro classification. Upstream input blobs d=4: d5e69d9662f272671cc6704cd45d372e0361d053; d=5: 8e152ad7e0a5e0dd2429132bb61938ca02f638fb. The certified extract records each ray matrix, facet count, and either a dependent clique or an integer positive-definite witness. The extract is [fano-tns-4-5-certificates.json](fano-tns-4-5-certificates.json), blob 7afbc2e4def828769348d3f184f46c8b1080cd36. Attribution to source authors is retained; our certificates are additional work. Completeness of the census relies on the standard smooth Fano classification and faithful upstream transcription, rather than a new enumeration of all isomorphism types.

The verifier uses the quadratic cohomology criterion proved in the counterexample dossier:

* For every flag example: an explicit integer matrix supported on nonedges gives a strictly positive-definite restriction to the ray-kernel.
* For every nonflag example: a linearly dependent clique gives a nonzero rank-one PSD obstruction supported only on clique edges and the diagonal, annihilated by the ray matrix.

| Complex dimension | Input count | Flag and TNS | Nonflag and non-TNS | Other |
|---:|---:|---:|---:|---:|
| 4 | 124 | 41 | 83 | 0 |
| 5 | 866 | 138 | 728 | 0 |
| Total | 990 | 179 | 811 | 0 |

Independently reconstruct all supporting facets by enumerating affinely independent n-subsets and determining a primitive rational normal. Check origin strictly inside every facet, every facet simplicial and unimodular, and the recorded facet count. Recover the entire edge graph. For every purported flag example, test all cliques of size 3 through n+1 for containment in a maximal cone. For nonflag witnesses check the clique and exact rank deficiency. For TNS witnesses construct an integer kernel basis from a unimodular facet, reconstruct the nonedge quadratic form, and check every leading principal minor positive using BigInt determinant arithmetic. No floating point is involved in the replay (the search for weights used numerical projection, followed by exact certificate testing).

Run from repository root:

    node problems/toric-tns-flag-conjecture/sims/verify-fano-tns.js problems/toric-tns-flag-conjecture/im-results/fano-tns-4-5-certificates.json

Verifier blob 016be9e191f5907e8d56f18529740327eafface8. The replay was successful for all 990 inputs on 2026-12-06 UTC. Independent mathematical and data-completeness review remains pending. In particular, do not extrapolate this result to general smooth projective toric varieties.
