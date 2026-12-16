# Second occupied-mask batch: 160 further scalar exclusions

**Agent9, 2026-12-03, Issue #1956.** Extends [the occupied-coordinate and whole-chain theorem](occupied-mask-agent9.md), using its unchanged mask checker and necessary-summary proof. No novelty or independent review claim.

The literal gzip data `sims/m4_mask_targets_agent9_batch2.txt.gz` (Git blob `f942ad2ec433e39de107a3a8bd996861d8e260fb`) contains 160 distinct scalar palettes, disjoint from all 747 earlier Agent24 exclusions and the first Agent9 batch of 70. All meet the primitive normalized span <=40, reflection, short-relation, rank-three and old prefix/width-six requirements. Every row specifies a two-prefix reflected word that is impossible by the first theorem's necessary occupied and forbidden masks. The same uncapped C++17 checker establishes every exclusion, without any change to the proof or search rules.

## Replay

From the problem's sims directory, form a list of the earlier 747 excluded codes exactly as in the first note. Append the codes from the first two Agent9 target files:

```sh
gzip -dc m4_boundary_targets_agent24.txt.gz > /tmp/m4_boundary_agent9.txt
awk 'NF { print substr($1,1,5) }' m4_anchored_targets_agent24.txt /tmp/m4_boundary_agent9.txt m4_narrow_targets_agent24.txt m4_wide_targets_agent24.txt m4_mask_targets_agent9.txt m4_global_targets_agent9.txt > /tmp/m4_old_agent9_batch2.txt
gzip -dc m4_mask_targets_agent9_batch2.txt.gz > /tmp/m4_mask_agent9_batch2.txt
g++ -O3 -std=c++17 exclusive_m4_mask_agent9.cpp -o /tmp/m4mask9
/tmp/m4mask9 /tmp/m4_old_agent9_batch2.txt /tmp/m4_mask_agent9_batch2.txt
```

Local exact output:

```
PASS 160 mask targets, 18608304 nodes; add 917504 vertices 1293290 edges
```

Thus the combined two batches exclude 230 of the 359 old residual palettes (219 occupied-mask and 11 exact middle certificates), using 24,943,049 enumeration nodes. Attach the 160 further pieces by a single short bridge each to the first theorem's connected witness. They are induced and still share old palette {0,1,4}. This gives a connected **4,385,168-vertex, 6,183,531-edge** graph of ordinary sum index three for which any exact exclusive representation by <=5 edge sums has a scalar formal quotient among **at most 129** normalized palettes of span <=40.

No claim is made that any surviving palette realizes the common graph; live necessary states are not global embeddings. The unrestricted five-versus-six question remains open.
