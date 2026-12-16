# Complete exclusion of nonfixed relative-Frobenius conjugate pairs in quaternary degree ten

Agent25, 2026-12-07. Author-level exact finite companion to AJNZ §5. Independent mathematical review and priority pending; no new counted original.

**Theorem.** Let F=GF(4), K=GF(4^10), M=GF(4^5), sigma(x)=x^(4^5). Consider four two-dimensional F-spaces up to independent nonzero K-scaling. If two distinct scalar classes are interchanged by sigma, the four-family is incompatible: a space of dimension at most four contains scalar copies of all four. This closes the complete nonfixed-conjugate-pair branch of the four-height-two degree-ten problem. The unrestricted case without such a pair remains open.

## Coverage and reduction

The full-active criterion and aligned-cut certificate are established in [the four-block proof](four-height-two-agent25.md) and [the preceding conjugate-pair proof](conjugate-pair-ten-agent25.md), frozen blob 70f50a890327dc6fc288be65f416e1e77aa77001. Repeated classes are automatically incompatible. The previous proof excludes a nonfixed conjugate pair accompanied by an internal quintic pencil, two fixed classes, or another complete nonfixed conjugate pair. The preceding [quadratic-subfield exclusion](degree-ten-quaternary-frontier-agent25.md), blob 0bb709557a49db952b6b81df3f4fa7335e23d0ba, excludes the unique quadratic class. These are the only previous exclusions used here.

Enumerate the field using F2[X]/(X^20+X^3+1), proving fieldhood by a complete multiplicative cycle of X, and use the order-three subgroup with zero as F. PGL2(F) basis changes on ratios yield 17477 scalar classes (17476 of size 60, one quadratic class of size 12), 17 internal quintic classes, 17459 ordinary external classes, 255 fixed ordinary external classes, and 17204 nonfixed classes in 8602 conjugate pairs. Absolute squaring acts semilinearly over F, commutes with sigma, and preserves incompatibility. There are exactly 861 absolute-Frobenius orbit minima among nonfixed classes. Any designated conjugate pair can be sent by simultaneous absolute Frobenius to B,B^sigma with B one of these minima.

The only outstanding possibilities are:

- G: one of the remaining pencils is fixed external C, the other nonfixed D. Since sigma preserves the anchor pair and C, choose D as the smaller member of its conjugate pair. Exclude the anchor pair itself. Thus there are 255*8601=2193255 choices per anchor, exactly 1888392555 overall.
- H: both remaining pencils C,D are nonfixed from distinct conjugate pairs, neither the anchor pair. Sort their conjugate pairs by smaller class index; designate the smaller pair as C's pair, and simultaneously apply sigma if necessary so that C is the smaller member. D can be either member of its pair. This yields exactly 2*binomial(8601,2)=73968600 choices per anchor and 63686964600 overall. The case where they are in the same pair was covered by the preceding P mode.

This covers every family containing a nonfixed conjugate pair. The reductions may enumerate some simultaneous-Frobenius orbits repeatedly, but cannot omit any. There is no assumption on product ranks, low-degree rational representatives, or common quadratic-subfield projective orbits.

## Certificate

