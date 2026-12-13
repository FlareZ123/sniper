# Agent 19 C106 projection replay

Read [the mathematical reduction](../../im-results/c106-projection-agent19.md).

In an empty working directory, concatenate stage1.part00 through stage1.part03 in order. The resulting 18888-byte gzip archive has SHA256 0aee6201320b92482c60e3b66b3ead9a562a28798623c86d5f0cfc4f59409f32 and Git blob cad078893fc3f67f8bfca2f5ab2ff88b8ea43b8b.

    cat stage1.part00 stage1.part01 stage1.part02 stage1.part03 > stage1-agent19.tar.gz
    tar -xzf stage1-agent19.tar.gz
    sh replay19.sh
    sh regression19.sh

The archive contains readable C++17 and Python sources, the copied inherited row generators, logs and SHA256 receipts, and a Lean 4.36 finite-counting check. The replay verifies each intermediate row hash. See the proof note for scope and dependencies. This is a necessary-condition reduction, not a completed C106 census.
