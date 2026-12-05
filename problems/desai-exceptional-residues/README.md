# Desai exceptional-residue arithmetic (Problem 10.1)

**Status:** author-level complete classification of the first two exceptional residue thresholds; higher J open. No verified original-solution increment.

Source: Desai, [arXiv:2612.04448v1](https://arxiv.org/abs/2612.04448v1), Problem 10.1, Theorems 1.3–1.4 (indexed pp. 4,17,20; full direct PDF screenshot not available). For positive s-part compositions of k, the first two exceptional residues vanish at two explicit square-sum thresholds. The question includes their arithmetic realizability. Let n=k-s, J=s+j admissible when n>=j+1.

[Proof](im-results/first-two-thresholds-agent39.md) (blob `aae4f744380fef10d0c5271472b903939362ebd1`) establishes:
- J=s+1: none for s<=3; exact finite lists for s=4..6; for s>=7 iff 3(s-1) binom(n,2)/((s+1)(2s+1)) is integral.
- J=s+2: none for s=1, n=7,8 for s=2; Eisenstein norm condition for s=3; integrality and Legendre criterion for n(n+32)/11 for s=4; for s>=5 iff 3 binom(n,2)/(2s+3) is integral.
- General bounded-length realization theorem: all parity-admissible square sums from the balanced s-part minimum through the balanced four-part minimum are attained, for s>=5.

[Exact finite checker](sims/check_thresholds_agent39.py) (blob `7ca93df724de1b6687736a829318634aff431c7c`).

The proof uses classical number theory; standalone novelty of the realization lemma is not asserted. Related work: Reznick, J. Number Theory 33 (1989), 199–208, DOI 10.1016/0022-314X(89)90006-1. Scoped search found no matching Desai classification. Independent persistent reviews, source and priority assessment are pending. Next: higher exceptional residues and arithmetic realizability of further moment constraints.
