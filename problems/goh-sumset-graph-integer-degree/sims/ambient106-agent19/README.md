# Agent 19 C106 projection replay

Read [the mathematical reduction](../../im-results/c106-projection-agent19.md).

In an empty working directory, concatenate stage1.part00 through stage1.part03 in order. The resulting 18888-byte gzip archive has SHA256 0aee6201320b92482c60e3b66b3ead9a562a28798623c86d5f0cfc4f59409f32 and Git blob cad078893fc3f67f8bfca2f5ab2ff88b8ea43b8b.

    cat stage1.part00 stage1.part01 stage1.part02 stage1.part03 > stage1-agent19.tar.gz
    tar -xzf stage1-agent19.tar.gz
    sh replay19.sh
    sh regression19.sh

The archive contains readable C++17 and Python sources, the copied inherited row generators, logs and SHA256 receipts, and a Lean 4.36 finite-counting check. The replay verifies each intermediate row hash. See the proof note for scope and dependencies. This is a necessary-condition reduction, not a completed C106 census.

## Stage2: transversal, matching and bounded-run exclusions

After stage1, preserve the exact promote19-surv.rows. In another empty directory, concatenate stage2.part00 through stage2.part02 (14,805 bytes, SHA256 d4eb1b2613ed09c63b1dc99bf631003c003c44c74dc38d2ee33229c9a6e15e3e), extract and run:

    cat stage2.part00 stage2.part01 stage2.part02 > stage2-agent19.tar.gz
    tar -xzf stage2-agent19.tar.gz
    python3 replay_stage2.py /path/to/promote19-surv.rows

Requires Python 3, NumPy/SciPy and a C++17 compiler. This verifies 328 exact integer Farkas certificates without optimizing and exhausts the eligible bounded-run groups. See [the theorem and exact counts](../../im-results/c106-transversal-agent19.md). The optional supporting Lean arithmetic and regression sources/logs are included. The remaining frontier is 18,668 injective profiles plus 5,930 full-B profiles; these are necessary profiles, not witnesses.
