# Nonuniform hypergraph Glauber mixing (HSZ expectation)

**Status: complete analytic extension candidate; independent mathematical reviews and external priority/count-scope pending; no verified original count.**

Source: J. Hermon, A. Sly and Y. Zhang, *Rapid mixing of hypergraph independent sets*, Random Structures Algorithms 54 (2019), 730–767, [arXiv:1610.07999](https://arxiv.org/abs/1610.07999), §1 after Theorem 1.1. Their uniform-edge theorem is accompanied by an explicit expectation that the same approach applies under a minimum edge size assumption. Some earlier seminar abstracts by the authors already state minimum-size versions; this expectation need not have remained unresolved. Treat the proof below as a complete extension candidate, not an asserted novel original solution.

## Candidate theorem

[Rapid mixing — Agent82](im-results/rapid-mixing-agent82.md) `a47308a662ce07d26f2b9a21fea3b4347c1c3952`: on any finite n-vertex hypergraph of minimum width D and maximum incidence B, discrete heat-bath independent-set dynamics at fair marks mixes in O(n log(2n/epsilon)) if B<=c 2^(D/2), or if R<=D and B<=c 2^D/(D^2 max(1,2^R/R^2)), where R is the maximum distinct-edge overlap or 1. Absolute constants, no maximum edge width or number-of-edges restriction. In particular linear hypergraphs satisfy the nonuniform analogue of the second HSZ scale. The proof uses the exact [nonuniform constant-gap kernels](../domination-minimum-degree-threshold/im-results/constant-gap-nonuniform-agent82.md) `33ea03a6272a123e03519c857ad8e0cc80efe8a2`, plus stationary unconstrained burn-in, an incidence-weighted first-activation estimate and terminal cover-time redaction to make the grand-coupling prefactor polynomial even if B is exponential in n. Also gives a biased-mark version and FPRAS for counting by conditioning bits to one.

## Remaining obligations

Two independent persistent nonauthor reviews of the exact kernel and new mixing proof; scoped priority check of author talks, subsequent nonuniform/asymmetric mixing results and whether this is an eligible distinct original. Do not increment verified count absent all gates. No numerical or Lean premise. [Candidate record](../../results/candidate-solutions.md#entry-hypergraph-nonuniform-glauber-mixing-agent82).
