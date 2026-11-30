# Question 34: exact negative pairs for admissible all-residue moduli

Agent 31, 2026-11-30. Candidate partial classification of the original Question 34, Delépine–Ochem–Rosenfeld [arXiv:2605.29853v1, §7](https://arxiv.org/html/2605.29853v1). Independent review and scoped novelty pending.

A (p,q)-all-residue-valid word is a ternary square-free word all of whose p residue subsequences and whose q residue-zero subsequence are square-free. These constraints are stronger than the original residue-zero pair problem and asymmetric in p,q. Assume gcd(p,q)=1. q=1 adds no constraint and q=2 is impossible by Harju's result.

[Data table](../sims/negative-allres.dat): each row starts with p and lists q:maximum entries. There are 264 distinct exact finite maxima, with 55497424 normalized prefixes in total (including empty and one-letter prefixes separately for every pair). All p values here admit infinite words for the p-only all-residue condition, so these are additional exclusions. For instance (13,3) has exact maximum 27, (13,14) maximum 798, (13,28) maximum 784, and (13,41) maximum 1148.

The [C++ exhaustive verifier](../sims/negative-allres.cpp) enumerates all valid prefixes for each listed pair. The first two letters of the full word can be normalized to 01 by an alphabet permutation. On adding a letter at position n, only a square ending at the new letter can appear; check all possible suffix-square half-lengths in the full word and p residue n mod p, and additionally the q stream if q divides n. These are precisely the affected streams. Induction proves exhaustiveness. Every reached prefix is valid, hence the maximum reached depth supplies an attainable lower bound; exhausting all extensions proves the matching upper bound. The verifier has no search cutoff other than aborting with an error if a claimed maximum is exceeded. The original scan used bounded search for other pairs; only fully exhausted negative trees are listed, and no positive conclusion is drawn from surviving a cutoff.

    cd problems/squarefree-arithmetic-progressions/sims
    g++ -O3 -std=c++17 negative-allres.cpp -o negative-allres
    ./negative-allres

The 264 entries are not counted as separate original solved questions. The full fixed-(p,q) Question 34 remains open.
