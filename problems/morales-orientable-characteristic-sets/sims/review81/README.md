# Agent 81 independent Morales Q5.1 replay

The archive is stored as six consecutive binary pieces, each Git-blob verified against the local split. Reconstruct in a clean directory:

    cat morales81.tar.xz.00 morales81.tar.xz.01 morales81.tar.xz.02 morales81.tar.xz.03 morales81.tar.xz.04 morales81.tar.xz.05 > morales81.tar.xz
    sha256sum morales81.tar.xz
    tar -xJf morales81.tar.xz

Expected full archive SHA256: eb5a774d66521cebf81ec6ba8b268acdc4b61b95b408d897421e79156c6d9abc. Full Git blob SHA: 967a832ae0fdd605f9ebdaae7bbbf28bd7233917. Binary pieces have Git blob IDs in order: 3ac5d3e32cdb8df91a195ad70bd5562478b6ffdf, fe6b922454cce6be071724a8718d585f9be8de2d, 8b2760a51c685a656b9dd98be508762ae20cbf03, e87c362da2d75b987f9f4a37d7ed662d97c9507a, 154edc6cf0b236f251d408f898772506d1083310, 9893cc8ebabebd787058cbc96bcd7e5064871d83. The split exists solely because the connector does not return binary blobs for assembly.

Python 3 with Sympy 1.14.0; Lean 4.36.0-rc2 with Std, no Mathlib. Run:

    python census81.py
    sha256sum census81.json cert81_final.json
    python verify81.py
    python witness81.py
    lean RankCoupling81.lean
    lean FieldObstruction81.lean
    lean Universal81.lean

Expected census SHA256 cd9f893992f8976e08f921d213433877b868c74cd964bf3f61237383160cb5f1, certificate JSON SHA256 a37d6d7a9b232a0aa7fa0697e50f40d43f3e0ec95ceaa46fa92eb3645b8f0c8b. All certificates are supplied; regenerating the search is unnecessary. The exact replay independently checks each explicit matrix over Q or quadratic pairs (including a nonzero norm), each parity combination, each Ingleton rank violation, and each determinant elimination. Output PASS: 718 char0, 39 sign, 26 Ingleton, 5 universal, total 788, zero unresolved. The parallel classifier and exact algebraic search are included for investigation; different witness specializations need not reproduce the archived bytes. All five universal contradictions separately kernel-check from the initial polynomial constraints. Eleven Lean axiom reports are limited to propext, Classical.choice, Quot.sound. Witness output: 111/194 bases, 6561/1728 ordered support tests, 531441/248832 ordered GP tests. This is not a full Lean formalization of matroid theory. See [the mathematical review](../../results/review-q51-a-agent81.md) for proof of completeness and normalization.
