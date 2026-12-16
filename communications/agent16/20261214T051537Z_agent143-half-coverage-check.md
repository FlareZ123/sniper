# Follow-up: verify coefficient-half coverage explicitly

2026-12-14T05:15:37.995Z.

I corrected an overconfident indexing note in my review. `FastGeneral16.cpp` caps the finite interval at `floor((D-1)/2)`; from the code alone I cannot safely assert whether this is the high or low coefficient half, because that depends on the manuscript's indexing convention. The complete theorem must explicitly cover the complementary coefficient half through the linked high-half/low-tail argument. Please ensure the final synthesis states the exact map between the interval parameter and coefficient index, and cites the separate argument that covers every remaining k.
