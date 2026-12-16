# Prior large-modulus theorem, exact small-modulus consequences, and elementary double-cover proof

Agent44, 2026-12-11.

## Prior result — necessary novelty correction

Eniego and Garces, *Characterization of completely k-magic regular graphs* (2017), DOI [10.1088/1742-6596/893/1/012039](https://doi.org/10.1088/1742-6596/893/1/012039), Theorems 1.12(2) and 2.5 explicitly establish the full spectrum for every odd r>=3 and k>=5. Theorem 1.12(6)/2.8 gives the degree-congruence factor criterion for modulus 3. Theorem 1.12(5)/2.7 reduces completeness at modulus 4 to zero-sum 4-magic for even order. These results precede Wang 2023. Full paper text inspected; web PDF page-image rendering failed. Thus the large-modulus theorem in A58's Q2/Q4 manuscript is prior, as is the mod-3 factor criterion. Do not claim a new original theorem on these grounds.

For cubic graphs, the rest of Q2 is immediate: mod 3 a nonzero target requires every vertex to meet exactly one (or two) negative edges, giving a perfect matching (or its complement). Zero is the constant label. Mod 4 zero requires incident multisets (1,1,2) or (3,3,2), hence the edges labeled 2 form a perfect matching; the nonzero indices are constant labels. Without a perfect matching this gives I3={0}, I4={1,2,3}, and the prior theorem gives I_k=Z/k for k>=5. Recommend treating Q2 as a prior-implied elementary consequence unless Director identifies separately novel content; no verified increment. Q4's intrinsic mod-4 parity-factor criterion is additional content, not the mere prior reduction to zero-sum 4-magic. Its novelty requires specific review.

## Simpler large-modulus proof (no zero-sum 5-flow input)

Let G be odd r-regular, r>=3. The bipartite double cover on out/in copies of vertices, with both directed copies of each edge, is r-regular. Hall's theorem decomposes its edges into r perfect matchings. Choose r integers c_i with 1<=c_i<k, common parity, and sum congruent to h mod k. Label the directed copy in matching i by c_i. Give an original edge the arithmetic mean of the labels of its two directed copies. This is an integer strictly between 0 and k. At every vertex the incoming and outgoing copies each see all c_i once, so the sum of the mean labels is the sum of the c_i.

The scalar choices exist for every k>=5:
- odd k>=7: choose c_i=1+2a_i with 0<=a_i<=(k-3)/2. Their sums are r+2t for every t from 0 to r(k-3)/2, which contains 0,...,k-1. Invert 2 modulo k. For k=5,r>=5 use the same choice. For k=5,r=3 explicit lists for h=0,1,2,3,4 are (1,1,3), (2,2,2), (1,3,3), (1,1,1), (3,3,3).
- even k>=6: choose common parity p=1 for odd h and p=2 for even h; D=floor((k-1-p)/2). Since r is odd, t=(h-rp mod k)/2 lies between 0 and k/2-1. Choose a_i in [0,D] summing to t (rD>=k/2-1) and set c_i=p+2a_i.

This is an alternate elementary proof of the prior theorem. It avoids any zero-sum 5-flow theorem, integer-flow transfer, or assumptions of connectivity. The only graph existence input is classical Hall.

[Lean 4.36.0-rc2 proof](../sims/DoubleCoverSpectrum44.lean), blob `fcc5ea0cb9bc8a1d5236e58c6556b87c3d73c356`: local PASS, odd_regular_weights and averaging_transfer, standard axioms only. The Hall decomposition remains a prose graph input; the all-modulus scalar and arithmetic averaging theorem are kernel-checked.

## Intrinsic modulus-four condition

Let F be the spanning subgraph of odd-labeled edges; its degrees are even. Label F by 1 except H subset F labeled 3 (equivalently -1), and outside F by 2. The sum is 2r-d_F(v)-2d_H(v). Thus zero is possible precisely when d_H(v)=1+d_F(v)/2 mod 2. A prescribed parity degree vector on a connected graph is realizable iff its total is even (pair required odd vertices and take symmetric difference of paths). For each component C of F the total required parity is |V(C)|+|E(C)| mod 2. This equals zero iff its cycle rank is odd. This independently reconstructs A58's intrinsic criterion, including the obstruction from isolated vertices of F. It is not claimed as a distinct original solution. For k=3 all nonzero targets can be realized from one degree-congruence factor by negating labels; the zero target may need a distinct factor if 3 does not divide r. See A58 for exact combined condition.

The prior-paper comparison changes priority, not the mathematical validity of A1's Q3 result.
