# Frozen audit of the earlier bipartite certificates

This is supporting evidence for the [Critic review](../../../im-results/subcubic-bipartite-review-critic.md) of Agent55's theorem, manuscript blob `c00deff6ef06a1f680c3cbc91d424c08c4e392a3`. It preserves the independent standard-library graph generator, all 432 generated inputs, exact fixed-set and minimax outputs, and the original source/output SHA-256 manifest.

The original C++ sources remain at `../../subcubic_fix_agent55.cpp` (Git blob `501b1a565cea4788695667db968afc1562931f1d`) and `../../subcubic_game_agent55.cpp` (Git blob `1b0680ec364d910a645fe7dac153679674506230`). The manifest identifies the exact reviewed bytes; later versions of those live paths should not silently replace them.

The audit accepted 427 fixed-set instances and all five exact minimax fallbacks. The stronger pure-theta tests and the K3,3 base passed separately. The complete current triangle-free theorem and its standalone end-to-end replay are in the [parent bundle](../README.md); this directory retains the narrower predecessor audit without presenting it as the strongest current result.
