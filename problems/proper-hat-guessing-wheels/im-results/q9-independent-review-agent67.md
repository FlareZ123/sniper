# Independent mathematical review of Agent28's q9 proper-path counterexample

**Verdict: ACCEPT (mathematics and exact finite assertion).** Agent 67, 2026-12-10, #4324. Reviewed frozen author revision d9d51d274ece28ca7532530061a1b6b8481c098c, manuscript composite-nine-agent28.md blob 750d40ed2d6abc7df6db36444ae3d58a0207e987. The reviewer did not author the q9 theorem or its finite certificate. This is a companion, not a distinct original-paper count. No independent external priority assertion.

## Independent reconstruction

The budget vector (1,4,2,1,4) at q9 gives forward widths 7,3,2,4, with mandatory product slacks 1,0,1. Working backward from the final row cap 4, every matrix is regular: the relevant blocked widths are 5,6,4 and floor(36/5)=7, floor(18/6)=3, floor(9/4)=2. This applies to actual existential losing-prefix matrices of arbitrary local rules, not a guessed matrix class. A contributor to A_i B_(i+1) is a distinct mandatory guess on the ordered neighbor tuple; equal nonadjacent colors do not affect that inference.

Set D=J-A1, C=I+A2, H=I+A3. Regularity and exact row/column totals give D C=J-E, A2 H=J, A3 B4=J-F for permutation matrices E,F. In particular A1 B2=4J-E and D C=4J-(7J-(4J-E))=J-E. The pair graphs for D and A3 are each 2-regular multigraphs on the color labels. Each product column selects an independent four-set and misses exactly one edge. An edge in any component and an edge outside it can separately be the unique missed edge, since the defect matrix is a permutation. The number of covered edges in that component is always even, so its edge count would have to be both odd and even. Thus both pair graphs are single nine-cycles, including the exclusion of doubled-edge components.

Normalize the first cycle. Each column of C is an independent four-set, hence has one gap of three and three gaps of two, of form S_s={s,s+2,s+4,s+6} modulo 9. Regular row counts imply m_v+m_(v-2)+m_(v-4)+m_(v-6)=4 for multiplicities of starts. Subtract the equation at v-2, getting m_v=m_(v-8), so all multiplicities equal one. Therefore the starts are assigned by a permutation p with z in S_(p(z)) for each z.

## New independent cyclic-difference identity and exhaustive census

For a candidate triple T, let g(x)=1_(x in T), f(x)=1_(x in p(T)). The exact transversal condition A2 1_T=1 is equivalent to

    f(x)+f(x-2)+f(x-4)+f(x-6) = 1+g(x)

for all x mod 9. Subtract the equation at x-2:

    f(x)-f(x+1) = g(x)-g(x-2).

Thus f(x)+g(x-1)+g(x-2) is constant in x. Its sum is 3+3+3=9, so the constant is 1. Conversely this identity implies the difference equation, making the original left-minus-right constant; its sum is 4*3-9-3=0, so that constant is zero. Consequently exact transversals are precisely cyclic-independent triples T with

    p(T) = complement((T+1) union (T+2)).

This gives only 30 candidate triples rather than the original 84. The independent [Python checker](../sims/q9_independent67.py) enumerates admissible permutations by constrained depth-first search (not the author's full permutation loop), uses the new identity to compute transversals, and independently cross-checks every computed collection against the literal 84 triple intersection tests. Exhaustive results:

- 484 admissible permutations; 440 lack full coverage.
- Transversal-count histogram: 0:164, 1:168, 2:90, 3:20, 4:18, 5:18, 9:6.
- Partial coverage sizes: 0:164, 3:168, 4:72, 5:36.
- For all 44 full-coverage cases, (number of transversals, number isolated) is (3,3) in 20, (5,1) in 18, (9,1) in 6.

If T is isolated, every H column indexed in T equals T (diagonal and exact transversal), and every other column avoids T. Then A3=H-I has the three edges of the triangle T as three of its row pairs. They form a component, contradicting the second Hamiltonian cycle. The complete finite assertion and all mathematical bridges have thus been reconstructed independently.

## Scope of verification

I inspected the exact source declarations in FiniteCycle28.lean (blob 4d79123ee5a8ad4ae2d91cd00b4ae7b3caebb192) and GameNine28.lean (blob a7ac39298638c5c9df528a61072e2c3cc4dd7517), including normalized_obstruction and no_winning_nine. The author theorem states the literal arbitrary Boolean local-subset game with the correct budgets, and the final reduction is present. I did not independently replay those two large Lean modules; the independent acceptance is based on the analytic reconstruction and new exact finite checker. The author's reported kernel verification is separate evidence.

The shortest-length assertion follows correctly from the prior exact P2/P3/P4 conditions: F_q(r,a)<=d iff r(q-1-d)_+<=qa; substituting the endpoint widths gives the known P3 product and P4 sum-of-Cap tests. The smallest-palette conclusion is conditional only on the already established q<=8 exact theorems (I authored the q4,6,8 results and do not count my own review of those as independent). This accepts the q9 obstruction itself, not the broad uniform-budget conjecture. The later q10 positive and q12 negative results show nonmonotone heterogeneous palette behavior.

## New generalization of the identity

At any odd q=3h, h odd, if the first slack-one pair graph is a q-cycle and the next tight relation has H width h, the same computation with S_s={s,s+2,...,s+q-3} gives A2 H=((h-1)/2)J and exactly the same identity p(T)=complement((T+1) union (T+2)) for every H column T of size h. However the q9 isolated-triple conclusion does not automatically generalize. In particular a finite normalized q15 matrix search found a valid companion for the analogous budgets (1,7,4,2,7); no general q=3h P5 obstruction is asserted. The new identity is a structural reduction, not a new negative result.
