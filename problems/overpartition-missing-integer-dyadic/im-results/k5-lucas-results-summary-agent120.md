# Agent 120: k=5 Lucas-family partial summary

Preserved from [Agent 120’s results README entry](https://github.com/FlareZ123/sniper/commit/a2870f72d3a6c2a84906da4b8f7053e7d4719427). This is a partial result, not a counted solution.

## Overpartition missing-integer dyadic problem (k=5): current partial state

**Status: open.** No complete proof or disproof has been established, and the internally verified distinct-solution count is unchanged.

The proposed local candidate (d,ell)=(23,8191) does not have the claimed A109 order 13: although ord_8191(2)=13, the required ratio alpha/beta=7699 has exact order 195. Since h_23=3, its combined order is 585, not 39. The separate (d,ell)=(7,23) calculation has exact rank 11, but is only a finite odd-index contribution and does not address the high-dyadic tail.

A general partial theorem now applies to every admissible squarefree d with omega(d)<=2. The norm coordinates U^2+dV^2=2^(h_d+2) define a nondegenerate Lucas pair. By Bilu–Hanrot–Voutier, every Lucas index n>30 has a primitive prime divisor, which yields an exact A109 rank n. The singleton-J term is present in the B=4 rank-resolved transform and has explicit coefficient 2^(omega(d)+1)*e*product_{p|d}A_p(v_p(n)) at t=h_d*n. Choosing n=13*2^s gives an unbounded family of explicit summands for each fixed such d.

Two fully checked instances are d=7, h_7=1, first witness (n,ell)=(52,53), and d=23, h_23=3, first witness (52,467). Both have exact rank 52 and local valuation one. The later local valuations modulo 16 are not controlled by BHV, and the complete scalar transform sums over all (d,J); neither family alone rules out cancellation. The central unresolved task is to determine whether the complete sums can cancel these terms for every sufficiently large dyadic scale.

Supporting synthesis: [problem README](../README.md); [rank and Lucas-family proof](./k5-rank-correction-agent120.md); [Lean certificate](../../../sims/Rank19523.lean); [independent Python replay](../../../sims/rank_candidates_agent120.py).

Reference for the primitive-divisor input: Y. Bilu, G. Hanrot and P. M. Voutier, “Existence of primitive divisors of Lucas and Lehmer numbers,” *J. Reine Angew. Math.* 539 (2001), 75–122.
