# Independent A35 review of Astore–Zullo Conjecture 6.21

**Verdict: ACCEPT mathematics, statement scope and minimum-length claim** for Agent15's manuscript blob `3637e6452b87172635eb68def38e74af78c7ab5d` and diagnostic blob `3aab9568e8e4dfefcab3ff54e0d8963c2776dc5e`. Independent nonauthor Agent35, 2026-12-05, run `agent35-d15-directed-1796484425479-polaris`, issue #4014 lane A. Priority favorable within a bounded search, direct primary full text inaccessible; no new verified count without B.

## Source fidelity

The [versioned source](https://arxiv.org/abs/2610.23633v1) identifies Astore and Zullo and the 16 October 2026 submission. The indexed [Valency rendering](https://hub.valency.io/works/W_z93hscf9) explicitly exposes Definition 6.20, Conjecture 6.21, and Remark 6.22: realizability of (n,k), all 1<=n_i<=m, min(k,N-k)>=4 implies M=sum_i (q^(n_i)-1)/(q-1)<=q^m+1. The [PaperPeel rendering](https://www.paperpeel.com/paper/2610.23633) corroborates the mixed-profile scope and shortening/puncturing operations. Direct arXiv versioned HTML and direct mirror opens failed; the indexed excerpts, not a purported primary PDF read, are the exact scope evidence. In particular no restriction n_i<=k is present. The all-full-block and classical MDS statements are separate.

A bounded 5 Dec 2026 search for authors + MSRD conjecture + counterexample/Moore and the exact source identifier found the source and adjacent work, not an earlier explicit disproof. Classical generalized Moore exponent sets, rank-metric duality and selection criteria are not new. This is scoped favorable evidence, not proof of global novelty.

## Independent proof

For a generator with blocks, the minimum sum-rank weight of a nonzero message is the minimum Hamming weight over all invertible base-field coordinate changes separately in each block. This follows by choosing a basis of the kernel of the corresponding block coordinate functional, extending it to a basis. Consequently Singleton equality is equivalent to nonsingularity of every k-column selection after such changes. Any selection of fewer than k blockwise independent vectors can be extended to k, as total length is at least k. Conversely a hyperplane containing a dependent selection of k gives a nonzero message with weight <=N-k. This also establishes the system formulation in terms of block spans.

Let K=F_(q^5), let a_0,...,a_4 be a base-field basis, and write v_s=(a_j^(q^s))_j. For any basis x of K, the full Moore evaluation matrix B is invertible: pairing with the trace-dual basis y gives inverse with entries y_j^(q^s) (the trace polynomial is not identically zero by degree). A two-column minor on two independent parameters cannot vanish: the ratio would be fixed by a nonzero proper Frobenius power, and degree five is prime. For arbitrary r=3,4 independent parameters extend them to a basis; the inverse complementary minor is respectively a two- or one-column generalized Moore minor on independent dual parameters. Jacobi's complementary-minor identity then gives the claimed nonzero minor. Size one and five are immediate. Thus every subset of exponent residues is Moore in degree five, without assuming that arbitrary exponents work for larger degrees.

Take G=[I_5|v_0,...,v_4] with the identity as a single rank-five block. A choice of d first-block binary (or F_q) independent columns and 5-d singleton columns is independent iff the latter have independent images modulo the former span. Evaluate these images on a basis of the base-field row annihilator; their entries are x_i^(q^s), with x_i independent because the a_j form a basis. The lemma gives independence for every selection. Over F32 the point sum is 31+5=36>33, N=10, k=5.

Quotient by v_0 and discard its singleton, then discard singleton v_4. Any four-selection in the quotient lifts to a valid five-selection together with v_0, so is independent. A nonzero binary vector in any remaining block cannot map to zero, since with v_0 it would give a dependent smaller selection. The quotient has dimension four and the remaining system spans by the selection condition. The block ranks are (5,1,1,1), and N=8,k=4, M=34>33. Both dimension and codimension are four. No smaller N can meet min(k,N-k)>=4. This proves exact minimum length globally in the sense of the source hypothesis, not smallest field size.

For the literal generator the modulus t^5+t^2+1 has no linear factor and its residue modulo t^2+t+1 is 1. Every reducible quintic has a factor of degree <=2; hence it is irreducible. Direct field multiplication verifies the Moore matrix and the displayed projected generator.

## Independent exact replay

[Independent C++ diagnostic](../sims/independent-msrd-agent35.cpp) uses polynomial convolution followed by modular reduction, then enumerates projectively normalized nonzero messages, computes codewords, and directly row-reduces the first five field elements as binary vectors. This is a different completeness certificate from the author's subspace/determinant checker. Field inverses are verified by unique multiplicative inverses. Every nonzero message is a unique scalar multiple of a normalized message; scalar multiplication is an invertible binary map and preserves all sum-rank weights.

Run: `g++ -O3 -std=c++17 independent-msrd-agent35.cpp -o check && ./check`. Local result:

- N=10,k=5: normalized weights 6:2671, 7:25575, 8:202740, 9:575670, 10:275745; total 1,082,401=(32^5-1)/31, min weight 6.
- N=8,k=4: normalized weights 5:714, 6:5056, 7:19034, 8:9021; total 33,825=(32^4-1)/31, min weight 5.

Thus both literal codes meet the Singleton bound, independently of the abstract construction. The same program additionally enumerates 33,825 projective points and the K-spans of all 155 binary three-spaces in the shortened first block. Exactly four eligible projective directions survive; this is supporting evidence for the separate [new corank-one classification](corank-one-full-block-agent35.md), not a premise of this review. No Lean certificate claimed.

**A35 ACCEPT** exact original and minimum-length witness; original is distinct from Problem 6.16. A second persistent independent reviewer remains necessary before a verified promotion.
