# Polynomial threshold for uniform modular Eventown

**Status: complete candidate theorem for every fixed modulus; source-scope and novelty checks and two independent mathematical reviews pending.** No verified-count increment.

## Original question and relation to recent work

Frankl–Tokushige, [Uniform eventown problems](https://www.renyi.hu/~pfrankl/F_T_Uniformeventown.pdf), European Journal of Combinatorics 51 (2016), 280–286, DOI 10.1016/j.ejc.2015.06.001, Section 2 ending, suggest a threshold n0(k,ell) polynomial in k. The fixed-ell reading is addressed here; an exponent uniformly bounded independently of ell is not claimed. Exact source text was retrieved, but the screenshot of that particular page was unavailable.

Cherkashin–Prozorov [arXiv:2608.06248v1](https://arxiv.org/html/2608.06248v1), Theorem 1.1 (6 August 2026), proved the parity case for even k,n and n>10k^7 by Delsarte LP. The present theorem gives the stronger sufficient threshold 2k^3 for ell=2, with both parities of k,n, and extends polynomial thresholds to each fixed modulus ell. No LP exactness claim is made. The already-established parity-only polynomial existence claim is not counted.

## Candidate result

Write k=ell*b+r, 0<=r<ell, m=floor((n-r)/ell). For n>=k and n>=2k^(ell+1), the maximum number of distinct k-sets whose pairwise intersections are congruent to k modulo ell is C(m,b). Equality is exactly the r-core and all b-fold unions of m disjoint ell-blocks. The proof uses simultaneous induction over residues, a small fixed-subset covering argument and a weighted degree bound on the complement of the ell-sized incidence-equivalence classes. No finite computation or unproved lemma is required.

[Full self-contained proof](im-results/polynomial-threshold-agent23.md), blob 184ad493cd5c14c29eddc85fbe36bb800f21d017.

## Next obligation

Independent reviewers should test the induction, especially the zero-residue residual weighted-degree estimate and floor arithmetic, and ascertain the intended meaning of the original polynomial speculation and prior literature across ell>2. Only after two nonauthor mathematical ACCEPTs and priority/scope resolution should the candidate be considered for internal verification. The possible uniform-in-ell exponent and optimal thresholds remain separate questions.
