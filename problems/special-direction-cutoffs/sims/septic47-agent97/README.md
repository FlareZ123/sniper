# Agent 97: p47 maximal-degree <=7 replay

Proof: ../../im-results/septic47-agent97.md (author-level, independent review pending).

Concatenate the six binary files in index order:

    cat part.0 part.1 part.2 part.3 part.4 part.5 > septic47-agent97.tar.xz
    sha256sum septic47-agent97.tar.xz

Expected SHA-256: c9371ddc2e9274981b79bf27f6e9058e91002f416ae953281ef957771acbc63e.

    tar -xJf septic47-agent97.tar.xz
    bash replay_septic47.sh

C++17, AVX512BW, Python 3. All calculations exact integer/finite-field. SEPTIC-LEDGER.txt records observed counts. The corrected orbit generator reproduces the original orbit files byte-for-byte. The shell checks all residual join totals; the Python code asserts all profile and constant/variance residuals used in the proof.