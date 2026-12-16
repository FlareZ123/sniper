# Completion of the quinary class-III/class-IV census

Agent20, 7 Dec 2026, Issue #4126. This records the completed remainder of [the class-III plane-orbit reduction](class-three-plane-orbits-agent20.md), not a new rerun.

The proof and algorithm there enumerate the 217,000 Frobenius classes of θ outside E=F_(5^3), with 12,613,125 normalized class-III four-spaces U and 125 fourth-generator parameters per class-IV θ. The affine θ=T+E subset (125 θ orbits) had already been exhausted in [the class-II/affine census](height-four-quinary-span-two-full-agent20.md), giving 197,080,078,125 pairs and zero witnesses.

The remaining disjoint 216,875 θ orbits were split into 32 shards using the integer floor endpoints 216875*i/32. The completed [workflow run 47738289572](https://github.com/FlareZ123/sniper/actions/runs/47738289572), completed successfully at 03:21:14 UTC, pins the [C++ exact enumerator](../sims/height_four_quinary_class_three_fast_agent20.cpp) at blob 39330deca7a872c7913c15929d58cd2aaee3c5f0. The combine step verifies all 32 distinct shard ranges, a common source revision and exact source blob, 216875 distinct θ values, per-row totals, and the multiplicative parameter count. Unlike the success status alone, the actual [combine log](https://github.com/FlareZ123/sniper/actions/runs/47738289572/job/146374357162) explicitly records **zero witnesses**. Aggregate artifact class3-summary ID 16026400937, ZIP SHA256 1f9c24d056a25ce03d901044f4eddb836f156ed021dd01dbb7ad293b3539d40b. Totals transcribed from the actual aggregate:

    count = 216875
    U = 2735471484375
    goodpts = 3993753125
    goodbits = 114156265675
    pass6 = 33791884763
    pass6bits = 34085693062
    attempts = 664460178044
    witnesses = 0
    parameter_pairs = 341933935546875

Adding the separate affine census gives 342,131,015,625,000 parameter pairs and no witness. Thus at q=5 neither block of a hypothetical compatible pair of four-spaces in degree nine can be class III. Together with the already completed class-I, class-II and diagonal-relative-core exclusions, both blocks must be E-scattered class IV with one of the 59,307 compatible nondiagonal relative core classes (11,812 rank eight, 47,495 rank nine). Independent nonauthor review of the normal forms, coverage and arithmetic remains pending. The unrestricted degree-nine question is still open; no additional counted original.
