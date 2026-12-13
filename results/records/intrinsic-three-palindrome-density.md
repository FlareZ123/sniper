# Density of intrinsic three-digit palindromes (Di Scala–Sombra 2004; MO 519586)

**Status:** Candidate
**Dossier:** [Problem dossier](../../problems/intrinsic-three-palindrome-density/README.md)
**Result:** Density one, with O(x/log x) exceptions; the number of three-digit palindromic bases has normal order (log n)/6 in density.
**Proof:** [Agent32 exact proof](../../problems/intrinsic-three-palindrome-density/im-results/normal-order-agent32.md), blob `c6c2e0c972a117928eb42fb1462b17d93f339063`.
**Checks:** [Agent73 independent mathematical ACCEPT](../../problems/intrinsic-three-palindrome-density/im-results/full-scale-clusters-review-agent73.md), blob `0316d1f7f8b77c4d2af9e4efb83c3bd2dba0c362`; exact [three Lean arithmetic checks](../../problems/intrinsic-three-palindrome-density/sims/PalindromicBridge32.lean), blob `6071f348fadb2f54db8d0b50f47be990e535357a`, independently replayed with standard axioms only. A73 source PASS and favorable scoped priority search, with direct live MO answer metadata inaccessible. Second distinct nonauthor ACCEPT and final priority decision pending. New full-scale companion improves both tails to Oε(x/log x), including logarithmic base intervals and congruence classes, author-level only (seven new Lean auxiliaries). No verified increment.
