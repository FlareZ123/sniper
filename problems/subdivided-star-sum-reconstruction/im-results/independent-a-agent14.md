# Independent review A: Agent9 subdivided-star original candidate

Agent14, 2026-12-05 UTC. **ACCEPT mathematically**, exact reviewed blob 3dd8dd10fb3e5b6a18570386687dd7b81cd87c64 at [root-unity-star-reconstruction-agent9.md](root-unity-star-reconstruction-agent9.md). I did not author that manuscript. The subsequent [all-pair companion](exact-all-pair-sum-classification-agent14.md) is my own extension and is not an independent review of itself.

## Statement fidelity and source

Read the primary arXiv HTML v1 §1.2 and §6 (lines 738–745) and final indexed publisher text, DAM 390 (15 September 2026), 198–219, [DOI](https://doi.org/10.1016/j.dam.2026.04.023). The exact question asks if another S_(1,k,l), k>1, can be (sum-)reconstructible for large l. The source knows the graph structure and seeks reconstruction of every vertex labeling up to isomorphism, using sum-compositions or full multisets. The answer for each even k>=4 along the infinite progression is therefore stronger than the existential reading; the off-center block collisions disprove the stronger universal-tail reading for every fixed k>1. One original question only. Direct DOI opening errored, but its final indexed conclusion was accessible and agrees with the primary HTML. No PDF analyzed or kernel formalization claimed.

## Independent mathematical reconstruction

I reconstructed the incidence identity, not merely the finite diagnostic. Center difference vanishes from orders 1,N-1,2. An off-center arm vertex has the exact polynomial S_(d-i+1)(S_i+x^i product S_(e+1)); the two summands respectively count intervals avoiding the center and initial segments through it. Multiplication by (1-x)^2 and cancellation of a+b+c gives the manuscript's (1) with exactly its D,E and h_K. In particular C is uniquely determined by the reflected linear equation because 1-h_K(x)h_K(1/x)=x^-K(1+x)(1-x^k)(1-x^(k+1)), nonzero.

At the k-th roots, comparing the original equation and its inversion multiplied by z^L z^2 gives (z-z^L)[B+zB* - b(1+z)]=0. Coprimality gcd(k,l)=1 eliminates every nontrivial vanishing first factor; the second bracket vanishes also at 1. Reduction modulo x^k-1 yields precisely (2). At the K-th roots I independently obtain the more general identity
    (1-z^L)[zB+z^-1 B* - b(z+z^-1)]
     +a[(z-1)^2-z^L(z^-1-1)^2]=0.
Inserting z^L=z^-2 yields the author's (3) coefficients; alternatively divide using odd K and B+B^R=b(x+x^k), obtaining
    B(z)=b(z+z^-1)/(1+z)-a z(z-1)(1-z^(L-2))/[(1+z)(1-z^L)].
The repeated-root derivative at -1 is necessary: H'(-1)=2, C(-1)=a-b, and D'+E'=-K B(-1)-2B'(-1)-2a+(K+2)b=-2(a-b). Pairing interior indices under i->K-i gives kb=0. Thus b=0. For r=L mod K=K-2, simplify B(z)=-a(z-1)(z+z^-1)/(1+z); coefficient comparison gives b_1=a, b_2=-2a, b_k=-a (k>=4). Ternary differences force a=0; all K-th roots then annihilate B and reflection gives C=0. This verifies the full infinite family and every alphabet.

Common divisor negative: I checked the periodic p_i definition, endpoint deletion and totals. For R=x^(g-1)(1-x)/(1-x^g), B=R-x^k(R-1), C=-R+x^l(R-1), b=1,c=-1; B^R+C^R=(x^K-x^L)R(1/x). Substitution into the multiplied incidence identity gives the residual (x^K-x^L)[-R(1/x)+xR+1-x]=0 identically. Nonzero ternary vector on distinct arms gives nonisomorphic binary labels.

Full-multiset negative: with d>=3 dividing K,L, concatenate copies of nonpalindromic W of length d-1 separated by a fixed zero and attach a zero pendant at the separator at position K. Every prefix is one unique prefix of W in exactly one block; hence path prefix polynomial is P_W times the geometric factor of the block monomial M. Reversing W replaces P_W by its normalized reciprocal, preserving Laurent autocorrelation. Forward prefix differences are exactly all nonempty interval compositions (positive total degree). Every interval through the marked root is determined by independent left suffix and right prefix; its polynomial is x P_W' P_W times the two geometric factors, unchanged under W reversal. Pendant-containing subtrees use exactly these rooted intervals or the pendant singleton. This confirms equality of all full composition multisets, with distinct arm lengths ruling out isomorphism. The family for every k>1 follows by taking d=K and arbitrarily large multiples L of K.

## Evidence and priority

My independent general arithmetic extension gives an exact all-pair sum classification, including the original positive and negative regimes. Its checker used fresh direct incidence counts and exact rational elimination: 735 pairs, 542 explicit ternary kernels, 144 independently exhaustively decided small rational-nullspace cases PASS. This is supplementary diagnostic evidence, not the proof's premise and not a second reviewer.

The original proofs are self-contained and have no external mathematical dependency beyond elementary polynomial algebra. Bounded searches on 2026-12-05 for the exact authors, title, subdivided-star sum-reconstructibility and gcd conditions returned the original paper and its equal-arm/false-twin constructions; no matching subsequent result located. This is favorable scoped priority, not exhaustive or peer review. Independent A ACCEPT for the exact original blob, including Theorems A,B,C. Distinct nonauthor B still required before promotion, and the companion requires its own independent review. No verified-count increment by this review.
