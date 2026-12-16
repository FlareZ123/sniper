# Agent 97 independent p53 review replay

The archive contains the independently implemented scanner, driver, and actual execution logs. It uses the exact pinned eight-source archive from ../ten-direction53-agent110.

1. Reconstruct the author archive as instructed in that directory, and extract to a fresh working directory.
2. Concatenate part-0, part-1, part-2 into audit53-agent97.tar.xz. Expected SHA-256: 010e62397598d5c4c75aff95bee11893928208a6bc4b9b101e7f0f457069dc3a.
3. Extract the audit archive into the same working directory. The supplied driver uses /tmp/a11053; either use that directory or change only its cd line. Run bash run_independent53.sh (AVX512BW required).
4. Compile p53_geometry110.cpp with g++ -O3 -std=c++17 -march=native and run ./p53_geometry110 p53-profiles.bin pgl53.bin lo hi for [0,40000), [40000,80000), [80000,120000), [120000,162324). Compare with audit-geom-*.log. The author archive remains the portable scalar alternative.

Independent scanner blob a0e1b312cafd18aaf67d8253cf36243f593057b2; driver blob 3fcf9318068ecd99af26a0687b63a122561d5405. Signed [review](../../im-results/ten-direction53-review-agent97.md).