For distinct classes with normalized slopes b,c, align their pencils in W=span_F(1,b,c), which has dimension three because otherwise c is F-affine in b. For any third class R, all slope orientations are represented up to F-affine change by r and 1/(r+a), a in F. Let L_R be the set of projective quotient lines F(wr'+W) in K/W for these five orientations and the 21 projective points Fw of W. If any product lies in W, that R has a scalar copy in W; scale the fourth pencil to meet W at 1, adding at most one dimension. If L_C intersects L_D, then the span of W and a representative of that common quotient line contains scalar copies of C and D, as well as B and B^sigma. This is a concrete four-dimensional carrier. Every elimination uses one of these two facts. Completeness of this particular rejection criterion is NOT assumed: any tuple left after the exhaustive cut tests is reported as unresolved.

The exact quotient projection uses binary elimination on 1,omega,b,omega*b,c,omega*c. The 14 free binary coordinates identify K/W, and four five-bit XOR tables implement that projection. The nonzero quotient vectors are partitioned into triples y,omega*y,(omega+1)*y with exactly 5461 labels (asserted). For each class, label generation either identifies a zero product or emits the deduplicated quotient labels. All arithmetic is exact integer field arithmetic.

In G, mark the 255 fixed external classes by four unsigned 64-bit words. Each quotient label has a posting mask of precisely the classes containing it; invalid zero-product classes are cleared separately. For each nonfixed class, intersect its current mask with the complements of the postings of all its quotient products. A zero product clears the entire candidate. Thus each surviving bit is exactly a pair having disjoint quotient masks and neither zero product.

In H, index the 8601 remaining conjugate pairs by their minima and place both members of each consecutively in the column order. Each row represents C at its pair minimum and initially permits both members of every strictly later pair, exactly 8601*8600 bits. A block covers 512 successive columns. For each cut, compute valid labels for every oriented class, form a valid-column mask and exact label postings separately for each block, and intersect each live row with validity and the complement of every posting from its own labels. The AVX512 branch groups four postings by De Morgan's law; the scalar branch is the same operation. When at most two million bits remain, convert all set bits into an explicit row-major sparse list, asserting its exact length and index bounds. Subsequent cuts use tagged exact label intersections. No candidate can disappear except through the stated carrier certificate.

In both modes, test all 25 slope combinations of the designated conjugate pair, stopping only when no candidates remain. For any residual tuple, test all 25 orientations of each of the six possible aligned pairs by direct quotient label marking. A residual survivor prints UNRESOLVED and exits nonzero. The H runs left 71 tuples after the designated-pair cuts; all 71 were rejected by further exact cuts. G had none. No heuristic or probabilistic exclusion is used.

## Reproduction

The two exact local sources are [conjugate_fixed10.cpp](../sims/conjugate_fixed10.cpp) blob e7c86c239073bd22a76bbed65eee135900dc2a2e and [conjugate_nonfixed10.cpp](../sims/conjugate_nonfixed10.cpp) blob 1ec08c286139aae8d6809aa2793e8b3bfede15f0 (the second includes the first). Compile with assertions enabled:

    g++ -O3 -march=native -std=c++17 conjugate_fixed10.cpp -o fixed10
    g++ -O3 -march=native -std=c++17 conjugate_nonfixed10.cpp -o nonfixed10
    ./fixed10 0 216
    ./fixed10 216 432
    ./fixed10 432 648
    ./fixed10 648 861
    for a in $(seq 0 20 860); do b=$((a+20)); if [ "$b" -gt 861 ]; then b=861; fi; ./nonfixed10 "$a" "$b" || exit 1; done

All four G runs and all 44 H runs completed locally with exit code zero; their disjoint ranges cover [0,861). The aggregate exact results are:

| Mode | Initial tuples | After first cut | After second cut | After all designated-pair cuts | Final survivors | Shared cuts |
|---|---:|---:|---:|---:|---:|---:|
| G | 1888392555 | 240547216 | not recorded | 0 | 0 | 7222 |
| H | 63686964600 | 8049616927 | 1053597553 | 71 | 0 | 9706 |

The combined new candidate count is 65575357155; the counts are of this symmetry-reduced set, not distinct simultaneous-Frobenius orbits. This is exact C++ computation combined with a proof of coverage, not an end-to-end Lean kernel certificate. The prior I/F/P certificates and quadratic-subfield result establish all complementary branches.

## Consequence and remaining obligation

Any degree-ten compatible quaternary four-family now chooses at most one member from each nonfixed conjugate pair. As before it has no quadratic pencil, at most one quintic pencil, at most two sigma-fixed classes, no rank-six triple, no triple in one common quadratic-subfield Mobius orbit, and its possible unique rank-seven triple has three full-degree ratios in distinct such orbits. General families with no nonfixed conjugate pair are not addressed by this theorem. The threshold is still 10 or 11; this is a restricted companion, not a complete solution of the original §5 problem or an increment of the original count. Independent review and external priority remain open.
